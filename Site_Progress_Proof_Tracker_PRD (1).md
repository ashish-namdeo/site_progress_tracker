# 🏗 Site Progress Proof Tracker

## Product Requirements Document (PRD)

------------------------------------------------------------------------

## 1️⃣ Product Overview

Site Progress Proof Tracker is a web-based construction site reporting
system that enables contractors and supervisors to log structured daily
work progress with photo proof and expense tracking.

It helps contractors:

-   Generate professional daily reports\
-   Justify billing with strong documentation\
-   Track site-level expenses\
-   Monitor delays\
-   Avoid payment disputes

Target Market: Small & mid-size contractors in India (roads,
infrastructure, real estate)

------------------------------------------------------------------------

## 🎯 Product Positioning

Site Progress Proof Tracker is a lightweight, field-first construction
reporting system designed for Indian contractors who rely on WhatsApp
and Excel for documentation.

Unlike complex ERP systems, this product:

-   Is simple enough for supervisors\
-   Works on low bandwidth\
-   Focuses on proof + billing justification\
-   Requires minimal training

------------------------------------------------------------------------

## 2️⃣ Problem Statement

Small and medium contractors face:

-   No structured reporting system\
-   Scattered work proof in WhatsApp\
-   Billing disputes due to weak documentation\
-   Manual Excel reports consuming hours\
-   Poor visibility for owners\
-   No real expense tracking tied to progress

Result:

-   Delayed payments\
-   Financial leakage\
-   Reduced professionalism

------------------------------------------------------------------------

## 3️⃣ User Roles

### 👷 Supervisor (End User)

-   Assigned to one or more sites\
-   Logs daily progress\
-   Uploads photos\
-   Updates material, labor & machine data

### 🧑‍💼 Admin (Contractor / Owner)

-   Creates & manages sites\
-   Assigns supervisors\
-   Monitors progress\
-   Gives instructions\
-   Calculates expenses\
-   Downloads reports\
-   Tracks profitability\
-   Updates payment received

------------------------------------------------------------------------

## 4️⃣ MVP Scope (Phase 1)

Structured logging system without AI.

------------------------------------------------------------------------

## 💼 Business Model (Phase 1 Direction)

-   Per Site Monthly Subscription (₹999--₹2999 per site)\
    OR\
-   Per Company Plan (₹4999/month up to 10 sites)\
    OR\
-   Freemium Model (1 site free)

------------------------------------------------------------------------

## 5️⃣ Core Features

### 🔐 Authentication

-   Admin login\
-   Supervisor login\
-   Role-based access

------------------------------------------------------------------------

### 🏗 Site Management (Admin)

Admin can:

-   Create site
    -   Site Name\
    -   Location\
    -   Client Name\
    -   Start Date\
    -   Estimated End Date\
    -   Project Type\
    -   Contract Value\
    -   Target Quantity + Unit\
-   Assign Supervisor\
-   Edit site\
-   Archive site

------------------------------------------------------------------------

### 📝 Daily Progress Entry (Supervisor)

**Basic Details** - Date\
- Work Type\
- Description

**Work Data** - Quantity Completed\
- Labor Count\
- Machine Hours\
- Material Used

**Expense Data (Embedded in Daily Entry)** - Labor Cost\
- Machine Cost\
- Material Cost\
- Other Cost\
- Total Cost (Auto Calculated)

**Evidence** - Before Photos (Minimum 1 required)\
- After Photos\
- Weather\
- Optional Delay Reason (if work incomplete)

------------------------------------------------------------------------

### ⏳ Delay Tracking

If quantity completed is zero or below threshold, supervisor must select
delay reason:

-   Rain\
-   Material not available\
-   Labor shortage\
-   Machine breakdown\
-   Client hold

------------------------------------------------------------------------

### 📄 Auto-Generated Daily Report (PDF)

Includes:

-   Company Logo\
-   Unique Report ID\
-   Site details\
-   Work summary\
-   Quantity completed\
-   Expense breakdown\
-   Weather\
-   Photo proof\
-   Supervisor name\
-   Signature block (Supervisor + Admin)\
-   Generated timestamp\
-   Page numbers\
-   Cumulative site summary

------------------------------------------------------------------------

### 📊 Weekly Summary (Admin View)

-   Total quantity completed\
-   Total expenses\
-   Cost breakdown\
-   Work vs Target comparison\
-   Progress percentage\
-   Remaining estimate\
-   Cost per unit\
-   Labor productivity (quantity / labor count)\
-   Machine productivity

------------------------------------------------------------------------

### 📊 Admin Dashboard KPIs

-   Total Active Sites\
-   Sites Delayed\
-   Total Outstanding Target\
-   Total Expenses This Month\
-   Overall Profitability\
-   Daily Reporting Compliance %

------------------------------------------------------------------------

### 📷 Photo Timeline

-   Chronological gallery\
-   Filter by date\
-   Before/After comparison\
-   Auto timestamp overlay\
-   Image compression for low bandwidth

------------------------------------------------------------------------

### 📈 Work vs Target Tracking

-   Target quantity\
-   Completed quantity\
-   Remaining quantity\
-   \% Completion\
-   Graph view

------------------------------------------------------------------------

### 💰 Expense & Profit Calculation

**Daily Expense** Sum of all cost fields

**Total Site Expense** Sum of all daily entries

**Profit Estimation** Profit = Contract Value -- Total Expense

**Cash Flow Tracking** - Payment received\
- Outstanding receivable\
- Net profit\
- Site cash flow status

------------------------------------------------------------------------

### 💬 Admin Instructions

-   Admin can comment on daily entry\
-   Supervisor sees instruction in dashboard

------------------------------------------------------------------------

## 6️⃣ Validation Rules

-   Cannot submit entry without quantity\
-   Cannot submit without at least 1 photo\
-   Only one entry per site per day\
-   Cannot edit entry after 48 hours (admin override allowed)

------------------------------------------------------------------------

## 7️⃣ User Flow

### Supervisor Flow

Login → View Site → Add Daily Progress → Upload Photos → Submit →
Download PDF

### Admin Flow

Login → Dashboard → Select Site → Monitor Progress → Give Instructions →
Download Reports

------------------------------------------------------------------------

## 8️⃣ Data Model (High Level)

### User

-   id\
-   name\
-   email\
-   role

### Site

-   id\
-   name\
-   location\
-   client_name\
-   start_date\
-   end_date\
-   contract_value\
-   target_quantity\
-   unit\
-   supervisor_id

### DailyProgress

-   id\
-   site_id\
-   date\
-   work_type\
-   description\
-   quantity_completed\
-   labor_count\
-   machine_hours\
-   weather\
-   labor_cost\
-   machine_cost\
-   material_cost\
-   other_cost\
-   total_cost

### Photo

-   id\
-   daily_progress_id\
-   image_url\
-   type

### Instruction

-   id\
-   site_id\
-   daily_progress_id\
-   message\
-   created_by_admin

------------------------------------------------------------------------

## 9️⃣ Non-Functional Requirements

-   Mobile responsive\
-   Field-first UX (large buttons, simple UI)\
-   Works on low bandwidth\
-   Secure login\
-   Cloud image storage\
-   Fast PDF generation\
-   Draft save mode

------------------------------------------------------------------------

## 🔟 Competitive Landscape

  Tool          Problem
  ------------- ----------------------
  Excel         Manual, unstructured
  WhatsApp      Scattered proof
  ERP Systems   Expensive, complex

This product = Simple + Focused + Affordable

------------------------------------------------------------------------

## 1️⃣1️⃣ What This Product Is NOT

-   Not a full ERP\
-   Not accounting software\
-   Not project planning software\
-   Not HR system

------------------------------------------------------------------------

## 1️⃣2️⃣ MVP Timeline

-   Week 1--2: Authentication + Site Management\
-   Week 3--4: Daily Entry + Photo Upload\
-   Week 5: PDF Generation\
-   Week 6: Dashboard + Summary + KPIs

------------------------------------------------------------------------

## 🔟 Success Metrics

-   Daily entry compliance %\
-   Faster billing cycle\
-   Reduced disputes\
-   Supervisor adoption rate

------------------------------------------------------------------------

## Final Summary

A practical, non-AI MVP that solves real financial and operational
problems for contractors. Scalable into a SaaS platform for the Indian
infrastructure market.
