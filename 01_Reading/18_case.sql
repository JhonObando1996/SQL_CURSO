SELECT *,
CASE
	WHEN age > 20 THEN 'Es mayor de edad '
    ELSE 'Es menor de edad '
 END AS agetext
 FROM users;


