# BA Cloud Azure — laboratorio educativo
Abre index.html en Live Server (recomendado) o Chrome. No requiere npm ni credenciales. Los datos se guardan localmente si el navegador lo permite. Exporta JSON antes de borrar datos.

## Práctica
1. Crea un grupo y una red con CIDR de ejemplo 10.20.0.0/16 y subred 10.20.1.0/24.
2. Crea una VM Linux B1s en ese grupo/red. Consulta costos y edita su estado a Desasignada: el costo de disco permanece.
3. Crea almacenamiento privado, una identidad Reader y una base SQL con acceso público deshabilitado.
4. Revisa el dashboard: la regla ssh-demo permite SSH desde cualquier IPv4. Edítala a un origen restringido o Deny y comprueba la alerta.
5. Consulta Monitor y exporta JSON. Documenta capturas propias y limitaciones.

## Límites
CRUD local, roles y reglas ilustrativos, no autenticación, no Azure API, no validación de CIDR, no tráfico real, métricas sintéticas y tarifas inventadas. No es experiencia operativa real con Azure. Usa solo datos ficticios. La práctica no modifica Windows ni la red física.
