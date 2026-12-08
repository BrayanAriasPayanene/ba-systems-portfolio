# BA Cloud AWS — v1.0
Laboratorio educativo local de fundamentos AWS. Abrir index.html en Chrome o con Live Server de VS Code. No requiere npm, cuenta AWS, tarjeta, API, ni permisos administrativos. No es una consola AWS real.

## Práctica
1. Crear EC2 en subred privada y detenerla; observar costo ficticio.
2. Crear un bucket S3 privado y una identidad IAM de lectura.
3. En VPC, crear una regla SSH (22) desde Internet, observar alerta y eliminar la regla.
4. Crear RDS PostgreSQL y revisar CloudWatch (métricas sintéticas).
5. Exportar JSON, recargar y comprobar persistencia; marcar tareas completadas.

## Conceptos
EC2: cómputo; S3: objetos, no un disco; IAM: permisos de mínimo privilegio; VPC: red lógica; RDS: base administrada; CloudWatch: observabilidad. La topología es conceptual. No se simulan paquetes, credenciales, políticas IAM reales, disponibilidad múltiple ni precios reales. La estimación usa 730 horas y tarifas inventadas. Los datos se guardan en LocalStorage del navegador; no introducir datos sensibles. Si el navegador restringe almacenamiento en file://, usar Live Server. El botón Restablecer elimina solo los registros del laboratorio tras confirmación.

## Código
index.html: diseño y estructura; app.js: estado, renderizado, CRUD, estimación, exportación y checklist. Para publicar, usar un sitio estático sin configuración de compilación. Documentar tus propias pruebas antes de incorporarlo al portafolio como proyecto educativo.
