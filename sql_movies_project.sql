USE project_movie_database;
SHOW TABLES;

show databases;
select * from directors;
select * from movies;
select *from movies as m
join directors as d
on m.director_id =d.id;
describe directors;
describe movies;

#1 -- can you get all data about movies?
select * from movies;

#2 --how do you get all data about directors?
select * from directors;

#3 --check how many movies are present in IMDB?
select count(*) as total_movies_in_IMDB from movies;

#4 -- find these 3 director: James Cameron,Luc Besson,John Woo ?
select * from directors where name in
("James Cameron","luc besson","john woo");

#5 -- find all directors name starting with S?
select * from directors where name like "S%";

#6 --count female directors.
SELECT COUNT(*) AS female_directors
FROM directors
WHERE gender = 1;

#7. find the name of the first 10 women directors?
select * from directors where gender = 1 order by id limit 10;

#8.find 10th female director name.
select name,id from directors 
where gender =1 order by id limit 9, 1;

#9. what are the 3 most popular movies?
select title ,popularity from movies order by
 popularity desc limit 3;
 
 #10.what are 3 most bankable movies?
select title,revenue from movies order by revenue desc limit 3;


#11.what is the most awarded average vote since the january 1st 2000
select title, vote_average,vote_count,release_date from movies where
 release_date >= "2000-01-01" order by vote_average desc,
 vote_count desc limit 1;
 
 
 #12.which movies where directed by brenda champman ?
SELECT m.title, m.release_date, d.name AS director_name
FROM movies AS m
JOIN directors AS d
  ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';


#13.which director made the most movies?
select d.id, d.name as director_name,
count(*) as total_movies
from directors as d
join movies as m
on d.id =m.director_id
group by d.id,d.name
order by total_movies desc limit 3;


#14.which director is the most bankable?
SELECT d.name AS director_name,
       SUM(m.revenue) AS total_revenue
FROM directors AS d
JOIN movies AS m
  ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC
LIMIT 1;

