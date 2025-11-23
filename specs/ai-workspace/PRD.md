# 📄 PRD — InsightPulseAI Workspace

*Notion-AI × ClarityPPM with ECharts Analytics Layer*
Version: **1.0.0**
Owner: **Jake Tolentino (InsightPulseAI)**
Status: **Approved for Development**

---

## 1. 📌 Executive Summary

InsightPulseAI Workspace is a unified operational platform combining:

* **Notion-style documents and databases**
* **ClarityPPM-grade project/portfolio management**
* **Agent-powered automation and insights**
* **Interactive ECharts performance dashboards**

The system centralizes planning, execution, reporting, and decision support for enterprise workflows across creative, finance, operations, HR, and AI-assisted automation.

This replaces siloed tools (Notion, ClarityPPM, Monday.com, Excel dashboards, internal docs) with a single, AI-native workspace tailored to InsightPulseAI and TBWA SMP operational stack.

---

## 2. 🎯 Vision

> "A unified digital workspace where work is documented, tracked, analyzed, automated, and explained — with AI actively assisting execution, not just storing information."

---

## 3. 🧩 Product Pillars

| Pillar                           | Description                                                                  |
| -------------------------------- | ---------------------------------------------------------------------------- |
| **Unified Workspace**            | Pages, docs, wikis, SOPs, and structured knowledge in one system             |
| **PPM & Execution Engine**       | Projects, tasks, budgets, capacity, OKRs, roadmaps, risks                    |
| **Analytics & Visibility**       | ECharts dashboards for workloads, financials, velocity, risk                 |
| **AI Support & Automation**      | Agents generate plans, explain dashboards, summarize work, trigger workflows |
| **Extensibility & Integrations** | Supabase, Odoo CE, Mattermost, n8n, FastAPI, Edge Jobs                       |

---

## 4. 🧭 User Personas

| Persona                          | Needs                                                  | KPIs                       |
| -------------------------------- | ------------------------------------------------------ | -------------------------- |
| **Executive / Managing Partner** | Portfolio visibility, cost/risk view, what-if planning | ROI, margin, resource load |
| **Department Head / PMO**        | Planning, dashboards, roadmaps, budgeting              | On-time/On-budget delivery |
| **Team Lead**                    | Tasks, sprint management, dashboard insight            | Throughput, cycle time     |
| **Individual Contributor**       | Documentation, tasks, notifications                    | Task completion rate       |
| **AI Agent / Automation**        | Structured routing, triggers, logs                     | Latency, success rate      |

---

## 5. 🛠️ Scope (MVP → Phase Roadmap)

### **Phase 1: Foundation (MVP)**

* Workspace + page editor
* Project + task database (table, kanban, calendar)
* Single portfolio dashboard using ECharts
* Supabase auth + permissions
* AI actions: summarization + task drafting

### **Phase 2: PPM & Portfolio Intelligence**

* Roadmaps, risk matrix, budgets vs actuals, OKRs
* Resource allocation + capacity planner
* Scenario modeling
* AI workload planning + constraints solver

### **Phase 3: Full AI-First Workspace**

* Automated reporting
* Dashboard explanations + anomaly detection
* Task automation via n8n and AgentOps workflows
* Enterprise roles + Odoo integration
* Voice agent execution layer

---

## 6. 📚 Functional Requirements

### **6.1 Workspace**

| Feature             | Requirement                       |
| ------------------- | --------------------------------- |
| Pages / Blocks      | Drag, edit, reorder, versioning   |
| Database Blocks     | Add table, kanban, timeline views |
| Permissions         | Workspace > Page > Object RLS     |
| Comments + Mentions | Threaded collaboration            |

### **6.2 PPM Engine**

| Module               | Requirement                    |
| -------------------- | ------------------------------ |
| Projects             | Lifecycle, scoring, taxonomy   |
| Portfolio Management | Visibility, dependency mapping |
| Tasks                | Subtasks, status, sprint cycle |
| Resource Planner     | Allocation %, cost rates       |
| Risks + Issues       | Scoring model + escalation     |
| Budgets + Actuals    | Variance tracking              |

### **6.3 Analytics (ECharts)**

| Chart Type         | Use Case              |
| ------------------ | --------------------- |
| Timeline (Gantt)   | Projects / Roadmap    |
| Resource Heatmap   | Capacity overload     |
| Bubble Matrix      | Value vs Risk scoring |
| Variance Waterfall | Budget tracking       |
| Burndown / Burnup  | Sprint execution      |

### **6.4 AI Features**

| Capability               | Example                                         |
| ------------------------ | ----------------------------------------------- |
| Summarization            | "Summarize this page."                          |
| Decision Support         | "Which project should pause based on capacity?" |
| Forecasting              | "Predict delivery risk."                        |
| Generation               | Draft roadmap, PRD, meeting notes               |
| Dashboard Explainability | "Tell me why performance dipped."               |

---

## 7. 🧪 Acceptance Criteria

| Area        | Criteria                                    |
| ----------- | ------------------------------------------- |
| Workspace   | Fast loading (<300ms block interactions)    |
| PPM Engine  | 100% CRUD with history + rollback           |
| ECharts     | Real-time refresh via Supabase subscription |
| AI Actions  | Responses < 5-7 seconds                     |
| Deployment  | Fully functional Supabase/Vercel CI/CD      |
| Permissions | Row-level security enforced everywhere      |

---

## 8. 🏗️ System Architecture

**Frontend**: Next.js + Material 3 + Monaco block editor
**Charts**: Apache ECharts (dynamic config blocks)
**Backend**: Supabase Postgres, Prisma, RLS + RPC
**Automations**: n8n, Edge cron jobs, FastAPI triggers
**AI Orchestration**: Claude Code CLI + Agent SDK + RAG
**Integrations**:

* Odoo CE modules (Finance + HR workflows)
* Mattermost Webhooks (notifications)
* n8n workflows (ETL and automation)

---

## 9. 📑 Data Model (Core Entities)

| Entity           | Key Fields                                               |
| ---------------- | -------------------------------------------------------- |
| Workspace        | `id`, `name`, `logo`, `settings`                         |
| Page             | `id`, `workspace_id`, `title`, `tree_order`, `blocks`    |
| Project          | `id`, `owner`, `dates`, `risk_score`, `budget`, `status` |
| Task             | `project_id`, `assignee`, `priority`, `due`, `status`    |
| Resource         | `role`, `capacity`, `rate`                               |
| Allocation       | `resource_id`, `project_id`, `% allocation`              |
| Dashboard Config | `name`, `query`, `ECharts JSON`, `filters`               |

---

## 10. 🚀 Delivery Plan

| Milestone | Output                           | ETA     |
| --------- | -------------------------------- | ------- |
| M1        | Base workspace + database        | Week 2  |
| M2        | ECharts analytics                | Week 4  |
| M3        | AI embedded actions              | Week 6  |
| M4        | Resource planner + budget engine | Week 10 |
| M5        | Full rollout + onboarding        | Week 12 |

---

## 11. 🧱 Non-Functional Requirements

| Category     | Target                                          |
| ------------ | ----------------------------------------------- |
| Performance  | <200ms DB response with caching                 |
| Scalability  | 10K tasks, 500 projects, 2M audit events        |
| Offline Mode | Draft editing sync                              |
| Security     | Supabase RLS, JWT auth, encrypted AI transport  |
| Compliance   | Logs retained 12 months, audit trails immutable |

---

## 12. 🧨 Risks & Mitigations

| Risk                         | Mitigation                                     |
| ---------------------------- | ---------------------------------------------- |
| Feature creep                | Strict governance + phased rollout             |
| User adoption resistance     | Guided onboarding + AI assistant               |
| Data architecture complexity | Modular DB + views + strict naming conventions |

---

## 13. 📦 Success Criteria (KPIs)

| Metric                          | Target                    |
| ------------------------------- | ------------------------- |
| Planning → reporting cycle time | ↓ 60%                     |
| Manual data entry               | ↓ 80%                     |
| Report generation effort        | ↓ 90%                     |
| Portfolio health accuracy       | ≥ 95% automated detection |

---

## 14. ⭐ Future Extensions

* Voice-first execution with VoxCPM
* Predictive resourcing using time-series ML
* CI-linked execution dashboards (GitHub/N8N Agents)
* AI-guided "meeting-less" sprint planning

---

## 15. 📁 Folder Placement (Spec-Kit)

```
/specs/
 └── ai-workspace/
      ├── PRD.md
      ├── DATA_MODEL.md
      ├── UI_FLOW.drawio
      ├── ROADMAP.md
      └── AI_ACTIONS_LIBRARY.md
```
