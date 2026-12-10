# StaffKhata Employee App (`staff_app_by_staff_khata`)

A companion Flutter application for employees to connect directly to **StaffKhata HTTP/JSON API** endpoints to view attendance, working hours, salary slips, advance khata, HR profile/documents, and submit self punches or leave requests.

## Features
- **API Authentication**: Connect to your company's StaffKhata Server URL using Employee ID / Phone and PIN.
- **Self Check-In / Check-Out & Leave Requests**: Submit daily attendance punches with remarks and apply for Paid, Casual, Sick, or Unpaid leave.
- **Attendance Calendar & Working Hours**: Monthly calendar showing total working hours, overtime hours (when enabled), per-day worked hours, and tap-to-view detailed day attendance summaries.
- **Pay & Khata**: View itemized monthly salary slips (earnings, OT, deductions, net pay, payment status) and Advance Khata balance & transaction history.
- **Digital ID Card & Documents**: View official Staff Identity Card, work/compensation rules, bank/contact details, and HR documents.

## Expected HTTP/JSON Server Endpoints
- `POST /api/staff/login` — Authenticates employee (`employeeId`, `identifier`, `pin`) and returns `profile` plus optional `attendance`, `salarySlips`, `advances`, `documents`, and `leaves`.
- `GET /api/staff/profile?employeeId=...` — Refreshes employee portal data.
- `GET /api/staff/attendance?employeeId=...` — Fetches attendance records or raw punch timestamps.
- `GET /api/staff/salary-slips?employeeId=...` — Fetches published monthly payslips.
- `GET /api/staff/advances?employeeId=...` — Fetches advance ledger entries.
- `GET /api/staff/documents?employeeId=...` — Fetches HR document metadata.
- `GET /api/staff/leaves?employeeId=...` and `POST /api/staff/leaves` — Reads and submits leave requests.
- `POST /api/staff/punch` — Records self check-in or check-out punch.

## Running & Testing
```bash
cd staff_app_by_staff_khata
flutter pub get
flutter analyze
flutter test
```
