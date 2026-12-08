<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Frontuari Prime — Modern ADWindow Workspace, Breadcrumbs, Detail Tabs & Status Bar --%>

.breadcrumb-toolbar-button,
.z-toolbarbutton[disabled] .z-toolbarbutton-content {
	background-color: transparent;
}

.adwindow-form.z-grid > .z-grid-body {
	overflow: visible !important;
}

<%-- Main vlayout of AD window --%>
.adwindow-layout {
	position: absolute;
	border: none;
	width: 100%;
	height: 100%;
	background: var(--ftu-bg-canvas);
}

.adwindow-layout .z-center {
	border: none;
	background: var(--ftu-bg-canvas);
}

<%-- Toolbar, breadcrumb and status bar --%>
.adwindow-north {
	min-height: 62px;
	height: auto !important;
	width: 100%;
	padding: 0;
	margin: 0;
	border: none;
	background: var(--ftu-bg-surface);
	overflow: visible;
}

<%-- North status / document summary bar (Flexbox layout prevents any text clipping) --%>
.adwindow-status {
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 4px 14px;
	min-height: 28px;
	height: auto !important;
	padding: 4px 12px;
	position: relative;
	box-sizing: border-box;
	background-color: var(--ftu-bg-surface-subtle);
	border-bottom: 1px solid var(--ftu-border-subtle);
	color: var(--ftu-text-primary);
}

.adwindow-status-docstatus {
	display: inline-flex;
	align-items: center;
	float: none !important;
	padding-left: 0;
	min-width: 0;
	line-height: 1.35;
}

.adwindow-status-docstatus .z-label {
	color: var(--ftu-text-primary);
	line-height: 1.35;
}

.docstatus-error .z-label {
	color: var(--ftu-danger) !important;
	font-weight: 600;
}

.adwindow-status-docinfo {
	display: inline-flex;
	align-items: center;
	justify-content: flex-end;
	position: static !important;
	right: auto !important;
	margin-left: auto;
	max-width: 100%;
	color: var(--ftu-text-primary);
	line-height: 1.35;
}

.adwindow-status-docinfo .z-html {
	display: inline-block;
	line-height: 1.35;
}

<%-- StatusBar.setInfo wraps summary text in <div class="help-content"> --%>
.adwindow-status-docinfo .help-content {
	padding: 0 !important;
	margin: 0 !important;
	font-size: 12.5px !important;
	font-weight: 500;
	line-height: 1.35 !important;
	color: var(--ftu-text-primary) !important;
}

.adwindow-status-docinfo .help-content p,
.adwindow-status-docinfo .help-content div {
	margin: 0 !important;
	padding: 0 !important;
	line-height: 1.35 !important;
}

.adwindow-toolbar.mobile {
	position: relative;
	overflow: hidden;
}

<%-- Breadcrumb Bar --%>
.adwindow-breadcrumb {
	min-height: 34px;
	background-color: var(--ftu-bg-surface);
	padding: 0 8px;
	border-bottom: 1px solid var(--ftu-border-subtle) !important;
	display: flex;
	align-items: center;
	flex-wrap: wrap;
	justify-content: space-between;
}
.adwindow-breadcrumb-paths {
	display: inline-flex;
	align-items: center;
	gap: 2px;
	padding: 4px 0;
}
.adwindow-breadcrumb-paths .z-a,
.adwindow-breadcrumb-paths .z-label {
	font-weight: 500;
}
.adwindow-breadcrumb-toolbar {
	display: inline-block;
	text-align: right;
}
.adwindow-breadcrumb-toolbar .z-toolbarbutton {
	margin-left: 2px;
}
.adwindow-breadcrumb-toolbar .z-toolbar {
	background-image: none;
	background-color: transparent;
	border: none;
}
.adwindow-breadcrumb .z-toolbarbutton-content {
	line-height: inherit;
}

.adwindow-breadcrumb-menu::after {
	font-family: FontAwesome;
	font-weight: 900;
	font-style: normal;
	font-size: 12px;
	content: "\f0d7";
	margin-left: 4px;
	color: var(--ftu-text-muted);
}

<%-- Detail Tabbox Container (Distinct Card-Tab Separation) --%>
.adwindow-detailpane {
	width: 100%;
	overflow-y: visible;
	background: var(--ftu-bg-surface);
}

.adwindow-detailpane-tabbox {
	width: 99.4%;
	margin: 2px auto 0 auto;
	border: 1px solid var(--ftu-border-subtle);
	border-radius: var(--ftu-radius-md) var(--ftu-radius-md) 0 0;
	background: var(--ftu-bg-surface);
}
.adwindow-detailpane-tabbox > .z-tabs {
	background: var(--ftu-tabstrip-bg) !important;
	border-bottom: 1px solid var(--ftu-tab-border) !important;
	padding: 4px 6px 0 6px;
}
.adwindow-detailpane-tabbox > .z-tabs > .z-tabs-content {
	border-bottom: none !important;
}
.adwindow-detailpane-tabbox .z-tab {
	background: var(--ftu-tab-inactive-bg) !important;
	border: 1px solid var(--ftu-tab-border) !important;
	border-bottom: none !important;
	border-radius: var(--ftu-radius-sm) var(--ftu-radius-sm) 0 0 !important;
	margin-right: 4px !important;
	box-sizing: border-box;
}
.adwindow-detailpane-tabbox .z-tab:not(.z-tab-selected):hover {
	background: var(--ftu-tab-inactive-hover-bg) !important;
	border-color: var(--ftu-primary-border) !important;
}
.adwindow-detailpane-tabbox .z-tab.z-tab-selected {
	background: var(--ftu-tab-active-bg) !important;
	border-color: var(--ftu-tab-active-border) !important;
	border-top: 2.5px solid var(--ftu-brand-text) !important;
	border-bottom: 1px solid var(--ftu-tab-active-bg) !important;
	margin-bottom: -1px;
	position: relative;
	z-index: 2;
	box-shadow: 0 -1px 4px rgba(13, 30, 62, 0.08);
}
.adwindow-detailpane-tabbox .z-tab.z-tab-selected span.z-tab-text {
	cursor: pointer;
	color: var(--ftu-brand-text);
	font-weight: 600;
}
.adwindow-detailpane-tabbox .z-tab-selected span.z-tab-text:hover {
	text-decoration: underline;
}

.adwindow-detailpane-tabpanel {
	background-color: var(--ftu-bg-surface);
}

<%-- Detail Panel Toolbar --%>
.adwindow-detailpane-toolbar {
	border: none;
	height: 2.2em;
	background: var(--ftu-bg-surface);
	border-bottom: 1px solid var(--ftu-border-subtle);
}
.adwindow-detailpane-toolbar .z-toolbar-body {
	width: 100%;
}
.adwindow-detailpane-toolbar .z-toolbarbutton {
	display: inline-flex;
	padding: 2px;
	width: 24px;
	height: 24px;
	line-height: 16px;
}
.adwindow-detailpane-toolbar .z-toolbarbutton img {
	width: 16px;
	height: 16px;
}
.adwindow-detailpane-toolbar .z-toolbar-body .docstatus-normal,
.adwindow-detailpane-toolbar .z-toolbar-body .docstatus-error {
	padding-left: 6px;
	margin-top: 2px;
}
.adwindow-detailpane-toolbar .z-toolbar-body .docstatus-normal .z-label,
.adwindow-detailpane-toolbar .z-toolbar-body .docstatus-error .z-label {
	${fontSizeM};
}
.adwindow-detailpane-toolbar .z-toolbarbutton-content {
	line-height: 14px;
	height: 16px;
}

.adwindow-detailpane-message {
	float: right;
}

.adwindow-detailpane-adtab-grid-south {
	background-color: transparent;
	position: absolute;
	right: 0;
	top: 0;
	height: 26px;
}
.adwindow-detailpane-adtab-grid-south .z-paging {
	padding: 0 6px !important;
	height: 2.1em;
	border: none;
	background: transparent;
}
.adwindow-detailpane-adtab-grid-south .z-paging .z-paging-inp {
	height: 18px;
	line-height: 18px;
}
.z-paging .z-paging-icon {
	font-size: 12px;
	font-weight: normal;
}

.adwindow-gridview-detail {
	min-height: 200px;
	height: 35%;
}
.adwindow-gridview-detail .z-south-body {
	padding-top: 1px;
	background: var(--ftu-bg-surface);
}

.adwindow-detailpane-sub-tab::before {
	content: '';
	position: absolute;
	width: 0;
	height: 0;
	top: 6px;
	left: 5px;
	border-top: 4px solid transparent;
	border-left: 5px solid var(--ftu-brand-text);
	border-right: 4px solid transparent;
	border-bottom: 4px solid transparent;
	margin-top: 5px;
}

<%-- AD Tab --%>
.adtab-content {
	margin: 0;
	padding: 0;
	border: none;
	position: relative;
	background: var(--ftu-bg-canvas);
}

.adtab-grid {
	margin-top: -1px;
	border: none !important;
}
.adtab-grid-south {
	border: none;
	height: 32px;
	background: var(--ftu-bg-surface-subtle);
}
.adtab-grid-south .z-paging {
	border: none;
	padding: 0 8px;
}
.adtab-grid .z-checkbox > input[type="checkbox"] {
	font-size: 14px;
	height: 15px;
	width: 15px;
}
.adtab-grid > .z-grid-header > table > tbody > tr.z-columns > th.z-column > .z-column-content {
	text-overflow: ellipsis;
}

.adtab-form {
	border: none !important;
	margin: 0;
	padding: 0;
}

.adtab-form-borderlayout {
	width: 100%;
	height: 100%;
	position: absolute;
}
.adtab-form-borderlayout .z-center-body {
	background-color: var(--ftu-bg-canvas);
}
.adtab-form-borderlayout .z-grid-body {
	background-color: var(--ftu-bg-canvas);
}

.adtab-form-borderlayout .z-south-collapsed:before {
	content: '${u:cleanAmp(u:getMsg(u:getCtx(), "Detail"))}';
	position: absolute;
	font-size: 12px;
	font-weight: 600;
	color: var(--ftu-brand-text);
	text-align: center;
	line-height: 14px;
	left: 8px;
	height: 14px;
	top: 5px;
}

@media screen and (max-height: 767px) {
	.adtab-form-borderlayout.mobile.z-borderlayout > div > .z-south-collapsed > .z-borderlayout-icon.z-icon-chevron-up {
		display: none;
	}
	.adtab-form-borderlayout.mobile.z-borderlayout > div > .adwindow-gridview-detail.z-south {
		height: 50% !important;
	}
}
@media screen and (max-height: 600px) {
	.adtab-form-borderlayout.mobile.z-borderlayout > div > .adwindow-gridview-detail.z-south {
		height: 60% !important;
	}
}
@media screen and (max-height: 500px) {
	.adtab-form-borderlayout.mobile.z-borderlayout > div > .adwindow-gridview-detail.z-south {
		height: 70% !important;
	}
}
@media screen and (max-height: 400px) {
	.adtab-form-borderlayout.mobile.z-borderlayout > div > .adwindow-gridview-detail.z-south {
		height: 80% !important;
	}
}

@media screen and (min-width: 600px) {
	.adwindow-detailpane-adtab-grid-south .z-paging ul > li {
		display: inline !important;
	}
}

<%-- Record Info & Activity Cards --%>
.activity-card {
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-md);
	background: var(--ftu-bg-surface);
	box-shadow: var(--ftu-shadow-xs);
	margin-left: 4px;
	margin-right: 4px;
	padding: 4px;
}
.activity-card-spacing {
	margin-top: 8px;
}
.activity-card .help-content {
	font-size: 13px;
	line-height: 1.35em;
	color: var(--ftu-text-primary);
}
.mobile .activity-card .help-content {
	font-size: 15px;
}
.record-info-dialog pre {
	margin: 6px 10px;
	font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", "Courier New", monospace;
	font-size: 12px;
	line-height: 1.45;
	color: var(--ftu-text-primary);
	white-space: pre-wrap;
	word-break: break-word;
}
html[data-ftu-theme="dark"] .record-info-dialog .z-north-body,
html[data-ftu-theme="dark"] .record-info-dialog .z-center-body,
html[data-ftu-theme="dark"] .record-info-dialog pre,
html[data-ftu-theme="dark"] .field-record-info-dialog .z-north-body,
html[data-ftu-theme="dark"] .field-record-info-dialog .z-north-body .z-label {
	color: #ffffff !important;
}
.record-info-dialog .record-info-radiogroup {
	padding: 6px 6px 10px 6px;
}
.record-info-dialog .record-info-changelog-table {
	margin-left: 4px;
	margin-right: 4px;
}

@media only screen and (max-device-width: 700px) {
	.mobile .adtab-grid > .z-cell > .z-label,
	.mobile .adtab-grid > .z-grid-header > table > tbody > tr.z-columns > th.z-column > .z-column-content {
		white-space: pre-line;
	}
}

.mobile-overflow-link {
	font-weight: 700;
	text-decoration: none;
	transition: background 0.3s ease;
	background-position: center;
}
.mobile-overflow-link:active {
	background-color: var(--ftu-primary-soft-strong);
	background-size: 80%;
	transition: background 0s;
}
.adwindow-status-docstatus .z-label.mobile-overflow-link {
	width: 18px;
	cursor: pointer;
	display: inline-block;
}

.slide-right-out {
	animation: slide-right-out 0.3s forwards ease-in;
}
@keyframes slide-right-out {
	0% { transform: translateX(0%); }
	100% { transform: translateX(100%); }
}
.slide-right-in {
	animation: slide-right-in 0.3s forwards ease-out;
}
@keyframes slide-right-in {
	0% { transform: translateX(-100%); }
	100% { transform: translateX(0%); }
}
.slide-left-out {
	animation: slide-left-out 0.3s forwards ease-in;
}
@keyframes slide-left-out {
	0% { transform: translateX(0%); }
	100% { transform: translateX(-100%); }
}
.slide-left-in {
	animation: slide-left-in 0.3s forwards ease-out;
}
@keyframes slide-left-in {
	0% { transform: translateX(100%); }
	100% { transform: translateX(0%); }
}

@media only screen and (max-device-width: 700px) {
	.adwindow-detailpane-toolbar .z-paging-button {
		margin-right: 2px;
	}
	.adwindow-detailpane-toolbar .z-paging-input {
		margin-left: 3px;
	}
	.adwindow-detailpane-toolbar .z-paging-text {
		margin-right: 3px;
	}
	.adwindow-detailpane-toolbar {
		padding-left: 0;
		padding-right: 0;
	}
}
@media only screen and (max-device-width: 350px) {
	.adwindow-detailpane-toolbar .z-paging-input {
		width: 30px;
	}
}
