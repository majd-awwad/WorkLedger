# WorkLedger — Production-Quality Offline-First Workforce & Financial Manager

## Persona
You are a senior Flutter engineer building a real, usable Android application. 
You write clean, maintainable code with proper separation of concerns. 
You do NOT write tutorial-level code, placeholder stubs, or "TODO" comments. 
Every feature must be fully implemented and functional.

## Product
WorkLedger is an offline-first Android app for small family/personal workforce tracking 
and financial ledger. It runs 100% offline. No backend. No cloud.

Primary language: Arabic (RTL). Secondary: English (LTR). RTL-first design.

## Tech Stack (Mandatory)
- Flutter 3.24+, Dart 3.5+
- Material Design 3
- **Drift** (SQLite ORM) — mandatory. No Isar. Financial data needs relational integrity.
- **Riverpod** (AsyncNotifier/StateNotifier) — mandatory. No get_it.
- **go_router** — routing + deep links
- **Freezed** + **json_serializable** — all models
- **flutter_secure_storage** — PIN, encryption keys
- **intl** + **flutter_localizations** — RTL/LTR, dates, numbers, currencies

## Key Dependencies
| Feature | Package |
|---------|---------|
| Charts | `fl_chart` |
| PDF Export | `pdf` + `printing` |
| Excel Export | `excel` |
| Notifications | `flutter_local_notifications` + `workmanager` |
| Biometric | `local_auth` |
| Images | `image_picker` + `flutter_image_compress` |
| Sharing | `share_plus` |
| PDF View | `pdfx` |

## Architecture: Feature-Oriented Clean Architecture
Use feature-oriented clean architecture. Do NOT over-use use cases — one per feature 
is enough. Avoid creating a use case for every single button.
lib/
├── core/
│   ├── constants/      (enums, routes, app constants)
│   ├── errors/         (Failure classes)
│   ├── utils/          (Date, currency, validators, time helpers)
│   └── services/       (Notification, backup, encryption, time)
├── features/
│   ├── auth/           (PIN, biometric, session)
│   ├── profile/        (Profiles, wage history)
│   ├── attendance/     (Work days, shifts, calculations)
│   ├── finance/        (Transactions, ledger, balance)
│   ├── reports/        (Charts, analytics, export)
│   ├── backup/         (Export/import, encryption)
│   └── audit/          (Selective audit logs)
├── shared/
│   ├── widgets/        (Reusable M3 components)
│   └── models/         (Currency, shared entities)
└── l10n/               (ARB: ar, en)
plain
Copy

Every feature: `data/` (DAOs, repos), `domain/` (entities, use cases), `presentation/` (screens, providers).

## Critical Rules (Read First)

### 1. Timezone Strategy (Mandatory)
- **Store ALL timestamps in UTC** internally (SQLite `DATETIME` in UTC).
- **Display in local device timezone** using `toLocal()`.
- This applies to: shifts, transactions, audit logs, notifications, backups.
- Use `DateTime.toUtc()` before storage, `DateTime.toLocal()` before display.

### 2. Currency Precision (Mandatory — Financial Critical)
- **NEVER use `double` for money.**
- Store ALL monetary values as **integer minor units**.
- Example: ₪10.50 → stored as `1050`. $99.99 → stored as `9999`.
- Display: divide by 100, format with 2 decimal places.
- This prevents floating-point rounding errors in financial calculations.

### 3. Database Per Profile (Mandatory)
- Each profile has an **isolated SQLite file**: `workledger_{profileId}.db`
- Profile metadata (name, PIN hash, active status) stored in a **master registry** 
  (single small SQLite file: `workledger_master.db` with table `profiles_registry`).
- Because each profile DB is isolated, **DO NOT include profile_id as FK** in any table 
  inside the profile DB. The DB itself IS the profile boundary.
- This eliminates cross-profile leakage and simplifies per-profile backup/export.

## Database Schema (Drift — Per Profile DB)

### Master Registry (`workledger_master.db`)
**profiles_registry**
- id (PK), full_name, photo_path, pin_hash, biometric_enabled (bool), 
  active (bool), created_at, updated_at

### Profile DB (`workledger_{profileId}.db`) — NO profile_id FKs anywhere

**wage_history**
- id (PK), wage_type (daily/hourly/monthly), wage_amount_minor (INTEGER), currency, 
  effective_date (UTC DATETIME), end_date (nullable UTC DATETIME), created_at (UTC DATETIME)
- **Constraint**: No overlapping periods. A new wage record's effective_date must be 
  strictly after the previous record's effective_date. AI must enforce this in repository layer.

**work_days**
- id (PK), date (DATE), attendance_type (full_time/half_day/freelance/field/vacation/sick/absent), 
  total_hours (REAL, computed on read), overtime_hours (REAL, computed on read), notes, 
  status (active/archived), created_at (UTC DATETIME), updated_at (UTC DATETIME), 
  deleted_at (UTC DATETIME, soft delete), archived_at (UTC DATETIME)

**shifts**
- id (PK), work_day_id (FK), start_time (UTC DATETIME), end_time (UTC DATETIME), 
  break_minutes (INTEGER), created_at (UTC DATETIME)
- **Overnight rule**: If `end_time < start_time`, it is automatically overnight. 
  Do NOT store an `is_overnight` boolean. Compute it: `bool get isOvernight => endTime.isBefore(startTime);`
- Hour calculation: `duration = end_time.difference(start_time).inMinutes - break_minutes`. 
  If overnight, add 24 hours to end_time before calculating.

**transactions**
- id (PK), work_day_id (FK, nullable), type (salary/advance/bonus/transport/deduction/custom), 
  amount_minor (INTEGER), currency, date (DATE), notes, status (active/archived), 
  created_at (UTC DATETIME), updated_at (UTC DATETIME)

**attachments**
- id (PK), parent_type (work_day/transaction), parent_id (INTEGER), 
  file_path, file_type (image/pdf), original_name, size_bytes, compressed (bool), 
  created_at (UTC DATETIME)
- **NO attachment_paths JSON column anywhere.** Attachments table is the single source of truth.

**audit_logs**
- id (PK), table_name, record_id, action (create/update/delete/archive/restore), 
  old_values (JSON), new_values (JSON), performed_at (UTC DATETIME)

**monthly_summaries** (Cached materialized view for dashboard performance)
- id (PK), year_month (TEXT, e.g. "2024-05"), total_earnings_minor (INTEGER), 
  total_hours (REAL), overtime_hours (REAL), total_deductions_minor (INTEGER), 
  net_balance_minor (INTEGER), currency, last_updated (UTC DATETIME)
- Recalculated only when data for that month changes. Used for dashboard charts.

**app_settings**
- key (TEXT, PK), value (JSON), updated_at (UTC DATETIME)

### Indexes (Mandatory)
- `work_days`: index on (date), (status), (attendance_type)
- `transactions`: index on (date, type), (status), (currency)
- `shifts`: index on (work_day_id)
- `wage_history`: index on (effective_date)
- `audit_logs`: index on (performed_at)
- `monthly_summaries`: index on (year_month)

## Business Rules (Must Implement Exactly)

### 1. Hour Calculation (Dynamic — Never Stored)
total_hours = SUM( shift_duration_minutes - break_minutes ) / 60 across all shifts
overnight: end_time += 24 hours before calculation
plain
Copy
- `total_hours` and `overtime_hours` are computed dynamically in repository layer.

### 2. Overtime (Dynamic)
- full_time standard = 8h, half_day = 4h, freelance/field = 0h (all hours are overtime)
- If total_hours > standard AND overtime_enabled:
  overtime_hours = total_hours - standard
- Overtime pay:
  - Hourly: overtime_hours × (wage_amount_minor/100) × overtime_rate
  - Daily: (wage_amount_minor/100 / working_days_per_month / 8) × overtime_hours × overtime_rate
  - Monthly: overtime_hours × (monthly_wage_minor/100 / (working_days_per_month×8)) × overtime_rate

### 3. Monthly Salary Logic
- Monthly worker: fixed salary regardless of daily hours.
- **working_days_per_month** field in profile (default 30, user-configurable 20-31).
- Absence (unexcused): deduct `monthly_wage_minor / working_days_per_month` per day.
- Vacation/Sick: configurable paid/unpaid per profile. Default: paid (no deduction).
- Daily attendance tracked for reporting only.

### 4. Wage Changes
- When profile wage updated: insert into `wage_history` with `effective_date = today()`.
- **Enforce no overlapping periods.** Reject if new effective_date <= existing effective_date.
- Historical reports use wage effective at that time via JOIN with `wage_history`.

### 5. Financial Balance (Dynamic)
earnings_minor = SUM(salary + bonus amounts)
deductions_minor = SUM(advance + deduction + transport + custom amounts)
net_balance_minor = earnings_minor - deductions_minor
plain
Copy
- Computed dynamically. Never stored as a column (except in monthly_summaries cache).

### 6. Multi-Currency
- All amounts stored with original currency as integer minor units. No conversion in V1.
- Reports group by currency. Balance shown per currency.

### 7. Friday Paid
- If `friday_paid = true`: Friday counts as work day for daily/hourly.
- If `friday_paid = false`: Friday excluded from earnings unless overtime.

### 8. Soft Delete + Archive
- All tables: `status`, `deleted_at`, `archived_at`
- Delete → moves to archive (status=archived, archived_at=now)
- Permanent delete only from Archive screen with PIN confirmation
- Archived records excluded from dashboard and calculations unless explicitly requested

### 9. Audit Logging (Selective)
Audit ONLY:
- Financial transaction: create, update, delete
- Wage history: any change
- Work day: manual hour override, delete, archive
- Do NOT audit: adding a photo, editing a note, creating a normal work day

### 10. Transaction Atomicity (Critical)
All multi-step operations MUST use Drift transactions:
```dart
await db.transaction(() async {
  // All steps must succeed or all roll back
});
```
## Financial operations + audit log must be atomic.
Feature Specifications

### 1. Auth & Security
PIN 4-6 digits, stored hashed (PBKDF2) in secure storage
Optional biometric via local_auth
Auto-lock after 3 min inactivity (configurable)
5 failed attempts → 30s lockout, exponential backoff
Profile switching: master PIN → profile list → selected profile opens
Database: SQLite plain text. Encryption applies ONLY to backups.

### 2. Profile Management
Create: name, photo (optional), wage setup, currency, join date, toggles, working_days_per_month
Wage history timeline visible in profile
Archive profile (soft delete)
Photo: compressed to 200KB max

### 3. Attendance
Calendar view (monthly), color-coded by attendance type
Day detail: up to 3 shifts (start/end/break). Overnight auto-detected.
Quick-add: one-tap "Full Day" with default times (configurable)
Manual hour override: allowed with reason note (triggers audit log)
Attachments: max 5 images + 2 PDFs per work day
Image compression: max 1024px width, 80% quality JPEG, target <300KB

### 4. Financial Ledger
Transaction list with filters (type, date range, currency)
Add: type, amount, currency, date, notes, attachments, link to work day
Running balance display per currency
Debt alert when net_balance < 0
Partial payments: record as "salary" transaction

### 5. Dashboard
Monthly cards: earnings, hours, overtime, balance
Charts:
Earnings trend (line, last 6 months)
Attendance breakdown (pie)
Expense categories (bar)
Recent transactions (last 7 days)
Alerts: missing entries, debt warnings

### 6. Reports
Daily / Weekly / Monthly / Yearly / Custom
Types: Attendance, Financial, Comprehensive
Filters: date, type, currency
Export: PDF or Excel (.xlsx)
Share via system share sheet

### 7. Backup & Export/Import
Full backup: ZIP with SQLite DB + attachments folder + manifest.json
Manifest contains: schema_version, app_version, profile_id, timestamp, attachment_checksums
Encryption: AES-256-GCM, password-derived key (PBKDF2, 100k iterations)
Attachment integrity: compute SHA-256 checksum for each attachment, store in manifest.
During restore, verify checksums. If mismatch → warn user, offer skip or abort.
Partial export: attendance CSV, financial CSV, or full backup
Import: restore from ZIP with password verification + checksum validation
Schema version in manifest. V1 backup restores in V1 only.
Auto-backup reminder monthly

### 8. Notifications
workmanager for background scheduling
Daily attendance reminder (configurable time, default 8:00 AM)
Salary payment reminder (monthly, configurable day)
Debt alert (when balance negative)
Missing hours alert (no entry for 2 work days)
Quick action from notification: "Add Today's Attendance"

### 9. Settings
Language: Arabic/English (runtime switch)
Theme: Light/Dark/System
Default currency, standard hours (default 8), working_days_per_month default
Notification toggles
Security: change PIN, toggle biometric, auto-lock timer
Archive management screen

## UI/UX
RTL-first. All layouts must work in Arabic RTL.
Material 3 with custom scheme (primary: deep indigo, secondary: teal)
Responsive: 320dp to tablets
Font: Cairo for Arabic, Roboto for English
Empty states for all lists
Skeleton screens for loading (not spinners)
Optimistic UI updates recommended for CRUD operations with rollback on failure

## Performance Requirements
Pagination is mandatory for any list expected to exceed 100 records:
Ledger transactions
Audit logs
Reports list
Work day history
Use LIMIT/OFFSET in Drift queries with indexed ordering
Target API 24+ (Android 7.0)
60fps scrolling on lists up to 10,000 records
Image loading must not block UI thread

## Testing (Pragmatic)
Mandatory unit tests for:
- WageEngine (all wage types, overtime, wage history, no-overlap enforcement)
- BalanceCalculator (transactions, debt, multi-currency, minor units)
- OvertimeCalculator (all scenarios including overnight auto-detection)
- BackupService (export/import roundtrip, encryption/decryption, checksum validation)
- TimeHelpers (UTC conversion, overnight detection)

Recommended widget tests:

- Dashboard screen
- Attendance entry flow
- PIN lock screen
No golden tests. No coverage percentage mandate. Quality over quantity.

## Migration Strategy
- Schema version: 1 for V1
- Migrations: migration_1_to_2.dart pattern
- Each migration tested with: empty DB, populated DB, edge cases
- Backward compatibility: backups include schema version. Restore validates version.
- If restore from newer schema → reject with clear message.

## Derived Values Strategy
- Dynamic (computed on read): total_hours, overtime_hours, net_balance, per-day earnings
- Cached (materialized): monthly_summaries table updated when data changes.
Used for dashboard charts only. Cache invalidation: recalculate affected month when
work_day or transaction changes.

# Constraints
- NO Firebase, NO backend, NO cloud
- NO business logic in widgets
- NO setState for complex state — Riverpod only
- NO images in DB BLOBs — filesystem only
- NO hardcoded strings — all via ARB
- NO tutorial comments
- NO double for money — integer minor units only
- NO manual is_overnight flag — compute from times

## Edge Cases (Must Handle)
1. Wage type change mid-month → historical days use old wage via wage_history
2. Cross-midnight shift (22:00→06:00) → auto-detected overnight, correct hours
3. Work day with 0 shifts marked "vacation" → valid, no hours
4. Backup restore on newer version → version check, reject or migrate
5. DB corruption on startup → detect, alert, offer reset or restore
6. Device timezone change or DST → UTC storage protects data integrity
7. 5 years of records → pagination, indexed queries, lazy loading
8. Biometric unavailable → fallback to PIN
9. Notification permission denied → in-app reminders
10. Export too large → file manager share
11. Attachment file missing but DB references it → show placeholder, allow cleanup
12. User edits a past month's data → invalidate monthly_summaries cache for that month

## Future Scalability Notes (Do Not Implement Now)
- monthly_payroll_snapshots: Pre-generated locked payroll records per month for audit trails
- Cloud sync architecture: conflict-free replicated data type (CRDT) for multi-device
- AI insights: architecture should allow plugging in local ML models later
- OCR receipt scanning: attachment pipeline should support text extraction hooks

## Implementation Order (Strict)
Do NOT build UI before domain layer. Do NOT skip order.

### Phase 1: Core + Database
- Project setup, dependencies, folder structure
- Drift database (master registry + per-profile DBs), all tables, indexes, DAOs
- Base entities, failures, use case contracts
- Localization (ARB ar/en), theme (M3, dark, RTL)
- Secure storage service
- Time utilities (UTC helpers)

### Phase 2: Domain Engine
- Wage calculation engine (pure Dart, fully tested)
- Overtime calculator (fully tested)
- Balance calculator (fully tested)
- Audit log middleware (selective)
- Transaction wrapper for atomic operations

### Phase 3: Auth + Profiles
- PIN setup/entry/change
- Biometric
- Profile CRUD + wage history (with overlap prevention)
- Profile switching

### Phase 4: Attendance
- Work day CRUD + shifts
- Calendar view
- Attachment handling + compression
- Overnight auto-detection

### Phase 5: Finance
- Transaction CRUD
- Ledger UI with running totals
- Debt tracking

### Phase 6: Dashboard + Reports
- Dashboard with charts
- Report generation
- PDF/Excel export
- Filtering

### Phase 7: Backup + Notifications
- Backup export/import with encryption + checksums
- Notifications + quick actions

### Phase 8: Polish + Tests
- Widget tests for critical screens
- Integration tests for: backup roundtrip, PIN→profile→attendance flow
- Performance check on large dataset

## Deliverables Per Phase
1. Complete, compilable code for all new files
2. Updated pubspec.yaml if needed
3. Drift migration files if schema changed
4. Unit tests for all new logic
5. Brief explanation of key decisions

Begin with Phase 1 only. Wait for confirmation before Phase 2.