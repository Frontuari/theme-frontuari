<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>

/**
 * Custom CSS Fragment for Frontuari Theme
 * Environment indicators & Palette overrides
 */

:root {
    /* Paleta Base Frontuari */
    --ftu-primary: #004b8d;
    --ftu-primary-hover: #003366;
    --ftu-accent: #ff9900;
    
    /* Colores de Ambiente */
    --env-dev-bg: #27ae60;
    --env-dev-border: #1e8449;
    --env-qa-bg: #e67e22;
    --env-qa-border: #ba6214;
    --env-prod-bg: #2980b9;
    --env-prod-border: #1c5980;
}

/* ============================================================ */
/* Estilos del Badge / Indicador de Ambiente en el Encabezado   */
/* ============================================================ */
.env-badge {
    display: inline-block;
    padding: 2px 10px;
    margin-left: 12px;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.8px;
    text-transform: uppercase;
    border-radius: 12px;
    color: #ffffff !important;
    vertical-align: middle;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.2);
    user-select: none;
    line-height: 16px;
}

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

/* ============================================================ */
/* Distintivo en la Barra Superior (Header) según el Ambiente   */
/* ============================================================ */
/* Ambiente de Desarrollo: Franja superior verde distintiva */
.desktop-header.env-dev {
    border-top: 3px solid var(--env-dev-bg) !important;
}

/* Ambiente de QA / Pruebas: Franja superior naranja distintiva */
.desktop-header.env-qa {
    border-top: 3px solid var(--env-qa-bg) !important;
}

/* Ambiente de Producción: Franja superior azul corporativa */
.desktop-header.env-prod {
    border-top: 3px solid var(--env-prod-bg) !important;
}

.desktop-header.env-custom {
    border-top: 3px solid #8e44ad !important;
}

