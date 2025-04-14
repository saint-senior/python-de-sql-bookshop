\c my_bookshop;

\echo '\n Here are all the books that we have in stock:\n'
select * from books where quantity_in_stock >0;



\echo '\n Here are all the non-fiction books:\n'
select * from books where is_fiction = false;



\echo '\n Here are all the books released in the 1900s:\n'
select * from books where release_date between  '1900-01-01' and'2000-01-01';


\echo '\n Here are all the books with "The" in the title:\n'
select * from books where title like 'The%';



\echo '\n Here are the books sorted in alphabetical order:\n'
select * from books order by title asc;



\echo '\n Here is the most expensive book:\n'
select * from books order by price_in_pence desc limit 1;
