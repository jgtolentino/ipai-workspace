-- =========================================================
-- Month-End Closing Hierarchy Seed (October 2025 cycle)
-- =========================================================

-- Categories
WITH cat_initial AS (
  INSERT INTO month_close_task_categories (code, name, sort_order)
  VALUES ('I', 'Initial & Compliance', 1)
  RETURNING id
),
cat_accruals AS (
  INSERT INTO month_close_task_categories (code, name, sort_order)
  VALUES ('II', 'Accruals & Amortization', 2)
  RETURNING id
),
cat_wip AS (
  INSERT INTO month_close_task_categories (code, name, sort_order)
  VALUES ('III', 'Work in Progress (WIP)', 3)
  RETURNING id
),
cat_final AS (
  INSERT INTO month_close_task_categories (code, name, sort_order)
  VALUES ('IV', 'Final Adjustments & Close', 4)
  RETURNING id
),

-- I. Initial & Compliance → Payroll Processing & Tax Provision
task_payroll AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'Payroll Processing & Tax Provision',
         '1. Process and record Payroll, Final Pay, SL Conversions, and early retirement accrual.
2. Calculate and record the monthly Tax Provision and PPB Provision (performance bonuses).
3. Record monthly rental Income/Expense and monthly amortization expense for employee hospitalization plans.',
         1
  FROM cat_initial
  RETURNING id
),

-- I. Initial & Compliance → VAT Data/Filing
task_vat AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'VAT Data/Filing',
         '1. Compile, review, and record the monthly VAT Report (initial and additional entries).
2. Compile and record monthly input VAT entries (VAT paid on purchases).
3. Record the monthly VAT Report (cumulative summary of VAT activity).',
         2
  FROM cat_initial
  RETURNING id
),

-- I. Initial & Compliance → CA Liquidations (All)
task_ca AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'CA Liquidations (All)',
         '1. Process and record Cash Advance (CA) liquidations for specific project-related expenses.
2. Process and record CA liquidations submitted by employees.
3. Ensure all outstanding CAs are properly liquidated or re-approved.',
         3
  FROM cat_initial
  RETURNING id
),

-- II. Accruals & Amortization → Accruals (Revenue/Fees)
task_accruals AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'Accruals (Revenue/Fees)',
         '1. Record accruals for Consultancy Fees and various routine General Expense Accruals.
2. Compile documents for revenue accrual attachments and ensure correct posting.
3. Review and adjust prior month accruals.',
         1
  FROM cat_accruals
  RETURNING id
),

-- II. Accruals & Amortization → Prior Period Review
task_prior AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'Prior Period Review',
         '1. Reverse or adjust temporary journal entries created in previous months.
2. Review prior month accruals and reclassifications.
3. Ensure proper period cutoff.',
         2
  FROM cat_accruals
  RETURNING id
),

-- II. Accruals & Amortization → Reconciliations
task_recon AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'Reconciliations',
         '1. Perform monthly bank reconciliations.
2. Perform GL account reconciliations.
3. Prepare AP Aging report for working capital submission.',
         3
  FROM cat_accruals
  RETURNING id
),

-- III. WIP → WIP/OOP Management
task_wip_mgmt AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'WIP/OOP Management',
         '1. Recognize and reclassify costs to ensure they are correctly categorized as WIP or internal OOP.
2. Prepare WIP schedules per project.
3. Prepare WIP schedule summary per job.',
         1
  FROM cat_wip
  RETURNING id
),

-- III. WIP → Job Costing
task_job_cost AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'Job Costing',
         '1. Track and allocate costs to specific jobs for accurate project profitability reporting.
2. Review job cost variances.
3. Update project billing status.',
         2
  FROM cat_wip
  RETURNING id
),

-- IV. Final Adjustments → Expense Reclassification
task_expense_reclass AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'Expense Reclassification',
         '1. Assign and reclassify expenses for employee cellphone allowance.
2. Reclassify costs to correct cost centers.
3. Review and correct department allocations.',
         1
  FROM cat_final
  RETURNING id
),

-- IV. Final Adjustments → Fixed Assets & Depreciation
task_fixed_assets AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'Fixed Assets & Depreciation',
         '1. Track fixed asset additions and disposals.
2. Calculate monthly depreciation.
3. Update fixed asset register.',
         2
  FROM cat_final
  RETURNING id
),

-- IV. Final Adjustments → Trial Balance & Sign-off
task_tb AS (
  INSERT INTO month_close_tasks (category_id, title, description, sort_order)
  SELECT id,
         'Trial Balance & Sign-off',
         '1. Prepare monthly financial statements and supporting schedules.
2. Review Trial Balance for completeness.
3. Obtain final sign-off from Finance Director.',
         3
  FROM cat_final
  RETURNING id
)

-- Activities for each task (October 2025 cycle: closing on Oct 31)
INSERT INTO month_close_task_activities (
  task_id, activity_type, employee_code, relative_day_offset, target_due_date
)
-- Payroll Processing & Tax Provision
SELECT (SELECT id FROM task_payroll), 'preparation', 'RIM',  -7, DATE '2025-10-24'
UNION ALL
SELECT (SELECT id FROM task_payroll), 'review',      'RIM',  -4, DATE '2025-10-27'
UNION ALL
SELECT (SELECT id FROM task_payroll), 'approval',    'CKVC', -3, DATE '2025-10-28'

UNION ALL
-- VAT Data/Filing
SELECT (SELECT id FROM task_vat),     'preparation', 'JPAL',  -4, DATE '2025-10-27'
UNION ALL
SELECT (SELECT id FROM task_vat),     'review',      'JPAL', -3, DATE '2025-10-28'
UNION ALL
SELECT (SELECT id FROM task_vat),     'approval',    'RIM',  -3, DATE '2025-10-28'

UNION ALL
-- CA Liquidations (All)
SELECT (SELECT id FROM task_ca),      'preparation', 'LAS',  -4, DATE '2025-10-27'
UNION ALL
SELECT (SELECT id FROM task_ca),      'review',      'RIM',  -2, DATE '2025-10-29'
UNION ALL
SELECT (SELECT id FROM task_ca),      'approval',    'CKVC', -2, DATE '2025-10-29'

UNION ALL
-- Accruals (Revenue/Fees)
SELECT (SELECT id FROM task_accruals),'preparation', 'JAP',  -3, DATE '2025-10-28'
UNION ALL
SELECT (SELECT id FROM task_accruals),'review',      'JPAL', -2, DATE '2025-10-29'
UNION ALL
SELECT (SELECT id FROM task_accruals),'approval',    'CKVC', -2, DATE '2025-10-29'

UNION ALL
-- Prior Period Review
SELECT (SELECT id FROM task_prior),   'preparation', 'BOM',  -5, DATE '2025-10-26'
UNION ALL
SELECT (SELECT id FROM task_prior),   'review',      'RIM',  -4, DATE '2025-10-27'
UNION ALL
SELECT (SELECT id FROM task_prior),   'approval',    'CKVC', -3, DATE '2025-10-28'

UNION ALL
-- Reconciliations
SELECT (SELECT id FROM task_recon),   'preparation', 'BOM',  -3, DATE '2025-10-28'
UNION ALL
SELECT (SELECT id FROM task_recon),   'review',      'RIM',  -2, DATE '2025-10-29'
UNION ALL
SELECT (SELECT id FROM task_recon),   'approval',    'CKVC', -1, DATE '2025-10-30'

UNION ALL
-- WIP/OOP Management
SELECT (SELECT id FROM task_wip_mgmt),'preparation', 'JRMO', -4, DATE '2025-10-27'
UNION ALL
SELECT (SELECT id FROM task_wip_mgmt),'review',      'JPAL', -3, DATE '2025-10-28'
UNION ALL
SELECT (SELECT id FROM task_wip_mgmt),'approval',    'CKVC', -2, DATE '2025-10-29'

UNION ALL
-- Job Costing
SELECT (SELECT id FROM task_job_cost),'preparation', 'JRMO', -4, DATE '2025-10-27'
UNION ALL
SELECT (SELECT id FROM task_job_cost),'review',      'JPAL', -3, DATE '2025-10-28'
UNION ALL
SELECT (SELECT id FROM task_job_cost),'approval',    'RIM',  -2, DATE '2025-10-29'

UNION ALL
-- Expense Reclassification
SELECT (SELECT id FROM task_expense_reclass),'preparation', 'RMQB', -2, DATE '2025-10-29'
UNION ALL
SELECT (SELECT id FROM task_expense_reclass),'review',      'LAS',  -1, DATE '2025-10-30'
UNION ALL
SELECT (SELECT id FROM task_expense_reclass),'approval',    'CKVC', -1, DATE '2025-10-30'

UNION ALL
-- Fixed Assets & Depreciation
SELECT (SELECT id FROM task_fixed_assets),'preparation', 'JO',   -2, DATE '2025-10-29'
UNION ALL
SELECT (SELECT id FROM task_fixed_assets),'review',      'BOM',  -1, DATE '2025-10-30'
UNION ALL
SELECT (SELECT id FROM task_fixed_assets),'approval',    'CKVC', -1, DATE '2025-10-30'

UNION ALL
-- Trial Balance & Sign-off
SELECT (SELECT id FROM task_tb),      'preparation', 'JPL',  -1, DATE '2025-10-30'
UNION ALL
SELECT (SELECT id FROM task_tb),      'review',      'RIM',   0, DATE '2025-10-31'
UNION ALL
SELECT (SELECT id FROM task_tb),      'approval',    'CKVC',  0, DATE '2025-10-31';
