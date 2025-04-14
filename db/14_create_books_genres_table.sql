\c my_bookshop

create table books_genres(
    book_genre_id serial primary key,
    book_id int REFERENCES books(book_id),
    genre_id int REFERENCES genres(genre_id));


select * from books_genres;