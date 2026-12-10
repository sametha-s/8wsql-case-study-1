-- Total amount each customer spent at the restaurant?
select customer_id, SUM(price) as total_spent from sales 
	inner join menu 
		on sales.product_id = menu.product_id 
group by customer_id
order by customer_id;

-- How many days has each customer visited the restaurant?
select customer_id, COUNT(order_date) from sales 
group by customer_id
order by customer_id;

-- 3. What was the first item from the menu purchased by each customer?
select customer_id, product_name, order_date from sales 
	inner join menu
		on sales.product_id = menu.product_id
where order_date = (select MIN(order_date) from sales)
order by customer_id;

-- 4. What is the most purchased item on the menu and how many times was it purchased by all customers?
select product_name, COUNT(*) as times_purchased from sales s
	inner join menu m
	 on s.product_id = m.product_id 
group by m.product_name
order by times_purchased desc 
limit 1;

-- 5. Which item was the most popular for each customer?
select s.customer_id, m.product_name, COUNT(*) as times_purchased from sales s
inner join menu m on s.product_id = m.product_id 
group by s.customer_id, m.product_name 
order by s.customer_id, times_purchased desc;

-- 6. Which item was purchased first by the customer after they became a member?
select s.customer_id, mb.join_date, s.order_date, m.product_name
from sales s
	inner join menu m on s.product_id = m.product_id 
	inner join members mb on s.customer_id = mb.customer_id 
where s.order_date >= mb.join_date 
order by s.customer_id, s.order_date;














