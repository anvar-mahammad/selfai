/**
 * AuthPage.js - Client Login & Registration
 * Switches between login and register forms.
 * On success, stores client info and redirects to booking.
 */

import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { FormField, ErrorBox, SuccessBox } from '../components/FormField';

export default function AuthPage({ onLogin }) {
  const [mode, setMode] = useState('login'); // 'login' or 'register'
  const navigate = useNavigate();

  return (
    <div className="home">
      <div className="home-hero">
        <h1>SelfAI</h1>
        <p>Client Portal</p>
        <div className="card" style={{ maxWidth: 500, margin: '0 auto', textAlign: 'left' }}>
          {/* ── Tab toggle ── */}
          <div style={{ display: 'flex', marginBottom: 20, gap: 10 }}>
            <button
              className={mode === 'login' ? 'btn' : 'refresh-btn'}
              onClick={() => setMode('login')}
              style={{ flex: 1 }}
            >
              Login
            </button>
            <button
              className={mode === 'register' ? 'btn' : 'refresh-btn'}
              onClick={() => setMode('register')}
              style={{ flex: 1 }}
            >
              Register
            </button>
          </div>

          {mode === 'login' ? (
            <LoginForm onLogin={onLogin} navigate={navigate} />
          ) : (
            <RegisterForm onSwitch={() => setMode('login')} />
          )}
        </div>
      </div>
    </div>
  );
}

/**
 * LoginForm - Email + password login
 */
function LoginForm({ onLogin, navigate }) {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [errors, setErrors] = useState([]);

  const submit = async () => {
    setErrors([]);
    const res = await fetch('/api/auth/login', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email, password })
    });
    const json = await res.json();

    if (!res.ok) { setErrors(json.errors); return; }

    // Store client info and redirect to booking
    onLogin(json.client);
    navigate('/client/booking');
  };

  return (
    <>
      <h2 style={{ marginBottom: 15 }}>Login</h2>
      <ErrorBox errors={errors} />
      <div className="form-row">
        <FormField label="Email" value={email} onChange={setEmail} placeholder="your@email.com" required />
      </div>
      <div className="form-row">
        <div className="form-group">
          <label>Password *</label>
          <input
            type="password"
            value={password}
            onChange={e => setPassword(e.target.value)}
            placeholder="Your password"
          />
        </div>
      </div>
      <button className="btn" onClick={submit}>Login</button>
    </>
  );
}

/**
 * RegisterForm - Full client registration with all required fields
 */
function RegisterForm({ onSwitch }) {
  const [form, setForm] = useState({
    name: '', surname: '', email: '', password: '', confirm_password: '',
    phone_num: '', age: '', birthday: '', characteristics_flag: 'Regular'
  });
  const [errors, setErrors] = useState([]);
  const [success, setSuccess] = useState('');

  const set = (key) => (val) => setForm(f => ({ ...f, [key]: val }));

  const submit = async () => {
    setErrors([]); setSuccess('');

    // Client-side password match check
    if (form.password !== form.confirm_password) {
      setErrors(['Passwords do not match.']);
      return;
    }

    const res = await fetch('/api/auth/register', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(form)
    });
    const json = await res.json();

    if (!res.ok) { setErrors(json.errors); return; }

    setSuccess('Registration successful! You can now login.');
    // Switch to login after 2 seconds
    setTimeout(() => onSwitch(), 2000);
  };

  return (
    <>
      <h2 style={{ marginBottom: 15 }}>Register</h2>
      <ErrorBox errors={errors} />
      <SuccessBox message={success} />

      {/* Name fields */}
      <div className="form-row">
        <FormField label="Name" value={form.name} onChange={set('name')} placeholder="First name" required />
        <FormField label="Surname" value={form.surname} onChange={set('surname')} placeholder="Last name" required />
      </div>

      {/* Email & password */}
      <div className="form-row">
        <FormField label="Email" value={form.email} onChange={set('email')} placeholder="your@email.com" required />
      </div>
      <div className="form-row">
        <div className="form-group">
          <label>Password * (min 6 chars)</label>
          <input type="password" value={form.password} onChange={e => set('password')(e.target.value)} placeholder="Password" />
        </div>
        <div className="form-group">
          <label>Confirm Password *</label>
          <input type="password" value={form.confirm_password} onChange={e => set('confirm_password')(e.target.value)} placeholder="Confirm password" />
        </div>
      </div>

      {/* Contact & personal info */}
      <div className="form-row">
        <FormField label="Phone Number" value={form.phone_num} onChange={set('phone_num')} placeholder="e.g. 050-1234567" required />
        <FormField label="Age" value={form.age} onChange={set('age')} placeholder="e.g. 30" required />
      </div>
      <div className="form-row">
        <FormField label="Birthday (DD/MM/YYYY)" value={form.birthday} onChange={set('birthday')} placeholder="e.g. 25/12/1993" required />
      </div>

      <button className="btn" onClick={submit}>Register</button>
    </>
  );
}
