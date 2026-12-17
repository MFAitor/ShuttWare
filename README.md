# ShuttWare - Scripts de Base de Datos

Repositorio con los scripts SQL necesarios para crear y configurar la base de datos del sistema **ShuttWare** (gestión de estudio fotográfico).

Estos scripts se utilizan junto con la API REST (`Shuttware-API`), la aplicación de escritorio (`ShuttwareDesktop`) y la app Android (`ShuttwareApp`).

## Requisitos

- MySQL 8.x o superior
- Usuario con permisos para crear bases de datos

## Orden de ejecución recomendado

1. `BaseDatos/creacionDB.sql` — Crea la base de datos `shuttware`
2. `BaseDatos/creacionTablas.sql` — Crea las tablas
3. `BaseDatos/clavesPrimarias.sql` — Añade claves primarias y AUTO_INCREMENT
4. `BaseDatos/clavesForaneas.sql` — Añade claves foráneas
5. `BaseDatos/procedimientoPedir_Hueco.sql` — Procedimiento almacenado para solicitar un hueco
6. `BaseDatos/procedimientoResolver_Sesion.sql` — Procedimiento para resolver solicitudes de sesión
7. `BaseDatos/tr_sesion_ai.sql` y `BaseDatos/tr_sesion_au.sql` — Triggers relacionados con sesiones

## Estructura de la base de datos

### Tablas principales

| Tabla     | Descripción                                      |
|-----------|--------------------------------------------------|
| `usuario` | Usuarios del sistema (fotógrafo y clientes)     |
| `hueco`   | Huecos de agenda (fechas disponibles)           |
| `sesion`  | Sesiones de fotos asociadas a un cliente y hueco|
| `preview` | Previews (imágenes) de cada sesión             |

### Estados importantes

**Huecos** (`hueco.estado`):
- `libre`
- `solicitado`
- `reservado`
- `bloqueado`

**Sesiones** (`sesion.estado`):
- `pendiente`, `confirmada`, `rechazada`, `realizada`
- `en_edicion`, `lista_entrega`, `entregada`, `cancelada`

**Tipos de entrega** (`sesion.tipo_entrega`):
- `link_descarga`, `USB`, `album`, `caja_personalizada`

## Scripts adicionales

- `BaseDatos/reseteoBD.sql` — Vacía todas las tablas (mantiene la estructura). Útil para desarrollo.

## Cómo ejecutar los scripts

### Desde la línea de comandos
```bash
mysql -u root -p < BaseDatos/creacionDB.sql
mysql -u root -p shuttware < BaseDatos/creacionTablas.sql
# ... y así sucesivamente con el resto de scripts
```

### Desde MySQL Workbench o similar
Abre cada archivo `.sql` y ejecútalos en el orden indicado.

## Autor

**Aitor Maceiras Franco**  
Técnico Superior en Desarrollo de Aplicaciones Multiplataforma (DAM)

---

*Scripts de base de datos del proyecto ShuttWare.*
