\c my_bookshop;

create table books(
    book_id serial primary key,
    title text,
    price_in_pence float,
    quantity_in_stock int,
    release_date DATE,
    is_fiction boolean
    );

-- select * from books;

-- create the books table here