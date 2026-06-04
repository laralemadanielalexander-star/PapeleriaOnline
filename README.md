# 📚 Papelería Online - Proyecto Web Dinámico
**Universidad Politécnica Salesiana**  
Asignatura: Programación y Plataformas Web  
Docente: Ing. Patsy Malena Prieto, MSc.

---

## 🏗️ Estructura del Proyecto (Eclipse - Apache Tomcat 10.1)

```
PapeleriaOnline/
├── src/main/java/
│   └── com/papeleria/
│       ├── datos/        → Conexion.java
│       ├── negocio/      → EstadoCivil.java, Perfil.java
│       └── seguridad/    → Usuario.java (ingresarCliente, verificarLogin)
├── src/main/webapp/
│   ├── css/              → estilos.css (Práctica 02)
│   ├── iconos/           → facebook, instagram, tik-tok, linkedin, github
│   ├── imagenes/         → logo.png, imágenes de productos
│   ├── WEB-INF/
│   │   ├── lib/          → postgresql-42.6.0.jar ← COLOCAR AQUÍ
│   │   └── web.xml
│   ├── index.jsp         → HOME con Maps + Sketchfab AR + Mascota
│   ├── login.jsp         → Práctica 04: formulario login
│   ├── acceso.jsp        → Verifica credenciales en BD
│   ├── registro.jsp      → Práctica 04 + 07: formulario registro
│   ├── nuevoCliente.jsp  → Práctica 07: inserta en BD
│   ├── bienvenida.jsp    → Portal privado (requiere sesión)
│   ├── logout.jsp        → Cierra sesión
│   ├── productos.jsp     → Catálogo de productos
│   ├── servicios.jsp     → Servicios de la papelería
│   ├── contacto.jsp      → Formulario de contacto + mapa
│   ├── respuesta.jsp     → Respuesta formulario (Práctica 04)
│   └── mantenimiento.jsp → Página en construcción
└── database.sql          → Script SQL para PostgreSQL
```

---

## ⚙️ Configuración Paso a Paso

### 1. Base de Datos (PostgreSQL)
```sql
-- En pgAdmin o psql:
CREATE DATABASE papeleria_db;
-- Luego conectarse y ejecutar database.sql
```

### 2. Driver PostgreSQL
Descargar `postgresql-42.6.0.jar` desde:  
https://jdbc.postgresql.org/download/  
Colocarlo en: `src/main/webapp/WEB-INF/lib/`

### 3. Configurar conexión (si es necesario)
Editar `src/main/java/com/papeleria/datos/Conexion.java`:
```java
private final String URL = "jdbc:postgresql://localhost:5432/papeleria_db";
private final String USUARIO = "postgres";
private final String CLAVE = "tu_contraseña";
```

### 4. Importar en Eclipse
- File → Import → Existing Projects into Workspace
- Seleccionar la carpeta `PapeleriaOnline`
- Configurar Apache Tomcat 10.1

### 5. Google Maps API (Opcional - mejorar el mapa)
Obtener API Key en: https://console.cloud.google.com/
Reemplazar en `index.jsp` y `contacto.jsp`:
```
src="https://www.google.com/maps/embed/v1/place?key=TU_API_KEY&q=Quito,Ecuador"
```

---

## ✨ Funcionalidades Implementadas

| Característica | Archivo | Práctica |
|---|---|---|
| HTML5 + CSS3 + Flexbox | estilos.css | Práctica 02 |
| Google Maps embed | index.jsp, contacto.jsp | Práctica 02 |
| Sketchfab AR (3D) | index.jsp | Extra |
| Mascota Virtual (Papeli) | Todas las páginas | Extra |
| Formulario Login | login.jsp | Práctica 04 |
| Formulario Registro completo | registro.jsp | Práctica 04 |
| Validación email + clave ≥6 | registro.jsp | Práctica 07 |
| Detección provincia por cédula | registro.jsp | Práctica 04 |
| Cálculo de edad | registro.jsp | Práctica 04 |
| Conexión PostgreSQL | Conexion.java | Práctica 07 |
| Inserción en BD | Usuario.java | Práctica 07 |
| Login con BD | acceso.jsp | Práctica 07 |
| Sesiones JSP | bienvenida.jsp, logout.jsp | Extra |
| Facebook, Instagram, TikTok | Todas las páginas | Práctica 02 |
| LinkedIn, GitHub | Todas las páginas | Práctica 02 |
| Catálogo de productos | productos.jsp | Extra |
| Servicios | servicios.jsp | Extra |
| Contacto | contacto.jsp | Extra |

---

## 🎭 Mascota Virtual "Papeli" 📚
La mascota aparece en todas las páginas en la esquina inferior derecha.
- Haz clic en 📚 para ver mensajes contextuales
- Los mensajes cambian según la página
- Animación de rebote automática

## 🥽 Realidad Aumentada (Sketchfab)
En la página de inicio, sección "Vista 3D Interactiva":
- Visualización 3D de útiles escolares
- En móvil: usa el botón AR para ver en tu espacio real
- Modelo público de Sketchfab (sin costo)

---

*Papelería Online © 2026 - Programación y Plataformas Web*
