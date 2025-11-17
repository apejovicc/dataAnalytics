SELECT * FROM nova_store.orders_new;

SELECT 
  `Customer Name`,
  ROUND(SUM(Sales), 2) AS total_sales,
  ROUND(SUM(Profit), 2) AS total_profit,
  COUNT(`Order ID`) AS total_orders
FROM orders_new
WHERE Region = 'East'
GROUP BY `Customer Name`
ORDER BY total_sales DESC
LIMIT 3;


SELECT 
 `Product Sub-Category`,
 ROUND(SUM(Sales), 2) AS total_sales,
 ROUND(SUM(Profit), 2) AS total_profit
FROM orders_new
group by `Product Sub-Category`
LIMIT 3;

SELECT 
 ROUND(AVG(`Product Base Margin`),2) AS avg_product_base_margin,
 ROUND(AVG(Profit),2) AS total_profit,
 date_format(`Order Date`,'%Y-%m') as `data`
FROM orders_new
where `Quantity ordered new` >  10
group by `data`
having AVG(Sales) > 
				(SELECT 	AVG(SALES) FROM orders_new);


SELECT `Product Sub-Category`,
		round(sum(sales),2) as sales,
	/*nisam sig*/	rank() over (order by sum(sales)asc ) AS rank_over
from orders_new
group by `Product Sub-Category`
limit 5;

/*ili */

select 
`Product Sub-Category`,
round(sum(sales),2) as top_sales,
rank() over(order by sum(sales) desc)
from orders_new
group by `Product Sub-Category`
limit 5;

select u.Manager,
		round(sum(Sales),2) as total_sales,
        round(sum(profit),2) as total_profit,
        rank() over (order by  sum(profit) desc) as ranked_managers
from orders_new o
join users u on o.Region = u.Region
group by u.Manager;

select `Product Sub-Category`,count(*) 
from orders_new o
join `returns` r on o.`Order ID` = r.`Order ID`
GROUP BY  `Product Sub-Category`
Order by count(*) desc
limit 5;

/* 
----------------------------------------------------------------
views
----------------------------------------------------------------
*/
create view view1 as
select * from orders_new 
order by `Region`;

select * from view1;

create view  view2 as
select view1.*,users.Manager from view1
join  users on view1.`Region`= users.`Region`
join  returns on view1.`Order ID` = returns.`Order ID`;

select * from view2;

create view view3 as
select `Customer ID`,
	round(sum(Discount),2) as total_discount,
	round(sum(Profit),2) as total_profit,
    round(sum(sales),2) as total_sales
from orders_new 
group by `Customer ID`
order by sum(sales) desc;

select * from view3;
select count(null);

select distinct( `Customer Name`) from orders_new;

select count(`Status`) from returns;

select count(*) from orders_new
where `Sales`>0;

select count(`Sales`) from  orders_new;


select sum(sales) from orders_new;
SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));  /* NESTOOOO STOOO MORAS ZNATT */


/*
----------------------------------------------------------------

SQL FOR POWER BI

-----------------------------------------------------------------
*/


SELECT  count( distinct `Order ID`) fROM orders_new;

SELECT   count(*) fROM orders_new o  left join returns r on o.`Order ID`=r.`Order ID`;

SELECT `Order ID`, COUNT(ROW_ID) fROM orders_new
GROUP BY `Order ID`
ORDER BY COUNT(*) DESC;

/* Over view */

select  count(distinct `Customer Name`) from orders_new;

select round(sum(`Profit`),2) from orders_new;

select round(sum(`Sales`),2) from orders_new;

select `Product Sub-Category`,sum(`Profit`),count(`Product Sub-Category`)as numb,count(distinct`Order ID`),count(distinct `Customer Name`),round(sum(`Sales`),2) as sales
from orders_new
group by `Product Sub-Category`
order by numb desc;  


/* Table */
select `Customer ID`, `Customer Name`,`Order Priority`,`Product Category`,`Product Sub-Category`,`State or Province`,`City`,`Postal Code`,`Order Date`,`Ship Date`,`Sales`,`Profit`
from orders_new 
where `Order Priority` like 'High' and 
`Product Category` like 'Technology' and 
`State or Province` like 'Florida' and
`Order Date` between "2015-01-01" and "2015-06-30";


/* analyze of sales */
SELECT `Product Category`, `Product Sub-Category`, COUNT(`Product Sub-Category`) AS suma,`Order Priority`
FROM orders_new
where `State or Province` like 'Alabama'
GROUP BY `Product Sub-Category`,`Order Priority`
order by suma desc;

SELECT `Order Priority`, COUNT(`Order Priority`) AS brojac
FROM orders_new
GROUP BY `Order Priority`;


/* analyze of delivery */

ALTER TABLE orders_new
	add column  `Difference days` int as   (DateDiff( `Order Date`, `Ship Date`));
        
select `Order Priority`,date_format(`Order Date`,'%Y-%m') as datee,round(avg(`Difference days`),2) as avg_days,round(avg(`Shipping cost`),2) as avg_spping,
	round(Min(`Shipping cost`),2) as min_spping,round(max(`Shipping cost`),2) as max_spping
from orders_new 
group by `Order Priority`,date_format(`Order Date`,'%Y-%m')
order by datee;

/*  nisam sig */

select round(sum(`Profit`),2)as suma,date_format(`Order Date`,'%Y-%m') as `data`,`Product Category`
from orders_new
group by `Product Category`,date_format(`Order Date`,'%Y-%m')
order by `data`;

/*  Profit Change */

select `Product Sub-Category`,round(sum(`Profit`),2) as profit ,count(`Order ID`)
from orders_new
group by `Product Sub-Category`
order by `Product Sub-Category` asc; /* NE IZBACA TACNE REZULTATE. */

 /* za page 1 fali  */
 
 select `State or Province`,`City`,`Postal Code`,`Žene`,`Muškarci`,`Product Container`,`Customer Segment`,`Order Priority`
 from orders_new o
 join populacija p on o.`State or Province` = p.`Država`
 where `Država` like "Florida";

select `Manager`,round(sum(`Profit`),2) as suma
from orders_new o 
join users u 
on o.`Region` = u.`Region`
group by `Manager`
order by suma desc;


select round(sum(`Profit`),2)as suma,date_format(`Order Date`,'%m') as `data`,`Manager`
from orders_new o 
join users u 
on o.`Region` = u.`Region`
group by `data`;

select `State or Province`,`City`,MAX(`Shipping cost`),MIN(`Shipping cost`),avg(`Shipping cost`),sum(`Sales`)
from orders_new o
join returns r on o.`Order ID` = r.`Order ID`
join populacija p on o.`State or Province` = p.`Država`
where `Order Date` between "2015-01-01" and "2015-06-30";
/*and `Država` like 'Rhode Island';

*/

select `Order Priority`,avg(`Difference days`),min(`Shipping Cost`),max(`Shipping Cost`),avg(`Shipping Cost`)
from orders_new o 
join users u
on o.Region = u.Region
where  MONTH(`Order Date`) = 1 and u.`Manager` like 'Erin' and o.`State or Province` = 'Maine' and `Order Priority` like "%lOW%"
Group by o.`Order Priority`;