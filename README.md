# 🥋 Template Karate QA Team v2

> Framework de automatización de pruebas API construido con **Karate DSL** + **JUnit 5** + **Maven**, orientado a equipos QA que practican metodología BDD.

---

## 📋 Tabla de Contenidos

- [Descripción General](#-descripción-general)
- [Tecnologías y Versiones](#-tecnologías-y-versiones)
- [Prerrequisitos](#-prerrequisitos)
- [Instalación](#-instalación)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [Configuración](#-configuración)
- [Ejecución de Pruebas](#-ejecución-de-pruebas)
- [Módulos y Features](#-módulos-y-features)
- [Recursos Compartidos](#-recursos-compartidos)
- [Reportes](#-reportes)
- [Convenciones y Buenas Prácticas](#-convenciones-y-buenas-prácticas)

---

## 📌 Descripción General

Este proyecto es un **template base** para equipos de QA Automation que necesiten automatizar pruebas sobre APIs REST utilizando el framework **Karate DSL**. Está diseñado para ser extendido y adaptado a cualquier proyecto real.

Cubre los siguientes casos de uso:

| Capacidad                         | Descripción                                              |
|-----------------------------------|----------------------------------------------------------|
| 🔗 Pruebas de API REST            | GET, POST, PUT, DELETE con validaciones completas        |
| 📐 Validación de Esquemas JSON    | Verificación de contratos de respuesta                   |
| 🔐 Autenticación                  | Basic Auth generado dinámicamente con JavaScript         |
| 🗄️ Validación contra Base de Datos| Integración con H2 in-memory vía clase Java `DbUtils`    |
| 📂 Data-Driven Testing            | Lectura de datos desde archivos JSON y CSV               |
| ♻️ Reutilización de lógica        | Funciones JS y clases Java personalizadas                |
| ⚡ Ejecución en Paralelo          | Soporte nativo con `Runner.path().parallel(N)`           |

---

## 🛠️ Tecnologías y Versiones

| Tecnología         | Versión     | Rol                                    |
|--------------------|-------------|----------------------------------------|
| Java               | 1.8+        | Lenguaje base del proyecto             |
| Maven              | 3.6+        | Gestión de dependencias y build        |
| Karate DSL         | 1.3.1       | Framework principal de pruebas API     |
| JUnit 5            | (incluido)  | Motor de ejecución de tests            |
| H2 Database        | 2.2.224     | Base de datos en memoria para pruebas  |
| Logback            | (incluido)  | Logging de ejecución                   |

---

## ✅ Prerrequisitos

Antes de clonar y ejecutar el proyecto, asegúrate de tener instalado:

| Herramienta | Versión Mínima | Verificación              |
|-------------|----------------|---------------------------|
| Java JDK    | 8              | `java -version`           |
| Maven       | 3.6.x          | `mvn -version`            |
| Git         | 2.x            | `git --version`           |

> **Recomendado:** Usar IntelliJ IDEA como IDE, ya que el proyecto incluye configuración `.idea` compatible.

---

## 🚀 Instalación

### 1. Clonar el repositorio

```bash
git clone <URL_DEL_REPOSITORIO>
cd template-karate-qa-team-v2
```

### 2. Instalar dependencias

```bash
mvn clean install -DskipTests
```

### 3. Verificar dependencias descargadas

```bash
mvn dependency:tree
```

> Las dependencias principales (`karate-junit5` y `h2`) se descargarán automáticamente desde Maven Central.

---

## 📁 Estructura del Proyecto

```
template-karate-qa-team-v2/
│
├── pom.xml                                         # Configuración Maven (dependencias y plugins)
│
└── src/
    └── test/
        └── java/
            │
            ├── karate-config.js                    # Configuración global: variables de entorno y URLs base
            ├── logback-test.xml                    # Configuración de logging (consola + archivo)
            │
            ├── bdd/                                # 📦 Módulo principal BDD
            │   ├── ConfigTest.java                 # Runner paralelo (ejecuta módulo product en paralelo)
            │   ├── TestRunner.java                 # Runner individual por feature (JUnit 5)
            │   │
            │   ├── auth/                           # 🔐 Módulo de autenticación
            │   │   ├── loginAuth.feature           # Casos de prueba de Login
            │   │   └── registerAuth.feature        # Casos de prueba de Registro
            │   │
            │   └── product/                        # 🛒 Módulo de productos y órdenes
            │       ├── addProduct.feature          # CP07: DocString | JS Auth | Integración Java
            │       └── store.feature               # CP01: Crear Orden | CP02-03: Validación BD
            │
            └── resources/                          # 📂 Recursos compartidos reutilizables
                │
                ├── csv/
                │   └── auth/
                │       └── dataLogin.csv           # Dataset para pruebas data-driven de login
                │
                ├── java/
                │   └── commom/
                │       └── Prueba.java             # Clase Java auxiliar: retorna ID dinámico de post
                │
                ├── js/
                │   └── commom/
                │       └── practica.js             # Función JS: genera header Basic Auth en Base64
                │
                ├── json/
                │   ├── auth/
                │   │   └── bodyLogin.json          # Body de request para pruebas de posts/login
                │   └── product/
                │       ├── requestOrder.json       # Body de request para crear una orden en Petstore
                │       ├── schema.json             # Esquema individual de validación de Order
                │       └── schemas.json            # Esquemas múltiples: schemaOrder + schemaUser
                │
                └── utils/
                    └── DbUtils.java                # Utilidad Java: conexión y consultas a BD H2
```

---

## ⚙️ Configuración

### `karate-config.js`

Archivo de configuración global que se ejecuta antes de cada escenario. Define variables disponibles en **todos** los features.

```javascript
function fn() {
  var env = karate.env; // variable de entorno activa

  var config = {
    env: env,
    urlBase: 'https://petstore.swagger.io/v2'   // URL base de la API bajo prueba
  }

  return config;
}
```

| Variable   | Valor por defecto                     | Uso                              |
|------------|---------------------------------------|----------------------------------|
| `env`      | `null` (o el valor de `-Dkarate.env`) | Identificador del entorno activo |
| `urlBase`  | `https://petstore.swagger.io/v2`      | URL base usada en los features   |

### Cambiar de entorno en tiempo de ejecución

```bash
# Apuntar a otro entorno
mvn test -Dkarate.env=staging
```

Para manejar múltiples entornos, extiende el `karate-config.js`:

```javascript
function fn() {
  var env = karate.env || 'dev';

  var urls = {
    dev:     'https://petstore.swagger.io/v2',
    staging: 'https://staging.api.com/v2',
    prod:    'https://api.com/v2'
  };

  return { env: env, urlBase: urls[env] };
}
```

---

## ▶️ Ejecución de Pruebas

### Ejecutar TODOS los tests

```bash
mvn test
```

### Ejecutar un feature específico por tag

```bash
mvn test -Dkarate.options="--tags @CP07"
```

### Ejecutar el módulo `product` en paralelo (2 hilos)

```bash
mvn test -Dtest=ConfigTest
```

### Ejecutar un runner individual

```bash
mvn test -Dtest=TestRunner
```

### Ejecutar con un entorno específico

```bash
mvn test -Dkarate.env=staging
```

### Ejecutar limpiando caché y recompilando

```bash
mvn clean test
```

### Combinación completa (entorno + tag + limpieza)

```bash
mvn clean test -Dkarate.env=dev -Dkarate.options="--tags @CP01"
```

---

## 🧪 Módulos y Features

### 🔐 `bdd/auth/`

| Feature            | Estado   | Descripción                        |
|--------------------|----------|------------------------------------|
| `loginAuth.feature`    | 🔲 Vacío | Casos de prueba para login         |
| `registerAuth.feature` | 🔲 Vacío | Casos de prueba para registro      |

---

### 🛒 `bdd/product/addProduct.feature`

Demuestra tres formas avanzadas de uso en Karate:

| Escenario    | Tag   | Técnica usada                          | Endpoint                              |
|--------------|-------|----------------------------------------|---------------------------------------|
| Escenario 1  | `@CP07` | Lectura de body desde JSON externo   | `POST /posts` (jsonplaceholder)       |
| Escenario 2  | —     | Header Basic Auth generado con JS      | `POST /posts` (jsonplaceholder)       |
| Escenario 3  | —     | Integración con clase Java `Prueba.java` | `GET /posts/{id}` (jsonplaceholder) |

---

### 🛍️ `bdd/product/store.feature`

Pruebas sobre la API Petstore con validación de base de datos:

| Escenario | ID    | Descripción                                                  |
|-----------|-------|--------------------------------------------------------------|
| CP01      | Orden | `POST /store/order` + validación de esquema JSON             |
| CP02      | BD    | Conexión directa a H2 y consulta de usuario                  |
| CP03      | BD+API | `GET /user/{username}` + comparación con resultado de BD    |

---

## 📦 Recursos Compartidos

### 🔧 `DbUtils.java` — Integración con Base de Datos

Clase utilitaria para conectarse a la base de datos H2 en memoria y ejecutar consultas SQL desde los features de Karate.

```java
// Uso desde un feature .feature
* def db = Java.type('resources.utils.DbUtils')
* def resultado = db.getUserName('carlos')
* print resultado
```

**Método disponible:**

| Método                          | Parámetro  | Retorno  | Descripción                         |
|---------------------------------|------------|----------|-------------------------------------|
| `getUserName(String username)`  | `username` | `String` | Simula consulta SELECT en H2 in-memory |

**Cadena de conexión:** `jdbc:h2:mem:testdb` (usuario: `sa`, password: vacío)

---

### 🔑 `practica.js` — Generador de Basic Auth

Función JavaScript que recibe credenciales y devuelve el header `Authorization` en formato Base64.

```javascript
// Uso desde un feature .feature
And header Authorization = call read('classpath:resources/js/commom/practica.js') {"username": "admin", "password": "123456"}
```

---

### ☕ `Prueba.java` — Clase Java auxiliar

Clase de demostración para mostrar la integración de Java dentro de Karate.

```gherkin
# Uso desde un feature .feature
* def javaPosts = Java.type('resources.java.commom.Prueba')
* def id = javaPosts.idPosts()
```

---

### 📄 Archivos JSON

| Archivo               | Ruta                                 | Descripción                              |
|-----------------------|--------------------------------------|------------------------------------------|
| `bodyLogin.json`      | `resources/json/auth/`               | Body para peticiones POST de prueba      |
| `requestOrder.json`   | `resources/json/product/`            | Body para crear una orden en Petstore    |
| `schema.json`         | `resources/json/product/`            | Esquema de validación de Order (simple)  |
| `schemas.json`        | `resources/json/product/`            | Esquemas múltiples: `schemaOrder` y `schemaUser` |

---

## 📊 Reportes

Los reportes se generan automáticamente en `target/karate-reports/` al finalizar cada ejecución.

```
target/
└── karate-reports/
    ├── karate-summary.html        ← 📊 Reporte principal (abrir en navegador)
    ├── karate-timeline.html       ← ⏱️ Línea de tiempo de ejecución
    ├── karate-tags.html           ← 🏷️ Resumen por tags
    └── *.html                     ← Reporte detallado por feature
```

### Abrir el reporte HTML

```bash
open target/karate-reports/karate-summary.html
```

> En Windows: `start target\karate-reports\karate-summary.html`
> En Linux: `xdg-open target/karate-reports/karate-summary.html`

### Logging

El archivo de log se genera en `target/karate.log`. La configuración de Logback está en `logback-test.xml`:

- **Nivel DEBUG** para `com.intuit` (Karate internals)
- **Nivel INFO** para el resto de la aplicación
- Salida simultánea a **consola** y **archivo**

---

## 📐 Convenciones y Buenas Prácticas

### Nomenclatura de archivos

| Tipo          | Convención               | Ejemplo                    |
|---------------|--------------------------|----------------------------|
| Features      | `camelCase.feature`      | `addProduct.feature`       |
| JSON bodies   | `camelCase.json`         | `requestOrder.json`        |
| JSON schemas  | `schema(s).json`         | `schemas.json`             |
| Clases Java   | `PascalCase.java`        | `DbUtils.java`             |
| Scripts JS    | `camelCase.js`           | `practica.js`              |
| CSV datasets  | `data<Módulo>.csv`       | `dataLogin.csv`            |

### Etiquetado de escenarios

```gherkin
@CP01 @smoke @regresion
Scenario: Descripción clara del caso de prueba
```

| Tag           | Uso                                         |
|---------------|---------------------------------------------|
| `@CPxx`       | Identificador único de caso de prueba        |
| `@smoke`      | Pruebas de humo (ejecución rápida)           |
| `@regresion`  | Suite completa de regresión                  |
| `@ignore`     | Escenario excluido temporalmente             |

### Runners disponibles

| Clase           | Tipo        | Descripción                                         |
|-----------------|-------------|-----------------------------------------------------|
| `ConfigTest`    | Paralelo    | Ejecuta todo `bdd/product` con 2 hilos              |
| `TestRunner`    | Individual  | Ejecuta features de forma unitaria por método       |

---

## 👥 Equipo

| Rol                  | Responsabilidad                                |
|----------------------|------------------------------------------------|
| QA Automation Senior | Arquitectura del framework y estándares        |
| QA Automation        | Implementación de nuevos features y escenarios |

---

## 📅 Información del Proyecto

| Campo       | Valor                          |
|-------------|--------------------------------|
| GroupId     | `com.qateam`                   |
| ArtifactId  | `template-karate-qa-team`      |
| Versión     | `1.0-SNAPSHOT`                 |
| Fecha       | Marzo 2026                     |

---

> 💡 **Tip:** Para agregar un nuevo módulo, crea una carpeta en `bdd/`, agrega tus `.feature` files y registra el runner correspondiente en `TestRunner.java` o crea un nuevo `ConfigTest` para ejecución paralela.

