USE metro_cdmx;

DELIMITER //
CREATE PROCEDURE calculate_distance_between_lines(
    IN station_one POINT,
    IN station_two POINT,
    IN meters BOOLEAN 
)
BEGIN 

    IF meters THEN 

    SELECT
        ST_Distance_Sphere(station_one, 
        station_two) AS distances;

    ELSE

    SELECT
        ST_Distance_Sphere(station_one, 
        station_two) / 1000 AS distances;

    END IF;

END //

DELIMITER ;


-- eliminar el procedore
DROP PROCEDURE  calculate_distance_between_lines;




CALL calculate_distance_between_lines(
    POINT(-99.14433718, 19.40702104), 
    POINT(-99.173702, 19.49039233),
false);

CALL calculate_distance_between_lines(
    POINT(-99.07262564, 19.4146103), 
    POINT(-99.18803573, 19.45913691),
true);

-- =====================================================
-- variables dentro de un Store Procedure
-- =====================================================
DROP PROCEDURE IF EXISTS SP_prueba;

DELIMITER //
CREATE PROCEDURE SP_prueba()
BEGIN
    DECLARE v1 VARCHAR(30);
    SET v1 = 'Hola SQL';
    SELECT v1;
END //;
DELIMITER ;

CALL SP_prueba;

-- =====================================================
-- Uso de IN, OUT dentro de un Store Procedure
-- =====================================================
DROP PROCEDURE IF EXISTS SP_prueba;

DELIMITER //
CREATE PROCEDURE SP_prueba(
    IN num1 INT, IN num2 INT,
    OUT oper VARCHAR(30),
    OUT total INT
)
BEGIN
    SET total = num1 + num2;
    SET oper = CONCAT(num1, ' + ', num2, ' = ', total);
END //;

DELIMITER ;

CALL SP_prueba(7, 5, @ope, @tot);
SELECT @ope Operacion, @tot Total;


-- =====================================================
-- Uso de INOUT dentro de un Store Procedure
-- =====================================================
DROP PROCEDURE IF EXISTS SP_prueba;

DELIMITER //
CREATE PROCEDURE SP_prueba(INOUT total INT)
BEGIN
    SELECT total = COUNT(*) FROM stations;
END //;
DELIMITER ;

CALL sp_prueba(@tot);
SELECT @tot `Cantidad de estaciones`;




DELIMITER //
CREATE PROCEDURE search_station(IN name_search VARCHAR(100))
BEGIN
    SELECT * FROM stations
    WHERE name LIKE CONCAT('%', name_search, '%');
END //
DELIMITER ;

CALL search_station('alle');

CALL search_station('a');

CALL search_station('xyz');  -- vacio no existe (Empty set)