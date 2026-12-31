CREATE TABLE train_arrival (
    id             BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    service_id     TEXT        NOT NULL,
    service_date   DATE        NOT NULL,
    station_code   VARCHAR(3)  NOT NULL,
    scheduled_time TIMESTAMPTZ NOT NULL,
    actual_time    TIMESTAMPTZ,           -- NULL until known, or if cancelled
    cancelled      BOOLEAN     NOT NULL DEFAULT FALSE,
    CONSTRAINT uq_train_arrival_service_date_station
        UNIQUE (service_id, service_date, station_code)
);
