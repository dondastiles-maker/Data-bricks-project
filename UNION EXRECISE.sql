-- Databricks notebook source
select *
from workspace.default.01_branch_sandton_accounts;

select
       account_id,
       account_holder
from workspace.default.01_branch_sandton_accounts
union
select account_id,
       account_holder
from workspace.default.01_branch_sandton_accounts;


--q2
select product_code,
       product_name
from workspace.default.`03_savings_products`
union
select product_code,
       product_name
from workspace.default.04_current_products;

--Q3
select staff_id,
       staff_name
from workspace.default.05_retail_banking_staff
union 
select staff_id,
       staff_name
from workspace.default.05_retail_banking_staff;

--Q4
select city_code,
       city_name
from workspace.default.07_mobile_branch_cities
union
select city_code,
       city_name
from workspace.default.07_mobile_branch_cities;

--Q5
select customer_id,
       customer_name
from workspace.default.09_push_notification_targets
union
select customer_id,
      customer_name
from workspace.default.09_push_notification_targets;

--Q6
 select txn_id,
       account_id,
       amount,
       txn_id
 from  workspace.default.11_atm_01_transactions
union all
 select  txn_id,
        account_id,
       amount,
       txn_id
 from workspace.default.11_atm_01_transactions;  
--Q7    
select app_id,
      customer_id,
      loan_type
from workspace.default.13_gauteng_loan_applications
union all
select app_id,
       customer_id,
       loan_type
from workspace.default.13_gauteng_loan_applications;

--Q8
select complaint_id,
       customer_id
from workspace.default.15_email_complaints
union all 
select complaint_id,
      customer_id
from workspace.default.15_email_complaints;

--Q9
select payment_id,
       account_id
from workspace.default.17_april_payments
union all
select payment_id,
      account_id
from workspace.default.17_april_payments;

--Q10
select entry_id,
       account_id
from workspace.default.19_debit_entries
union all
select entry_id,
      account_id
from workspace.default.19_debit_entries;


-- COMMAND ----------

 

