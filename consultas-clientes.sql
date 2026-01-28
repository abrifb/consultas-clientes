SELECT version();

SELECT * FROM clientes;

CREATE TABLE clientes (
    rut VARCHAR(12) PRIMARY KEY,
    nombre VARCHAR(20),
    edad INTEGER
);

INSERT INTO clientes (rut, nombre, edad) VALUES
('13133133-3', 'Mario', 30),
('13999999-1', 'Diego', 45),
('14567891-2', 'Pato', 22),
('12121212-1', 'Pepa', 35),
('17894561-4', 'Paula', 50),
('19999999-9', 'Marcelo', 38),
('11111111-1', 'Ana', 19),
('13111111-5', 'Pedro', 60),
('14141414-1', 'Maria', 28),
('15555555-8', 'Pablo', 41);

--R1
SELECT * FROM clientes
WHERE rut = '13133133-3';

--R2
SELECT * FROM clientes
WHERE edad > 25;

--R3
SELECT * FROM clientes
WHERE nombre NOT ILIKE 'mario';

--R4         
SELECT * FROM clientes
WHERE rut LIKE '13%';

--R5
SELECT * FROM clientes
WHERE nombre ILIKE '%a';

--R6
SELECT * FROM clientes
WHERE nombre ILIKE 'P%' AND edad > 34;

--R7
SELECT * FROM clientes
WHERE rut LIKE '1%'
  AND nombre NOT ILIKE 'M%'
  AND edad < 40;

--R8
SELECT * FROM clientes
WHERE (rut LIKE '13%' OR rut LIKE '%1')
  AND nombre IN ('Diego','Mario','Pato','Pepa')
  AND edad BETWEEN 20 AND 80;