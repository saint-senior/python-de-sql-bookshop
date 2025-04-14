\c my_bookshop

alter table books
add author_id int REFERENCES authors(author_id) on DELETE CASCADE;

