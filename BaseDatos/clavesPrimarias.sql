ALTER TABLE usuario
	ADD CONSTRAINT pk_usuario
    PRIMARY KEY (id_usuario);
    
ALTER TABLE usuario 
	MODIFY id_usuario 
    INT NOT NULL AUTO_INCREMENT;
    
ALTER TABLE hueco
	ADD CONSTRAINT pk_hueco
    PRIMARY KEY (id_hueco);
    
ALTER TABLE hueco   
	MODIFY id_hueco   
    INT NOT NULL AUTO_INCREMENT;
    
ALTER TABLE sesion
	ADD CONSTRAINT pk_sesion
    PRIMARY KEY (id_sesion);
    
ALTER TABLE sesion  
	MODIFY id_sesion  
    INT NOT NULL AUTO_INCREMENT;
    
ALTER TABLE preview
	ADD CONSTRAINT pk_preview
    PRIMARY KEY (id_preview);
    
ALTER TABLE preview 
	MODIFY id_preview 
	INT NOT NULL AUTO_INCREMENT;