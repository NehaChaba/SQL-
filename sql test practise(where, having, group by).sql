show databases;
create database gym_management;
use gym_management;
select database();
CREATE TABLE members (
 member_id INTEGER PRIMARY KEY,
 name TEXT,
 gender TEXT,
 age INTEGER,
 plan_type TEXT,
 join_date DATE
);
CREATE TABLE payments (
 payment_id INTEGER PRIMARY KEY,
 member_id INTEGER,
 amount DECIMAL(10,2),
 payment_date DATE,
 status TEXT
);
INSERT INTO members VALUES
(1, 'Aarav', 'M', 24, 'Pro', '2026-07-01'),
(2, 'Priya', 'F', 28, 'Basic', '2026-07-05'),
(3, 'Rohan', 'M', 22, 'Elite', '2026-07-10'),
(4, 'Neha', 'F', 30, 'Pro', '2026-07-12'),
(5, 'Kabir', 'M', 26, 'Basic', '2026-07-15'),
(6, 'Meera', 'F', 25, 'Pro', '2026-07-18'),
(7, 'Dev', 'M', 35, 'Elite', '2026-07-20'),
(8, 'Ananya', 'F', 23, 'Basic', '2026-07-22'),
(9, 'Vihaan', 'M', 29, 'Pro', '2026-07-25'),
(10, 'Ishaan', 'M', 31, 'Elite', '2026-07-30');


INSERT INTO payments VALUES
(1, 1, 50.00, '2026-08-01', 'Completed'),
(2, 2, 30.00, '2026-08-05', 'Completed'),
(3, 3, 80.00, '2026-08-10', 'Failed'),
(4, 4, 50.00, '2026-08-12', 'Completed'),
(5, 5, 30.00, '2026-08-15', 'Completed'),
(6, 1, 50.00, '2026-09-01', 'Completed'),
(7, 3, 80.00, '2026-09-10', 'Completed'),
(8, 7, 80.00, '2026-08-20', 'Failed'),
(9, 6, 50.00, '2026-08-18', 'Completed'),
(10, 8, 30.00, '2026-08-22', 'Completed');

show tables;
select * from members;
-- 1. Retrieve all members who are older than 25 years.
select * from members where age>25;
-- 2. List the names and plan types of all female members.
select name , plan_type from members where gender='f';
-- 3. Find all payments that have a status of 'Failed'.
select * from payments where status= 'failed';
-- 4. Retrieve all members who joined after '2026-07-15'.
select name , join_date from members where join_date>'2026-07-15';
-- 5. List all members who are enrolled in the 'Pro' plan.
select name , age, plan_type from members where plan_type='pro';
-- 6. Find the payment records where the amount is strictly greater than 40.00.
select payment_id, member_id , amount from payments where amount>40.00;
-- 7. Retrieve members whose age is between 22 and 28 inclusive.
select name, age from members where age between 22 and 28;
-- 8. Find all members whose name starts with the letter 'A' or 'M'.
select name, plan_type from members where name like 'A%' or name like 'M%';
-- 9. List the payments made by member_id 1 or 3.
select payment_id , member_id, amount from payments where member_id=1 or member_id=3;
-- 10. Retrieve all 'Completed' payments made before '2026-09-01'
select * from payments where payment_date<'2026-09-01' and status='completed';
-- 11. Count the total number of members enrolled in each plan type
select plan_type, count(member_id) as total_members from members group by plan_type;
-- 12. Calculate the average age of members grouped by their gender.
select gender , avg(age) as average_age from members group by gender;
-- 13. Find the total payment amount collected for each payment status
select status , sum(amount) as total_amount from payments group by status;
-- 14. Determine the maximum payment amount made by each member_id in the paymentstable.
select member_id, max(amount) as max_payment from payments group by member_id;
-- 15. Count how many payments were made on each specific payment date.
select payment_date, count(payment_id) as payments_count from payments group by payment_date order by payment_date;
-- 16. Identify plan types that have strictly more than 3 members enrolled
select plan_type , count(member_id) as member_count from members group by plan_type having member_count>3;
-- 17. Find genders where the average age of the members is strictly greater 
select gender, avg(age) as average_age from members group by gender having avg(age)>25 order by avg(age);
-- 18. Identify member IDs whose total payment amount exceeds 80.00.
select member_id , sum(amount) as total_paid from payments group by member_id having sum(amount)>80;
-- 19. Find payment dates where the total amount processed is exactly 50.00.
select payment_date , sum(amount) as daily_total from payments group by payment_date having sum(amount)=50;
-- 20. Identify plan types where the minimum age of enrolled members is 24 or
select plan_type , min(age) as youngest_member from members group by plan_type having min(age)>=24;
