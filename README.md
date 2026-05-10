# RentaHouse - Migración MySQL a MongoDB

## Descripción del Proyecto

Este proyecto corresponde a la migración de una base de datos relacional desarrollada en **MySQL** hacia un modelo documental utilizando **MongoDB**.

La empresa ficticia **Renta House** administra información relacionada con:

- Clientes
- Propietarios
- Empleados
- Propiedades
- Arriendos

El objetivo principal fue transformar un modelo basado en múltiples tablas relacionadas mediante claves foráneas, hacia un modelo documental más flexible y optimizado para consultas de negocio.

---

# Tecnologías Utilizadas

- MySQL
- MongoDB Compass
- JavaScript
- Node.js
- Visual Studio Code
- Git y GitHub

---

# Modelo Relacional (MySQL)

El sistema original fue construido utilizando un modelo relacional compuesto por **9 tablas**:

1. comuna
2. categoria_empleado
3. tipo_propiedad
4. estado_civil
5. propietario
6. cliente
7. empleado
8. propiedad
9. propiedad_arrendada

Estas tablas se relacionan mediante:

- PRIMARY KEY
- FOREIGN KEY
- JOINs

---

# Modelo Documental (MongoDB)

La migración hacia MongoDB permitió reorganizar la información en solamente **4 colecciones principales**:

1. clientes
2. empleados
3. propietarios
4. propiedades

En este modelo documental:

- La información relacionada se encuentra embebida dentro de documentos.
- Se reducen las operaciones JOIN.
- Las consultas son más simples y rápidas.
- La estructura es más flexible y escalable.

---

# Estructura del Proyecto

```plaintext
RentaHouse-MySQL-MongoDB
│
├── mongodb
│   ├── 01_importacion_json.js
│   ├── 02_consultas_json.js
│   ├── clientes.json
│   ├── empleados.json
│   ├── propiedades.json
│   └── propietarios.json
│
├── mysql
│   ├── 01_creacion_tablas.sql
│   ├── 02_insert_datos.sql
│   └── 03_consultas_negocio.sql
│
├── package-lock.json
├── package.json
└── README.md
