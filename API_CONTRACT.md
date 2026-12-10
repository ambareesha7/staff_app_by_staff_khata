# StaffKhata Staff App — Server API & JSON Contract

This document describes the HTTP endpoints, request payloads, and JSON response structures expected by [`StaffApiService`](lib/services/staff_api_service.dart) and the app's data models.

## Headers & Errors

- **Request Headers:**
  - `Accept: application/json`
  - `Content-Type: application/json` (for `POST` requests)
  - `Authorization: Bearer <token>` (for all authenticated requests)
- **Error Responses (`4xx` / `5xx`):**
  ```json
  { "message": "Invalid Employee ID or PIN." }
  ```
  *(The app also accepts `"error"` instead of `"message"`.)*

---

## 1. Login — `POST /api/staff/login`

### Request
```json
{
  "employeeId": "EMP-010",
  "identifier": "EMP-010",
  "pin": "1234"
}
```

### Response (`200 OK`)
The server may return the full portal bundle inline (as shown below), **or** return only `token`, `businessName`, `currencySymbol`, and `profile` — in which case the app automatically fetches any omitted lists from the split `GET` endpoints in Section 2.

```json
{
  "token": "eyJhbGciOi...",
  "businessName": "Apex Store",
  "currencySymbol": "₹",
  "profile": {
    "id": "emp_10",
    "employeeId": "EMP-010",
    "name": "Sneka",
    "phone": "9876543210",
    "role": "Supervisor",
    "department": "Operations",
    "salaryType": "Monthly",
    "baseSalary": 22000,
    "expectedHoursPerDay": 8.0,
    "shiftStart": "09:00",
    "shiftEnd": "18:00",
    "isOvertimePayEnabled": true,
    "overtimeRate": 150,
    "joiningDate": "2024-03-15",
    "dateOfBirth": "1996-08-21",
    "email": "sneka@example.com",
    "gender": "Female",
    "bloodGroup": "O+",
    "aadhaarNumber": "123456789012",
    "panNumber": "ABCDE1234F",
    "address": "42 MG Road, Bengaluru",
    "bankDetails": "HDFC Bank · A/C 1234",
    "emergencyContact": "9123456780",
    "isActive": true
  },
  "attendance": [
    {
      "id": "att_1",
      "date": "2026-12-09",
      "status": "present",
      "checkInTime": "2026-12-09T09:00:00.000Z",
      "checkOutTime": "2026-12-09T18:30:00.000Z",
      "overtimeHours": 1.5,
      "remarks": "Stock count",
      "deviceName": "Main Gate Biometric",
      "verifyType": "Fingerprint"
    }
  ],
  "salarySlips": [
    {
      "id": "slip_2026_11",
      "month": 11,
      "year": 2026,
      "payableDays": 28,
      "totalDays": 30,
      "overtimeHours": 3,
      "baseEarnings": 22000,
      "overtimeEarnings": 450,
      "bonuses": 0,
      "advanceDeductions": 1000,
      "otherDeductions": 0,
      "grossSalary": 22450,
      "netPayable": 21450,
      "isPaid": true,
      "paidAt": "2026-12-02T10:00:00.000Z",
      "paymentMode": "UPI",
      "referenceNumber": "UTR99887766"
    }
  ],
  "advances": [
    {
      "id": "adv_1",
      "date": "2026-11-12",
      "type": "given",
      "amount": 2500,
      "paymentMode": "Cash",
      "remarks": "Personal loan"
    }
  ],
  "documents": [
    {
      "id": "doc_1",
      "title": "Aadhaar Copy",
      "documentType": "Identity",
      "fileName": "aadhaar.pdf",
      "fileUrl": "https://hr.example.com/files/aadhaar.pdf",
      "fileSizeBytes": 102400,
      "uploadedAt": "2026-01-10T12:00:00.000Z",
      "notes": "Verified"
    }
  ],
  "leaves": [
    {
      "id": "lv_1",
      "leaveType": "Paid Leave",
      "fromDate": "2026-12-15",
      "toDate": "2026-12-16",
      "reason": "Doctor visit",
      "status": "pending",
      "createdAt": "2026-12-10T08:00:00.000Z"
    }
  ]
}
```

### Accepted Enum Values
- `attendance[].status`: `present` (`P`), `halfDay` (`HD`), `absent` (`A`), `paidLeave` (`PL`), `weeklyOff` (`WO`), `holiday` (`H`)
- `advances[].type`: `given` or `repaid` *(any string containing `repaid` or `credit` maps to `repaid`)*
- `leaves[].status`: `pending`, `approved`, or `rejected`

---

## 2. Refresh & Split GET Endpoints

All endpoints below accept query parameter `?employeeId=EMP-010` and `Authorization: Bearer <token>`.

- **`GET /api/staff/profile?employeeId=...`**  
  Returns the same shape as login (or `{ "profile": { ... }, "businessName": "...", "currencySymbol": "..." }`).
- **`GET /api/staff/attendance?employeeId=...`**  
  Returns `[...]` or `{ "attendance": [...] }` / `{ "data": [...] }`.  
  *(Also supports raw biometric punch objects `{ "timestamp": "2026-12-09T09:00:00Z", "device_name": "...", "verify_type": "..." }`, which the app groups by day into check-in/check-out.)*
- **`GET /api/staff/salary-slips?employeeId=...`**  
  Returns `[...]` or `{ "slips": [...] }` / `{ "data": [...] }`.
- **`GET /api/staff/advances?employeeId=...`**  
  Returns `[...]` or `{ "advances": [...] }` / `{ "data": [...] }`.
- **`GET /api/staff/documents?employeeId=...`**  
  Returns `[...]` or `{ "documents": [...] }` / `{ "data": [...] }`.
- **`GET /api/staff/leaves?employeeId=...`**  
  Returns `[...]` or `{ "leaves": [...] }` / `{ "data": [...] }`.

*(If any split endpoint returns `404`, the app treats it as an empty list `[]`.)*

---

## 3. Self Punch — `POST /api/staff/punch`

### Request
```json
{
  "employeeId": "EMP-010",
  "punchType": "Check-In",
  "timestamp": "2026-12-10T09:05:00.000",
  "remarks": "Arrived on time"
}
```
*(`punchType` is `"Check-In"` or `"Check-Out"`.)*

### Response (`200 OK`)
```json
{
  "attendance": {
    "id": "att_today",
    "date": "2026-12-10",
    "status": "present",
    "checkInTime": "2026-12-10T09:05:00.000",
    "checkOutTime": null,
    "overtimeHours": 0.0,
    "remarks": "Arrived on time",
    "deviceName": "Mobile Self-Punch",
    "verifyType": "App Punch"
  }
}
```

---

## 4. Submit Leave Request — `POST /api/staff/leaves`

### Request
```json
{
  "employeeId": "EMP-010",
  "leaveType": "Paid Leave",
  "fromDate": "2026-12-15",
  "toDate": "2026-12-16",
  "reason": "Doctor visit"
}
```

### Response (`200 OK` or `201 Created`)
```json
{
  "leave": {
    "id": "lv_1",
    "leaveType": "Paid Leave",
    "fromDate": "2026-12-15",
    "toDate": "2026-12-16",
    "reason": "Doctor visit",
    "status": "pending",
    "createdAt": "2026-12-10T11:42:00.000Z"
  }
}
```
