\c my_bookshop

\echo '\n Here is a list of book titles with the corresponding author:\n'
 select books.title, authors.author_name
 from books
 join authors on books.author_id = authors.author_id;



\echo '\n Here is a list of authors without an associated book:\n'
select author_name
from authors
-- where authors.author_id not in(select author_id from books);
join books on authors.author_id =books.author_id;

