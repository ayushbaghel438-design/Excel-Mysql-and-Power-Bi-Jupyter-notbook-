create database customerbehavior
use customerbehavior


 select * from customers

select top 20 * from customers

--Q1. What is the total revenue genrated by male vs. female customers?
select gender, sum(purchase_amount) as revenue
from customers
group by gender

--Q2. Which customers used a  discount but still spent more than the average purchase amount?
select customer_id, purchase_amount
from customers
where discount_applied = 'Yes' and purchase_amount >= (select avg(purchase_amount)from customers)

--Q3. Which are the top 5 products with the highest averaage review rating?
select top 5 item_purchased, round (AVG(CAST(review_rating AS DECIMAL(10,2))),2) as "Average Product Rating"
from customers
group by item_purchased
order by avg(cast(review_rating as decimal(10,2))) desc

--Q4. Compare the average Purchase Amounts between Standard and Express Shipping.
select shipping_type,
round(avg(purchase_amount),2)
from customers
where shipping_type in ('standard','Express')
group by shipping_type

--Q5. Do subscribed customers spend more? Compare average spend and total revenue
--between subscribers and non-subscribers.
select subscription_status,
count(customer_id) as total_customers,
round(avg(purchase_amount),2) as avg_spend,
round(sum(purchase_amount),2) as total_revenue
from customers
group by subscription_status
order by total_revenue, avg_spend desc;

--Q6. Which 5 products have the highest percentage of puchases with discounts applied?
select top 5 item_purchased,
round (100 * sum(case when discount_applied = 'Yes' Then 1 Else 0 End )/count(*),2) as discount_rate
from customers
group by item_purchased
order by discount_rate desc

--Q7. Segment customers into New, Returning, and Loyal based on their total
--number of previous purchases, and show the count of each segment.
with customer_type as (
select customer_id, previous_purchases,
case
    when previous_purchases = 1 Then 'New'
    when previous_purchases Between 2 And 10 Then 'Returning'
    Else 'Loyal'
    End As customer_segment
    from customers
    )

select customer_segment, count(*) as "Number of Customers"
from customer_type
group by customer_segment

--Q8. What are the top 3 most purchased products within each category?
with item_counts as (
select category,
item_purchased,
count(customer_id) as total_orders,
ROW_NUMBER() over(partition by category order by count(customer_id) desc) as item_rank
from customers
group by category, item_purchased
)

select item_rank, category, item_purchased, total_orders
from item_counts    
where item_rank <= 3

--Q9. Are customers who are repeat buyers (more than 5 previous purchases) also likely to subscribe?
select subscription_status,
count(customer_id) as repeat_buyers
from customers
where previous_purchases > 5
group by subscription_status

--Q10. What is the revenue contribution of each age group?
select age_group,
sum(purchase_amount) as total_revenue
from customers
group by age_group
order by total_revenue desc





--
--

select * from customers
select * from customers


