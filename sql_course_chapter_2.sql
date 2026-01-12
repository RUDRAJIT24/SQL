SELECT * from movies where industry="Bollywood";
SELECT distinct industry from movies;
SELECT * from movies where title like 'THOR%';
SELECT * from movies where title like '%America%';
SELECT * from moviesdb.movies;
SELECT * from movies where studio="";
SELECT * FROM movies where imdb_rating>=6 and imdb_rating<=8;
SELECT * FROM movies where imdb_rating between 6 and 8;
SELECT * FROM movies where release_year in (2022, 2019,2018);
SELECT * FROM movies where imdb_rating is not null;
SELECT * 
from movies where industry="Bollywood"
ORDER BY imdb_rating DESC LIMIT 5 OFFSET 1;
SELECT MIN(imdb_rating) FROM movies WHERE industry = "bollywood";
SELECT round(avg(imdb_rating),2) as avg_rating FROM movies WHERE studio = "Marvel Studios";
SELECT 
	industry,COUNT(*) as cnt,
    round(avg(imdb_rating),2) as avg_rating
    FROM movies
    GROUP BY industry;
SELECT 
	studio,COUNT(*) as cnt
    FROM movies
    GROUP BY studio
    ORDER BY cnt DESC;
SELECT 
	studio,COUNT(*) as cnt,
    round(avg(imdb_rating),2) as avg_rating
    FROM movies
    WHERE studio!=""
    GROUP BY studio
    ORDER BY avg_rating DESC;
    
# Print all the years where more than 2 movies were released

SELECT release_year ,count(*) as movies_count
from movies
group by release_year
having movies_count>2
order by movies_count desc ;

SELECT * , YEAR(CURDATE())-birth_year as age FROM actors;

SELECT * , (revenue - budget) as profit FROM financials;

SELECT * , if(currency="USD",revenue*77,revenue) as revenue_inr FROM financials;

SELECT distinct unit from financials;

SELECT *,
	CASE
		WHEN unit="thousands" THEN revenue/1000
        WHEN unit="billions" THEN revenue*1000
        ELSE revenue 
	END as revenue_mill
    from financials;

