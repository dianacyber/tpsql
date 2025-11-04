select numerocoureur, nomcoureur, nompays from coureur, pays where coureur.codepays
= pays.codepays;

select numerocoureur, nomcoureur, nompays from coureur, pays, etape where coureur.codepays
= pays.codepays and dateetape between '01/01/2017' and '01/12/2017';

--2Quel est le nombre de kilomètres total du Tour de France 97 ?

select sum(nbkm) from etape;

--3 - Quel est le nombre de kilomètres total des étapes de type "Haute Montagne" ?

select sum(nbkm) from etape, type_etape where etape.codetype = type_etape.codetype 
and libelletype = 'Montagne';

--4 Quels sont les noms des coureurs qui n'ont pas obtenu de bonifications ?

select nomcoureur from coureur, attribuer_bonification where coureur.numerocoureur not in (
    select attribuer_bonification.numerocoureur from attribuer_bonification
);

--5  Quels sont les noms des coureurs qui ont participé à toutes les étapes ?

select count (*) from etape;

select nomcoureur, count (*) from participer, coureur where participer.numerocoureur = coureur.numerocoureur group by coureur.numerocoureur
having count(*) = (select count (*) from etape);


--6  Quel est le classement général des coureurs (nom, code équipe, code pays et temps des coureurs)
--à l'issue des 3 premières étapes sachant que les bonifications ont été intégrées dans les temps
--réalisés à chaque étape ?

select nomcoureur, codeequipe, codepays, tempsrealise from coureur, participer;

