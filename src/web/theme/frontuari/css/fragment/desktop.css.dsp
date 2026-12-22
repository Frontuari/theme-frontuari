<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Frontuari Prime — Modern Desktop Shell, Top App Bar, Sidebars & Tab Workspace --%>

<%-- Top Header Bar (Resilient across collapse/expand cycles) --%>
.desktop-north {
	background: var(--ftu-header-bg);
	border-bottom: 1px solid var(--ftu-header-border) !important;
	box-shadow: var(--ftu-shadow-xs);
	min-height: 52px;
}
.desktop-north > div,
.desktop-north .z-north-body {
	min-height: 52px;
	background: transparent;
}
.desktop-north:has(.desktop-header:not(.mobile)),
.desktop-north:has(.desktop-header:not(.mobile)) > div,
.desktop-north:has(.desktop-header:not(.mobile)) .z-north-body {
	height: auto !important;
	min-height: 52px;
}
.desktop-north:has(.desktop-header.mobile),
.desktop-north:has(.desktop-header.mobile) > div,
.desktop-north:has(.desktop-header.mobile) .z-north-body {
	height: 78px !important;
	min-height: 78px !important;
}

.desktop-header {
	display: flex !important;
	align-items: center;
	background: ${u:sysConfig("ZK_DESKTOP_HEADER_BACKGROUND_COLOR", "var(--ftu-header-bg)")};
	width: 100%;
	height: auto;
	min-height: 52px;
	padding: 4px 14px;
	box-sizing: border-box;
	position: relative;
}
.desktop-header::before {
	content: "";
	position: absolute;
	top: 0;
	left: 0;
	right: 0;
	height: 2px;
	background: linear-gradient(90deg, #0d3e84 0%, #1d78c4 60%, #aaacad 100%);
}
<%-- Two-Row Responsive Mobile Header:
     Row 1 (top, left-aligned): Theme Toggle button + Session Username
     Row 2 (bottom, full-width): Favorites Drawer (≡) + Menu Tree + Global Search --%>
.desktop-header.mobile {
	height: 78px !important;
	min-height: 78px !important;
	padding: 6px 10px !important;
}
.desktop-header.mobile .desktop-header-inner {
	flex-direction: column !important;
	align-items: stretch !important;
	justify-content: space-between !important;
	gap: 6px !important;
}
.desktop-header.mobile .desktop-header-right {
	order: 1 !important;
	width: 100% !important;
	flex: 0 0 28px !important;
	justify-content: flex-start !important;
	align-items: center !important;
	gap: 8px !important;
	min-width: 0;
}
.desktop-header.mobile .desktop-header-right > .ftu-theme-toggle {
	order: 1 !important;
	flex: 0 0 30px !important;
	width: 30px !important;
	min-width: 30px !important;
	height: 28px !important;
	padding: 0 !important;
}
.desktop-header.mobile .desktop-header-right > .desktop-user-panel {
	order: 2 !important;
	flex: 0 1 auto !important;
	min-width: 0 !important;
	justify-content: flex-start !important;
	padding-right: 0 !important;
}
.desktop-header.mobile .desktop-user-panel-inner {
	align-items: flex-start !important;
	min-width: 0;
}
.desktop-header.mobile .desktop-header-username {
	display: inline-block;
	max-width: calc(100vw - 60px);
	overflow: hidden;
	text-overflow: ellipsis;
	font-size: 13px !important;
	padding: 3px 10px;
	background: var(--ftu-bg-surface-subtle);
	border: 1px solid var(--ftu-border-subtle);
}
.desktop-header.mobile .desktop-header-left {
	order: 2 !important;
	width: 100% !important;
	flex: 0 0 32px !important;
	align-items: center !important;
	gap: 8px !important;
	min-width: 0;
}
.desktop-header.mobile .desktop-logo-container,
.desktop-header.mobile .systemStatus {
	display: none !important;
}
.desktop-header.mobile .desktop-header-left > .window-container-toolbar-btn.z-toolbarbutton {
	order: 1 !important;
	flex: 0 0 34px !important;
	width: 34px !important;
	min-width: 34px !important;
	height: 32px !important;
	border-radius: var(--ftu-radius-md) !important;
	background: var(--ftu-bg-surface-subtle) !important;
	border: 1px solid var(--ftu-border-default) !important;
	box-sizing: border-box !important;
}
.desktop-header.mobile .desktop-header-left > .window-container-toolbar-btn.z-toolbarbutton:hover,
.desktop-header.mobile .desktop-header-left > .window-container-toolbar-btn.z-toolbarbutton:active {
	background: var(--ftu-primary-soft) !important;
	border-color: var(--ftu-primary-border) !important;
}
.desktop-header.mobile .desktop-header-left > .ftu-header-menu-btn.z-button {
	order: 2 !important;
	flex: 0 0 34px !important;
	width: 34px !important;
	min-width: 34px !important;
	height: 32px !important;
	padding: 0 !important;
	display: inline-flex !important;
	align-items: center;
	justify-content: center;
	box-sizing: border-box !important;
}
.desktop-header.mobile .desktop-header-left > .z-div:not(.desktop-logo-container) {
	order: 3 !important;
	flex: 1 1 auto !important;
	min-width: 0 !important;
	width: auto !important;
	display: flex !important;
	align-items: center;
}
.desktop-header.mobile .global-search-box.z-bandbox {
	width: 100% !important;
	height: 32px !important;
	display: block !important;
}
.desktop-header.mobile .global-search-box.z-bandbox > input.z-bandbox-input {
	width: 100% !important;
	height: 32px !important;
	padding: 4px 34px 4px 12px !important;
	box-sizing: border-box !important;
}
.desktop-header.mobile .global-search-box.z-bandbox > .z-bandbox-button {
	height: 30px !important;
	top: 1px !important;
}

.desktop-header-inner {
	display: flex !important;
	align-items: center;
	justify-content: space-between;
	width: 100%;
	height: 100%;
	gap: 12px;
	box-sizing: border-box;
}

.desktop-header-left {
	display: flex !important;
	align-items: center;
	flex: 1 1 auto;
	min-width: 0;
	overflow: hidden;
	margin: 0;
	gap: 10px;
	background-color: transparent !important;
	border: none !important;
}

.desktop-header:not(.mobile) .desktop-header-left > .z-div:not(.desktop-logo-container) {
	flex: 0 1 320px;
	min-width: 105px;
	max-width: 330px;
}

.desktop-header-right {
	display: flex !important;
	align-items: center;
	justify-content: flex-end;
	flex: 0 1 auto;
	min-width: 0;
	gap: 12px;
}

<%-- Undistorted Corporate/Tenant Header Logo (Manual Pages 8, 9 & 11) --%>
.desktop-logo-container {
	display: inline-flex;
	align-items: center;
	flex-shrink: 0;
	padding: 2px 6px 2px 2px;
}
.desktop-header-logo {
	height: 34px;
	width: auto;
	min-width: 110px;
	max-width: 175px;
	object-fit: contain;
	vertical-align: middle;
	transition: opacity 0.15s ease;
}
.desktop-header-logo:hover {
	opacity: 0.88;
}
.desktop-header.mobile .desktop-header-logo {
	height: 26px;
	min-width: auto;
	max-width: 125px;
}
<%-- Custom tenant logos in Dark Mode get a soft neutral capsule (Manual Page 16) --%>
html[data-ftu-theme="dark"] .desktop-header-logo.ftu-client-header-logo {
	background: rgba(255, 255, 255, 0.92);
	padding: 3px 8px;
	border-radius: var(--ftu-radius-sm);
}

<%-- Header Menu Trigger Button --%>
.ftu-header-menu-btn.z-button {
	height: 34px;
	min-width: 36px;
	flex-shrink: 0;
	padding: 0 10px !important;
	border-radius: var(--ftu-radius-md) !important;
	background: var(--ftu-primary-soft) !important;
	color: var(--ftu-brand-text) !important;
	border: 1px solid var(--ftu-primary-border) !important;
	box-shadow: none !important;
}
.ftu-header-menu-btn.z-button [class^="z-icon-"] {
	color: var(--ftu-brand-text) !important;
	font-size: 15px;
}
.ftu-header-menu-btn.z-button:hover {
	background: var(--ftu-primary) !important;
	border-color: var(--ftu-primary) !important;
	color: #ffffff !important;
}
.ftu-header-menu-btn.z-button:hover [class^="z-icon-"] {
	color: #ffffff !important;
}

<%-- System Status Pill --%>
.systemStatus {
	display: inline-block;
	flex: 0 1 auto;
	min-width: 0;
	max-width: 240px;
	overflow: hidden;
	text-overflow: ellipsis;
	vertical-align: middle;
	padding: 3px 10px;
	margin-left: 4px;
	border-radius: var(--ftu-radius-pill);
	background: var(--ftu-primary-soft);
	color: var(--ftu-brand-text);
	font-size: 11.5px;
	font-weight: 600;
	white-space: nowrap;
}
.systemStatus:empty {
	display: none;
}

<%-- User Name & Action Links --%>
.desktop-header-font {
	font-family: var(--ftu-font-sans);
	font-size: 11.5px;
	color: var(--ftu-text-secondary);
}

.desktop-header-popup {
	width: min(860px, 95vw);
	min-height: 54px;
	border-radius: var(--ftu-radius-md);
	border: 1px solid var(--ftu-border-default);
	right: 4px;
	box-shadow: var(--ftu-shadow-md);
}
.desktop-header-popup,
.desktop-header-popup > .z-window-content {
	background: var(--ftu-bg-surface-elevated);
}
.desktop-header-popup .desktop-header {
	border: none;
	height: auto !important;
	min-height: 52px !important;
}

.desktop-user-panel {
	display: flex !important;
	align-items: center;
	justify-content: flex-end;
	float: none !important;
	height: auto;
	min-width: 0;
	max-width: 100%;
	padding-right: 2px;
}
.desktop-user-panel-inner {
	display: flex !important;
	flex-direction: column;
	align-items: flex-end;
	justify-content: center;
	min-width: 0;
	max-width: 100%;
	gap: 1px;
}
.desktop-user-links {
	display: flex !important;
	align-items: center;
	flex-wrap: nowrap;
	white-space: nowrap;
	gap: 2px;
}
.desktop-user-panel tr {
	vertical-align: middle;
}
.desktop-user-panel.mobile .desktop-header-font.desktop-header-username {
	font-weight: 600;
	white-space: nowrap;
}
.desktop-user-panel.mobile {
	height: auto;
}

.desktop-header-username {
	display: block;
	max-width: 340px;
	overflow: hidden;
	text-overflow: ellipsis;
	padding: 2px 8px;
	border-radius: var(--ftu-radius-pill);
	font-weight: 600;
	font-size: 12px !important;
	color: var(--ftu-text-primary) !important;
	white-space: nowrap;
	box-sizing: border-box;
	transition: background-color 0.15s ease, color 0.15s ease;
}
.desktop-header:not(.mobile) .desktop-header-username {
	white-space: normal;
	overflow: visible;
	text-overflow: clip;
	overflow-wrap: anywhere;
	word-break: break-word;
	text-align: right;
	line-height: 1.22;
	border-radius: var(--ftu-radius-sm);
}
.desktop-header-username:hover {
	background: var(--ftu-primary-soft);
	color: var(--ftu-brand-text) !important;
}

<%-- Responsive Desktop Browser Window Resizing (Prevents Header & Session Info Overlap) --%>
@media screen and (max-width: 1140px) {
	.desktop-header:not(.mobile) .systemStatus {
		display: none;
	}
}

@media screen and (max-width: 960px) {
	.desktop-header:not(.mobile) {
		padding: 4px 8px;
	}
	.desktop-header:not(.mobile) .desktop-header-inner {
		gap: 8px;
	}
	.desktop-header:not(.mobile) .desktop-header-left,
	.desktop-header:not(.mobile) .desktop-header-right {
		gap: 6px;
	}
	.desktop-header:not(.mobile) .desktop-header-logo {
		height: 28px;
		min-width: 0;
		max-width: 120px;
	}
	.desktop-header:not(.mobile) .desktop-header-username {
		max-width: 250px;
		font-size: 11.5px !important;
		padding: 1px 6px;
	}
	.desktop-header:not(.mobile) .desktop-user-panel .z-toolbarbutton.link {
		padding: 2px 4px !important;
		font-size: 11px;
	}
}

@media screen and (max-width: 699px) {
	.desktop-north:has(.desktop-header:not(.mobile)),
	.desktop-north:has(.desktop-header:not(.mobile)) > div,
	.desktop-north:has(.desktop-header:not(.mobile)) .z-north-body,
	.desktop-header:not(.mobile),
	.desktop-header-popup .desktop-header:not(.mobile) {
		height: auto !important;
		min-height: 86px !important;
	}
	.desktop-header:not(.mobile) {
		padding: 6px 10px !important;
	}
	.desktop-header:not(.mobile) .desktop-header-inner {
		flex-direction: column !important;
		align-items: stretch !important;
		justify-content: space-between !important;
		gap: 4px !important;
	}
	.desktop-header:not(.mobile) .desktop-header-right {
		order: 1;
		width: 100%;
		justify-content: space-between;
		gap: 8px;
	}
	.desktop-header:not(.mobile) .desktop-header-right > .ftu-theme-toggle {
		flex-shrink: 0;
		height: 28px;
		min-width: 30px;
		padding: 0 6px;
	}
	.desktop-header:not(.mobile) .desktop-user-panel {
		flex: 1 1 auto;
		padding-right: 0;
	}
	.desktop-header:not(.mobile) .desktop-header-username {
		max-width: calc(100vw - 64px);
	}
	.desktop-header:not(.mobile) .desktop-user-links {
		max-width: calc(100vw - 64px);
		overflow-x: auto;
	}
	.desktop-header:not(.mobile) .desktop-header-left {
		order: 2;
		width: 100%;
		gap: 6px;
	}
	.desktop-header:not(.mobile) .desktop-header-logo {
		height: 24px;
		min-width: 0;
		max-width: 100px;
	}
	.desktop-header:not(.mobile) .ftu-header-menu-btn.z-button {
		height: 30px;
		min-width: 32px;
		padding: 0 8px !important;
	}
	.desktop-header:not(.mobile) .desktop-header-left > .z-div:not(.desktop-logo-container) {
		flex: 1 1 auto;
		max-width: none;
		min-width: 0;
	}
	.desktop-header:not(.mobile) .global-search-box.z-bandbox,
	.desktop-header:not(.mobile) .global-search-box.z-bandbox > input.z-bandbox-input {
		height: 30px;
	}
	.desktop-header:not(.mobile) .global-search-box.z-bandbox > .z-bandbox-button {
		height: 28px;
	}
}

.desktop-user-panel .z-toolbarbutton.link {
	padding: 2px 7px !important;
	border-radius: var(--ftu-radius-sm);
	color: var(--ftu-text-secondary);
	font-weight: 500;
	transition: background-color 0.15s ease, color 0.15s ease;
}
.desktop-user-panel .z-toolbarbutton.link:hover {
	background: var(--ftu-primary-soft);
	color: var(--ftu-brand-text);
}
.desktop-user-panel .z-toolbarbutton.ftu-logout-link:hover {
	background: var(--ftu-danger-soft);
	color: var(--ftu-danger);
}

<%-- User panel popup for mobile client --%>
.user-panel-popup .z-popup-content {
	padding: 4px 0;
}
.user-panel-popup .z-popup-content > .z-vlayout {
	overflow-x: auto;
	padding: 10px 14px;
}

<%-- Main Desktop Layout --%>
.desktop-layout {
	position: absolute;
	border: none;
	background: var(--ftu-bg-app);
}
.desktop-north, .desktop-center {
	border: none;
}
.desktop-center {
	padding-top: 0;
	background: var(--ftu-bg-canvas);
}
.desktop-center > .z-center-body {
	padding: 0;
	background: var(--ftu-bg-canvas);
}

<%-- Tabbox for Application Windows (Distinct Card-Tab Separation) --%>
.desktop-tabbox {
	padding-top: 0;
	border: none;
	border-radius: 0;
	background: var(--ftu-bg-surface);
}
.desktop-tabbox > .z-tabs {
	background: var(--ftu-tabstrip-bg) !important;
	border-bottom: 1px solid var(--ftu-tab-border) !important;
	min-height: 36px;
	padding: 4px 6px 0 6px;
	box-sizing: border-box;
}
.desktop-tabbox > .z-tabs > .z-tabs-content {
	min-height: 31px;
	border-bottom: none !important;
}
@media screen and (max-width: 360px) {
	.desktop-tabbox .z-tab {
		max-width: 190px;
	}
}
.desktop-tabbox .z-tab {
	background: var(--ftu-tab-inactive-bg) !important;
	border: 1px solid var(--ftu-tab-border) !important;
	border-bottom: none !important;
	border-radius: var(--ftu-radius-sm) var(--ftu-radius-sm) 0 0 !important;
	margin-right: 4px !important;
	padding: 5px 14px;
	box-sizing: border-box;
	transition: background-color 0.15s ease, border-color 0.15s ease, color 0.15s ease;
}
.desktop-tabbox .z-tab:not(.z-tab-selected):hover {
	background: var(--ftu-tab-inactive-hover-bg) !important;
	border-color: var(--ftu-primary-border) !important;
}
.desktop-tabbox .z-tab.z-tab-selected {
	background: var(--ftu-tab-active-bg) !important;
	border-color: var(--ftu-tab-active-border) !important;
	border-top: 2.5px solid var(--ftu-brand-text) !important;
	border-bottom: 1px solid var(--ftu-tab-active-bg) !important;
	margin-bottom: -1px;
	position: relative;
	z-index: 2;
	box-shadow: 0 -1px 4px rgba(13, 30, 62, 0.08);
}
.desktop-tabbox .z-tab .z-tab-text {
	padding-top: 0;
	padding-bottom: 0;
	color: var(--ftu-text-secondary);
	font-weight: 500;
}
.desktop-tabbox .z-tab:not(.z-tab-selected):hover .z-tab-text {
	color: var(--ftu-text-primary);
}
.desktop-tabbox .z-tab.z-tab-selected .z-tab-text {
	color: var(--ftu-brand-text);
	font-weight: 600;
}
.desktop-tabbox > .z-tabpanels {
	flex-grow: 1 1 0;
	background: var(--ftu-bg-canvas);
}

<%-- Top-Right Window Container Tab Toolbar (Seamless Light & Dark Mode) --%>
.desktop-tabbox > .z-toolbar.z-toolbar-tabs,
.desktop-tabbox .z-tabs .z-toolbar-tabs,
.window-container-toolbar,
.window-container-toolbar.z-toolbar,
.window-container-toolbar.z-toolbar-tabs {
	background: var(--ftu-tabstrip-bg) !important;
	background-color: var(--ftu-tabstrip-bg) !important;
	background-image: none !important;
	border-bottom: 1px solid var(--ftu-tab-border) !important;
	border-left: 1px solid var(--ftu-border-subtle) !important;
	min-height: 36px;
	padding: 2px 6px !important;
	box-sizing: border-box;
	display: inline-flex;
	align-items: center;
}
.desktop-tabbox .z-tabs .z-toolbar-tabs-body {
	padding: 0 !important;
	margin: 0 !important;
}
.desktop-tabbox .z-tabs .z-toolbar-tabs-body .z-toolbarbutton {
	padding: 0 !important;
	border: 1px solid transparent !important;
	margin: 0 !important;
}
.desktop-tabbox .z-tabs .z-toolbar-tabs .z-toolbarbutton-hover {
	border: none !important;
	padding: 0 !important;
	margin: 0 !important;
}
.desktop-tabbox .z-tabs .z-toolbar-tabs .z-toolbarbutton-hover .z-toolbarbutton-content {
	background-image: none !important;
	background-color: var(--ftu-primary-soft) !important;
	border-radius: var(--ftu-radius-sm);
	padding: 0 !important;
	margin: 0 !important;
	box-shadow: none;
}
.desktop-tabbox.z-tabbox > .z-tabbox-icon.z-tabbox-left-scroll,
.desktop-tabbox.z-tabbox > .z-tabbox-icon.z-tabbox-right-scroll {
	line-height: 34px;
	min-height: 36px;
	background: var(--ftu-tabstrip-bg) !important;
	border-bottom: 1px solid var(--ftu-tab-border) !important;
	color: var(--ftu-text-secondary) !important;
}
.desktop-tabbox.z-tabbox > .z-tabs > .z-tabs-content .z-tab-image {
	width: 16px;
	height: 16px;
}

.desktop-tabpanel {
	margin: 0;
	padding: 0;
	border: 0;
	position: relative !important;
	background: var(--ftu-bg-canvas);
}
.desktop-tabpanel > .z-window-embedded {
	border: none;
	background: var(--ftu-bg-canvas);
}

<%-- Home Dashboard Tab Panel --%>
.desktop-home-tabpanel {
	width: 100% !important;
	background: var(--ftu-bg-canvas);
}
.desktop-home-tabpanel .z-hlayout-inner {
	padding: 8px !important;
}

<%-- Left & Right Side Gadget Columns --%>
.desktop-left-column {
	width: 220px;
	border: none;
	border-right: 1px solid var(--ftu-border-subtle);
	background-color: var(--ftu-sidebar-bg);
	padding-top: 4px;
}
.desktop-left-column + .z-west-splitter,
.desktop-left-column.z-west {
	border-top: none;
	border-right: 1px solid var(--ftu-border-subtle);
	background-color: var(--ftu-sidebar-bg);
}
.desktop-left-column .z-west-body {
	border-right: none;
	background-color: var(--ftu-sidebar-bg);
}

.desktop-right-column {
	width: 220px;
	border: none;
	border-left: 1px solid var(--ftu-border-subtle);
	background-color: var(--ftu-sidebar-bg);
	padding-top: 4px;
}
.desktop-right-column + .z-east-splitter,
.desktop-right-column.z-east {
	border-top: none;
	border-left: 1px solid var(--ftu-border-subtle);
	background-color: var(--ftu-sidebar-bg);
}
.desktop-right-column .z-east-body {
	border-left: none;
	background-color: var(--ftu-sidebar-bg);
}
.desktop-layout > div > .z-west-collapsed,
.desktop-layout > div > .z-east-collapsed {
	border-top: none;
}
.desktop-left-column .z-anchorlayout,
.desktop-right-column .z-anchorlayout {
	overflow-x: hidden;
}

<%-- Dashboard Layout --%>
.z-anchorlayout { overflow: auto; }
.z-anchorchildren { overflow: visible; }
.z-anchorchildren .z-hlayout {
	white-space: normal;
}

<%-- Application Menu Tree Popup --%>
.desktop-menu-popup {
	z-index: 9999;
}
.desktop-menu-popup > .z-popup-content {
	padding: 6px;
	border-radius: var(--ftu-radius-lg);
	box-shadow: var(--ftu-shadow-lg);
}
.desktop-menu-toolbar {
	vertical-align: middle;
	padding: 4px 6px;
	border-top: 1px solid var(--ftu-border-subtle);
	background: var(--ftu-bg-surface-subtle);
}

<%-- Desktop Window Container Toolbar Buttons (Home, Open Tabs, Collapse Header, Help) --%>
.window-container-toolbar-btn.z-toolbarbutton {
	width: 30px;
	height: 30px;
	border-radius: var(--ftu-radius-sm);
	background: transparent !important;
	color: var(--ftu-text-secondary) !important;
}
.window-container-toolbar-btn.z-toolbarbutton:hover {
	background: var(--ftu-primary-soft) !important;
	color: var(--ftu-brand-text) !important;
}
.window-container-toolbar-btn.z-toolbarbutton .z-toolbarbutton-content img {
	width: 20px;
	height: 20px;
	padding: 3px;
}
html[data-ftu-theme="dark"] .window-container-toolbar-btn.z-toolbarbutton .z-toolbarbutton-content img {
	filter: brightness(1.8) contrast(1.05);
}
.window-container-toolbar-btn.z-toolbarbutton .z-toolbarbutton-content [class^="z-icon"],
.window-container-toolbar-btn.context-help-btn .z-toolbarbutton-content [class^="z-icon"] {
	padding: 3px;
	font-size: 15px;
	color: var(--ftu-text-secondary) !important;
}
.window-container-toolbar-btn.z-toolbarbutton:hover .z-toolbarbutton-content [class^="z-icon"],
.window-container-toolbar-btn.context-help-btn:hover .z-toolbarbutton-content [class^="z-icon"] {
	color: var(--ftu-brand-text) !important;
}
.window-container-toolbar > .z-toolbar-content,
.window-container-toolbar-btn.z-toolbarbutton,
.window-container-toolbar-btn.z-toolbarbutton .z-toolbarbutton-content,
.window-container-toolbar-btn.z-toolbarbutton .z-toolbarbutton-content [class^="z-icon"] {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	border-bottom: 0;
}
.window-container-toolbar-btn.tab-list.z-toolbarbutton {
	width: auto;
	padding: 2px 6px;
}
.window-container-toolbar-btn.tab-list.z-toolbarbutton > .z-toolbarbutton-content {
	font-size: 13px;
	padding-right: 6px;
	color: var(--ftu-text-secondary) !important;
}
.window-container-toolbar-btn.tab-list.z-toolbarbutton:hover > .z-toolbarbutton-content {
	color: var(--ftu-brand-text) !important;
}
.window-container-toolbar-btn.tab-list.z-toolbarbutton > .z-toolbarbutton-content > i {
	padding-right: 0;
	margin-right: -4px;
	font-size: 17px;
}
