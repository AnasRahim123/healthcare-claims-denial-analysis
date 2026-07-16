COPY claims_main
FROM 'C:/Users/user/Desktop/SQL Projects/medical_claims/claims_main.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');

COPY denial_labels
FROM 'C:/Users/user/Desktop/SQL Projects/medical_claims/denial_labels.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');

COPY payer_rules
FROM 'C:/Users/user/Desktop/SQL Projects/medical_claims/payer_rules (1).csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');