/**
 * ProblemForm.js - Form for creating new problem records
 * Links a problem to a reservation, client, and technician.
 * Includes description fields and a resolved/unresolved status.
 * The backend increments the client's num_problems counter.
 * Submits to /api/problems.
 */

import React, { useState, useEffect } from 'react';
import { FormField, ErrorBox, SuccessBox, DataTable } from '../components/FormField';

// Column definitions for the problems data table
const COLUMNS = [
  { key: 'problem_code', label: 'Code' },
  { key: 'reservation_code', label: 'Reservation' },
  { key: 'client_code', label: 'Client' },
  { key: 'technician_code', label: 'Technician' },
  { key: 'date', label: 'Date' },
  { key: 'problem_desc', label: 'Problem' },
  { key: 'solution_desc', label: 'Solution' },
  { key: 'result', label: 'Resolved' },
];

// Default empty form values
const INITIAL = {
  reservation_code: '', client_code: '', technician_code: '',
  date: '', problem_desc: '', solution_desc: '', result: ''
};

export default function ProblemForm() {
  const [form, setForm] = useState(INITIAL);
  const [errors, setErrors] = useState([]);
  const [success, setSuccess] = useState('');
  const [data, setData] = useState([]);

  const set = (key) => (val) => setForm(f => ({ ...f, [key]: val }));

  // Fetch all problems from the API
  const load = async () => {
    const res = await fetch('/api/problems');
    setData(await res.json());
  };

  useEffect(() => { load(); }, []);

  // Submit form to create a new problem
  const submit = async () => {
    setErrors([]); setSuccess('');

    const res = await fetch('/api/problems', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(form)
    });
    const json = await res.json();

    if (!res.ok) { setErrors(json.errors); return; }

    setSuccess(`Problem created with code: ${json.problem_code}`);
    setForm(INITIAL);
    load();
    setTimeout(() => setSuccess(''), 4000);
  };

  return (
    <>
      {/* ── Create Form ── */}
      <div className="card">
        <h2>Add New Problem</h2>
        <ErrorBox errors={errors} />
        <SuccessBox message={success} />

        {/* Row 1: Reference codes (must exist in DB) */}
        <div className="form-row">
          <FormField label="Reservation Code" value={form.reservation_code} onChange={set('reservation_code')} placeholder="e.g. 1" required />
          <FormField label="Client Code" value={form.client_code} onChange={set('client_code')} placeholder="e.g. 1" required />
          <FormField label="Technician Code" value={form.technician_code} onChange={set('technician_code')} placeholder="e.g. 1" required />
        </div>

        {/* Row 2: Date and resolved status */}
        <div className="form-row">
          <FormField label="Date (DD/MM/YYYY)" value={form.date} onChange={set('date')} placeholder="e.g. 15/04/2026" required />
          <FormField
            label="Result"
            type="select"
            value={form.result}
            onChange={set('result')}
            options={[
              { value: 'true', label: 'Resolved (True)' },
              { value: 'false', label: 'Unresolved (False)' }
            ]}
            required
          />
        </div>

        {/* Row 3: Problem description (what went wrong) */}
        <div className="form-row">
          <FormField label="Problem Description" type="textarea" value={form.problem_desc} onChange={set('problem_desc')} placeholder="Describe the problem..." required />
        </div>

        {/* Row 4: Solution description (how it was handled) */}
        <div className="form-row">
          <FormField label="Solution Description" type="textarea" value={form.solution_desc} onChange={set('solution_desc')} placeholder="Describe the solution..." required />
        </div>

        <button className="btn" onClick={submit}>Add Problem</button>
      </div>

      {/* ── Existing Problems Table ── */}
      <DataTable columns={COLUMNS} data={data} onRefresh={load} />
    </>
  );
}
