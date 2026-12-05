# SENA Architecture

## Services
- **React/Vite frontend:** responsive command-centre interface and visual analytics.
- **Node/Express API:** application-facing API and service coordination.
- **FastAPI analytics service:** analytical endpoints and Python data/ML layer.
- **PostgreSQL:** relational persistence for cricket entities and match data.
- **Docker Compose:** repeatable local orchestration.

## Data flow
1. Data adapters fetch/import source datasets.
2. Normalisation maps source teams, players, venues, matches and deliveries to canonical IDs.
3. Validation checks match identity, dates, innings, delivery sequence, duplicates and referential integrity.
4. Validated records are stored with provenance and source timestamps.
5. Analytics aggregate descriptive and matchup statistics.
6. Prediction services produce estimates with model version, input context and uncertainty.
7. The UI presents findings with supporting sample sizes and caveats.

## Design constraints
- Keep provider-specific APIs behind adapters.
- Keep credentials on the server and out of browser bundles/Git.
- Keep raw source data separate from canonical curated data.
- Avoid leakage by using time-based train/test validation.
- AI-generated prose must be grounded in structured, verified findings; provide template-based fallback.
