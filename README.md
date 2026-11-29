# iDempiere Frontuari Theme — Frontuari Prime (`net.frontuari.theme`)

## 1. Identificación del Bundle

| Atributo | Valor |
|---|---|
| **Nombre Comercial** | iDempiere Frontuari Theme — Tema Visual *Frontuari Prime* (Modo Claro / Oscuro) |
| **Nombre Técnico (`Bundle-SymbolicName`)** | `net.frontuari.theme` |
| **Tipo de Bundle OSGi** | **Fragmento OSGi** (`Fragment-Host: org.adempiere.ui.zk`, `Eclipse-BundleShape: dir`) |
| **Versión Actual** | `12.0.0.qualifier` (`MANIFEST.MF`) / `12.0.0-SNAPSHOT` (`pom.xml` heredado del parent) |
| **Proveedor (`Bundle-Vendor`)** | Frontuari, C.A. (<https://frontuari.net>) |
| **Compatibilidad Verificada** | iDempiere v12 (`org.idempiere.parent`), Java 17 (`JavaSE-17`), Apache Felix / Equinox OSGi, ZK Web UI |
| **Paquetes Importados (`Import-Package`)** | `org.zkoss.image` |
| **Licencia** | GNU General Public License v2 (GPL-2.0) |

**Propósito Ejecutivo:**  
`net.frontuari.theme` es un **fragmento OSGi** acoplado al cliente web ZK de iDempiere (`org.adempiere.ui.zk`) que provee el tema visual corporativo **`frontuari` (*Frontuari Prime*)** para iDempiere v12. Moderniza integralmente la interfaz de usuario del ERP mediante 33 fragmentos CSS modulares (`.css.dsp`), 23 plantillas ZUL (login, escritorio, cabecera, dashboard y calendario), 262 activos gráficos, soporte nativo de **alternancia Modo Claro / Modo Oscuro (`window.ftuTheme`)** persistido en `localStorage`, gestión inteligente de logotipos multi-compañía sin distorsión (`FTUHeaderPanel`) y diseño adaptable (*responsive*) para escritorio y dispositivos móviles.

---

## 2. Valor Funcional sobre iDempiere ERP

### Problemas de Negocio que Resuelve
- **Identidad corporativa y experiencia de usuario moderna:** Reemplaza el tema estándar `iceblue_c` de iDempiere v12 por una interfaz moderna y consistente en ventanas AD, grillas, pestañas, procesos, dashboards, ventanas de información, formularios, calendario y hojas de cálculo Keikai.
- **Modo Claro / Modo Oscuro dinámico sin recargar sesión:** Incorpora un botón de alternancia directa (`#themeToggle`) en la barra superior (`header.zul`), controlado por el motor cliente `window.ftuTheme` en `preference.zul`, que guarda la preferencia en `localStorage` y conmuta automáticamente tanto los estilos CSS como el logotipo de cabecera (`header-logo.png` ↔ `header-logo-dark.png`).
- **Logotipos multi-compañía (multi-tenant) y usabilidad móvil:** La clase `FTUHeaderPanel` detecta si la compañía posee un logotipo web propio (`ThemeManager.getClientWebLogo()`), aplicándole clases de ajuste de proporción (`ftu-client-header-logo`), o utiliza el logotipo por defecto con soporte claro/oscuro (`ftu-default-header-logo`), además de recalcular el layout `.desktop-layout` en cambios de tamaño, colapso/expansión de cabecera y pantallas móviles de dos filas.

### Flujos Operativos Estándar Modificados o Extendidos
1. **Pantalla de Inicio de Sesión (`zul/login/*`):** Personaliza el layout de autenticación, logotipo corporativo (`login-logo.png`), panel informativo, enlaces y versión.
2. **Cabecera y Escritorio Principal (`zul/desktop/header.zul`, `desktop.zul`, `FTUHeaderPanel`):** Sustituye `HeaderPanel` por `net.frontuari.theme.panel.FTUHeaderPanel`, añadiendo el botón de cambio de tema (`themeToggle`) con tooltips bilingües (ES/EN), mensaje de estado del sistema (`ZK_DESKTOP_HEADER_MESSAGE_VALUE`) y redimensionamiento automático.
3. **Dashboard, Calendario y Preferencias (`zul/dashboard/*`, `zul/calendar/*`, `preference.zul`):** Aplica estilos modernos a widgets KPI, actividades, favoritos, tareas en ejecución, vistas y calendario, e inyecta el soporte de iconos tipográficos (`ZK_THEME_USE_FONT_ICON_FOR_IMAGE`).

---

## 3. Arquitectura y Estructura del Plugin

### Estructura Real de Directorios y Recursos (1 clase Java + 33 fragmentos CSS + 23 ZUL + 262 imágenes)

```text
theme-frontuari/
├── README.md                                       # Documentación técnica del fragmento
├── doc/                                            # Documentación funcional versionada
│   ├── net.frontuari.theme_v1.0.0.md
│   └── net.frontuari.theme_v1.0.1.md
├── META-INF/
│   ├── MANIFEST.MF                                 # Fragment-Host: org.adempiere.ui.zk
│   └── 2Pack_1.0.0_SysConfigTheme.zip              # 2Pack manual con 5 variables AD_SysConfig de tema
├── documentation/
│   └── simplexlatam_theme.pdf                      # Documento de referencia de diseño previo
├── plugins/
│   └── net.frontuari.theme_12.0.0.202501160906.jar # Artefacto compilado histórico en repositorio
├── build.properties
├── pom.xml                                         # Build Maven/Tycho (eclipse-plugin)
└── src/
    ├── metainfo/zk/
    │   └── lang-addon.xml                          # Registro ZK addon "frontuari theme" (v202611231030)
    ├── net/frontuari/theme/panel/
    │   └── FTUHeaderPanel.java                     # Subclase de HeaderPanel (logos, toggle tema, resize móvil)
    └── web/theme/frontuari/
        ├── preference.zul                          # Motor JS window.ftuTheme (Light/Dark) + font icons
        ├── css/
        │   ├── theme.css.dsp, header-logo-compat.css, themeie/thememoz/themesaf.css.dsp
        │   └── fragment/ (33 archivos .css.dsp)    # variables, zk-modern-overrides, desktop, login, adwindow, grid, gadget-kpi, keikai, etc.
        ├── images/       (262 activos)             # 254 .png, 4 .svg, 2 .gif, 2 .jpg (iconos + logos claro/oscuro)
        └── zul/
            ├── desktop/  (2 .zul)                  # desktop.zul, header.zul
            ├── login/    (9 .zul)                  # login.zul, login-top/bottom/left/right/info/links, vendor-logo, version-info
            ├── dashboard/(7 .zul)                  # activities, calendar, favourites, performance, recentItems, runningJobs, views
            └── calendar/ (4 .zul + calendar.css)   # calendar.zul, calendar_mini.zul, divarrow.zul, divtab.zul
```

### Componentes OSGi y Puntos de Extensión Registrados

Este plugin es un **Fragmento OSGi** (`Fragment-Host: org.adempiere.ui.zk`) y **no define `Bundle-Activator` ni componentes Declarative Services (`OSGI-INF/*.xml`)**:

| Origen | Elemento / Clase | Punto de Extensión | Detalle |
|---|---|---|---|
| `META-INF/MANIFEST.MF` | `Fragment-Host: org.adempiere.ui.zk` | OSGi Fragment Attachment | Inyecta las rutas `/web/theme/frontuari/*`, `/metainfo/zk/lang-addon.xml` y la clase `FTUHeaderPanel` directamente en el classloader del bundle ZK de iDempiere. |
| `src/metainfo/zk/lang-addon.xml` | `addon-name: frontuari theme` | ZK Language Addon | Registra el módulo JS virtual `net.frontuari.theme` (`version="202611231030"`) para control de caché del tema. |
| `src/web/theme/frontuari/zul/desktop/header.zul` | `net.frontuari.theme.panel.FTUHeaderPanel` | `use="net.frontuari.theme.panel.FTUHeaderPanel"` | Extiende `org.adempiere.webui.panel.HeaderPanel` para gestionar logos multi-compañía, modo claro/oscuro y layout móvil. |

#### Tablas y Columnas
Este plugin **no crea ni modifica tablas ni columnas** en la base de datos de iDempiere (no contiene modelos `X_*`/`M_*`/`I_*` ni scripts DDL).

#### Observaciones de Auditoría Técnica (Evidencia en Código)
1. **`[PENDIENTE AD / 2Pack]` Aplicación manual del `2Pack`:** Al tratarse de un **Fragmento OSGi** (sin `Bundle-Activator`), el archivo `META-INF/2Pack_1.0.0_SysConfigTheme.zip` **no se importa automáticamente** al instalar el JAR; debe cargarse manualmente por la ventana *Pack In* (con rol `System Administrator`, una vez acoplado el fragmento sobre `org.adempiere.ui.zk`) o configurarse directamente en *System Configurator*.
2. **`[RESUELTO v1.0.1]` Propiedad `${revision}` en `pom.xml`:** Se declaró localmente `<properties><revision>12.0.0-SNAPSHOT</revision></properties>` en `pom.xml`, permitiendo validar y compilar el fragmento directamente con `mvn clean verify` sin requerir `-Drevision=12.0.0-SNAPSHOT`.
3. **`[RESUELTO v1.0.1]` Seguridad de tipos y ejecución ZK en `FTUHeaderPanel`:** Se sustituyó el cast directo `(Image) getFellowIfAny("logo")` por *pattern matching* seguro (`instanceof Image logoImage`) y se añadió guarda `Executions.getCurrent() != null` antes de invocar `Clients.evalJavaScript(...)` en `onCreate()` y `requestDesktopLayoutResize()`, evitando `ClassCastException` y `NullPointerException` fuera de una ejecución ZK activa.
4. **JAR precompilado versionado en el repositorio (observación informativa):** Se conserva `plugins/net.frontuari.theme_12.0.0.202501160906.jar` en el repositorio histórico sin eliminar hasta decisión explícita del equipo.

---

## 4. Variables del Sistema (`MSysConfig`)

Este plugin no define variables propietarias nuevas; utiliza y configura **7 variables estándar del core de iDempiere** (5 provisionadas por `META-INF/2Pack_1.0.0_SysConfigTheme.zip` y 2 consultadas dinámicamente desde las plantillas ZUL):

| Nombre de la Variable | Tipo / Valor por Defecto o Provisionado | Nivel (`Client`/`Org`/`System`) | Propósito y Comportamiento |
|---|---|---|---|
| `ZK_THEME` | `String` / `"frontuari"` *(en `2Pack_1.0.0`)* | `System` | Activa el tema visual `frontuari` en iDempiere Web UI. |
| `ZK_LOGO_LARGE` | `String` / `"~./theme/frontuari/images/login-logo.png"` *(en `2Pack_1.0.0`)* | `System` | Logotipo grande mostrado en la pantalla de inicio de sesión (`142x133 px`). |
| `ZK_LOGO_SMALL` | `String` / `"~./theme/frontuari/images/header-logo.png"` *(en `2Pack_1.0.0`)* | `System` | Logotipo pequeño de cabecera en modo claro (`100x20 px`); `FTUHeaderPanel` lo alterna automáticamente con `header-logo-dark.png` al pasar a modo oscuro cuando no existe logo de compañía. |
| `ZK_BROWSER_TITLE` | `String` / `"ERP iDempiere Powered By frontuari"` *(en `2Pack_1.0.0`)* | `System` | Título mostrado en la pestaña del navegador web. |
| `ZK_BROWSER_ICON` | `String` / `"~./theme/frontuari/images/icon.png"` *(en `2Pack_1.0.0`)* | `System` | Favicon (`16x16 px`) del navegador web. |
| `ZK_THEME_USE_FONT_ICON_FOR_IMAGE` | `Boolean` / `true` *(leído en `preference.zul:89`)* | `System` | Habilita el renderizado con iconos tipográficos (*Font Icons*) en lugar de imágenes bitmap clásicas. |
| `ZK_DESKTOP_HEADER_MESSAGE_VALUE` | `String` / *(sin defecto, leído en `header.zul:9`)* | `System` | Clave de `AD_Message` traducida y mostrada en el badge `.systemStatus` de la barra superior del escritorio. |

---

## 5. Compilación y Empaquetado (Build)

El fragmento se compila con **Maven + Tycho** (`<packaging>eclipse-plugin</packaging>`), heredando de `org.idempiere:org.idempiere.parent` ubicado en `../../../idempiere-release12/org.idempiere.parent/pom.xml`.

### Comandos de Compilación

```bash
cd /opt/Development/frontuari-plugins/iD12/theme-frontuari
mvn clean verify
```

### Artefactos Generados
- **Fragmento OSGi:** `target/net.frontuari.theme-12.0.0-SNAPSHOT.jar`
- **Fuentes empaquetadas:** `target/net.frontuari.theme-12.0.0-SNAPSHOT-sources.jar`
- **Paquete `2Pack` incluido:** `META-INF/2Pack_1.0.0_SysConfigTheme.zip` *(aplicación manual vía Pack In)*.

---

## 6. Guía de Instalación y Despliegue en iDempiere v12

> **Importante sobre Fragmentos OSGi:** Debido a que `net.frontuari.theme` es un **Fragmento** de `org.adempiere.ui.zk`, su estado final correcto en OSGi es **`Resolved`** (nunca `Active`) y **requiere refrescar el bundle host `org.adempiere.ui.zk`** (o reiniciar el servidor iDempiere) para que ZK cargue los nuevos recursos y la clase `FTUHeaderPanel`.

### Dependencias Previas
- **Host requerido (`Fragment-Host`):** `org.adempiere.ui.zk` activo.
- **Paquete importado:** `org.zkoss.image` (provisto por los bundles ZK de iDempiere v12).

### Método A: Consola Web Apache Felix (`/osgi/system/console/bundles`)
1. Acceder a `https://<servidor>:<puerto>/osgi/system/console/bundles`.
2. Pulsar **Install/Update...**, seleccionar `target/net.frontuari.theme-12.0.0-SNAPSHOT.jar`, marcar **Refresh Packages** y confirmar (no es necesario marcar *Start*, ya que es un fragmento).
3. Localizar `net.frontuari.theme` y verificar que su estado sea **`Resolved`** y que figure como **Fragment Attached** dentro del detalle de `org.adempiere.ui.zk`.
4. Si la UI no refleja los cambios de inmediato, pulsar **Refresh** sobre `org.adempiere.ui.zk` o reiniciar el servicio iDempiere.
5. Ingresar como `System` en iDempiere y aplicar `META-INF/2Pack_1.0.0_SysConfigTheme.zip` desde la ventana **Pack In** (o configurar manualmente las 5 claves `ZK_*` en *System Configurator*), seguido de **Cache Reset** y recarga limpia del navegador (`Ctrl+Shift+R`).

### Método B: Línea de Comandos (OSGi Telnet Console — `telnet localhost 12612`)

```bash
# 1. Conectar a la consola OSGi
telnet localhost 12612

# 2. Instalar el fragmento compilado
install file:///opt/Development/frontuari-plugins/iD12/theme-frontuari/target/net.frontuari.theme-12.0.0-SNAPSHOT.jar

# 3. Verificar ID del fragmento y del bundle host ZK
ss net.frontuari.theme
ss org.adempiere.ui.zk

# 4. Refrescar el bundle host para acoplar el fragmento (NO usar 'start' en fragmentos)
refresh <id_org_adempiere_ui_zk>

# 5. Validar que el fragmento aparezca en estado RESOLVED y acoplado (Master=<id_zk>)
ss net.frontuari.theme
diag <id_net_frontuari_theme>
```

**Orden de aplicación de `2Pack`:**  
Instalar y acoplar primero el fragmento OSGi (`Resolved` sobre `org.adempiere.ui.zk`), y **después** importar manualmente `META-INF/2Pack_1.0.0_SysConfigTheme.zip` desde la ventana **Pack In** (con rol `System Administrator`) para activar `ZK_THEME = frontuari` y las rutas `~./theme/frontuari/images/*`, evitando errores de recursos no encontrados antes de acoplar el tema. Finalmente ejecutar **Cache Reset** y limpiar la caché del navegador.
