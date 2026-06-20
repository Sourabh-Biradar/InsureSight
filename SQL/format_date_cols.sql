create database insureDB;
use insureDB;


-- ––––––––––––––––––––––––––––––––––––––––––– --
-- InsureSight : Insurance Analysis & Insights --
-- ––––––––––––––––––––––––––––––––––––––––––– --


-- data preview --

select * from fees limit 5;
select * from invoice limit 5;
select * from meeting limit 5;
select * from opportunity limit 5;
select * from individual_budgets limit 5;
select * from brokerage limit 5;

select * from cust_info limit 5;
select * from policy_details limit 5;
select * from claims limit 5;
select * from payment_history limit 5;
select * from add_fields limit 5;


-- handle DATE dtype for date columns --

desc fees;
ALTER TABLE fees MODIFY income_due_date DATE;
desc fees;
-- --------------------------------------------------

desc invoice;
ALTER TABLE invoice 
	MODIFY invoice_date DATE,
    MODIFY income_due_date DATE;
desc invoice;
-- --------------------------------------------------

desc meeting;
ALTER TABLE meeting 
    MODIFY meeting_date DATE;
desc meeting;
-- --------------------------------------------------

desc opportunity;
ALTER TABLE opportunity 
    MODIFY closing_date DATE;
desc opportunity;
-- --------------------------------------------------

desc individual_budgets;
-- --------------------------------------------------

desc brokerage;
ALTER TABLE brokerage 
    MODIFY policy_start_date DATE,
    MODIFY policy_end_date DATE,
    MODIFY income_due_date DATE,
    MODIFY last_updated_date DATE;
desc brokerage;
-- --------------------------------------------------

desc cust_info;
-- --------------------------------------------------

desc policy_details;
ALTER TABLE policy_details
    MODIFY policy_start_date DATE,
    MODIFY policy_end_date DATE;
desc policy_details;  
-- --------------------------------------------------
  
desc claims;
ALTER TABLE claims
    MODIFY date_of_claim DATE,
    MODIFY settlement_date DATE;
desc claims;
-- --------------------------------------------------

desc payment_history;
ALTER TABLE payment_history
    MODIFY date_of_payment DATE;
desc payment_history;
-- --------------------------------------------------

desc add_fields;
