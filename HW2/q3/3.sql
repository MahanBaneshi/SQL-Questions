UPDATE hogwartsstudents
SET
  LastName = SUBSTRING_INDEX(FirstName, ' ', -1),
  FirstName = SUBSTRING_INDEX(FirstName, ' ', 1)
WHERE FirstName LIKE '% %' AND (LastName IS NULL OR LastName = '');
