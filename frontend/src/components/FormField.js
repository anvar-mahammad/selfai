/**
 * FormField.js - Reusable UI components
 * Contains all shared components used across the forms:
 *   - FormField: renders input, select, or textarea fields
 *   - ErrorBox: displays validation error messages
 *   - SuccessBox: displays success confirmation
 *   - DataTable: renders a table of records with refresh button
 */

import React from 'react';

/**
 * FormField - A single form input that adapts to different types.
 * @param {string} label - The label text shown above the field
 * @param {string} type - 'text' (default), 'select', or 'textarea'
 * @param {string} value - Current field value (controlled component)
 * @param {function} onChange - Callback when value changes, receives new value string
 * @param {string} placeholder - Placeholder text for the input
 * @param {array} options - For select type: [{value: 'x', label: 'X'}, ...]
 * @param {boolean} required - If true, shows '*' next to the label
 */
export function FormField({ label, type = 'text', value, onChange, placeholder, options, required }) {
  // Render a dropdown select
  if (type === 'select') {
    return (
      <div className="form-group">
        <label>{label} {required && '*'}</label>
        <select value={value} onChange={e => onChange(e.target.value)}>
          <option value="">-- Select --</option>
          {options.map(o => (
            <option key={o.value} value={o.value}>{o.label}</option>
          ))}
        </select>
      </div>
    );
  }

  // Render a multi-line textarea
  if (type === 'textarea') {
    return (
      <div className="form-group">
        <label>{label} {required && '*'}</label>
        <textarea value={value} onChange={e => onChange(e.target.value)} placeholder={placeholder} />
      </div>
    );
  }

  // Default: render a single-line text input
  return (
    <div className="form-group">
      <label>{label} {required && '*'}</label>
      <input type="text" value={value} onChange={e => onChange(e.target.value)} placeholder={placeholder} />
    </div>
  );
}

/**
 * ErrorBox - Displays a list of validation errors.
 * Renders nothing if the errors array is empty or null.
 * @param {array} errors - Array of error message strings
 */
export function ErrorBox({ errors }) {
  if (!errors || errors.length === 0) return null;
  return (
    <div className="error-box">
      <ul>{errors.map((e, i) => <li key={i}>{e}</li>)}</ul>
    </div>
  );
}

/**
 * SuccessBox - Displays a green success message.
 * Renders nothing if the message is empty or null.
 * @param {string} message - The success message to display
 */
export function SuccessBox({ message }) {
  if (!message) return null;
  return <div className="success-box">{message}</div>;
}

/**
 * DataTable - Displays records in a table with a refresh button.
 * Shows "No records yet" if the data array is empty.
 * @param {array} columns - Column definitions: [{key: 'field_name', label: 'Display Name'}, ...]
 * @param {array} data - Array of row objects, each key matching a column key
 * @param {function} onRefresh - Callback to reload data from the API
 */
export function DataTable({ columns, data, onRefresh }) {
  return (
    <div className="card">
      <h2>
        Records
        <button className="refresh-btn" onClick={onRefresh}>Refresh</button>
      </h2>
      <div className="table-wrap">
        {data.length === 0 ? (
          <p className="empty-msg">No records yet.</p>
        ) : (
          <table>
            <thead>
              <tr>{columns.map(c => <th key={c.key}>{c.label}</th>)}</tr>
            </thead>
            <tbody>
              {data.map((row, i) => (
                <tr key={i}>
                  {columns.map(c => (
                    <td key={c.key}>
                      {/* Safely convert any value to string, handle null/undefined */}
                      {row[c.key] !== null && row[c.key] !== undefined ? String(row[c.key]) : ''}
                    </td>
                  ))}
                </tr>
              ))}
            </tbody>
          </table>
        )}
      </div>
    </div>
  );
}
