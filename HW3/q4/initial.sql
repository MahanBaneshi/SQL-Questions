SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS Player;
DROP TABLE IF EXISTS Coach;
DROP TABLE IF EXISTS Refree;
DROP TABLE IF EXISTS Person;
DROP TABLE IF EXISTS Team;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE Person(
    id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Coach(
    id VARCHAR(50) PRIMARY KEY,
    team VARCHAR(50),
    FOREIGN KEY (id) REFERENCES Person(id)
);

CREATE TABLE Player(
    id VARCHAR(50) PRIMARY KEY,
    team VARCHAR(50),
    age INT,
    FOREIGN KEY (id) REFERENCES Person(id)
);

CREATE TABLE Refree(
    id VARCHAR(50) PRIMARY KEY,
    fifa_grade VARCHAR(50),
    FOREIGN KEY (id) REFERENCES Person(id)
);

CREATE TABLE Team(
    name varchar(30) PRIMARY KEY
);

INSERT INTO Team VALUES
('Chelsea'),
('Arsenal'),
('Barcelona'),
('RealMadrid'),
('Juventus'),
('Liverpool'),
('Bayern'),
('PSG'),
('Inter'),
('Milan'),
('Dortmund'),
('Atletico'),
('Napoli'),
('Roma'),
('Porto');

INSERT INTO Person VALUES
('P1','John Smith'),
('P2','Michael Adams'),
('P3','Robert Green'),
('P4','Leo Park'),
('P5','David Johnson'),
('P6','Chris Brown'),
('P7','Alex Young'),
('P8','Marco Reus'),
('P9','Sergio Ramos'),
('P10','Karim Benzema'),
('P11','Howard Webb'),
('P12','Pierluigi Collina'),
('P13','Mark Clattenburg'),
('P14','Bjorn Kuipers'),
('P15','Cuneyt Cakir'),
('P16','Nestor Pitana'),
('P17','Person A'),
('P18','Person B'),
('P19','Person C'),
('P20','Person D'),
('P21','Person E'),
('P22','Person F'),
('P23','Person G'),
('P24','Person H'),
('P25','Person I'),
('P26','Person J'),
('P27','Person K'),
('P28','Person L'),
('P29','Person M'),
('P30','Person N'),
('P31','Young Talent 1'),
('P32','Young Talent 2'),
('P33','Young Talent 3'),
('P34','Young Talent 4'),
('P35','Young Talent 5'),
('P36','Player X'),
('P37','Player Y'),
('P38','Coach-Player One'),
('P39','Coach-Player Two'),
('P40','Coach Only 1'),
('P41','Coach Only 2'),
('P42','Unassigned 1'),
('P43','Unassigned 2'),
('P44','Unassigned 3'),
('P45','Refree Extra 1'),
('P46','Refree Extra 2'),
('P47','Refree Extra 3'),
('P48','Extra Person 1'),
('P49','Extra Person 2'),
('P50','Extra Person 3');

INSERT INTO Coach VALUES
('P1','Barcelona'),
('P2','Chelsea'),
('P8','Arsenal'),
('P9','RealMadrid'),
('P38','Juventus'),
('P39','Liverpool'),
('P40','PSG'),
('P41','Bayern');

INSERT INTO Player VALUES
('P1','Arsenal',29),
('P3','RealMadrid',22),
('P8','Arsenal',31),
('P10','Juventus',34),
('P31','Chelsea',19),
('P32','Chelsea',21),
('P33','Liverpool',23),
('P34','Bayern',27),
('P35','PSG',25),
('P36','Inter',28),
('P37','Milan',24),
('P38','Roma',30),
('P39','Napoli',26);

INSERT INTO Refree VALUES
('P4','Elite'),
('P5','Pro'),
('P11','Elite'),
('P12','Elite'),
('P13','Pro'),
('P14','Pro'),
('P15','Elite'),
('P16','Pro'),
('P45','Elite'),
('P46','Pro'),
('P47','Elite');
