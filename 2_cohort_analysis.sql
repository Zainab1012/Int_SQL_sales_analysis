SELECT
    cohort_year,
    SUM(net_revenue) as total_revenue,
    COUNT(DISTINCT customerkey) as total_customers,
    SUM(net_revenue) / COUNT(DISTINCT customerkey) as customer_revenue
FROM
    cohort_analysis
WHERE
    orderdate = first_purchase_date
GROUP BY
    cohort_year