/**
 * ReservationForm.js - Admin reservation creation
 * Full flow: Client (by code OR name) → Date (calendar) → Department →
 * Category → Procedure → Technician → Time Slot + Custom Duration → Confirm
 */

import React, { useState, useEffect } from 'react';
import { FormField, ErrorBox, SuccessBox, DataTable } from '../components/FormField';
import Calendar from '../components/Calendar';

const RES_COLUMNS = [
  { key: 'reservation_code', label: 'Code' },
  { key: 'client_code', label: 'Client' },
  { key: 'procedure_name', label: 'Procedure' },
  { key: 'technician_name', label: 'Technician' },
  { key: 'date', label: 'Date' },
  { key: 'start_time', label: 'Start' },
  { key: 'end_time', label: 'End' },
];

export default function ReservationForm() {
  // ── Client lookup ──
  const [clientCode, setClientCode] = useState('');
  const [clientName, setClientName] = useState('');
  const [clientSurname, setClientSurname] = useState('');
  const [clientMatch, setClientMatch] = useState(null);       // matched client object
  const [clientSearchError, setClientSearchError] = useState('');

  // ── Step state ──
  const [date, setDate] = useState('');
  const [departments, setDepartments] = useState([]);
  const [department, setDepartment] = useState('');
  const [categories, setCategories] = useState([]);
  const [category, setCategory] = useState('');
  const [procedures, setProcedures] = useState([]);
  const [procedure, setProcedure] = useState(null);
  const [technicians, setTechnicians] = useState([]);
  const [technician, setTechnician] = useState(null);
  const [slots, setSlots] = useState([]);
  const [selectedSlot, setSelectedSlot] = useState(null);
  const [customDuration, setCustomDuration] = useState('');
  const [slotsMessage, setSlotsMessage] = useState('');
  const [loading, setLoading] = useState(false);

  // ── Feedback ──
  const [errors, setErrors] = useState([]);
  const [success, setSuccess] = useState('');

  // ── Existing reservations ──
  const [data, setData] = useState([]);

  const loadReservations = async () => {
    const res = await fetch('/api/reservations');
    setData(await res.json());
  };

  useEffect(() => { loadReservations(); }, []);

  // ── New client form ──
  const [showNewClient, setShowNewClient] = useState(false);
  const [newClient, setNewClient] = useState({
    name: '', surname: '', phone_num: '', age: '', birthday: '', characteristics_flag: 'Regular'
  });
  const [newClientError, setNewClientError] = useState('');

  // ── Client lookup function ──
  const searchClient = async () => {
    setClientSearchError(''); setClientMatch(null); setShowNewClient(false);

    if (!clientCode && !clientName && !clientSurname) {
      setClientSearchError('Enter a client code, or name and surname.');
      return;
    }

    const params = new URLSearchParams();
    if (clientCode) params.append('code', clientCode);
    if (clientName) params.append('name', clientName);
    if (clientSurname) params.append('surname', clientSurname);

    const res = await fetch(`/api/clients/search?${params.toString()}`);
    const json = await res.json();

    if (!res.ok) { setClientSearchError(json.errors?.[0] || 'Client not found.'); return; }
    if (json.length === 0) {
      setClientSearchError('No client found.');
      // Pre-fill new client form with searched name/surname
      setNewClient(f => ({ ...f, name: clientName || '', surname: clientSurname || '' }));
      return;
    }
    if (json.length > 1) { setClientSearchError(`Found ${json.length} clients. Please use client code to be specific.`); return; }

    setClientMatch(json[0]);
  };

  // ── Create new client ──
  const createNewClient = async () => {
    setNewClientError('');

    const required = ['name', 'surname', 'phone_num', 'age', 'birthday'];
    for (const f of required) {
      if (!newClient[f]) { setNewClientError(`${f} is required.`); return; }
    }

    const res = await fetch('/api/clients', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ ...newClient, num_reservations: '0', num_problems: '0', late_time: '0' })
    });
    const json = await res.json();

    if (!res.ok) { setNewClientError(json.errors?.[0] || 'Failed to create client.'); return; }

    // Auto-select the new client
    setClientMatch({
      client_code: json.client_code,
      name: newClient.name,
      surname: newClient.surname,
      phone_num: newClient.phone_num
    });
    setClientSearchError('');
    setShowNewClient(false);
    setNewClient({ name: '', surname: '', phone_num: '', age: '', birthday: '', characteristics_flag: 'Regular' });
  };

  // ── Load departments on mount ──
  useEffect(() => {
    fetch('/api/procedures/departments').then(r => r.json()).then(setDepartments);
  }, []);

  // ── Reset downstream when date changes ──
  useEffect(() => {
    setSlots([]); setSelectedSlot(null); setSlotsMessage('');
  }, [date]);

  // ── Load categories when department changes ──
  useEffect(() => {
    if (!department) { setCategories([]); return; }
    setCategory(''); setProcedures([]); setProcedure(null);
    setTechnician(null); setSlots([]); setSelectedSlot(null);

    fetch(`/api/procedures/categories?department=${encodeURIComponent(department)}`)
      .then(r => r.json())
      .then(cats => {
        setCategories(cats);
        // Auto-select category if only one exists (e.g. Solarium)
        if (cats.length === 1) {
          setCategory(cats[0]);
        }
      });
  }, [department]);

  // ── Load procedures when category changes ──
  useEffect(() => {
    if (!category) { setProcedures([]); return; }
    setProcedure(null); setTechnician(null); setSlots([]); setSelectedSlot(null);

    fetch(`/api/procedures/list?department=${encodeURIComponent(department)}&category=${encodeURIComponent(category)}`)
      .then(r => r.json()).then(setProcedures);
  }, [category]);

  // ── Load technicians when procedure changes ──
  useEffect(() => {
    if (!procedure) { setTechnicians([]); return; }
    setTechnician(null); setSlots([]); setSelectedSlot(null);
    setCustomDuration(String(procedure.duration_minutes || 60));

    fetch(`/api/technicians?department=${encodeURIComponent(department)}`)
      .then(r => r.json()).then(setTechnicians);
  }, [procedure]);

  // ── Load slots when technician + date + duration set ──
  useEffect(() => {
    if (!technician || !date || !procedure) { setSlots([]); return; }
    const dur = parseInt(customDuration);
    if (!dur || dur <= 0) { setSlots([]); return; }
    setSelectedSlot(null); setSlotsMessage('');
    setLoading(true);

    fetch(`/api/booking/slots?date=${encodeURIComponent(date)}&procedure_code=${procedure.procedure_code}&technician_code=${technician.technician_code}&duration=${dur}`)
      .then(r => r.json())
      .then(d => {
        setSlots(d.slots || []);
        setSlotsMessage(d.message || '');
        setLoading(false);
      });
  }, [technician, date, customDuration]);

  // ── Submit ──
  const submit = async () => {
    setErrors([]); setSuccess('');

    if (!clientMatch) { setErrors(['Please search and select a client first.']); return; }
    if (!date) { setErrors(['Please select a date.']); return; }
    if (!procedure) { setErrors(['Please select a procedure.']); return; }
    if (!technician) { setErrors(['Please select a technician.']); return; }
    if (!selectedSlot) { setErrors(['Please select a time slot.']); return; }

    const dur = parseInt(customDuration) || procedure.duration_minutes || 60;

    const res = await fetch('/api/booking/create', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        client_code: clientMatch.client_code,
        procedure_code: procedure.procedure_code,
        technician_code: technician.technician_code,
        date: date,
        start_time: selectedSlot.start_time,
        custom_duration: dur
      })
    });
    const json = await res.json();
    if (!res.ok) { setErrors(json.errors); return; }

    setSuccess(`Reservation created! ${json.procedure} on ${json.date} at ${json.time} for ${clientMatch.name} ${clientMatch.surname} (Code: ${json.reservation_code})`);
    // Reset
    setClientCode(''); setClientName(''); setClientSurname('');
    setClientMatch(null); setShowNewClient(false);
    setNewClient({ name: '', surname: '', phone_num: '', age: '', birthday: '', characteristics_flag: 'Regular' });
    setDate(''); setDepartment(''); setCategory('');
    setProcedure(null); setTechnician(null); setSlots([]);
    setSelectedSlot(null); setCustomDuration('');
    loadReservations();
    setTimeout(() => setSuccess(''), 5000);
  };

  return (
    <>
      <ErrorBox errors={errors} />
      <SuccessBox message={success} />

      {/* ── Client Lookup ── */}
      <div className="card">
        <h2>Client</h2>
        <p style={{ fontSize: 13, color: '#888', marginBottom: 12 }}>Search by code, or by name and surname, or both.</p>
        <div className="form-row">
          <FormField label="Client Code" value={clientCode} onChange={setClientCode} placeholder="e.g. 1" />
          <FormField label="Name" value={clientName} onChange={setClientName} placeholder="First name" />
          <FormField label="Surname" value={clientSurname} onChange={setClientSurname} placeholder="Last name" />
        </div>
        <button className="refresh-btn" onClick={searchClient} style={{ padding: '8px 20px', fontSize: 14 }}>
          Search Client
        </button>

        {clientSearchError && (
          <div style={{ marginTop: 10 }}>
            <p style={{ color: '#e94560', fontSize: 14 }}>{clientSearchError}</p>
            {!clientMatch && !showNewClient && (
              <button
                className="btn"
                onClick={() => setShowNewClient(true)}
                style={{ marginTop: 8, fontSize: 13, padding: '8px 16px' }}
              >
                + Create New Client
              </button>
            )}
          </div>
        )}

        {/* ── New Client Form ── */}
        {showNewClient && (
          <div style={{
            marginTop: 12, padding: 16, background: '#f9f9f9',
            borderRadius: 8, border: '1px solid #e0e0e0'
          }}>
            <h3 style={{ fontSize: 16, marginBottom: 12, color: '#1a1a2e' }}>Create New Client</h3>
            {newClientError && <p style={{ color: '#e94560', fontSize: 14, marginBottom: 10 }}>{newClientError}</p>}
            <div className="form-row">
              <FormField label="Name" value={newClient.name} onChange={v => setNewClient(f => ({...f, name: v}))} placeholder="First name" required />
              <FormField label="Surname" value={newClient.surname} onChange={v => setNewClient(f => ({...f, surname: v}))} placeholder="Last name" required />
            </div>
            <div className="form-row">
              <FormField label="Phone Number" value={newClient.phone_num} onChange={v => setNewClient(f => ({...f, phone_num: v}))} placeholder="e.g. 050-1234567" required />
              <FormField label="Age" value={newClient.age} onChange={v => setNewClient(f => ({...f, age: v}))} placeholder="e.g. 30" required />
            </div>
            <div className="form-row">
              <FormField label="Birthday (DD/MM/YYYY)" value={newClient.birthday} onChange={v => setNewClient(f => ({...f, birthday: v}))} placeholder="e.g. 25/12/1993" required />
              <FormField label="Characteristics" value={newClient.characteristics_flag} onChange={v => setNewClient(f => ({...f, characteristics_flag: v}))} placeholder="e.g. Regular, VIP" />
            </div>
            <div style={{ display: 'flex', gap: 10 }}>
              <button className="btn" onClick={createNewClient} style={{ fontSize: 13, padding: '8px 20px' }}>
                Create & Select
              </button>
              <button className="refresh-btn" onClick={() => setShowNewClient(false)} style={{ padding: '8px 16px' }}>
                Cancel
              </button>
            </div>
          </div>
        )}

        {clientMatch && (
          <div style={{
            marginTop: 12, padding: '10px 14px', background: '#e0ffe0',
            borderRadius: 6, border: '1px solid #27ae60', fontSize: 14
          }}>
            <strong>Found:</strong> {clientMatch.name} {clientMatch.surname}
            <span style={{ color: '#888', marginLeft: 8 }}>(#{clientMatch.client_code})</span>
            <span style={{ color: '#888', marginLeft: 8 }}>Phone: {clientMatch.phone_num || '—'}</span>
          </div>
        )}
      </div>

      {/* ── 1. Date ── */}
      {clientMatch && (
        <div className="card">
          <h2>1. Select Date</h2>
          <Calendar selectedDate={date} onSelect={setDate} disablePast={false} disableSundays={false} />
          {date && <p style={{ marginTop: 10, fontSize: 14, color: '#1a1a2e', fontWeight: 600 }}>Selected: {date}</p>}
        </div>
      )}

      {/* ── 2. Department ── */}
      {clientMatch && date && (
        <div className="card">
          <h2>2. Select Department</h2>
          <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
            {departments.map(d => (
              <button key={d} className={department === d ? 'btn' : 'refresh-btn'} onClick={() => setDepartment(d)} style={{ padding: '10px 20px' }}>
                {d}
              </button>
            ))}
          </div>
        </div>
      )}

      {/* ── 3. Category (hidden if only one) ── */}
      {department && categories.length > 1 && (
        <div className="card">
          <h2>3. Select Category</h2>
          <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
            {categories.map(c => (
              <button key={c} className={category === c ? 'btn' : 'refresh-btn'} onClick={() => setCategory(c)} style={{ padding: '10px 20px' }}>
                {c}
              </button>
            ))}
          </div>
        </div>
      )}

      {/* ── Procedure ── */}
      {category && procedures.length > 0 && (
        <div className="card">
          <h2>{categories.length > 1 ? '4' : '3'}. Select Procedure</h2>
          <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
            {procedures.map(p => (
              <button
                key={p.procedure_code}
                className={procedure && procedure.procedure_code === p.procedure_code ? 'btn' : 'refresh-btn'}
                onClick={() => setProcedure(p)}
                style={{ padding: '10px 16px', textAlign: 'left' }}
              >
                <strong>{p.procedure_name}</strong><br />
                <span style={{ fontSize: 12 }}>
                  {p.price}{p.price_max ? ` - ${p.price_max}` : ''} ₼
                  {p.price_unit ? ` / ${p.price_unit}` : ''}
                  {p.duration_minutes ? ` · ${p.duration_minutes} min` : ''}
                </span>
              </button>
            ))}
          </div>
        </div>
      )}

      {/* ── Technician / Machine ── */}
      {procedure && technicians.length > 0 && (
        <div className="card">
          <h2>{categories.length > 1 ? '5' : '4'}. Select {department === 'Solarium' ? 'Machine' : 'Technician'}</h2>
          <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
            {technicians.map(t => (
              <button
                key={t.technician_code}
                className={technician && technician.technician_code === t.technician_code ? 'btn' : 'refresh-btn'}
                onClick={() => setTechnician(t)}
                style={{ padding: '10px 16px', textAlign: 'left' }}
              >
                <strong>{t.name} {t.surname}</strong><br />
                <span style={{ fontSize: 12 }}>#{t.technician_code}</span>
              </button>
            ))}
          </div>
        </div>
      )}

      {/* ── Time Slot + Duration ── */}
      {technician && date && procedure && (
        <div className="card">
          <h2>{categories.length > 1 ? '6' : '5'}. Select Time & Duration</h2>
          <div style={{ marginBottom: 16, display: 'flex', alignItems: 'center', gap: 12, flexWrap: 'wrap' }}>
            <div className="form-group" style={{ maxWidth: 200, flex: 'none' }}>
              <label>Allocate time (minutes)</label>
              <input
                type="text"
                value={customDuration}
                onChange={e => setCustomDuration(e.target.value)}
                placeholder={String(procedure.duration_minutes || 60)}
              />
            </div>
            <div style={{ fontSize: 13, color: '#888', paddingTop: 20 }}>
              Recommended: <strong style={{ color: '#e94560' }}>{procedure.duration_minutes || '—'} min</strong> for {procedure.procedure_name}
            </div>
          </div>

          {loading && <p style={{ color: '#888' }}>Loading slots...</p>}
          {slotsMessage && <p style={{ color: '#e94560' }}>{slotsMessage}</p>}
          {!loading && slots.length === 0 && !slotsMessage && (
            <p style={{ color: '#888' }}>No available slots for this technician on this date.</p>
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

      {/* ── Confirm ── */}
      {selectedSlot && (
        <div className="card">
          <h2>{categories.length > 1 ? '7' : '6'}. Confirm Reservation</h2>
          <div style={{ fontSize: 15, lineHeight: 1.8, marginBottom: 15 }}>
            <p><strong>Client:</strong> {clientMatch.name} {clientMatch.surname} (#{clientMatch.client_code})</p>
            <p><strong>Date:</strong> {date}</p>
            <p><strong>Procedure:</strong> {procedure.procedure_name}</p>
            <p><strong>Time:</strong> {selectedSlot.start_time} — {(() => {
              const dur = parseInt(customDuration) || procedure.duration_minutes || 60;
              const parts = selectedSlot.start_time.split(':');
              const endMin = parseInt(parts[0]) * 60 + parseInt(parts[1]) + dur;
              return `${String(Math.floor(endMin / 60)).padStart(2, '0')}:${String(endMin % 60).padStart(2, '0')}`;
            })()}</p>
            <p><strong>Duration:</strong> {customDuration || procedure.duration_minutes || 60} min
              {parseInt(customDuration) !== procedure.duration_minutes && procedure.duration_minutes && (
                <span style={{ color: '#e94560', fontSize: 13 }}> (recommended: {procedure.duration_minutes} min)</span>
              )}
            </p>
            <p><strong>Price:</strong> {procedure.price}{procedure.price_max ? ` - ${procedure.price_max}` : ''} ₼</p>
            <p><strong>{department === 'Solarium' ? 'Machine' : 'Technician'}:</strong> {technician.name} {technician.surname}</p>
          </div>
          <button className="btn" onClick={submit} style={{ fontSize: 16, padding: '14px 40px' }}>
            Create Reservation
          </button>
        </div>
      )}

      {/* ── Existing Reservations ── */}
      <DataTable columns={RES_COLUMNS} data={data} onRefresh={loadReservations} />
    </>
  );
}
