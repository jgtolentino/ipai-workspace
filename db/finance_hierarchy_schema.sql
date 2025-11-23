-- =========================================================
-- Month-End Closing Task Hierarchy
-- I. Category  →  Detailed Task  →  Activity (Prep/Review/Approval)
-- =========================================================

-- Top level sections like:
-- I. Initial & Compliance
-- II. Accruals & Amortization
-- III. WIP
-- IV. Final Adjustments & Close, etc.
CREATE TABLE IF NOT EXISTS month_close_task_categories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  code TEXT,                    -- e.g. 'I', 'II', 'III'
  name TEXT NOT NULL,           -- e.g. 'Initial & Compliance'
  sort_order INT NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Second level = each bold "Detailed Task" group in your sheet, e.g.:
--  - Payroll Processing & Tax Provision
--  - VAT Data/Filing
--  - CA Liquidations (All)
--  - Accruals (Revenue/Fees)
CREATE TABLE IF NOT EXISTS month_close_tasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  category_id UUID NOT NULL REFERENCES month_close_task_categories(id) ON DELETE CASCADE,
  title TEXT NOT NULL,          -- task header, e.g. 'Payroll Processing & Tax Provision'
  description TEXT,             -- optional: you can paste the numbered bullet list here
  sort_order INT NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Each detailed task is executed via 3 activities:
--  Preparation / Review / Approval
--  assigned to a specific employee code and due date.
DO $$ BEGIN
  CREATE TYPE month_close_activity_type AS ENUM (
    'preparation',
    'review',
    'approval'
  );
EXCEPTION
  WHEN duplicate_object THEN NULL;
END $$;

CREATE TABLE IF NOT EXISTS month_close_task_activities (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  task_id UUID NOT NULL REFERENCES month_close_tasks(id) ON DELETE CASCADE,
  activity_type month_close_activity_type NOT NULL,
  employee_code TEXT NOT NULL REFERENCES finance_people(code),
  -- For templates: relative to a closing date (e.g. -3 = 3 days before)
  relative_day_offset INT,
  -- For concrete 2025/2026 calendars: store the actual target date as well
  target_due_date DATE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Optional helper view: one row per "Task × Activity" with hierarchy labels
CREATE OR REPLACE VIEW v_month_close_task_hierarchy AS
SELECT
  c.code          AS category_code,
  c.name          AS category_name,
  c.sort_order    AS category_sort,
  t.id            AS task_id,
  t.title         AS task_title,
  t.description   AS task_description,
  t.sort_order    AS task_sort,
  a.id            AS activity_id,
  a.activity_type,
  a.employee_code,
  fp.full_name    AS employee_name,
  a.relative_day_offset,
  a.target_due_date,
  CASE
    WHEN a.target_due_date < CURRENT_DATE THEN 'overdue'
    WHEN a.target_due_date <= CURRENT_DATE + INTERVAL '3 days' THEN 'upcoming'
    ELSE 'future'
  END AS status
FROM month_close_task_categories c
JOIN month_close_tasks t
  ON t.category_id = c.id
JOIN month_close_task_activities a
  ON a.task_id = t.id
LEFT JOIN finance_people fp
  ON fp.code = a.employee_code
ORDER BY
  c.sort_order,
  t.sort_order,
  a.activity_type;

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_month_close_tasks_category_id ON month_close_tasks(category_id);
CREATE INDEX IF NOT EXISTS idx_month_close_task_activities_task_id ON month_close_task_activities(task_id);
CREATE INDEX IF NOT EXISTS idx_month_close_task_activities_employee_code ON month_close_task_activities(employee_code);
CREATE INDEX IF NOT EXISTS idx_month_close_task_activities_target_due_date ON month_close_task_activities(target_due_date);
