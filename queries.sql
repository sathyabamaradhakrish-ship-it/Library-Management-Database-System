
-- 1. database creation
create database librarydb;
show databases;
use librarydb;
-- 2. book table creation
create table book(book_id int,book_name varchar(50),author varchar(50),total_copies int, available_copies int);
select *from book;
describe book;
-- 3. book table data insertion
insert into book values(101, 'Java Basics', 'James', 5, 5),
(102, 'MySQL Guide', 'John', 4, 4),
(103, 'HTML and CSS', 'David', 3, 3),
(104, 'JavaScript Basics', 'Peter', 6, 6),
(105, 'Python Programming', 'Robert', 5, 5),
(106, 'C Programming', 'Dennis', 4, 4),
(107, 'React Basics', 'Andrew', 3, 3),
(108, 'Data Structures', 'Mark', 5, 5),
(109, 'SQL for Beginners', 'Smith', 6, 6),
(110, 'Web Development', 'Kevin', 4, 4);
-- 4. users table creation
insert into users values();
drop table users;
create table users(id int,name varchar(50),email varchar(50),phone int);
alter table users modify column phone varchar(15);
-- 5. users data insertion
insert into users values(1, 'Arun', 'arun@gmail.com', '9876543210'),
(2, 'Priya', 'priya@gmail.com', '9876543211'),
(3, 'Rahul', 'rahul@gmail.com', '9876543212'),
(4, 'Divya', 'divya@gmail.com', '9876543213'),
(5, 'Kumar', 'kumar@gmail.com', '9876543214'),
(6, 'Sneha', 'sneha@gmail.com', '9876543215'),
(7, 'Vijay', 'vijay@gmail.com', '9876543216'),
(8, 'Meena', 'meena@gmail.com', '9876543217'),
(9, 'Karthik', 'karthik@gmail.com', '9876543218'),
(10, 'Nisha', 'nisha@gmail.com', '9876543219');
-- 6. primary key and foreign key
alter table book add primary key(book_id);
alter table users add primary key(id);
-- 7. transaction table creation
create table transaction(transaction_id int primary key,book_id int,user_id int,issue_date int,return_date int,status varchar(50),
foreign key(book_id)references book(book_id),foreign key(user_id)references users (id));
use librarydb;
alter table transaction modify return_date date;
alter table transaction modify issue_date date;
describe transaction;
-- 8. transaction data insertion
insert into transaction value(1,103,1,curdate(),null,'issued');
insert into transaction values(3,107,7,curdate(),null,'issued'),
(4,103,3,curdate(),'2026-12-10','issued'),(5,110,10,'2026-12-3','2026-12-4','issued');
insert into transaction values(6,106,7,curdate(),null,'issued'),(7,102,2,curdate(),null,'issued'),(
8,108,8,curdate(),null,'issued'),(9,109,6,curdate(),null,'issued'),(10,108,7,curdate(),null,'issued');
insert into transaction values(11,103,2,curdate(),null,'issued'),(12,103,10,curdate(),null,'issued');
-- 9. transaction update and return
update transaction set return_date=curdate(),status='retured' where transaction_id=5;
update transaction set return_date=curdate(),status='retured' where transaction_id=3;
update transaction set return_date=curdate(),status='retured' where transaction_id in (4,6,8,10);
update transaction set status='returned' where transaction_id in (3, 4, 5, 6, 8, 10);
UPDATE transaction set status = 'returned',return_date = CURDATE() where transaction_id = 2 and status = 'issued';
-- 10. book quantity management
update book set available_copies =available_copies-1 where book_id in(103,105,107);
update book set available_copies =available_copies+1 where book_id=107;
update book set available_copies=available_copies-1 where book_id in(102,109);
update book set available_copies=available_copies-1 where book_id=107;
update book set available_copies =available_copies-2 where book_id in(103);
update book set available_copies=available_copies+1 where book_id=101;
update book set available_copies = available_copies - 1 where book_id = 102 and available_copies > 0;
-- 11. join queries
SELECT users.name,book.book_name,transaction.issue_date,transaction.return_date,transaction.status
FROM transaction JOIN users ON transaction.user_id = users.id JOIN book ON transaction.book_id = book.book_id;

select users.name,book.book_name,transaction.issue_date,transaction.return_date,transaction.status from transaction join 
users on transaction.user_id=users.id join book on transaction.book_id=book.book_id where transaction.status='issued';

select users.name,book.book_name,transaction.issue_date,transaction.return_date,transaction.status from transaction join 
users on transaction.user_id=users.id join book on transaction.book_id=book.book_id where transaction.status='retured';
-- 12. group by and count
select status,count(*) from transaction group by status;
select book_id, status, COUNT(*) as total from transaction where book_id = 105 group by book_id, status;
-- 13. book availability queries
select book_id,book_name,total_copies,available_copies from book;
select book_id,book_name,total_copies,available_copies from book where available_copies<3;
select*from book where available_copies>0;
select*from book where available_copies=0;
select book_name, total_copies,available_copies from book;
select * from book where total_copies=available_copies;
select *from book order by available_copies desc;
select *from book order by available_copies asc;
-- 14. issue validation
insert into transaction(transaction_id, book_id, user_id, issue_date, return_date, status)
select 13, 103, 1, CURDATE(), null, 'issued' from book where book_id=103 and available_copies>0;
select*from transaction where status='issued';
-- 15. return validation
select*from transaction where transaction_id=2;
select*from transaction;
-- 16. final verification
select * from book where book_id=101;
select*from transaction;
select*from book;
select*from transaction where status='issued';
select*from book where available_copies=0;
select book_id, status, COUNT(*) as total from transaction where book_id = 105 group by book_id, status;
