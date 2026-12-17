
# Backend QA - Automatización de API con Karate DSL

## 1. Descripción del proyecto

Este proyecto tiene como objetivo realizar pruebas automatizadas de la API ServeRest, utilizando Karate DSL y Java.

Se verifican las operaciones principales para la gestión de usuarios, validando las respuestas del servicio y los códigos de estado HTTP.

## 2. Tecnologías utilizadas

- Java 25
- Maven
- Karate DSL 2.1.4
- JUnit 5
- IntelliJ IDEA

## 3. API utilizada

URL: https://serverest.dev

Recurso principal: `/usuarios`

## 4. Pruebas implementadas

Se desarrollaron pruebas para verificar las siguientes operaciones:

- GET: consultar la lista de usuarios.
- POST: registrar un nuevo usuario.
- GET por ID: consultar un usuario específico.
- PUT: actualizar los datos de un usuario.
- DELETE: eliminar un usuario.
- Validación de registro con correo duplicado.
- Validación de registro sin correo electrónico.
- Validación de estructura de datos mediante esquema JSON.

## 5. Estructura del proyecto

```text
BackendQA_Karate/
│
├── src/
│   └── test/
│       ├── java/
│       │   └── usuarios/
│       │       ├── usuarios.feature
│       │       ├── listar-usuarios.feature
│       │       └── UsuariosTest.java
│       │
│       └── resources/
│           └── usuario-schema.json
│
├── pom.xml
└── README.md
```

## 6. Ejecución de las pruebas

Para ejecutar las pruebas, abrir una terminal en la carpeta principal del proyecto y ejecutar:

```bash
mvn test
```

## 7. Resultados

La ejecución de las pruebas automatizadas finalizó correctamente mediante Maven.

Resultados obtenidos:

- Pruebas ejecutadas por Maven: 3
- Pruebas fallidas: 0
- Errores: 0
- Pruebas omitidas: 0
- Estado final: BUILD SUCCESS

Karate también genera reportes HTML que permiten revisar los resultados de los escenarios ejecutados.

## 8. Reportes

Karate genera reportes HTML después de ejecutar las pruebas.

Ubicación:

```text
target/karate-reports/karate-summary.html
```

## 9. Autor

Proyecto desarrollado como parte del reto técnico de Backend QA.
