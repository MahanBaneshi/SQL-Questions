DELETE FROM hogwartsstudents
WHERE House IS NULL
   OR House NOT IN ('Gryffindor', 'Hufflepuff', 'Ravenclaw', 'Slytherin');



SELECT * FROM hogwartsstudents;