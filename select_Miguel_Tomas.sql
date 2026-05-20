/*1. Mostrar los datos de todas las regiones*/
SELECT 
	*
FROM
	regiones;
	
/*2. Obtener los datos de todos los municipios.*/
SELECT 
	*
FROM 
	municipios;
	
/*3. Mostrar todos los municipios ordenados por código de departamento.*/
SELECT 
	nombre_municipio,
	cod_depto
FROM 
	municipios
ORDER BY 
	cod_depto ASC; 


/*4. Listar los datos de todos los departamentos que pertenecen a la región con nombre
SurOriental.*/

SELECT 
	departamentos.nombre_depto,
	regiones.nombre
FROM
	departamentos 
	INNER JOIN regiones 
	ON departamentos.cod_region = regiones.cod_region
WHERE 
	regiones.nombre = "SurOriental";
	
	
/*5. Seleccionar a los ciudadanos que pertenecen al municipio con nombre Quetzaltenango, Los
datos a mostrar son DPI, nombre, apellido, dirección y teléfono móvil.

Importante:
Concatenar el nombre del ciudadano de tal forma que posea el siguiente formato: Apellido,
Nombre.*/	

SELECT 
	ciudadanos.dpi,
	CONCAT (ciudadanos.apellido, " ", ciudadanos.nombre) AS Nombre,
	ciudadanos.direccion,
	ciudadanos.tel_movil AS Telefono 
FROM 
	ciudadanos
	INNER JOIN municipios 
	ON ciudadanos.cod_muni = municipios.cod_muni
	INNER JOIN departamentos
	ON municipios.cod_depto = departamentos.cod_depto
WHERE 
	departamentos.nombre_depto = "Quetzaltenango";
	
	
	
/*6. Mostrar todos los datos de los ciudadanos que tiene el apellido Pérez.

Importante:
• Tomar en cuenta que el apellido puede o no tener tilde.
• No importa si el apellido se encuentra al inicio o al final.*/

SELECT 
	*
FROM 
	ciudadanos 
WHERE 
	apellido LIKE "%Pérez%";


/*7. Listar a todos los departamentos ordenados por código de región.*/
SELECT 
	cod_region,
	nombre_depto AS Departamento 
FROM 
	departamentos
ORDER BY 
	cod_region; 
	

	
/*8. Mostrar los datos de todos los ciudadanos que pertenecen al departamento Escuintla, ordenar
los datos por código de municipio y apellido.*/

SELECT 
	ciudadanos.*
FROM 
	ciudadanos 
	INNER JOIN municipios 
	ON ciudadanos.cod_muni = municipios.cod_muni
	INNER JOIN departamentos
	ON municipios.cod_depto = departamentos.cod_depto
WHERE 
	departamentos.nombre_depto = "Escuintla"
ORDER BY 
	ciudadanos.cod_muni ASC, ciudadanos.apellido ASC;
	


/*9. Obtener todos los municipios que finalizan con la letra z.*/
SELECT 
	nombre_municipio AS "Municipios"
FROM 
	municipios
WHERE nombre_municipio LIKE "%z";
 


/*10. Mostrar dpi, nombre completo (concatenar nombre y apellido) y teléfono móvil de los
ciudadanos del municipio Mixco, ordenar los datos por apellido de forma descendente.*/
SELECT 
	ciudadanos.dpi, 
	CONCAT(ciudadanos.nombre, " ",ciudadanos.apellido) AS "Nombre",
	ciudadanos.tel_movil
FROM 
	ciudadanos 
	INNER JOIN municipios
	ON ciudadanos.cod_muni = municipios.cod_muni
WHERE 
	municipios.nombre_municipio = "Mixco"
ORDER BY 
	ciudadanos.apellido DESC; 
	
	
/*11. Mostrar todos los ciudadanos que poseen nivel Maestría y pertenecen al departamento
Guatemala, ordenar los datos por código de municipio y apellido.*/

SELECT 
	ciudadanos.*
FROM 
	ciudadanos
	INNER JOIN nivelesacademicos
	ON ciudadanos.cod_nivel_acad = nivelesacademicos.cod_nivel_acad
	INNER JOIN municipios 
	ON ciudadanos.cod_muni = municipios.cod_muni
	INNER JOIN departamentos
	ON municipios.cod_depto = departamentos.cod_depto
WHERE 
	departamentos.nombre_depto = "Guatemala"
	AND 
	nivelesacademicos.nombre = "Magister"
ORDER BY 
	ciudadanos.cod_muni , ciudadanos.apellido;
	


