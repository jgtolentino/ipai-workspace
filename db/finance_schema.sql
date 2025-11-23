-- =========================================================
-- Finance Framework Extension for InsightPulse Workspace
-- Directory, Logical Framework, BIR Calendar, Task Matrix
-- =========================================================

-- 1) Finance Directory (people & roles)
CREATE TABLE IF NOT EXISTS finance_people (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  code TEXT NOT NULL UNIQUE,          -- e.g. CKVC
  full_name TEXT NOT NULL,
  email TEXT NOT NULL,
  role TEXT,                          -- free-form: Finance Director, Supervisor, etc.
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2) Logical Framework (Goal → Outcome → Objective → Output → Activities)
-- We keep this generic so you can reuse it beyond Finance if needed.

DO $$ BEGIN
  CREATE TYPE framework_level AS ENUM (
    'goal',
    'outcome',
    'immediate_objective',
    'output',
    'activity'
  );
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

CREATE TABLE IF NOT EXISTS finance_logical_framework (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  level framework_level NOT NULL,
  code TEXT,                                  -- e.g. IM1, IM2
  title TEXT,                                 -- e.g. "Month-End Closing"
  description TEXT,                           -- objective / activity description
  indicators TEXT,
  means_of_verification TEXT,
  assumptions TEXT,
  parent_id UUID REFERENCES finance_logical_framework(id) ON DELETE CASCADE,
  sort_order INT NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3) BIR Filing Calendar Master
CREATE TABLE IF NOT EXISTS bir_forms (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  form_code TEXT NOT NULL UNIQUE,             -- e.g. '1601-C', '2550Q'
  description TEXT
);

-- BIR deadlines per period (what's in the green table)
CREATE TABLE IF NOT EXISTS bir_filing_schedule (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  bir_form_id UUID NOT NULL REFERENCES bir_forms(id) ON DELETE CASCADE,
  period_label TEXT NOT NULL,                 -- e.g. 'Dec 2025', 'Q1 2026', 'Annual 2025'
  period_start DATE,                          -- optional
  period_end DATE,                            -- optional
  filing_deadline DATE NOT NULL,              -- BIR Filing & Payment Deadline
  prep_due DATE,                              -- column: Prep & File Request (Finance Supervisor)
  report_approval_due DATE,                   -- column: Report Approval (Senior Finance Manager)
  payment_approval_due DATE,                  -- column: Payment Approval (Finance Director)
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- BIR process steps (the "Preparation / Report Approval / Payment / Filing" workflow)
CREATE TABLE IF NOT EXISTS bir_process_steps (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  step_number INT NOT NULL,
  step_name TEXT NOT NULL,                    -- e.g. 'Preparation'
  process_detail TEXT NOT NULL,
  target_completion TEXT NOT NULL,            -- e.g. 'BIR Deadline - 4 Business Days'
  responsible_role TEXT NOT NULL,             -- e.g. 'Finance Supervisor'
  responsible_person_code TEXT REFERENCES finance_people(code),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 4) Monthly Task Matrix
-- One row per EmployeeCode × TaskCategory as shown in your colored grid.

CREATE TABLE IF NOT EXISTS finance_monthly_tasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  employee_code TEXT NOT NULL REFERENCES finance_people(code),
  task_category TEXT NOT NULL,                -- e.g. 'Payroll & Personnel'
  detailed_monthly_tasks TEXT NOT NULL,       -- long text from the spreadsheet
  reviewed_by_code TEXT REFERENCES finance_people(code),
  approved_by_code TEXT REFERENCES finance_people(code),
  prep_days NUMERIC(6,2),                     -- "Preparation" column, in days
  review_days NUMERIC(6,2),                   -- "Review"
  approval_days NUMERIC(6,2),                 -- "Approval"
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- View: BIR Calendar with form details
CREATE OR REPLACE VIEW v_bir_calendar AS
SELECT
  bf.form_code,
  bf.description AS form_description,
  bs.period_label,
  bs.filing_deadline,
  bs.prep_due,
  bs.report_approval_due,
  bs.payment_approval_due,
  CASE
    WHEN bs.filing_deadline < CURRENT_DATE THEN 'overdue'
    WHEN bs.filing_deadline <= CURRENT_DATE + INTERVAL '7 days' THEN 'upcoming'
    ELSE 'future'
  END AS status
FROM bir_filing_schedule bs
JOIN bir_forms bf ON bs.bir_form_id = bf.id
ORDER BY bs.filing_deadline;

-- View: Finance workload by person
CREATE OR REPLACE VIEW v_finance_workload AS
SELECT
  fp.code,
  fp.full_name,
  fp.role,
  COUNT(fmt.id) AS task_count,
  SUM(fmt.prep_days) AS total_prep_days,
  SUM(fmt.review_days) AS total_review_days,
  SUM(fmt.approval_days) AS total_approval_days,
  SUM(COALESCE(fmt.prep_days, 0) + COALESCE(fmt.review_days, 0) + COALESCE(fmt.approval_days, 0)) AS total_days
FROM finance_people fp
LEFT JOIN finance_monthly_tasks fmt ON fp.code = fmt.employee_code
GROUP BY fp.code, fp.full_name, fp.role
ORDER BY total_days DESC;

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_finance_logical_framework_parent_id ON finance_logical_framework(parent_id);
CREATE INDEX IF NOT EXISTS idx_bir_filing_schedule_bir_form_id ON bir_filing_schedule(bir_form_id);
CREATE INDEX IF NOT EXISTS idx_bir_filing_schedule_filing_deadline ON bir_filing_schedule(filing_deadline);
CREATE INDEX IF NOT EXISTS idx_finance_monthly_tasks_employee_code ON finance_monthly_tasks(employee_code);
