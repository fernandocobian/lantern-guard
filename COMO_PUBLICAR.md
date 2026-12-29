# Cómo publicar y mantener Lantern Guard

## Qué hay aquí

| Archivo | Contenido |
|---|---|
| `juego_1.zip`, `juego_2.zip` | Proyecto de Godot 4.4.1 en dos partes (código y arte; sonidos). `LEEME.txt` explica cada sistema |
| `servidor.zip` | Servidor (Node 22), página web y herramientas para construir |
| `Dockerfile`, `render.yaml` | Para desplegarlo en Render |

Para actualizar el juego, sube todo lo demás primero y `juego_1.zip` de último: al llegar ese archivo se publica la versión sola.

## Publicar una versión (y que todos se actualicen)

Se publica sola al subir `juego_1.zip`. Si hace falta a mano, en GitHub: **Actions > Publicar versión > Run workflow**, sin escribir nada.
En unos minutos aparece en *Releases* con `LanternGuard_Windows.zip`.

Quien tenga el juego verá el aviso en el menú la próxima vez que lo abra: descarga unos 18 MB, comprueba la huella, se reinicia y conserva su progreso. Si la versión nueva no arranca dos veces seguidas, vuelve sola a la anterior.

- La copia que se reparte tiene que salir de *Releases*: ahí se graba de qué repositorio se actualiza.
- Servidor y juego hablan el mismo protocolo: publica la versión y deja que Render despliegue el mismo commit.

## Ponerlo online en Render

1. En [Render](https://dashboard.render.com): **New > Blueprint** y elige este repositorio. `render.yaml` ya lo configura todo.
2. Al terminar, abre la dirección `https://….onrender.com`: se juega ahí mismo. En el .exe, esa dirección se escribe en *Play online*.
3. Cada `git push` a `main` vuelve a desplegar.

**Plan gratis:** sirve para enseñarlo. Se duerme tras 15 minutos sin nadie, tarda cerca de un minuto en despertar y **borra cuentas y progreso** cada vez que se reinicia, porque no tiene disco.
**Para jugar en serio:** en `render.yaml` cambia el plan a `0.5c-512mb` y quita los `#` del bloque `disk`. Es de pago; mira el precio en Render antes.

Al desplegar se cortan las partidas en curso.

## Probarlo en tu PC

Descomprime los tres `.zip` en la misma carpeta y, con Node.js 22:

```
node herramientas/construir.mjs
cd servidor && npm ci && npm start        # http://localhost:8080
```

