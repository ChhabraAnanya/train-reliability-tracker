# UK Train Reliability Tracker

A project to measure how reliably UK trains arrive, by comparing scheduled and actual arrival times and recording cancellations.

**Status:** early development. The project skeleton and database schema are in place. Data collection and the web front end are not built yet.

## Tech stack
- Java 21 and Spring Boot 4.2
- PostgreSQL 18, run with Docker Compose
- Flyway for database migrations
- React (planned)

## Getting started
You need JDK 21, Maven and Docker.

1. Copy the example settings and choose a local database password:

       cp env.example .env

2. Start the database:

       docker compose up -d --wait

3. Run the application from the project folder:

       mvn spring-boot:run

Flyway creates the database tables when the application starts.

## Data model
The `train_arrival` table holds one row per service, service date and station.

| Column | Meaning |
| --- | --- |
| `service_id` | Identifier of the train service |
| `service_date` | Date the service runs |
| `station_code` | Three-letter station code |
| `scheduled_time` | When the train was due |
| `actual_time` | When it arrived, empty if unknown or cancelled |
| `cancelled` | Whether the arrival was cancelled |

## Design decisions
- **Versioned migrations:** schema changes are recorded in Git and applied in order.
- **Timestamps with time zone:** times stay unambiguous when the clocks change.
- **Unique constraint:** the same arrival cannot be stored twice. A service calling at one station twice in a day is not yet supported.

## Roadmap
1. Collect arrival data
2. Calculate reliability figures
3. Build the React front end
