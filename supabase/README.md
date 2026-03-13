# Supabase Platform RBAC (Admin, Tutor, Parent/Student)

This folder contains the baseline multi-tenant schema and RLS policies for Klevatutor.

## Migration

- File: `supabase/migrations/20260313_0001_platform_rbac.sql`
- Adds core SaaS tables:
  - `profiles`
  - `organizations`
  - `organization_members`
  - `tutor_profiles`
  - `students`
  - `sessions`
  - `payments`
- Adds role enum: `app_role` = `admin | tutor | client`
- Enables and configures RLS policies for all core tables

## Access Rules (MVP)

- `admin`:
  - Full organization-level visibility and management
  - Can manage organization members and tutor profiles
  - Can view all sessions and payments in the organization

- `tutor`:
  - Can view org data needed for teaching
  - Can update own tutor profile
  - Can view/update assigned sessions
  - Can view related payment records

- `client` (parent/student):
  - Can view/update own profile
  - Can view own student records
  - Can create bookings for own student records
  - Can view own payments

## Notes

- Tenant isolation is enforced with `organization_id` + RLS.
- Role checks are centralized with:
  - `is_org_member(org_id uuid)`
  - `has_org_role(org_id uuid, roles app_role[])`
- This is the baseline to plug into Next.js API routes and server actions.

## Apply

Run migration through Supabase CLI or SQL editor.

Example with CLI:

```bash
supabase db push
```
