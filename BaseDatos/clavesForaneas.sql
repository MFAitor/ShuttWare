ALTER TABLE sesion
  ADD CONSTRAINT fk_sesion_usuario
  FOREIGN KEY (id_usuario)
  REFERENCES usuario (id_usuario)
  ON DELETE CASCADE
  ON UPDATE CASCADE;

ALTER TABLE sesion
  ADD CONSTRAINT fk_sesion_hueco
  FOREIGN KEY (id_hueco)
  REFERENCES hueco (id_hueco)
  ON DELETE RESTRICT
  ON UPDATE CASCADE;

ALTER TABLE preview
  ADD CONSTRAINT fk_preview_sesion
  FOREIGN KEY (id_sesion)
  REFERENCES sesion (id_sesion)
  ON DELETE CASCADE
  ON UPDATE CASCADE;