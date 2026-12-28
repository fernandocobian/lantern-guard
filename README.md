![Lantern Guard](marca/tarjeta.jpg)

# Lantern Guard

Juego táctico visto desde arriba. La **Lantern Guard** protege al Presidente; la **Ashen Court** viene a llevárselo.
6 contra 6 online con rangos, y rondas, Conquista, misiones y campaña contra bots. Windows y navegador. El juego está en inglés.

| | |
|---|---|
| ![Hospital](marca/capturas/hospital.jpg) | ![Hackeo](marca/capturas/hack.jpg) |
| ![Mapas](marca/capturas/maps.jpg) | ![Marcador](marca/capturas/scoreboard.jpg) |

## Qué hay aquí

| Carpeta | Contenido |
|---|---|
| `juego/` | Proyecto de Godot 4.4.1. `LEEME.txt` explica cada sistema |
| `servidor/` | Cuentas, matchmaking, partidas y la página web (Node 22). Detalles en `servidor/LEEME.md` |
| `herramientas/` | Construir, poner versión e icono |
| `marca/` | Icono, tarjeta social y capturas |

## Subirlo a GitHub

1. Crea en GitHub un repositorio **público** y vacío llamado `lantern-guard`. Tiene que ser público para que el juego pueda descargar sus actualizaciones.
2. En esta carpeta:

```
git remote add origin https://github.com/TU-USUARIO/lantern-guard.git
git push -u origin main
```

3. En la portada del repositorio: *Settings > General > Social preview* y sube `marca/tarjeta.jpg`.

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

```
node herramientas/construir.mjs
cd servidor && npm ci && npm start        # http://localhost:8080
npm test                                  # pruebas del servidor
```

## Licencias

Ver `LICENCIAS.md`. El código y el arte del juego no llevan licencia abierta: que el repositorio sea público permite verlo, no reutilizarlo.
