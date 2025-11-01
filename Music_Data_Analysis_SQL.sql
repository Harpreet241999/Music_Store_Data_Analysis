/* Q1: Who is the senior most employee based on job title? */

SELECT title, last_name, first_name 
FROM employee
ORDER BY levels DESC
LIMIT 1;

/* Q2: Which countries have the most Invoices? */
SELECT COUNT(*) AS c, billing_country 
FROM invoice
GROUP BY billing_country
ORDER BY c DESC;

/* Q3: What are top 3 values of total invoice? */
SELECT total
FROM (SELECT total, DENSE_RANK() OVER (ORDER BY total DESC) AS dr FROM invoice) t
WHERE dr <= 3;

/* Q4: Which city has the best customers? We would like to throw a promotional Music Festival in the city we made the most money. 
Write a query that returns one city that has the highest sum of invoice totals. 
Return both the city name & sum of all invoice totals */
SELECT billing_city, total_revenue
FROM (
    SELECT billing_city,
	SUM(total) AS total_revenue,
	RANK() OVER (ORDER BY SUM(total) DESC) AS rnk
    FROM invoice
    GROUP BY billing_city
) t
WHERE rnk = 1;

/* Q5: Who is the best customer? The customer who has spent the most money will be declared the best customer. 
Write a query that returns the person who has spent the most money.*/

select first_name, last_name
from (select i.customer_id, c.first_name, c.last_name, sum(i.total) as Total_Spent, rank() over (order by sum(i.total)desc) as rnk from invoice as i
inner join customer as c
on i.customer_id = c.customer_id
group by i.customer_id, c.first_name, c.last_name) t
where rnk = 1;

/* Q6: Write query to return the email, first name, last name, & Genre of all Rock Music listeners. 
Return your list ordered alphabetically by email starting with A. */

select distinct email, first_name, last_name
from customer as c
inner join invoice as i on c.customer_id = i.customer_id
inner join invoice_line as l on i.invoice_id = l.invoice_id
inner join track as t on l.track_id = t.track_id
inner join genre as g on t.genre_id = g.genre_id
where g.name = "Rock" 
order by email;

/* Q7: Let's invite the artists who have written the most rock music in our dataset. 
Write a query that returns the Artist name and total track count of the top 10 rock bands. */

select a.name, count(a.artist_id) as Number_of_Songs
from artist as a
inner join album2 as l on a.artist_id = l.artist_id
inner join track as t on t.album_id = l.album_id
group by a.name
order by Number_of_Songs desc
limit 10;

/* Q8: Return all the track names that have a song length longer than the average song length. 
Return the Name and Milliseconds for each track. Order by the song length with the longest songs listed first. */
select name, milliseconds
from track
where milliseconds > (select avg(milliseconds) from track)
order by milliseconds desc;


/* Q9: Find how much amount spent by each customer on artists? Write a query to return customer name, artist name and total spent */
select c.first_name, c.last_name, r.name, sum(i.total) as Total_Spent
from customer as c
inner join invoice as i on c.customer_id= i.customer_id
inner join invoice_line as l on i.invoice_id = l.invoice_id
inner join track as t on l.track_id = t.track_id
inner join album2 as a on t.album_id= a.album_id
inner join artist as r on a.artist_id= r.artist_id
group by c.first_name, c.last_name, r.name
order by c.first_name;


/* Q10: We want to find out the most popular music Genre for each country. We determine the most popular genre as the genre 
with the highest amount of purchases. Write a query that returns each country along with the top Genre. For countries where 
the maximum number of purchases is shared return all Genres. */

WITH genre_popularity AS (
    SELECT c.country, g.name AS genre, SUM(i.total) AS Total_Purchase_Amount,
        RANK() OVER (PARTITION BY c.country ORDER BY COUNT(*) DESC) AS rnk
    FROM genre g
    JOIN track t ON g.genre_id = t.genre_id
    JOIN invoice_line l ON t.track_id = l.track_id
    JOIN invoice i ON l.invoice_id = i.invoice_id
    JOIN customer c ON i.customer_id = c.customer_id
    GROUP BY c.country, g.name)
SELECT country, genre, Total_Purchase_Amount
FROM genre_popularity
WHERE rnk = 1
ORDER BY country;





        
        
  
	

























