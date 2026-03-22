/**
 * ClientForm.js - Form for creating new client records
 * Handles form state, submits to /api/clients, and displays
 * the table of existing clients below the form.
 */

import React, { useState, useEffect } from 'react';
import { FormField, ErrorBox, SuccessBox, DataTable } from '../components/FormField';

// Column definitions for the clients data table
const COLUMNS = [
  { key: 'client_code', label: 'Code' },
  { key: 'name', label: 'Name' },
  { key: 'surname', label: 'Surname' },
  { key: 'phone_num', label: 'Phone' },
  { key: 'age', label: 'Age' },
  { key: 'birthday', label: 'Birthday' },
  { key: 'num_reservations', label: 'Reservations' },
  { key: 'characteristics_flag', label: 'Flag' },
  { key: 'num_problems', label: 'Problems' },
  { key: 'late_time', label: 'Late Time' },
];

// Default empty form values
const INITIAL = {
  name: '', surname: '', phone_num: '', age: '', birthday: '',
  characteristics_flag: '', num_reservations: '0', num_problems: '0', late_time: '0'
};

export default function ClientForm() {
  const [form, setForm] = useState(INITIAL);   // Form field values
  const [errors, setErrors] = useState([]);      // Validation error messages
  const [success, setSuccess] = useState('');     // Success message after creation
  const [data, setData] = useState([]);           // Existing clients for the table

  // Helper: returns a setter function for a specific form field
  // Usage: onChange={set('name')} → updates form.name
  const set = (key) => (val) => setForm(f => ({ ...f, [key]: val }));

  // Fetch all clients from the API
  const load = async () => {
    const res = await fetch('/api/clients');
    setData(await res.json());
  };

  // Load clients when component first mounts
  useEffect(() => { load(); }, []);

  // Submit the form to create a new client
  const submit = async () => {
    setErrors([]); setSuccess('');

    const res = await fetch('/api/clients', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(form)
    });
    const json = await res.json();

    // If server returned errors, display them
    if (!res.ok) { setErrors(json.errors); return; }

    // Success: show message, reset form, reload table
    setSuccess(`Client created with code: ${json.client_code}`);
    setForm(INITIAL);
    load();
    // Auto-hide success message after 4 seconds
    setTimeout(() => setSuccess(''), 4000);
  };

  return (
    <>
      {/* ── Create Form ── */}
      <div className="card">
        <h2>Add New Client</h2>
        <ErrorBox errors={errors} />
        <SuccessBox message={success} />

        {/* Row 1: Name fields */}
        <div className="form-row">
          <FormField label="Name" value={form.name} onChange={set('name')} placeholder="First name" required />
          <FormField label="Surname" value={form.surname} onChange={set('surname')} placeholder="Last name" required />
        </div>

        {/* Row 2: Contact and age */}
        <div className="form-row">
          <FormField label="Phone Number" value={form.phone_num} onChange={set('phone_num')} placeholder="e.g. 050-1234567" required />
          <FormField label="Age" value={form.age} onChange={set('age')} placeholder="e.g. 30" required />
        </div>

        {/* Row 3: Birthday and characteristics */}
        <div className="form-row">
          <FormField label="Birthday (DD/MM/YYYY)" value={form.birthday} onChange={set('birthday')} placeholder="e.g. 25/12/1993" required />
          <FormField label="Characteristics Flag" value={form.characteristics_flag} onChange={set('characteristics_flag')} placeholder="e.g. VIP" required />
        </div>

        {/* Row 4: Counter fields (optional, default to 0) */}
        <div className="form-row">
          <FormField label="Num Reservations" value={form.num_reservations} onChange={set('num_reservations')} placeholder="0" />
          <FormField label="Num Problems" value={form.num_problems} onChange={set('num_problems')} placeholder="0" />
          <FormField label="Late Time" value={form.late_time} onChange={set('late_time')} placeholder="0" />
        </div>

        <button className="btn" onClick={submit}>Add Client</button>
      </div>

      {/* ── Existing Clients Table ── */}
      <DataTable columns={COLUMNS} data={data} onRefresh={load} />
    </>
  );
}
