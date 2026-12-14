# Examen Tecnologías de Digitalización: convocatoria de abril 2025

Examen de la asignatura **Tecnologías de Digitalización (Cloud Computing)**. Consta de un cuestionario teórico y de una parte práctica en la que se despliega una aplicación Flask, que guarda frases en un bucket de Cloud Storage, en **Google Kubernetes Engine (GKE)** y en **App Engine**.

## Instrucciones Generales

* **Modalidad:** Individual.
* **Duración:** 2 horas.
* **Puntuación:** Teoría 4 puntos, práctica 6 puntos (reparto orientativo).
* **Entrega:** El repositorio con todos los cambios y capturas de pantalla de la consola web de Google Cloud, de GitHub Actions y del terminal.
* **Seguridad:** No subir al repositorio claves de service account ni ficheros de estado.
* **Al terminar:** Eliminar el balanceador, destruir la infraestructura y parar la versión de App Engine.

## Requisitos Previos

1.  Proyecto de Google Cloud `imat-td-2026-<TU_ID>`, con App Engine inicializado y su servicio `default` desplegado.
2.  Trabajar en la rama `simulacro` del **fork** del repositorio. El workflow debe lanzarse al hacer push a esa rama.
3.  No consultar otras ramas del repositorio.
4.  Las APIs, las service accounts y sus permisos forman parte del examen.

---

## Parte teórica (4 puntos)

Responder al cuestionario `exam_td_2025.md`.

---

## Parte práctica: Retos (Challenges)

### Challenge 1: Los cimientos (1 punto)
**Objetivo:** Crear la infraestructura con Terraform.
* **Tarea:** Completar `terraform/` y aplicarlo.
* **Ubicación:** región `us-central1`, zona `us-central1-c`, red `default`.
* **Clúster:** zonal, llamado `<tu-nombre>-cluster`.
* **Node pool:** 2 nodos `e2-small`.
* **Bucket:** `<tu-nombre>-bucket-examen-final`.
* **Variables:** los valores se indican como `default` en `variables.tf`.

### Challenge 2: Dos mejor que una (1 punto)
**Objetivo:** Desplegar la aplicación en GKE.
* **Tarea:** Completar `k8s/deployment.yaml`.
* **Nombre del recurso:** `exam2025`, con **2 réplicas**.
* **Imagen:** `exam2025`, en el registro `gcr.io` de tu proyecto, con `imagePullPolicy: Always`.
* **Configuración:** el nombre del bucket llega al contenedor en la variable de entorno `GCP_BUCKET_NAME`.

### Challenge 3: Hola Mundo (0,5 puntos)
**Objetivo:** Exponer la aplicación al mundo exterior.
* **Tarea:** Completar `k8s/service.yaml`.
* **Nombre del servicio:** `exam2025`, de tipo `LoadBalancer` en el **puerto 80**.

### Challenge 4: ¿Sigues vivo? (1 punto)
**Objetivo:** Que Kubernetes detecte si la aplicación deja de responder.
* **Tarea:** Configurar una `livenessProbe` HTTP sobre `/probe` cada 2 segundos.
* **Prueba de validación:** los Pods permanecen en `Running` sin reinicios.

### Challenge 5: Sin tocar la consola (1,5 puntos)
**Objetivo:** Automatizar el despliegue con GitHub Actions.
* **Secretos:** `GCP_PROJECT_ID`, `GCP_BUCKET_NAME`, `GCP_SA_KEY`, `GKE_CLUSTER` y `GKE_ZONE`.
* **Tarea 1:** Construir y subir la imagen con las etiquetas `$GITHUB_SHA` y `latest`.
* **Tarea 2:** Desplegar la aplicación en el clúster.
* **Prueba de validación:** guardar una frase desde el navegador y comprobar que aparece en el bucket.

### Challenge 6: Sin servidores (1 punto)
**Objetivo:** Desplegar la misma aplicación como PaaS.
* **Tarea:** Desplegar en App Engine desde el workflow.
* **Nombre del servicio:** `exam2025`, con clase de instancia `F1` y una versión vigente de Python.
* **Prueba de validación:** guardar una frase desde App Engine y comprobar que aparece en el mismo bucket.

---

## Estructura de entrega
- `/terraform`: Ficheros de infraestructura.
- `/k8s`: Manifiestos de Kubernetes.
- `/.github/workflows`: Workflow de despliegue.
- `/screenshots`: Capturas numeradas.
