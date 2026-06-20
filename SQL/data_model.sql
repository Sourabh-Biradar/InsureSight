create database insureDB;
use insureDB;


-- ––––––––––––––––––––––––––––––––––––––––––– --
-- InsureSight : Insurance Analysis & Insights --
-- ––––––––––––––––––––––––––––––––––––––––––– --

-- DATA MODELING --

-- Policy Data --
-- 1. customer information table
alter table cust_info
modify customer_id VARCHAR(20) NOT NULL;

alter table cust_info
ADD PRIMARY KEY (customer_id);

desc cust_info;


-- 2. policy details table
alter table policy_details
modify policy_id VARCHAR(20) NOT NULL,
modify customer_id VARCHAR(20);

alter table policy_details
ADD PRIMARY KEY (policy_id),
ADD FOREIGN KEY (customer_id) REFERENCES cust_info(customer_id);

desc policy_details;


-- 3. claims table
alter table claims
modify claim_id VARCHAR(20) NOT NULL,
modify policy_id VARCHAR(20);

alter table claims
ADD PRIMARY KEY (claim_id),
ADD FOREIGN KEY (policy_id) REFERENCES policy_details(policy_id);

desc claims;

-- 4. payment history table
alter table payment_history
modify payment_id VARCHAR(20) NOT NULL,
modify policy_id VARCHAR(20);

alter table payment_history
ADD PRIMARY KEY (payment_id),
ADD FOREIGN KEY (policy_id) REFERENCES policy_details(policy_id);

desc payment_history;


-- 5. additional fields table
alter table add_fields
modify agent_id VARCHAR(20) NOT NULL,
modify policy_id VARCHAR(20);

alter table add_fields
ADD PRIMARY KEY (agent_id),
ADD FOREIGN KEY (policy_id) REFERENCES policy_details(policy_id);

desc add_fields;