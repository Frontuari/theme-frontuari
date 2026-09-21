<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>

/**
 * Arichuna Dynamic Theme System - custom.css.dsp
 * Single source of truth: native CSS custom properties (--primary-color, --bg-form, ...)
 *
 * Dimensions:
 *   1. Environment [data-env="dev|qa|prod"]  -> badge + accent line (from SYSTEM_ENVIRONMENT)
 *   2. Company / Client [data-theme="dark-*|lite-*|grey|lightning-cloud|summer-midnight"]
 *      -> full palette swap (default = lite-red, the Arichuna corporate identity)
 *
 * The host (FTUHeaderPanel / DefaultDesktop) injects the attributes on <body>.
 * Legacy .env-* classes added by FTUHeaderPanel remain supported.
 */

/* ==========================================================================
   0. BASE / DEFAULT TOKENS
   Arichuna corporate identity (no [data-theme] or [data-theme="lite-red"])
   ========================================================================== */
:root,
[data-theme] {
    --primary-color:    #a7353a;                /* Rojo Corporativo Arichuna        */
    --primary-hover:    #c04a50;
    --bg-form:          #f8fafd;
    --bg-mandatory:     rgba(167, 53, 58, .08);
    --border-mandatory: #a7353a;
    --text-main:        #24292e;
    --badge-env-bg:     #a7353a;
    --badge-env-border: #8b252a;
    --env-accent:       #a7353a;

    /* Legacy Arichuna tokens (kept for backward compatibility) */
    --arichuna-primary:      #a7353a;
    --arichuna-primary-hover:#8b252a;
    --arichuna-navy:         #09467a;
    --arichuna-navy-hover:   #07345b;
    --arichuna-accent:       #f4bd0b;
    --arichuna-header-bg:    #e1edf4;
    --arichuna-light-bg:     #fdf2f2;
    --env-dev-bg:            #27ae60;
    --env-dev-border:        #1e8449;
    --env-qa-bg:             #e67e22;
    --env-qa-border:         #ba6214;
    --env-prod-bg:           #a7353a;
    --env-prod-border:       #8b252a;
}

body[data-env],
body[data-theme] {
    background: var(--bg-form);
    color: var(--text-main);
}

/* ==========================================================================
   4. SPECIAL THEMES  [data-theme="grey|lightning-cloud|summer-midnight"]
   ========================================================================== */

/* ---- GREY : monochromatic & elegant ------------------------------------ */
[data-theme="grey"] {
    --primary-color:    #6c757d;
    --primary-hover:    #848d96;
    --bg-form:          #f6f7f9;
    --bg-mandatory:     rgba(108, 117, 125, .08);
    --border-mandatory: #6c757d;
    --text-main:        #212529;
    --badge-env-bg:     #6c757d;
    --badge-env-border: #4d545c;
}

/* ---- LIGHTNING CLOUD : storm grey + electric blue ----------------------- */
[data-theme="lightning-cloud"] {
    --primary-color:    #2f80ed;
    --primary-hover:    #5da3f5;
    --bg-form:          #dde3ea;
    --bg-mandatory:     rgba(47, 128, 237, .10);
    --border-mandatory: #2f80ed;
    --text-main:        #1f2937;
    --badge-env-bg:     #2f80ed;
    --badge-env-border: #1f5fae;
}

/* ---- SUMMER MIDNIGHT : deep night blue + gold/neon yellow accents ------- */
[data-theme="summer-midnight"] {
    --primary-color:    #f4c51e;
    --primary-hover:    #ffd94a;
    --bg-form:          #0d1b2a;
    --bg-mandatory:     rgba(244, 197, 30, .10);
    --border-mandatory: #f4c51e;
    --text-main:        #e8eaf6;
    --badge-env-bg:     #f4c51e;
    --badge-env-border: #b89715;
}

/* ==========================================================================
   3. LIGHT THEMES (LITE)  [data-theme="lite-*"]
   light bg / dark text. lite-red = Arichuna corporate / PROD
   ========================================================================== */

[data-theme="lite-blue"] {
    --primary-color:    #2e86de;
    --primary-hover:    #5aa7ec;
    --bg-form:          #f8fafd;
    --bg-mandatory:     rgba(46, 134, 222, .08);
    --border-mandatory: #2e86de;
    --text-main:        #24292e;
    --badge-env-bg:     #2e86de;
    --badge-env-border: #1f63a2;
}

[data-theme="lite-cyan"] {
    --primary-color:    #17a2b8;
    --primary-hover:    #35c1d6;
    --bg-form:          #f8fafd;
    --bg-mandatory:     rgba(23, 162, 184, .08);
    --border-mandatory: #17a2b8;
    --text-main:        #24292e;
    --badge-env-bg:     #17a2b8;
    --badge-env-border: #0f7383;
}

[data-theme="lite-green"] {
    --primary-color:    #2ecc71;
    --primary-hover:    #54d98e;
    --bg-form:          #f8fafd;
    --bg-mandatory:     rgba(46, 204, 113, .08);
    --border-mandatory: #2ecc71;
    --text-main:        #24292e;
    --badge-env-bg:     #2ecc71;
    --badge-env-border: #1d9c52;
}

[data-theme="lite-purple"] {
    --primary-color:    #9b59b6;
    --primary-hover:    #b479c9;
    --bg-form:          #f8fafd;
    --bg-mandatory:     rgba(155, 89, 182, .08);
    --border-mandatory: #9b59b6;
    --text-main:        #24292e;
    --badge-env-bg:     #9b59b6;
    --badge-env-border: #70318a;
}

/* lite-red = Arichuna corporate identity */
[data-theme="lite-red"] {
    --primary-color:    #a7353a;
    --primary-hover:    #c04a50;
    --bg-form:          #fdfafa;
    --bg-mandatory:     rgba(167, 53, 58, .08);
    --border-mandatory: #a7353a;
    --text-main:        #2d1f20;
    --badge-env-bg:     #a7353a;
    --badge-env-border: #8b252a;
}

[data-theme="lite-yellow"] {
    --primary-color:    #d4a017;
    --primary-hover:    #e6b84a;
    --bg-form:          #fdfcf7;
    --bg-mandatory:     rgba(212, 160, 23, .08);
    --border-mandatory: #d4a017;
    --text-main:        #3a331f;
    --badge-env-bg:     #d4a017;
    --badge-env-border: #9d7814;
}

/* ==========================================================================
   2. DARK THEMES  [data-theme="dark-*"]
   anthracite bg / light text / accent = color of the name
   ========================================================================== */

[data-theme="dark-blue"] {
    --primary-color:    #2e86de;
    --primary-hover:    #5aa7ec;
    --bg-form:          #171b22;
    --bg-mandatory:     rgba(46, 134, 222, .12);
    --border-mandatory: #2e86de;
    --text-main:        #e6e9ef;
    --badge-env-bg:     #2e86de;
    --badge-env-border: #1f63a2;
}

[data-theme="dark-cyan"] {
    --primary-color:    #17a2b8;
    --primary-hover:    #35c1d6;
    --bg-form:          #171b22;
    --bg-mandatory:     rgba(23, 162, 184, .12);
    --border-mandatory: #17a2b8;
    --text-main:        #e6e9ef;
    --badge-env-bg:     #17a2b8;
    --badge-env-border: #0f7383;
}

[data-theme="dark-green"] {
    --primary-color:    #2ecc71;
    --primary-hover:    #54d98e;
    --bg-form:          #171b22;
    --bg-mandatory:     rgba(46, 204, 113, .12);
    --border-mandatory: #2ecc71;
    --text-main:        #e6e9ef;
    --badge-env-bg:     #2ecc71;
    --badge-env-border: #1d9c52;
}

[data-theme="dark-purple"] {
    --primary-color:    #9b59b6;
    --primary-hover:    #b479c9;
    --bg-form:          #171b22;
    --bg-mandatory:     rgba(155, 89, 182, .12);
    --border-mandatory: #9b59b6;
    --text-main:        #e6e9ef;
    --badge-env-bg:     #9b59b6;
    --badge-env-border: #70318a;
}

[data-theme="dark-red"] {
    --primary-color:    #c0392b;
    --primary-hover:    #e06050;
    --bg-form:          #171b22;
    --bg-mandatory:     rgba(192, 57, 43, .12);
    --border-mandatory: #c0392b;
    --text-main:        #e6e9ef;
    --badge-env-bg:     #c0392b;
    --badge-env-border: #8f2a20;
}

[data-theme="dark-yellow"] {
    --primary-color:    #f1c40f;
    --primary-hover:    #f7dc6f;
    --bg-form:          #171b22;
    --bg-mandatory:     rgba(241, 196, 15, .14);
    --border-mandatory: #f1c40f;
    --text-main:        #e6e9ef;
    --badge-env-bg:     #f1c40f;
    --badge-env-border: #b89a0b;
}

/* ==========================================================================
   1. ENVIRONMENT SELECTORS  [data-env="dev|qa|prod"]
   Same specificty, placed AFTER theme blocks so the badge always reflects
   the real environment. Legacy classes (.env-dev / .env-badge-*) supported.
   ========================================================================== */

[data-env="dev"] {
    --badge-env-bg:    #2eb872;
    --badge-env-border:#1f9957;
    --env-accent:      #2eb872;
    --env-dev-bg:      #2eb872;
    --env-dev-border:  #1f9957;
}

[data-env="qa"] {
    --badge-env-bg:    #f2a007;
    --badge-env-border:#cf8705;
    --env-accent:      #f2a007;
    --env-qa-bg:       #f2a007;
    --env-qa-border:   #cf8705;
}

[data-env="prod"] {
    --badge-env-bg:    #a7353a;
    --badge-env-border:#8b252a;
    --env-accent:      #a7353a;
    --env-prod-bg:     #a7353a;
    --env-prod-border: #8b252a;
}

/* ==========================================================================
   APPLICATION TO ZK COMPONENTS (what it paints)
   ========================================================================== */

/* Formularios ZK */
.z-window, .z-box, .z-panel-content, .z-tabpanel {
    background: var(--bg-form);
    color: var(--text-main);
}

/* Campos obligatorios: fondo sutil + borde del color principal */
input[required],
.z-textbox:required,
.z-combobox[required] input,
.z-datebox[required] input,
.z-decimalbox[required] input {
    background: var(--bg-mandatory);
    border: 1px solid var(--border-mandatory) !important;
}

input[required]:focus,
.z-textbox:required:focus {
    border-color: var(--primary-hover) !important;
    box-shadow: 0 0 0 2px var(--bg-mandatory);
}

/* Botones primarios */
.btn-primary, .z-button.btn-primary, .login-btn, .z-button {
    background: var(--primary-color) !important;
    border-color: var(--primary-color) !important;
    color: #ffffff !important;
}

.btn-primary:hover, .z-button.btn-primary:hover, .login-btn:hover, .z-button:hover {
    background: var(--primary-hover) !important;
    border-color: var(--primary-hover) !important;
}

/* Luz de temas oscuros: botones con texto seguro */
[data-theme^="dark-"] .z-button,
[data-theme="summer-midnight"] .z-button {
    color: #fff !important;
}

[data-theme="dark-yellow"] .z-button,
[data-theme="summer-midnight"] .z-button {
    color: #171b22 !important;
}

/* ============================================================ */
/* Barra Superior / Header Arichuna                            */
/* ============================================================ */
.desktop-north {
    background-color: var(--arichuna-header-bg) !important;
    border-bottom: 1px solid #b8d4e4 !important;
}

.desktop-header {
    background-color: var(--arichuna-header-bg) !important;
    height: 46px;
}

.desktop-header-popup,
.desktop-header-popup > .z-window-content {
    background-color: var(--arichuna-header-bg) !important;
}

.desktop-header-font {
    color: #2c3e50 !important;
}

.desktop-header-username {
    color: var(--arichuna-navy) !important;
    font-weight: 700;
}

.desktop-user-panel .z-toolbarbutton:hover,
.desktop-header-username:hover {
    background: rgba(9, 70, 122, 0.1) !important;
    color: var(--arichuna-navy) !important;
    border-radius: 4px;
}

/* ============================================================ */
/* Estilos del Badge / Indicador de Ambiente en el Encabezado   */
/* ============================================================ */
.env-badge {
    display: inline-block;
    padding: 3px 12px;
    margin-left: 8px;
    margin-right: 8px;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.8px;
    text-transform: uppercase;
    border-radius: 12px;
    background-color: var(--badge-env-bg) !important;
    border: 1px solid var(--badge-env-border) !important;
    color: #ffffff !important;
    vertical-align: middle;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.25);
    user-select: none;
    line-height: 16px;
    white-space: nowrap;
}

/* Legacy classes (FTUHeaderPanel) */
.env-badge-dev {
    background-color: var(--env-dev-bg) !important;
    border: 1px solid var(--env-dev-border) !important;
}

.env-badge-qa {
    background-color: var(--env-qa-bg) !important;
    border: 1px solid var(--env-qa-border) !important;
}

.env-badge-prod {
    background-color: var(--env-prod-bg) !important;
    border: 1px solid var(--env-prod-border) !important;
}

.env-badge-custom {
    background-color: #8e44ad !important;
    border: 1px solid #71368a !important;
}

/* Franja superior según el Ambiente */
.desktop-header.env-dev {
    border-top: 4px solid var(--env-dev-bg) !important;
}

.desktop-header.env-qa {
    border-top: 4px solid var(--env-qa-bg) !important;
}

.desktop-header.env-prod {
    border-top: 4px solid var(--env-prod-bg) !important;
}

.desktop-header.env-custom {
    border-top: 4px solid #8e44ad !important;
}

[data-env="dev"] .desktop-header {
    border-top: 4px solid var(--env-accent) !important;
}

[data-env="qa"] .desktop-header {
    border-top: 4px solid var(--env-accent) !important;
}

[data-env="prod"] .desktop-header {
    border-top: 4px solid var(--env-accent) !important;
}

/* ============================================================ */
/* Panel Lateral Izquierdo (Menú, Favoritos, Recientes)         */
/* ============================================================ */
.desktop-left-column {
    background-color: #f6fafe !important;
    border-right: 1px solid #c6d1cd !important;
}

.desktop-left-column .z-treecell-selected,
.desktop-left-column .z-treerow-selected,
.desktop-left-column .z-listitem-selected {
    background-color: var(--arichuna-light-bg) !important;
    color: var(--arichuna-primary) !important;
    font-weight: 600;
    border-left: 3px solid var(--arichuna-primary) !important;
}

/* ============================================================ */
/* Acentos Corporativos Arichuna                                */
/* ============================================================ */
.login-box-header-txt {
    color: var(--primary-color) !important;
}

.z-tab-selected .z-tab-text {
    color: var(--primary-color) !important;
    font-weight: 700;
}

.z-tab-selected {
    border-bottom: 3px solid var(--primary-color) !important;
}

.z-progressmeter-image {
    background-color: var(--primary-color) !important;
}

.z-checkbox input:checked + label::before,
.z-checkbox input:checked + span::before {
    background-color: var(--primary-color) !important;
    border-color: var(--primary-color) !important;
}

/* ============================================================ */
/* Sobrescritura de Estilos Base a Paleta Dinámica              */
/* ============================================================ */

/* 1. Fondo General del Escritorio (Elimina el celeste de iceblue) */
html, body, .desktop-center, .desktop-layout, .z-borderlayout {
    background-color: var(--bg-form) !important;
}

/* 2. Barra de Herramientas / Toolbar */
.action-toolbar, .adwindow-toolbar, .toolbar, .dep-toolbar {
    background: #ffffff !important;
    border-bottom: 2px solid #e2e8f0 !important;
}

.action-toolbar .z-toolbarbutton:hover,
.adwindow-toolbar .z-toolbarbutton:hover {
    background-color: var(--arichuna-light-bg) !important;
    border-radius: 4px;
}

/* 3. Cabecera de Tablas y Rejillas (Grid) */
.z-columns-bar, .z-column {
    background-color: var(--primary-color) !important;
    color: #ffffff !important;
    border-color: var(--primary-hover) !important;
}

.z-column-content, .z-column-content label {
    color: #ffffff !important;
    font-weight: 600 !important;
}

.z-row:hover > .z-row-inner {
    background-color: var(--arichuna-light-bg) !important;
}

/* 4. Panel Lateral Izquierdo (Menú, Favoritos, Recientes) */
.desktop-left-column, .z-west-header {
    background-color: #ffffff !important;
    border-right: 1px solid #dce4ec !important;
}

.z-west-header {
    color: var(--primary-color) !important;
    font-weight: bold !important;
    background: #eef4f9 !important;
}

/* 5. Títulos de Ventanas y Formularios */
.adwindow-north, .z-window-header {
    background-color: #ffffff !important;
    color: var(--primary-color) !important;
}

/* 6. Indicadores Prominentes de Ambiente en Cabecera */
.desktop-header.env-dev {
    border-top: 5px solid var(--env-dev-bg) !important;
    background-color: #ebfaf1 !important;
}

.desktop-header.env-qa {
    border-top: 5px solid var(--env-qa-bg) !important;
    background-color: #fef5ec !important;
}

.desktop-header.env-prod {
    border-top: 5px solid var(--env-prod-bg) !important;
    background-color: #fdf2f2 !important;
}

.desktop-header.env-custom {
    border-top: 5px solid #8e44ad !important;
    background-color: #f5eef8 !important;
}

/* Temas oscuros: fondo general coherente */
[data-theme^="dark-"] .action-toolbar,
[data-theme^="dark-"] .adwindow-toolbar,
[data-theme^="dark-"] .desktop-left-column,
[data-theme^="dark-"] .adwindow-north,
[data-theme^="dark-"] .z-window-header,
[data-theme="summer-midnight"] .action-toolbar,
[data-theme="summer-midnight"] .adwindow-toolbar,
[data-theme="summer-midnight"] .desktop-left-column,
[data-theme="summer-midnight"] .adwindow-north,
[data-theme="summer-midnight"] .z-window-header {
    background: var(--bg-form) !important;
    color: var(--text-main) !important;
    border-color: var(--bg-mandatory) !important;
}