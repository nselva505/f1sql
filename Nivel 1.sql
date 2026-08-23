/* Query que muestra las 10 escuderias con mas victorias durante el periodo disponible en el dataset (1950-2024) */

select c.name as "Escuderia",
COUNT(*) as "Victorias"
from constructors c 
inner join results r  
on c.constructorId = r.constructorId 
where r.`position` = "1"
group by Escuderia
order by Victorias desc
limit 10

/* Query que muestra la duracion promedio de las paradas en pits, por escudería */

select c.name as "Escuderia", ROUND(AVG(ps.duration),2) as "Duracion Promedio (s)"
from constructors c 
join results r  
on c.constructorId = r.constructorId
join pit_stops ps 
on r.driverId = ps.driverId 
and r.raceId = ps.raceId
group by Escuderia
order by `Duracion Promedio (s)` asc
limit 10


select c.name as "Escuderia", ROUND(AVG(ps.duration),2) as "Duracion Promedio (s)", r2.`year`  
from constructors c 
join results r  
on c.constructorId = r.constructorId
join pit_stops ps 
on r.driverId = ps.driverId 
and r.raceId = ps.raceId
join races r2 
on ps.raceId = r2.raceId
where c.name = "Ferrari"
group by Escuderia, r2.`year`  

/* Query que muestra pilotos veteranos que corrieron al menos 100 carreras, pero nunca subieron a un podio */

select r.driverId 
from results r 
group by r.driverId 
having count(r.driverId) >= 50 

select CONCAT(d.forename, " ", d.surname ) as "Piloto"
from drivers d 
left join results r
on d.driverId = r.driverId 
and r.`position` in (1,2,3)
where (r.position is null) and (d.driverId in (select r.driverId 
from results r 
group by r.driverId 
having count(r.driverId) >= 80 ))

