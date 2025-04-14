\c my_bookshop

\echo '\n These books have been put on sale, due to excess stock:\n'
update books set price_in_pence = price_in_pence *0.9 where quantity_in_stock >= 10;
