\c my_bookshop

\echo '\n These books have been removed from the data as they are out of stock:\n'
delete from books where book_id = 9 or book_id = 8;

select * from books;
