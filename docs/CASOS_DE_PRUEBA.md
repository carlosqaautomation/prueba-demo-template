# 📋 Documentación de Casos de Prueba — Petstore API

> **Proyecto:** template-karate-qa-team-v2  
> **Framework:** Karate DSL 1.3.1 + JUnit 5  
> **API bajo prueba:** [Petstore Swagger v2](https://petstore.swagger.io/v2)  
> **Fecha:** Marzo 2026  
> **Elaborado por:** QA Automation Senior

---

## 📑 Tabla de Contenidos

- [Resumen Ejecutivo](#-resumen-ejecutivo)
- [Estructura de Archivos Creados](#-estructura-de-archivos-creados)
- [Módulo PET](#-módulo-pet----petfeature)
- [Módulo STORE](#-módulo-store----storefeature)
- [Módulo USER](#-módulo-user----userfeature)
- [Recursos JSON](#-recursos-json)
- [Runners de Ejecución](#-runners-de-ejecución)
- [Comandos de Ejecución](#-comandos-de-ejecución)
- [Matriz de Cobertura](#-matriz-de-cobertura)
- [Notas Técnicas](#-notas-técnicas)

---

## 📊 Resumen Ejecutivo

| Módulo    | Feature                  | Positivos | Negativos | Total | Smoke |
|-----------|--------------------------|:---------:|:---------:|:-----:|:-----:|
| **Pet**   | `bdd/pet/pet.feature`    | 7         | 5         | **12**| 2     |
| **Store** | `bdd/store/store.feature`| 6         | 5         | **11**| 2     |
| **User**  | `bdd/user/user.feature`  | 8         | 5         | **13**| 3     |
| **Total** |                          | **21**    | **15**    | **36**| **7** |

---

## 📁 Estructura de Archivos Creados

```
src/test/java/
│
├── bdd/
│   ├── pet/
│   │   └── pet.feature                          ← 12 escenarios (Pet CRUD)
│   ├── store/
│   │   └── store.feature                        ← 11 escenarios (Store Orders)
│   └── user/
│       └── user.feature                         ← 13 escenarios (User CRUD)
│
├── resources/
│   └── json/
│       ├── pet/
│       │   ├── requestAddPet.json               ← Body: crear mascota
│       │   └── requestUpdatePet.json            ← Body: actualizar mascota
│       └── user/
│           ├── requestCreateUser.json           ← Body: crear usuario
│           └── requestUpdateUser.json           ← Body: actualizar usuario
│
└── bdd/
    ├── ConfigTest.java                          ← Runners paralelos por módulo
    └── TestRunner.java                          ← Runners individuales JUnit 5
```

---

## 🐾 Módulo PET — `pet.feature`

**Ruta:** `src/test/java/bdd/pet/pet.feature`  
**Endpoint base:** `{urlBase}/pet`  
**Descripción:** Cubre el ciclo de vida completo de una mascota: crear, actualizar, consultar por ID, consultar por estado y eliminar.

### 📌 Background

```gherkin
Background:
  * def schemasValidator = read('classpath:resources/json/product/schemas.json')
```

---

### ✅ Casos Positivos

---

#### CP01 — Agregar una nueva mascota exitosamente
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP01 @pet @positivo @smoke`               |
| **Método**    | `POST`                                      |
| **Endpoint**  | `/pet`                                      |
| **Body**      | `requestAddPet.json`                        |
| **Status**    | `200`                                       |
| **Validaciones** | `response.id`, `response.name`, `response.status` == valores del body |

**Body enviado (`requestAddPet.json`):**
```json
{
  "id": 100,
  "category": { "id": 1, "name": "Dogs" },
  "name": "doggie",
  "photoUrls": ["https://example.com/photo1.jpg"],
  "tags": [{ "id": 1, "name": "tag1" }],
  "status": "available"
}
```

---

#### CP02 — Actualizar una mascota existente exitosamente
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP02 @pet @positivo`                      |
| **Método**    | `PUT`                                       |
| **Endpoint**  | `/pet`                                      |
| **Body**      | `requestUpdatePet.json`                     |
| **Status**    | `200`                                       |
| **Validaciones** | `response.id`, `response.name` = `doggieUpdated`, `response.status` = `sold` |

**Body enviado (`requestUpdatePet.json`):**
```json
{
  "id": 100,
  "name": "doggieUpdated",
  "status": "sold"
}
```

---

#### CP03 — Buscar mascota por ID existente
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP03 @pet @positivo @smoke`               |
| **Método**    | `GET`                                       |
| **Endpoint**  | `/pet/100`                                  |
| **Status**    | `200`                                       |
| **Validaciones** | `response.id == 100`, `name` es `#string`, `status` es `#string` |

---

#### CP04 — Buscar mascotas por status `available`
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP04 @pet @positivo`                      |
| **Método**    | `GET`                                       |
| **Endpoint**  | `/pet/findByStatus?status=available`        |
| **Status**    | `200`                                       |
| **Validaciones** | Respuesta es `#array`, cada elemento tiene `status == 'available'` |

---

#### CP05 — Buscar mascotas por status `pending`
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP05 @pet @positivo`                      |
| **Método**    | `GET`                                       |
| **Endpoint**  | `/pet/findByStatus?status=pending`          |
| **Status**    | `200`                                       |
| **Validaciones** | Respuesta es `#array`, cada elemento tiene `status == 'pending'` |

---

#### CP06 — Buscar mascotas por status `sold`
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP06 @pet @positivo`                      |
| **Método**    | `GET`                                       |
| **Endpoint**  | `/pet/findByStatus?status=sold`             |
| **Status**    | `200`                                       |
| **Validaciones** | Respuesta es `#array`, cada elemento tiene `status == 'sold'` |

---

#### CP07 — Eliminar una mascota existente
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP07 @pet @positivo`                      |
| **Método**    | `POST` → `DELETE`                           |
| **Endpoint**  | `POST /pet` → `DELETE /pet/{id}`            |
| **Header**    | `api_key: special-key`                      |
| **Status**    | `200` (DELETE)                              |
| **Flujo**     | Crea la mascota → captura el `id` → la elimina |

---

### ❌ Casos Negativos

---

#### CP08 — Buscar mascota con ID inexistente
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP08 @pet @negativo`                      |
| **Método**    | `GET`                                       |
| **Endpoint**  | `/pet/999999999`                            |
| **Status esperado** | `404`                                |
| **Validaciones** | `response.message == 'Pet not found'`   |

---

#### CP09 — Buscar mascotas con status inválido
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP09 @pet @negativo`                      |
| **Método**    | `GET`                                       |
| **Endpoint**  | `/pet/findByStatus?status=invalidStatus`    |
| **Status esperado** | `200`                                |
| **Validaciones** | Respuesta es `#array` con `length == 0` |

---

#### CP10 — Agregar mascota con body vacío
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP10 @pet @negativo`                      |
| **Método**    | `POST`                                      |
| **Endpoint**  | `/pet`                                      |
| **Body**      | `{}`                                        |
| **Status esperado** | `405`                                |

---

#### CP11 — Actualizar mascota con ID inexistente
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP11 @pet @negativo`                      |
| **Método**    | `PUT`                                       |
| **Endpoint**  | `/pet`                                      |
| **Body**      | `{ "id": 999999999, "name": "ghost", ... }` |
| **Status esperado** | `404`                                |

---

#### CP12 — Eliminar mascota con ID inexistente
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP12 @pet @negativo`                      |
| **Método**    | `DELETE`                                    |
| **Endpoint**  | `/pet/999999999`                            |
| **Header**    | `api_key: special-key`                      |
| **Status esperado** | `404`                                |

---

## 🛒 Módulo STORE — `store.feature`

**Ruta:** `src/test/java/bdd/store/store.feature`  
**Endpoint base:** `{urlBase}/store`  
**Descripción:** Cubre la gestión de órdenes de compra y consulta de inventario en la tienda.

### 📌 Background

```gherkin
Background:
  * def schemasValidator = read('classpath:resources/json/product/schemas.json')
```

**Schema de validación (`schemaOrder`):**
```json
{
  "id": "#number",
  "petId": "#number",
  "quantity": "#number",
  "shipDate": "#string",
  "status": "#string",
  "complete": "#boolean"
}
```

---

### ✅ Casos Positivos

---

#### CP01 — Crear una orden de compra exitosamente
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP01 @store @positivo @smoke`             |
| **Método**    | `POST`                                      |
| **Endpoint**  | `/store/order`                              |
| **Body**      | `requestOrder.json`                         |
| **Status**    | `200`                                       |
| **Validaciones** | `petId`, `quantity`, `status`, `complete` == body + validación de esquema completo |

**Body enviado (`requestOrder.json`):**
```json
{
  "petId": 100,
  "quantity": 20,
  "shipDate": "2026-03-18T02:35:27.631Z",
  "status": "placed",
  "complete": true
}
```

---

#### CP02 — Consultar una orden por ID existente
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP02 @store @positivo @smoke`             |
| **Método**    | `POST` → `GET`                              |
| **Endpoint**  | `POST /store/order` → `GET /store/order/{id}` |
| **Status**    | `200`                                       |
| **Flujo**     | Crea la orden → captura el `id` → consulta por ese `id` |
| **Validaciones** | `response.id == orderId` + validación de esquema |

---

#### CP03 — Consultar inventario de la tienda
| Campo         | Detalle                                     |
|---------------|---------------------------------------------|
| **Tag**       | `@CP03 @store @positivo`                    |
| **Método**    | `GET`                                       |
| **Endpoint**  | `/store/inventory`                          |
| **Status**    | `200`                                       |
| **Validaciones** | `response == '#object'`, `response != null` |

---

#### CP04 — Crear orden con status `placed` y `complete: true`
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP04 @store @positivo`                     |
| **Método**    | `POST`                                       |
| **Endpoint**  | `/store/order`                               |
| **Status**    | `200`                                        |
| **Validaciones** | `response.status == 'placed'`, `response.complete == true`, validación de esquema |

---

#### CP05 — Crear orden con status `delivered`
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP05 @store @positivo`                     |
| **Método**    | `POST`                                       |
| **Endpoint**  | `/store/order`                               |
| **Status**    | `200`                                        |
| **Validaciones** | `response.petId == 300`, `response.quantity == 1`, validación de esquema |

---

#### CP06 — Eliminar una orden existente
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP06 @store @positivo`                     |
| **Método**    | `POST` → `DELETE`                            |
| **Endpoint**  | `POST /store/order` → `DELETE /store/order/{id}` |
| **Status**    | `200` (DELETE)                               |
| **Flujo**     | Crea la orden → captura el `id` → la elimina |

---

### ❌ Casos Negativos

---

#### CP07 — Consultar orden con ID inexistente
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP07 @store @negativo`                     |
| **Método**    | `GET`                                        |
| **Endpoint**  | `/store/order/999999999`                     |
| **Status esperado** | `404`                                 |
| **Validaciones** | `response.message == 'Order not found'`  |

---

#### CP08 — Consultar orden con ID no numérico
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP08 @store @negativo`                     |
| **Método**    | `GET`                                        |
| **Endpoint**  | `/store/order/abc`                           |
| **Status esperado** | `404`                                 |
| **Nota técnica** | La API lanza `NumberFormatException`. Se valida `response.message contains 'NumberFormatException'` |

---

#### CP09 — Eliminar orden con ID inexistente
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP09 @store @negativo`                     |
| **Método**    | `DELETE`                                     |
| **Endpoint**  | `/store/order/999999999`                     |
| **Status esperado** | `404`                                 |

---

#### CP10 — Crear orden con body vacío (API permisiva)
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP10 @store @negativo`                     |
| **Método**    | `POST`                                       |
| **Body**      | `{}`                                         |
| **Status esperado** | `200`                                 |
| **Nota técnica** | La API Petstore es permisiva y retorna 200 con valores por defecto: `petId=0`, `quantity=0`, `complete=false` |

---

#### CP11 — Crear orden con petId negativo (API permisiva)
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP11 @store @negativo`                     |
| **Método**    | `POST`                                       |
| **Body**      | `{ "petId": -1, ... }`                       |
| **Status esperado** | `200`                                 |
| **Nota técnica** | La API acepta petId negativo sin error. Se valida que `response.petId == -1` |

---

## 👤 Módulo USER — `user.feature`

**Ruta:** `src/test/java/bdd/user/user.feature`  
**Endpoint base:** `{urlBase}/user`  
**Descripción:** Cubre el ciclo completo de gestión de usuarios: creación individual, por array, por lista, consulta, actualización, login, logout y eliminación.

### 📌 Background

```gherkin
Background:
  * def schemasValidator = read('classpath:resources/json/product/schemas.json')
```

**Schema de validación (`schemaUser`):**
```json
{
  "id": "#number",
  "username": "#string",
  "firstName": "#string",
  "lastName": "#string",
  "email": "#string",
  "phone": "#string",
  "userStatus": "#number"
}
```

---

### ✅ Casos Positivos

---

#### CP01 — Crear un usuario exitosamente
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP01 @user @positivo @smoke`               |
| **Método**    | `POST`                                       |
| **Endpoint**  | `/user`                                      |
| **Body**      | `requestCreateUser.json`                     |
| **Status**    | `200`                                        |
| **Validaciones** | `response.code == 200`, `response.type == 'unknown'`, `response.message == '#string'` |

**Body enviado (`requestCreateUser.json`):**
```json
{
  "id": 5001,
  "username": "qauser2026",
  "firstName": "Carlos",
  "lastName": "Zambrano",
  "email": "carlos.zambrano@qateam.com",
  "password": "QAteam2026!",
  "phone": "+57300000001",
  "userStatus": 1
}
```

---

#### CP02 — Obtener un usuario por username existente
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP02 @user @positivo @smoke`               |
| **Método**    | `POST` → `GET`                               |
| **Endpoint**  | `POST /user` → `GET /user/{username}`        |
| **Status**    | `200`                                        |
| **Flujo**     | Crea el usuario → consulta por su `username` |
| **Validaciones** | `response.username`, `response.email`, validación de esquema completo |

---

#### CP03 — Actualizar un usuario existente
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP03 @user @positivo`                      |
| **Método**    | `POST` → `PUT`                               |
| **Endpoint**  | `POST /user` → `PUT /user/{username}`        |
| **Body**      | `requestUpdateUser.json`                     |
| **Status**    | `200` (PUT)                                  |
| **Validaciones** | `response.code == 200`                    |

**Body enviado (`requestUpdateUser.json`):**
```json
{
  "id": 5001,
  "username": "qauser2026",
  "firstName": "CarlosUpdated",
  "lastName": "ZambranoUpdated",
  "email": "carlos.updated@qateam.com",
  "password": "QAteam2026Updated!",
  "phone": "+57300000099",
  "userStatus": 1
}
```

---

#### CP04 — Login con credenciales válidas
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP04 @user @positivo @smoke`               |
| **Método**    | `GET`                                        |
| **Endpoint**  | `/user/login?username=qauser2026&password=QAteam2026!` |
| **Status**    | `200`                                        |
| **Validaciones** | `response.code == 200`, `response.message == '#string'`, header `X-Rate-Limit` presente |

---

#### CP05 — Logout de usuario autenticado
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP05 @user @positivo`                      |
| **Método**    | `GET`                                        |
| **Endpoint**  | `/user/logout`                               |
| **Status**    | `200`                                        |
| **Validaciones** | `response.code == 200`                    |

---

#### CP06 — Crear lista de usuarios con array (`createWithArray`)
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP06 @user @positivo`                      |
| **Método**    | `POST`                                       |
| **Endpoint**  | `/user/createWithArray`                      |
| **Body**      | Array de 2 usuarios inline                   |
| **Status**    | `200`                                        |
| **Validaciones** | `response.code == 200`                    |

---

#### CP07 — Crear lista de usuarios con lista (`createWithList`)
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP07 @user @positivo`                      |
| **Método**    | `POST`                                       |
| **Endpoint**  | `/user/createWithList`                       |
| **Body**      | Array de 1 usuario inline                    |
| **Status**    | `200`                                        |
| **Validaciones** | `response.code == 200`                    |

---

#### CP08 — Eliminar un usuario existente
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP08 @user @positivo`                      |
| **Método**    | `POST` → `DELETE`                            |
| **Endpoint**  | `POST /user` → `DELETE /user/{username}`     |
| **Status**    | `200` (DELETE)                               |
| **Flujo**     | Crea el usuario → lo elimina por `username`  |

---

### ❌ Casos Negativos

---

#### CP09 — Obtener usuario con username inexistente
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP09 @user @negativo`                      |
| **Método**    | `GET`                                        |
| **Endpoint**  | `/user/usuarioinexistente99999`              |
| **Status esperado** | `404`                                 |
| **Validaciones** | `response.message == 'User not found'`   |

---

#### CP10 — Login con contraseña incorrecta
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP10 @user @negativo`                      |
| **Método**    | `GET`                                        |
| **Endpoint**  | `/user/login?username=qauser2026&password=wrongpassword` |
| **Status esperado** | `400`                                 |

---

#### CP11 — Login sin enviar parámetros
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP11 @user @negativo`                      |
| **Método**    | `GET`                                        |
| **Endpoint**  | `/user/login` (sin query params)             |
| **Status esperado** | `400`                                 |

---

#### CP12 — Eliminar usuario inexistente
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP12 @user @negativo`                      |
| **Método**    | `DELETE`                                     |
| **Endpoint**  | `/user/usuarioinexistente99999`              |
| **Status esperado** | `404`                                 |

---

#### CP13 — Actualizar usuario con username inexistente
| Campo         | Detalle                                      |
|---------------|----------------------------------------------|
| **Tag**       | `@CP13 @user @negativo`                      |
| **Método**    | `PUT`                                        |
| **Endpoint**  | `/user/usuarioinexistente99999`              |
| **Status esperado** | `404`                                 |

---

## 📦 Recursos JSON

### Archivos de request por módulo

| Archivo                  | Módulo  | Método | Descripción                    |
|--------------------------|---------|--------|--------------------------------|
| `requestAddPet.json`     | Pet     | POST   | Crea mascota con status available |
| `requestUpdatePet.json`  | Pet     | PUT    | Actualiza mascota a status sold   |
| `requestOrder.json`      | Store   | POST   | Crea una orden con petId=100      |
| `requestCreateUser.json` | User    | POST   | Crea usuario `qauser2026`         |
| `requestUpdateUser.json` | User    | PUT    | Actualiza datos de `qauser2026`   |

### Schemas de validación (`schemas.json`)

| Schema               | Uso                                        |
|----------------------|--------------------------------------------|
| `schemaOrder`        | Valida estructura completa de una orden    |
| `schemaOrderOptional`| Valida orden con `shipDate` opcional       |
| `schemaPet`          | Valida estructura básica de una mascota    |
| `schemaUser`         | Valida estructura completa de un usuario   |

---

## ⚙️ Runners de Ejecución

### `ConfigTest.java` — Ejecución Paralela

| Método               | Módulo ejecutado     | Hilos |
|----------------------|----------------------|:-----:|
| `testParallelProduct`| `bdd/product`        | 2     |
| `testParallelPet`    | `bdd/pet`            | 2     |
| `testParallelStore`  | `bdd/store`          | 2     |
| `testParallelUser`   | `bdd/user`           | 2     |
| `testParallelAll`    | `bdd` (todo)         | 4     |

### `TestRunner.java` — Ejecución Individual

| Método               | Feature ejecutada                |
|----------------------|----------------------------------|
| `testLogin`          | `auth/loginAuth.feature`         |
| `testRegister`       | `auth/registerAuth.feature`      |
| `testProduct`        | `product/addProduct.feature`     |
| `testStore`          | `product/store.feature`          |
| `testPet`            | `pet/pet.feature`                |
| `testStoreModule`    | `store/store.feature`            |
| `testUser`           | `user/user.feature`              |

---

## ▶️ Comandos de Ejecución

```bash
# Ejecutar TODOS los módulos en paralelo (4 hilos)
mvn test -Dtest=ConfigTest#testParallelAll

# Ejecutar módulo Pet
mvn test -Dtest=ConfigTest#testParallelPet

# Ejecutar módulo Store
mvn test -Dtest=ConfigTest#testParallelStore

# Ejecutar módulo User
mvn test -Dtest=ConfigTest#testParallelUser

# Ejecutar sólo casos @smoke de todos los módulos
mvn test -Dkarate.options="--tags @smoke"

# Ejecutar sólo casos positivos
mvn test -Dkarate.options="--tags @positivo"

# Ejecutar sólo casos negativos
mvn test -Dkarate.options="--tags @negativo"

# Ejecutar un caso de prueba específico por ID
mvn test -Dkarate.options="--tags @CP01"

# Ejecutar un módulo completo por tag
mvn test -Dkarate.options="--tags @pet"
mvn test -Dkarate.options="--tags @store"
mvn test -Dkarate.options="--tags @user"

# Ejecutar con limpieza previa
mvn clean test -Dtest=ConfigTest#testParallelAll

# Ver reporte al finalizar (macOS)
open target/karate-reports/karate-summary.html
```

---

## 🗺️ Matriz de Cobertura

| ID    | Módulo  | Endpoint                      | Método   | Tipo      | Smoke |
|-------|---------|-------------------------------|----------|-----------|:-----:|
| CP01  | Pet     | `/pet`                        | POST     | Positivo  | ✅    |
| CP02  | Pet     | `/pet`                        | PUT      | Positivo  |       |
| CP03  | Pet     | `/pet/100`                    | GET      | Positivo  | ✅    |
| CP04  | Pet     | `/pet/findByStatus?available` | GET      | Positivo  |       |
| CP05  | Pet     | `/pet/findByStatus?pending`   | GET      | Positivo  |       |
| CP06  | Pet     | `/pet/findByStatus?sold`      | GET      | Positivo  |       |
| CP07  | Pet     | `/pet/{id}`                   | DELETE   | Positivo  |       |
| CP08  | Pet     | `/pet/999999999`              | GET      | Negativo  |       |
| CP09  | Pet     | `/pet/findByStatus?invalid`   | GET      | Negativo  |       |
| CP10  | Pet     | `/pet`                        | POST     | Negativo  |       |
| CP11  | Pet     | `/pet`                        | PUT      | Negativo  |       |
| CP12  | Pet     | `/pet/999999999`              | DELETE   | Negativo  |       |
| CP01  | Store   | `/store/order`                | POST     | Positivo  | ✅    |
| CP02  | Store   | `/store/order/{id}`           | GET      | Positivo  | ✅    |
| CP03  | Store   | `/store/inventory`            | GET      | Positivo  |       |
| CP04  | Store   | `/store/order`                | POST     | Positivo  |       |
| CP05  | Store   | `/store/order`                | POST     | Positivo  |       |
| CP06  | Store   | `/store/order/{id}`           | DELETE   | Positivo  |       |
| CP07  | Store   | `/store/order/999999999`      | GET      | Negativo  |       |
| CP08  | Store   | `/store/order/abc`            | GET      | Negativo  |       |
| CP09  | Store   | `/store/order/999999999`      | DELETE   | Negativo  |       |
| CP10  | Store   | `/store/order`                | POST     | Negativo  |       |
| CP11  | Store   | `/store/order`                | POST     | Negativo  |       |
| CP01  | User    | `/user`                       | POST     | Positivo  | ✅    |
| CP02  | User    | `/user/{username}`            | GET      | Positivo  | ✅    |
| CP03  | User    | `/user/{username}`            | PUT      | Positivo  |       |
| CP04  | User    | `/user/login`                 | GET      | Positivo  | ✅    |
| CP05  | User    | `/user/logout`                | GET      | Positivo  |       |
| CP06  | User    | `/user/createWithArray`       | POST     | Positivo  |       |
| CP07  | User    | `/user/createWithList`        | POST     | Positivo  |       |
| CP08  | User    | `/user/{username}`            | DELETE   | Positivo  |       |
| CP09  | User    | `/user/{username}`            | GET      | Negativo  |       |
| CP10  | User    | `/user/login`                 | GET      | Negativo  |       |
| CP11  | User    | `/user/login`                 | GET      | Negativo  |       |
| CP12  | User    | `/user/{username}`            | DELETE   | Negativo  |       |
| CP13  | User    | `/user/{username}`            | PUT      | Negativo  |       |

---

## 📝 Notas Técnicas

### Comportamiento real de la API Petstore

> La API pública de Petstore (`petstore.swagger.io/v2`) es una API de **demostración compartida**, lo que implica ciertos comportamientos atípicos:

| Situación | Comportamiento Observado |
|-----------|--------------------------|
| Body vacío en `POST /store/order` | Retorna `200` con valores por defecto (`petId=0`, `quantity=0`) |
| `petId` negativo en `POST /store/order` | Retorna `200` aceptando el valor sin validación |
| ID no numérico en `GET /store/order/abc` | Retorna `404` con mensaje de `NumberFormatException` |
| `GET /pet/findByStatus?status=invalidStatus` | Retorna `200` con array vacío en lugar de `400` |

### Patrones utilizados en los scripts

| Patrón | Descripción | Ejemplo |
|--------|-------------|---------|
| **Read JSON** | Lectura de body desde archivo externo | `read('classpath:resources/json/pet/requestAddPet.json')` |
| **Schema Validation** | Validación de contrato de respuesta | `match response == schemasValidator.schemaOrder` |
| **Dynamic Path** | Concatenación de ID dinámico en path | `path '/pet/' + petId` |
| **Encadenamiento de requests** | Crear recurso → capturar ID → usar en siguiente request | CP07 (Pet), CP02 (Store), CP08 (User) |
| **Header dinámico** | Envío de header en delete | `header api_key = 'special-key'` |
| **Type checking** | Validar tipo de dato sin valor exacto | `'#string'`, `'#number'`, `'#boolean'`, `'#array'`, `'#object'` |

---

*Documentación generada el 20 de Marzo de 2026 — QA Automation Senior*

