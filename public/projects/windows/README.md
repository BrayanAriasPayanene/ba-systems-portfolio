# BA Windows Infrastructure
Laboratorio educativo local de administración de identidades y servicios de red. Abrir index.html con Live Server. No requiere dependencias, permisos administrativos, Hyper-V ni conexión a servidores. No usar datos reales ni contraseñas. Los registros se guardan en LocalStorage y pueden exportarse a JSON.

## Práctica
1. Crear OU Comercial y usuario demo.comercial.
2. Crear grupo GRP-COMERCIAL y asociar el usuario.
3. Vincular una GPO de bloqueo de pantalla a Comercial.
4. Crear registro DNS pc02.basystems.test con IP 192.168.10.101.
5. Registrar asignación DHCP de PC-02 a esa IP; probar una IP duplicada.
6. Registrar PC-02 como unido al dominio y crear carpeta con permisos de lectura para el grupo.
7. Deshabilitar y habilitar el usuario, registrar restablecimiento simulado.
8. Exportar JSON y tomar capturas con datos ficticios.

## Alcance
No implementa LDAP, Kerberos, DNS, DHCP, autenticación ni GPO reales. El modelo de grupos es simplificado y permite un usuario por registro de grupo. No valida permisos efectivos ni conexiones. Proyecto de aprendizaje asistido, no experiencia laboral de administración de servidores.
