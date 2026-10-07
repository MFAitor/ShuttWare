
DELIMITER //

CREATE PROCEDURE resolver_sesion(
    IN p_id_sesion INT,
    IN p_decision VARCHAR(20) /*Variable de lo que hara el fotografo*/ 
)
BEGIN
	/*Manejo de exception en caso de que la decision del fotografo no sea una de las registradas*/ 
    IF p_decision <> 'confirmada' AND p_decision <> 'rechazada' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La decision no es correcta';
    END IF;
	/*En caso de que la sesion no se encuentre en estado pendiente*/
    IF NOT EXISTS (
        SELECT *
        FROM sesion
        WHERE id_sesion = p_id_sesion
        AND estado = 'pendiente'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La sesion no esta pendiente';
    END IF;
	/*El procedimiento es lanzada y cambia el estado de la sesion*/
    UPDATE sesion
    SET estado = p_decision
    WHERE id_sesion = p_id_sesion;
END //

DELIMITER ;