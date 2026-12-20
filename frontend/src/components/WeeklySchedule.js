'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import { useSearchParams, useRouter } from 'next/navigation';

const DAYS = ['Montag', 'Dienstag', 'Mittwoch', 'Donnerstag', 'Freitag', 'Samstag', 'Sonntag'];

export default function WeeklySchedule({ entries = [] }) {
  const searchParams = useSearchParams();
  const router = useRouter();
  const courseSlug = searchParams.get('kurs');

  const [activeDay, setActiveDay] = useState('Montag');
  const [onlyCarmen, setOnlyCarmen] = useState(false);

  // Prüft, ob ein Kurs von Carmen Sinkovicz geleitet wird
  const isCarmenCourse = (entry) => {
    const d = entry.attributes || entry;
    if (d.Teacher) {
      return d.Teacher.is_owner === true;
    }
    return d.Service?.is_carmen_offer === true;
  };

  // 1. Optional nach URL-Parameter (?kurs=...) und Carmen-Toggle filtern
  const visibleEntries = entries.filter((entry) => {
    const d = entry.attributes || entry;
    if (courseSlug && d.Service?.Service_Slug !== courseSlug) {
      return false;
    }
    if (onlyCarmen && !isCarmenCourse(entry)) {
      return false;
    }
    return true;
  });

  // Titel des gefilterten Kurses für das Banner ermitteln
  const activeCourseTitle = courseSlug
    ? (visibleEntries[0]?.attributes || visibleEntries[0])?.Service?.Service_Title || courseSlug
    : null;

  // 2. Nach Wochentag gruppieren und nach Startzeit sortieren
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

  // 3. Sinnvollen Start-Tag wählen:
  //    - Bei aktivem Kursfilter: heute, falls dort ein Termin liegt, sonst der erste Tag mit Termin
  //    - Ohne Kursfilter: immer der heutige Wochentag
  useEffect(() => {
    const todayIndex = new Date().getDay();
    const todayName = DAYS[todayIndex === 0 ? 6 : todayIndex - 1];

    if (courseSlug) {
      const hasToday = entries.some((entry) => {
        const d = entry.attributes || entry;
        return d.Service?.Service_Slug === courseSlug && d.Day === todayName;
      });

      if (hasToday) {
        setActiveDay(todayName);
      } else {
        const firstDayWithCourse = DAYS.find((day) =>
          entries.some((entry) => {
            const d = entry.attributes || entry;
            return d.Service?.Service_Slug === courseSlug && d.Day === day;
          })
        );
        setActiveDay(firstDayWithCourse || todayName);
      }
    } else {
      setActiveDay(todayName);
    }
  }, [courseSlug, entries]);

  if (!entries || entries.length === 0) return null;

  const currentDayCourses = groupedEntries[activeDay] || [];

  return (
    <div className="schedule-wrapper">
      {/* AKTIVER KURSFILTER-BANNER (nur sichtbar bei ?kurs=...) */}
      {courseSlug && (
        <div className="schedule-active-filter">
          <span>
            Gefiltert nach Angebot: <strong>{activeCourseTitle}</strong> ({visibleEntries.length}{' '}
            {visibleEntries.length === 1 ? 'Termin' : 'Termine'} pro Woche)
          </span>
          <button
            type="button"
            className="schedule-reset-btn"
            onClick={() => router.replace('/kursplan', { scroll: false })}
          >
            Alle Kurse anzeigen ✕
          </button>
        </div>
      )}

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
            {courseSlug
              ? `Am ${activeDay} findet „${activeCourseTitle}“ nicht statt. Wähle oben einen markierten Wochentag.`
              : onlyCarmen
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