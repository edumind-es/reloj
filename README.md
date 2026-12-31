# Reloj EDUmind

[![Reloj EDUmind. ¿Cuánto queda? Ya lo están viendo.](docs/capturas/portada.jpg)](https://reloj.edumind.es)

Temporizadores grandes para proyectar en clase, organizar grupos y estudiar por fases, de Infantil a FP.
Se abre en el navegador del ordenador, la tableta o el móvil. No pide cuenta ni tiene anuncios.

**[Abrir Reloj](https://reloj.edumind.es)** · [Tus datos](#dónde-están-los-datos) · [Escribir a Luis](mailto:contacto@edumind.es)

## Poner una cuenta atrás

![Se eligen cinco minutos, se pulsa Empezar y el disco se vacía hasta que se acaba el tiempo](docs/capturas/cuenta-atras.gif)

Eliges los minutos y pulsas «Empezar». El disco se vacía y cambia de color, aunque aún no sepan leer la hora.
En la imagen el tiempo va acelerado.

## Así es por dentro

| | |
|---|---|
| [![Disco verde con el tiempo que queda](docs/capturas/disco.png)](docs/capturas/disco.png)<br>**Disco**<br>El tiempo se ve como un trozo que se va gastando. | [![Semáforo en verde con la palabra Adelante](docs/capturas/semaforo.png)](docs/capturas/semaforo.png)<br>**Semáforo**<br>Colores y palabras, sin números. Pensado para Infantil. |
| [![Cuatro grupos con su estación y su tiempo](docs/capturas/grupos.png)](docs/capturas/grupos.png)<br>**Grupos**<br>De 2 a 8 grupos, con rotación por estaciones. | [![Intervalos de trabajo y descanso, ronda 1 de 8](docs/capturas/intervalos.png)](docs/capturas/intervalos.png)<br>**Intervalos**<br>Trabajo, descanso y rondas para Educación Física. |
| [![Plan de estudio en la fase de leer el tema](docs/capturas/estudio.png)](docs/capturas/estudio.png)<br>**Autogestión**<br>Estudiar por fases, con los descansos incluidos. | [![Cuenta atrás con números grandes para ESO](docs/capturas/digital.png)](docs/capturas/digital.png)<br>**Aspecto según la etapa**<br>Más serio en ESO, Bachillerato y FP. |

Los nombres y los datos de las capturas son inventados.

## Qué más hace

- **Avisa con sonidos suaves**, y con vibración si el aparato la tiene. Se pueden apagar.
- **No depende solo del color.** Cada grupo lleva también una letra y una forma, y hay modo de contraste alto.
- **Mide con cronómetro** y apunta las vueltas.
- **Pregunta cómo ha ido** al terminar un plan de estudio, y guarda un registro de las sesiones.
- **Funciona sin conexión** después de abrirla una vez, en gallego, castellano e inglés.

## Dónde están los datos

En tu aparato y en ningún otro sitio. No hay cuentas, y tus ajustes, planes y sesiones no se envían a nadie.

Eso tiene un riesgo: **si borras los datos del navegador o cambias de aparato, se pierden**. En «Ajustes» puedes guardarlos en un fichero y abrirlos en otro. En un ordenador compartido, quien lo use después puede verlos: para borrarlos, «Borrar todo».

Para los grupos no hacen falta nombres de alumnado: pon animales o colores.

## ¿Qué necesitas?

| Tu caso | Ve aquí |
|---|---|
| Quiero proyectar un tiempo ahora | [Ábrelo](https://reloj.edumind.es), entra en «Aula» y elige los minutos |
| Doy Infantil | Elige «Infantil» al entrar: se quitan los números |
| Hago estaciones o rincones | «Grupos», y después «Estaciones con rotación» |
| Doy Educación Física | «Aula», y después «Intervalos» |
| Es para que estudien en casa | «Autogestión». Funciona también en el móvil |
| Quiero que se vea desde el fondo | Pulsa la tecla F o el botón de modo pantalla |
| Algo falla o no se entiende | [Cuéntalo aquí](https://github.com/edumind-es/reloj/issues), sin datos de alumnado |

## ¿Puedo usarla en mi clase?

Sí. Es gratis y no tienes que pedir permiso. Úsala con tu alumnado y compártela con tu claustro y con quien quieras.

**¿Puedo adaptarla?** También. Si publicas tu versión, mantén la misma licencia libre y cita el original.

**¿Y el logo de EDUmind?** Déjalo tal cual. Puedes usar la app y compartirla gratis con su nombre y su logo, sin pedir permiso ni deber nada. Si la modificas y publicas tu versión, ponle [otro nombre y otro logo](TRADEMARKS.md), para que se sepa que es tuya. Si quieres vender algo con la marca EDUmind, escríbeme antes.

Reloj EDUmind es un proyecto personal, no un producto oficial de ninguna administración.

**EDUmind® · Luis Vilela Acuña**

<sub>[Software libre](LICENSE): AGPL-3.0 o posterior, o EUPL-1.2, a tu elección. EDUmind® es marca registrada; puedes compartir gratis la app original con su nombre y su logo.</sub>

<details>
<summary><b>Para quien programa</b></summary>

Web estática en módulos ES, sin dependencias ni compilación. Todo se guarda en `localStorage` y se puede exportar o importar como `.json`.

### Estilos según etapa y modo
| Estilo | Cuándo | Rasgos |
|---|---|---|
| `amistoso` | Infantil y Primaria | Atkinson Hyperlegible, formas redondas, palabras en vez de números en Infantil |
| `lamina` | ESO, Bachillerato y FP | EDUmind-Lámina: papel, Archivo + JetBrains Mono, franja de Los Cinco Mundos |
| `proyeccion` | Modo grupos | Fondo negro y colores Okabe-Ito sobre oscuro |
| `calma` | Autogestión | Tonos verdes tranquilos |

Todos tienen modo oscuro, contraste alto y movimiento reducido, y están en gallego, castellano e inglés.

### Estructura
```
public/       raíz que sirve nginx (lo único publicado)
  js/         módulos ES sin dependencias ni compilación
  css/        un único app.css con tokens por estilo
  sw.js       service worker (precarga y uso sin conexión)
test/         node --test (motor, saneado, textos, service worker y CSP)
deploy/       vhost nginx y cabeceras de seguridad
```

### Desarrollo
```bash
npm test
```
No hay paso de compilación: lo que hay en `public/` es lo que se publica.
**Al cambiar cualquier fichero publicado, sube `VERSION` en `public/sw.js`.** Si no, los navegadores siguen usando la copia en caché.

### Seguridad
- CSP `default-src 'none'`, sin `unsafe-inline`, con Trusted Types obligatorio (solo la política `reloj`, que únicamente admite `sw.js`).
- Nunca se usa `innerHTML`; todo texto entra con `textContent`. Las pruebas lo comprueban.
- Lo que se importa y lo que se lee de `localStorage` se sanea (tipos, rangos, longitudes y listas cerradas).
- nginx aplica denegación por defecto: solo sirve las rutas y extensiones de la app, y solo admite GET y HEAD.

### Documentos

| Documento | Para qué |
|---|---|
| [CONTRIBUTING.md](CONTRIBUTING.md) | Cómo colaborar |
| [DESPLIEGUE.md](docs/DESPLIEGUE.md) | Instalación en un servidor |
| [SECURITY.md](SECURITY.md) | Cómo avisar de un fallo de seguridad |
| [NOTICE](NOTICE) | Avisos y componentes de terceros. Las fuentes llevan licencia SIL OFL 1.1 |

</details>
