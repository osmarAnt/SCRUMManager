# Scrument

Scrument es una aplicación web para gestionar proyectos con **Scrum**. Permite crear proyectos, armar el equipo con sus roles (Scrum Master, Product Owner y Desarrolladores), llevar el Product Backlog, planear Sprints con Planning Poker, mover historias en un tablero Kanban, registrar horas y dar seguimiento con gráficas Burndown, entre otras cosas.

Proyecto escolar desarrollado por el equipo durante 6 Sprints.

---

## Integrantes

| Integrante | Rol en el equipo |
| --- | --- |
| Nino Alessandro | Scrum Master |
| César Rodrigo | Product Owner |
| Francisco | Desarrollador |
| Emanuel | Desarrollador |
| Jesús Alfredo | Desarrollador |
| Osmar Antonio | Desarrollador |

---

## Tecnologías

| Parte | Tecnología |
| --- | --- |
| Servidor | [Node.js](https://nodejs.org/) 18 o más reciente, con [Express 5](https://expressjs.com/) |
| Sesiones | express-session |
| Base de datos | [MySQL 8](https://dev.mysql.com/downloads/) con el paquete `mysql2` |
| Interfaz | HTML, CSS y JavaScript (sin frameworks) |
| Gráficas | SVG dibujado con JavaScript |
| Integración | API pública de GitHub (historial de commits) |
| Control de versiones | Git y GitHub |

---

## Funcionalidades

- **Usuarios y roles:** registro, inicio y cierre de sesión. El rol se define en cada proyecto: una persona puede ser Scrum Master en un proyecto y Desarrollador en otro.
- **Proyectos y equipos:** crear y eliminar proyectos, invitar integrantes con su rol y quitar integrantes.
- **Product Backlog:** historias de usuario con épica, prioridad, puntos, valor de negocio, criterios de aceptación e historial de cambios. Incluye un buscador.
- **Épicas:** el Scrum Master las crea con nombre y color.
- **Planning Poker:** votación con cartas, revelado de votos, nuevas rondas y horas estimadas por historia.
- **Sprints:** nombre, objetivo, fechas, capacidad del equipo, Sprint Backlog, Definition of Done y cierre de Sprint.
- **Tablero Kanban:** solo el desarrollador responsable puede mover su historia.
- **Tiempos:** registro de horas reales por historia.
- **Métricas:** Burndown por puntos y por horas (de cada Sprint y general), velocidad del equipo y panel de resumen del proyecto.
- **Comunicación:** avisos, foro, reuniones (Sprint Planning, Daily, Review y Retrospective) e impedimentos.
- **Revisión:** evidencias de las historias y aprobación del Product Owner.
- **Otros:** retrospectiva, reporte en PDF, integración con GitHub, capacitación por rol, modo oscuro y diseño para celular.

---

## Requisitos previos

Antes de instalar necesitas tener:

1. **Node.js 18 o más reciente.** Para revisarlo, abre una terminal y escribe `node -v`.
2. **MySQL Server 8** corriendo en el puerto por defecto (3306). Se recomienda instalar también **MySQL Workbench**.
3. **Git** (opcional, solo si vas a clonar el repositorio).

---

## Instalación

### 1. Descargar el proyecto

**Opción A: con Git**

```bash
git clone https://github.com/osmarAnt/SCRUMManager.git
```

```bash
cd SCRUMManager
```

**Opción B: sin Git**

1. Entra a https://github.com/osmarAnt/SCRUMManager
2. Haz clic en el botón verde **Code** y luego en **Download ZIP**.
3. Descomprime el archivo y abre una terminal dentro de la carpeta.

### 2. Instalar las dependencias

```bash
npm install
```

Esto descarga Express, express-session y mysql2 en la carpeta `node_modules`.

### 3. Crear la base de datos

El archivo `bd.sql` crea **todo** lo necesario:

- la base de datos `scrument`,
- el usuario de MySQL `userScrument` con contraseña `scrument123`,
- todas las tablas,
- datos de ejemplo para probar.

Hay que ejecutarlo con un usuario que tenga permisos de administrador (por ejemplo `root`).

**Con MySQL Workbench:**

1. Conéctate a tu servidor local con el usuario `root`.
2. Ve a **File → Open SQL Script** y abre `bd.sql`.
3. Ejecuta todo el script con el botón del rayo  (o `Ctrl + Shift + Enter`).

**Con la terminal:**

```bash
mysql -u root -p < bd.sql
```

> **Cuidado:** `bd.sql` borra y vuelve a crear las tablas. Si ya tenías la base de datos con información que quieres conservar, **no lo ejecutes**. Para solo actualizar una base de datos que ya tienes, ejecuta `migraciones/Sprint7_requisitos_finales.sql`, que agrega lo nuevo sin borrar nada y se puede correr varias veces.

### 4. (Opcional) Revisar la conexión

La conexión está en `src/base_de_datos/conexion.js`:

```js
host: 'localhost',
user: 'userScrument',
password: 'scrument123',
database: 'scrument'
```

Si usas otro usuario o contraseña de MySQL, cámbialos ahí.

### 5. Iniciar el servidor

```bash
npm start
```

Si la conexión a MySQL funciona, en la terminal aparece **`Si jaló`**.

### 6. Abrir la aplicación

Entra desde el navegador a:

**http://localhost:3000**

---

## Cuentas de prueba

`bd.sql` incluye estas cuentas, todas con la contraseña **`1234`**:

| Usuario | Nombre | En el proyecto de ejemplo ("Proyecto gestion de procesos") |
| --- | --- | --- |
| `nino` | Nino Alessandro | Scrum Master |
| `cesar` | Cesar Rodrigo | Product Owner |
| `emanuel` | Emanuel | Desarrollador |
| `jesus` | Jesus Alfredo | Desarrollador |
| `francisco` | Francisco | No es integrante (el Scrum Master lo puede invitar) |
| `osmar` | Osmar Antonio | No es integrante (el Scrum Master lo puede invitar) |

También puedes crear una cuenta nueva desde el enlace **Crear cuenta** en la pantalla de inicio de sesión.

---

## Cómo usarla rápido

1. **Scrum Master:** crea un proyecto, invita al equipo, crea las épicas y configura el Sprint (nombre, objetivo, fechas y capacidad).
2. **Product Owner:** registra las historias en el Backlog con su épica y sus criterios de aceptación.
3. **Scrum Master:** estima las historias en Planning Poker, las agrega al Sprint y asigna a cada desarrollador.
4. **Desarrollador:** mueve su historia en el Kanban, registra sus horas en Tiempos, marca los criterios y la Definition of Done y envía su historia a revisión.
5. **Product Owner:** revisa las evidencias y aprueba o rechaza la historia.
6. **Scrum Master:** cierra el Sprint y revisa el Burndown y la velocidad del equipo.

---

## Estructura del proyecto

```text
SCRUMManager/
├── app.js                  # Punto de entrada del servidor (puerto 3000)
├── bd.sql                  # Base de datos completa con datos de ejemplo
├── migraciones/            # Scripts para actualizar una base de datos existente
├── public/                 # Archivos del navegador
│   ├── css/                # Estilos
│   └── js/                 # Lógica de cada pestaña
├── src/
│   ├── base_de_datos/      # Conexión a MySQL
│   ├── controladores/      # Reglas y permisos de cada función
│   ├── dao/                # Consultas a la base de datos
│   ├── middlewares/        # Verificación de sesión
│   ├── rutas/              # Rutas de Express
│   └── utilidades/         # Funciones de apoyo (burndown, tiempos, etc.)
├── uploads/                # Evidencias que suben los desarrolladores
└── vistas/                 # Páginas HTML
```

---

## Actualizar a la última versión

Si ya tenías el proyecto descargado:

```bash
git pull
```

```bash
npm install
```

Después ejecuta `migraciones/Sprint7_requisitos_finales.sql` en MySQL, para agregar las tablas y columnas nuevas sin perder tus datos, y reinicia el servidor con `npm start`.

---

## Integración con GitHub (opcional)

En la pestaña **GitHub** de un proyecto, el Scrum Master puede vincular un repositorio, por ejemplo `osmarAnt/SCRUMManager`. Así se muestran los commits y la participación de cada integrante.

Funciona sin configuración con repositorios **públicos** (GitHub permite 60 consultas por hora). Para un repositorio privado, inicia el servidor con un token de GitHub de solo lectura en la variable `GITHUB_TOKEN`.

En PowerShell:

```powershell
$env:GITHUB_TOKEN="tu_token"; npm start
```

En Git Bash, Linux o Mac:

```bash
GITHUB_TOKEN=tu_token npm start
```

---

## Problemas comunes

| Problema | Solución |
| --- | --- |
| En la terminal sale `No jaló` | MySQL no está encendido, o no existe el usuario `userScrument`. Revisa que el servicio de MySQL esté corriendo y que hayas ejecutado `bd.sql`. |
| `ER_ACCESS_DENIED_ERROR` | El usuario o la contraseña de `src/base_de_datos/conexion.js` no coinciden con los de tu MySQL. |
| `Error: listen EADDRINUSE :::3000` | El puerto 3000 ya está ocupado, quizá por otro servidor que dejaste abierto. Ciérralo con `Ctrl + C` en su terminal y vuelve a ejecutar `npm start`. |
| Faltan pestañas nuevas o salen errores de tablas que no existen | Tu base de datos es de una versión anterior. Ejecuta `migraciones/Sprint7_requisitos_finales.sql`. |
| Hiciste cambios y no se ven | Reinicia el servidor (`Ctrl + C` y `npm start`) y recarga la página con `Ctrl + F5`. |
