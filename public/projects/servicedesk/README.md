# BA ServiceDesk v1.0
Proyecto personal de aprendizaje ITSM. Datos ficticios. HTML, CSS, JavaScript y localStorage. No requiere npm ni servidor backend. Abrir index.html o usar Live Server en VS Code. Para publicar en Vercel seleccionar Other, sin build command y raíz del proyecto.

## Práctica guiada
1. Abre app.js e identifica seed(), render(), save() y sla().
2. Crea un incidente de DNS de prioridad Alta, asígnalo y cambia su estado a Resuelto. Comprueba los indicadores.
3. Recarga la página y valida persistencia. Exporta CSV y verifica los registros.
4. Registra un activo ficticio y edítalo. Prueba búsqueda, filtros y eliminación.
5. Cambia las horas de SLA en el objeto hours y explica el resultado. SLA usa horas corridas desde creación, no horario laboral ni pausas. Al reabrir se conserva fecha inicial; cambiar prioridad recalcula el plazo.
6. Agrega una categoría nueva al arreglo categories y comprueba el gráfico.
7. Documenta capturas, pruebas, dificultades y tus propias mejoras en GitHub.

## Limitaciones
Prototipo local sin autenticación, backend, base de datos compartida, historial de cambios ni control de acceso. No introducir datos de clientes. Los indicadores se calculan sobre los registros actuales; eliminar un ticket lo quita del histórico. El CSV exporta todos los tickets. El SLA es ilustrativo. No es software de producción.

## Siguiente etapa
Migrar a React, crear API REST con Node/Express, persistir con PostgreSQL y añadir autenticación y pruebas. Solo incluir como proyecto personal realizado después de ejecutarlo, estudiarlo y documentar tus aportes.
