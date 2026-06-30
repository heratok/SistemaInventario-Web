# SistemaInventario

Sistema de Gestión de Pedidos, Ventas e Inventario para una empresa comercial, desarrollado en **Java 17** con **Servlets + JSP + JDBC + MySQL** bajo arquitectura **MVC + DAO**.

Aplicación **web** lista para empaquetar como `WAR` y desplegar en **Apache Tomcat 10.x**, además de abrirse en **IntelliJ IDEA** o **NetBeans** con soporte Maven.

> Evidencia SENA: **GA7-220501096-AA2-EV02** — *Módulos de software codificados y probados.*

---

## Tecnologías

| Capa            | Tecnología |
|-----------------|------------|
| Lenguaje        | Java JDK 17 |
| Build           | Apache Maven 3.8+ |
| Servidor        | Apache Tomcat 10.x |
| Presentación    | JSP + JSTL + Bootstrap 5 |
| Controlador     | Jakarta Servlet 5.0 |
| Persistencia    | JDBC (`PreparedStatement` + `ResultSet`) + Try-with-resources |
| Base de datos   | MySQL 8.x |
| Arquitectura    | MVC + DAO + Interfaces (DIP, ISP, SRP) |
| Control de versiones | Git / GitHub |

---

## Arquitectura

El proyecto sigue el patrón **MVC** combinado con el patrón **DAO** y el principio de inversión de dependencias (DIP).

```
SistemaInventario/
├── pom.xml                          (WAR + Jakarta Servlet/JSP/JSTL + MySQL)
├── README.md
├── .gitignore
├── database/
│   └── inventario.sql               (Script de creación de BD)
└── src/main/
    ├── java/
    │   ├── conexion/                → ConexionBD (acceso JDBC a MySQL)
    │   ├── dao/                     → ProductoDAO (implementación JDBC)
    │   ├── interfaces/              → ProductoRepository (contrato)
    │   ├── modelo/                  → Producto (entidad)
    │   ├── servlets/                → ProductoServlet (controlador web MVC)
    │   ├── principal/               → Main (controlador de consola original)
    │   └── util/                    → Menu y ScannerUtil (vista consola)
    └── webapp/
        ├── index.jsp                (landing con cards)
        ├── productos.jsp            (listado + búsqueda + acciones)
        ├── registro.jsp             (formulario de alta)
        ├── editar.jsp               (formulario de edición)
        ├── error.jsp                (errores amigables)
        ├── navbar.jspf              (fragmento de navegación)
        ├── css/
        │   └── style.css
        └── WEB-INF/
            └── web.xml              (servlet-mapping, welcome-file, error-page)
```

### Capas y responsabilidades

| Capa        | Paquete / Carpeta  | Responsabilidad |
|-------------|--------------------|-----------------|
| Modelo      | `modelo`           | Entidades de dominio y reglas básicas. |
| Vista       | `webapp/*.jsp`     | JSPs + Bootstrap 5 + JSTL para presentación. |
| Controlador | `servlets`         | Servlet HTTP que recibe peticiones y delega al DAO. |
| Persistencia| `dao`              | Operaciones CRUD contra MySQL usando JDBC. |
| Conexión    | `conexion`         | Creación y cierre de conexiones JDBC. |
| Contratos   | `interfaces`       | Abstracciones (ISP, DIP). |

### Flujo de una petición web

```
Navegador  →  JSP (vista)
              ▲
              │ forward
              │
   ProductoServlet (controlador)  →  ProductoRepository (interfaz)
                                              ▲
                                              │ implementa
                                              │
                                       ProductoDAO (JDBC + MySQL)
```

El Servlet recibe GET/POST, valida entradas, invoca el DAO y reenvía a la JSP correspondiente. Los POST usan el patrón **Post-Redirect-Get** para evitar reenvío de formularios al refrescar.

---

## Requisitos previos

1. **Java JDK 17** instalado y `JAVA_HOME` configurado.
2. **Apache Maven 3.8+** instalado.
3. **Apache Tomcat 10.x** (10.0 o 10.1).
4. **MySQL 8.x** instalado y corriendo en el puerto `3306`.
5. **Git** instalado.
6. (Opcional) **IntelliJ IDEA** o **NetBeans**.

---

## 1. Configurar MySQL

### 1.1 Crear la base de datos

Abrir una consola de MySQL o usar un cliente gráfico (Workbench, DBeaver, HeidiSQL) y ejecutar:

```bash
mysql -u root -p < database/inventario.sql
```

Esto:

- Crea la base de datos `inventario`.
- Crea la tabla `producto` con `id_producto`, `nombre`, `descripcion`, `precio` y `stock`.
- Inserta 10 productos de prueba.

### 1.2 Verificar

```sql
USE inventario;
SELECT * FROM producto;
```

---

## 2. Configurar usuario y contraseña

La configuración de la conexión JDBC está centralizada en la clase:

```
src/main/java/conexion/ConexionBD.java
```

Modificar las constantes:

```java
private static final String HOST     = "localhost";
private static final int    PUERTO   = 3306;
private static final String BASE     = "inventario";
private static final String USUARIO  = "root";
private static final String PASSWORD = "";
```

> **Nota de seguridad:** en un proyecto real nunca se debe dejar la contraseña en el código fuente. Se recomienda moverla a una variable de entorno o archivo externo. Para fines académicos del SENA, se mantiene como constante modificable.

---

## 3. Importar el proyecto

### 3.1 IntelliJ IDEA

1. `File → Open →` seleccionar la carpeta `SistemaInventario`.
2. IntelliJ detectará automáticamente el `pom.xml`.
3. Esperar a que Maven descargue las dependencias.
4. Para ejecutar en Tomcat desde el IDE: `Run → Edit Configurations → + → Tomcat Server → Local`,
   seleccionar la instalación de Tomcat, y en la pestaña **Deployment** agregar el artefacto `SistemaInventario:war exploded`.

### 3.2 NetBeans

1. `File → Open Project →` seleccionar la carpeta `SistemaInventario`.
2. NetBeans detectará el proyecto Maven.
3. Click derecho sobre el proyecto → `Run` (si tiene Tomcat configurado en NetBeans) o `Build` para generar el WAR.

---

## 4. Compilar y empaquetar (WAR)

```bash
# Compilar
mvn clean compile

# Empaquetar WAR (queda en target/SistemaInventario.war)
mvn clean package

# Generar WAR sin ejecutar tests (más rápido)
mvn clean package -DskipTests
```

El archivo generado queda en `target/SistemaInventario.war`.

---

## 5. Desplegar en Apache Tomcat

### 5.1 Despliegue manual

1. Descargar Tomcat 10 desde [tomcat.apache.org](https://tomcat.apache.org/).
2. Descomprimir en una ruta sin espacios (ej. `C:\apache-tomcat-10.1.x`).
3. Copiar `target/SistemaInventario.war` a la carpeta `webapps/` de Tomcat.
4. Iniciar Tomcat:
   - **Windows:** `bin\startup.bat`
   - **Linux/Mac:** `./bin/startup.sh`
5. Abrir el navegador en: **http://localhost:8080/SistemaInventario/**

> Tomcat despliega automáticamente el WAR al iniciar. La primera vez puede tardar unos segundos.

### 5.2 Contexto de la aplicación

- **Contexto por defecto:** `/SistemaInventario` (definido en `pom.xml` con `<finalName>`).
- **Welcome file:** `index.jsp` (definido en `web.xml`).
- **URLs del Servlet:** `/SistemaInventario/productos` y `/SistemaInventario/ProductoServlet`.

### 5.3 Acciones disponibles

| URL                                                           | Método | Acción        |
|---------------------------------------------------------------|--------|---------------|
| `/SistemaInventario/`                                         | GET    | Página principal |
| `/SistemaInventario/productos?accion=listar`                  | GET    | Listar todos |
| `/SistemaInventario/productos?accion=registro`                | GET    | Mostrar formulario alta |
| `/SistemaInventario/productos?accion=registrar`               | POST   | Insertar producto |
| `/SistemaInventario/productos?accion=editar&id=X`             | GET    | Mostrar formulario edición |
| `/SistemaInventario/productos?accion=actualizar`              | POST   | Actualizar producto |
| `/SistemaInventario/productos?accion=eliminar&id=X`           | GET    | Mostrar confirmación (modal) |
| `/SistemaInventario/productos?accion=eliminar`                | POST   | Eliminar producto |
| `/SistemaInventario/productos?accion=buscar&q=texto`          | GET    | Buscar por nombre |

### 5.4 Detener Tomcat

- **Windows:** `bin\shutdown.bat` o cerrar la ventana.
- **Linux/Mac:** `./bin/shutdown.sh`

---

## 6. Compilar y ejecutar la versión de consola (opcional)

El proyecto también conserva la versión de consola original. Para usarla:

```bash
# Compilar
mvn clean compile

# Ejecutar (definido en pom.xml con exec-maven-plugin)
mvn exec:java

# O ejecutar directamente el main
mvn exec:java -Dexec.mainClass="principal.Main"
```

> **Nota:** la versión de consola requiere un `mainClass` configurado en el `pom.xml`. En esta versión **web** el entry point es el Servlet, no `main`.

---

## 7. Funcionalidades del sistema

### Vista web

| Funcionalidad | URL / Acción | Método HTTP |
|---------------|--------------|-------------|
| Registrar producto | `productos?accion=registro` → `?accion=registrar` | GET → POST |
| Listar productos   | `productos?accion=listar`   | GET |
| Buscar producto (por nombre) | `productos?accion=buscar&q=...` | GET |
| Editar producto    | `productos?accion=editar&id=X` → `?accion=actualizar` | GET → POST |
| Eliminar producto  | Modal de confirmación en `productos.jsp` → `?accion=eliminar` | POST |
| Mensajes flash     | Sesión HTTP (success / error) | — |
| Confirmación eliminar | Modal Bootstrap en `productos.jsp` | JS |

### Vista consola (versión anterior conservada)

| Opción | Acción |
|--------|--------|
| 1 | Inserta un producto nuevo en MySQL. |
| 2 | Lista todos los productos en una tabla formateada. |
| 3 | Busca un producto por su `id_producto`. |
| 4 | Búsqueda parcial por nombre (LIKE). |
| 5 | Modifica todos los campos de un producto existente. |
| 6 | Elimina un producto, pidiendo confirmación. |
| 7 | Ordena por nombre, precio o stock (ascendente / descendente). |
| 0 | Sale del sistema. |

---

## 8. Validaciones implementadas

- Nombre y descripción no pueden estar vacíos.
- Precio debe ser **mayor que cero**.
- Stock debe ser **mayor o igual a cero**.
- Longitud máxima: nombre 100 caracteres, descripción 255 caracteres.
- ID inexistente → mensaje amigable.
- Captura de excepciones SQL con mensajes claros al usuario.
- Confirmación obligatoria antes de eliminar un producto.
- Patrón Post-Redirect-Get en POST para evitar reenvío de formularios.

---

## 9. Estándares de codificación

- **Clases** en `PascalCase`.
- **Variables y métodos** en `camelCase`.
- **Paquetes** en minúsculas.
- **JavaDoc** en todas las clases y métodos públicos.
- **Principios SOLID** aplicados (SRP, ISP, DIP).
- **try-with-resources** en JDBC para cerrar `Connection`, `PreparedStatement` y `ResultSet`.
- **PreparedStatement** en todas las consultas (prevención de inyección SQL).
- **Sin TODOs**, sin métodos vacíos, sin imports innecesarios.

---

## 10. Inicializar Git y subir a GitHub

```bash
# Dentro de la carpeta SistemaInventario
git init
git add .
git commit -m "feat: modulo web con servlets, JSP, JDBC y MySQL"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/SistemaInventario.git
git push -u origin main
```

El proyecto ya incluye `.gitignore` configurado para ignorar:

- `target/`, `build/`, `bin/`, `out/`
- Archivos de IntelliJ (`.idea/`, `*.iml`)
- Archivos de NetBeans (`nbproject/`)
- Archivos de Eclipse (`.classpath`, `.project`)
- Archivos del sistema (`Thumbs.db`, `.DS_Store`)
- Logs y archivos temporales
- Archivos de credenciales (`.env`, `application.properties`)

---

## 11. Estructura completa del proyecto

```
SistemaInventario/
├── README.md
├── .gitignore
├── pom.xml
├── database/
│   └── inventario.sql
└── src/main/
    ├── java/
    │   ├── conexion/
    │   │   └── ConexionBD.java
    │   ├── dao/
    │   │   └── ProductoDAO.java
    │   ├── interfaces/
    │   │   └── ProductoRepository.java
    │   ├── modelo/
    │   │   └── Producto.java
    │   ├── principal/
    │   │   └── Main.java
    │   ├── servlets/
    │   │   └── ProductoServlet.java
    │   └── util/
    │       ├── Menu.java
    │       └── ScannerUtil.java
    └── webapp/
        ├── index.jsp
        ├── productos.jsp
        ├── registro.jsp
        ├── editar.jsp
        ├── error.jsp
        ├── navbar.jspf
        ├── css/
        │   └── style.css
        └── WEB-INF/
            └── web.xml
```

---

## 12. Autor

Proyecto académico desarrollado para el SENA — formación en **Java Full Stack**.

**Stack:** Java 17 · Maven · Jakarta Servlet 5 · JSP · JSTL · JDBC · MySQL · Bootstrap 5 · MVC · DAO
