# BA System Diagnostics
Proyecto educativo de auditoria local para Windows. No requiere administrador ni instala dependencias. Consulta CIM y escribe un nuevo informe HTML en esta carpeta. No modifica configuraciones.

## Ejecucion
Descomprime, abre la carpeta en VS Code, revisa Diagnostico.ps1 y ejecuta `powershell.exe -NoProfile -File .\Diagnostico.ps1`. Si la politica bloquea el script, no cambies la politica del equipo: puedes abrir el archivo, revisar el codigo y pegarlo en una consola PowerShell de confianza (para esa modalidad sustituye `$PSScriptRoot` por `(Get-Location).Path` en la linea de salida). 

## Practica
Compara RAM y CPU con Administrador de tareas, valida espacio libre con Explorador, interpreta DHCP y DNS con ipconfig /all. Agrega una alerta de espacio libre inferior al 15% como ejercicio. No publiques informes reales: contienen IP y detalles del equipo. El porcentaje de bateria es carga, no salud; no se diagnostica SMART ni rendimiento historico.

## Pruebas pendientes
Ejecutar en Windows real, validar clases CIM y ausencia de bateria en escritorio. No es una herramienta certificada ni reemplaza un diagnostico especializado.
