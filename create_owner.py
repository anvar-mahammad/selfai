"""
create_owner.py - Creates the owner account for Anvar Mahammad
Run once: python3 create_owner.py
It will:
  1. Hash the password
  2. Generate MFA secret + QR code
  3. Insert into database
  4. Save QR code as image to scan
"""

import psycopg2
from werkzeug.security import generate_password_hash
import pyotp
import qrcode

DB_CONFIG = {
    'dbname': 'selfai_db',
    'user': 'selfai_user',
    'password': 'selfai',
    'host': 'localhost',
    'port': 5432
}

# ── Owner details ──
USERNAME = 'anvar'
EMAIL = 'anvar.mahammad@gmail.com'
PASSWORD = 'selfai2026!!!'  # Change this to your preferred password
FULL_NAME = 'Anvar Mahammad'

# ── Hash password ──
hashed_pw = generate_password_hash(PASSWORD)

# ── Generate MFA secret ──
mfa_secret = pyotp.random_base32()
totp = pyotp.TOTP(mfa_secret)
uri = totp.provisioning_uri(name=EMAIL, issuer_name='SelfAI Admin')

# ── Save QR code as image ──
qr = qrcode.make(uri)
qr.save('mfa_qr_code.png')
print(f'\n✅ MFA QR code saved to: mfa_qr_code.png')
print(f'   Open it and scan with Google Authenticator / Authy')
print(f'   Manual key (if QR doesn\'t work): {mfa_secret}\n')

# ── Insert into database ──
conn = psycopg2.connect(**DB_CONFIG)
conn.autocommit = True
cur = conn.cursor()

# Check if already exists
cur.execute('SELECT 1 FROM admin_users WHERE username = %s', (USERNAME,))
if cur.fetchone():
    print(f'⚠️  User "{USERNAME}" already exists. Skipping.')
else:
    cur.execute('''
        INSERT INTO admin_users (username, email, password, role, mfa_secret, mfa_enabled)
        VALUES (%s, %s, %s, 'owner', %s, TRUE)
    ''', (USERNAME, EMAIL, hashed_pw, mfa_secret))
    print(f'✅ Owner account created:')
    print(f'   Username: {USERNAME}')
    print(f'   Email:    {EMAIL}')
    print(f'   Role:     owner')
    print(f'   MFA:      enabled')

cur.close()
conn.close()

print(f'\n🔐 Login at /admin/login with:')
print(f'   Username: {USERNAME}')
print(f'   Password: {PASSWORD}')
print(f'   + MFA code from your authenticator app\n')
