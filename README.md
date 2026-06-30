# Real Time Retail Inventory Analytics and Data Reconciliation

Real-time retail inventory analysis across event-driven systems, with SQL
reconciliation logic and Power BI dashboards that achieved 99.9% inventory
accuracy for merchandising data.

## Tech Stack
SQL, PostgreSQL, Apache Kafka, Redis, Power BI

## Highlights
- Analyzed real-time inventory data flows across event-driven systems
- SQL reconciliation logic resolving stock conflicts across sources
- Validation of stock-sync and webhook updates for data accuracy and integrity
- Power BI dashboards tracking inventory KPIs, stock discrepancies, data quality

## Structure
- `sql/`        — reconciliation and validation queries
- `pipeline/`   — Kafka consumer / sync logic
- `dashboards/` — Power BI notes and exports
