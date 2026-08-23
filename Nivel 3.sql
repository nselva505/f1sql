/* Query que muestra a los Pilotos que mas ganan posiciones entre su posicion inicial de clasificacion y su posicion final de la carrera */

with adelantamientos as (
select q.driverId, q.position as "posicion_inicial", cast(r.position as signed) as "posicion_final",
CAST(q.position AS SIGNED) - CAST(r.position AS SIGNED) as "posiciones"
from qualifying q 
join results r 
on q.raceId = r.raceId
and q.driverId = r.driverId 
where cast(r.position as signed) <> 0 
)
select CONCAT(d.forename , " " , d.surname) as "Piloto", round(AVG(a.posiciones),2) as Tasa_de_Adelantamiento
from drivers d 
join adelantamientos a
on d.driverId = a.driverid 
group by d.driverId, Piloto 
having count(a.posiciones) > 20
order by tasa_de_adelantamiento desc 
limit 10

/* Query que muestra a las escuderias con menor tasa de abandono a lo largo de su historia */ 

with Abandonos as (
select r.constructorId, COUNT(*) as DNF
from results r 
where r.positionText in ('R', 'D', 'N', 'W', 'F', 'E')
group by r.constructorId
),
Participaciones as (
select r.constructorId, count(r.positionText) as "participaciones_totales"
from results r
group by r.constructorId 
)
select c.name, p.constructorid , p.participaciones_totales , a.dnf , concat(round(a.dnf / p.participaciones_totales * 100, 2), "%") as tasa_de_abandono
from Participaciones p
left join Abandonos a 
on p.constructorid = a.constructorid 
join constructors c 
on p.constructorid = c.constructorId
where p.participaciones_totales >= 200
order by tasa_de_abandono asc
limit 10

