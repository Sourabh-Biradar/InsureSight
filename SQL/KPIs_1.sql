

-- ––––––––––––––––––––––––––––––––––––––––––– --
-- InsureSight : Insurance Analysis & Insights --
-- ––––––––––––––––––––––––––––––––––––––––––– --

-- KPIs --

-- 1. Number of Invoices by Account Executives
select 
	account_exe_id,
    account_executive,
    count(invoice_number) as n_invoices
from invoice
group by account_exe_id, account_executive
order by n_invoices desc;

-- 2. Yearly meetings count
select
	year(meeting_date) as year,
    count(*) as n_meetings
from meeting
group by year(meeting_date)
order by year;

-- 3. Stage Funnel by Revenue
select 
	stage,
    round(sum(revenue_amount),2) as revenue
from opportunity
group by stage
order by 
	case 
        when stage = 'Qualify Opportunity' then 1
        when stage = 'Propose Solution' then 2
        when stage = 'Negotiate' then 3
    end;

-- 4. Number of meeting by Account Executives
select
	account_exe_id,
    account_executive,
    count(*) as n_meetings
from meeting
group by account_exe_id,account_executive
order by n_meetings desc;

-- 5.Top Open Opportunity
select
    account_exe_id,
    count(*) as total_opportunities,
    sum(case when stage in ('Propose Solution', 'Qualify Opportunity') then 1 else 0 end) as open_deals_count,
    sum(case when stage = 'Negotiation' then 1 else 0 end) as won_deals_count,
    round(sum(case when stage = 'Negotiation' then 1.0 else 0.0 end) / count(*),2) as conversion_ratio
from opportunity
group by account_exe_id
order by open_deals_count desc;
    
