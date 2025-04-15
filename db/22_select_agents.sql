\c my_bookshop;


--agents names and contacts
select agent_name, author_contact_details
from agents;


--agents with revenue more than 800
select agent_name, author_revenue_in_pence
from agents
where author_revenue_in_pence >80000;

--all agents and their revenue
select array_agg(agent_name), sum(author_revenue_in_pence)
from agents;


--agent that represent the author with the highest revenue
select agent_name
from agents
order by author_revenue_in_pence desc limit 1;

select count(author_name)
from agents;


