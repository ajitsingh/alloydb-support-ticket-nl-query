# Sample Natural Language Queries

1. Show all high-priority unresolved complaints from the last 7 days.
2. Which category has the highest number of open complaints?
3. List tickets pending for more than 3 days.
4. How many complaints were resolved this week?

# Example SQL

## Query 1
SELECT *
FROM support_tickets
WHERE priority = 'High'
  AND status != 'Resolved'
  AND created_at >= NOW() - INTERVAL '7 days';

## Query 2
SELECT category, COUNT(*) AS total
FROM support_tickets
WHERE status = 'Open'
GROUP BY category
ORDER BY total DESC
LIMIT 1;

## Query 3
SELECT *
FROM support_tickets
WHERE status = 'Open'
  AND created_at <= NOW() - INTERVAL '3 days';

## Query 4
SELECT COUNT(*)
FROM support_tickets
WHERE status = 'Resolved'
  AND resolved_at >= NOW() - INTERVAL '7 days';