# SENA — Cricket Intelligence & Performance Analytics

**Understand the conditions. Decode the opposition. Plan the game.**

SENA is a cricket intelligence platform prototype for player scouting, opposition analysis, match preparation and performance analytics.

## MVP scope
- T20-first prototype with IPL (2020 onwards) and international T20 as planned data targets.
- Player, team, match and venue intelligence workflows.
- Player comparisons and scenario exploration.
- Explicit sample-size and confidence considerations in analytical outputs.

## Architecture
- **Frontend:** React + Vite
- **Application API:** Node.js + Express
- **Analytics API:** Python + FastAPI
- **Database:** PostgreSQL
- **Local orchestration:** Docker Compose

## Run locally (macOS)
1. Install and open Docker Desktop.
2. Clone this repository:
   `git clone https://github.com/Harshtgithub/sena-cricket-intelligence.git`
3. Enter the project folder:
   `cd sena-cricket-intelligence`
4. Copy environment defaults:
   `cp .env.example .env`
5. Start services:
   `docker compose up --build`
6. Open the frontend at [http://localhost:5173](http://localhost:5173).

To stop the services, press Ctrl+C or run `docker compose down`.

## Important prototype limitations
This repository is a starter implementation, not a production-ready cricket intelligence system. The current dashboard includes illustrative/sample data. It does **not** yet contain a verified Cricsheet ingestion pipeline, complete IPL/international datasets, trained predictive models, live match feeds, verified historical pitch/weather data, production AI explanations, or finished report export. Do not treat demo metrics or predictions as real scouting advice.

## Data principles
- Cricsheet is the intended primary source for historical ball-by-ball data, subject to coverage and licensing review.
- Supplementary sources must be deduplicated, mapped and validated before integration.
- Persist source provenance and ingestion/validation timestamps.
- Display sample sizes and uncertainty; do not present correlation as causation.
- Never fabricate pitch or weather observations when records are unavailable.

## Project documentation
- [Architecture](docs/ARCHITECTURE.md)
- [Roadmap](docs/ROADMAP.md)
- [Sample data notes](data/sample/README.md)

## License
No license has been selected yet. All rights and reuse permissions remain with the respective owners until a license is added.
