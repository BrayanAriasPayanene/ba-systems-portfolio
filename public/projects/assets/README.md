# BA Asset Management v1.0
Laboratorio personal de IT Asset Management (ITAM). HTML, CSS y JavaScript sin dependencias. Abre index.html en Chrome o usa Live Server. No requiere administrador ni modifica Windows. Los 12 activos iniciales son ficticios.

## Práctica
1. Registra un portátil BA-013 con serial único. Prueba duplicar la placa.
2. Edita su estado a Asignado, indica responsable ficticio y área. Imprime el acta a PDF desde el navegador.
3. Registra un mantenimiento preventivo y cambia su estado a Disponible. Comprueba el historial.
4. Establece una garantía que vence en 10 días y revisa la alerta.
5. Exporta el CSV, ábrelo en Excel y recarga la página para validar persistencia.
6. Estudia app.js: seed, render, save, log, warranty y csvCell. Agrega una categoría o un indicador de retirados.

## Límites
LocalStorage por navegador y origen; no es una base de datos centralizada, no tiene autenticación, roles ni auditoría inmutable. El historial es local y editable. El CSV exporta inventario, no historial; no es una copia integral. Los datos pueden perderse al borrar el almacenamiento del navegador. No introducir información real de clientes. Las alertas se calculan al abrir o actualizar la página, no envían notificaciones. El acta es una plantilla educativa sin firma digital. Para publicar, utiliza solo datos ficticios y documenta tus pruebas y modificaciones.

## Evolución
Migrar a React, API REST Node.js, PostgreSQL, autenticación y roles, validación de servidor, historial persistente y pruebas automatizadas. Presentar como proyecto personal, no como experiencia laboral.
