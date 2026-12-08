<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%-- Frontuari Prime — Application Menu & Spotlight Global Search --%>

.menu-href {
	font-size: 12.5px;
	font-weight: 500;
	color: var(--ftu-text-primary) !important;
	text-decoration: none !important;
	padding: 3px 8px 3px 4px;
	border-radius: var(--ftu-radius-sm);
	display: inline-flex;
	align-items: center;
	transition: background-color 0.14s ease, color 0.14s ease;
}
.menu-href:hover,
.menu-href:active {
	text-decoration: none !important;
	background: var(--ftu-primary-soft);
	color: var(--ftu-brand-text) !important;
}
.menu-href img {
	padding: 2px;
	padding-right: 6px;
	width: 16px;
	height: 16px;
}
.menu-href-newbtn {
	height: 20px;
	line-height: 12px;
	padding: 2px;
	margin-left: 2px;
	border-radius: var(--ftu-radius-xs);
}
.menu-href-newbtn img {
	width: 11px;
	height: 11px;
}
.menu-href-newbtn .z-toolbarbutton-content {
	height: 12px;
	width: 12px;
	display: inline-block;
	line-height: 12px;
}
.menu-href [class^="z-icon-"] {
	font-size: 14px;
	color: var(--ftu-brand-text);
	padding-right: 6px;
	text-align: center;
}
.menu-href [class^="z-icon-"]:before {
	width: 15px;
	display: inline-block;
}
.menu-href-newbtn.z-toolbarbutton [class^="z-icon-"] {
	font-size: 11px;
	color: var(--ftu-text-muted);
}
.menu-href-newbtn.z-toolbarbutton:hover [class^="z-icon-"] {
	color: var(--ftu-brand-text);
}
.menu-href-newbtn.z-toolbarbutton,
.menu-href-newbtn.z-toolbarbutton .z-toolbarbutton-content {
	justify-content: center;
	align-items: center;
	display: inline-flex;
}
.link {
	cursor: pointer;
	padding: 2px 4px;
	border: none !important;
}

<%-- Combo search box for tree --%>
.tree-search-combo .z-comboitem-img img {
	width: 16px;
	height: 16px;
}

.menu-search-panel .z-comboitem-image {
	padding-bottom: 4px;
}
.menu-search-panel-container .z-panel-body {
	background-color: transparent;
}
.menu-search-panel-container .z-panel-top .z-toolbar.z-toolbar-panel {
	padding-bottom: 0;
	padding-top: 8px;
}
.menu-search-toggle-box {
	display: inline-block;
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-sm);
	overflow: hidden;
}
.menu-search-toggle-box .z-toolbarbutton-hover {
	border: none;
}
.menu-search-toggle-off,
.menu-search-toggle-on {
	margin: 0 !important;
	padding: 2px 6px !important;
	border-radius: 0;
}
.menu-search-toggle-on img,
.menu-search-toggle-off img {
	height: 16px;
	width: 16px;
}

<%-- Panel for menu tree --%>
.menu-panel .z-toolbar-panel {
	padding-right: 0;
}
.menu-panel {
	width: 100% !important;
	height: 100% !important;
	position: relative !important;
}
.menu-panel .z-tree {
	border: none !important;
	width: 100%;
	background: transparent;
}

<%-- Spotlight-style Global Search Box (Alt+G) --%>
.document-search-current-link {
	background-color: var(--ftu-primary-soft-strong);
	border-radius: var(--ftu-radius-xs);
}
.global-search-box.z-bandbox {
	width: 185px;
	height: 34px;
}
.global-search-box.z-bandbox > input.z-bandbox-input {
	width: 185px;
	height: 34px;
	padding: 6px 34px 6px 12px;
	border-radius: var(--ftu-radius-pill);
	background: var(--ftu-bg-surface-muted);
	border: 1px solid var(--ftu-border-default);
	color: var(--ftu-text-primary);
	font-size: 12.5px;
	transition: background-color 0.16s ease, border-color 0.16s ease, box-shadow 0.16s ease;
}
.global-search-box.z-bandbox > input.z-bandbox-input:hover {
	border-color: var(--ftu-border-strong);
}
.global-search-box.z-bandbox > input.z-bandbox-input:focus {
	background: var(--ftu-bg-input);
	border-color: var(--ftu-primary) !important;
	box-shadow: 0 0 0 3px var(--ftu-focus-ring);
}
.global-search-box.z-bandbox > .z-bandbox-button {
	width: 30px;
	height: 32px;
	top: 1px;
	right: 2px;
	border: none !important;
	background: transparent !important;
	border-radius: 0 var(--ftu-radius-pill) var(--ftu-radius-pill) 0;
	color: var(--ftu-text-muted);
	display: inline-flex;
	align-items: center;
	justify-content: center;
}
.global-search-box.z-bandbox > .z-bandbox-button:hover {
	color: var(--ftu-brand-text);
	background: var(--ftu-primary-soft) !important;
}

.global-search-tabpanel {
	width: 600px;
}
@media screen and (max-width: 649px) {
	.global-search-box.z-bandbox-popup {
		width: 92% !important;
	}
	.global-search-tabpanel {
		width: 100%;
	}
}
@media screen and (min-width: 500px) {
	.global-search-box.z-bandbox,
	.global-search-box.z-bandbox > input.z-bandbox-input {
		width: 210px;
	}
}
@media screen and (min-width: 768px) {
	.global-search-box.z-bandbox,
	.global-search-box.z-bandbox > input.z-bandbox-input {
		width: 265px;
	}
}
@media screen and (min-width: 1024px) {
	.global-search-box.z-bandbox,
	.global-search-box.z-bandbox > input.z-bandbox-input {
		width: 330px;
	}
}
<%-- Allow desktop header search input to scale fluidly without overlapping session controls when browser window narrows --%>
.desktop-header:not(.mobile) .desktop-header-left > .z-div:not(.desktop-logo-container) .global-search-box.z-bandbox,
.desktop-header:not(.mobile) .desktop-header-left > .z-div:not(.desktop-logo-container) .global-search-box.z-bandbox > input.z-bandbox-input {
	width: 100%;
	max-width: 100%;
	box-sizing: border-box;
}

.global-search-tabpanel .window-name.z-label {
	padding: 3px 4px;
	font-weight: 600;
	color: var(--ftu-text-primary);
	display: inline-block;
}
.global-search-tabpanel .search-result.z-a {
	padding-left: 4px;
	display: inline-block;
	color: var(--ftu-brand-text);
}
.global-search-tabpanel .highlight {
	background-color: rgba(250, 204, 21, 0.45);
	color: inherit;
	border-radius: 2px;
	padding: 0;
	margin: 0;
}
html[data-ftu-theme="dark"] .global-search-tabpanel .highlight {
	background-color: rgba(251, 191, 36, 0.34);
	color: #ffffff;
}

.menu-search-list-toolbar-cell.z-listcell > div.z-listcell-content {
	display: inline-flex;
	align-items: center;
	justify-content: center;
}
.menu-search-list-toolbar-cell.z-listcell .fav-new-btn.z-toolbarbutton [class^="z-icon-"] {
	font-size: larger;
}
.menu-search-list-toolbar-cell .fav-new-btn {
	padding: 0;
	border-left: 0;
	border-right: 0;
}

<%-- Dropdown menu item --%>
.z-menu-noimage.z-menupopup .z-menu-content > img.z-menu-image,
.z-menu-noimage.z-menupopup .z-menuitem-content > img.z-menuitem-image,
.z-menu-noimage.z-menupopup > .z-menupopup-separator {
	display: none;
}
.z-menuitem.selected .z-menuitem-text {
	font-weight: 600;
}
