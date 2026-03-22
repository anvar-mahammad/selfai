/**
 * AddRecords.js - Tabbed page for managing all record types
 * Contains a top navigation bar with a back link to home,
 * tab buttons for switching between the four forms,
 * and renders the active form component below.
 */

import React, { useState } from 'react';
import { Link } from 'react-router-dom';
import ClientForm from '../forms/ClientForm';
import TechnicianForm from '../forms/TechnicianForm';
import ReservationForm from '../forms/ReservationForm';
import ProblemForm from '../forms/ProblemForm';

// Tab definitions — key is used for state, label is displayed
const TABS = [
  { key: 'clients', label: 'Clients' },
  { key: 'technicians', label: 'Technicians' },
  { key: 'reservations', label: 'Reservations' },
  { key: 'problems', label: 'Problems' },
];

export default function AddRecords() {
  // Track which tab is currently active (defaults to 'clients')
  const [activeTab, setActiveTab] = useState('clients');

  /**
   * Render the form component that matches the active tab.
   * Each form is its own self-contained component with its own
   * state, API calls, and data table.
   */
  const renderTab = () => {
    switch (activeTab) {
      case 'clients': return <ClientForm />;
      case 'technicians': return <TechnicianForm />;
      case 'reservations': return <ReservationForm />;
      case 'problems': return <ProblemForm />;
      default: return null;
    }
  };

  return (
    <div>
      {/* ── Top bar with title and back navigation ── */}
      <div className="top-bar">
        <h2>Add Records</h2>
        <Link to="/admin">← Back to Admin</Link>
      </div>

      {/* ── Tab buttons for switching between forms ── */}
      <div className="tabs">
        {TABS.map(t => (
          <button
            key={t.key}
            className={activeTab === t.key ? 'active' : ''}
            onClick={() => setActiveTab(t.key)}
          >
            {t.label}
          </button>
        ))}
      </div>

      {/* ── Active form content ── */}
      <div className="page-container">
        {renderTab()}
      </div>
    </div>
  );
}
