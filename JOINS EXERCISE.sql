-- Databricks notebook source
select A.user_id,
       A.user_name,
       B.subscription_id,
       B.start_date
from puma.joinpractice.users AS A
INNER JOIN 
puma.joinpractice.subscriptions AS B
ON A.user_id=B.user_id;





select 
       subscription_id,
       user_id,
       plan_name,
       monthly_price
       from puma.joinpractice.subscriptions AS A
       INNER JOIN
       puma.joinpractice.plans AS B
       ON A.plan_id=B.plan_id;




select     
       session_id,
       user_id,
       show_title,
       genre,
       watch_minutes
from puma.joinpractice.viewing_sessions AS A
INNER JOIN puma.joinpractice.shows AS B
ON A.show_id = B.show_id;
  


select   
           user_name,
           country,
           session_id,
           show_id,
           watch_minutes
      from puma.joinpractice.users AS A
         INNER JOIN
         puma.joinpractice.viewing_sessions AS B
         ON A.user_id=B.USER_id;




select
      user_name,
      country,
      plan_name,
      monthly_price,
      start_date
from puma.joinpractice.users AS A
INNER JOIN
puma.joinpractice.subscriptions AS B
ON A.user_id = B.user_id
INNER JOIN puma.joinpractice.plans 
AS C
ON B.plan_id = C.plan_id;


select
      A.user_name,
      A.user_id,
      B.subscription_id,
      B.start_date
from puma.joinpractice.users AS A
left join puma.joinpractice.subscriptions AS B
ON A.user_id = B.user_id;


select 
      A.plan_id,
      A.plan_name,
      B.subscription_id,
      B.user_id
from puma.joinpractice.plans AS A
left join puma.joinpractice.subscriptions AS B
on A.plan_id=B.plan_id;

---Q8
select
      A.show_id,
      A.show_title,
      B.session_id,
      B.watch_minutes
from puma.joinpractice.shows AS A
left join puma.joinpractice.viewing_sessions AS B
on A.show_id = B.show_id;

--Q9
select A.session_id,
       A.show_id,
       A.watch_minutes,
       B.user_id,
       B.user_name
 from puma.joinpractice.viewing_sessions AS A
 left join puma.joinpractice.users AS B
 ON A.user_id = B.user_id;

 --Q10
 select user_name, 
     country,
     plan_name, 
     monthly_price
from puma.joinpractice.users AS A 
left join puma.joinpractice.subscriptions AS B 
ON A.user_id = B.user_id
left join puma.joinpractice.plans AS C 
on B.plan_id = C.plan_id;


--Q11
select
     A.user_id, 
     A.user_name, 
     B.subscription_id,
     B.start_date
from puma.joinpractice.users AS A
full outer join puma.joinpractice.subscriptions AS B
on A.user_id = B.user_id;
        

--Q12
 select
     A. plan_id,
     A.plan_name,
     B.subscription_id,
     B.user_id
from puma.joinpractice.plans AS A 
full outer join puma.joinpractice.subscriptions AS B
on A.plan_id= B.plan_id;

--Q13
select 
     A.show_id, 
     A.show_title,
     B.session_id, 
     B.watch_minutes
from puma.joinpractice.shows AS A
full outer join puma.joinpractice.viewing_sessions AS B
on A.show_id = B.show_id;

--Q14
select
     A.user_id, 
     A.user_name, 
     B.session_id, 
     B.watch_minutes
from puma.joinpractice.users AS A 
full outer join puma.joinpractice.viewing_sessions  AS B
ON A.user_id = B.user_id;

--Q15
select
      A.user_id, 
      A.user_name,  
      B.subscription_id, 
      C.plan_id, 
      C.plan_name
from puma.joinpractice.users AS A 
full outer join puma.joinpractice.subscriptions AS B
ON A.user_id = B.user_id
full outer join puma.joinpractice.plans AS C
on B.plan_id = C.plan_id;


--Bonus Questions:
1. Kabelo and Lerato
2. Subscription_id 504
3. 704: Cooking Lab and 706: Wilson Earth
4. Cooking Lab
5. 14



-- COMMAND ----------


