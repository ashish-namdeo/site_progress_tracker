# 🏗 Site Progress Proof Tracker - Current Implementation Spec

This document outlines the current state of the application as of February 2026. This serves as the technical "Source of Truth" for further UI/UX enhancements and Figma designs.

---

## 🚀 1. Core System Architecture

### 🔑 Authentication & Portals
The system uses a **Dual-Portal Architecture** powered by Devise.
- **Admin Portal (`/admin/login`)**: Full access to portfolio management, financials, and supervisor oversight.
- **Supervisor Portal (`/user/login`)**: Field-first interface for logging progress and viewing assigned site documents.
- **Auto-Routing**: Users are automatically redirected to their respective root paths (`admin_root` vs. `supervisor_root`) upon login.

---

## 📦 2. Functional Modules

### 🏗 Site Management (Admin Only)
- **Registration**: Admins create sites with target volume, unit (sq ft, cu m, etc.), and contract value.
- **Assignment**: Sites are explicitly linked to one or more Supervisors.
- **Technical Documentation**: Admins upload **Site Maps** and **Design Sketches** (Images/PDFs).
  - *Implemented UI*: Inline image previews are shown in the site sidebar for quick reference.

### 📝 Daily Progress Logging (Supervisor)
- **Proof-Based Entry**: Every log requires at least one photo (Active Storage).
- **Work Categorization**: Select from a predefined list (Excavation, RCC, Masonry, etc.).
- **Automatic Expense Calculation**: Labour + Machine + Material + Other costs = Total Daily Expense.
- **Delay Enforcement**: If `Quantity Completed <= 0`, the system mandates a **Delay Reason** (Rain, Material shortage, etc.).
- **Submission Guard**: Only **one entry per site per day** is permitted.

### 💬 Control & Communication
- **Digital Instructions**: Admins post site-wide instructions. Supervisors see these in a dedicated "Recent Instructions" timeline on their site view.
- **Edit Lock**: Logs are **locked after 48 hours**. Subsequent changes require an **Admin Override** (checkbox validated on update).

### 📄 Professional Reporting
- **Dynamic Site Report**: Generates a PDF-ready summary of logs.
  - **Role Filtering**: Supervisors *cannot* see "Cost", "Profit", or "Outstanding Payment" columns/stats in their version.
- **Weekly Portfolio Summary (Admin)**: Cross-site analytics showing weekly work volume vs. weekly burn rate.

---

## 🎨 3. UI/UX Design System (The "TrackProgress" Aesthetic)

### 💎 Visual Identity
- **Font**: `Outfit` (Google Fonts) - Clean, geometric, and modern.
- **Design Style**: "Glassmorphic Field Intelligence". Uses subtle transparency, large border radii (1rem+), and soft shadows.
- **Sidebar**: Dark navy (`#1e293b`) with a glass highlight for active items.

### 🎨 Color Palette
| Token | HEX Code | Usage |
| :--- | :--- | :--- |
| **Primary** | `#6366f1` | Main actions, sidebar active, progress bars. |
| **Primary Dark** | `#4f46e5` | Hover states, focus highlights. |
| **Secondary (Success)** | `#10b981` | Profit indicators, Active status, Quantity badges. |
| **Danger** | `#ef4444` | Delay alerts, Outstanding balance, Delete (soft-red). |
| **Text Main** | `#1e293b` | Primary headings, table data. |
| **Text Muted** | `#64748b` | Labels, secondary info, timestamps. |
| **Border Soft** | `#e2e8f0` | Card borders, dividers. |

### 🛠 UI Components
- **Stat Cards**: Large numerical values with a mini-progress bar or sub-text indicator.
- **Tables**: Spaced rows with vertical-centering. "Delayed" rows have a faint red background (`#fff1f2`).
- **Action Buttons**: Rounded icons (Bootstrap Icons) with clear text labels.
- **Photo indicators**: Small camera icons with count badges.

---

## 📊 4. Current Data Model (Implementation Details)

### `Site` Model
- `name`, `location`, `client_name`.
- `target_quantity`, `unit`, `contract_value`.
- `payment_received` (Admin updateable).
- `site_map` & `site_sketch` (Active Storage Attachments).

### `DailyProgress` Model
- `date`, `work_type`, `description`.
- `quantity_completed`, `labor_count`, `machine_hours`.
- `labor_cost`, `machine_cost`, `material_cost`, `other_cost`.
- `total_cost` (Calc: Sum of all costs).
- `delay_reason` (Maturity logic: qty <= 0).
- `photos` (has_many relation to Photo model).

### `User` Model
- `role` (enum: [:admin, :supervisor]).
- `active` (boolean toggle for supervisor account access).

---

## 🎯 5. Roadmap for Design Refresh (Figma Goals)
1.  **Admin Dashboard**: Optimize the multi-site KPI grid for at-a-glance health checks.
2.  **Supervisor Log Form**: Refine the 3-step logging process (Work Data → Expense Data → Evidence).
3.  **Photo Gallery**: Create a professional "Proof Timeline" view for auditors.
4.  **Mobile view**: Ensure the logging interface is "one-thumb" accessible for field engineers.
