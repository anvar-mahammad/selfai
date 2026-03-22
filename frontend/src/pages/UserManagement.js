/**
 * UserManagement.js - Owner-only page to create/manage admin accounts
 * Create users with role selection, shows MFA QR for new users.
 */

import React, { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import { FormField, ErrorBox, SuccessBox } from '../components/FormField';

export default function UserManagement({ adminToken }) {
  const [users, setUsers] = useState([]);
  const [errors, setErrors] = useState([]);
  const [success, setSuccess] = useState('');
  const [showAdd, setShowAdd] = useState(false);
  const [newQr, setNewQr] = useState(null); // QR code for newly created user
  const [newMfaSecret, setNewMfaSecret] = useState('');

  // New user form
  const [form, setForm] = useState({
    username: '', email: '', password: '', role: 'manager', technician_code: ''
  });

  // Technicians list for linking technician accounts
  const [technicians, setTechnicians] = useState([]);

  const headers = { 'X-Admin-Token': adminToken };

  const loadUsers = async () => {
    const res = await fetch('/api/admin/users', { headers });
    if (res.ok) setUsers(await res.json());
  };

  const loadTechnicians = async () => {
    const res = await fetch('/api/technicians');
    if (res.ok) setTechnicians(await res.json());
  };

  useEffect(() => { loadUsers(); loadTechnicians(); }, []);

  // ── Create user ──
  const createUser = async () => {
    setErrors([]); setSuccess(''); setNewQr(null);

    const payload = { ...form };
    if (payload.technician_code === '') delete payload.technician_code;
    else payload.technician_code = parseInt(payload.technician_code);

    const res = await fetch('/api/admin/users', {
      method: 'POST', headers: { ...headers, 'Content-Type': 'application/json' },
      body: JSON.stringify(payload)
    });
    const json = await res.json();
    if (!res.ok) { setErrors(json.errors); return; }

    setSuccess(json.message);
    setNewQr(json.qr_code);
    setNewMfaSecret(json.mfa_secret);
    setForm({ username: '', email: '', password: '', role: 'manager', technician_code: '' });
    loadUsers();
  };

  // ── Deactivate user ──
  const deactivateUser = async (id, username) => {
    if (!window.confirm(`Deactivate ${username}?`)) return;
    setErrors([]); setSuccess('');

    const res = await fetch(`/api/admin/users/${id}`, { method: 'DELETE', headers });
    const json = await res.json();
    if (!res.ok) { setErrors(json.errors); return; }

    setSuccess(json.message);
    loadUsers();
  };

  const roleColors = {
    owner: '#e94560', admin: '#1a1a2e', manager: '#16213e', technician: '#888'
  };

  return (
    <div>
      <div className="top-bar">
        <h2>👥 User Management</h2>
        <Link to="/admin">← Back to Admin</Link>
      </div>

      <div className="page-container">
        <ErrorBox errors={errors} />
        <SuccessBox message={success} />

        {/* ── QR Code for newly created user ── */}
        {newQr && (
          <div className="card" style={{ textAlign: 'center' }}>
            <h2>MFA Setup for New User</h2>
            <p style={{ fontSize: 13, color: '#888', marginBottom: 12 }}>
              Share this QR code with the new user. They scan it with their authenticator app.
            </p>
            <img src={newQr} alt="MFA QR" style={{ maxWidth: 200, marginBottom: 12 }} />
            <p style={{ fontSize: 12, color: '#888' }}>
              Manual key: <code style={{ background: '#f0f2f5', padding: '2px 6px', borderRadius: 4 }}>{newMfaSecret}</code>
            </p>
            <button className="refresh-btn" onClick={() => setNewQr(null)} style={{ marginTop: 10 }}>Dismiss</button>
          </div>
        )}

        {/* ── Create New User ── */}
        <div className="card">
          <h2>
            Admin Users ({users.length})
            <button className="btn" onClick={() => setShowAdd(!showAdd)} style={{ fontSize: 13, padding: '8px 16px' }}>
              {showAdd ? 'Cancel' : '+ Create User'}
            </button>
          </h2>

          {showAdd && (
            <div style={{ padding: '15px 0', borderBottom: '1px solid #eee', marginBottom: 15 }}>
              <div className="form-row">
                <FormField label="Username" value={form.username} onChange={v => setForm(f => ({...f, username: v}))} required />
                <FormField label="Email" value={form.email} onChange={v => setForm(f => ({...f, email: v}))} required />
              </div>
              <div className="form-row">
                <div className="form-group">
                  <label>Password * (min 8 chars)</label>
                  <input type="password" value={form.password} onChange={e => setForm(f => ({...f, password: e.target.value}))} />
                </div>
                <FormField label="Role" type="select" value={form.role} onChange={v => setForm(f => ({...f, role: v}))}
                  options={[
                    { value: 'admin', label: 'Admin - Edit technicians, full access' },
                    { value: 'manager', label: 'Manager - Create reservations & records' },
                    { value: 'technician', label: 'Technician - Read-only schedule' }
                  ]} required />
              </div>

              {/* Link to technician record (optional, mainly for technician role) */}
              {form.role === 'technician' && (
                <div className="form-row">
                  <FormField label="Link to Technician" type="select" value={form.technician_code}
                    onChange={v => setForm(f => ({...f, technician_code: v}))}
                    options={technicians.map(t => ({
                      value: String(t.technician_code),
                      label: `${t.name} ${t.surname} (#${t.technician_code})`
                    }))} />
                </div>
              )}

              <button className="btn" onClick={createUser} style={{ fontSize: 13 }}>Create User</button>
            </div>
          )}

          {/* ── User List ── */}
          {users.map(u => (
            <div key={u.id} style={{
              padding: '14px 0', borderBottom: '1px solid #f0f0f0',
              display: 'flex', justifyContent: 'space-between', alignItems: 'center', flexWrap: 'wrap', gap: 10
            }}>
              <div>
                <div style={{ fontSize: 15, fontWeight: 600 }}>
                  {u.username}
                  <span style={{
                    marginLeft: 10, fontSize: 11, padding: '2px 8px', borderRadius: 10,
                    background: roleColors[u.role] || '#888', color: '#fff'
                  }}>
                    {u.role}
                  </span>
                  {!u.is_active && (
                    <span style={{ marginLeft: 8, fontSize: 11, color: '#e94560' }}>DEACTIVATED</span>
                  )}
                </div>
                <div style={{ fontSize: 13, color: '#666', marginTop: 2 }}>
                  {u.email}
                  {u.technician_code && <span style={{ marginLeft: 10 }}>· Technician #{u.technician_code}</span>}
                </div>
                <div style={{ fontSize: 12, color: '#aaa', marginTop: 2 }}>
                  MFA: {u.mfa_enabled ? '✅ Enabled' : '❌ Disabled'}
                  {u.last_login && <span style={{ marginLeft: 10 }}>· Last login: {u.last_login}</span>}
                </div>
              </div>
              {u.is_active && u.role !== 'owner' && (
                <button
                  onClick={() => deactivateUser(u.id, u.username)}
                  style={{
                    padding: '6px 14px', background: '#e94560', color: '#fff',
                    border: 'none', borderRadius: 4, cursor: 'pointer', fontSize: 13
                  }}
                >
                  Deactivate
                </button>
              )}
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
