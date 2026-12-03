# MESQUITE ICS — Hallway Monitor Tracker

A responsive PK–12 live student status dashboard built with Next.js, React,
TypeScript, Tailwind CSS, and Supabase.

## Setup

Copy `.env.example` to `.env.local` and configure the Supabase and campus
sign-in variables. The Next.js server handles the shared campus login.

For an existing tracker database, apply these migrations in order in the
Supabase SQL Editor before deploying this app version. They depend on the
existing hallway tables and the hallway destinations migration.

1. `supabase/migrations/20261203_teacher_class_rosters.sql` imports the existing
   roster with its original student IDs so hallway status and history stay linked.
   Skip this step if this migration was already applied.
2. `supabase/migrations/20261204_shared_campus_rosters.sql` lets authenticated
   campus staff manage the roster with the shared login.

While the roster table is missing, the tracker uses its pre-migration roster
and displays a setup message. Class editing requires both migrations.

## Manage class rosters

Sign in with the campus password and open **Manage class rosters** on the
hallway dashboard. Select a class, enter a student's name to add them, or use
**Remove** next to a student to take them off that class roster.
Students must be checked back in before removal. Past hallway events are
preserved. Keep public signups disabled on this staff-only Supabase project.

## Development

```bash
npm install
npm run typecheck
npm run lint
npm run build
```
