--UNDERSTANDING TRENDS

--HOW DOES THE NUMBER OF SERVICE REQUESTS CHANGE MONTH BY MONTH IN 2025?
-- WHY THIS MATTERS: Helps understanding the seasonality, worload planning, budget justification
SELECT 
    DATE_TRUNC('month', creation_date) AS month,
    COUNT(*) AS total_requests
FROM service_requests_clean
WHERE EXTRACT(YEAR FROM creation_date) = 2025
GROUP BY month
ORDER BY month;



--WHAT ARE THE MOST COMMON SERVICE REQUEST TYPES?
--WHY THIS MATTERS: Helps understanding what types of services are the most requested ones so that investments can be made smartly
SELECT
    service_request_type AS service_type,
    COUNT(*) AS number_of_requests
FROM service_requests_clean
GROUP BY service_request_type
ORDER BY number_of_requests DESC
LIMIT 5;



--WHICH DIVISION HANDLES THE MOST REQUESTS
--WHY THIS MATTERS: Helps regulating resource allocation, staffing decisions
SELECT
    division,
    COUNT(*) AS requests_handled
FROM service_requests_clean
GROUP BY division
ORDER BY requests_handled DESC
LIMIT 1; 



--WHAT KIND OF SERVICES ARE MOST LIKELY TO REMAIN UNSOLVED?
--WHY THIS MATTERS: Helps identifying the systemic failures or slow processes
SELECT
    service_request_type,
    COUNT(*) AS unresolved_requests
FROM service_requests_clean
WHERE status != 'Completed'
GROUP BY service_request_type
ORDER BY unresolved_requests DESC;



--WHICH POSTAL CODES GENERATE THE MOST REQUESTS?
--WHY THIS MATTERS : Helps in hyper-local planning and enforcement focus
SELECT
    postal_code_prefix AS postal_code,
    COUNT(*) AS number_of_requests
FROM service_requests_clean
GROUP BY postal_code 
ORDER BY number_of_requests DESC;



--WHICH SERVICE REQUESTS ARE GETTING WORSE OVER TIME 
-- WHY THIS MATTERS: shows ability to detect emerging problems early 
WITH monthly_counts AS (
    SELECT
        service_request_type,
        DATE_TRUNC('month', creation_date) AS month,
        COUNT(*) AS requests
    FROM service_requests_clean
    WHERE EXTRACT(YEAR FROM creation_date) = 2025
    GROUP BY service_request_type, month
)
SELECT
    service_request_type,
    MAX(requests) - MIN(requests) AS growth
FROM monthly_counts
GROUP BY service_request_type
ORDER BY growth DESC;



--WHICH ARE THE WARDS WITH HIGH VOLUME BUT POORLYT RESOLVED RATE?
--WHY THIS MATTERS: highlights wards that generate a large number of service requests while also exhibiting high unresolved rates
SELECT
    ward,
    COUNT(*) AS total_requests,
    COUNT(*) FILTER (WHERE status != 'Completed') AS unresolved_requests,
    ROUND(
        COUNT(*) FILTER (WHERE status != 'Completed')::numeric
        / COUNT(*) * 100, 2
    ) AS unresolved_percentage
FROM service_requests_clean
GROUP BY ward
HAVING COUNT(*) > 500
ORDER BY unresolved_percentage DESC;



--ARE CERTAIN DIVISIONS SPECIALISTS OR GENERALISTS?
-- WHY THIS MATTERS: Shows whether divisions focus on specific service types or handle everything
SELECT
    division,
    COUNT(DISTINCT service_request_type) AS total_distinct_requests,
    COUNT(*) AS total_requests
FROM service_requests_clean
GROUP BY division
ORDER BY total_distinct_requests DESC;


--DO A SMALL NUMBER OF SERVICE TYPES CREATE MOST OF THE WORKLOAD?
--WHY THIS MATTERS: helps identify whether a small number of service request types are responsible for the majority of the city’s workload.
WITH service_counts AS (
    SELECT
        service_request_type,
        COUNT(*) AS request_count
    FROM service_requests_clean
    GROUP BY service_request_type
),
ranked AS (
    SELECT
        service_request_type,
        request_count,
        SUM(request_count) OVER () AS total_requests,
        SUM(request_count) OVER (
            ORDER BY request_count DESC
        ) AS cumulative_requests
    FROM service_counts
)
SELECT
    service_request_type,
    request_count,
    ROUND(
        cumulative_requests::numeric / total_requests * 100, 2
    ) AS cumulative_percentage
FROM ranked;
