## Construcion de BD en SQL server, MySQL o MariaDB y Postgres

Para la construccion de base de datos se utiliza el lenguaje SQL (Structured Query Language) se divide en **cinco categorias**

SQL
- DDL (Data Definition Language)
- DML (Data Manipulation Language)
- DQL (Data Query Language)
- DCL (Data Control Language)
- TCL (Tranaction Control Language)

### SQL-DDL
Lenguaje de Definicion de Datos

Se utiliza para crear y modificar la estructura de una base de datos

Con DDL trabajamos sobre los objetos de la base de datos

- Base de datos
- Tablas
- Vistas
- Indices 
- Restricciones
- Esquemas 
- Funciones
- Procedimientos Almacenados
- Disparadores

| Comando | Funcion |
| :--- | :--- |
| Create | Crear objetos |
| Alter | Modificar Objetos |
| Drop | Eliminar Objetos |
| Truncate | Vacia una tabla |
| Rename | Renombra objetos (Segun el SGBD) |

*** SQL- DML***

**Lenguaje de manipulacion de datos**

sirven para trabajar con la informacion almacenada 

NOTA: aqui no cambia la estructura, si no lo sregistros 

**Comandos Principales**

| Comando | Funcion |
| :--- | :--- |
| Insert | Inserta registros |
| Update | Actualiza registros |
| Delete | Elimina Registros |

### SQL-DQL

**Lenguaje de consulta de datos**

Su funcion es **consultar informacion**

**Comando principal**
| Comando | Funcion |
| :--- | :--- |
| Select | Consultar informacion |


Generalmente se combina con:
- WHERE
- ODER BY
- GROUP BY
- HAVING
- JOIN 
- DISTINCT
- TOP / LIMIT
- FUNCIONES DE AGREGADO
- FUNCIONES DE VENTANA

## Nomenclatura de construccion

Ulizaremos la convencion **snake_case**

| Objeto | Convencion | | Ejemplo | 
| :--- | :--- | | :--- | 
| Base de datos | snake_case | | Control escolar | 
| Esquema | snake_case | | ventas, rh, seguridad | 
| Tabla | Singular en snake_case | | cliente, pedido, detalle pedido | 
| Columna | snake_case | | cliente_id, fecha_registro, correo_electronico |
| PK | <tabla>_id | | cliente_id, producto_id |
| FK | Igual que la PK referenciada | | cliente_id, categoria_id |
| Tabla puente | <tabla1>_<tabla2> | | alumno_curso, producto_provedor |

**Restricciones**

pk_cliente
fk_pedido_cliente
uq_cliente_correo_electronico
ck_producto_precio
df_ciente_activo

### DDL en SQL server Create, Alter y Drop para la creacion y modificacion de tablas

**Sintaxis de creacion de tablas**

```sql
    CREATE TABLE nombre_tabla
    (
        columna tipo_dato restricciones,
        columna tipo_dato restricciones
    )
```    

### Alter Table

Permite modificar una tabla existente 

Puede: 

- Agregar columnas
- Eliminar columnas
- Modificar columnas
- Agregar restricciones
- Eliminar restricciones

