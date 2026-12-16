Q1: "SQL-01-001"

SELECT 
    ca.campaign_id, 
    ca.campaign_name, 
    ch.channel_name
FROM
    campaigns ca
        INNER JOIN
    channels ch ON ca.channel_id = ch.channel_id
order by campaign_id;

Q2: "SQL-01-002"

SELECT 
    ca.campaign_id, 
    ca.campaign_name, 
    ch.channel_name
FROM
    campaigns ca
        LEFT JOIN
    channels ch ON ca.channel_id = ch.channel_id
order by campaign_id;

Q3: "SQL-01-003"

SELECT 
    ord.order_id, 
    ord.order_date, 
    cu.first_name, 
    cu.last_name
FROM
    orders ord
        INNER JOIN
    customers cu ON ord.customer_id = cu.customer_id
WHERE
    ord.status = 'delivered'
        AND ord.order_date LIKE '2026-03%'
ORDER BY order_date , order_id;

Q4: "SQL-01-004"

SELECT 
    ch.channel_id, ch.channel_name
FROM
    channels ch
        LEFT JOIN
    campaigns ca ON ch.channel_id = ca.channel_id
WHERE
    campaign_name IS NULL;

Q5: "SQL-01-005"

SELECT 
    oi.order_id,
    o.order_date,
    p.product_name,
    sum(oi.quantity) AS Quantity,
    sum(oi.unit_price) AS Unit_Price,
    (sum(oi.quantity)*sum(oi.unit_price)) AS Line_Total
FROM
    order_items oi
        INNER JOIN
    orders o ON oi.order_id = o.order_id
		INNER JOIN
	products p ON oi.product_id=p.product_id
WHERE oi.order_id = "1009"
group by 1,2,3

Q6: "SQL-01-006"

SELECT 
    ch.channel_name, 
    COUNT(c.campaign_name) AS Count_of_Campaign
FROM
    campaigns c
        RIGHT JOIN
    channels ch ON c.channel_id = ch.channel_id
GROUP BY 1
ORDER BY 2 DESC , 1

Q7: "SQL-01-007"

SELECT p.product_id,
       p.product_name,
       i.quantity_on_hand AS us_stock
FROM products AS p
LEFT JOIN inventory AS i
       ON i.product_id = p.product_id
      AND i.warehouse  = 'US'
ORDER BY p.product_id;

Q8: "SQL-01-008"

SELECT 
    si.import_id,
    si.campaign_id,
    si.stat_date,
    si.clicks AS Imported_Clicks,
    cds.clicks AS Final_Clicks,
    (cds.clicks - si.clicks) AS Click_diff
FROM
    stats_import si
        INNER JOIN
    campaign_daily_stats cds ON si.campaign_id = cds.campaign_id
        AND si.stat_date = cds.stat_date
ORDER BY si.import_id

Q9: "SQL-01-009"

with e1 as (select 
	employee_id AS id,
    concat(first_name," ",last_name) AS Employee_name,
    job_title as title,
    manager_id m_id
    from employees
    order by 1)
    
select * from e1


Q10: "SQL-01-010"

