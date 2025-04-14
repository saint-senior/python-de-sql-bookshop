\c my_bookshop

\echo '\n Here is the total number of books we have by each author:\n'
select author_name,count(*)
from books
join authors on authors.author_id = books.book_id
group by author_name;

select * from books;
\echo '\n Here is the average price for dystopian books:\n'
select avg(price_in_pence)
from books
join books_genres on books_genres.book_id = books.book_id and books_genres.genre_id = 5