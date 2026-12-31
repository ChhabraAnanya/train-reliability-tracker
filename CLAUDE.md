# UK train reliability tracker

## Goals
- Track how reliably UK trains arrive, using scheduled vs actual times and cancellations.
- Portfolio project for graduate job applications.
- The author must understand all of it: explain every new file and design choice.

## Stack
Java 21, Spring Boot 4.2, PostgreSQL 18 (Docker Compose), Flyway, React (later).

## Conventions
- Work in small steps. Do what was asked, then stop.
- Schema changes go in new Flyway migrations (V2__..., V3__...). Never edit an applied one.
- Timestamps are `timestamptz`; `service_date` is the railway's service date, not derived from a timestamp.
- Station codes are 3-letter CRS codes (e.g. AFK).
- Say plainly what was and wasn't run or tested.

## Git
- Remote `origin`: https://github.com/ChhabraAnanya/train-reliability-tracker.git
- After each step, show the changes and a suggested commit message, then wait for approval before committing and pushing.
- Never commit secrets, API keys or `.env` files. Local values go in `.env` (ignored); `env.example` lists the names.

## Current state
- Project skeleton and `train_arrival` table. No data fetching, no front end.

## Run
    cp env.example .env   # first time only, then set a password
    docker compose up -d
    mvn spring-boot:run
