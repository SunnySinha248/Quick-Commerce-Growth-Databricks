# Quick-Commerce Growth Control Tower | Databricks

**Sunny Sinha · Academic portfolio project**

An end-to-end growth strategy analytics prototype for a quick-commerce business, inspired by retail growth charters. The project combines Databricks SQL, PySpark, Delta Lake, experimental incrementality, unit economics, funding sensitivity, partnership efficiency, and a native four-page executive dashboard.

> All datasets, brands, partners, offers, and business outcomes are simulated. This is not a Swiggy Instamart engagement or evidence of real business impact. The three experiment populations are separate and may overlap; allocation counts are not verified unique customers.
## Interactive Dashboard & Visual Reports

Built and published using Databricks AI/BI Dashboards
with Genie-assisted development.

| Dashboard | PDF Report |
|---|---|
| RsX Brand Funding | [View Dashboard](dashboard/01_RsX_Brand_Funding.pdf) |
| Strategic Partnerships | [View Dashboard](dashboard/02_Strategic_Partnerships.pdf) |
| Bank & UPI Alliances | [View Dashboard](dashboard/03_Bank_UPI_Alliances.pdf) |
| Business Alerts | [View Dashboard](dashboard/04_Business_Alerts.pdf) |

All figures and business outcomes are simulated for
academic and portfolio purposes.
## Executive findings

| Growth charter | Experimental scope | Key result |
| --- | --- | --- |
| RsX brand funding | 4 SKU campaigns, 3 cohorts, 3 arms, 18,000 allocations | 425 estimated incremental orders, 67.18% weighted brand-funded share, ₹17.98 CPIO, ₹6,115 incremental contribution |
| Strategic partnerships | 3 partners, 2 cohorts, 12,000 allocations | 215 incremental orders (115 New, 100 Dormant), ₹27.49 weighted CPIO |
| Bank & UPI alliances | 4 offers, 8,000 allocations, 370 redemptions | UPI: 105 incremental orders, ₹7.05 CPIO, ₹2,410 contribution; bank card: 35 orders, ₹90 CPIO, −₹2,100 contribution |
| Business monitoring | Three charter-specific decision sets | 4 high-priority exception records; native SQL alert manually executed and returned Triggered |

### RsX: prioritize profitable, brand-funded growth

| Product | Incremental orders | Brand-funded share | CPIO | Incremental contribution |
| --- | ---: | ---: | ---: | ---: |
| Milk | 130 | 80% | ₹7.04 | ₹2,335 |
| Biscuits | 145 | 70% | ₹12.41 | ₹2,550 |
| Shampoo | 115 | 75% | ₹20.00 | ₹2,875 |
| Juice | 35 | 25% | ₹75.00 | −₹1,645 |

- Personalized offers produced 1,010 orders versus 585 control and 788 generic orders, with 6,000 allocations per arm.
- Dormant cohort conversion moved from 4% to 11% (+7 percentage points; +175% relative uplift); Active moved from 17% to 24.75%; New moved from 8.25% to 14.75%.
- Juice requires 72% brand funding to break even at the observed order volumes and discount, versus 25% currently. At 75% funding, modeled incremental contribution becomes ₹105; at 80%, ₹280.
- Illustrative action: prioritize Milk, selectively scale Biscuits, optimize Shampoo, and pause/renegotiate Juice funding.

### Partnerships: optimize acquisition and reactivation economics

| Partner | Channel | New incremental orders | Dormant incremental orders | Weighted CPIO |
| --- | --- | ---: | ---: | ---: |
| A | UPI referral | 60 | 60 | ₹14.17 |
| B | Rewards platform | 40 | 35 | ₹29.47 |
| C | Non-UPI affiliate | 15 | 5 | ₹100.00 |

Prioritize Partner A, optimize B, and renegotiate C. No partnership contribution is reported because comparable contribution inputs were not supplied.

### Payment alliances: prioritize efficient cashback offers

| Offer | Incremental orders | Platform burn | CPIO | Incremental contribution |
| --- | ---: | ---: | ---: | ---: |
| UPI A | 60 | ₹240 | ₹4.00 | ₹1,560 |
| UPI B | 45 | ₹500 | ₹11.11 | ₹850 |
| Bank A | 30 | ₹1,350 | ₹45.00 | −₹450 |
| Bank B | 5 | ₹1,800 | ₹360.00 | −₹1,650 |

Prioritize UPI A, scale UPI B selectively, and pause/renegotiate the bank offers under the modeled economics.

## Architecture

```mermaid
flowchart LR
    A[CSV seed inputs] --> B[Bronze schemas]
    A2[SQL VALUES synthetic seeds] --> B
    B --> C[PySpark validation and enrichment]
    C --> D[Silver Delta tables]
    D --> E[Gold SQL KPIs and decision tables]
    E --> F[Four-page AI/BI dashboard]
    E --> G[Cross-charter business alert view]
    G --> H[Databricks SQL alert]
```

| Layer | Implementation |
| --- | --- |
| Bronze | Raw product, campaign, experiment, partnership and payment datasets; 7 source tables |
| Silver | Validated joins and enrichment into 3 Delta tables: campaign_performance, partner_performance, payment_performance |
| Gold | 14 Delta tables for campaign, cohort, funding, partner and payment metrics/decisions; 1 consolidated business_alerts view |
| Consumption | 4 dashboard pages, 13 local datasets, SQL alert with first-row threshold and notification destination |

## Methods and KPI definitions

- Incremental orders = treatment orders − control orders × treatment allocations / control allocations. The RsX treatment is the Personalized arm.
- Conversion uplift (percentage points) = treatment conversion % − control conversion %. Relative uplift = uplift / control conversion % × 100 (when nonzero).
- RsX brand-funded share = brand subsidy / total subsidy. Portfolio share is weighted by total funded amounts, not the average of product percentages.
- RsX platform burn = personalized orders × platform-funded discount per order.
- Payment platform burn = redemptions × (cashback per redemption − partner funding per redemption).
- Partnership cost = fixed partner cost plus variable per-treatment-order cost.
- CPIO = relevant platform or partnership cost / estimated incremental orders; undefined for non-positive incremental orders. Portfolio CPIO uses total cost / total incremental orders.
- Incremental contribution = incremental orders × assumed contribution per incremental order − platform burn (RsX/payment models).
- Break-even brand funding share = 100 × [1 − (incremental orders × contribution per order)/(personalized orders × discount per order)], holding volumes and discounts fixed; the underlying notebook applies a floor to nonnegative required funding.
- Rule-based thresholds are illustrative, not company policy. Point estimates do not prove effects or include significance confidence intervals.

## Repository contents

| Path | Purpose |
| --- | --- |
| [notebooks/](notebooks/) | Databricks IPython notebook with SQL/PySpark code, section descriptions and original saved output |
| [data/](data/) | Three original CSVs for RsX; partner and payment SQL seeds are embedded in the notebook |
| [dashboard/](dashboard/) | Native Databricks dashboard JSON definition and usage notes |
| [results/](results/) | 14 CSV result snapshots extracted from original notebook outputs; inspect without Databricks |
| [alerts/](alerts/) | SQL alert query and setup instructions |

## Reproduce in Databricks

1. Use a Databricks workspace with serverless compute, a SQL warehouse, a catalog named `workspace`, and permissions to create schemas and tables. Alternatively replace the catalog prefix consistently in the notebook, dashboard dataset source paths, and alert query.
2. Import [the Databricks notebook](notebooks/Quick_Commerce_Growth_Databricks.ipynb). Run the three schema-creation statements near the start to create `quick_commerce_bronze`, `quick_commerce_silver`, and `quick_commerce_gold`. If the environment requires one SQL statement per cell, run those statements separately.
3. Upload the three CSVs in [data/](data/) into the Bronze schema as `products`, `campaigns`, and `experiment_results`, keeping the header as column names and inferring types. Verify numeric fields are numeric and the source row counts are 4, 4, and 36. Use an isolated sandbox: the notebook writes/replaces tables with the same names.
4. Run the notebook top to bottom using Databricks compute. Do not try running the SQL magic cells in plain Jupyter without a compatible Databricks runtime. Partnership and payment seed data are created automatically.
5. Confirm the result outputs match the [saved results](results/). Import the dashboard JSON, check the dataset sources and filters, then publish as appropriate for your own permissions. The original dashboard was published privately, not exposed as a public link.
6. Configure the SQL alert as described in [alerts/](alerts/).

## Reproducibility and limitations

- The original notebook was executed in Databricks Free Edition; the public copy removes duplicate checks, blank cells and internal execution metadata and adds explanatory Markdown. It preserves business calculations and saved table output, except one physical-table diagnostic output reduced to the confirmed Delta format.
- Original dashboard export is retained rather than hand-editing its native query reference identifiers. Dashboard import and the cleaned notebook have not been rerun in a fresh workspace. All dataset source references depend on the Gold schema names.
- The funding sensitivity export uses categorical X-axis spacing. Read the labeled scenario values and exact break-even threshold, not distances between X-axis points. Verify layout, chart grouping, labels and filter behavior after import. Portfolio-wide executive KPIs and cohort-wide views are not product- or partner-specific.
- Only the original high-priority SQL alert execution is verified; no ongoing production monitoring, live refresh, scheduled pipeline, or repeat notification is claimed.
- Source data is aggregated experimental input, not individual user-level logs. No statistical inference, retention, LTV or real-world causality claims are made. Sensitivity holds order volumes, discounts and unit contributions constant; estimates do not incorporate changing consumer behavior or additional overheads.
