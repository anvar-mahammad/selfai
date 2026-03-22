/**
 * App.js - Main application entry point
 * Admin portal is gated behind login + MFA.
 * Role-based access:
 *   owner: full access + user management
 *   admin: personnel, schedule, records
 *   manager: schedule, records (create reservations)
 *   technician: schedule (read-only)
 */

import React, { useState, useEffect } from 'react';
import { BrowserRouter as Router, Routes, Route, Link, Navigate } from 'react-router-dom';
import AdminLogin from './pages/AdminLogin';
import AdminMenu from './pages/AdminMenu';
import AddRecords from './pages/AddRecords';
import SchedulePage from './pages/SchedulePage';
import PersonnelPage from './pages/PersonnelPage';
import UserManagement from './pages/UserManagement';
import AuthPage from './pages/AuthPage';
import BookingPage from './pages/BookingPage';
import './App.css';

function HomePage() {
  return (
    <div className="home">
      <div className="home-hero">
        <h1>SelfAI</h1>
        <p>Management System</p>
        <div className="home-cards">
          <Link to="/admin" className="home-card">
            <div className="home-card-icon">🔧</div>
            <h3>Admin Panel</h3>
            <p>Internal staff management</p>
          </Link>
          <Link to="/client" className="home-card">
            <div className="home-card-icon">📅</div>
            <h3>Client Portal</h3>
            <p>Login & book appointments</p>
          </Link>
        </div>
      </div>
    </div>
  );
}

/**
 * ProtectedRoute - Only renders children if admin is logged in
 * and has the minimum required role.
 */
function ProtectedRoute({ children, adminUser, minRole, token }) {
  const ROLE_HIERARCHY = { owner: 4, admin: 3, manager: 2, technician: 1 };

  if (!token || !adminUser) {
    return <Navigate to="/admin/login" />;
  }

  if (ROLE_HIERARCHY[adminUser.role] < ROLE_HIERARCHY[minRole]) {
    return (
      <div className="home">
        <div className="home-hero">
          <h1>Access Denied</h1>
          <p>You don't have permission to access this page.</p>
          <Link to="/admin" style={{ color: '#e94560', marginTop: 20, display: 'inline-block' }}>← Back to Admin</Link>
        </div>
      </div>
    );
  }

  return children;
}

function App() {
  // ── Client auth state ──
  const [client, setClient] = useState(null);

  // ── Admin auth state ──
  const [adminToken, setAdminToken] = useState(() => localStorage.getItem('adminToken'));
  const [adminUser, setAdminUser] = useState(() => {
    const stored = localStorage.getItem('adminUser');
    return stored ? JSON.parse(stored) : null;
  });

  const handleAdminLogin = (token, user) => {
    setAdminToken(token);
    setAdminUser(user);
    localStorage.setItem('adminToken', token);
    localStorage.setItem('adminUser', JSON.stringify(user));
  };

  const handleAdminLogout = () => {
    setAdminToken(null);
    setAdminUser(null);
    localStorage.removeItem('adminToken');
    localStorage.removeItem('adminUser');
  };

  return (
    <Router>
      <Routes>
        {/* ── Home ── */}
        <Route path="/" element={<HomePage />} />

        {/* ── Admin Login ── */}
        <Route path="/admin/login" element={<AdminLogin onLogin={handleAdminLogin} />} />

        {/* ── Admin routes (protected) ── */}
        <Route path="/admin" element={
          <ProtectedRoute adminUser={adminUser} token={adminToken} minRole="technician">
            <AdminMenu adminUser={adminUser} onLogout={handleAdminLogout} />
          </ProtectedRoute>
        } />

        <Route path="/admin/records" element={
          <ProtectedRoute adminUser={adminUser} token={adminToken} minRole="manager">
            <AddRecords adminToken={adminToken} adminUser={adminUser} onLogout={handleAdminLogout} />
          </ProtectedRoute>
        } />

        <Route path="/admin/schedule" element={
          <ProtectedRoute adminUser={adminUser} token={adminToken} minRole="technician">
            <SchedulePage adminToken={adminToken} adminUser={adminUser} onLogout={handleAdminLogout} />
          </ProtectedRoute>
        } />

        <Route path="/admin/personnel" element={
          <ProtectedRoute adminUser={adminUser} token={adminToken} minRole="admin">
            <PersonnelPage adminToken={adminToken} adminUser={adminUser} onLogout={handleAdminLogout} />
          </ProtectedRoute>
        } />

        <Route path="/admin/users" element={
          <ProtectedRoute adminUser={adminUser} token={adminToken} minRole="owner">
            <UserManagement adminToken={adminToken} />
          </ProtectedRoute>
        } />

        {/* ── Client routes ── */}
        <Route path="/client" element={<AuthPage onLogin={(c) => setClient(c)} />} />
        <Route path="/client/booking" element={<BookingPage client={client} onLogout={() => setClient(null)} />} />
      </Routes>
    </Router>
  );
}

export default App;
