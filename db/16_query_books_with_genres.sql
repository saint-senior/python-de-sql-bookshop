\c my_bookshop

\echo '\n Here are the genres for the handmaid''s tale:\n'
select distinct genre_title 
from genres
join books_genres on books_genres.genre_id = genres.genre_id and books_genres.book_id = 6; 




\echo '\n Here are all the dystopian books:\n'
select title
from books
join books_genres on books_genres.book_id = books.book_id and books_genres.genre_id = 5;