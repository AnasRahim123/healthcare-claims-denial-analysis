CREATE TABLE claims_main (
    claim_id VARCHAR(50) PRIMARY KEY,
    claim_submission_date DATE,
    claim_year INT,
    claim_quarter VARCHAR(5),
    payer_type VARCHAR(30),
    provider_specialty VARCHAR(50),
    cpt_code VARCHAR(10),
    icd10_primary VARCHAR(10),
    icd10_secondary VARCHAR(10),
    modifier VARCHAR(10),
    units INT,
    charge_amount NUMERIC(10,2),
    allowed_amount NUMERIC(10,2),
    paid_amount NUMERIC(10,2),
    claim_status VARCHAR(20),
    denial_code VARCHAR(20),
    prior_auth_required BOOLEAN,
    prior_auth_obtained BOOLEAN,
    patient_age INT,
    patient_gender VARCHAR(10),
    patient_state VARCHAR(5),
    days_to_decision INT,
    is_appealed BOOLEAN,
    appeal_outcome VARCHAR(20)
);

CREATE TABLE denial_labels (
    denial_code VARCHAR(20) PRIMARY KEY,
    denial_category VARCHAR(50),
    x12_code VARCHAR(10),
    description TEXT,
    appealable BOOLEAN,
    appeal_success_probability NUMERIC(5,2),
    recommended_action TEXT
);

CREATE TABLE payer_rules (
    payer_type VARCHAR(30),
    cpt_code VARCHAR(10),
    requires_prior_auth BOOLEAN,
    avg_denial_rate NUMERIC(5,2),
    avg_turnaround_days NUMERIC(5,2),
    filing_limit_days INT
);


DROP TABLE claims_main;

CREATE TABLE claims_main (
    claim_id VARCHAR(50) PRIMARY KEY,
    claim_submission_date DATE,
    claim_year INT,
    claim_quarter VARCHAR(5),
    payer_type VARCHAR(30),
    provider_specialty VARCHAR(50),
    place_of_service_code VARCHAR(10),
    place_of_service_desc VARCHAR(50),
    cpt_code VARCHAR(10),
    modifier VARCHAR(10),
    primary_icd10_dx VARCHAR(10),
    primary_icd10_desc VARCHAR(100),
    secondary_icd10_dx VARCHAR(10),
    secondary_dx_count INT,
    prior_auth_required BOOLEAN,
    prior_auth_obtained BOOLEAN,
    prior_auth_number VARCHAR(30),
    documentation_completeness NUMERIC(5,2),
    claim_amount_usd NUMERIC(10,2),
    outcome VARCHAR(20),
    denial_reason_code VARCHAR(20),
    denial_category VARCHAR(50),
    dataset_version VARCHAR(10),
    synthetic_flag BOOLEAN,
    generation_date DATE
);

DROP TABLE denial_labels;

CREATE TABLE denial_labels (
    claim_id VARCHAR(50),
    denial_category VARCHAR(50),
    denial_reason_code VARCHAR(20),
    denial_code_description TEXT,
    appealable BOOLEAN,
    appeal_success_probability NUMERIC(5,2),
    recovery_action TEXT,
    estimated_recovery_usd NUMERIC(10,2),
    dataset_version VARCHAR(10)
);


DROP TABLE payer_rules;

CREATE TABLE payer_rules (
    payer_type VARCHAR(30),
    cpt_code VARCHAR(10),
    requires_prior_auth BOOLEAN,
    auth_lead_time_days INT,
    historical_denial_rate NUMERIC(5,2),
    avg_payment_turnaround_days NUMERIC(5,2),
    timely_filing_limit_days INT,
    dataset_version VARCHAR(10)
);

DROP TABLE claims_main;

CREATE TABLE claims_main (
    claim_id VARCHAR(50) PRIMARY KEY,
    claim_submission_date DATE,
    claim_year INT,
    claim_quarter VARCHAR(10),
    payer_type VARCHAR(50),
    provider_specialty VARCHAR(100),
    place_of_service_code VARCHAR(20),
    place_of_service_desc VARCHAR(100),
    cpt_code VARCHAR(20),
    modifier VARCHAR(20),
    primary_icd10_dx VARCHAR(20),
    primary_icd10_desc VARCHAR(200),
    secondary_icd10_dx VARCHAR(20),
    secondary_dx_count INT,
    prior_auth_required BOOLEAN,
    prior_auth_obtained BOOLEAN,
    prior_auth_number VARCHAR(50),
    documentation_completeness NUMERIC(5,2),
    claim_amount_usd NUMERIC(10,2),
    outcome VARCHAR(50),
    denial_reason_code VARCHAR(50),
    denial_category VARCHAR(100),
    dataset_version VARCHAR(20),
    synthetic_flag BOOLEAN,
    generation_date DATE
);

DROP TABLE claims_main;

CREATE TABLE claims_main (
    claim_id TEXT PRIMARY KEY,
    claim_submission_date DATE,
    claim_year INT,
    claim_quarter TEXT,
    payer_type TEXT,
    provider_specialty TEXT,
    place_of_service_code TEXT,
    place_of_service_desc TEXT,
    cpt_code TEXT,
    modifier TEXT,
    primary_icd10_dx TEXT,
    primary_icd10_desc TEXT,
    secondary_icd10_dx TEXT,
    secondary_dx_count INT,
    prior_auth_required BOOLEAN,
    prior_auth_obtained BOOLEAN,
    prior_auth_number TEXT,
    documentation_completeness NUMERIC(5,2),
    claim_amount_usd NUMERIC(10,2),
    outcome TEXT,
    denial_reason_code TEXT,
    denial_category TEXT,
    dataset_version TEXT,
    synthetic_flag BOOLEAN,
    generation_date DATE
);