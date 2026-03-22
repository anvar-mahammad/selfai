/**
 * AdminLogin.js - Admin login with MFA
 * No setup flow — accounts are created by the owner.
 */

import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { FormField, ErrorBox } from '../components/FormField';

export default function AdminLogin({ onLogin }) {
  const navigate = useNavigate();
  const [mode, setMode] = useState('login'); // login or mfa
  const [errors, setErrors] = useState([]);

  // Login fields
  const [username, setUsername] = useState('');
  const [password, setPassword] = useState('');

  // MFA fields
  const [mfaCode, setMfaCode] = useState('');
  const [mfaUserId, setMfaUserId] = useState(null);

  // ── Login ──
  const handleLogin = async () => {
    setErrors([]);
    const res = await fetch('/api/admin/login', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ username, password })
    });
    const json = await res.json();
    if (!res.ok) { setErrors(json.errors); return; }

    if (json.needs_mfa) {
      setMfaUserId(json.user_id);
      setMode('mfa');
    } else {
      onLogin(json.token, json.user);
      navigate('/admin');
    }
  };

  // ── MFA ──
  const handleMfa = async () => {
    setErrors([]);
    const res = await fetch('/api/admin/login/mfa', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ user_id: mfaUserId, code: mfaCode })
    });
    const json = await res.json();
    if (!res.ok) { setErrors(json.errors); return; }

    onLogin(json.token, json.user);
    navigate('/admin');
  };

  return (
    <div className="home">
      <div className="home-hero">
        <h1>SelfAI Admin</h1>
        <p style={{ marginBottom: 30 }}>{mode === 'mfa' ? 'MFA Verification' : 'Login'}</p>

        <div className="card" style={{ maxWidth: 400, margin: '0 auto', textAlign: 'left' }}>
          <ErrorBox errors={errors} />

          {mode === 'login' && (
            <>
              <div className="form-row">
                <FormField label="Username" value={username} onChange={setUsername} required />
              </div>
              <div className="form-row">
                <div className="form-group">
                  <label>Password *</label>
                  <input type="password" value={password}
                    onChange={e => setPassword(e.target.value)}
                    onKeyDown={e => e.key === 'Enter' && handleLogin()} />
                </div>
              </div>
              <button className="btn" onClick={handleLogin}>Login</button>
            </>
          )}

          {mode === 'mfa' && (
            <>
              <p style={{ fontSize: 13, color: '#888', marginBottom: 15 }}>
                Enter the 6-digit code from your authenticator app.
              </p>
              <div className="form-row">
                <FormField label="MFA Code" value={mfaCode} onChange={setMfaCode} placeholder="123456" required />
              </div>
              <button className="btn" onClick={handleMfa}>Verify</button>
              <button className="refresh-btn" onClick={() => { setMode('login'); setMfaCode(''); }}
                style={{ marginLeft: 10, marginTop: 8 }}>Back</button>
            </>
          )}
        </div>
      </div>
    </div>
  );
}
