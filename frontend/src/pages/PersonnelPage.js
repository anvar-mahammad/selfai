/**
 * PersonnelPage.js - Admin personnel management
 * View, edit, and delete technician records.
 * Future: will be locked behind high-privilege access.
 */

import React, { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import { FormField, ErrorBox, SuccessBox } from '../components/FormField';

export default function PersonnelPage() {
  const [technicians, setTechnicians] = useState([]);
  const [editing, setEditing] = useState(null);       // technician_code being edited
  const [editForm, setEditForm] = useState({});        // form data for editing
  const [addForm, setAddForm] = useState({ name: '', surname: '', phone_num: '' });
  const [errors, setErrors] = useState([]);
  const [success, setSuccess] = useState('');
  const [showAdd, setShowAdd] = useState(false);

  // ── Load all technicians ──
  const load = async () => {
    const res = await fetch('/api/technicians');
    const data = await res.json();

    // Load working hours for each technician
    const withHours = await Promise.all(data.map(async (t) => {
      const hRes = await fetch(`/api/technicians/${t.technician_code}/hours`);
      const hours = await hRes.json();
      return { ...t, hours };
    }));

    setTechnicians(withHours);
  };

  useEffect(() => { load(); }, []);

  // ── Start editing a technician ──
  const startEdit = (tech) => {
    setEditing(tech.technician_code);
    setEditForm({
      name: tech.name,
      surname: tech.surname,
      phone_num: tech.phone_num || '',
      hours: tech.hours || []
    });
    setErrors([]); setSuccess('');
  };

  // ── Cancel editing ──
  const cancelEdit = () => {
    setEditing(null);
    setEditForm({});
  };

  // ── Save edited technician ──
  const saveEdit = async () => {
    setErrors([]); setSuccess('');

    const res = await fetch(`/api/technicians/${editing}`, {
      method: 'PUT',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(editForm)
    });
    const json = await res.json();

    if (!res.ok) { setErrors(json.errors); return; }

    setSuccess(`${editForm.name} ${editForm.surname} updated successfully.`);
    setEditing(null);
    load();
    setTimeout(() => setSuccess(''), 4000);
  };

  // ── Delete technician ──
  const deleteTech = async (code, name) => {
    if (!window.confirm(`Are you sure you want to delete ${name}? This cannot be undone.`)) return;

    setErrors([]); setSuccess('');

    const res = await fetch(`/api/technicians/${code}`, { method: 'DELETE' });
    const json = await res.json();

    if (!res.ok) { setErrors(json.errors); return; }

    setSuccess(`${name} deleted.`);
    load();
    setTimeout(() => setSuccess(''), 4000);
  };

  // ── Add new technician ──
  const addTech = async () => {
    setErrors([]); setSuccess('');

    const res = await fetch('/api/technicians', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(addForm)
    });
    const json = await res.json();

    if (!res.ok) { setErrors(json.errors); return; }

    setSuccess(`Technician created with code: ${json.technician_code}`);
    setAddForm({ name: '', surname: '', phone_num: '' });
    setShowAdd(false);
    load();
    setTimeout(() => setSuccess(''), 4000);
  };

  // ── Update working hours in edit form ──
  const updateHour = (dayIndex, field, value) => {
    setEditForm(f => {
      const hours = [...(f.hours || [])];
      const existing = hours.find(h => h.day_of_week === dayIndex);
      if (existing) {
        existing[field] = value;
      } else {
        hours.push({
          day_of_week: dayIndex,
          start_time: '08:00',
          end_time: '21:00',
          is_working: true,
          [field]: value
        });
      }
      return { ...f, hours };
    });
  };

  const dayNames = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];

  return (
    <div>
      <div className="top-bar">
        <h2>🔒 Personnel Management</h2>
        <Link to="/admin">← Back to Admin</Link>
      </div>

      <div className="page-container">
        <ErrorBox errors={errors} />
        <SuccessBox message={success} />

        {/* ── Add New Button ── */}
        <div className="card">
          <h2>
            Technicians ({technicians.length})
            <button className="btn" onClick={() => setShowAdd(!showAdd)} style={{ fontSize: 13, padding: '8px 16px' }}>
              {showAdd ? 'Cancel' : '+ Add New'}
            </button>
          </h2>

          {/* ── Add Form ── */}
          {showAdd && (
            <div style={{ padding: '15px 0', borderBottom: '1px solid #eee', marginBottom: 15 }}>
              <div className="form-row">
                <FormField label="Name" value={addForm.name} onChange={v => setAddForm(f => ({...f, name: v}))} placeholder="First name" required />
                <FormField label="Surname" value={addForm.surname} onChange={v => setAddForm(f => ({...f, surname: v}))} placeholder="Last name" required />
                <FormField label="Phone" value={addForm.phone_num} onChange={v => setAddForm(f => ({...f, phone_num: v}))} placeholder="Phone number" required />
              </div>
              <button className="btn" onClick={addTech}>Add Technician</button>
            </div>
          )}

          {/* ── Technician List ── */}
          {technicians.map(tech => (
            <div
              key={tech.technician_code}
              style={{
                padding: '16px 0',
                borderBottom: '1px solid #f0f0f0'
              }}
            >
              {editing === tech.technician_code ? (
                /* ── Edit Mode ── */
                <div>
                  <div className="form-row">
                    <FormField label="Name" value={editForm.name} onChange={v => setEditForm(f => ({...f, name: v}))} required />
                    <FormField label="Surname" value={editForm.surname} onChange={v => setEditForm(f => ({...f, surname: v}))} required />
                    <FormField label="Phone" value={editForm.phone_num} onChange={v => setEditForm(f => ({...f, phone_num: v}))} required />
                  </div>

                  {/* Working Hours */}
                  <div style={{ marginTop: 12 }}>
                    <label style={{ fontSize: 13, fontWeight: 600, color: '#555', marginBottom: 8, display: 'block' }}>
                      Working Hours
                    </label>
                    {dayNames.map((day, i) => {
                      const h = (editForm.hours || []).find(x => x.day_of_week === i) || { start_time: '08:00', end_time: '21:00', is_working: false };
                      return (
                        <div key={i} style={{ display: 'flex', gap: 10, alignItems: 'center', marginBottom: 6, flexWrap: 'wrap' }}>
                          <label style={{ width: 90, fontSize: 13, fontWeight: 600 }}>{day}</label>
                          <label style={{ fontSize: 13, display: 'flex', alignItems: 'center', gap: 4 }}>
                            <input
                              type="checkbox"
                              checked={h.is_working}
                              onChange={e => updateHour(i, 'is_working', e.target.checked)}
                            />
                            Working
                          </label>
                          {h.is_working && (
                            <>
                              <input
                                type="text"
                                value={h.start_time || '08:00'}
                                onChange={e => updateHour(i, 'start_time', e.target.value)}
                                style={{ width: 70, padding: '4px 8px', border: '2px solid #e0e0e0', borderRadius: 4, fontSize: 13 }}
                                placeholder="08:00"
                              />
                              <span style={{ fontSize: 13 }}>to</span>
                              <input
                                type="text"
                                value={h.end_time || '21:00'}
                                onChange={e => updateHour(i, 'end_time', e.target.value)}
                                style={{ width: 70, padding: '4px 8px', border: '2px solid #e0e0e0', borderRadius: 4, fontSize: 13 }}
                                placeholder="21:00"
                              />
                            </>
                          )}
                        </div>
                      );
                    })}
                  </div>

                  <div style={{ display: 'flex', gap: 10, marginTop: 12 }}>
                    <button className="btn" onClick={saveEdit}>Save</button>
                    <button className="refresh-btn" onClick={cancelEdit}>Cancel</button>
                  </div>
                </div>
              ) : (
                /* ── View Mode ── */
                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: 12 }}>
                  <div>
                    <div style={{ fontSize: 16, fontWeight: 600, color: '#1a1a2e' }}>
                      {tech.name} {tech.surname}
                      <span style={{ fontSize: 12, color: '#888', marginLeft: 8 }}>#{tech.technician_code}</span>
                    </div>
                    <div style={{ fontSize: 13, color: '#666', marginTop: 4 }}>
                      Phone: {tech.phone_num || '—'}
                    </div>
                    {/* Show working days summary */}
                    <div style={{ fontSize: 12, color: '#888', marginTop: 4 }}>
                      {tech.hours && tech.hours.filter(h => h.is_working).length > 0 ? (
                        <>
                          Works: {tech.hours
                            .filter(h => h.is_working)
                            .map(h => dayNames[h.day_of_week].slice(0, 3))
                            .join(', ')}
                          {' · '}
                          {tech.hours.find(h => h.is_working)?.start_time || '08:00'} - {tech.hours.find(h => h.is_working)?.end_time || '21:00'}
                        </>
                      ) : (
                        'No working hours set'
                      )}
                    </div>
                  </div>
                  <div style={{ display: 'flex', gap: 8 }}>
                    <button
                      className="refresh-btn"
                      onClick={() => startEdit(tech)}
                      style={{ padding: '6px 14px' }}
                    >
                      Edit
                    </button>
                    <button
                      onClick={() => deleteTech(tech.technician_code, `${tech.name} ${tech.surname}`)}
                      style={{
                        padding: '6px 14px', background: '#e94560', color: '#fff',
                        border: 'none', borderRadius: 4, cursor: 'pointer', fontSize: 13
                      }}
                    >
                      Delete
                    </button>
                  </div>
                </div>
              )}
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
