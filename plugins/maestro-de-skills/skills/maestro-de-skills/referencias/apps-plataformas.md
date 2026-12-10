# Apps, conectores y plataformas

**Apps y automatización**: correo → Gmail; agenda → Calendar; archivos → Drive; tareas periódicas o recordatorios → tareas programadas (nunca cron local); apps de escritorio → `computer-use`; sitios con sesión → navegador preferido (`built-in-browser` o `chrome-browser`); preferencia duradera → `task-observer:learn`; Obsidian → `obsidian-sync`; crear o mejorar skills → `skill-creator` y propose_skills.

**Plataformas**: Vercel → `vercel:*` (deploy, env, status, ai-sdk, ai-gateway, workflow, functions, storage, firewall…), conector Vercel (`mcp__Vercel__*`: deployments, logs, dominios, flags, sandbox) y agentes `vercel:ai-architect`, `vercel:deployment-expert`, `vercel:performance-optimizer`; Linear (`mcp__Linear__*`) → issues, proyectos, ciclos, documentos (antes de crear un issue, buscar duplicados); Unity → `unity:*` (elegir por tarea: ui, physics, urp, audio, multiplayer, cli…); Telegram → `telegram:configure`, `telegram:access`; documentación de librerías → Context7.

**Conectores y herramientas directas** (la mayoría son diferidas: cárgalas con ToolSearch en una sola llamada antes de usarlas): Gmail, Google Calendar, Google Drive, Canva, HyperFrames, Graphify, Context7, Linear, Vercel, Gumroad (confirmar antes de publicar o despublicar productos), Claude_Docs, claude-artifacts, navegadores (`Claude_Browser`, `claude-in-chrome`), Playwright, computer use, puente de dispositivo (`device_bash`, `device_stage_files`, `device_list_dir`), tareas programadas (`mcp__claude-code-remote__*`). Si una herramienta no aparece, búscala con ToolSearch/SearchSkills antes de decir que no existe.

**WhatsApp (Kapso)**: no instalado a propósito. Cuando haya un proyecto concreto que conectar, instalar `gokapso/agent-skills` (skills) y configurar la API key de Kapso que el usuario cree; pasar por `auditor` (webhooks firmados, datos personales, costes de Meta).

