DROP TABLE IF EXISTS service_requests_clean;

CREATE TABLE service_requests_clean AS
SELECT
    creation_date::TIMESTAMP AS creation_date,

    TRIM(status) AS status,

    UPPER(TRIM(postal_code_prefix)) AS postal_code_prefix,

    NULLIF(TRIM(intersection_street_1), '') AS intersection_street_1,
    NULLIF(TRIM(intersection_street_2), '') AS intersection_street_2,

    TRIM(ward) AS ward,

    TRIM(service_request_type) AS service_request_type,

    TRIM(division) AS division,

    TRIM(section) AS section,

    NULLIF(TRIM(subsection), '') AS subsection
FROM service_requests_raw
WHERE creation_date IS NOT NULL;

SELECT COUNT(*) FROM service_requests_raw;
