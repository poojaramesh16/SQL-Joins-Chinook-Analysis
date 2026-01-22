SELECT 
    c.CustomerId,
    c.FirstName || ' ' || c.LastName AS CustomerName,
    i.InvoiceId,
    i.InvoiceDate,
    i.Total
FROM customers c
INNER JOIN invoices i
ON c.CustomerId = i.CustomerId;

SELECT 
    c.CustomerId,
    c.FirstName,
    c.LastName
FROM customers c
LEFT JOIN invoices i
ON c.CustomerId = i.CustomerId
WHERE i.InvoiceId IS NULL;

SELECT 
    t.TrackId,
    t.Name AS TrackName,
    SUM(il.UnitPrice * il.Quantity) AS TotalRevenue
FROM invoiceline il
JOIN track t
ON il.TrackId = t.TrackId
GROUP BY t.TrackId, t.Name
ORDER BY TotalRevenue DESC;

SELECT 
    g.Name AS Genre,
    SUM(il.UnitPrice * il.Quantity) AS GenreRevenue
FROM invoiceline il
JOIN track t ON il.TrackId = t.TrackId
JOIN genre g ON t.GenreId = g.GenreId
GROUP BY g.Name
ORDER BY GenreRevenue DESC;
