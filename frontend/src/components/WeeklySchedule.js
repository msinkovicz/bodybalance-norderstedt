'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';

const DAYS = ['Montag', 'Dienstag', 'Mittwoch', 'Donnerstag', 'Freitag', 'Samstag', 'Sonntag'];

export default function WeeklySchedule({ entries = [] }) {
  const [activeDay, setActiveDay] = useState('Montag');
  const [onlyCarmen, setOnlyCarmen] = useState(false);

  // Beim Laden im Browser automatisch den heutigen Wochentag vorauswählen
  useEffect(() => {
    const todayIndex = new Date().getDay();
    const adjustedIndex = todayIndex === 0 ? 6 : todayIndex - 1;
    setActiveDay(DAYS[adjustedIndex]);
  }, []);

  if (!entries || entries.length === 0) return null;

  // Prüft, ob ein Kurs von Carmen Sinkovicz geleitet wird
  const isCarmenCourse = (entry) => {
    const d = entry.attributes || entry;
    if (d.Teacher) {
      return d.Teacher.is_owner === true;
    }
    return d.Service?.is_carmen_offer === true;
  };

  // Optional auf Carmens Kurse filtern
  const visibleEntries = onlyCarmen
    ? entries.filter((entry) => isCarmenCourse(entry))
    : entries;

  // Nach Wochentag gruppieren und nach Startzeit sortieren
  const groupedEntries = DAYS.reduce((acc, day) => {
    acc[day] = visibleEntries
      .filter((entry) => (entry.Day || entry.attributes?.Day) === day)
      .sort((a, b) => {
        const startA = (a.attributes || a).Time_Start || '';
        const startB = (b.attributes || b).Time_Start || '';
        return startA.localeCompare(startB);
      });
    return acc;
  }, {});

  const currentDayCourses = groupedEntries[activeDay] || [];

  return (
    <div className="schedule-wrapper">
      {/* FILTER- & LEGENDEN-LEISTE */}
      <div className="schedule-toolbar">
        <div className="schedule-legend">
          <span className="legend-item">
            <span className="legend-dot legend-dot-carmen" />
            bodybalance (Carmen Sinkovicz)
          </span>
          <span className="legend-item">
            <span className="legend-dot legend-dot-partner" />
            Selbstständige Partner im Haus
          </span>
        </div>

        <label className="carmen-toggle">
          <input
            type="checkbox"
            checked={onlyCarmen}
            onChange={(e) => setOnlyCarmen(e.target.checked)}
          />
          <span>
            <strong>Nur Kurse von Carmen</strong>
          </span>
        </label>
      </div>

      {/* WOCHENTAGS-TABS */}
      <div className="schedule-days-nav" role="tablist" aria-label="Wochentage">
        {DAYS.map((day) => {
          const count = groupedEntries[day]?.length || 0;
          return (
            <button
              key={day}
              type="button"
              role="tab"
              aria-selected={activeDay === day}
              className={`schedule-day-tab ${activeDay === day ? 'active' : ''} ${count === 0 ? 'empty' : ''}`}
              onClick={() => setActiveDay(day)}
            >
              <span>{day}</span>
              <span className="schedule-day-count">{count}</span>
            </button>
          );
        })}
      </div>

      {/* KURSLISTE FÜR DEN GEWÄHLTEN TAG */}
      <div className="schedule-day-panel">
        <h2 className="schedule-day-heading">{activeDay}</h2>

        {currentDayCourses.length === 0 ? (
          <div className="schedule-empty-day">
            {onlyCarmen
              ? `Am ${activeDay} finden aktuell keine eigenen Kurse von Carmen statt.`
              : `Am ${activeDay} sind aktuell keine Kurse eingetragen.`}
          </div>
        ) : (
          <div className="schedule-list">
            {currentDayCourses.map((item) => {
              const d = item.attributes || item;
              const isCarmen = isCarmenCourse(item);
              const teacher = d.Teacher;
              const teacherName = teacher?.Team_Name || teacher?.Name;
              const teacherHref = teacher?.is_owner
                ? '/ueber-carmen'
                : teacher?.Team_Slug
                  ? `/partner-im-haus/${teacher.Team_Slug}`
                  : null;

              return (
                <article
                  key={item.documentId || item.id}
                  className={`schedule-card ${isCarmen ? 'schedule-card-carmen' : 'schedule-card-partner'}`}
                >
                  {/* UHRZEIT */}
                  <div className="schedule-card-time">
                    <span className="time-range">
                      {d.Time_Start?.slice(0, 5)} – {d.Time_End?.slice(0, 5)}
                    </span>
                    <span className="time-unit">Uhr</span>
                  </div>

                  {/* KURS-DETAILS */}
                  <div className="schedule-card-info">
                    <div className="schedule-card-top">
                      <span className={`schedule-provider-badge ${isCarmen ? 'badge-carmen' : 'badge-partner'}`}>
                        {isCarmen ? 'bodybalance · Carmen' : 'Partner-Kurs'}
                      </span>
                    </div>

                    <h3 className="schedule-card-title">
                      {d.Service?.Service_Slug ? (
                        <Link href={`/angebote/${d.Service.Service_Slug}`}>
                          {d.Course_Title || d.Service.Service_Title}
                        </Link>
                      ) : (
                        <span>{d.Course_Title || d.Service?.Service_Title || 'Kurs'}</span>
                      )}
                    </h3>

                    {d.Audience && (
                      <p className="schedule-card-audience">{d.Audience}</p>
                    )}
                  </div>

                  {/* KURSLEITUNG & DIREKTLINK */}
                  <div className="schedule-card-teacher">
                    {teacherName && (
                      <div className="teacher-box">
                        <span className="teacher-label">Kursleitung</span>
                        {teacherHref ? (
                          <Link href={teacherHref} className="teacher-link">
                            {teacherName} →
                          </Link>
                        ) : (
                          <span className="teacher-name">{teacherName}</span>
                        )}
                      </div>
                    )}
                  </div>
                </article>
              );
            })}
          </div>
        )}
      </div>
    </div>
  );
}