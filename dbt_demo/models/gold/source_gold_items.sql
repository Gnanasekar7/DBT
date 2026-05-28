WITH dedup_query as
(
SELECT 
    *,
    ROW_NUMBER() OVER (PARTITION BY id ORDER BY date  DESC) AS deduplication_id
FROM
{{ source('source', 'items') }}
)
SELECT
     id,name,category,date
FROM
    dedup_query
WHERE
    deduplication_id = 1
