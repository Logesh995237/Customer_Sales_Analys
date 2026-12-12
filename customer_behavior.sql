create database Cleaned_Data;
use Cleaned_Data;
select count(customer_id) from Cleaned_Customer_Analysis;
rename table Cleaned_Customer_Analysis to Customers;

select gender,sum(purchase_amount) as amount from customers group by gender;

select customer_id,purchase_amount
from Customers
where discount_applied='Yes' and purchase_amount >= (select avg(purchase_amount) from Customers);

select item_purchased,round(avg(review_rating),2) as Avg_rating
from Customers 
group by item_purchased
order by avg(review_rating) desc limit 5;