SELECT
	m.movie_id,title,budget,revenue,currency,unit
 FROM movies as m
 INNER JOIN financials as f
 ON m.movie_id = f.movie_id;
 
 SELECT
	m.movie_id,title,budget,revenue,currency,unit
 FROM movies as m
 LEFT JOIN financials as f
 ON m.movie_id = f.movie_id;
 
  SELECT
	f.movie_id,title,budget,revenue,currency,unit
 FROM movies as m
 RIGHT JOIN financials as f
 ON m.movie_id = f.movie_id;
 
  SELECT
	m.movie_id,title,budget,revenue,currency,unit
 FROM movies as m
 LEFT JOIN financials as f
 ON m.movie_id = f.movie_id
 
 UNION
 
  SELECT
	f.movie_id,title,budget,revenue,currency,unit
 FROM movies as m
 RIGHT JOIN financials as f
 ON m.movie_id = f.movie_id;