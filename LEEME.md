# Subir proyecto-1b a GitHub tarea por tarea

## Antes de empezar
1. Instala Git (en Windows, usa **Git Bash** para correr el script).
2. Configura tu nombre y correo (el correo de tu cuenta de GitHub):
   ```
   git config --global user.name "Luis Garcia Serrano"
   git config --global user.email "tu-correo@ejemplo.com"
   ```
3. En GitHub crea un repositorio **publico** vacio llamado `proyecto-1b` (sin README).
4. Asegurate de poder subir por HTTPS (GitHub te pedira iniciar sesion o usar un token la primera vez).

## Uso
Abre una terminal en esta carpeta y ejecuta:

```
./subir.sh inicio
./subir.sh T01
```

El script sube **una rama con un commit** y te muestra el enlace para abrir el Pull Request. Entonces:

1. Abre el Pull Request (el titulo ya viene indicado, con el ID de la tarea).
2. Pide la revision a otra persona; cuando este lista, integra el PR en GitHub.
3. Ejecuta la siguiente tarea: `./subir.sh T02`, y asi hasta `T16`.

El script revisa que las tareas de las que depende ya esten integradas en `main`, como pide la guia. Orden: T01, T02, T03, T04, T05, T06, T07, T08, T09, T10, T11, T12, T13, T14, T15, T16 (T06 a T11 pueden ir en paralelo con T03 a T05 si lo prefieres).

## Antes de ciertas tareas
- **T14:** copia tu `presentacion.pdf` (y el editable, si existe) a `final/presentacion/` antes de correr el script.
- **T16:** completa `final/docs/revision-final.md` antes de correr el script.
- **Pagina personal:** cuando la tengas, edita `index.html` en una rama aparte (ver abajo).

## Despues de cada integracion
Copia el enlace del PR en `TAREAS.md` y cambia el estado a "Integrada". Hazlo en una rama (por ejemplo `seguimiento/t03`) con su propio PR, como pide la guia.

## GitHub Pages (despues de integrar T13)
Settings → Pages → Deploy from a branch → `main` / `(root)` → Save.
Tu web: https://260110794-ai.github.io/proyecto-1b/
