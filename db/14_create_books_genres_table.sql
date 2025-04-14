\c my_bookshop

create table books_genres(
    book_genre_id serial primary key,
    book_id int REFERENCES books(book_id) on delete CASCADE,
    genre_id int REFERENCES genres(genre_id) on delete CASCADE);


select * from books_genres;