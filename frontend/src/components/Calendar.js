/**
 * Calendar.js - Reusable calendar component
 * Used by both admin schedule view and client booking page.
 * Shows a month grid with clickable dates.
 * Props:
 *   - selectedDate: string in DD/MM/YYYY format
 *   - onSelect: callback with DD/MM/YYYY string
 *   - disablePast: if true, past dates are greyed out (default true)
 *   - disableSundays: if true, Sundays are greyed out (default true)
 */

import React, { useState } from 'react';

export default function Calendar({ selectedDate, onSelect, disablePast = true, disableSundays = true }) {
  const today = new Date();
  const [viewYear, setViewYear] = useState(today.getFullYear());
  const [viewMonth, setViewMonth] = useState(today.getMonth());

  const dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const monthNames = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  // Get first day of month (0=Sun), adjust to Mon=0
  const firstDay = new Date(viewYear, viewMonth, 1).getDay();
  const startOffset = firstDay === 0 ? 6 : firstDay - 1;

  // Total days in this month
  const daysInMonth = new Date(viewYear, viewMonth + 1, 0).getDate();

  // Navigate months
  const prevMonth = () => {
    if (viewMonth === 0) { setViewYear(y => y - 1); setViewMonth(11); }
    else setViewMonth(m => m - 1);
  };
  const nextMonth = () => {
    if (viewMonth === 11) { setViewYear(y => y + 1); setViewMonth(0); }
    else setViewMonth(m => m + 1);
  };

  // Format date as DD/MM/YYYY
  const formatDate = (d) => {
    const dd = String(d.getDate()).padStart(2, '0');
    const mm = String(d.getMonth() + 1).padStart(2, '0');
    return `${dd}/${mm}/${d.getFullYear()}`;
  };

  const isPast = (day) => {
    if (!disablePast) return false;
    const d = new Date(viewYear, viewMonth, day);
    const t = new Date(today.getFullYear(), today.getMonth(), today.getDate());
    return d < t;
  };

  const isSunday = (day) => {
    if (!disableSundays) return false;
    return new Date(viewYear, viewMonth, day).getDay() === 0;
  };

  const isSelected = (day) => {
    if (!selectedDate) return false;
    const d = new Date(viewYear, viewMonth, day);
    return formatDate(d) === selectedDate;
  };

  const isToday = (day) => {
    return viewYear === today.getFullYear() &&
           viewMonth === today.getMonth() &&
           day === today.getDate();
  };

  // Build grid cells
  const cells = [];
  for (let i = 0; i < startOffset; i++) {
    cells.push(<div key={`empty-${i}`} style={styles.emptyCell} />);
  }
  for (let d = 1; d <= daysInMonth; d++) {
    const past = isPast(d);
    const sunday = isSunday(d);
    const disabled = past || sunday;
    const selected = isSelected(d);
    const todayCell = isToday(d);

    cells.push(
      <div
        key={d}
        onClick={() => {
          if (!disabled) {
            const date = new Date(viewYear, viewMonth, d);
            onSelect(formatDate(date));
          }
        }}
        style={{
          ...styles.cell,
          ...(disabled ? styles.disabled : styles.enabled),
          ...(selected ? styles.selected : {}),
          ...(todayCell && !selected ? styles.today : {}),
        }}
      >
        {d}
      </div>
    );
  }

  return (
    <div style={styles.container}>
      <div style={styles.header}>
        <button onClick={prevMonth} style={styles.navBtn}>◀</button>
        <span style={styles.monthLabel}>{monthNames[viewMonth]} {viewYear}</span>
        <button onClick={nextMonth} style={styles.navBtn}>▶</button>
      </div>
      <div style={styles.grid}>
        {dayNames.map(d => (
          <div key={d} style={styles.dayHeader}>{d}</div>
        ))}
        {cells}
      </div>
    </div>
  );
}

const styles = {
  container: {
    maxWidth: 380, background: '#fff', borderRadius: 10,
    border: '2px solid #e0e0e0', overflow: 'hidden'
  },
  header: {
    display: 'flex', justifyContent: 'space-between', alignItems: 'center',
    padding: '12px 16px', background: '#1a1a2e', color: '#fff'
  },
  navBtn: {
    background: 'none', border: 'none', color: '#fff', fontSize: 16,
    cursor: 'pointer', padding: '4px 10px', borderRadius: 4
  },
  monthLabel: { fontWeight: 600, fontSize: 16 },
  grid: {
    display: 'grid', gridTemplateColumns: 'repeat(7, 1fr)', gap: 2,
    padding: 8
  },
  dayHeader: {
    textAlign: 'center', fontSize: 12, fontWeight: 600, color: '#888',
    padding: '6px 0'
  },
  cell: {
    textAlign: 'center', padding: '10px 0', borderRadius: 6,
    fontSize: 14, cursor: 'pointer', transition: 'all 0.15s'
  },
  emptyCell: { padding: '10px 0' },
  enabled: { color: '#333', cursor: 'pointer' },
  disabled: { color: '#ccc', cursor: 'default', background: 'transparent' },
  selected: { background: '#e94560', color: '#fff', fontWeight: 700 },
  today: { background: '#f0f2f5', fontWeight: 700 }
};
