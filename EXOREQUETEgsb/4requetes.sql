select * from rapport, visiteur where visiteur.id =rapport.idvisiteur and nom = “Bedos”;
select id from medecin where id not in (select idmedecin from rapport);
select idvisiteur, count(*) from rapport group by idvisiteur;
select count (distinct idmedecin) from rapport, offrir where rapport.id = offrir.idrapport;