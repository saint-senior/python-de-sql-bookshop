\c my_bookshop
create table authors(
    author_id serial primary key,
    author_name varchar(200),
    author_trivia text
);

select * from authors;
