\c my_bookshop;

-- create the agents table here
create table agents(
    agent_id serial primary key,
    agent_name varchar(200),
    author_name varchar(200),
    author_contact_details varchar(200),
    author_revenue_in_pence int
)


