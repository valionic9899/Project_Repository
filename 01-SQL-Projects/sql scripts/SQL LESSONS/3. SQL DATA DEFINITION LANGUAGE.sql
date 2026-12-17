USE MyDatabase
CREATE TABLE persons 
(
id INT NOT NULL,
person_name VARCHAR(50),
birth_date DATE,
phone VARCHAR(15)
CONSTRAINT pk_persons PRIMARY KEY (id)
);

SELECT * 
FROM persons

ALTER TABLE persons
ADD email VARCHAR(50) NOT NULL;

SELECT * 
FROM persons

ALTER TABLE persons
DROP COLUMN phone;

SELECT * 
FROM persons

DROP TABLE persons