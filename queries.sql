-- Query 1: Denial rate by payer type
SELECT 
    payer_type,
    COUNT(*) AS total_claims,
    SUM(CASE WHEN outcome = 'denied' THEN 1 ELSE 0 END) AS total_denied,
    ROUND(SUM(CASE WHEN outcome = 'denied' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS denial_rate
FROM claims_main
GROUP BY payer_type
ORDER BY denial_rate DESC;

-- Query 2: Denial rate by CPT code
SELECT 
    cpt_code,
    COUNT(*) AS total_claims,
    SUM(CASE WHEN outcome = 'denied' THEN 1 ELSE 0 END) AS total_denied,
    ROUND(SUM(CASE WHEN outcome = 'denied' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS denial_rate
FROM claims_main
GROUP BY cpt_code
ORDER BY denial_rate DESC;

-- Query 3: Average predicted appeal success probability by denial category (appealable claims only)
SELECT 
    denial_category,
    COUNT(*) AS appealable_claims,
    ROUND(AVG(appeal_success_probability) * 100, 2) AS avg_predicted_success_rate,
    ROUND(SUM(estimated_recovery_usd), 2) AS total_potential_recovery
FROM denial_labels
WHERE appealable = 'True'
GROUP BY denial_category
ORDER BY avg_predicted_success_rate DESC;