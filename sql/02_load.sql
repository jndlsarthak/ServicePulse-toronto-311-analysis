COPY service_requests_raw (
    creation_date,
    status,
    postal_code_prefix,
    intersection_street_1,
    intersection_street_2,
    ward,
    service_request_type,
    division,
    section,
    subsection
)
FROM 'absolute_path/toronto-311-service-request-analysis/data/SR2025_final.csv'
DELIMITER ','
CSV HEADER;


