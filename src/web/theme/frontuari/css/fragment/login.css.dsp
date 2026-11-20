<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%-- Frontuari Prime — Modern Enterprise Login & Role Selection Experience --%>
.login-window {
	background-color: var(--ftu-bg-canvas);
	background-image: var(--ftu-login-stage-image);
	background-size: cover;
	background-position: center center;
	background-repeat: no-repeat;
}

.login-window > div > .z-center,
.login-window > div > .z-center > .z-center-body {
	background: transparent !important;
	background-color: transparent !important;
}

<%-- Ensure outer LoginWindow host wrapper never renders an opaque rectangle behind .login-box --%>
.ftu-login-window-host,
.ftu-login-window-host.z-window,
.ftu-login-window-host.z-window-embedded,
.ftu-login-window-host > .z-window-content,
.login-window .z-window:not(.login-box),
.login-window .z-window:not(.login-box) > .z-window-content,
.login-window .z-window-embedded:not(.login-box),
.login-window .z-window-embedded:not(.login-box) > .z-window-content {
	background: transparent !important;
	background-color: transparent !important;
	background-image: none !important;
	border: none !important;
	box-shadow: none !important;
	padding: 0 !important;
	width: auto !important;
	height: auto !important;
	flex-shrink: 0;
}

.login-window .z-west-splitter {
	background: rgba(13, 62, 132, 0.12) !important;
	border: none !important;
}
html[data-ftu-theme="dark"] .login-window .z-west-splitter {
	background: rgba(56, 189, 248, 0.16) !important;
}

.ftu-login-center-stage {
	position: relative;
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	padding: 24px 16px;
	box-sizing: border-box;
	min-height: 100%;
	width: 100%;
	background-image: var(--ftu-login-stage-image);
	background-size: cover;
	background-position: center center;
	background-repeat: no-repeat;
}

.ftu-login-theme-bar {
	position: fixed;
	top: 18px;
	right: 22px;
	z-index: 1200;
}

<%-- Unified Modern Login / Role / Password Card --%>
.login-box.z-window {
	width: 480px;
	max-width: 92vw;
	padding: 0;
	border-radius: var(--ftu-radius-xl) !important;
	border: 1px solid rgba(13, 62, 132, 0.16) !important;
	background: rgba(255, 255, 255, 0.94) !important;
	backdrop-filter: blur(14px);
	-webkit-backdrop-filter: blur(14px);
	box-shadow: 0 24px 56px rgba(9, 28, 66, 0.18), 0 4px 14px rgba(9, 28, 66, 0.08) !important;
	overflow: hidden;
	position: relative;
	flex-shrink: 0;
}

html[data-ftu-theme="dark"] .login-box.z-window {
	background: rgba(19, 30, 49, 0.92) !important;
	border: 1px solid rgba(56, 189, 248, 0.28) !important;
	box-shadow: 0 28px 64px rgba(0, 0, 0, 0.65), 0 0 36px rgba(29, 120, 196, 0.16) !important;
}

.login-box.z-window::before {
	content: "";
	display: block;
	height: 4px;
	width: 100%;
	background: linear-gradient(90deg, #0d3e84 0%, #1d78c4 65%, #38bdf8 100%);
}

.login-box.z-window > .z-window-content {
	padding: 0 !important;
	background: transparent !important;
	background-color: transparent !important;
}

.login-box-header {
	background-color: transparent;
	width: 100%;
	padding: 26px 36px 8px 36px;
	box-sizing: border-box;
	text-align: center;
}

<%-- Corbel (Secondary Corporate Font, Page 13) reserved strictly for featured headlines/subtitles --%>
.login-box-header-txt {
	font-family: var(--ftu-font-display) !important;
	font-weight: 700;
	position: relative;
	display: block;
	text-align: center;
	padding: 0;
	color: var(--ftu-text-primary) !important;
	width: 100%;
	font-size: 1.45rem !important;
	letter-spacing: -0.01em;
}

.login-box-body {
	width: 100%;
	background-color: transparent;
	padding: 8px 36px 24px 36px;
	margin: 0;
	text-align: center;
	box-sizing: border-box;
}

.login-box-header-logo {
	padding-top: 8px !important;
	padding-bottom: 22px !important;
	text-align: center;
}

<%-- Respect Page 8 (Protection Area) & Page 11 (Zero Distortion) for all tenant/corporate logos --%>
.login-box-header-logo img {
	max-width: 250px;
	max-height: 105px;
	width: auto;
	height: auto;
	object-fit: contain;
	vertical-align: middle;
	transition: transform 0.2s ease;
}

<%-- Authorized Light-Neutral Studio Capsule on Dark Mode (Manual Page 16: Fondo blanco o tonos neutros) --%>
html[data-ftu-theme="dark"] .login-box-header-logo img {
	background: linear-gradient(135deg, #ffffff 0%, #f1f5f9 100%);
	padding: 12px 22px;
	border-radius: var(--ftu-radius-lg);
	box-shadow: 0 4px 16px rgba(0, 0, 0, 0.28);
}

.login-label {
	color: var(--ftu-text-secondary);
	font-weight: 500;
	text-align: right;
	width: 36%;
	padding: 7px 10px 7px 4px !important;
	vertical-align: middle;
}

.login-label .z-label {
	color: var(--ftu-text-secondary);
	font-weight: 500;
}

.login-field {
	text-align: left;
	width: 64%;
	padding: 6px 4px !important;
	vertical-align: middle;
}

.login-field input:not([type="checkbox"]):not([type="radio"]) {
	width: 100% !important;
	max-width: 260px;
	height: 34px !important;
	padding: 6px 11px !important;
	border-radius: var(--ftu-radius-md) !important;
	font-size: 13px !important;
	box-sizing: border-box;
}

.login-field .z-combobox,
.login-field .z-datebox {
	width: 100% !important;
	max-width: 260px;
	height: 34px !important;
}

.login-field .z-combobox-input,
.login-field .z-datebox-input {
	padding-right: 32px !important;
}

.login-field .z-combobox-button,
.login-field .z-datebox-button {
	height: 34px !important;
	min-height: 34px !important;
	width: 30px !important;
	min-width: 30px !important;
	line-height: 30px !important;
	border-radius: 0 var(--ftu-radius-md) var(--ftu-radius-md) 0 !important;
}

.login-box-footer {
	height: auto;
	width: 100%;
	background-color: rgba(244, 247, 252, 0.85);
	border-top: 1px solid var(--ftu-border-subtle);
	border-radius: 0 0 var(--ftu-radius-xl) var(--ftu-radius-xl);
	padding: 16px 32px;
	box-sizing: border-box;
}

html[data-ftu-theme="dark"] .login-box-footer {
	background-color: rgba(14, 22, 37, 0.78);
}

.login-box-footer .confirm-panel,
.login-box-footer-pnl {
	width: 100% !important;
	margin: 0 !important;
	padding: 0 !important;
}

.login-btn {
	min-height: 36px !important;
	padding: 6px 22px !important;
	border-radius: var(--ftu-radius-md) !important;
	font-weight: 600 !important;
}

<%-- Left Corporate Brand Showcase Sidebar (Manual Pages 2, 10, 17, 20) --%>
.login-west-panel {
	width: 390px;
	background: var(--ftu-login-west-bg) !important;
	position: relative;
	border: none !important;
	color: #ffffff;
	box-shadow: 4px 0 24px rgba(7, 20, 48, 0.22);
}

.login-west-panel > .z-west-body {
	background: transparent !important;
	padding: 0 !important;
}

.login-east-panel,
.login-north-panel,
.login-south-panel {
	background: transparent !important;
	border: none !important;
}

.ftu-login-sidebar {
	display: flex;
	flex-direction: column;
	min-height: 100%;
	padding: 36px 28px 24px 28px;
	box-sizing: border-box;
	color: #ffffff;
}

.ftu-vendor-hero {
	padding: 6px 4px 22px 4px;
}

.ftu-vendor-logo-link {
	display: inline-block;
	text-decoration: none !important;
}

.ftu-vendor-logo-img {
	width: 240px;
	min-width: 110px;
	max-width: 100%;
	height: auto;
	object-fit: contain;
	display: block;
}

.ftu-vendor-divider {
	width: 52px;
	height: 3px;
	border-radius: var(--ftu-radius-pill);
	background: linear-gradient(90deg, #38bdf8 0%, rgba(255, 255, 255, 0.35) 100%);
	margin: 18px 0 14px 0;
}

<%-- Expressive Brand Motto in Corbel (Manual Page 13) --%>
.ftu-vendor-tagline {
	display: block;
	font-family: var(--ftu-font-display) !important;
	font-size: 15px !important;
	font-weight: 400;
	line-height: 1.45;
	color: rgba(255, 255, 255, 0.90) !important;
	letter-spacing: 0.01em;
	margin-bottom: 16px;
}

.ftu-vendor-edition-badge {
	display: inline-flex;
	align-items: center;
	padding: 5px 12px;
	border-radius: var(--ftu-radius-pill);
	background: rgba(255, 255, 255, 0.12);
	border: 1px solid rgba(255, 255, 255, 0.22);
	backdrop-filter: blur(8px);
}

.ftu-vendor-edition-text {
	font-family: var(--ftu-font-sans) !important;
	font-size: 11.5px !important;
	font-weight: 600;
	letter-spacing: 0.04em;
	text-transform: uppercase;
	color: #ffffff !important;
}

<%-- Glassmorphic Version & Demo Credentials Cards inside Left Showcase --%>
.versionInfoBox,
.loginInfoBox {
	background: rgba(255, 255, 255, 0.09);
	border: 1px solid rgba(255, 255, 255, 0.16);
	border-radius: var(--ftu-radius-lg);
	padding: 12px 14px;
	margin: 12px 0 0 0;
	color: rgba(255, 255, 255, 0.92);
	font-family: var(--ftu-font-sans);
	font-size: 11.5px;
	backdrop-filter: blur(10px);
}

.versionInfoTable {
	width: 100%;
	border-collapse: collapse;
	font-size: 11.5px;
	color: rgba(255, 255, 255, 0.92);
}
.versionInfoTable td {
	padding: 3px 4px;
	vertical-align: top;
}
.versionInfoKey {
	text-align: right;
	color: rgba(255, 255, 255, 0.68);
	font-weight: 500;
	white-space: nowrap;
}
.versionInfoSep {
	color: rgba(255, 255, 255, 0.45);
}
.versionInfoVal {
	text-align: left;
	color: #ffffff;
	font-weight: 500;
	word-break: break-word;
}

.loginInfoBox .section-head {
	display: block;
	font-weight: 600;
	font-size: 12px;
	color: #ffffff;
	margin-bottom: 8px;
}
.loginInfoTable {
	width: 100%;
	font-size: 11px;
	color: rgba(255, 255, 255, 0.90);
	border-collapse: collapse;
}
.loginInfoTable th {
	text-align: left;
	padding: 4px 6px;
	color: rgba(255, 255, 255, 0.72);
	border-bottom: 1px solid rgba(255, 255, 255, 0.16);
	font-weight: 600;
}
.loginInfoTable td {
	padding: 4px 6px;
}

.loginLinksBox {
	margin-top: auto;
	padding-top: 20px;
	font-size: 12px;
	background-color: transparent;
}
.ftu-footer-site-link.z-a {
	color: rgba(255, 255, 255, 0.80) !important;
	font-weight: 500;
	font-size: 12px;
	letter-spacing: 0.02em;
}
.ftu-footer-site-link.z-a:hover {
	color: #ffffff !important;
}
.ftu-zk-powered-btn.z-toolbarbutton {
	background: rgba(255, 255, 255, 0.88) !important;
	padding: 3px 8px !important;
	border-radius: var(--ftu-radius-sm) !important;
	opacity: 0.9;
}
.ftu-zk-powered-btn.z-toolbarbutton:hover {
	opacity: 1;
}

<%-- SSO buttons --%>
.sso-login-btn {
	display: flex;
	align-items: center;
	justify-content: center;
	position: relative;
	width: 75% !important;
	max-width: 300px;
	border-radius: var(--ftu-radius-pill) !important;
	overflow: hidden;
	padding: 9px 18px !important;
	font-weight: 600 !important;
}

.sso-login-btn img {
	position: absolute;
	left: 15px;
	height: 22px;
	margin-right: 0;
}

.sso-login-btn.icon-only img {
	margin: 0 !important;
	height: 22px;
}

@media (max-width: 600px) {
	.sso-login-btn {
		width: 95% !important;
		overflow: hidden;
		text-overflow: ellipsis;
	}
}

<%-- Responsive / Mobile Login & Role Selection Optimization --%>
@media screen and (max-width: 767px), screen and (max-height: 700px) {
	.ftu-login-center-stage {
		height: auto !important;
		min-height: 100%;
		justify-content: flex-start;
		padding: 42px 10px 16px 10px;
	}
	.ftu-login-window-host {
		margin-top: auto;
		margin-bottom: auto;
		max-width: 100%;
	}
	.ftu-login-theme-bar {
		top: 8px;
		right: 10px;
	}
	.ftu-login-theme-bar .ftu-theme-toggle-pill {
		height: 28px;
		padding: 0 10px;
		font-size: 11.5px;
	}
}

@media screen and (max-width: 659px) {
	.login-box.z-window {
		width: min(92vw, 430px);
		max-width: 92vw;
	}
	.login-box-header {
		padding: 10px 18px 2px 18px;
	}
	.login-box-header-txt {
		font-size: 1.15rem !important;
		line-height: 1.2;
	}
	.login-box-header-logo {
		padding-top: 2px !important;
		padding-bottom: 8px !important;
	}
	.login-box-header-logo img {
		max-height: 54px;
		max-width: 185px;
	}
	html[data-ftu-theme="dark"] .login-box-header-logo img {
		padding: 6px 14px;
	}
	.login-box-body,
	.form-label-above-input.z-window .login-box-body {
		padding: 2px 18px 8px 18px !important;
	}
	<%-- Collapse empty label spacer rows emitted before checkboxes/links in stacked mobile login/role forms --%>
	.form-label-above-input .login-box-body tr:has(> td.login-label:only-child > .z-label:empty) {
		display: none;
	}
	td.form-label-above-input.login-label {
		width: 100% !important;
		text-align: left !important;
		padding: 4px 2px 1px 2px !important;
	}
	.form-label-above-input .login-field {
		width: 100% !important;
		padding: 1px 2px 4px 2px !important;
	}
	.login-field input:not([type="checkbox"]):not([type="radio"]),
	.login-field .z-combobox,
	.login-field .z-datebox {
		max-width: 100% !important;
		width: 100% !important;
		height: 34px !important;
	}
	.login-box-footer {
		padding: 10px 16px !important;
	}
	.login-btn {
		min-height: 34px !important;
		padding: 5px 18px !important;
	}
}

@media screen and (max-height: 540px) {
	.login-box-header-txt {
		display: none;
	}
	.login-box-header {
		padding-top: 6px;
	}
	.login-box-header-logo img {
		max-height: 44px;
	}
	.login-box-body {
		padding-bottom: 6px !important;
	}
}

@media screen and (max-device-width: 500px) {
	.login-field input:not([type="checkbox"]):not([type="radio"]),
	.login-field .z-combobox,
	.login-field .z-datebox {
		max-width: 100% !important;
		width: 100% !important;
	}
}

@media screen and (max-device-width: 380px) {
	.login-west-panel {
		width: 310px;
	}
}

@media screen and (max-width: 359px) {
	.login-box-body,
	.form-label-above-input.z-window .login-box-body {
		padding: 2px 12px 8px 12px !important;
	}
	.login-box-footer {
		padding: 8px 12px !important;
	}
}
