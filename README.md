![Lantern Guard](tarjeta.jpg)

# Lantern Guard

Juego táctico visto desde arriba. La **Lantern Guard** protege al Presidente; la **Ashen Court** viene a llevárselo.
6 contra 6 online con rangos, y rondas, Conquista, misiones y campaña contra bots. Windows y navegador. El juego está en inglés.

| | |
|---|---|
| ![Hospital](captura_hospital.jpg) | ![Hackeo](captura_hack.jpg) |
| ![Mapas](captura_maps.jpg) | ![Marcador](captura_scoreboard.jpg) |

## Qué hay aquí

| Archivo | Contenido |
|---|---|
| `juego.zip` | Proyecto de Godot 4.4.1. `LEEME.txt` explica cada sistema |
| `servidor.zip` | Servidor (Node 22), página web y herramientas para construir |
| `Dockerfile`, `render.yaml` | Para desplegarlo en Render |

Para actualizar el juego, sube el `juego.zip` nuevo encima del anterior y publica una versión.

## Publicar una versión (y que todos se actualicen)

En GitHub: **Actions > Publicar versión > Run workflow**, escribe el número (`1.0.0` la primera vez, luego `1.1.0`, `1.2.0`…) y listo.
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

Descomprime los dos `.zip` en la misma carpeta y, con Node.js 22:

```
node herramientas/construir.mjs
cd servidor && npm ci && npm start        # http://localhost:8080
```

## Licencias

Ver `LICENCIAS.md`. El código y el arte del juego no llevan licencia abierta: que el repositorio sea público permite verlo, no reutilizarlo.
