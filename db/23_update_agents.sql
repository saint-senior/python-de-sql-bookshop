\c my_bookshop;
alter table agents 
add agent_fee_in_pence int;

update agents
set agent_fee_in_pence = case 
when agent_name like '%Agency%' then (author_revenue_in_pence *0.15)
Else author_revenue_in_pence *0.1
end;

-- agent witht he lowet 
select agent_name
from agents
where agent_fee_in_pence = (select min(agent_fee_in_pence) from agents) ;

--average agent fee and average author revenue
select round(avg(agent_fee_in_pence)) as average_agent_fee, round(avg(author_revenue_in_pence)) as average_author_revenue
from agents;

