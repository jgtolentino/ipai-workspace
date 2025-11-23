-- =========================================================
-- Finance Framework Seed Data
-- Based on TBWA SMP Finance Directory and Process Framework
-- =========================================================

-- =========================================================
-- 1. Finance Directory Seed
-- =========================================================

INSERT INTO finance_people (code, full_name, email, role) VALUES
  ('CKVC', 'Khalil Veracruz', 'khalil.veracruz@omc.com', 'Finance Director'),
  ('RIM',  'Rey Meran',       'rey.meran@omc.com',       'Senior Finance Manager'),
  ('LAS',  'Amor Lasaga',     'amor.lasaga@omc.com',     'Finance Supervisor'),
  ('BOM',  'Beng Manalo',     'beng.manalo@omc.com',     'Finance Manager'),
  ('JPAL', 'Jinky Paladin',   'jinky.paladin@omc.com',   'Tax & Compliance'),
  ('JPL',  'Jerald Loterte',  'jerald.loterte@omc.com',  'Accounting'),
  ('JI',   'Jasmin Ignacio',  'jasmin.ignacio@omc.com',  'Accounting'),
  ('JO',   'Jhoee Oliva',     'jhoee.oliva@omc.com',     'Accounting'),
  ('JM',   'Joana Maravillas','joana.maravillas@omc.com','Accounting'),
  ('RMQB', 'Sally Brillantes','sally.brillantes@omc.com','Accounts Payable'),
  ('JAP',  'Jane Apostol',    'jane.apostol@omc.com',    'Accounting'),
  ('JRMO', 'Jerome Morales',  'jerome.morales@omc.com',  'Accounting')
ON CONFLICT (code) DO NOTHING;

-- =========================================================
-- 2. TBWA Finance Logical Framework
-- =========================================================

-- Goal
WITH goal AS (
  INSERT INTO finance_logical_framework (
    level, code, title, description, indicators,
    means_of_verification, assumptions, sort_order
  ) VALUES (
    'goal',
    NULL,
    'Ensure 100% compliant and timely month-end closing and tax filing for TBWA SMP Finance.',
    'Overall goal of Finance Framework unified workbook.',
    '% of reports and tax filings submitted on time',
    'Approved BIR receipts, audit reports',
    'Finance systems remain stable',
    1
  )
  RETURNING id
),

-- Outcome
outcome AS (
  INSERT INTO finance_logical_framework (
    level, code, title, description, indicators,
    means_of_verification, assumptions, parent_id, sort_order
  ) SELECT
    'outcome',
    NULL,
    'Streamlined coordination between Finance, Payroll, Tax, and Treasury teams.',
    'Improved end-to-end coordination and reduced delay.',
    'Average delay < 1 day per process',
    'Task tracker, workspace logs',
    'All teams follow deadlines',
    goal.id,
    1
  FROM goal
  RETURNING id
),

-- Immediate Objective 1 (IM1) - Month-End Closing
im1 AS (
  INSERT INTO finance_logical_framework (
    level, code, title, description, indicators,
    means_of_verification, assumptions, parent_id, sort_order
  ) SELECT
    'immediate_objective',
    'IM1',
    'Month-End Closing',
    'Accurate and timely closing of books and reconciliations, including journal entries, accruals, WIP, and TB sign-off.',
    '% of TB reconciled; # of closing adjustments',
    'Reconciliation sheets, GL logs, month-close calendar',
    'Data complete and reviewed',
    outcome.id,
    1
  FROM outcome
  RETURNING id
),

-- Immediate Objective 2 (IM2) - Tax Filing Compliance
im2 AS (
  INSERT INTO finance_logical_framework (
    level, code, title, description, indicators,
    means_of_verification, assumptions, parent_id, sort_order
  ) SELECT
    'immediate_objective',
    'IM2',
    'Tax Filing Compliance',
    'Complete, on-time tax filing for payroll, VAT, and withholding taxes.',
    '% of filings submitted before BIR deadlines',
    'BIR confirmation receipts',
    'Government portals operational',
    outcome.id,
    2
  FROM outcome
  RETURNING id
)

-- Outputs & Activities under IM1 & IM2
INSERT INTO finance_logical_framework (
  level, code, title, description, indicators,
  means_of_verification, assumptions, parent_id, sort_order
)
-- Output for IM1
SELECT
  'output',
  NULL,
  'Completed journal entries, accruals, and reviewed reports.',
  'Journal entries and accruals finalized; All reports reviewed and approved.',
  '# of completed tasks per calendar',
  'Monthly compliance sheet',
  'Timely reviews and approvals',
  (SELECT id FROM im1),
  1
UNION ALL
-- Activities (IM1)
SELECT
  'activity',
  'IM1-ACT',
  'Month-End Closing Activities',
  '- Reconcile ledgers
- Post accruals
- Prepare WIP and TB
- Finalize balances
- Approve entries',
  'Daily completion %',
  'Month-close calendar',
  'No data loss',
  (SELECT id FROM im1),
  2
UNION ALL
-- Output for IM2
SELECT
  'output',
  NULL,
  'All BIR forms filed on time.',
  'BIR forms filed; Payment proofs uploaded.',
  '# of on-time filings',
  'BIR filing tracker',
  'Approvals received timely',
  (SELECT id FROM im2),
  1
UNION ALL
-- Activities (IM2)
SELECT
  'activity',
  'IM2-ACT',
  'Tax Filing Activities',
  '- Compute VAT
- Prepare 1601C, 0619E, 2550Q, 1702 forms
- Route for approvals
- File returns
- Upload proofs',
  'Filing rate vs deadline',
  'Tax filing tracker',
  'Portals accessible',
  (SELECT id FROM im2),
  2;

-- =========================================================
-- 3. BIR Forms + Filing Schedule Seed
-- =========================================================

-- Forms
INSERT INTO bir_forms (form_code, description) VALUES
  ('1601-C',  'Compensation / Withholding Tax'),
  ('0619-E',  'Monthly Remittance of Creditable Income Tax Withheld'),
  ('2550Q',   'Quarterly VAT Return'),
  ('1702Q',   'Quarterly Income Tax'),
  ('1702-RT', 'Annual Income Tax Return'),
  ('1601-EQ', 'Quarterly EWT'),
  ('2307',    'Certificate of Creditable Tax Withheld at Source')
ON CONFLICT (form_code) DO NOTHING;

-- Example schedule rows (2026 calendar year)
INSERT INTO bir_filing_schedule (
  bir_form_id, period_label, filing_deadline,
  prep_due, report_approval_due, payment_approval_due
)
SELECT
  (SELECT id FROM bir_forms WHERE form_code = '1601-C'),
  'Dec 2025',
  DATE '2026-01-15',
  DATE '2026-01-09',  -- Prep & File Request (Finance Supervisor)
  DATE '2026-01-12',  -- Report Approval (Senior Finance Manager)
  DATE '2026-01-13'   -- Payment Approval (Finance Director)
UNION ALL
SELECT
  (SELECT id FROM bir_forms WHERE form_code = '1601-C'),
  'Jan 2026',
  DATE '2026-02-14',
  DATE '2026-02-08',
  DATE '2026-02-11',
  DATE '2026-02-12'
UNION ALL
SELECT
  (SELECT id FROM bir_forms WHERE form_code = '1601-C'),
  'Feb 2026',
  DATE '2026-03-16',
  DATE '2026-03-10',
  DATE '2026-03-13',
  DATE '2026-03-14'
UNION ALL
SELECT
  (SELECT id FROM bir_forms WHERE form_code = '0619-E'),
  'Dec 2025',
  DATE '2026-01-15',
  DATE '2026-01-09',
  DATE '2026-01-12',
  DATE '2026-01-13'
UNION ALL
SELECT
  (SELECT id FROM bir_forms WHERE form_code = '0619-E'),
  'Jan 2026',
  DATE '2026-02-14',
  DATE '2026-02-08',
  DATE '2026-02-11',
  DATE '2026-02-12'
UNION ALL
SELECT
  (SELECT id FROM bir_forms WHERE form_code = '2550Q'),
  'Q1 2026',
  DATE '2026-04-25',
  DATE '2026-04-17',
  DATE '2026-04-22',
  DATE '2026-04-23'
UNION ALL
SELECT
  (SELECT id FROM bir_forms WHERE form_code = '1702Q'),
  'Q1 2026',
  DATE '2026-05-15',
  DATE '2026-05-07',
  DATE '2026-05-12',
  DATE '2026-05-13'
UNION ALL
SELECT
  (SELECT id FROM bir_forms WHERE form_code = '1702-RT'),
  'Annual 2025',
  DATE '2026-04-15',
  DATE '2026-04-07',
  DATE '2026-04-12',
  DATE '2026-04-13';

-- =========================================================
-- 4. BIR Process Steps
-- =========================================================

INSERT INTO bir_process_steps (
  step_number, step_name, process_detail,
  target_completion, responsible_role, responsible_person_code
) VALUES
  (1,
   'Preparation',
   'Gather data, prepare the BIR form, and draft the payment request (e.g., check voucher).',
   'BIR Deadline - 4 Business Days',
   'Finance Supervisor',
   'BOM'),
  (2,
   'Report Approval',
   'Senior Finance Manager reviews and approves the report data for accuracy and compliance. File Request is submitted to SFM.',
   'BIR Deadline - 2 Business Days',
   'Senior Finance Manager',
   'RIM'),
  (3,
   'Payment Approval',
   'Finance Director reviews and approves the release of funds for remittance.',
   'BIR Deadline - 1 Business Day',
   'Finance Director',
   'CKVC'),
  (4,
   'Filing & Payment',
   'The approved form is filed and the payment is remitted (electronically or over the counter).',
   'On or before the BIR Deadline',
   'Finance Supervisor',
   'CKVC');

-- =========================================================
-- 5. Monthly Task Matrix (examples)
-- =========================================================

INSERT INTO finance_monthly_tasks (
  employee_code, task_category, detailed_monthly_tasks,
  reviewed_by_code, approved_by_code,
  prep_days, review_days, approval_days
) VALUES
  -- RIM
  ('RIM',
   'Payroll & Personnel',
   'Process and record Payroll, Final Pay, SL conversions, and early retirement accrual.',
   'CKVC',
   'CKVC',
   1.0, 0.5, 0.5),
  ('RIM',
   'Tax & Provisions',
   'Calculate and record the monthly Tax Provision and PPB Provision (performance bonuses).',
   'CKVC',
   'CKVC',
   1.0, 0.5, 0.5),
  ('RIM',
   'Rent & Leases',
   'Record monthly rental Income/Expense and monthly amortization expense for employee hospitalization plans.',
   'CKVC',
   'CKVC',
   1.0, 0.5, 0.5),

  -- BOM
  ('BOM',
   'Accruals & Expenses',
   'Record accruals for Consultancy Fees and routine general expense accruals.',
   'RIM',
   'CKVC',
   1.0, 0.5, 0.5),
  ('BOM',
   'Prior Period Review',
   'Reverse or adjust temporary journal entries created in previous months; review prior month accruals and reclassifications.',
   'RIM',
   'CKVC',
   1.0, 0.5, 0.5),
  ('BOM',
   'Reconciliations',
   'Perform monthly bank reconciliations and GL account reconciliations.',
   'RIM',
   'CKVC',
   1.5, 0.5, 0.5),

  -- JPAL
  ('JPAL',
   'WIP/OOP Management',
   'Recognize and reclassify costs to ensure they are correctly categorized as WIP or internal OOP; prepare WIP schedules.',
   'BOM',
   'CKVC',
   1.0, 0.5, 0.5),
  ('JPAL',
   'VAT & Taxes',
   'Compile and record monthly input VAT entries and monthly VAT Report.',
   'BOM',
   'CKVC',
   1.0, 0.5, 0.5),
  ('JPAL',
   'BIR Filings',
   'Prepare monthly BIR forms (1601-C, 0619-E) and coordinate filing process.',
   'RIM',
   'CKVC',
   2.0, 0.5, 0.5),

  -- LAS
  ('LAS',
   'AP Aging - WC',
   'Prepare AP Aging report for working capital submission.',
   'RIM',
   'CKVC',
   1.0, 0.5, 0.5),
  ('LAS',
   'Vendor Management',
   'Review and process vendor invoices, coordinate payments.',
   'RIM',
   'CKVC',
   1.5, 0.5, 0.5),

  -- RMQB
  ('RMQB',
   'Expense Reclassification',
   'Assign and reclassify expenses for employee cellphone allowance and similar costs to correct cost centers.',
   'LAS',
   'CKVC',
   1.0, 0.5, 0.5),
  ('RMQB',
   'Accounts Payable Processing',
   'Process supplier invoices, prepare payment vouchers, and maintain AP ledger.',
   'LAS',
   'CKVC',
   2.0, 0.5, 0.5),

  -- JAP
  ('JAP',
   'Revenue Accruals',
   'Compile documents for revenue accrual attachments and ensure correct posting.',
   'JPAL',
   'CKVC',
   1.0, 0.5, 0.5),
  ('JAP',
   'AR Management',
   'Prepare accounts receivable aging reports and follow up on collections.',
   'JPAL',
   'CKVC',
   1.5, 0.5, 0.5),

  -- JRMO
  ('JRMO',
   'WIP Schedule',
   'Prepare WIP schedule summary per job.',
   'JPAL',
   'CKVC',
   1.0, 0.5, 0.5),
  ('JRMO',
   'Job Costing',
   'Track and allocate costs to specific jobs for accurate project profitability reporting.',
   'JPAL',
   'CKVC',
   1.5, 0.5, 0.5),

  -- JPL
  ('JPL',
   'General Ledger Maintenance',
   'Post journal entries, maintain chart of accounts, and ensure GL integrity.',
   'BOM',
   'CKVC',
   1.5, 0.5, 0.5),
  ('JPL',
   'Financial Reporting',
   'Prepare monthly financial statements and supporting schedules.',
   'RIM',
   'CKVC',
   2.0, 0.5, 0.5),

  -- JI
  ('JI',
   'Cash Management',
   'Monitor daily cash positions, process fund transfers, and maintain cash flow records.',
   'BOM',
   'CKVC',
   1.0, 0.5, 0.5),
  ('JI',
   'Petty Cash & Advances',
   'Process employee cash advances and petty cash replenishments.',
   'LAS',
   'CKVC',
   1.0, 0.5, 0.5),

  -- JO
  ('JO',
   'Fixed Assets',
   'Track fixed asset additions, disposals, and calculate monthly depreciation.',
   'BOM',
   'CKVC',
   1.0, 0.5, 0.5),
  ('JO',
   'Expense Analysis',
   'Analyze monthly operating expenses and prepare variance reports.',
   'BOM',
   'CKVC',
   1.5, 0.5, 0.5),

  -- JM
  ('JM',
   'Payroll Support',
   'Assist with payroll processing, employee data maintenance, and payroll reconciliations.',
   'RIM',
   'CKVC',
   1.0, 0.5, 0.5),
  ('JM',
   'Benefits Administration',
   'Process government remittances (SSS, PhilHealth, Pag-IBIG) and maintain employee benefit records.',
   'RIM',
   'CKVC',
   1.5, 0.5, 0.5);
