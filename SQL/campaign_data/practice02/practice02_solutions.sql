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