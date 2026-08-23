/* Query que consulta cual es el Ranking por temporada de los Pilotos segun sus puntos */

select CONCAT(d.forename , " " , d.surname ) as "Piloto", r.year as "Temporada", MAX(ds.points) as "Puntos", 
Rank() over(partition by r.year order by max(ds.points) desc) as "Posicion"
from driver_standings ds 
join races r 
on ds.raceId = r.raceId
join drivers d 
on ds.driverId = d.driverId 
group by Piloto, Temporada 
having r.`year` = 2024


/* Query que consulta el Running Total de puntos de Max Verstappen en la temporada por cada carrera usando la table Results */

select CONCAT(d.forename , " " , d.surname ) as "Piloto", r2.year as "Temporada", sum(points) over(order by r.raceid) as "puntaje_acumulado"
from results r 
join races r2 
on r.raceId = r2.raceId 
and r2.`year` = 2024
join drivers d 
on r.driverId = d.driverId 
and d.driverId = 830

SELECT SUM(points)
FROM sprint_results
WHERE driverId = 830 AND raceId IN (
    SELECT raceId FROM races WHERE year = 2024)