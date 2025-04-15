\c my_bookshop

select title,ARRAY_AGG(title)
from books
group by title;


create table users(
    user_id serial primary key,
    user_name varchar(100)
);
-- insert users
insert into users(user_name)
values ('first');
insert into users(user_name)
values ('second');
insert into users(user_name)
values ('third');


create table book_reviews(
    review_id serial primary key,
    book_id int references books(book_id),
    review_score int check (review_score between 0 and 5),
    user_id int references users(user_id)
);

-- 1 book
insert into book_reviews(book_id, review_score, user_id)
values (1,3,1);
insert into book_reviews(book_id, review_score, user_id)
values (1,5,2);
insert into book_reviews(book_id, review_score, user_id)
values (1,1,3);
-- 2 book
insert into book_reviews(book_id, review_score, user_id)
values (2,4,2);
insert into book_reviews(book_id, review_score, user_id)
values (2,2,1);
insert into book_reviews(book_id, review_score, user_id)
values (2,3,3);

-- book 3
insert into book_reviews(book_id, review_score, user_id)
values (3,5,2);
insert into book_reviews(book_id, review_score, user_id)
values (3,5,3);
insert into book_reviews(book_id, review_score, user_id)
values (3,4,1);


--book 5
insert into book_reviews(book_id, review_score, user_id)
values (5,4,3);
insert into book_reviews(book_id, review_score, user_id)
values (5,4,2);



-- second challenge
select books.title, ARRAY_AGG(book_reviews.review_score) as review_list, round(avg(book_reviews.review_score),2) as average_reviews,
 max(book_reviews.review_score) as most_favourable, min(book_reviews.review_score) as unfavourable
from books
join book_reviews on books.book_id = book_reviews.book_id
where (select round(avg(book_reviews.review_score),2) from book_reviews where books.book_id = book_reviews.book_id )>3
group by books.title;


--third challenge 
select users.user_name,ARRAY_AGG(book_reviews.review_score) as user_reviews_list,round(avg(book_reviews.review_score),2) as average_rating_score
from book_reviews
join users on book_reviews.user_id = users.user_id
group by users.user_id;

select distinct title
from books
left join book_reviews on books.book_id = book_reviews.book_id
where book_reviews.book_id is null;


-- fourth challenge
select distinct ARRAY_AGG(price_in_pence)
from books;

-- select * from books;










