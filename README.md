# Vitácora

Aplicación web personal para reunir en un solo lugar finanzas, entrenamiento, salud, hábitos, tareas, ocio y diario.

El nombre une «vida» y «bitácora». La idea es anotar poco y a menudo, y poder cruzar datos de distintas áreas: por ejemplo, si entreno menos cuando duermo mal.

> **Estado:** en fase inicial. La base del proyecto está creada y el primer módulo será Finanzas.

## Módulos previstos

| Módulo | Para qué sirve |
| --- | --- |
| Finanzas | Movimientos, presupuestos, suscripciones y metas de ahorro |
| Entrenamiento | Rutinas, sesiones, récords y progreso |
| Salud | Sueño, peso, agua y ánimo |
| Hábitos | Seguimiento semanal, rachas y mapa de calor anual |
| Tareas y metas | Pendientes del día y objetivos a largo plazo |
| Ocio | Libros, películas, series y juegos |
| Diario | Una entrada corta al día |

Además, tendrá una pantalla **Hoy**, un **registro rápido**, un **resumen semanal** y **cruces** entre módulos.

## Tecnologías

- **Interfaz:** React, TypeScript, Vite y Tailwind CSS
- **Rutas:** React Router
- **Datos del servidor:** TanStack Query
- **Gráficos:** Recharts
- **Backend:** Supabase (PostgreSQL y autenticación), pendiente de configurar

## Puesta en marcha

Necesitas npm y Node.js 22.22 o superior de la rama 22, o bien Node.js 24 o posterior.

Desde la carpeta del proyecto:

```bash
npm install
npm run dev
```

La app se abre en <http://localhost:5173>.

## Comandos

| Comando | Qué hace |
| --- | --- |
| `npm run dev` | Arranca el servidor de desarrollo |
| `npm run build` | Comprueba los tipos y genera la versión de producción en `dist` |
| `npm run preview` | Sirve en local la versión de producción ya generada |
| `npm run lint` | Revisa el código con ESLint |

## Plan de entregas

- [ ] **1. Finanzas:** cuenta, navegación, aspecto base y Finanzas
- [ ] **2. Entrenamiento:** rutinas, sesiones y progreso
- [ ] **3. Hoy:** pantalla Hoy y registro rápido
- [ ] **4. Constancia:** hábitos y resumen semanal
- [ ] **5. Salud y tareas:** salud, tareas, metas, búsqueda y cruces
- [ ] **6. Cierre:** ocio, diario, ajustes y revisión final

## Documentación

- [Especificaciones funcionales](./Vitacora-Especificaciones.pdf): requisitos, reglas, maquetas y criterios de aceptación.
- [Tablero de Jira](https://vitacora.atlassian.net/jira/software/projects/SCRUM/boards/1): trabajo pendiente y en curso. Requiere acceso.

Cada requisito tiene una referencia, como `FIN-01`, que se usa igual en las especificaciones y en Jira.
