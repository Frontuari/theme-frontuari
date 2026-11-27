# Documentación Funcional — iDempiere Frontuari Theme (`net.frontuari.theme`)

## 1. Control de Versiones del Documento

| Versión | Fecha | Autor | Descripción de Cambios |
|---|---|---|---|
| `v1.0.0` | `2026-11-27` | Frontuari, C.A. | Emisión inicial de la documentación funcional del tema visual *Frontuari Prime* (`net.frontuari.theme` `12.0.0.qualifier`) para iDempiere v12, basada en auditoría de `FTUHeaderPanel`, plantillas ZUL/CSS y `2Pack_1.0.0_SysConfigTheme.zip`. |

---

## 2. Alcance Funcional y Casos de Uso

El fragmento **`net.frontuari.theme`** dota a la interfaz web ZK de iDempiere v12 del tema visual corporativo **`frontuari` (*Frontuari Prime*)**, ofreciendo una experiencia de usuario renovada sin alterar la lógica transaccional ni los datos del ERP.

### Casos de Uso Principales
1. **Personalización Corporativa del Portal ERP:** Aplica la identidad visual Frontuari (paleta, tipografía, iconos, login, escritorio, ventanas, grillas, dashboards KPI, calendario y hojas de cálculo Keikai).
2. **Cambio Dinámico de Modo Claro / Modo Oscuro:** Permite a cada usuario alternar en un clic entre modo claro y modo oscuro desde la barra superior del escritorio, conservando su preferencia en el navegador (`localStorage`) entre sesiones.
3. **Soporte Multi-Compañía de Logotipos:** Respeta el logotipo web configurado por compañía (`AD_ClientInfo.LogoWeb_ID` / `ThemeManager.getClientWebLogo()`) sin deformar su relación de aspecto, o conmuta automáticamente el logotipo predeterminado de cabecera entre su versión clara y oscura (`header-logo.png` ↔ `header-logo-dark.png`).
4. **Uso Responsivo en Escritorio y Dispositivos Móviles:** Restaura limpiamente el tamaño del escritorio tras colapsar/expandir la barra superior y adapta la cabecera a dos filas en dispositivos móviles (`FTUHeaderPanel`).
5. **Identificación de Ambiente en Cabecera:** Muestra un aviso de entorno/estado (ej. *Ambiente de Pruebas / Producción*) en la barra superior mediante `ZK_DESKTOP_HEADER_MESSAGE_VALUE`.

---

## 3. Prerrequisitos y Parametrización Inicial en iDempiere

### 3.1 Diccionario de Aplicación
- Este plugin **no añade ventanas, pestañas, campos, tablas ni procesos nuevos** en el Diccionario de Aplicación.
- Su única configuración en base de datos corresponde a los registros de **System Configurator (`AD_SysConfig`)** contenidos en `META-INF/2Pack_1.0.0_SysConfigTheme.zip`.

### 3.2 Configuración de `MSysConfig` (Nivel `System`)

Importar `META-INF/2Pack_1.0.0_SysConfigTheme.zip` en la ventana **Pack In** (como `System Administrator`), o verificar/crear manualmente en **System Configurator** los siguientes valores:

| Variable `AD_SysConfig` | Valor Recomendado / Provisionado | Nivel | Efecto Funcional |
|---|---|---|---|
| `ZK_THEME` | `frontuari` | `System` | Selecciona el tema visual *Frontuari Prime* para todos los usuarios. |
| `ZK_LOGO_LARGE` | `~./theme/frontuari/images/login-logo.png` | `System` | Imagen de logotipo en la pantalla de inicio de sesión (`142x133 px`). |
| `ZK_LOGO_SMALL` | `~./theme/frontuari/images/header-logo.png` | `System` | Imagen de logotipo por defecto en cabecera modo claro (`100x20 px`); cambia automáticamente a `header-logo-dark.png` en modo oscuro. |
| `ZK_BROWSER_TITLE` | `ERP iDempiere Powered By frontuari` | `System` | Título visible en la pestaña del navegador web. |
| `ZK_BROWSER_ICON` | `~./theme/frontuari/images/icon.png` | `System` | Icono (favicon `16x16 px`) de la pestaña del navegador. |
| `ZK_THEME_USE_FONT_ICON_FOR_IMAGE` | `Y` (`true`, por defecto) | `System` | Usa iconos tipográficos vectoriales modernos en botones y barras de herramientas. |
| `ZK_DESKTOP_HEADER_MESSAGE_VALUE` | *(Opcional — código de `AD_Message`)* | `System` | Muestra un mensaje traducido en la cabecera junto al buscador de menú (útil para diferenciar ambientes QA/Desarrollo). |

> **Logotipo propio por Compañía (Opcional):** Si una compañía desea mostrar su propio logotipo en lugar del predeterminado de Frontuari, puede cargar su imagen en la ventana **Tenant (`AD_ClientInfo`)** campo *Logo Web*; `FTUHeaderPanel` lo detectará automáticamente y lo renderizará manteniendo su proporción original (`ftu-client-header-logo`).

### 3.3 Permisos y Roles Requeridos
- **Activación del tema:** Rol **`System Administrator`** para aplicar el `2Pack` / editar *System Configurator* y ejecutar **Cache Reset**.
- **Uso diario:** No requiere permisos especiales por rol; el tema y el botón de Modo Claro/Oscuro quedan disponibles automáticamente para todos los usuarios del sistema.

---

## 4. Manual Operativo Paso a Paso

### Activación Inicial por el Administrador
1. Verificar en la consola OSGi que el fragmento `net.frontuari.theme` esté en estado **`Resolved`** y acoplado a `org.adempiere.ui.zk`.
2. Iniciar sesión con rol **System Administrator**, abrir la ventana **Pack In** e importar `META-INF/2Pack_1.0.0_SysConfigTheme.zip` (o editar las claves `ZK_*` directamente en **System Configurator**).
3. Ejecutar **Cache Reset** en iDempiere, cerrar sesión y realizar una recarga forzada en el navegador (`Ctrl+Shift+R`) para descargar la nueva hoja de estilos y los recursos gráficos.

### Uso Diario por el Usuario Final
1. **Inicio de Sesión:** Al ingresar a la URL de iDempiere, se visualiza el portal de acceso con la identidad *Frontuari Prime* (`login.zul`).
2. **Alternar Modo Claro / Modo Oscuro:**
   - En la esquina superior derecha de la barra de cabecera (junto al panel de usuario), hacer clic en el botón **Tema claro / oscuro** (`#themeToggle`).
   - El cambio es inmediato sin perder ventanas abiertas, invierte automáticamente el logotipo predeterminado de cabecera (`header-logo.png` ↔ `header-logo-dark.png`) y queda guardado en el navegador (`localStorage`) para futuros inicios de sesión.
3. **Navegación en Móvil y Colapso de Cabecera:** Al colapsar/expandir la cabecera o acceder desde tablet/teléfono, `FTUHeaderPanel` recalcula automáticamente el espacio útil del escritorio para evitar cortes en pestañas o grillas.

### Diagnóstico de Problemas Comunes

| Síntoma | Causa Probable | Solución |
|---|---|---|
| La interfaz sigue mostrando el tema `iceblue_c` estándar | `ZK_THEME` no tiene valor `frontuari`, falta ejecutar *Cache Reset* o el fragmento no está acoplado a `org.adempiere.ui.zk`. | Verificar `ZK_THEME = frontuari`, comprobar en OSGi que `net.frontuari.theme` esté `Resolved` sobre `org.adempiere.ui.zk`, ejecutar *Cache Reset* y recargar navegador con `Ctrl+Shift+R`. |
| Los logos no aparecen tras activar `ZK_THEME = frontuari` | Se aplicó `2Pack_1.0.0_SysConfigTheme.zip` antes de acoplar el fragmento OSGi o el navegador mantiene caché antigua. | Refrescar `org.adempiere.ui.zk` (o reiniciar iDempiere) y limpiar caché del navegador. |
| El logotipo personalizado de la compañía no cambia en modo oscuro | Comportamiento intencional en `FTUHeaderPanel`: solo el logotipo predeterminado `header-logo.png` conmuta a `header-logo-dark.png`; el logotipo de compañía (`getClientWebLogo`) se conserva íntegro para respetar su marca. | Utilizar un logotipo con fondo transparente o contraste compatible con ambos modos. |

---

## 5. Glosario de Procesos, Reportes y Formatos (JasperReports)

- **Procesos Java:** Este fragmento **no define ni registra procesos ejecutables** en iDempiere.
- **Reportes y Formatos JasperReports (`.jrxml` / `.jasper`):** Este fragmento **no contiene ni modifica reportes JasperReports** ni formatos de impresión.
- **Componentes de Interfaz Incluidos:** 1 clase Java de panel ZK (`net.frontuari.theme.panel.FTUHeaderPanel`), 1 descriptor ZK (`src/metainfo/zk/lang-addon.xml`), 23 plantillas ZUL (`preference.zul`, `desktop/`, `login/`, `dashboard/`, `calendar/`), 38 archivos CSS/DSP (33 fragmentos temáticos) y 262 activos gráficos.
