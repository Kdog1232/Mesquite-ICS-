'use client';

import { useEffect, useState, type FormEvent } from 'react';
import type { RosterStudent } from '@/data/students';
import { supabase } from '@/lib/supabase';

type Props = {
  students: RosterStudent[];
  outStudents: RosterStudent[];
  userId: string;
  onChange: () => Promise<boolean>;
};

export function ClassRoster({ students, outStudents, userId, onChange }: Props) {
  const [classes, setClasses] = useState<string[]>([]);
  const [selectedClass, setSelectedClass] = useState('');
  const [name, setName] = useState('');
  const [saving, setSaving] = useState(false);
  const [feedback, setFeedback] = useState<{ text: string; error?: boolean } | null>(null);

  useEffect(() => {
    if (!supabase) return;
    let active = true;
    void supabase.from('teacher_classes').select('class_code').eq('teacher_id', userId).order('class_code')
      .then(({ data, error }) => {
        if (!active) return;
        if (error) {
          setFeedback({ text: 'Unable to load class assignments. Refresh the page to try again.', error: true });
          return;
        }
        setClasses(data.map(row => row.class_code));
        setSelectedClass(data[0]?.class_code ?? '');
      });
    return () => { active = false; };
  }, [userId]);

  async function addStudent(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    const trimmedName = name.trim();
    if (!supabase || saving || !selectedClass || !trimmedName) return;
    setSaving(true);
    setFeedback(null);
    try {
      const { error } = await supabase.from('class_roster').insert({ name: trimmedName, class_code: selectedClass });
      if (error) {
        setFeedback({ text: error.code === '42501' ? 'You can only add students to your assigned classes.' : 'Unable to add the student. Refresh the roster before trying again.', error: true });
        return;
      }
      setName('');
      await onChange();
      setFeedback({ text: `${trimmedName} was added to ${selectedClass}.` });
    } finally {
      setSaving(false);
    }
  }

  async function removeStudent(student: RosterStudent) {
    if (!supabase || saving || !window.confirm(`Remove ${student.name} from ${student.classCode}?`)) return;
    setSaving(true);
    setFeedback(null);
    try {
      const { error } = await supabase.rpc('remove_class_student', { p_student_id: student.id });
      if (error) {
        const message = error.code === '23514' ? 'Check the student back in before removing them.'
          : error.code === '42501' ? 'You can only remove students from your assigned classes.'
          : 'Unable to remove the student. Refresh the roster before trying again.';
        setFeedback({ text: message, error: true });
        return;
      }
      await onChange();
      setFeedback({ text: `${student.name} was removed from ${student.classCode}.` });
    } finally {
      setSaving(false);
    }
  }

  if (!classes.length) return feedback ? <p role="alert" className="mb-4 text-red-800">{feedback.text}</p> : null;

  const classStudents = students.filter(student => student.classCode === selectedClass)
    .sort((a, b) => a.name.localeCompare(b.name));

  return (
    <details className="mb-5 rounded-xl bg-white p-4 shadow-card">
      <summary className="min-h-8 cursor-pointer text-lg font-black text-navy">Manage my class roster</summary>
      <label className="mt-4 flex flex-wrap items-center gap-3 font-bold">
        Class
        <select value={selectedClass} disabled={saving} onChange={event => {
          setSelectedClass(event.target.value);
          setName('');
          setFeedback(null);
        }} className="min-h-11 rounded-lg border border-slate-300 px-3">
          {classes.map(code => <option key={code} value={code}>{code}</option>)}
        </select>
      </label>
      <form onSubmit={addStudent} className="mt-3 flex flex-wrap items-end gap-3">
        <label className="grow font-bold">
          Student name
          <input required maxLength={120} value={name} disabled={saving} onChange={event => setName(event.target.value)}
            className="mt-1 block min-h-11 w-full rounded-lg border border-slate-300 px-3 font-normal" />
        </label>
        <button disabled={saving || !name.trim()} className="min-h-11 rounded-lg bg-navy px-4 font-bold text-white disabled:opacity-50">Add student</button>
      </form>
      {feedback && <p role={feedback.error ? 'alert' : 'status'} className={feedback.error ? 'mt-3 text-red-800' : 'mt-3 text-emerald-800'}>{feedback.text}</p>}
      {classStudents.length ? (
        <ul className="mt-4 divide-y divide-slate-200">
          {classStudents.map(student => {
            const isOut = outStudents.some(outStudent => outStudent.id === student.id);
            return <li key={student.id} className="flex items-center justify-between gap-3 py-2">
              <span>{student.name}</span>
              {isOut ? <span className="text-sm text-slate-600">Check in before removing</span>
                : <button disabled={saving} onClick={() => void removeStudent(student)} aria-label={`Remove ${student.name}`}
                    className="min-h-11 rounded-lg border border-red-200 px-3 font-bold text-red-800 disabled:opacity-50">Remove</button>}
            </li>;
          })}
        </ul>
      ) : <p className="mt-4 text-slate-600">This class has no students yet.</p>}
    </details>
  );
}
