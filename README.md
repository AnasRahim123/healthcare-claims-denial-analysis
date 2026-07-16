# Healthcare Claims Denial & Appeals Analysis

SQL analysis of a healthcare claims dataset to identify denial patterns and quantify appeal recovery potential using PostgreSQL.

## Objective

Insurance claim denials cost healthcare organizations significant recoverable revenue. This project analyzes 120,000 claims to answer three questions:

1. Do denial rates vary by payer type?
2. Do denial rates vary by procedure (CPT code)?
3. When claims are appealed, how often does the appeal succeed — and does that vary by denial reason?

## Dataset

Three relational tables in PostgreSQL (`medical_claims_db`):

- **claims_main** (120,000 rows) — one row per claim, including `payer_type`, `cpt_code`, and `outcome` (approved/denied)
- **denial_labels** (33,664 rows) — denied claims only, including `denial_category`, `appealable` flag, `appeal_success_probability`, and `estimated_recovery_usd`
- **payer_rules** (294 rows) — lookup table of payer-specific billing rules by payer type and CPT code

## Queries & Findings

### Query 1: Denial Rate by Payer Type
Denial rates across all six payer types (Medicaid_Managed, Medicare_Advantage, Medicare_FFS, Commercial_HMO, Commercial_PPO, Commercial_EPO) ranged narrowly from **27.7% to 28.5%**. Payer type alone does not meaningfully predict denial risk.

### Query 2: Denial Rate by CPT Code
Across all procedure codes, denial rates ranged from **25.7% to 30.7%** — again a tight band. Procedure type alone does not create major variation in denial likelihood either.

### Query 3: Appeal Success Probability by Denial Category
This is where the real variation shows up. Filtered to appealable denied claims, average predicted appeal success rate by category:

| Denial Category | Appealable Claims | Avg. Predicted Success Rate | Total Potential Recovery |
|---|---|---|---|
| Coding Error | 7,344 | 74.16% | $12,211,320.27 |
| Bundling | 1,692 | 62.02% | $2,253,115.26 |
| Medical Necessity | 9,444 | 47.07% | $9,881,803.13 |
| Auth Missing | 6,140 | 40.09% | $5,635,188.10 |
| Eligibility | 4,084 | 27.00% | $2,523,871.17 |

**Key takeaway:** Unlike payer type and CPT code, appeal success rate varies dramatically by denial reason. Coding-error denials are worth appealing nearly every time (74% predicted success), while eligibility denials are rarely worth the effort (27%). This suggests appeals staff should prioritize coding-error and bundling denials first for the highest return on recovery effort.

## Tools
PostgreSQL, SQL (CASE WHEN, GROUP BY, aggregate functions)

## Files
- `setup.sql` — table schema definitions
- `load_data.sql` — data load process
- `queries.sql` — final three analysis queries with comments
