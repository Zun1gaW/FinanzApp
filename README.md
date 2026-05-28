# FinanzApp

![Java](https://img.shields.io/badge/Java-17-orange?style=for-the-badge\&logo=openjdk)
![Jakarta EE](https://img.shields.io/badge/Jakarta_EE-11-red?style=for-the-badge)
![MySQL](https://img.shields.io/badge/MySQL-Database-blue?style=for-the-badge\&logo=mysql)
![Maven](https://img.shields.io/badge/Maven-Build-C71A36?style=for-the-badge\&logo=apachemaven)
![Chart.js](https://img.shields.io/badge/Chart.js-Visualization-FF6384?style=for-the-badge\&logo=chartdotjs)
![Tomcat](https://img.shields.io/badge/Tomcat-10-yellow?style=for-the-badge\&logo=apachetomcat)
![Status](https://img.shields.io/badge/Status-En_Desarrollo-success?style=for-the-badge)

---

# Descripción

**FinanzApp** es una plataforma web educativa enfocada en la salud financiera personal.

Su propósito es ayudar a los usuarios a comprender cómo sus decisiones económicas afectan:

* sus ahorros,
* sus deudas,
* su puntaje crediticio,
* y su estabilidad financiera a largo plazo.

La aplicación combina:

* simuladores financieros,
* dashboards interactivos,
* análisis de datos,
* recomendaciones inteligentes,
* y contenido educativo.

Todo esto dentro de una experiencia moderna, visual e intuitiva.

---

# Características principales

## Autenticación y seguridad

* Registro de usuarios
* Inicio de sesión
* Manejo de sesiones
* Contraseñas encriptadas con BCrypt
* Sistema preparado para roles:

  * Usuario
  * Administrador (próximamente)

---

## Dashboard financiero

Visualización interactiva de:

* salud financiera,
* métricas económicas,
* hábitos financieros,
* y evolución del FinScore.

---

## Simulador de crédito

Permite:

* calcular cuotas mensuales,
* visualizar amortización,
* analizar intereses,
* y observar el impacto financiero del préstamo.

Incluye:

* gráficos dinámicos con Chart.js,
* interés compuesto,
* evolución de deuda,
* y análisis visual.

---

## Simulador de deudas

Ayuda a:

* analizar nivel de endeudamiento,
* comparar escenarios,
* identificar riesgos financieros,
* y visualizar carga económica mensual.

---

## Simulador de ahorros

Permite:

* proyectar crecimiento financiero,
* calcular interés compuesto,
* visualizar rendimiento de ahorro,
* y estimar crecimiento patrimonial.

---

## Simulador de presupuesto

Permite:

* distribuir ingresos,
* controlar gastos,
* analizar porcentajes financieros,
* y detectar excedentes o déficit.

---

## FinScore

Sistema de puntaje financiero educativo que:

* evalúa hábitos económicos,
* mide estabilidad financiera,
* y genera recomendaciones inteligentes.

---

## Blog financiero

Sección educativa enfocada en:

* finanzas personales,
* ahorro,
* inversiones,
* educación financiera,
* y buenas prácticas económicas.

---

# Tecnologías utilizadas

## Backend

* Java
* Jakarta EE 11
* JSP
* Servlets
* JPA
* JSF
* Maven

## Frontend

* HTML5
* CSS3
* JavaScript
* Chart.js

## Base de datos

* MySQL

## Servidor

* Apache Tomcat 10

---

# Arquitectura del proyecto

El proyecto sigue una arquitectura basada en:

* MVC (Model View Controller)
* DAO Pattern
* Service Layer
* Repository Pattern
* DTO Pattern

---

# Estructura del proyecto

```bash
src/
 ├── main/
 │   ├── java/
 │   │   └── com.finanzapp/
 │   │       ├── controller/
 │   │       ├── dto/
 │   │       ├── filter/
 │   │       ├── model/
 │   │       ├── repository/
 │   │       ├── service/
 │   │       └── util/
 │   │
 │   ├── resources/
 │   │   └── sql/
 │   │       └── finanzapp_db.sql
 │   │
 │   └── webapp/
 │       ├── css/
 │       ├── js/
 │       └── WEB-INF/
 │           └── views/
 │   │           ├── auth/
 │   │           ├── blog/
 │   │           ├── dashboard/
 │   │           ├── onboarding/
 │   │           ├── simuladores/
```

---

# Instalación y ejecución

## Requisitos

* Java 17+
* Maven
* MySQL
* Apache Tomcat 10

---

## 1. Clonar repositorio

```bash
git clone https://github.com/Zun1gaW/FinanzApp.git
```

---

## 2. Crear base de datos

Importar el script SQL ubicado en:

```bash
src/main/resources/sql
```

Base de datos:

```sql
finanzapp_db
```

---

## 3. Configurar credenciales

Modificar:

* `persistence.xml`
* o archivo de configuración de base de datos

con:

* usuario MySQL
* contraseña
* puerto

---

## 4. Compilar proyecto

```bash
mvn clean install
```

---

## 5. Ejecutar en Tomcat

Desplegar el archivo `.war` generado en:

```bash
target/
```

---

# Capturas

## Landing Page

<img width="1244" height="860" alt="image" src="https://github.com/user-attachments/assets/ae17f9cb-89f0-4f7b-9d4d-8d273202888e" />


## Dashboard

<img width="1508" height="900" alt="image" src="https://github.com/user-attachments/assets/db033c0c-6123-406d-8ce4-364d50ef2457" />


## Simuladores

<img width="1013" height="904" alt="image" src="https://github.com/user-attachments/assets/020b6245-316f-4e72-83b0-6b472c34a033" />


---

# Futuras mejoras

* ✅ Sistema de roles completo
* ✅ Panel administrador
* ✅ IA para recomendaciones financieras
* ✅ Historial financiero
* ✅ Modo oscuro avanzado
* ✅ Notificaciones inteligentes

---

# Objetivos del proyecto

Este proyecto fue desarrollado como:

* Proyecto universitario
* Proyecto de aprendizaje
* Proyecto de portafolio profesional

con el objetivo de fortalecer conocimientos en:

* desarrollo web Java,
* arquitectura empresarial,
* experiencia de usuario,
* análisis financiero,
* y visualización de datos.

---

# Autores

* Padilla Reátegui, Aarón Stephano
* Sánchez Mendoza, Ricardo André
* Zuñiga Arca, Wilver Emanuel
* Silva Ochoa, Segundo Fermin

---

# Licencia

Proyecto desarrollado con fines educativos y de aprendizaje.

---

# FinanzApp

> “La educación financiera no cambia solo números. Cambia decisiones, hábitos y futuros.”
