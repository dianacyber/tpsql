create table enqueteur (
    matricule integer primary key,
    nom text,
    adr1 text,
    adr2 text,
    cp char(5),
    ville text
);

create table questionnaire (
    num integer primary key,
    nom text
);

create table periode (
    num integer primary key,
    dateDeb date,
    dateFin date
);

create table echantillon (
    num integer primary key,
    nom text
);

create table sondage (
    id integer primary key,
    nom text,
    numQuestionnaire integer references questionnaire(num),
    numPeriode integer references periode(num),
    numEchantillon integer references echantillon(num),
    matResp integer references enqueteur(matricule)
);

create table question (
    num integer primary key,
    libelle varchar(100),
    numQuestionnaire integer references questionnaire(num)
);

create table enquete (
    num integer primary key,
    nom varchar(100),
    numenquete integer references echantillon(num),
    matricule integer references enqueteur(matricule)
);

create table reponse (
    numquestion integer,
    numperiode integer,
    numenquete integer,
    reponse varchar(5),
    primary key (numquestion, numperiode, numenquete),
    foreign key (numquestion) references question(num),
    foreign key (numperiode) references periode(num),
    foreign key (numenquete) references enquete(num)
);

insert into enqueteur (matricule, nom, adr1, adr2, cp, ville)
values (1, 'Albert', '11 rue Taine', '', '75012', 'Paris');

insert into questionnaire (num, nom)
values (1, 'présidentielle 2017');

insert into periode (num, dateDeb, dateFin)
values 
    (1, '2016-02-01', '2016-02-20'),
    (2, '2016-02-01', '2016-02-17');

insert into echantillon (num, nom)
values 
    (1, 'cadres parisiens'),
    (2, 'cadres bordelais');

insert into sondage (id, nom, numQuestionnaire, numPeriode, numEchantillon, matResp)
values 
    (1, 'présidentielle 11/12/2017', 1, 1, 1, 1),
    (2, 'présidentielle 11/05/2017', 1, 2, 2, 1);

insert into question (num, libelle, numQuestionnaire)
values
    (1, 'Antoine', 1),
    (2, 'Ariane', 1),
    (3, 'Albert', 1);

insert into enquete (num, nom, numenquete, matricule)
values
    (1, 'Albert', 1, 1),
    (2, 'Bruno', 1, 1),
    (3, 'Corinne', 2, 1),
    (4, 'Denis', 2, 1);

insert into reponse (numquestion, numperiode, numenquete, reponse)
values
    (1, 1, 1, 'oui'),
    (1, 2, 1, 'oui'),
    (2, 1, 1, 'non'),
    (3, 1, 1, 'non'),
    (2, 1, 4, 'oui');

alter table enquete rename column numenquete to numechantillon;
alter table enquete rename column matricule to matenqueteur;



--1

select libelle
from question, questionnaire
where question.numquestionnaire = questionnaire.num
and questionnaire.nom = 'présidentielle 2017';

--2

select enquete.num, enquete.nom
from enquete, reponse
where enquete.num = reponse.numenquete
group by enquete.num, enquete.nom
having count(reponse) > 1;

--3

select enquete.num, enquete.nom
from enquete 
where enquete.num not in (select reponse.numenquete from reponse);

--4

select enquete.num, enquete.nom 
from enquete, echantillon
 where enquete.numechantillon = echantillon.num and echantillon.nom ='cadres parisiens' 
and enquete.num not in
(select reponse.numenquete from reponse);

--5
select enquete.num, enquete.nom
from enquete
where (select count (reponse) from reponse 
		where reponse.numenquete = enquete.num) > (select
			count(reponse) from reponse where reponse.numenquete = enquete.num and enquete.nom ='Denis');

--6

select count (reponse) as nboui from reponse, questionnaire, question 
where reponse.numquestion = question.num and question.numquestionnaire = questionnaire.num and reponse.reponse ='oui'
and questionnaire.nom ='présidentielle 2017';

--7

select sondage.nom from sondage, periode
where sondage.numPeriode = periode.num and '2016-02-18' between periode.dateDeb AND periode.dateFin;