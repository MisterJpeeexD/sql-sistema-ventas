# Sistema de Control de Ventas - Challenge SQL

## 1. Descripción del Proyecto
Este proyecto consiste en el diseño e implementación de una base de datos relacional para un **Sistema de Control de Ventas**. 

### ¿Qué problema resuelve?
El sistema resuelve la fragmentación y el desorden de la información comercial en pequeños negocios. Permite centralizar el catálogo de productos, gestionar el registro de clientes, registrar el histórico de ventas y desglosar el detalle de cada transacción (cantidades y precios). Con esto, el negocio puede auditar su stock, conocer el comportamiento de compra de sus clientes y generar reportes analíticos esenciales para la toma de decisiones.

---

## 2. Tecnologías Utilizadas
* **PostgreSQL**: Motor de base de datos relacional utilizado para la gestión, almacenamiento y ejecución de restricciones avanzadas de integridad.
* **SQL (Structured Query Language)**: Lenguaje estándar empleado para la definición de datos (DDL), manipulación de datos (DML) y generación de reportes complejos mediante consultas estructuradas.

---

## 3. Instrucciones de Uso
Para desplegar y probar la base de datos de forma correcta en tu cliente SQL (como DBeaver o pgAdmin), sigue estrictamente este orden de ejecución:

1.  **Crear la Base de Datos**: Crea una base de datos limpia (por ejemplo, llamada `sistema_ventas`) y asegúrate de que tu editor SQL esté conectado a ella de forma activa.
2.  **Ejecutar `schema.sql`**: Corre este archivo primero. Contiene las instrucciones `CREATE TABLE` que definen la estructura del sistema, sus claves primarias, foráneas y restricciones del negocio.
3.  **Ejecutar `seed.sql`**: Corre este archivo en segundo lugar. Se encarga de poblar las tablas vacías con datos de prueba iniciales (clientes, productos y transacciones reales) restableciendo de forma segura los contadores de identidad.
4.  **Ejecutar `report.sql`**: Ejecuta este archivo al final. Contiene las 26 consultas de análisis solicitadas, listas para retornar los resultados en la grilla de datos junto a 3 mas en caso de uso de producto más caro, cliente con más ventas y fecha con más ventas.

**Advertencia**: Asegurate de correr los scripts .sql en el entorno correspondiente

---

## 4. Diagrama ER en Mermaid

A continuación se presenta el modelo lógico relacional que define las conexiones e integridad de la base de datos:

```mermaid
erDiagram
    DETALLE_VENTA {
        int id_detalle PK
        int id_venta FK
        int id_producto FK
        int cantidad
    }

    VENTAS {
        int id_venta PK
        date fecha
        int id_cliente FK
    }

    PRODUCTOS {
        int id_producto PK
        string nombre
        int precio
    }

    CLIENTES {
        int id_cliente PK
        string nombre
        string email
    }

    CLIENTES ||--o{ VENTAS : realiza
    VENTAS ||--|{ DETALLE_VENTA : contiene
    PRODUCTOS ||--|{ DETALLE_VENTA : "se registra en"