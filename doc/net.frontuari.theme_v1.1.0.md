# Documentación Funcional — iDempiere Frontuari Theme (`net.frontuari.theme`)

## Control de Versiones del Documento

| Versión | Fecha | Commit | Autor | Tipo SemVer | Descripción de Cambios |
|---|---|---|---|---|---|
| `v1.0.0` | `2026-11-27` | `d467211` | `Frontuari, C.A.` | `Inicial` | Emisión inicial de la documentación funcional del tema visual *Frontuari Prime* (`net.frontuari.theme` `12.0.0.qualifier`) para iDempiere v12, basada en auditoría de `FTUHeaderPanel`, plantillas ZUL/CSS y `2Pack_1.0.0_SysConfigTheme.zip`. |
| `v1.0.1` | `2026-11-29` | `e42dba9` | `Jorge Colmenarez` | `Patch` | Remediación técnica de Fase 45: declaración local de `<properties><revision>12.0.0-SNAPSHOT</revision></properties>` en `pom.xml`, endurecimiento defensivo en `FTUHeaderPanel` (`instanceof Image` y guardas `Executions.getCurrent() != null` antes de `Clients.evalJavaScript`), validación XML/ZUL y empaquetado Maven/Tycho offline. |
| `v1.1.0` | `2026-12-08` | `db2cb3d` | `Jorge Colmenarez` | `Minor` | Soporte transversal multi-tema de logotipo web por compañía (`AD_ClientInfo.LogoWeb_ID`) y escalado proporcional para temas no-Frontuari (`default`, `iceblue_c`) mediante `FTUCrossThemeLogoLifeCycle` (`metainfo/zk/config.xml`) y `FTUCrossThemeLogoRegistrar` (`OSGI-INF/ftucrossthemelogo.xml`); correcciones en Modo Oscuro para bitácora de cambios y menús de procesos deshabilitados, ajuste de resaltado sin espaciado extra en búsqueda global y cabecera responsiva ante redimensionamiento de ventana en escritorio (`desktop.css.dsp`, `preference.zul`). |

---

## 1. Alcance Funcional y Casos de Uso

El fragmento **`net.frontuari.theme`** dota a la interfaz web ZK de iDempiere v12 del tema visual corporativo **`frontuari` (*Frontuari Prime*)**, ofreciendo una experiencia de usuario moderna y garantizando compatibilidad visual multi-compañía incluso cuando una instalación alterna a otros temas estándar de iDempiere.

### Casos de Uso Principales
1. **Personalización Corporativa del Portal ERP:** Aplica la identidad visual *Frontuari Prime* (paleta corporativa, tipografía, iconos vectoriales, login, escritorio, ventanas AD, grillas, dashboards KPI, calendario y hojas de cálculo Keikai).
2. **Cambio Dinámico de Modo Claro / Modo Oscuro:** Permite a cada usuario alternar en un clic entre modo claro y modo oscuro desde la barra superior del escritorio o la pantalla de inicio de sesión, conservando su preferencia en el navegador (`localStorage`) entre sesiones.
3. **Soporte Multi-Compañía de Logotipos en Todos los Temas (`frontuari`, `default`, `iceblue_c`):** Respeta el logotipo web configurado por compañía (`AD_ClientInfo.LogoWeb_ID` / `ThemeManager.getClientWebLogo()`) sin deformar su relación de aspecto tanto en `FTUHeaderPanel` (tema `frontuari`) como en `HeaderPanel` de cualquier otro tema activo (`FTUCrossThemeLogoLifeCycle`). Cuando una compañía no tiene `LogoWeb_ID`, en `frontuari` conmuta automáticamente entre `header-logo.png` y `header-logo-dark.png`, y en otros temas escala proporcionalmente `ZK_LOGO_SMALL` (`34px` escritorio / `26px` móvil) y `ZK_LOGO_LARGE` (`105px`).
4. **Uso Responsivo en Escritorio, Ventanas Redimensionadas y Dispositivos Móviles:** Adapta progresivamente la cabecera de escritorio en anchos reducidos (`<= 1140px`, `<= 960px` y diseño de 2 filas en `<= 699px`), recalcula automáticamente `.desktop-layout` al cambiar la altura de `.desktop-north` (`window.resize` en `preference.zul`), restaura el escritorio tras colapsar/expandir la cabecera y soporta navegación móvil de dos filas.
5. **Identificación de Ambiente en Cabecera:** Muestra un aviso de entorno/estado (ej. *Ambiente de Pruebas / Producción*) en la barra superior mediante `ZK_DESKTOP_HEADER_MESSAGE_VALUE`.

---

## 2. Cambios Incorporados en `v1.1.0`

| Categoría | Elemento / Archivo | Cambio Aplicado (Evidencia en Diff `e42dba9..db2cb3d`) | Impacto Operativo |
|---|---|---|---|
| **Listener ZK UI** | `src/net/frontuari/theme/listener/FTUCrossThemeLogoLifeCycle.java`, `src/metainfo/zk/config.xml` | Nuevo `UiLifeCycle` registrado en `metainfo/zk/config.xml` que intercepta `HeaderPanel` (excluyendo `FTUHeaderPanel`) tras `Events.ON_CREATE`, carga `ThemeManager.getClientWebLogo()` (`AD_ClientInfo.LogoWeb_ID`) y aplica estilos proporcionales inline (`max-height: 34px; max-width: 170px` en escritorio, `26px / 125px` en móvil, `105px / 250px` en `.login-box-header-logo` y `.about-main-panel-logo`). | Al cambiar `ZK_THEME` a `default` o `iceblue_c`, se muestra el Logo Web configurado en la compañía y nunca se desborda la cabecera de `46px` ni se ocultan opciones de menú o búsqueda. |
| **Evento OSGi DS** | `src/net/frontuari/theme/listener/FTUCrossThemeLogoRegistrar.java`, `OSGI-INF/ftucrossthemelogo.xml`, `build.properties` | Nuevo `AbstractEventHandler` OSGi (`immediate="true"`, suscrito a `IEventTopics.AFTER_LOGIN`) empaquetado en `OSGI-INF/` que garantiza de forma idempotente el registro de `FTUCrossThemeLogoLifeCycle` en `WebApps.getCurrent().getConfiguration()`. | Asegura que el soporte transversal de logos quede activo tanto tras un reinicio completo como tras refrescar `org.adempiere.ui.zk` en caliente desde la consola OSGi. |
| **Compatibilidad CSS Multi-Tema** | `src/web/theme/frontuari/css/header-logo-compat.css`, `src/metainfo/zk/lang-addon.xml` | Registro de `<stylesheet href="~./theme/frontuari/css/header-logo-compat.css"/>` en `lang-addon.xml` (versión `202612081500`) con reglas de respaldo para `.desktop-header`, `.desktop-header-popup`, `westPopup` móvil, `.login-box-header-logo` y `.about-main-panel-logo`. | Respaldo declarativo de estilos para logos de alta resolución en temas no-Frontuari. |
| **Modo Oscuro (Bitácora)** | `src/web/theme/frontuari/css/fragment/adwindow.css.dsp`, `src/web/theme/frontuari/css/fragment/zk-modern-overrides.css.dsp` | Estilos de legibilidad para `.record-info-dialog pre`, texto `#ffffff` en `.record-info-dialog` y `.field-record-info-dialog` bajo `html[data-ftu-theme="dark"]`, y variables de color de superficie/texto en `.z-north/south/west/east/center-body` y `-header`. | En Modo Oscuro, el encabezado de auditoría (*Creado Por / Actualizado Por*) del modal de Bitácora de Cambios se visualiza nítidamente en color blanco. |
| **Modo Oscuro (Procesos)** | `src/web/theme/frontuari/css/fragment/zk-modern-overrides.css.dsp` | Exclusión `:not([disabled])` en estados `:active` de menús y reglas específicas para `.z-menu-content[disabled]` y `.z-menuitem-content[disabled]` (`background: transparent !important; color: var(--ftu-text-disabled) !important; cursor: not-allowed`). | Cuando una ventana posee múltiples procesos con ítems deshabilitados en el popup de procesos, estos se integran con el fondo oscuro sin mostrar recuadros blancos. |
| **Búsqueda Global** | `src/web/theme/frontuari/css/fragment/application-menu.css.dsp` | Eliminación de `padding: 0 2px` (`padding: 0; margin: 0`) en `.global-search-tabpanel .highlight` y ajuste de contraste ámbar para modo claro y oscuro. | El texto resaltado en los resultados de búsqueda global ya no introduce espacios artificiales entre las letras de una misma palabra. |
| **Cabecera Responsiva en Escritorio** | `src/web/theme/frontuari/css/fragment/desktop.css.dsp`, `src/web/theme/frontuari/css/fragment/application-menu.css.dsp`, `src/web/theme/frontuari/preference.zul` | Flexibilidad fluida (`min-width: 0`, `text-overflow: ellipsis`, `@media` para `<= 1140px`, `<= 960px` y cabecera de 2 filas en `<= 699px`) junto a un listener `window.resize` con *debounce* (`60ms`) en `preference.zul` que invoca `zk.Widget.$('.desktop-layout').resize()` cuando cambia la altura de `.desktop-north`. | Al reducir el ancho de la ventana del navegador en escritorio, la información de sesión y los enlaces (*Soporte / Preferencia / Cambiar Rol / Salir*) se adaptan sin encimarse ni agruparse. |

---

## 3. Prerrequisitos, `MSysConfig` y `[PENDIENTE AD / 2Pack]`

- **Dependencias OSGi / Módulos previos:** Bundle host `org.adempiere.ui.zk` activo y paquete `org.zkoss.image` (provisto por los bundles ZK 10.0.1 de iDempiere v12).
- **Diccionario de Aplicación:** Este plugin no crea ni altera tablas, columnas, ventanas ni procesos en el Diccionario de Aplicación.
- **`[PENDIENTE AD / 2Pack]` Aplicación Manual en Instalación Inicial:** Dado que `net.frontuari.theme` es un **Fragmento OSGi** (`Fragment-Host: org.adempiere.ui.zk`, sin `Bundle-Activator`), `Incremental2PackActivator` no auto-importa `META-INF/2Pack_1.0.0_SysConfigTheme.zip`. En ambientes nuevos debe importarse manualmente desde **Menú => Administración del Sistema => General => Importar un paquete (PackIn)** con rol `System Administrator` una vez acoplado el fragmento (no se requiere re-importar el `2Pack` al actualizar de `v1.0.1` a `v1.1.0`).

### Variables `MSysConfig`

| Variable `AD_SysConfig` | Tipo / Valor por Defecto o Provisionado | Nivel | Origen | Efecto Funcional |
|---|---|---|---|---|
| `ZK_THEME` | `String` / `"frontuari"` | `System` | `2Pack_1.0.0_SysConfigTheme.zip`, `FTUCrossThemeLogoLifeCycle.java:L144` | Define el tema visual activo (`frontuari`, `default`, `iceblue_c`, etc.). |
| `ZK_LOGO_LARGE` | `String` / `"~./theme/frontuari/images/login-logo.png"` | `System` | `2Pack_1.0.0_SysConfigTheme.zip` | Logotipo de Login, Selección de Rol y ventana *Acerca de* (`328x160 px`, escalado proporcionalmente en cualquier tema). |
| `ZK_LOGO_SMALL` | `String` / `"~./theme/frontuari/images/header-logo.png"` | `System` | `2Pack_1.0.0_SysConfigTheme.zip`, `FTUHeaderPanel.java:L44`, `FTUCrossThemeLogoLifeCycle.java:L132` | Logotipo de cabecera por defecto (`246x120 px`); conmuta con `header-logo-dark.png` en Modo Oscuro de `frontuari` y se escala a `34px` (`26px` móvil) en otros temas cuando la compañía no posee `LogoWeb_ID`. |
| `ZK_BROWSER_TITLE` | `String` / `"ERP iDempiere Powered By frontuari"` | `System` | `2Pack_1.0.0_SysConfigTheme.zip` | Título visible en la pestaña del navegador web. |
| `ZK_BROWSER_ICON` | `String` / `"~./theme/frontuari/images/icon.png"` | `System` | `2Pack_1.0.0_SysConfigTheme.zip` | Icono favicon (`64x64 px`) de la pestaña del navegador web. |
| `ZK_THEME_USE_FONT_ICON_FOR_IMAGE` | `Boolean` / `true` | `System` | `preference.zul:L114` | Habilita iconos tipográficos vectoriales en barras de herramientas y botones. |
| `ZK_DESKTOP_HEADER_MESSAGE_VALUE` | `String` / `null` *(opcional)* | `System` | `zul/desktop/header.zul:L9` | Código de `AD_Message` mostrado en el indicador `.systemStatus` de la cabecera. |
| `ZK_DESKTOP_HEADER_BACKGROUND_COLOR` | `String` / `"var(--ftu-header-bg)"` | `System` | `css/fragment/desktop.css.dsp:L26` | Color CSS personalizado opcional para el fondo de la barra superior. |

---

## 4. Manual Operativo Paso a Paso

### 4.1 Despliegue o Actualización por el Administrador
1. Instalar o actualizar `net.frontuari.theme-12.0.0-SNAPSHOT.jar` desde la consola web Apache Felix (`/osgi/system/console/bundles`) o consola telnet OSGi (`12612`).
2. **Paso obligatorio en fragmentos OSGi:** Reiniciar el servicio `idempiere` **o** ejecutar **Refresh** sobre el bundle host **`org.adempiere.ui.zk`** para que OSGi acople las clases Java del fragmento (`FTUCrossThemeLogoLifeCycle`, `FTUCrossThemeLogoRegistrar`, `FTUHeaderPanel`) y active `OSGI-INF/ftucrossthemelogo.xml` y `metainfo/zk/config.xml`.
3. En instalaciones nuevas, ingresar con rol **System Administrator**, abrir **Importar un paquete (PackIn)**, aplicar `META-INF/2Pack_1.0.0_SysConfigTheme.zip` y ejecutar **Reiniciar Caché (Cache Reset)**.

### 4.2 Configuración de Logotipo Web por Compañía (Multi-Tema)
1. Ingresar con rol administrador de la compañía a **Menú => Administración del Sistema => Reglas de Compañía => Compañía => Pestaña Información de la Compañía** (`AD_ClientInfo`).
2. Cargar la imagen corporativa en el campo **Logo Web** (`LogoWeb_ID`) y guardar el registro.
3. Iniciar sesión nuevamente o recargar la página (`F5`): tanto en el tema **`frontuari`** como en **`default`** o **`iceblue_c`**, la barra superior mostrará el **Logo Web** de la compañía escalado proporcionalmente sin distorsión ni desbordamiento.

### 4.3 Uso Diario (Modo Claro / Oscuro y Ventanas Redimensionables)
1. **Alternar Modo Claro / Modo Oscuro:** Pulsar el botón **Tema claro / oscuro** (`#themeToggle`) en la esquina superior derecha del escritorio o en la pantalla de Login; la preferencia queda guardada en `localStorage`.
2. **Redimensionamiento de Ventana:** Al dividir pantalla o estrechar la ventana del navegador en escritorio, la cabecera reacomoda progresivamente el buscador global y los controles de usuario en una o dos filas sin superponer textos.

### 4.4 Diagnóstico de Problemas Comunes

| Síntoma | Causa Probable | Solución |
|---|---|---|
| Al cambiar `ZK_THEME` a `default` o `iceblue_c`, el logo se ve gigante o no toma el *Logo Web* de la compañía | Se actualizó `net.frontuari.theme` en OSGi sin refrescar el bundle host `org.adempiere.ui.zk` (o la imagen se subió en *Logo* / *Logo Report* en lugar de *Logo Web*). | Ejecutar **Refresh** sobre `org.adempiere.ui.zk` (o reiniciar `idempiere`), verificar que la imagen esté cargada en **Compañía => Información de la Compañía => Logo Web** (`LogoWeb_ID`) y recargar el navegador. |
| La interfaz no aplica `ZK_THEME = frontuari` | Falta ejecutar *Cache Reset* o el fragmento no figura `Resolved` sobre `org.adempiere.ui.zk`. | Verificar en `/osgi/system/console/bundles` que `net.frontuari.theme` esté `Resolved` y acoplado a `org.adempiere.ui.zk`, ejecutar *Cache Reset* y recargar con `Ctrl+Shift+R`. |
| El logotipo personalizado de la compañía no cambia al alternar a Modo Oscuro | Comportamiento intencional: solo el logo predeterminado `header-logo.png` conmuta a `header-logo-dark.png`; el `LogoWeb_ID` de cada compañía se respeta íntegro. | Usar un logotipo corporativo con fondo transparente; en Modo Oscuro de `frontuari` se le aplica automáticamente una cápsula neutra suave para asegurar contraste. |

---

## 5. Glosario de Procesos, Formas ZK, Callouts, Eventos y Reportes Jasper

- **Procesos (`SvrProcess`), Callouts (`IColumnCallout`) y Reportes JasperReports (`.jrxml` / `.jasper`):** Este fragmento **no define procesos, callouts ni reportes JasperReports**.
- **Componentes Java / OSGi / ZK Incluidos en el Bundle:**
  - `net.frontuari.theme.panel.FTUHeaderPanel` — Subclase de `org.adempiere.webui.panel.HeaderPanel` usada por `zul/desktop/header.zul` en el tema `frontuari`.
  - `net.frontuari.theme.listener.FTUCrossThemeLogoLifeCycle` — Listener `org.zkoss.zk.ui.util.UiLifeCycle` registrado en `src/metainfo/zk/config.xml` para soporte multi-tema de `LogoWeb_ID` y escalado proporcional de logos.
  - `net.frontuari.theme.listener.FTUCrossThemeLogoRegistrar` — Manejador OSGi `org.adempiere.base.event.AbstractEventHandler` registrado en `OSGI-INF/ftucrossthemelogo.xml` (`IEventTopics.AFTER_LOGIN`) que asegura el registro activo del listener ZK en el `WebApp`.
  - `src/metainfo/zk/lang-addon.xml` — Descriptor ZK Language Addon (`frontuari theme`, versión `202612081500`) que registra `~./theme/frontuari/css/header-logo-compat.css`.
  - **Recursos Web (`src/web/theme/frontuari/`):** 23 plantillas `.zul`, 39 archivos `.css` / `.css.dsp` y 262 activos gráficos.
