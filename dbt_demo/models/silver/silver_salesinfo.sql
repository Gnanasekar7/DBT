WITH sales AS (
    SELECT
        sales_id,
        product_sk,
        customer_sk,
        gross_amount,
        payment_method
    FROM
        {{ ref('bronze_sales') }}    
),
products As (
    SELECT
        product_sk,
        category
    FROM
    {{ ref('bronze_product') }}    
),
customer As(
    SELECT
        customer_sk,
        gender
    FROM
    {{ ref('bronze_customers') }}
),

joined_query AS(

SELECT
    sales.sales_id,
    sales.gross_amount,
    sales.payment_method,
    products.category,
    customer.gender
FROM
    sales
JOIN
    products ON sales.product_sk = products.product_sk
JOIN
    customer ON sales.customer_sk = customer.customer_sk
)
SELECT
    category,
    gender,
    sum(gross_amount) as total_sales
FROM
    joined_query
GROUP BY 
    category,
    gender
ORDER BY 
    total_sales asc