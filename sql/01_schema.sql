DROP TABLE IF EXISTS service_requests_raw;

CREATE TABLE service_requests_raw (
    creation_date TEXT,
    status TEXT,
    postal_code_prefix TEXT,
    intersection_street_1 TEXT,
    intersection_street_2 TEXT,
    ward TEXT,
    service_request_type TEXT,
    division TEXT,
    section TEXT,
    subsection TEXT
);
