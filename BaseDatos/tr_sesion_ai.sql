DELIMITER //

CREATE TRIGGER tr_sesion_ai
AFTER INSERT ON sesion
FOR EACH ROW
BEGIN
  UPDATE hueco
     SET estado = 'solicitado'
   WHERE id_hueco = NEW.id_hueco;
END //

DELIMITER ;

