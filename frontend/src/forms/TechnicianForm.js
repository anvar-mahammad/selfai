/**
 * TechnicianForm.js - Form for creating new technician records
 * Simplest form — only requires name, surname, and phone number.
 * Submits to /api/technicians and displays existing technicians.
 */

import React, { useState, useEffect } from 'react';
import { FormField, ErrorBox, SuccessBox, DataTable } from '../components/FormField';

// Column definitions for the technicians data table
const COLUMNS = [
  { key: 'technician_code', label: 'Code' },
  { key: 'name', label: 'Name' },
  { key: 'surname', label: 'Surname' },
  { key: 'phone_num', label: 'Phone' },
];

export default function TechnicianForm() {
  const [form, setForm] = useState({ name: '', surname: '', phone_num: '' });
  const [errors, setErrors] = useState([]);
  const [success, setSuccess] = useState('');
  const [data, setData] = useState([]);

  // Helper: returns a setter for a specific form field
  const set = (key) => (val) => setForm(f => ({ ...f, [key]: val }));

  // Fetch all technicians from the API
  const load = async () => {
    const res = await fetch('/api/technicians');
    setData(await res.json());
  };

  // Load technicians on first mount
  useEffect(() => { load(); }, []);

  // Submit form to create a new technician
  const submit = async () => {
    setErrors([]); setSuccess('');

    const res = await fetch('/api/technicians', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(form)
    });
    const json = await res.json();

    if (!res.ok) { setErrors(json.errors); return; }

    // Success: show message with the auto-generated code, reset form
    setSuccess(`Technician created with code: ${json.technician_code}`);
    setForm({ name: '', surname: '', phone_num: '' });
    load();
    setTimeout(() => setSuccess(''), 4000);
  };

  return (
    <>
      {/* ── Create Form ── */}
      <div className="card">
        <h2>Add New Technician</h2>
        <ErrorBox errors={errors} />
        <SuccessBox message={success} />

        {/* Row 1: Name fields */}
        <div className="form-row">
          <FormField label="Name" value={form.name} onChange={set('name')} placeholder="First name" required />
          <FormField label="Surname" value={form.surname} onChange={set('surname')} placeholder="Last name" required />
        </div>

        {/* Row 2: Phone */}
        <div className="form-row">
          <FormField label="Phone Number" value={form.phone_num} onChange={set('phone_num')} placeholder="e.g. 050-1234567" required />
        </div>

        <button className="btn" onClick={submit}>Add Technician</button>
      </div>

      {/* ── Existing Technicians Table ── */}
      <DataTable columns={COLUMNS} data={data} onRefresh={load} />
    </>
  );
}
