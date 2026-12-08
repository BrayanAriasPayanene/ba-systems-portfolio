# BA Systems 3.0 — Engineering Portfolio

Portafolio de Brayan David Arias Payanene. Incluye siete proyectos personales con asistencia de IA, capturas reales y seis demos web locales. Los laboratorios AWS, Azure, redes y Windows Server son simulaciones educativas. Diagnostico.ps1 se ejecuta únicamente en Windows local; revisar antes de ejecutar. No publicar informes con datos privados.

## Ejecutar
```powershell
npm.cmd install
npm.cmd run dev
```
## Compilar
```powershell
npm.cmd run build
npm.cmd run preview
```
## Publicar
Crear un repositorio nuevo en GitHub, subir el contenido de esta carpeta (no node_modules). Importarlo en Vercel con preset Vite, build `npm run build`, salida `dist`. Las demos se incluyen en `public/projects`. Probar cada enlace y el PDF en la URL pública.

## CV
La copia pública conserva la URL del portafolio anterior hasta que se confirme la URL definitiva. Sustituir el PDF `public/cv-brayan-arias.pdf` con la versión actualizada y volver a desplegar. No publicar datos de referencias de terceros.

No contiene credenciales ni recursos cloud reales. Usar datos ficticios en todas las demos.

## Audio opcional (3.1)
Descarga la pista Abstract Technology de penguinmusic desde https://pixabay.com/music/corporate-abstract-technology-210999/ y guarda el MP3 como `public/audio/abstract-technology.mp3`. El reproductor inicia pausado, con volumen al 15 %, repetición y controles de volumen. No se incluye el MP3. Revisa las condiciones de Pixabay antes de publicar o redistribuir el archivo; si es necesario, conserva el audio fuera del repositorio público.
