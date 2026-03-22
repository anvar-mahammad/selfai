/**
 * AdminMenu.js - Admin portal landing page
 * Shows menu cards based on user role.
 * owner: all + user management
 * admin: records, schedule, personnel
 * manager: records, schedule
 * technician: schedule only
 */

import React from 'react';
import { Link, useNavigate } from 'react-router-dom';

const ROLE_HIERARCHY = { owner: 4, admin: 3, manager: 2, technician: 1 };

export default function AdminMenu({ adminUser, onLogout }) {
  const navigate = useNavigate();
  const role = adminUser?.role || 'technician';
  const level = ROLE_HIERARCHY[role] || 1;

  const handleLogout = () => {
    onLogout();
    navigate('/admin/login');
  };

  return (
    <div className="home">
      <div className="home-hero">
        <h1>SelfAI Admin</h1>
        <p>Logged in as <strong>{adminUser?.username}</strong> ({role})</p>
        <div className="home-cards">
          {/* Schedule - everyone */}
          <Link to="/admin/schedule" className="home-card">
            <div className="home-card-icon">📋</div>
            <h3>Schedule View</h3>
            <p>View reservations by technician & date</p>
          </Link>

          {/* Records - manager and above */}
          {level >= 2 && (
            <Link to="/admin/records" className="home-card">
              <div className="home-card-icon">+</div>
              <h3>Add Records</h3>
              <p>Create clients, reservations & problems</p>
            </Link>
          )}

          {/* Personnel - admin and above */}
          {level >= 3 && (
            <Link to="/admin/personnel" className="home-card">
              <div className="home-card-icon">🔒</div>
              <h3>Personnel</h3>
              <p>Manage technicians & working hours</p>
            </Link>
          )}

          {/* User Management - owner only */}
          {level >= 4 && (
            <Link to="/admin/users" className="home-card">
              <div className="home-card-icon">👥</div>
              <h3>User Management</h3>
              <p>Manage admin accounts & roles</p>
            </Link>
          )}
        </div>
        <div style={{ marginTop: 30, display: 'flex', gap: 20, justifyContent: 'center' }}>
          <Link to="/" style={{ color: '#888', fontSize: 14 }}>← Back to Main</Link>
          <button onClick={handleLogout} style={{
            background: 'none', border: 'none', color: '#e94560',
            fontSize: 14, cursor: 'pointer'
          }}>
            Logout
          </button>
        </div>
      </div>
    </div>
  );
}
