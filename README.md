# MESQUITE ICS — Hallway Monitor Tracker

A responsive PK–12 live student status dashboard built with Next.js, React,
TypeScript, Tailwind CSS, and Supabase.

## Setup

Copy `.env.example` to `.env.local` and configure the Supabase and campus
sign-in variables. The Next.js server handles the shared campus login.

For an existing tracker database, apply
`supabase/migrations/20261203_teacher_class_rosters.sql` in the Supabase SQL
Editor before deploying this app version. It depends on the existing hallway
tables and the hallway destinations migration. It imports the existing roster
with its original student IDs so hallway status and history stay linked.

## Teacher roster access

1. In Supabase **Authentication → Users**, create one email-and-password account per
   teacher and copy the teacher's user ID. Keep public signups disabled on this
   staff-only Supabase project.
2. In the SQL Editor, assign each teacher one row per class they manage. Use the
   displayed section code for split grades (for example `3A`, `6B`, or `8A`)
   and the grade code for unsplit grades. Use the teacher's individual user ID
   for these assignments.

   ```sql
   insert into public.teacher_classes (teacher_id, class_code)
   values ('REPLACE_WITH_TEACHER_USER_ID', '6A')
   on conflict do nothing;
   ```

3. Teachers select **Teacher sign-in**, enter the email and password for their
   account, then open **Manage my class roster** on the hallway dashboard.

A teacher can add or remove students in their assigned classes. Multiple
teachers can manage the same class. Students must be checked back in before
removal. Removal takes the student off the class roster and preserves past
hallway events. Campus password sign-in continues to provide shared hallway
monitoring. Leave the shared campus account without class assignments.

## Development

```bash
npm install
npm run typecheck
npm run lint
npm run build
```
