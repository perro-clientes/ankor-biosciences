# Ankor Biosciences — Sitio nuevo y plataforma de COAs

Paso a paso de lo que hicimos y de cómo funciona, para la presentación al cliente.
Cada bloque es una slide sugerida; las imágenes están en [`capturas/`](capturas/).

---

## 1. El objetivo

Dos cosas en un solo proyecto:

1. **Un sitio nuevo** para ankor-bio.com, con la marca de Ankor y un diseño moderno.
2. **Una plataforma propia para los COAs** (certificados de análisis), para que Ankor cree lotes,
   genere los QR y publique los PDFs **sin depender de nadie**.

Y una regla que no se negocia: **todo QR que ya está impreso en el packaging tiene que seguir
funcionando, para siempre.**

---

## 2. Qué hicimos, en orden

| Etapa                      | Resultado                                                                  |
| -------------------------- | -------------------------------------------------------------------------- |
| Rescate del sitio anterior | Los 12 PDFs de los QR impresos, guardados y verificados archivo por archivo |
| Sitio nuevo                | Home, contacto, páginas legales, versión mobile                            |
| Migración de los QR        | Las 12 URLs viejas responden igual que antes, desde la plataforma nueva    |
| Plataforma de COAs         | Acceso por usuario, lotes, QR, editor de COA, versiones                    |

---

## 3. El sitio nuevo

Diseño con la identidad de Ankor (colores, tipografías y logo), contenido del sitio anterior
reorganizado en secciones, y formulario de contacto que llega por email.

![Home](capturas/01-sitio-home.png)

Secciones de la home: _About us_, _Product pipeline_, _Advocates community_,
_Business development_, _Export opportunities_, _Investors_ y _Contact_.

| | |
| --- | --- |
| ![About](capturas/02-sitio-about.png) | ![Productos](capturas/03-sitio-productos.png) |
| ![Business development](capturas/04-sitio-business.png) | ![Contacto en la home](capturas/05-sitio-contacto-home.png) |

**Contacto** con formulario (llega por email al equipo) y **páginas legales** migradas del
sitio anterior, con índice.

| | |
| --- | --- |
| ![Contacto](capturas/06-sitio-contacto.png) | ![Legales](capturas/07-sitio-legal.png) |

Funciona en celulares:

![Mobile](capturas/08-sitio-mobile.png)

---

## 4. Los QR que ya están impresos siguen funcionando

- Rescatamos los **12 PDFs** que hoy abren los QR del packaging (desde 2019 hasta el Lote XI).
- Cada uno se sirve en **la misma dirección exacta** que antes
  (`ankor-bio.com/private-info/…`), con **el mismo archivo, byte por byte**.
- Lo verificamos automáticamente: **12 de 12 idénticos**. Esa verificación se vuelve a correr
  antes de cada cambio y antes de mover el dominio.
- Nadie puede borrar ni renombrar esos documentos: la base de datos lo impide.

---

## 5. La plataforma: acceso

Solo entra quien un administrador invitó. Cada persona elige su contraseña desde el email de
invitación y puede recuperarla si la olvida.

![Login](capturas/20-panel-login.png)

**Dos roles:**

- **Editor:** crea lotes, carga y publica COAs.
- **Administrador:** además invita personas y gestiona sus accesos.

![Usuarios](capturas/30-panel-usuarios.png)

Cada persona ve sus datos y cambia su contraseña desde **Perfil**.

![Perfil](capturas/31-panel-perfil.png)

---

## 6. Dashboard

De un vistazo: los últimos lotes con su estado, y (para administradores) las personas con acceso.
Botones directos para **crear un lote** o **invitar a alguien**.

![Dashboard](capturas/21-panel-dashboard.png)

---

## 7. Lotes

Todos los lotes en un solo lugar: los 12 del sitio anterior y los que se creen desde ahora.
Cada lote muestra su estado (**Pendiente**, **Borrador**, **Publicado**) y qué versión está
publicada.

![Lotes](capturas/22-panel-lotes.png)

---

## 8. Crear un lote nuevo

El sistema **propone el siguiente lote** (hoy: Lote XII) y su dirección. Antes de confirmar se
revisa el nombre, porque **queda fijo para siempre**: es lo que va impreso en el QR.

![Nuevo lote](capturas/23-panel-nuevo-lote.png)

Los lotes nuevos usan una dirección **más corta y fácil de leer**, lo que da un QR más simple y
fácil de escanear:

> `ankor-bio.com/coa/lote-xii.pdf`

Apenas se crea, la dirección **ya funciona**: muestra un PDF provisorio con el logo y el
disclaimer, así el QR se puede mandar a imprenta antes de tener el análisis.

![PDF provisorio](capturas/12-pdf-provisorio-lote-nuevo.png)

---

## 9. El QR de cada lote

Desde el detalle del lote:

- la **dirección del QR**, para copiarla;
- el **QR para descargar**: **SVG para imprenta** (nítido a cualquier tamaño) y **PNG** de alta
  resolución;
- el **historial de versiones** publicadas.

![Detalle del lote](capturas/24-panel-detalle-lote.png)

El QR siempre apunta a la dirección definitiva en ankor-bio.com.

---

## 10. Cargar el COA

La primera vez, el sistema pregunta cómo empezar:

- **Copiar la estructura de otro lote** (mismas tablas y etiquetas, con o sin los valores), o
- **Plantilla base**: la estructura del último COA (Lote X), vacía.

![Cómo empezar](capturas/25-panel-modal-cargar-coa.png)

---

## 11. El editor del COA

El COA se arma **por bloques**, y todo es editable, porque el formato puede cambiar según el
batch:

- **Título** del certificado.
- **Encabezado**: líneas "Etiqueta: valor" (Lot Number, Oil Batch Sample Number, fechas…).
  Se agregan, quitan y reordenan.
- **Tablas**: se agregan una por una, con título, columnas y celdas editables (Cannabinoid
  Overview, Batch Result, analitos o cualquier tabla nueva). Se pueden **pegar directamente
  desde el Excel del laboratorio**.
- **Notas al pie** y **pie de página** (Unit Batch, Exp. Date).

A la derecha, la **vista previa**: es exactamente el PDF que se va a publicar.

![Editor](capturas/26-panel-editor-coa.png)

![Tabla en el editor](capturas/27-panel-editor-tabla.png)

---

## 12. Sin miedo a equivocarse

- Al quitar algo aparece un aviso con **"Deshacer"**.
- Las acciones importantes (quitar una tabla, publicar) piden **confirmación**.
- Se puede **guardar como borrador** sin publicar: la dirección del QR no cambia hasta publicar.

| | |
| --- | --- |
| ![Deshacer](capturas/28-panel-toast-deshacer.png) | ![Confirmar](capturas/29-panel-confirmar-quitar-tabla.png) |

---

## 13. Publicar y corregir

- **Publicar** genera el PDF y lo pone en la dirección del QR **al instante**.
- **Corregir** = publicar una versión nueva. Las anteriores **quedan guardadas** y cualquiera se
  puede **volver a publicar con un clic** (ver "Versiones" en la captura del punto 9).
- **Plan B:** si hace falta, se puede subir un PDF hecho a mano.
- Todo queda registrado: quién publicó qué y cuándo.

---

## 14. El resultado: el COA

Izquierda, el COA del Lote X como estaba. Derecha, el mismo COA generado por la plataforma.

| Antes | Ahora |
| --- | --- |
| ![Original](capturas/10-coa-lote-x-original.png) | ![Plantilla nueva](capturas/11-coa-lote-x-plantilla-nueva.png) |

Mejoras de paso: los símbolos **Δ-8-THC y Δ-9-THC** se ven bien (antes aparecían como "-THC"),
las columnas están alineadas en todas las páginas, y el PDF pesa **10 veces menos**.

---

## 15. Cómo se usa, de punta a punta

1. **Crear el lote** → el sistema propone el nombre; se confirma.
2. **Descargar el QR** (SVG) → va a imprenta. La dirección ya muestra el PDF provisorio.
3. **Llegan los resultados del laboratorio** → _Cargar COA_ → plantilla base o copiar de otro lote.
4. **Completar o pegar desde Excel**, mirando la vista previa.
5. **Publicar** → quien escanee el QR ve el COA nuevo.
6. **¿Un error?** → corregir y publicar otra versión, o volver a la anterior con un clic.

---

## 16. Próximos pasos

| Paso | Qué es |
| --- | --- |
| Aviso por email al publicar | Cada publicación avisa a los administradores con el link al PDF |
| Cambio de dominio | Apuntar ankor-bio.com a la plataforma nueva, verificar las 12 URLs y escanear QR impresos |
| Capacitación | Una sesión con el responsable de Ankor para cargar el primer COA real (Lote XI) |

**Lo que necesitamos de Ankor:**

- El email del responsable que va a cargar los COAs (para invitarlo).
- Fotos de los QR impresos de cada lote, para confirmar las direcciones exactas.
- Confirmar si el "Lote Prueba" de 2020 tiene QR impreso (hoy se sigue sirviendo igual).
- Revisar las páginas legales: hay textos del sitio anterior que parecen de otro documento.
