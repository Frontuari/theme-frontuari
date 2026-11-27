<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%-- Frontuari Prime C.A. — Corporate Design Tokens & Typography (Light & Dark Modes) --%>
<%-- Primary Corporate Typography: Galano Grotesque (Page 12 of Brand Manual) --%>
@font-face {
	font-family: 'Galano Grotesque';
	src: local('Galano Grotesque Light'), local('GalanoGrotesque-Light');
	font-weight: 300;
	font-style: normal;
	font-display: swap;
}
@font-face {
	font-family: 'Galano Grotesque';
	src: local('Galano Grotesque'), local('Galano Grotesque Regular'), local('GalanoGrotesque-Regular');
	font-weight: 400;
	font-style: normal;
	font-display: swap;
}
@font-face {
	font-family: 'Galano Grotesque';
	src: local('Galano Grotesque Italic'), local('GalanoGrotesque-Italic');
	font-weight: 400;
	font-style: italic;
	font-display: swap;
}
@font-face {
	font-family: 'Galano Grotesque';
	src: local('Galano Grotesque Medium'), local('GalanoGrotesque-Medium');
	font-weight: 500;
	font-style: normal;
	font-display: swap;
}
@font-face {
	font-family: 'Galano Grotesque';
	src: local('Galano Grotesque SemiBold'), local('GalanoGrotesque-SemiBold');
	font-weight: 600;
	font-style: normal;
	font-display: swap;
}
@font-face {
	font-family: 'Galano Grotesque';
	src: local('Galano Grotesque Bold'), local('GalanoGrotesque-Bold');
	font-weight: 700;
	font-style: normal;
	font-display: swap;
}
@font-face {
	font-family: 'Galano Grotesque';
	src: local('Galano Grotesque ExtraBold'), local('GalanoGrotesque-ExtraBold');
	font-weight: 800;
	font-style: normal;
	font-display: swap;
}

<%-- Secondary Corporate Typography: Corbel (Page 13 — strictly for featured headlines/subtitles/callouts) --%>
@font-face {
	font-family: 'Corbel';
	src: local('Corbel Light'), local('CorbelLight');
	font-weight: 300;
	font-style: normal;
	font-display: swap;
}
@font-face {
	font-family: 'Corbel';
	src: local('Corbel'), local('Corbel Regular');
	font-weight: 400;
	font-style: normal;
	font-display: swap;
}
@font-face {
	font-family: 'Corbel';
	src: local('Corbel Bold'), local('Corbel-Bold');
	font-weight: 700;
	font-style: normal;
	font-display: swap;
}

:root,
html[data-ftu-theme="light"] {
	color-scheme: light;

	<%-- Official Brand Palette (Manual Page 14) --%>
	--ftu-brand-blue: #0d3e84;        <%-- R13 G62 B132 --%>
	--ftu-brand-silver: #aaacad;      <%-- R170 G172 B173 --%>
	--ftu-brand-slate: #7a7c81;       <%-- R122 G124 B129 --%>

	<%-- Typography Families (Manual Pages 12 & 13) --%>
	--ftu-font-sans: 'Galano Grotesque', 'Plus Jakarta Sans', 'Montserrat', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
	--ftu-font-display: 'Corbel', 'Galano Grotesque', 'Plus Jakarta Sans', sans-serif;

	<%-- Interactive Brand Tokens --%>
	--ftu-primary: #0d3e84;
	--ftu-primary-hover: #134ea3;
	--ftu-primary-active: #092c61;
	--ftu-brand-text: #0d3e84;
	--ftu-accent-cyan: #1d78c4;
	--ftu-primary-soft: rgba(13, 62, 132, 0.08);
	--ftu-primary-soft-strong: rgba(13, 62, 132, 0.14);
	--ftu-primary-border: #9dbbe5;
	--ftu-focus-ring: rgba(13, 62, 132, 0.22);

	<%-- Surfaces & Backgrounds (Official Neutral & Porcelain Surfaces, Pages 1, 4, 20) --%>
	--ftu-bg-app: #edf2f8;
	--ftu-bg-canvas: #f4f7fb;
	--ftu-bg-surface: #ffffff;
	--ftu-bg-surface-elevated: #ffffff;
	--ftu-bg-surface-subtle: #f7f9fc;
	--ftu-bg-surface-muted: #edf1f6;
	--ftu-bg-input: #ffffff;
	--ftu-input-focus-bg: #f9fbff;
	--ftu-input-border: #cfd7e3;
	--ftu-bg-input-readonly: #edf1f6;
	--ftu-input-readonly-border: #e4e9f1;
	--ftu-text-readonly: #141c2b;
	--ftu-header-bg: linear-gradient(180deg, #ffffff 0%, #f7f9fd 100%);
	--ftu-header-border: #dde4ef;
	--ftu-sidebar-bg: #f6f9fd;

	<%-- Tab Strip & Card-Tab Separation Tokens --%>
	--ftu-tabstrip-bg: #e2eaf6;
	--ftu-tab-inactive-bg: #eef3fb;
	--ftu-tab-inactive-hover-bg: #dce8fa;
	--ftu-tab-border: #b6c6de;
	--ftu-tab-active-bg: #ffffff;
	--ftu-tab-active-border: #7da6e0;

	<%-- Login Showcase Canvas & Sidebar (Manual Pages 1, 2, 20, 22) --%>
	--ftu-login-stage-image: url("${c:encodeURL('~./theme/frontuari/images/login-bg-light.jpg')}");
	--ftu-login-canvas-bg:
		radial-gradient(circle at 18% 18%, rgba(29, 120, 196, 0.10) 0%, transparent 48%),
		radial-gradient(circle at 88% 82%, rgba(13, 62, 132, 0.09) 0%, transparent 52%),
		linear-gradient(135deg, #f5f8fc 0%, #e6eef8 100%);
	--ftu-login-west-bg:
		radial-gradient(circle at 15% 15%, rgba(56, 162, 224, 0.34) 0%, transparent 55%),
		radial-gradient(circle at 85% 90%, rgba(7, 25, 58, 0.70) 0%, transparent 60%),
		linear-gradient(155deg, #092b60 0%, #0d3e84 52%, #1558a6 100%);

	<%-- Text & Ink Hierarchy --%>
	--ftu-text-primary: #141c2b;
	--ftu-text-secondary: #475569;
	--ftu-text-muted: #7a7c81;
	--ftu-text-disabled: #9ca3af;
	--ftu-text-on-primary: #ffffff;

	<%-- Borders & Dividers --%>
	--ftu-border-subtle: #e4e9f1;
	--ftu-border-default: #cfd7e3;
	--ftu-border-strong: #aaacad;
	--ftu-grid-vline: #eef2f7;

	<%-- Tables, Grids & Rows --%>
	--ftu-table-header-bg: #eef3fa;
	--ftu-table-header-hover: #e1ebf8;
	--ftu-table-header-text: #1e293b;
	--ftu-table-header-border: #d5dfed;
	--ftu-row-alt-bg: #fbfcfe;
	--ftu-row-hover-bg: #eef4fc;
	--ftu-row-selected-bg: #dde9fa;
	--ftu-row-highlight-bg: #e4effd;

	<%-- Buttons --%>
	--ftu-btn-primary-bg: linear-gradient(180deg, #12499a 0%, #0d3e84 100%);
	--ftu-btn-primary-hover: linear-gradient(180deg, #1756b3 0%, #104694 100%);
	--ftu-btn-primary-active: #092c61;
	--ftu-btn-secondary-bg: #f3f6fa;
	--ftu-btn-secondary-hover: #e6ecf4;
	--ftu-btn-secondary-border: #cfd7e3;

	<%-- Semantic Feedback --%>
	--ftu-danger: #dc2626;
	--ftu-danger-soft: #fef2f2;
	--ftu-mandatory-label: #c81e1e;
	--ftu-success: #15803d;
	--ftu-success-soft: #f0fdf4;
	--ftu-warning: #d97706;
	--ftu-warning-soft: #fffbeb;

	<%-- Elevations & Radii --%>
	--ftu-shadow-xs: 0 1px 2px rgba(13, 30, 62, 0.05);
	--ftu-shadow-sm: 0 2px 8px rgba(13, 30, 62, 0.07), 0 1px 2px rgba(13, 30, 62, 0.04);
	--ftu-shadow-md: 0 8px 24px rgba(13, 30, 62, 0.10), 0 2px 6px rgba(13, 30, 62, 0.05);
	--ftu-shadow-lg: 0 20px 46px rgba(9, 24, 52, 0.14), 0 4px 12px rgba(9, 24, 52, 0.06);
	--ftu-modal-backdrop: rgba(11, 22, 44, 0.42);

	--ftu-radius-xs: 4px;
	--ftu-radius-sm: 6px;
	--ftu-radius-md: 8px;
	--ftu-radius-lg: 12px;
	--ftu-radius-xl: 16px;
	--ftu-radius-pill: 9999px;

	--ftu-scrollbar-thumb: rgba(122, 124, 129, 0.35);
	--ftu-scrollbar-thumb-hover: rgba(13, 62, 132, 0.55);
}

<%-- Frontuari Prime Dark Mode (Inspired by Corporate Dark Gradients, Pages 12, 13 & 20) --%>
html[data-ftu-theme="dark"] {
	color-scheme: dark;

	--ftu-primary: #2568c4;
	--ftu-primary-hover: #3278d8;
	--ftu-primary-active: #1b529e;
	--ftu-brand-text: #68aaff;
	--ftu-accent-cyan: #38bdf8;
	--ftu-primary-soft: rgba(96, 165, 250, 0.14);
	--ftu-primary-soft-strong: rgba(96, 165, 250, 0.24);
	--ftu-primary-border: #3867a8;
	--ftu-focus-ring: rgba(104, 170, 255, 0.28);

	--ftu-bg-app: #0b111d;
	--ftu-bg-canvas: #0f1726;
	--ftu-bg-surface: #152033;
	--ftu-bg-surface-elevated: #1b2940;
	--ftu-bg-surface-subtle: #121c2d;
	--ftu-bg-surface-muted: #101827;
	--ftu-bg-input: #09111f;
	--ftu-input-focus-bg: #0f1d35;
	--ftu-input-border: #436496;
	--ftu-bg-input-readonly: #243349;
	--ftu-input-readonly-border: #364966;
	--ftu-text-readonly: #cbd5e1;
	--ftu-header-bg: linear-gradient(180deg, #131e31 0%, #0f1828 100%);
	--ftu-header-border: #22314a;
	--ftu-sidebar-bg: #111a2b;

	<%-- Tab Strip & Card-Tab Separation Tokens (Dark Mode) --%>
	--ftu-tabstrip-bg: #0b1220;
	--ftu-tab-inactive-bg: #131f33;
	--ftu-tab-inactive-hover-bg: #1b2d49;
	--ftu-tab-border: #324a70;
	--ftu-tab-active-bg: #1f3557;
	--ftu-tab-active-border: #558ee0;

	--ftu-login-stage-image: url("${c:encodeURL('~./theme/frontuari/images/login-bg-dark.jpg')}");
	--ftu-login-canvas-bg:
		radial-gradient(circle at 20% 20%, rgba(29, 120, 196, 0.16) 0%, transparent 50%),
		radial-gradient(circle at 85% 85%, rgba(13, 62, 132, 0.22) 0%, transparent 55%),
		linear-gradient(135deg, #090f1a 0%, #101a2c 100%);
	--ftu-login-west-bg:
		radial-gradient(circle at 15% 15%, rgba(45, 145, 214, 0.26) 0%, transparent 55%),
		radial-gradient(circle at 85% 90%, rgba(4, 10, 24, 0.85) 0%, transparent 60%),
		linear-gradient(155deg, #071938 0%, #0b2f66 52%, #0d3e84 100%);

	--ftu-text-primary: #e8eef7;
	--ftu-text-secondary: #b4c0d3;
	--ftu-text-muted: #9aa5b8;
	--ftu-text-disabled: #5c697e;
	--ftu-text-on-primary: #ffffff;

	--ftu-border-subtle: #1f2d44;
	--ftu-border-default: #2a3b57;
	--ftu-border-strong: #415980;
	--ftu-grid-vline: #1c293f;

	--ftu-table-header-bg: #19263c;
	--ftu-table-header-hover: #21324f;
	--ftu-table-header-text: #dce6f5;
	--ftu-table-header-border: #2a3c59;
	--ftu-row-alt-bg: #131d2f;
	--ftu-row-hover-bg: #1b2a43;
	--ftu-row-selected-bg: #1e3558;
	--ftu-row-highlight-bg: #1d3457;

	--ftu-btn-primary-bg: linear-gradient(180deg, #1d5fb8 0%, #144b96 100%);
	--ftu-btn-primary-hover: linear-gradient(180deg, #2670d1 0%, #1a58ad 100%);
	--ftu-btn-primary-active: #0f3b78;
	--ftu-btn-secondary-bg: #1d2b42;
	--ftu-btn-secondary-hover: #263854;
	--ftu-btn-secondary-border: #314566;

	--ftu-danger: #f87171;
	--ftu-danger-soft: rgba(248, 113, 113, 0.14);
	--ftu-mandatory-label: #f87171;
	--ftu-success: #4ade80;
	--ftu-success-soft: rgba(74, 222, 128, 0.14);
	--ftu-warning: #fbbf24;
	--ftu-warning-soft: rgba(251, 191, 36, 0.14);

	--ftu-shadow-xs: 0 1px 2px rgba(0, 0, 0, 0.32);
	--ftu-shadow-sm: 0 3px 10px rgba(0, 0, 0, 0.38), 0 1px 3px rgba(0, 0, 0, 0.25);
	--ftu-shadow-md: 0 10px 28px rgba(0, 0, 0, 0.48), 0 3px 8px rgba(0, 0, 0, 0.32);
	--ftu-shadow-lg: 0 24px 52px rgba(0, 0, 0, 0.60), 0 6px 16px rgba(0, 0, 0, 0.40);
	--ftu-modal-backdrop: rgba(4, 8, 16, 0.68);

	--ftu-scrollbar-thumb: rgba(170, 172, 173, 0.28);
	--ftu-scrollbar-thumb-hover: rgba(104, 170, 255, 0.52);
}

<%-- Modern Scrollbar Styling --%>
* {
	scrollbar-width: thin;
	scrollbar-color: var(--ftu-scrollbar-thumb) transparent;
}
*::-webkit-scrollbar {
	width: 7px;
	height: 7px;
}
*::-webkit-scrollbar-track {
	background: transparent;
}
*::-webkit-scrollbar-thumb {
	background-color: var(--ftu-scrollbar-thumb);
	border-radius: var(--ftu-radius-pill);
}
*::-webkit-scrollbar-thumb:hover {
	background-color: var(--ftu-scrollbar-thumb-hover);
}

<%-- Theme Switcher Control (Pure CSS SVG Icons — zero Native DOM fragility on collapse/restore) --%>
.ftu-theme-toggle {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 6px;
	height: 32px;
	min-width: 32px;
	padding: 0 8px;
	border-radius: var(--ftu-radius-pill);
	border: 1px solid var(--ftu-border-default);
	background: var(--ftu-bg-surface-subtle);
	color: var(--ftu-text-secondary) !important;
	text-decoration: none !important;
	cursor: pointer;
	user-select: none;
	box-shadow: var(--ftu-shadow-xs);
	box-sizing: border-box;
	transition: background-color 0.18s ease, border-color 0.18s ease, color 0.18s ease, transform 0.15s ease, box-shadow 0.18s ease;
}
.ftu-theme-toggle::before {
	content: "";
	display: inline-block;
	width: 15px;
	height: 15px;
	flex-shrink: 0;
	background-color: currentColor;
	-webkit-mask-repeat: no-repeat;
	mask-repeat: no-repeat;
	-webkit-mask-position: center;
	mask-position: center;
	-webkit-mask-size: contain;
	mask-size: contain;
}
html:not([data-ftu-theme="dark"]) .ftu-theme-toggle::before {
	-webkit-mask-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='black' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z'/%3E%3C/svg%3E");
	mask-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='black' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z'/%3E%3C/svg%3E");
}
html[data-ftu-theme="dark"] .ftu-theme-toggle::before {
	background-color: #fbbf24;
	-webkit-mask-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='black' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Ccircle cx='12' cy='12' r='4'/%3E%3Cpath d='M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41'/%3E%3C/svg%3E");
	mask-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='black' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Ccircle cx='12' cy='12' r='4'/%3E%3Cpath d='M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41'/%3E%3C/svg%3E");
}
.ftu-theme-toggle:hover {
	background: var(--ftu-primary-soft);
	border-color: var(--ftu-primary-border);
	color: var(--ftu-brand-text) !important;
	box-shadow: var(--ftu-shadow-sm);
}
.ftu-theme-toggle:active {
	transform: scale(0.96);
}
.ftu-theme-toggle-pill {
	padding: 0 14px;
	height: 34px;
	font-family: var(--ftu-font-sans);
	font-size: 12px;
	font-weight: 600;
	letter-spacing: 0.01em;
	background: var(--ftu-bg-surface-elevated);
	backdrop-filter: blur(8px);
}
html:not([data-ftu-theme="dark"]) .ftu-theme-toggle-pill::after {
	content: "Oscuro";
}
html[data-ftu-theme="dark"] .ftu-theme-toggle-pill::after {
	content: "Claro";
}
