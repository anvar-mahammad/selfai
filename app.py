"""
app.py - Flask Backend for SelfAI Management System
"""

from flask import Flask, request, jsonify, send_from_directory
import psycopg2
from psycopg2.extras import RealDictCursor
from datetime import datetime
from werkzeug.security import generate_password_hash, check_password_hash
import os
from admin_routes import register_admin_routes

app = Flask(__name__, static_folder='frontend/build', static_url_path='')
app.secret_key = 'selfai-secret-key-change-in-production'

# ─── Database Configuration ──────────────────────────────
CLOUD_SQL_CONNECTION = os.environ.get('CLOUD_SQL_CONNECTION')

if CLOUD_SQL_CONNECTION:
    DB_CONFIG = {
        'dbname': os.environ.get('DB_NAME', 'selfai_db'),
        'user': os.environ.get('DB_USER', 'selfai_user'),
        'password': os.environ.get('DB_PASS', 'selfai'),
        'host': f'/cloudsql/{CLOUD_SQL_CONNECTION}',
    }
else:
    DB_CONFIG = {
        'dbname': 'selfai_db',
        'user': 'selfai_user',
        'password': 'selfai',
        'host': 'localhost',
        'port': 5432
    }

def get_db():
    conn = psycopg2.connect(**DB_CONFIG)
    conn.autocommit = True
    return conn


# ═══════════════════════════════════════════════════════════
#  Serve React Frontend
# ═══════════════════════════════════════════════════════════

@app.route('/')
@app.route('/admin')
@app.route('/admin/login')
@app.route('/admin/records')
@app.route('/admin/schedule')
@app.route('/admin/personnel')
@app.route('/admin/users')
@app.route('/client')
@app.route('/client/booking')
def serve_react():
    return send_from_directory(app.static_folder, 'index.html')


# ═══════════════════════════════════════════════════════════
#  CLIENT AUTHENTICATION
# ═══════════════════════════════════════════════════════════

@app.route('/api/auth/register', methods=['POST'])
def register():
    data = request.json
    errors = []

    required = ['name', 'surname', 'email', 'password', 'phone_num', 'age', 'birthday']
    for f in required:
        if not data.get(f):
            errors.append(f'{f} is required.')

    if data.get('email') and '@' not in data['email']:
        errors.append('Invalid email format.')
    if data.get('password') and len(data['password']) < 6:
        errors.append('Password must be at least 6 characters.')
    if data.get('age'):
        try:
            age = int(data['age'])
            if age < 0 or age > 150:
                errors.append('Age must be between 0 and 150.')
        except ValueError:
            errors.append('Age must be a number.')
    if data.get('birthday'):
        try:
            datetime.strptime(data['birthday'], '%d/%m/%Y')
        except ValueError:
            errors.append('Birthday must be in DD/MM/YYYY format.')

    if errors:
        return jsonify({'errors': errors}), 400

    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute('SELECT 1 FROM clients WHERE email = %s', (data['email'],))
        if cur.fetchone():
            cur.close(); conn.close()
            return jsonify({'errors': ['Email already registered.']}), 400

        hashed_pw = generate_password_hash(data['password'])
        cur.execute('''
            INSERT INTO clients (name, surname, email, password, phone_num, age, birthday,
                num_reservations, characteristics_flag, num_problems, late_time)
            VALUES (%s, %s, %s, %s, %s, %s, TO_DATE(%s, 'DD/MM/YYYY'), 0, %s, 0, 0)
            RETURNING client_code
        ''', (
            data['name'], data['surname'], data['email'], hashed_pw,
            data['phone_num'], int(data['age']), data['birthday'],
            data.get('characteristics_flag', 'Regular')
        ))
        client_code = cur.fetchone()[0]
        cur.close(); conn.close()
        return jsonify({'message': 'Registration successful', 'client_code': client_code}), 201
    except Exception as e:
        return jsonify({'errors': [str(e)]}), 500


@app.route('/api/auth/login', methods=['POST'])
def login():
    data = request.json
    errors = []
    if not data.get('email'): errors.append('Email is required.')
    if not data.get('password'): errors.append('Password is required.')
    if errors:
        return jsonify({'errors': errors}), 400

    try:
        conn = get_db()
        cur = conn.cursor(cursor_factory=RealDictCursor)
        cur.execute('SELECT * FROM clients WHERE email = %s', (data['email'],))
        client = cur.fetchone()
        cur.close(); conn.close()

        if not client:
            return jsonify({'errors': ['Email not found.']}), 401
        if not check_password_hash(client['password'], data['password']):
            return jsonify({'errors': ['Incorrect password.']}), 401

        del client['password']
        if client.get('birthday'):
            client['birthday'] = client['birthday'].strftime('%d/%m/%Y')
        return jsonify({'message': 'Login successful', 'client': client}), 200
    except Exception as e:
        return jsonify({'errors': [str(e)]}), 500


# ═══════════════════════════════════════════════════════════
#  PROCEDURES API
# ═══════════════════════════════════════════════════════════

@app.route('/api/procedures/departments', methods=['GET'])
def get_departments():
    conn = get_db()
    cur = conn.cursor()
    cur.execute('SELECT DISTINCT department FROM procedures ORDER BY department')
    depts = [row[0] for row in cur.fetchall()]
    cur.close(); conn.close()
    return jsonify(depts)


@app.route('/api/procedures/categories', methods=['GET'])
def get_categories():
    dept = request.args.get('department')
    if not dept:
        return jsonify({'errors': ['department parameter required']}), 400
    conn = get_db()
    cur = conn.cursor()
    cur.execute('SELECT DISTINCT category FROM procedures WHERE department = %s ORDER BY category', (dept,))
    cats = [row[0] for row in cur.fetchall()]
    cur.close(); conn.close()
    return jsonify(cats)


@app.route('/api/procedures/list', methods=['GET'])
def get_procedures_by_category():
    dept = request.args.get('department')
    cat = request.args.get('category')
    if not dept or not cat:
        return jsonify({'errors': ['department and category parameters required']}), 400
    conn = get_db()
    cur = conn.cursor(cursor_factory=RealDictCursor)
    cur.execute('''
        SELECT procedure_code, procedure_name, price, price_max, price_unit,
               duration_minutes, subcategory, notes
        FROM procedures WHERE department = %s AND category = %s
        ORDER BY subcategory NULLS FIRST, procedure_name
    ''', (dept, cat))
    procs = cur.fetchall()
    cur.close(); conn.close()
    return jsonify(procs)


# ═══════════════════════════════════════════════════════════
#  BOOKING / AVAILABLE SLOTS API
# ═══════════════════════════════════════════════════════════

@app.route('/api/booking/slots', methods=['GET'])
def get_available_slots():
    date_str = request.args.get('date')
    proc_code = request.args.get('procedure_code')
    tech_code = request.args.get('technician_code', '1')
    custom_dur = request.args.get('duration')

    if not date_str or not proc_code:
        return jsonify({'errors': ['date and procedure_code are required']}), 400

    try:
        req_date = datetime.strptime(date_str, '%d/%m/%Y')
        day_of_week = req_date.weekday()

        conn = get_db()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute('SELECT duration_minutes FROM procedures WHERE procedure_code = %s', (int(proc_code),))
        proc = cur.fetchone()
        if not proc:
            return jsonify({'errors': ['Procedure not found']}), 404

        duration = proc['duration_minutes']
        if custom_dur:
            try:
                duration = int(custom_dur)
            except ValueError:
                pass
        if not duration:
            duration = 60

        cur.execute('''
            SELECT start_time, end_time, is_working FROM working_hours
            WHERE technician_code = %s AND day_of_week = %s
        ''', (int(tech_code), day_of_week))
        hours = cur.fetchone()

        if not hours or not hours['is_working']:
            cur.close(); conn.close()
            return jsonify({'slots': [], 'message': 'Technician is not working on this day'})

        work_start = hours['start_time']
        work_end = hours['end_time']

        cur.execute('''
            SELECT start_time, end_time FROM reservations
            WHERE date = TO_DATE(%s, 'DD/MM/YYYY') AND technician_code = %s AND start_time IS NOT NULL
        ''', (date_str, int(tech_code)))
        booked = cur.fetchall()
        cur.close(); conn.close()

        slots = []
        ws_min = work_start.hour * 60 + work_start.minute
        we_min = work_end.hour * 60 + work_end.minute

        current = ws_min
        while current + duration <= we_min:
            slot_start_h = current // 60
            slot_start_m = current % 60
            slot_end = current + duration
            slot_end_h = slot_end // 60
            slot_end_m = slot_end % 60

            start_str = f'{slot_start_h:02d}:{slot_start_m:02d}'
            end_str = f'{slot_end_h:02d}:{slot_end_m:02d}'

            is_available = True
            for b in booked:
                b_start = b['start_time'].hour * 60 + b['start_time'].minute
                b_end = b['end_time'].hour * 60 + b['end_time'].minute
                if current < b_end and slot_end > b_start:
                    is_available = False
                    break

            if is_available:
                slots.append({
                    'start_time': start_str,
                    'end_time': end_str,
                    'display': f'{start_str} - {end_str}'
                })
            current += 30

        return jsonify({'slots': slots})
    except Exception as e:
        return jsonify({'errors': [str(e)]}), 500


@app.route('/api/booking/create', methods=['POST'])
def create_booking():
    data = request.json
    errors = []

    required = ['client_code', 'procedure_code', 'date', 'start_time']
    for f in required:
        if not data.get(f):
            errors.append(f'{f} is required.')
    if errors:
        return jsonify({'errors': errors}), 400

    tech_code = data.get('technician_code', 1)

    try:
        conn = get_db()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute('SELECT procedure_name, duration_minutes FROM procedures WHERE procedure_code = %s',
                    (int(data['procedure_code']),))
        proc = cur.fetchone()
        if not proc:
            return jsonify({'errors': ['Procedure not found']}), 404

        duration = proc['duration_minutes'] or 60
        if data.get('custom_duration'):
            try:
                duration = int(data['custom_duration'])
            except ValueError:
                pass
        proc_name = proc['procedure_name']

        cur.execute('SELECT name, surname FROM technicians WHERE technician_code = %s', (int(tech_code),))
        tech = cur.fetchone()
        if not tech:
            return jsonify({'errors': ['Technician not found']}), 404
        tech_name = f"{tech['name']} {tech['surname']}"

        start_parts = data['start_time'].split(':')
        start_minutes = int(start_parts[0]) * 60 + int(start_parts[1])
        end_minutes = start_minutes + duration
        end_time = f'{end_minutes // 60:02d}:{end_minutes % 60:02d}'

        cur.execute('''
            SELECT 1 FROM reservations
            WHERE date = TO_DATE(%s, 'DD/MM/YYYY') AND technician_code = %s
              AND start_time IS NOT NULL AND start_time < %s::TIME AND end_time > %s::TIME
        ''', (data['date'], int(tech_code), end_time, data['start_time']))

        if cur.fetchone():
            cur.close(); conn.close()
            return jsonify({'errors': ['This time slot is no longer available.']}), 409

        cur.execute('''
            INSERT INTO reservations (client_code, procedure_name, procedure_code,
                technician_name, technician_code, date, start_time, end_time)
            VALUES (%s, %s, %s, %s, %s, TO_DATE(%s, 'DD/MM/YYYY'), %s, %s)
            RETURNING reservation_code
        ''', (
            int(data['client_code']), proc_name, int(data['procedure_code']),
            tech_name, int(tech_code), data['date'],
            data['start_time'], end_time
        ))
        res_code = cur.fetchone()['reservation_code']

        cur.execute('UPDATE clients SET num_reservations = num_reservations + 1 WHERE client_code = %s',
                    (int(data['client_code']),))

        cur.close(); conn.close()
        return jsonify({
            'message': 'Booking confirmed',
            'reservation_code': res_code,
            'procedure': proc_name,
            'date': data['date'],
            'time': f"{data['start_time']} - {end_time}"
        }), 201
    except Exception as e:
        return jsonify({'errors': [str(e)]}), 500


# ═══════════════════════════════════════════════════════════
#  SCHEDULE VIEW API
# ═══════════════════════════════════════════════════════════

@app.route('/api/schedule', methods=['GET'])
def get_schedule():
    dept = request.args.get('department')
    cat = request.args.get('category')
    proc_code = request.args.get('procedure_code')
    date_str = request.args.get('date')

    conn = get_db()
    cur = conn.cursor(cursor_factory=RealDictCursor)

    query = '''
        SELECT r.reservation_code, r.client_code, r.procedure_name, r.procedure_code,
               r.technician_name, r.technician_code, r.date, r.start_time, r.end_time,
               c.name AS client_name, c.surname AS client_surname,
               p.department, p.category, p.duration_minutes
        FROM reservations r
        JOIN clients c ON r.client_code = c.client_code
        LEFT JOIN procedures p ON r.procedure_code = p.procedure_code
        WHERE 1=1
    '''
    params = []

    if dept:
        query += ' AND p.department = %s'
        params.append(dept)
    if cat:
        query += ' AND p.category = %s'
        params.append(cat)
    if proc_code:
        query += ' AND r.procedure_code = %s'
        params.append(int(proc_code))
    if date_str:
        query += " AND r.date = TO_DATE(%s, 'DD/MM/YYYY')"
        params.append(date_str)

    query += ' ORDER BY r.technician_code, r.start_time NULLS LAST'
    cur.execute(query, params)
    reservations = cur.fetchall()

    for res in reservations:
        if res.get('date') and res.get('start_time'):
            cur.execute('''
                SELECT r.procedure_name, r.technician_name, r.technician_code, r.start_time, r.end_time
                FROM reservations r
                WHERE r.client_code = %s AND r.date = %s AND r.start_time > %s AND r.reservation_code != %s
                ORDER BY r.start_time LIMIT 1
            ''', (res['client_code'], res['date'], res['start_time'], res['reservation_code']))
            next_appt = cur.fetchone()
            if next_appt:
                res['next_appointment'] = {
                    'procedure': next_appt['procedure_name'],
                    'technician': next_appt['technician_name'],
                    'technician_code': next_appt['technician_code'],
                    'start_time': next_appt['start_time'].strftime('%H:%M') if next_appt['start_time'] else None
                }
            else:
                res['next_appointment'] = None
        else:
            res['next_appointment'] = None

        if res.get('date'):
            res['date'] = res['date'].strftime('%d/%m/%Y')
        if res.get('start_time'):
            res['start_time'] = res['start_time'].strftime('%H:%M')
        if res.get('end_time'):
            res['end_time'] = res['end_time'].strftime('%H:%M')

    grouped = {}
    for res in reservations:
        tech_key = res['technician_code']
        if tech_key not in grouped:
            grouped[tech_key] = {
                'technician_name': res['technician_name'],
                'technician_code': tech_key,
                'reservations': []
            }
        grouped[tech_key]['reservations'].append(res)

    cur.close(); conn.close()
    return jsonify(list(grouped.values()))


# ═══════════════════════════════════════════════════════════
#  CLIENTS API
# ═══════════════════════════════════════════════════════════

@app.route('/api/clients/search', methods=['GET'])
def search_clients():
    code = request.args.get('code')
    name = request.args.get('name')
    surname = request.args.get('surname')

    conn = get_db()
    cur = conn.cursor(cursor_factory=RealDictCursor)

    query = 'SELECT client_code, name, surname, phone_num, age, email FROM clients WHERE 1=1'
    params = []

    if code:
        query += ' AND client_code = %s'
        params.append(int(code))
    if name:
        query += ' AND LOWER(name) = LOWER(%s)'
        params.append(name.strip())
    if surname:
        query += ' AND LOWER(surname) = LOWER(%s)'
        params.append(surname.strip())

    query += ' ORDER BY client_code LIMIT 10'
    cur.execute(query, params)
    clients = cur.fetchall()
    cur.close(); conn.close()
    return jsonify(clients)


@app.route('/api/clients', methods=['GET'])
def get_clients():
    conn = get_db()
    cur = conn.cursor(cursor_factory=RealDictCursor)
    cur.execute('SELECT client_code, name, surname, phone_num, age, birthday, num_reservations, characteristics_flag, num_problems, late_time, email FROM clients ORDER BY client_code')
    clients = cur.fetchall()
    for c in clients:
        if c.get('birthday'):
            c['birthday'] = c['birthday'].strftime('%d/%m/%Y')
    cur.close(); conn.close()
    return jsonify(clients)


@app.route('/api/clients', methods=['POST'])
def create_client():
    data = request.json
    errors = []

    required = ['name', 'surname', 'phone_num', 'age', 'birthday', 'characteristics_flag']
    for f in required:
        if not data.get(f):
            errors.append(f'{f} is required.')

    if data.get('age'):
        try:
            age = int(data['age'])
            if age < 0 or age > 150:
                errors.append('Age must be between 0 and 150.')
        except ValueError:
            errors.append('Age must be a number.')
    if data.get('birthday'):
        try:
            datetime.strptime(data['birthday'], '%d/%m/%Y')
        except ValueError:
            errors.append('Birthday must be in DD/MM/YYYY format.')
    for f in ['num_reservations', 'num_problems', 'late_time']:
        if data.get(f):
            try:
                int(data[f])
            except ValueError:
                errors.append(f'{f} must be a number.')

    if errors:
        return jsonify({'errors': errors}), 400

    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute('''
            INSERT INTO clients (name, surname, phone_num, age, birthday,
                num_reservations, characteristics_flag, num_problems, late_time)
            VALUES (%s, %s, %s, %s, TO_DATE(%s, 'DD/MM/YYYY'), %s, %s, %s, %s)
            RETURNING client_code
        ''', (
            data['name'], data['surname'], data['phone_num'],
            int(data['age']), data['birthday'],
            int(data.get('num_reservations', 0)),
            data['characteristics_flag'],
            int(data.get('num_problems', 0)),
            int(data.get('late_time', 0))
        ))
        client_code = cur.fetchone()[0]
        cur.close(); conn.close()
        return jsonify({'message': 'Client created', 'client_code': client_code}), 201
    except Exception as e:
        return jsonify({'errors': [str(e)]}), 500


# ═══════════════════════════════════════════════════════════
#  TECHNICIANS API
# ═══════════════════════════════════════════════════════════

@app.route('/api/technicians', methods=['GET'])
def get_technicians():
    dept = request.args.get('department')
    conn = get_db()
    cur = conn.cursor(cursor_factory=RealDictCursor)

    if dept:
        cur.execute('''
            SELECT t.* FROM technicians t
            JOIN technician_departments td ON t.technician_code = td.technician_code
            WHERE td.department = %s ORDER BY t.technician_code
        ''', (dept,))
    else:
        cur.execute('SELECT * FROM technicians ORDER BY technician_code')

    techs = cur.fetchall()
    cur.close(); conn.close()
    return jsonify(techs)


@app.route('/api/technicians', methods=['POST'])
def create_technician():
    data = request.json
    errors = []
    for f in ['name', 'surname', 'phone_num']:
        if not data.get(f):
            errors.append(f'{f} is required.')
    if errors:
        return jsonify({'errors': errors}), 400

    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute('''
            INSERT INTO technicians (name, surname, phone_num)
            VALUES (%s, %s, %s) RETURNING technician_code
        ''', (data['name'], data['surname'], data['phone_num']))
        code = cur.fetchone()[0]
        cur.close(); conn.close()
        return jsonify({'message': 'Technician created', 'technician_code': code}), 201
    except Exception as e:
        return jsonify({'errors': [str(e)]}), 500


@app.route('/api/technicians/<int:code>', methods=['PUT'])
def update_technician(code):
    data = request.json
    errors = []
    for f in ['name', 'surname']:
        if not data.get(f):
            errors.append(f'{f} is required.')
    if errors:
        return jsonify({'errors': errors}), 400

    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute('UPDATE technicians SET name = %s, surname = %s, phone_num = %s WHERE technician_code = %s',
                    (data['name'], data['surname'], data.get('phone_num', ''), code))

        if 'hours' in data:
            for h in data['hours']:
                cur.execute('''
                    INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
                    VALUES (%s, %s, %s, %s, %s)
                    ON CONFLICT (technician_code, day_of_week)
                    DO UPDATE SET start_time = EXCLUDED.start_time, end_time = EXCLUDED.end_time, is_working = EXCLUDED.is_working
                ''', (code, h['day_of_week'], h.get('start_time', '08:00'), h.get('end_time', '21:00'), h.get('is_working', False)))

        cur.execute('UPDATE reservations SET technician_name = %s WHERE technician_code = %s',
                    (f"{data['name']} {data['surname']}", code))

        cur.close(); conn.close()
        return jsonify({'message': 'Technician updated'}), 200
    except Exception as e:
        return jsonify({'errors': [str(e)]}), 500


@app.route('/api/technicians/<int:code>', methods=['DELETE'])
def delete_technician(code):
    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute('SELECT COUNT(*) FROM reservations WHERE technician_code = %s', (code,))
        count = cur.fetchone()[0]
        if count > 0:
            cur.close(); conn.close()
            return jsonify({'errors': [f'Cannot delete: technician has {count} existing reservation(s).']}), 400

        cur.execute('DELETE FROM working_hours WHERE technician_code = %s', (code,))
        cur.execute('DELETE FROM technicians WHERE technician_code = %s', (code,))
        cur.close(); conn.close()
        return jsonify({'message': 'Technician deleted'}), 200
    except Exception as e:
        return jsonify({'errors': [str(e)]}), 500


@app.route('/api/technicians/<int:code>/hours', methods=['GET'])
def get_technician_hours(code):
    conn = get_db()
    cur = conn.cursor(cursor_factory=RealDictCursor)
    cur.execute('SELECT day_of_week, start_time, end_time, is_working FROM working_hours WHERE technician_code = %s ORDER BY day_of_week', (code,))
    hours = cur.fetchall()
    for h in hours:
        if h.get('start_time'): h['start_time'] = h['start_time'].strftime('%H:%M')
        if h.get('end_time'): h['end_time'] = h['end_time'].strftime('%H:%M')
    cur.close(); conn.close()
    return jsonify(hours)


# ═══════════════════════════════════════════════════════════
#  RESERVATIONS API
# ═══════════════════════════════════════════════════════════

@app.route('/api/reservations', methods=['GET'])
def get_reservations():
    conn = get_db()
    cur = conn.cursor(cursor_factory=RealDictCursor)
    cur.execute('SELECT * FROM reservations ORDER BY reservation_code')
    res = cur.fetchall()
    for r in res:
        if r.get('date'): r['date'] = r['date'].strftime('%d/%m/%Y')
        if r.get('start_time'): r['start_time'] = r['start_time'].strftime('%H:%M')
        if r.get('end_time'): r['end_time'] = r['end_time'].strftime('%H:%M')
    cur.close(); conn.close()
    return jsonify(res)


@app.route('/api/reservations', methods=['POST'])
def create_reservation():
    data = request.json
    errors = []

    required = ['client_code', 'procedure_name', 'procedure_code', 'technician_code', 'date']
    for f in required:
        if not data.get(f):
            errors.append(f'{f} is required.')
    for f in ['client_code', 'procedure_code', 'technician_code']:
        if data.get(f):
            try:
                int(data[f])
            except ValueError:
                errors.append(f'{f} must be a number.')
    if data.get('date'):
        try:
            datetime.strptime(data['date'], '%d/%m/%Y')
        except ValueError:
            errors.append('Date must be in DD/MM/YYYY format.')

    if errors:
        return jsonify({'errors': errors}), 400

    try:
        conn = get_db()
        cur = conn.cursor()
        cur.execute('SELECT name, surname FROM technicians WHERE technician_code = %s', (int(data['technician_code']),))
        tech = cur.fetchone()
        tech_name = f'{tech[0]} {tech[1]}' if tech else ''

        cur.execute('''
            INSERT INTO reservations (client_code, procedure_name, procedure_code,
                technician_name, technician_code, date)
            VALUES (%s, %s, %s, %s, %s, TO_DATE(%s, 'DD/MM/YYYY'))
            RETURNING reservation_code
        ''', (int(data['client_code']), data['procedure_name'],
              int(data['procedure_code']), tech_name,
              int(data['technician_code']), data['date']))
        code = cur.fetchone()[0]

        cur.execute('UPDATE clients SET num_reservations = num_reservations + 1 WHERE client_code = %s',
                    (int(data['client_code']),))
        cur.close(); conn.close()
        return jsonify({'message': 'Reservation created', 'reservation_code': code}), 201
    except Exception as e:
        return jsonify({'errors': [str(e)]}), 500


# ═══════════════════════════════════════════════════════════
#  PROBLEMS API
# ═══════════════════════════════════════════════════════════

@app.route('/api/problems', methods=['GET'])
def get_problems():
    conn = get_db()
    cur = conn.cursor(cursor_factory=RealDictCursor)
    cur.execute('SELECT * FROM problems ORDER BY problem_code')
    probs = cur.fetchall()
    for p in probs:
        if p.get('date'): p['date'] = p['date'].strftime('%d/%m/%Y')
    cur.close(); conn.close()
    return jsonify(probs)


@app.route('/api/problems', methods=['POST'])
def create_problem():
    data = request.json
    errors = []

    required = ['reservation_code', 'client_code', 'technician_code', 'date', 'problem_desc', 'solution_desc', 'result']
    for f in required:
        if not data.get(f) and data.get(f) != False:
            errors.append(f'{f} is required.')
    for f in ['reservation_code', 'client_code', 'technician_code']:
        if data.get(f):
            try:
                int(data[f])
            except ValueError:
                errors.append(f'{f} must be a number.')
    if data.get('date'):
        try:
            datetime.strptime(data['date'], '%d/%m/%Y')
        except ValueError:
            errors.append('Date must be in DD/MM/YYYY format.')
    if 'result' in data:
        if str(data['result']).lower() not in ['true', 'false']:
            errors.append('Result must be True or False.')

    if errors:
        return jsonify({'errors': errors}), 400

    try:
        result_bool = str(data['result']).lower() == 'true'
        conn = get_db()
        cur = conn.cursor()
        cur.execute('''
            INSERT INTO problems (reservation_code, client_code, technician_code,
                date, problem_desc, solution_desc, result)
            VALUES (%s, %s, %s, TO_DATE(%s, 'DD/MM/YYYY'), %s, %s, %s)
            RETURNING problem_code
        ''', (int(data['reservation_code']), int(data['client_code']),
              int(data['technician_code']), data['date'],
              data['problem_desc'], data['solution_desc'], result_bool))
        code = cur.fetchone()[0]

        cur.execute('UPDATE clients SET num_problems = num_problems + 1 WHERE client_code = %s',
                    (int(data['client_code']),))
        cur.close(); conn.close()
        return jsonify({'message': 'Problem created', 'problem_code': code}), 201
    except Exception as e:
        return jsonify({'errors': [str(e)]}), 500


# ═══════════════════════════════════════════════════════════
#  Register admin auth routes and run server
# ═══════════════════════════════════════════════════════════

register_admin_routes(app, get_db)

if __name__ == '__main__':
    port = int(os.environ.get('PORT', 5000))
    app.run(host='0.0.0.0', port=port, debug=True)
