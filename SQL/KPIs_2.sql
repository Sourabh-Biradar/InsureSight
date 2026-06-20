

-- ––––––––––––––––––––––––––––––––––––––––––– --
-- InsureSight : Insurance Analysis & Insights --
-- ––––––––––––––––––––––––––––––––––––––––––– --

-- KPIs --
-- policy data --

-- 1. Total Policies
select 
	count(distinct(policy_id)) as total_policies
from policy_details;

-- 2. Total Customers
select 
    count(distinct(customer_id)) as total_customers
from policy_details;

-- 3. Age Bucket Wise Policy Count
-- Age Buckets : 18–25:Young Adult, 26–35:Adult, 36–45:Middle-Aged Adult, 46–60:Mature Adult, 60+:Senior
with age_buckets as(
select 
	customer_id,
	(case when age between 18 and 25 then "Young Adult"
		 when age between 26 and 35 then "Adult"
         when age between 36 and 45 then "Middle-Aged"
         when age between 46 and 60 then "Mature Adult"
         when age > 60 then "Senior"
	end) as age_groups
from cust_info
)

select 
	ab.age_groups,
    count(pd.policy_id) as n_policies,
    count(distinct ab.customer_id) as n_customers
from age_buckets ab
join policy_details pd
on ab.customer_id = pd.customer_id
group by ab.age_groups;

-- 4. Gender wise policy count
select 
	c.gender,
    count(pd.policy_id) as n_policies,
    count(distinct(c.customer_id)) as n_customers
from cust_info c
join policy_details pd
on c.customer_id = pd.customer_id
group by c.gender;

-- 5. Policy Type Wise Policy Count
select 
	policy_type,
    count(policy_id) as n_policies
from policy_details
group by policy_type;

-- 6. Policies that Expire This Year
select 
	count(policy_id) as '2026_expiring_policies'
from policy_details
where year(policy_end_date) = '2026';

-- 7. Premium Growth Rate
-- YoY Premium Growth
with premium_table as (
   select 
        customer_id,
        policy_start_date,
        case
            when payment_frequency = 'Monthly' then round((premium_amount * 12),2)
            when payment_frequency = 'Quarterly' then round((premium_amount * 4),2)
            else premium_amount
        end as yearly_premium
    from policy_details
),

yearly_summary as
(select 
	year(policy_start_date) as policy_year,
	round(sum(yearly_premium),2) as cur_yr_premium_rev,
	lag(sum(yearly_premium),1) over (order by year(policy_start_date)) as pre_yr_premium_rev
from premium_table
group by year(policy_start_date)
)

select 
	policy_year,
    cur_yr_premium_rev,
    coalesce(round(pre_yr_premium_rev, 2), 0) as pre_yr_premium_rev,
    round(((cur_yr_premium_rev - coalesce(pre_yr_premium_rev, 0)) / nullif(pre_yr_premium_rev, 0)) * 100, 2) as YoY_growth_pct
from yearly_summary;
    
-- MoM Premium Growth
with premium_table as (
   select 
        customer_id,
        policy_start_date,
        case
            when payment_frequency = 'Monthly' then round((premium_amount * 12),2)
            when payment_frequency = 'Quarterly' then round((premium_amount * 4),2)
            else premium_amount
        end as monthly_premium
    from policy_details
),

monthly_summary as (
    select 
        month(policy_start_date) as policy_month,
        round(sum(monthly_premium), 2) as cur_premium_rev,
        lag(sum(monthly_premium), 1) over (order by month(policy_start_date)) as pre_premium_rev
    from premium_table
    where year(policy_start_date) = 2024
    group by month(policy_start_date)
)

select 
    policy_month,
    cur_premium_rev,
    coalesce(round(pre_premium_rev, 2), 0) as pre_premium_rev,
    round(((cur_premium_rev - coalesce(pre_premium_rev, 0)) / nullif(pre_premium_rev, 0)) * 100,2) as MoM_growth_pct
from monthly_summary;


-- 8. Claim Status Wise Policy Count
select 
	claim_status,
    count(policy_id) as n_policies
from claims
group by claim_status;

-- 9. Payment Status Wise Policy Count
select 
	payment_status,
    count(policy_id) as n_policies
from payment_history
group by payment_status;

-- 10. Total Claim Amount
select 
	claim_status,
    sum(claim_amount) as total_claim_amount,
    sum(sum(claim_amount)) over () as grand_total
from claims
group by claim_status;