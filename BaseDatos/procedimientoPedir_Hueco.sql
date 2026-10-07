DROP PROCEDURE IF EXISTS pedir_hueco;
DELIMITER //

CREATE PROCEDURE pedir_hueco(
    IN p_id_usuario INT,
    IN p_id_hueco INT,
    IN p_tipo VARCHAR(50)
)
BEGIN
    IF NOT EXISTS ( /*Manejo de exception en caso de que no existiese el cliente*/
        SELECT *
        FROM usuario
        WHERE id_usuario = p_id_usuario
        AND rol = 'cliente'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El usuario no es cliente';
    END IF;
    IF NOT EXISTS ( /*Manejo de exception en caso de que el hueco no este libre*/
        SELECT *
        FROM hueco
        WHERE id_hueco = p_id_hueco
        AND estado = 'libre'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El hueco no esta libre';
    END IF;
	/*Cambio de estado*/
    INSERT INTO sesion (id_usuario, id_hueco, tipo, estado)
    VALUES (p_id_usuario, p_id_hueco, p_tipo, 'pendiente');
END //

DELIMITER ;
