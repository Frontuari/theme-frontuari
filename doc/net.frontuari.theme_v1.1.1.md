# Documentación Funcional — iDempiere Frontuari Theme (`net.frontuari.theme`)

## Control de Versiones del Documento

| Versión | Fecha | Commit | Autor | Tipo SemVer | Descripción de Cambios |
|---|---|---|---|---|---|
| `v1.0.0` | `2026-11-27` | `d467211` | `Frontuari, C.A.` | `Inicial` | Emisión inicial de la documentación funcional del tema visual *Frontuari Prime* (`net.frontuari.theme` `12.0.0.qualifier`) para iDempiere v12, basada en auditoría de `FTUHeaderPanel`, plantillas ZUL/CSS y `2Pack_1.0.0_SysConfigTheme.zip`. |
| `v1.0.1` | `2026-11-29` | `e42dba9` | `Jorge Colmenarez` | `Patch` | Remediación técnica de Fase 45: declaración local de `<properties><revision>12.0.0-SNAPSHOT</revision></properties>` en `pom.xml`, endurecimiento defensivo en `FTUHeaderPanel` (`instanceof Image` y guardas `Executions.getCurrent() != null` antes de `Clients.evalJavaScript`), validación XML/ZUL y empaquetado Maven/Tycho offline. |
| `v1.1.0` | `2026-12-08` | `db2cb3d` | `Jorge Colmenarez` | `Minor` | Soporte transversal multi-tema de logotipo web por compañía (`AD_ClientInfo.LogoWeb_ID`) y escalado proporcional para temas no-Frontuari (`default`, `iceblue_c`) mediante `FTUCrossThemeLogoLifeCycle` (`metainfo/zk/config.xml`) y `FTUCrossThemeLogoRegistrar` (`OSGI-INF/ftucrossthemelogo.xml`); correcciones en Modo Oscuro para bitácora de cambios y menús de procesos deshabilitados, ajuste de resaltado sin espaciado extra en búsqueda global y cabecera responsiva ante redimensionamiento de ventana en escritorio (`desktop.css.dsp`, `preference.zul`). |
| `v1.1.1` | `2026-12-22` | `working-tree` | `Jorge Colmenarez` | `Patch` | Correcciones visuales y de usabilidad en producción: auto-ajuste de altura y cabecera flex para evitar recorte de botones en `WReportExportDialog` (`window.css.dsp`); salto de línea vertical en información de sesión respetando el ancho máximo con `ResizeObserver` sobre `.desktop-north` (`desktop.css.dsp`, `preference.zul`); eliminación del fondo blanco en `.z-borderlayout`/`WAttachment` y reemplazo de la máscara gris claro inline de `Mask` en Modo Oscuro (`zk-modern-overrides.css.dsp`, `borderlayout.css.dsp`, `window.css.dsp`); soporte completo con `!important` para desplegables multiselección `Chosenbox` (`.z-chosenbox-pp`/`.z-chosenbox-popup`) en Modo Oscuro/Claro (`zk-modern-overrides.css.dsp`); actualización de versión en `lang-addon.xml` (`202612221630`). |

---

## 1. Alcance Funcional y Casos de Uso

El fragmento **`net.frontuari.theme`** dota a la interfaz web ZK de iDempiere v12 del tema visual corporativo **`frontuari` (*Frontuari Prime*)**, ofreciendo una experiencia de usuario moderna y garantizando compatibilidad visual multi-compañía incluso cuando una instalación alterna a otros temas estándar de iDempiere.

### Casos de Uso Principales
1. **Personalización Corporativa del Portal ERP:** Aplica la identidad visual *Frontuari Prime* (paleta corporativa, tipografía, iconos vectoriales, login, escritorio, ventanas AD, grillas, modales `WReportExportDialog` / `WAttachment` con máscara `Mask` integrada, desplegables multiselección `Chosenbox` en ventanas de información, dashboards KPI, calendario y hojas de cálculo Keikai).
2. **Cambio Dinámico de Modo Claro / Modo Oscuro:** Permite a cada usuario alternar en un clic entre modo claro y modo oscuro desde la barra superior del escritorio o la pantalla de inicio de sesión, conservando su preferencia en el navegador (`localStorage`) entre sesiones, con consistencia cromática en `WAttachment`, máscaras modales (`Mask` / `.z-apply-mask`) y listas desplegables `Chosenbox`.
3. **Soporte Multi-Compañía de Logotipos en Todos los Temas (`frontuari`, `default`, `iceblue_c`):** Respeta el logotipo web configurado por compañía (`AD_ClientInfo.LogoWeb_ID` / `ThemeManager.getClientWebLogo()`) sin deformar su relación de aspecto tanto en `FTUHeaderPanel` (tema `frontuari`) como en `HeaderPanel` de cualquier otro tema activo (`FTUCrossThemeLogoLifeCycle`). Cuando una compañía no tiene `LogoWeb_ID`, en `frontuari` conmuta automáticamente entre `header-logo.png` y `header-logo-dark.png`, y en otros temas escala proporcionalmente `ZK_LOGO_SMALL` (`34px` escritorio / `26px` móvil) y `ZK_LOGO_LARGE` (`105px`).
4. **Uso Responsivo en Escritorio, Ventanas Redimensionadas y Dispositivos Móviles:** Permite que la información de sesión de escritorio (`#loginUserAndRole`) realice salto de línea hacia abajo respetando su ancho máximo sin truncarse ni solapar las pestañas (recalculando `.desktop-layout` mediante `ResizeObserver` sobre `.desktop-north .desktop-header`), adapta progresivamente la cabecera en anchos reducidos (`<= 1140px`, `<= 960px` y diseño de 2 filas en `<= 699px`), restaura el escritorio tras colapsar/expandir la cabecera y soporta navegación móvil de dos filas.
5. **Identificación de Ambiente en Cabecera:** Muestra un aviso de entorno/estado (ej. *Ambiente de Pruebas / Producción*) en la barra superior mediante `ZK_DESKTOP_HEADER_MESSAGE_VALUE`.

---

## 2. Cambios Incorporados en `v1.1.1`

| Categoría | Elemento / Archivo | Cambio Aplicado (Evidencia en Diff `fbdddad..working-tree`) | Impacto Operativo |
|---|---|---|---|
| **Modales Compactos y Cabecera** | `src/web/theme/frontuari/css/fragment/window.css.dsp` | Se aplicó `display: flex; align-items: center; justify-content: space-between;` a `.z-window-overlapped / .z-window-popup / .z-window-modal / .z-window-highlighted > .z-window-header` con `.z-window-header > .z-window-icons` (`flex-shrink: 0`) y `.z-caption` (`min-width: 0`). Se añadió auto-ajuste (`height: auto !important; min-height: 165px; max-height: 90vh; overflow: visible`) a `.popup-dialog` basados en `Vbox` sin `.z-borderlayout` (como `WReportExportDialog`) y `white-space: nowrap` en sus etiquetas. | En el modal de exportación de reportes (`WReportExportDialog`), el botón de cierre (`×`) permanece alineado en la misma fila incluso con títulos largos y los botones de confirmación (`Aceptar` / `Cancelar`) quedan siempre visibles sin recortarse. |
| **Cabecera Multi-Línea y `ResizeObserver`** | `src/web/theme/frontuari/css/fragment/desktop.css.dsp`, `src/web/theme/frontuari/preference.zul` | Se habilitó altura automática (`height: auto; min-height: 52px; padding: 4px 14px;`) en `.desktop-north` / `.desktop-header:not(.mobile)` / `.desktop-header-popup` (y `min-height: 86px` en `<= 699px`), y `white-space: normal; overflow: visible; text-overflow: clip; overflow-wrap: anywhere; word-break: break-word; text-align: right; line-height: 1.22;` en `.desktop-header:not(.mobile) .desktop-header-username` manteniendo `max-width` por breakpoint. En `preference.zul` se añadió `ResizeObserver` sobre `.desktop-north .desktop-header` con *debounce* (`40ms`) y respaldo `window.resize` (`60ms`) para invocar `zk.Widget.$('.desktop-layout').resize()`. | Los nombres largos de sesión (`usuario@compañía.org/rol`) respetan el ancho máximo y crecen ordenadamente hacia abajo sin cortarse con `...` ni tapar la barra de pestañas. El modo móvil conserva su altura fija de `78px`. |
| **Modo Oscuro (`WAttachment` y `Mask`)** | `src/web/theme/frontuari/css/fragment/zk-modern-overrides.css.dsp`, `src/web/theme/frontuari/css/fragment/borderlayout.css.dsp`, `src/web/theme/frontuari/css/fragment/window.css.dsp` | Se añadió `background: var(--ftu-bg-surface)` a `.z-borderlayout` en ambos archivos CSS (evitando el `#FFFFFF` heredado de `iceblue_c.jar`), reglas explícitas para `.attachment-dialog` (`.z-borderlayout`, `.z-north`, `.z-center`, `.z-center-body`, `.z-south.dialog-footer`, borde en `.z-iframe` sin alterar el fondo interno de vistas previas) y cobertura de `.z-apply-mask` más el `div.z-div` inline de `org.adempiere.webui.component.Mask` (`#e4e4e4` / `rgb(228, 228, 228)` con `z-index: 999` / `opacity: 0.6`) usando `var(--ftu-modal-backdrop)`. | Al abrir **Anexo** (`WAttachment`) en Modo Oscuro, el área central y los bordes del diálogo se muestran en superficie oscura coherente y la máscara sobre el formulario subyacente respeta el tono oscuro translúcido del tema. |
| **Multiselección `Chosenbox` y Caché ZK** | `src/web/theme/frontuari/css/fragment/zk-modern-overrides.css.dsp`, `src/metainfo/zk/lang-addon.xml` | Se incluyeron `.z-chosenbox-sel-item-cnt`, `.z-chosenbox-inp`, `.z-chosenbox-pp` y `.z-chosenbox-option` en tipografía y popups, y se reescribió el bloque `.z-chosenbox*` con `!important` cubriendo tanto `org.zkoss.addon.chosenbox` (`.z-chosenbox-pp`, `.z-chosenbox-inp`, `.z-chosenbox-sel-item`, `.z-chosenbox-sel-item-cnt`, `.z-chosenbox-sel-item-focus`, `.z-chosenbox-option-over`) como `iceblue_c.jar` (`.z-chosenbox-popup`, `.z-chosenbox-input`, `.z-chosenbox-item`, `.z-chosenbox-option-hover`), incluyendo `.z-chosenbox-empty` y `.z-chosenbox-empty-creatable`. Se actualizó `version="202612221630"` en `lang-addon.xml`. | Los resultados desplegables de campos multiselección en ventanas de información (ej. *Tercero* con `%%`) y formularios se renderizan con fondo oscuro elevado y texto legible en Modo Oscuro, prevaleciendo sobre la carga diferida de `chosenbox.css.dsp`. |

---

## 3. Prerrequisitos, `MSysConfig` y `[PENDIENTE AD / 2Pack]`

- **Dependencias OSGi / Módulos previos:** Bundle host `org.adempiere.ui.zk` activo y paquete `org.zkoss.image` (provisto por los bundles ZK 10.0.1 de iDempiere v12).
- **Diccionario de Aplicación:** Este plugin no crea ni altera tablas, columnas, ventanas ni procesos en el Diccionario de Aplicación.
- **`[PENDIENTE AD / 2Pack]` Aplicación Manual en Instalación Inicial:** Dado que `net.frontuari.theme` es un **Fragmento OSGi** (`Fragment-Host: org.adempiere.ui.zk`, sin `Bundle-Activator`), `Incremental2PackActivator` no auto-importa `META-INF/2Pack_1.0.0_SysConfigTheme.zip`. En ambientes nuevos debe importarse manualmente desde **Menú => Administración del Sistema => General => Importar un paquete (PackIn)** con rol `System Administrator` una vez acoplado el fragmento. La actualización **`v1.1.0` → `v1.1.1` no requiere cambios de AD ni nuevo `2Pack`**.

### Variables `MSysConfig`

| Variable `AD_SysConfig` | Tipo / Valor por Defecto o Provisionado | Nivel | Origen | Efecto Funcional |
|---|---|---|---|---|
| `ZK_THEME` | `String` / `"frontuari"` | `System` | `2Pack_1.0.0_SysConfigTheme.zip`, `FTUCrossThemeLogoLifeCycle.java:L144` | Define el tema visual activo (`frontuari`, `default`, `iceblue_c`, etc.). |
| `ZK_LOGO_LARGE` | `String` / `"~./theme/frontuari/images/login-logo.png"` | `System` | `2Pack_1.0.0_SysConfigTheme.zip` | Logotipo de Login, Selección de Rol y ventana *Acerca de* (`328x160 px`, escalado proporcionalmente en cualquier tema). |
| `ZK_LOGO_SMALL` | `String` / `"~./theme/frontuari/images/header-logo.png"` | `System` | `2Pack_1.0.0_SysConfigTheme.zip`, `FTUHeaderPanel.java:L44`, `FTUCrossThemeLogoLifeCycle.java:L132` | Logotipo de cabecera por defecto (`246x120 px`); conmuta con `header-logo-dark.png` en Modo Oscuro de `frontuari` y se escala a `34px` (`26px` móvil) en otros temas cuando la compañía no posee `LogoWeb_ID`. |
| `ZK_BROWSER_TITLE` | `String` / `"ERP iDempiere Powered By frontuari"` | `System` | `2Pack_1.0.0_SysConfigTheme.zip` | Título visible en la pestaña del navegador web. |
| `ZK_BROWSER_ICON` | `String` / `"~./theme/frontuari/images/icon.png"` | `System` | `2Pack_1.0.0_SysConfigTheme.zip` | Icono favicon (`64x64 px`) de la pestaña del navegador web. |
| `ZK_THEME_USE_FONT_ICON_FOR_IMAGE` | `Boolean` / `true` | `System` | `preference.zul:L140` | Habilita iconos tipográficos vectoriales en barras de herramientas y botones. |
| `ZK_DESKTOP_HEADER_MESSAGE_VALUE` | `String` / `null` *(opcional)* | `System` | `zul/desktop/header.zul:L9` | Código de `AD_Message` mostrado en el indicador `.systemStatus` de la cabecera. |
| `ZK_DESKTOP_HEADER_BACKGROUND_COLOR` | `String` / `"var(--ftu-header-bg)"` | `System` | `css/fragment/desktop.css.dsp:L32` | Color CSS personalizado opcional para el fondo de la barra superior. |

---

## 4. Manual Operativo Paso a Paso

### 4.1 Despliegue o Actualización por el Administrador
1. Instalar o actualizar `net.frontuari.theme-12.0.0-SNAPSHOT.jar` desde la consola web Apache Felix (`/osgi/system/console/bundles`) o consola telnet OSGi (`12612`).
2. **Paso obligatorio en fragmentos OSGi:** Reiniciar el servicio `idempiere` **o** ejecutar **Refresh** sobre el bundle host **`org.adempiere.ui.zk`** para que OSGi acople el fragmento actualizado (`FTUCrossThemeLogoLifeCycle`, `FTUCrossThemeLogoRegistrar`, `FTUHeaderPanel`) y recargue los recursos CSS/ZUL.
3. En instalaciones nuevas, ingresar con rol **System Administrator**, abrir **Importar un paquete (PackIn)**, aplicar `META-INF/2Pack_1.0.0_SysConfigTheme.zip` y ejecutar **Reiniciar Caché (Cache Reset)**. Tras actualizar el `.jar`, realizar recarga forzada en el navegador (`Ctrl+Shift+R`).

### 4.2 Configuración de Logotipo Web por Compañía (Multi-Tema)
1. Ingresar con rol administrador de la compañía a **Menú => Administración del Sistema => Reglas de Compañía => Compañía => Pestaña Información de la Compañía** (`AD_ClientInfo`).
2. Cargar la imagen corporativa en el campo **Logo Web** (`LogoWeb_ID`) y guardar el registro.
3. Iniciar sesión nuevamente o recargar la página (`F5`): tanto en el tema **`frontuari`** como en **`default`** o **`iceblue_c`**, la barra superior mostrará el **Logo Web** de la compañía escalado proporcionalmente sin distorsión ni desbordamiento.

### 4.3 Uso Diario (Modo Claro / Oscuro y Ventanas Redimensionables)
1. **Alternar Modo Claro / Modo Oscuro:** Pulsar el botón **Tema claro / oscuro** (`#themeToggle`) en la esquina superior derecha del escritorio o en la pantalla de Login; la preferencia queda guardada en `localStorage`.
2. **Redimensionamiento de Ventana y Sesiones Largas:** Al dividir pantalla o mostrar un nombre de sesión extenso (`usuario@compañía.org/rol`), la cabecera hace salto de línea automático hacia abajo y ajusta el área de pestañas sin encimar textos.

### 4.4 Diagnóstico de Problemas Comunes

| Síntoma | Causa Probable | Solución |
|---|---|---|
| Al cambiar `ZK_THEME` a `default` o `iceblue_c`, el logo se ve gigante o no toma el *Logo Web* de la compañía | Se actualizó `net.frontuari.theme` en OSGi sin refrescar el bundle host `org.adempiere.ui.zk` (o la imagen se subió en *Logo* / *Logo Report* en lugar de *Logo Web*). | Ejecutar **Refresh** sobre `org.adempiere.ui.zk` (o reiniciar `idempiere`), verificar que la imagen esté cargada en **Compañía => Información de la Compañía => Logo Web** (`LogoWeb_ID`) y recargar el navegador. |
| No se ven los nuevos estilos en modales (`WReportExportDialog`, `WAttachment`) o en `Chosenbox` tras actualizar el JAR | Caché del navegador o falta de *Refresh* del bundle host `org.adempiere.ui.zk`. | Ejecutar **Refresh** en `org.adempiere.ui.zk` (o reiniciar iDempiere), verificar `net.frontuari.theme` en `202612221630` y recargar el navegador con `Ctrl+Shift+R`. |
| El logotipo personalizado de la compañía no cambia al alternar a Modo Oscuro | Comportamiento intencional: solo el logo predeterminado `header-logo.png` conmuta a `header-logo-dark.png`; el `LogoWeb_ID` de cada compañía se respeta íntegro. | Usar un logotipo corporativo con fondo transparente; en Modo Oscuro de `frontuari` se le aplica automáticamente una cápsula neutra suave para asegurar contraste. |

---

## 5. Glosario de Procesos, Formas ZK, Callouts, Eventos y Reportes Jasper

- **Procesos (`SvrProcess`), Callouts (`IColumnCallout`) y Reportes JasperReports (`.jrxml` / `.jasper`):** Este fragmento **no define procesos, callouts ni reportes JasperReports**.
- **Componentes Java / OSGi / ZK Incluidos en el Bundle:**
  - `net.frontuari.theme.panel.FTUHeaderPanel` — Subclase de `org.adempiere.webui.panel.HeaderPanel` usada por `zul/desktop/header.zul` en el tema `frontuari`.
  - `net.frontuari.theme.listener.FTUCrossThemeLogoLifeCycle` — Listener `org.zkoss.zk.ui.util.UiLifeCycle` registrado en `src/metainfo/zk/config.xml` para soporte multi-tema de `LogoWeb_ID` y escalado proporcional de logos.
  - `net.frontuari.theme.listener.FTUCrossThemeLogoRegistrar` — Manejador OSGi `org.adempiere.base.event.AbstractEventHandler` registrado en `OSGI-INF/ftucrossthemelogo.xml` (`IEventTopics.AFTER_LOGIN`) que asegura el registro activo del listener ZK en el `WebApp`.
  - `src/metainfo/zk/lang-addon.xml` — Descriptor ZK Language Addon (`frontuari theme`, versión `202612221630`) que registra `~./theme/frontuari/css/header-logo-compat.css`.
  - **Recursos Web (`src/web/theme/frontuari/`):** 23 plantillas `.zul`, 39 archivos `.css` / `.css.dsp` y 262 activos gráficos.
