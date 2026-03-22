"""
admin_routes.py - Admin authentication & user management endpoints
Place this file next to app.py in ~/Desktop/selfai/
"""

from flask import request, jsonify
from psycopg2.extras import RealDictCursor
from werkzeug.security import generate_password_hash, check_password_hash
from functools import wraps
import pyotp
import qrcode
import io
import base64 as b64


# ═══════════════════════════════════════════════════════════
#  ROLE DEFINITIONS
# ═══════════════════════════════════════════════════════════

ROLE_HIERARCHY = {
    'owner': 4,
    'admin': 3,
    'manager': 2,
    'technician': 1
}


def require_admin_role(min_role, get_db_func):
    """Decorator to protect endpoints by role."""
    def decorator(f):
        @wraps(f)
        def decorated(*args, **kwargs):
            token = request.headers.get('X-Admin-Token')
            if not token:
                return jsonify({'errors': ['Authentication required.']}), 401

            conn = get_db_func()
            cur = conn.cursor(cursor_factory=RealDictCursor)
            cur.execute('''
                SELECT id, username, role, mfa_enabled
                FROM admin_users WHERE id = %s AND is_active = TRUE
            ''', (token,))
            user = cur.fetchone()
            cur.close()
            conn.close()

            if not user:
                return jsonify({'errors': ['Invalid session.']}), 401
            if ROLE_HIERARCHY.get(user['role'], 0) < ROLE_HIERARCHY.get(min_role, 0):
                return jsonify({'errors': ['Insufficient permissions.']}), 403

            request.admin_user = user
            return f(*args, **kwargs)
        return decorated
    return decorator


def register_admin_routes(app, get_db):
    """Register all admin auth routes on the Flask app."""

    # ═══════════════════════════════════════════════════════
    #  LOGIN
    # ═══════════════════════════════════════════════════════

    @app.route('/api/admin/login', methods=['POST'])
    def admin_login():
        """Step 1: verify username + password. Returns needs_mfa if MFA enabled."""
        data = request.json
        if not data.get('username') or not data.get('password'):
            return jsonify({'errors': ['Username and password required.']}), 400

        conn = get_db()
        cur = conn.cursor(cursor_factory=RealDictCursor)
        cur.execute('SELECT * FROM admin_users WHERE username = %s AND is_active = TRUE', (data['username'],))
        user = cur.fetchone()

        if not user or not check_password_hash(user['password'], data['password']):
            cur.close()
            conn.close()
            return jsonify({'errors': ['Invalid username or password.']}), 401

        if user['mfa_enabled']:
            cur.close()
            conn.close()
            return jsonify({
                'needs_mfa': True,
                'user_id': user['id'],
                'message': 'Enter your MFA code.'
            })

        # No MFA — return token directly
        cur.execute('UPDATE admin_users SET last_login = NOW() WHERE id = %s', (user['id'],))
        cur.close()
        conn.close()

        return jsonify({
            'needs_mfa': False,
            'token': str(user['id']),
            'user': {
                'id': user['id'],
                'username': user['username'],
                'role': user['role'],
                'email': user['email']
            }
        })

    # ═══════════════════════════════════════════════════════
    #  MFA VERIFICATION
    # ═══════════════════════════════════════════════════════

    @app.route('/api/admin/login/mfa', methods=['POST'])
    def admin_login_mfa():
        """Step 2: verify MFA code. Returns session token on success."""
        data = request.json
        user_id = data.get('user_id')
        code = data.get('code')

        if not user_id or not code:
            return jsonify({'errors': ['user_id and MFA code required.']}), 400

        conn = get_db()
        cur = conn.cursor(cursor_factory=RealDictCursor)
        cur.execute('SELECT * FROM admin_users WHERE id = %s AND is_active = TRUE', (user_id,))
        user = cur.fetchone()

        if not user:
            cur.close()
            conn.close()
            return jsonify({'errors': ['User not found.']}), 404

        totp = pyotp.TOTP(user['mfa_secret'])
        if not totp.verify(code, valid_window=1):
            cur.close()
            conn.close()
            return jsonify({'errors': ['Invalid MFA code.']}), 401

        cur.execute('UPDATE admin_users SET last_login = NOW() WHERE id = %s', (user_id,))
        cur.close()
        conn.close()

        return jsonify({
            'token': str(user['id']),
            'user': {
                'id': user['id'],
                'username': user['username'],
                'role': user['role'],
                'email': user['email']
            }
        })

    # ═══════════════════════════════════════════════════════
    #  CURRENT USER
    # ═══════════════════════════════════════════════════════

    @app.route('/api/admin/me', methods=['GET'])
    @require_admin_role('technician', get_db)
    def admin_me():
        """Get current admin user info."""
        return jsonify(request.admin_user)

    # ═══════════════════════════════════════════════════════
    #  USER MANAGEMENT (owner only)
    # ═══════════════════════════════════════════════════════

    @app.route('/api/admin/users', methods=['GET'])
    @require_admin_role('owner', get_db)
    def get_admin_users():
        """List all admin users."""
        conn = get_db()
        cur = conn.cursor(cursor_factory=RealDictCursor)
        cur.execute('''
            SELECT id, username, email, role, technician_code, mfa_enabled,
                   is_active, created_at, last_login
            FROM admin_users ORDER BY id
        ''')
        users = cur.fetchall()
        for u in users:
            if u.get('created_at'):
                u['created_at'] = u['created_at'].strftime('%d/%m/%Y %H:%M')
            if u.get('last_login'):
                u['last_login'] = u['last_login'].strftime('%d/%m/%Y %H:%M')
        cur.close()
        conn.close()
        return jsonify(users)

    @app.route('/api/admin/users', methods=['POST'])
    @require_admin_role('owner', get_db)
    def create_admin_user():
        """Create a new admin user (owner only)."""
        data = request.json
        errors = []

        if not data.get('username'): errors.append('Username is required.')
        if not data.get('email'): errors.append('Email is required.')
        if not data.get('password'): errors.append('Password is required.')
        if not data.get('role'): errors.append('Role is required.')
        if data.get('role') and data['role'] not in ('admin', 'manager', 'technician'):
            errors.append('Role must be admin, manager, or technician.')
        if data.get('password') and len(data['password']) < 8:
            errors.append('Password must be at least 8 characters.')

        if errors:
            return jsonify({'errors': errors}), 400

        try:
            conn = get_db()
            cur = conn.cursor()

            cur.execute('SELECT 1 FROM admin_users WHERE username = %s OR email = %s',
                        (data['username'], data['email']))
            if cur.fetchone():
                cur.close()
                conn.close()
                return jsonify({'errors': ['Username or email already exists.']}), 400

            hashed = generate_password_hash(data['password'])
            mfa_secret = pyotp.random_base32()

            cur.execute('''
                INSERT INTO admin_users (username, email, password, role, technician_code, mfa_secret, mfa_enabled)
                VALUES (%s, %s, %s, %s, %s, %s, FALSE)
                RETURNING id
            ''', (
                data['username'], data['email'], hashed, data['role'],
                data.get('technician_code'), mfa_secret
            ))
            user_id = cur.fetchone()[0]

            # Generate QR code for authenticator app
            totp = pyotp.TOTP(mfa_secret)
            uri = totp.provisioning_uri(name=data['email'], issuer_name='SelfAI Admin')
            qr = qrcode.make(uri)
            buf = io.BytesIO()
            qr.save(buf, format='PNG')
            qr_b64 = b64.b64encode(buf.getvalue()).decode()

            cur.close()
            conn.close()

            return jsonify({
                'message': f'User {data["username"]} created as {data["role"]}.',
                'user_id': user_id,
                'qr_code': f'data:image/png;base64,{qr_b64}',
                'mfa_secret': mfa_secret
            }), 201
        except Exception as e:
            return jsonify({'errors': [str(e)]}), 500

    @app.route('/api/admin/users/<int:user_id>', methods=['DELETE'])
    @require_admin_role('owner', get_db)
    def delete_admin_user(user_id):
        """Deactivate an admin user (owner only, can't delete self)."""
        if str(user_id) == str(request.admin_user['id']):
            return jsonify({'errors': ['Cannot delete yourself.']}), 400

        conn = get_db()
        cur = conn.cursor()
        cur.execute('UPDATE admin_users SET is_active = FALSE WHERE id = %s', (user_id,))
        cur.close()
        conn.close()
        return jsonify({'message': 'User deactivated.'})
