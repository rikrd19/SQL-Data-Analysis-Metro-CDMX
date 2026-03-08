USE metro_cdmx;

DELIMITER //

CREATE OR REPLACE PROCEDURE get_line_stations(
    IN line_name VARCHAR(15)
)
BEGIN
    DECLARE line_id BIGINT;
    
    -- Obtener el id de la linea
    -- Agregamos COLLATE para evitar el error de "Illegal mix of collations"
    -- entre el respaldo (general_ci) y el nuevo servidor (uca1400)
    SELECT id 
    INTO line_id
    FROM `lines`
    WHERE name = line_name 
    COLLATE utf8mb4_general_ci;

    -- Validación antes de armar el sql dinamico
    IF line_id IS NOT NULL THEN
        -- Volvemos a una forma más compatible de concatenación directa
        SET @sql = CONCAT("
            SELECT lines_stations.id AS relation_id,
                    `lines`.name AS line_name,
                    stations.name AS station_name
            FROM lines_stations
            INNER JOIN stations
            ON stations.id = lines_stations.station_id
            INNER JOIN `lines`
            ON `lines`.id = lines_stations.line_id
            WHERE lines_stations.line_id = ", line_id);

        -- Preparación y ejecución
        PREPARE stmt FROM @sql;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;

    ELSE
        -- Mensaje de ayuda si no se encontró la línea
        SELECT CONCAT('No se encontró la línea: ', line_name) AS Mensaje_Error;
    END IF;
    
END //

DELIMITER ;

-- Llamada de prueba
CALL get_line_stations("Linea 9");