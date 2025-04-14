\c my_bookshop

-- Deleting a book:
-- Modify the books_genres table in section 14 first

-- Delete a book here:
delete from books
where book_id = 4;
select * from books;


-- Deleting an author:
-- Modify the books table in section 09 first

-- Modify the books_genres table in section 14 first

-- Delete an author here:
delete from authors
where author_id = 14;

select * from authors;