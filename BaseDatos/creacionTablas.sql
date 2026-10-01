CREATE TABLE usuario (
  id_usuario    INT,
  email         VARCHAR(50) NOT NULL,
  contrasenia   VARCHAR(50) NOT NULL,
  rol           ENUM('fotografo', 'cliente') NOT NULL,
  nombre        VARCHAR(20) NOT NULL,
  apellidos     VARCHAR(50),
  telefono      INT,
  nota_interna  VARCHAR(255),
  url_instagram VARCHAR(50),
  fecha_alta    DATE NOT NULL
);

CREATE TABLE hueco (
  id_hueco INT,
  fecha    DATE NOT NULL,
  estado   ENUM('libre', 'solicitado', 'reservado', 'bloqueado') NOT NULL
);

CREATE TABLE sesion (
  id_sesion       INT,
  id_usuario      INT NOT NULL,
  id_hueco        INT NOT NULL,
  tipo            VARCHAR(80),
  estado          ENUM('pendiente','confirmada','rechazada','realizada',
                       'en_edicion','lista_entrega','entregada','cancelada') NOT NULL,
  lugar           VARCHAR(50),
  nota            VARCHAR(255),
  total_fotos     INT,
  fotos_editadas  INT,
  tipo_entrega    ENUM('link_descarga','USB','album','caja_personalizada'),
  precio_estimado DECIMAL(6,2)
);

CREATE TABLE preview (
  id_preview INT,
  id_sesion  INT NOT NULL,
  ruta       VARCHAR(255) NOT NULL,
  pie        VARCHAR(80),
  orden      INT NOT NULL
);