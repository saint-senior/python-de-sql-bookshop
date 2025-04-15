\c my_bookshop;
--Authors, agents and the titles of the books they've authored, sorted by release date.

select authors.author_name, title, agent_name
from authors
join books on authors.author_id = books.author_id
join agents on agents.author_name = authors.author_name;

-- The contact details for any authors who produce children's books.
select distinct author_contact_details
from agents
join authors on agents.author_name = authors.author_name
join books on books.author_id = authors.author_id
join books_genres on books_genres.book_id = books.book_id and books_genres.genre_id = 2;

--Authors along with their agents and the number of books they've authored.
select authors.author_name, agent_name, count(title)
from authors
join agents on authors.author_name = agents.author_name
join books on books.author_id = authors.author_id
group by authors.author_name, agent_name;

--Agent names, and the quantity of books in stock by authors that they represent.
select agent_name,quantity_in_stock
from agents
join authors on authors.author_name = agents.author_name
join books on books.author_id = authors.author_id ;


--Authors along with their agents and the average price of the books they've authored.
select authors.author_name, agent_name, avg(price_in_pence)
from authors
join agents on authors.author_name = agents.author_name
join books on books.author_id = authors.author_id
group by authors.author_name, agent_name;

--Fun facts about authors with a revenue of more than £600.
select author_trivia
from authors
join agents on agents.author_name = authors.author_name and agents.author_revenue_in_pence >60000;

--Authors, agents, and the titles of the books they've authored that have a price of more than 700 pence
select authors.author_name, agent_name, title
from authors
join agents on authors.author_name = agents.author_name 
join books on books.author_id = authors.author_id and price_in_pence > 700;

--Authors, agents, and the titles of the books they've authored, where there are more than 100 copies in stock.
select authors.author_name, agent_name, title
from authors
join agents on authors.author_name = agents.author_name 
join books on books.author_id = authors.author_id and quantity_in_stock > 100;

--Authors along with their agents and the titles of the fiction books they've authored.
select distinct agents.author_name, agent_name, title
from agents
join authors on agents.author_name = authors.author_name
join books on books.author_id = authors.author_id
join books_genres on books_genres.book_id = books.book_id and books_genres.genre_id = 1;

--Authors who have only one book in our bookshop, but who have accrued agents' fees of over £50.

insert into books( title,
    price_in_pence ,
    quantity_in_stock ,
    release_date ,
    is_fiction, 
    author_id)
    values ('this is hamoud''s book',
    900,
    160,
    '1995-04-06',
    true,
    3);
select distinct agents.author_name
from agents
join authors on agents.author_name = authors.author_name
join books on books.author_id = authors.author_id 
where (select count(author_id)from books where books.author_id = authors.author_id ) = 1



