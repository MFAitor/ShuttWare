DELIMITER //

CREATE TRIGGER tr_sesion_au
AFTER UPDATE ON sesion
FOR EACH ROW
BEGIN
    IF NEW.estado = 'confirmada' THEN
        UPDATE hueco
        SET estado = 'reservado'
        WHERE id_hueco = NEW.id_hueco;
    ELSEIF NEW.estado = 'rechazada' OR NEW.estado = 'cancelada' THEN
        UPDATE hueco
        SET estado = 'libre'
        WHERE id_hueco = NEW.id_hueco;
    END IF;
END //

DELIMITER ;