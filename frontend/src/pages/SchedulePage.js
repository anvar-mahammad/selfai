/**
 * SchedulePage.js - Admin schedule/reservations view
 * Filters: Date → Department (optional) → Category (optional)
 * All filters are dynamic - changing any filter immediately updates results.
 * Shows reservations grouped by technician.
 */

import React, { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import Calendar from '../components/Calendar';

export default function SchedulePage() {
  // ── Filter state ──
  const [departments, setDepartments] = useState([]);
  const [department, setDepartment] = useState('');
  const [categories, setCategories] = useState([]);
  const [category, setCategory] = useState('');
  const [date, setDate] = useState('');

  // ── Results ──
  const [schedule, setSchedule] = useState([]);
  const [loading, setLoading] = useState(false);

  // ── Load departments on mount ──
  useEffect(() => {
    fetch('/api/procedures/departments')
      .then(r => r.json())
      .then(setDepartments);
  }, []);

  // ── Load categories when department changes ──
  useEffect(() => {
    if (!department) { setCategories([]); setCategory(''); return; }
    setCategory('');

    fetch(`/api/procedures/categories?department=${encodeURIComponent(department)}`)
      .then(r => r.json())
      .then(setCategories);
  }, [department]);

  // ── Fetch schedule whenever ANY filter changes ──
  useEffect(() => {
    if (!date) { setSchedule([]); return; }
    setLoading(true);

    const params = new URLSearchParams();
    params.append('date', date);
    if (department) params.append('department', department);
    if (category) params.append('category', category);

    fetch(`/api/schedule?${params.toString()}`)
      .then(r => r.json())
      .then(data => {
        setSchedule(data);
        setLoading(false);
      });
  }, [date, department, category]);

  return (
    <div>
      <div className="top-bar">
        <h2>Schedule View</h2>
        <Link to="/admin">← Back to Admin</Link>
      </div>

      <div className="page-container">
        {/* ── Filters ── */}
        <div className="card">
          <h2>Filters</h2>

          {/* Department */}
          <div style={{ marginBottom: 12 }}>
            <label style={{ fontSize: 13, fontWeight: 600, color: '#555', display: 'block', marginBottom: 6 }}>
              Department
            </label>
            <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap' }}>
              <button
                className={department === '' ? 'btn' : 'refresh-btn'}
                onClick={() => setDepartment('')}
                style={{ padding: '6px 14px', fontSize: 13 }}
              >
                All
              </button>
              {departments.map(d => (
                <button
                  key={d}
                  className={department === d ? 'btn' : 'refresh-btn'}
                  onClick={() => setDepartment(d)}
                  style={{ padding: '6px 14px', fontSize: 13 }}
                >
                  {d}
                </button>
              ))}
            </div>
          </div>

          {/* Category - only shows when department is selected */}
          {department && categories.length > 0 && (
            <div style={{ marginBottom: 12 }}>
              <label style={{ fontSize: 13, fontWeight: 600, color: '#555', display: 'block', marginBottom: 6 }}>
                Category
              </label>
              <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap' }}>
                <button
                  className={category === '' ? 'btn' : 'refresh-btn'}
                  onClick={() => setCategory('')}
                  style={{ padding: '6px 14px', fontSize: 13 }}
                >
                  All
                </button>
                {categories.map(c => (
                  <button
                    key={c}
                    className={category === c ? 'btn' : 'refresh-btn'}
                    onClick={() => setCategory(c)}
                    style={{ padding: '6px 14px', fontSize: 13 }}
                  >
                    {c}
                  </button>
                ))}
              </div>
            </div>
          )}

          {/* Date - Calendar */}
          <div style={{ marginTop: 16 }}>
            <label style={{ fontSize: 13, fontWeight: 600, color: '#555', display: 'block', marginBottom: 6 }}>
              Date *
            </label>
            <Calendar
              selectedDate={date}
              onSelect={setDate}
              disablePast={false}
              disableSundays={false}
            />
            {date && (
              <p style={{ marginTop: 10, fontSize: 14, color: '#1a1a2e', fontWeight: 600 }}>
                Selected: {date}
              </p>
            )}
          </div>
        </div>

        {/* ── Results ── */}
        {loading && <p style={{ color: '#888', padding: 20 }}>Loading schedule...</p>}

        {!loading && date && schedule.length === 0 && (
          <div className="card">
            <p style={{ color: '#888' }}>No reservations found for the selected filters.</p>
          </div>
        )}

        {!loading && schedule.map(group => (
          <div className="card" key={group.technician_code}>
            <h2 style={{ borderBottom: '2px solid #e94560', paddingBottom: 10 }}>
              🩺 {group.technician_name}
              <span style={{ fontSize: 13, color: '#888', fontWeight: 400 }}>
                ({group.reservations.length} appointment{group.reservations.length !== 1 ? 's' : ''})
              </span>
            </h2>

            {group.reservations.map(res => (
              <div
                key={res.reservation_code}
                style={{
                  display: 'flex', flexWrap: 'wrap', gap: 12,
                  padding: '14px 0', borderBottom: '1px solid #f0f0f0',
                  alignItems: 'flex-start'
                }}
              >
                <div style={{
                  background: '#1a1a2e', color: '#fff', borderRadius: 8,
                  padding: '10px 14px', minWidth: 110, textAlign: 'center'
                }}>
                  <div style={{ fontSize: 16, fontWeight: 700 }}>
                    {res.start_time || '—'}
                  </div>
                  <div style={{ fontSize: 11, color: '#aaa' }}>
                    to {res.end_time || '—'}
                  </div>
                  <div style={{ fontSize: 11, color: '#e94560', marginTop: 4 }}>
                    {res.duration_minutes ? `${res.duration_minutes} min` : ''}
                  </div>
                </div>

                <div style={{ flex: 1, minWidth: 200 }}>
                  <div style={{ fontSize: 15, fontWeight: 600, color: '#1a1a2e', marginBottom: 4 }}>
                    {res.procedure_name}
                  </div>
                  <div style={{ fontSize: 14, color: '#555' }}>
                    <strong>Client:</strong> {res.client_name} {res.client_surname}
                    <span style={{ color: '#888', marginLeft: 8 }}>(#{res.client_code})</span>
                  </div>
                  <div style={{ fontSize: 12, color: '#888', marginTop: 2 }}>
                    {res.department} → {res.category}
                  </div>

                  {res.next_appointment ? (
                    <div style={{
                      marginTop: 8, padding: '6px 10px', background: '#f0f2f5',
                      borderRadius: 6, fontSize: 13, color: '#555',
                      borderLeft: '3px solid #e94560'
                    }}>
                      <strong>Next:</strong> {res.next_appointment.procedure} at{' '}
                      <strong>{res.next_appointment.start_time}</strong>
                      {res.next_appointment.technician_code !== res.technician_code ? (
                        <span style={{ color: '#e94560' }}>
                          {' '}with <strong>{res.next_appointment.technician}</strong>
                        </span>
                      ) : (
                        <span style={{ color: '#27ae60' }}> (same technician)</span>
                      )}
                    </div>
                  ) : (
                    <div style={{ marginTop: 8, fontSize: 12, color: '#bbb' }}>
                      No further appointments today
                    </div>
                  )}
                </div>
              </div>
            ))}
          </div>
        ))}
      </div>
    </div>
  );
}
