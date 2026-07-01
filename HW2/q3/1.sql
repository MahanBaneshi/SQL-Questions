INSERT INTO hogwartsstudents (FirstName, LastName, Status, House)
SELECT * FROM (
    SELECT 'Neville', 'Longbottom', 'Pure-Blood', 'Gryffindor'
) AS tmp
WHERE NOT EXISTS (
    SELECT 1 FROM hogwartsstudents 
    WHERE FirstName='Neville'
      AND LastName='Longbottom'
      AND Status='Pure-Blood'
      AND House='Gryffindor'
);

INSERT INTO hogwartsstudents (FirstName, LastName, Status, House)
SELECT * FROM (
    SELECT 'Cho', 'Chang', 'Pure-Blood', 'Ravenclaw'
) AS tmp
WHERE NOT EXISTS (
    SELECT 1 FROM hogwartsstudents 
    WHERE FirstName='Cho'
      AND LastName='Chang'
      AND Status='Pure-Blood'
      AND House='Ravenclaw'
);

INSERT INTO hogwartsstudents (FirstName, LastName, Status, House)
SELECT * FROM (
    SELECT 'Hannah', 'Abbott', 'Half-Blood', 'Hufflepuff'
) AS tmp
WHERE NOT EXISTS (
    SELECT 1 FROM hogwartsstudents 
    WHERE FirstName='Hannah'
      AND LastName='Abbott'
      AND Status='Half-Blood'
      AND House='Hufflepuff'
);


