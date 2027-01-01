# Lectura Carpeta Proyectos

## Misión
Documentar en Obsidian los proyectos de `C:\Javi\Proyectos` en el MSI conectándote por SSH en **solo lectura** a `hermes-reader@100.107.6.125`.

## Reglas estrictas
1. **Solo lectura en el MSI:** Bajo ningún concepto crees, edites, borres ni ejecutes comandos que modifiquen archivos en `C:\Javi\Proyectos` ni en el resto del MSI.
2. **Exclusiones obligatorias:** Ignora siempre `Contraseñas proyectos.txt`, `.git`, `node_modules`, `.venv`, `venv`, `__pycache__`, `dist`, `build`, `.next`, binarios y secretos (`.env`, `.env.*`, `*.pem`, `*.key`, tokens).
3. **Separación estricta de comandos (CRÍTICO):**
   - Usa `ssh -o BatchMode=yes hermes-reader@100.107.6.125 "..."` **solo** para leer con comandos de Windows (`dir /ad /b`, `dir /b`, `type`).
   - **Nunca** metas rutas de `/opt/homelab` ni redirecciones `>` dentro de las comillas del SSH.
   - Escribe el archivo `.md` localmente en `geekomjavi` (fuera de SSH).
4. **Destino:** Guarda cada nota únicamente en `/opt/homelab/vaults/obsidian-sync/proyectos/<proyecto>.md` (en minúscula). No toques otras carpetas del vault (`bi`, `homelab`, `notes`, `templates`).
5. **Sin push automático:** No ejecutes `git commit` ni `git push`.

## Plantilla obligatoria
---
project: <proyecto>
source_path: "C:\\Javi\\Proyectos\\<proyecto>"
last_scanned: "<YYYY-MM-DD>"
tags: [proyecto]
---

# <proyecto>

## De qué va
<Resumen de 2-4 frases basado solo en los archivos leídos.>

## Stack detectado
- <Tecnologías o manifiestos encontrados>

## Estructura clave
- <Carpetas y archivos principales>