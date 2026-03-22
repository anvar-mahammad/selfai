/**
 * BookingPage.js - Client booking flow
 * Step 1: Pick a department
 * Step 2: Pick a procedure category
 * Step 3: Pick a procedure (shows price + duration)
 * Step 4: Pick a date from a visual calendar
 * Step 5: Pick an available time slot
 * Step 6: Confirm booking
 */

import React, { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { ErrorBox, SuccessBox } from '../components/FormField';
import Calendar from '../components/Calendar';

export default function BookingPage({ client, onLogout }) {
  const navigate = useNavigate();

  // Redirect if not logged in
  if (!client) {
    navigate('/client');
    return null;
  }

  return (
    <div>
      {/* ── Top bar with client name and logout ── */}
      <div className="top-bar">
        <h2>Book Appointment</h2>
        <div style={{ display: 'flex', gap: 15, alignItems: 'center' }}>
          <span style={{ color: '#aaa', fontSize: 14 }}>
            Welcome, {client.name} {client.surname}
          </span>
          <button onClick={() => { onLogout(); navigate('/client'); }} className="refresh-btn">Logout</button>
        </div>
      </div>

      <div className="page-container">
        <BookingFlow client={client} />
      </div>
    </div>
  );
}

/* ═══════════════════════════════════════════════════════════
   Main Booking Flow
   ═══════════════════════════════════════════════════════════ */
function BookingFlow({ client }) {
  // ── Step state ──
  const [departments, setDepartments] = useState([]);
  const [department, setDepartment] = useState('');
  const [categories, setCategories] = useState([]);
  const [category, setCategory] = useState('');
  const [procedures, setProcedures] = useState([]);
  const [procedure, setProcedure] = useState(null);
  const [date, setDate] = useState('');
  const [slots, setSlots] = useState([]);
  const [selectedSlot, setSelectedSlot] = useState(null);
  const [slotsMessage, setSlotsMessage] = useState('');

  // ── Feedback ──
  const [errors, setErrors] = useState([]);
  const [success, setSuccess] = useState('');
  const [loading, setLoading] = useState(false);

  // ── Load departments on mount ──
  useEffect(() => {
    fetch('/api/procedures/departments')
      .then(r => r.json())
      .then(setDepartments);
  }, []);

  // ── Load categories when department is picked ──
  useEffect(() => {
    if (!department) return;
    setCategory(''); setProcedures([]); setProcedure(null);
    setDate(''); setSlots([]); setSelectedSlot(null); setSlotsMessage('');

    fetch(`/api/procedures/categories?department=${encodeURIComponent(department)}`)
      .then(r => r.json())
      .then(setCategories);
  }, [department]);

  // ── Load procedures when category is picked ──
  useEffect(() => {
    if (!category) return;
    setProcedure(null); setDate(''); setSlots([]);
    setSelectedSlot(null); setSlotsMessage('');

    fetch(`/api/procedures/list?department=${encodeURIComponent(department)}&category=${encodeURIComponent(category)}`)
      .then(r => r.json())
      .then(setProcedures);
  }, [category]);

  // ── Load slots when procedure AND date are picked ──
  useEffect(() => {
    if (!procedure || !date) return;
    setSelectedSlot(null); setSlotsMessage('');
    setLoading(true);

    fetch(`/api/booking/slots?date=${encodeURIComponent(date)}&procedure_code=${procedure.procedure_code}&technician_code=1`)
      .then(r => r.json())
      .then(data => {
        setSlots(data.slots || []);
        setSlotsMessage(data.message || '');
        setLoading(false);
      });
  }, [procedure, date]);

  // ── Confirm booking ──
  const confirmBooking = async () => {
    setErrors([]); setSuccess('');

    const res = await fetch('/api/booking/create', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        client_code: client.client_code,
        procedure_code: procedure.procedure_code,
        technician_code: 1,
        date: date,
        start_time: selectedSlot.start_time
      })
    });
    const json = await res.json();

    if (!res.ok) { setErrors(json.errors); return; }

    setSuccess(`Booking confirmed! ${json.procedure} on ${json.date} at ${json.time} (Code: ${json.reservation_code})`);
    // Reset for new booking
    setDepartment(''); setCategory(''); setProcedure(null);
    setDate(''); setSlots([]); setSelectedSlot(null);
  };

  return (
    <>
      <ErrorBox errors={errors} />
      <SuccessBox message={success} />

      {/* ── Step 1: Pick Department ── */}
      <div className="card">
        <h2>1. Select Department</h2>
        <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
          {departments.map(d => (
            <button
              key={d}
              className={department === d ? 'btn' : 'refresh-btn'}
              onClick={() => setDepartment(d)}
              style={{ padding: '10px 20px' }}
            >
              {d}
            </button>
          ))}
        </div>
      </div>

      {/* ── Step 2: Pick Category ── */}
      {department && categories.length > 0 && (
        <div className="card">
          <h2>2. Select Category</h2>
          <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
            {categories.map(c => (
              <button
                key={c}
                className={category === c ? 'btn' : 'refresh-btn'}
                onClick={() => setCategory(c)}
                style={{ padding: '10px 20px' }}
              >
                {c}
              </button>
            ))}
          </div>
        </div>
      )}

      {/* ── Step 3: Pick Procedure ── */}
      {category && procedures.length > 0 && (
        <div className="card">
          <h2>3. Select Procedure</h2>

          {/* Group by subcategory */}
          {(() => {
            const grouped = {};
            procedures.forEach(p => {
              const key = p.subcategory || 'General';
              if (!grouped[key]) grouped[key] = [];
              grouped[key].push(p);
            });

            return Object.entries(grouped).map(([sub, procs]) => (
              <div key={sub} style={{ marginBottom: 15 }}>
                {sub !== 'General' && (
                  <p style={{ fontSize: 13, color: '#888', marginBottom: 8, fontStyle: 'italic' }}>{sub}</p>
                )}
                <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
                  {procs.map(p => (
                    <button
                      key={p.procedure_code}
                      className={procedure && procedure.procedure_code === p.procedure_code ? 'btn' : 'refresh-btn'}
                      onClick={() => setProcedure(p)}
                      style={{ padding: '10px 16px', textAlign: 'left' }}
                    >
                      <strong>{p.procedure_name}</strong>
                      <br />
                      <span style={{ fontSize: 12 }}>
                        {p.price} {p.price_max ? `- ${p.price_max}` : ''} ₼
                        {p.price_unit ? ` / ${p.price_unit}` : ''}
                        {p.duration_minutes ? ` · ${p.duration_minutes} min` : ''}
                      </span>
                    </button>
                  ))}
                </div>
              </div>
            ));
          })()}
        </div>
      )}

      {/* ── Step 4: Pick Date from Calendar ── */}
      {procedure && (
        <div className="card">
          <h2>4. Select Date</h2>
          <p style={{ fontSize: 14, color: '#666', marginBottom: 12 }}>
            <strong>{procedure.procedure_name}</strong> — {procedure.duration_minutes || 60} min — {procedure.price} ₼
          </p>
          <Calendar selectedDate={date} onSelect={setDate} />
          {date && (
            <p style={{ marginTop: 12, fontSize: 14, color: '#1a1a2e', fontWeight: 600 }}>
              Selected: {date}
            </p>
          )}
        </div>
      )}

      {/* ── Step 5: Pick Time Slot ── */}
      {procedure && date && (
        <div className="card">
          <h2>5. Select Time</h2>

          {loading && <p style={{ color: '#888' }}>Loading available slots...</p>}

          {slotsMessage && <p style={{ color: '#e94560' }}>{slotsMessage}</p>}

          {!loading && slots.length === 0 && !slotsMessage && (
            <p style={{ color: '#888' }}>No available slots for this date.</p>
          )}

          <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap' }}>
            {slots.map(s => (
              <button
                key={s.start_time}
                className={selectedSlot && selectedSlot.start_time === s.start_time ? 'btn' : 'refresh-btn'}
                onClick={() => setSelectedSlot(s)}
                style={{ padding: '8px 14px', fontSize: 14 }}
              >
                {s.display}
              </button>
            ))}
          </div>
        </div>
      )}

      {/* ── Step 6: Confirm ── */}
      {selectedSlot && (
        <div className="card">
          <h2>6. Confirm Booking</h2>
          <div style={{ fontSize: 15, lineHeight: 1.8, marginBottom: 15 }}>
            <p><strong>Date:</strong> {date}</p>
            <p><strong>Procedure:</strong> {procedure.procedure_name}</p>
            <p><strong>Time:</strong> {selectedSlot.display}</p>
            <p><strong>Duration:</strong> {procedure.duration_minutes || 60} min</p>
            <p><strong>Price:</strong> {procedure.price} {procedure.price_max ? `- ${procedure.price_max}` : ''} ₼</p>
            <p><strong>{department === 'Solarium' ? 'Machine' : 'Technician'}:</strong> Dr. Rena Abdullayeva</p>
          </div>
          <button className="btn" onClick={confirmBooking} style={{ fontSize: 16, padding: '14px 40px' }}>
            Confirm Booking
          </button>
        </div>
      )}
    </>
  );
}
