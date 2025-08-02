USE HighSchool
GO

--INTEGRANTES JULIO CARRILLO, JUAN GUIRAL, IEDER RENTERIA

SELECT * FROM EgresadosStu

--COMPARACIONES
--1
SELECT nombre, matricula
FROM EgresadosStu
WHERE matricula > 8000
ORDER BY matricula ASC

--2
SELECT nombre, estatura
FROM EgresadosStu
WHERE estatura > 1.80
ORDER BY estatura ASC

--3
SELECT nombre, estatura
FROM EgresadosStu
WHERE estatura < 1.50
ORDER BY estatura DESC

--4
SELECT nombre, matricula
FROM EgresadosStu
WHERE matricula >= 9000
ORDER BY matricula ASC

--5
SELECT nombre, estatura
FROM EgresadosStu
WHERE estatura >= 1.80
ORDER BY estatura ASC

--6
SELECT nombre, estatura
FROM EgresadosStu
WHERE estatura <= 1.50
ORDER BY estatura DESC

--7
SELECT nombre, estatura
FROM EgresadosStu
WHERE estatura <= 1.01

--8
SELECT nombre, estatura
FROM EgresadosStu
WHERE estatura = 1.00

--9
SELECT nombre, estatura
FROM EgresadosStu
WHERE estatura != 1.11

--10
SELECT nombre, matricula
FROM EgresadosStu
WHERE matricula <= 2000
ORDER BY matricula DESC

--11
SELECT nombre, matricula
FROM EgresadosStu
WHERE matricula >= 9500

--12
SELECT nombre, matricula
FROM EgresadosStu
WHERE matricula <= 1201
ORDER BY matricula DESC

--13
SELECT nombre, estatura
FROM EgresadosStu
WHERE estatura != 1.00
ORDER BY estatura ASC

--13
SELECT nombre, matricula
FROM EgresadosStu
WHERE matricula >= 9800
ORDER BY matricula ASC


--14
SELECT nombre, matricula
FROM EgresadosStu
WHERE matricula <= 1100

--15
SELECT nombre, estatura
FROM EgresadosStu
WHERE estatura <> 1.55

--CONSULTAS CON OPERACIONES LOGICAS
--1
SELECT  nombre, matricula, estatura
FROM EgresadosStu
WHERE matricula >= 5450 AND estatura = 2.00

--2
SELECT nombre, matricula
FROM EgresadosStu
WHERE matricula >8000 OR matricula <= 3000
ORDER BY matricula ASC

--3
SELECT nombre, estatura, matricula
FROM EgresadosStu
WHERE estatura <= 1.3 AND matricula < 2000
ORDER BY estatura, matricula ASC

--4
SELECT nombre, estatura, matricula
FROM EgresadosStu
WHERE estatura >= 1.7 AND matricula > 9000
ORDER BY estatura, matricula ASC

--5
SELECT matricula, estatura, nombre
FROM EgresadosStu
WHERE matricula < 2000 OR estatura < 1.2
ORDER BY estatura, matricula ASC

--6
SELECT nombre, estatura
FROM EgresadosStu
WHERE estatura <> 2.00 AND estatura <> 1.00
ORDER BY estatura DESC


--7
SELECT nombre, matricula, estatura
FROM EgresadosStu
WHERE matricula > 3000 AND matricula < 7000 AND estatura > 1.5
ORDER BY matricula, estatura ASC

--8
SELECT nombre, estatura, matricula
FROM EgresadosStu
WHERE estatura >= 1.8 OR matricula > 8500
ORDER BY estatura, matricula DESC

--9
SELECT  nombre, aula, genero
FROM EgresadosStu
WHERE aula = 'QS' OR genero = 'MALE'
ORDER BY aula, genero ASC


--10
SELECT aula
FROM EgresadosStu
WHERE aula = 'zz' OR aula = 'ER'

--11
SELECT matricula, nombre, estatura
FROM EgresadosStu
WHERE matricula > 4000 AND matricula < 6000 OR estatura <= 1.4
ORDER BY estatura ASC

--12
SELECT nombre, matricula
FROM EgresadosStu
WHERE matricula <= 2000 AND estatura >= 1.6
ORDER BY nombre DESC


--13
SELECT nombre, estatura, matricula
FROM EgresadosStu
WHERE estatura = 1.7 OR matricula < 2500
ORDER BY estatura, matricula ASC

--14
SELECT nombre, matricula, estatura
FROM EgresadosStu
WHERE matricula >= 9500 AND estatura <= 1.2
ORDER BY nombre ASC

--15
SELECT nombre, matricula, estatura
FROM EgresadosStu
WHERE  estatura = 2.00 OR matricula < 2000
ORDER BY estatura, matricula asc



--Consultas con la Cláusula IN: 

--1
SELECT aula, estatura, nombre
FROM EgresadosStu
WHERE aula IN ('ZZ', 'QS')

--2
SELECT estatura, genero, aula
FROM EgresadosStu
WHERE estatura IN ( 2.00, 1.56, 1.00, 1.54)
ORDER BY estatura ASC

--3
SELECT nombre, estatura, matricula, genero
FROM EgresadosStu
WHERE genero IN ('female') 


--4
SELECT nombre, direecion, tel, aula
FROM EgresadosStu
WHERE aula IN ('QQ', 'TK', 'JR', 'OW')


--5
SELECT idStudent,nombre, direecion, tel 
FROM EgresadosStu
WHERE idStudent IN ( 100, 500, 800)
ORDER BY idStudent ASC


--Consultas con la Cláusula BETWEEN: 

--1
SELECT nombre, estatura, matricula
FROM EgresadosStu
WHERE matricula BETWEEN 4000 AND 8000
ORDER BY matricula ASC


--2
SELECT nombre, matricula, estatura
FROM EgresadosStu
WHERE matricula BETWEEN 3000 AND 7000
ORDER BY matricula DESC

--3

SELECT idStudent, nombre, aula
FROM EgresadosStu
WHERE idStudent BETWEEN 100 AND 200
ORDER BY idStudent DESC

--4
SELECT nombre, estatura, correo
FROM EgresadosStu
WHERE estatura BETWEEN 1.56 AND 1.87
ORDER BY estatura ASC

--5
SELECT nombre, matricula, idStudent
FROM EgresadosStu
WHERE matricula BETWEEN 9000 AND 9999
ORDER BY matricula DESC


--Consultas con el Operador LIKE:

--1
SELECT nombre, correo, direecion
FROM EgresadosStu
WHERE correo LIKE'%A'
--2
SELECT nombre
FROM EgresadosStu
WHERE nombre LIKE '_____'
ORDER BY nombre ASC
--3
SELECT nombre, correo, direecion
FROM EgresadosStu
WHERE direecion LIKE '%S'
--4
SELECT nombre, tel, direecion
FROM EgresadosStu
WHERE tel LIKE '%10'

--5
SELECT nombre, tel, direecion
FROM EgresadosStu
WHERE nombre LIKE 'A____'

--Consultas de Campos Calculados: 

--1
SELECT nombre, direecion, estatura, ( estatura + 0.09) as estatura_por_Zapatos
FROM EgresadosStu
ORDER BY estatura_por_Zapatos asc

--2 ESTE SERIA UN COMANDO PLUS PORQUE NO LO VIMOS en clases, PERO PROFUNDIZAMOS UN POCO EN INTERNET Y NOS PARECIO INTERESANTE HACERLO 
--MUESTRA LA PERSONA Y SU RESPECTIVA MATRICULA
SELECT nombre, matricula, (nombre + ' $ ' + CAST(matricula AS VARCHAR)) AS MATRICULA_POR_ALUMNO
FROM EgresadosStu 

--3
 SELECT nombre, apellido, aula, ( aula + '1') AS NUEVAS_AULA
 FROM EgresadosStu

--4 
SELECT nombre, matricula, aula, ( matricula * 0.15) as matricula_aumentada
FROM EgresadosStu
ORDER BY matricula_aumentada DESC

--5
SELECT nombre, apellido, aula, correo, ( correo + '.co') as organizacion_colombia
FROM EgresadosStu
ORDER BY organizacion_colombia DESC

--6
SELECT nombre, apellido, matricula, ( matricula - 1000) as descuento_100
FROM EgresadosStu
ORDER BY descuento_100 ASC

--GROUP BY:
--1
SELECT nombre, MAX(matricula) AS matricula_maxima
FROM EgresadosStu
GROUP BY nombre

--2
SELECT estatura, AVG(matricula) AS promedio_matricula
FROM EgresadosStu
GROUP BY estatura

--3
SELECT estatura, COUNT(*) AS cantidad_estudiantes
FROM EgresadosStu
GROUP BY estatura

--4
SELECT MIN(matricula) AS matricula_menor
FROM EgresadosStu


--5
SELECT aula, SUM(matricula) AS total_matricula
FROM EgresadosStu
GROUP BY aula