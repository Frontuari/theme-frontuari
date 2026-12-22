<%-- Frontuari Prime — Modern Modals, Dialogs, Popups & Windows --%>
div.wc-modal,
div.wc-modal-none,
div.wc-highlighted,
div.wc-highlighted-none {
	background-color: var(--ftu-bg-surface);
}

.z-window {
	padding: 0;
	background-color: var(--ftu-bg-surface);
	border-color: var(--ftu-border-default);
}
.z-window.z-window-noborder.z-window-noheader.z-window-embedded,
.z-window.z-window-noborder.z-window-noheader.z-window-embedded .z-window-content {
	height: 100%;
}

.z-window-embedded .z-window-header,
.z-window-embedded .z-window-content {
	background-image: none;
}

.z-window-overlapped .z-window-content,
.z-window-modal .z-window-content,
.z-window-highlighted .z-window-content,
.z-window-embedded:not(.ftu-login-window-host) .z-window-content {
	border: none;
	background-color: var(--ftu-bg-surface);
	color: var(--ftu-text-primary);
}
.ftu-login-window-host,
.ftu-login-window-host > .z-window-content {
	background: transparent !important;
	background-color: transparent !important;
	border: none !important;
	box-shadow: none !important;
}

.z-window-header {
	padding: 8px 10px 8px 14px;
	background-color: var(--ftu-bg-surface-subtle);
	border-bottom: 1px solid var(--ftu-border-subtle);
	color: var(--ftu-text-primary);
}
.z-window-embedded > .z-window-header {
	border-radius: 0;
	background-color: transparent;
	border-bottom: none;
}
.z-window-overlapped > .z-window-header,
.z-window-popup > .z-window-header,
.z-window-modal > .z-window-header,
.z-window-highlighted > .z-window-header {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 8px;
	color: var(--ftu-text-primary);
	font-weight: 600;
	font-size: 13.5px;
	line-height: 1.3;
}
.z-window-header > .z-window-icons {
	display: inline-flex;
	align-items: center;
	flex-shrink: 0;
	float: none;
	margin-left: auto;
}
.z-window-header > .z-caption {
	flex: 1 1 auto;
	min-width: 0;
}
.z-window-icon {
	color: var(--ftu-text-muted);
	border-radius: var(--ftu-radius-xs);
}
.z-window-icon:hover {
	color: var(--ftu-brand-text);
	background: var(--ftu-primary-soft);
}
.z-window-close:hover {
	color: var(--ftu-danger);
	background: var(--ftu-danger-soft);
}

.z-window-overlapped,
.z-window-popup,
.z-window-modal,
.z-window-highlighted {
	margin: 0;
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-lg) !important;
	box-shadow: var(--ftu-shadow-lg) !important;
	overflow: hidden;
}

.z-window-embedded-shadow {
	border-radius: 0 !important;
}

.z-modal-mask,
.z-apply-mask {
	background: var(--ftu-modal-backdrop) !important;
	opacity: 1 !important;
	backdrop-filter: blur(2px);
}
.z-modal-mask {
	z-index: 1800 !important;
}
.z-div[style*="background-color: #e4e4e4" i][style*="z-index:999" i],
.z-div[style*="background-color:#e4e4e4" i][style*="z-index:999" i],
.z-div[style*="background-color: #e4e4e4" i][style*="opacity:0.6" i],
.z-div[style*="background-color: rgb(228, 228, 228)" i][style*="z-index: 999" i],
.z-div[style*="background-color: rgb(228, 228, 228)" i][style*="opacity: 0.6" i] {
	background-color: var(--ftu-modal-backdrop) !important;
	opacity: 1 !important;
	backdrop-filter: blur(1.5px);
}

<%-- WebOpenPOS Window Header Compatibility --%>
.wpos-window > .z-window-header {
	font-family: var(--ftu-font-sans) !important;
	background-color: var(--ftu-brand-blue) !important;
	color: #ffffff !important;
	text-align: center;
}

<%-- Dialogs --%>
.embedded-dialog {
	position: absolute;
}
.embedded-dialog .z-window-embedded-header {
	color: #ffffff;
	font-weight: 600;
}
.embedded-dialog .z-window-embedded {
	margin: 0;
}

.popup-dialog .z-window-overlapped .z-window-content,
.popup-dialog .z-window-highlighted .z-window-content {
	padding: 0;
}
.popup-dialog > .z-window-content,
.info-panel > .z-window-content {
	padding: 0;
}
.popup-dialog .dialog-content {
	padding: 14px 16px !important;
}

<%-- Dark Mode Messagebox & ProcessInfoDialog Overrides (overrides hardcoded contentStyle="background-color:#ffffff;") --%>
html[data-ftu-theme="dark"] .popup-dialog > .z-window-content,
html[data-ftu-theme="dark"] .z-messagebox-window > .z-window-content,
html[data-ftu-theme="dark"] .z-window-modal > .z-window-content,
html[data-ftu-theme="dark"] .z-window-highlighted > .z-window-content,
html[data-ftu-theme="dark"] .z-window-overlapped > .z-window-content,
html[data-ftu-theme="dark"] .z-window > .z-window-content[style*="background-color:#fff" i],
html[data-ftu-theme="dark"] .z-window > .z-window-content[style*="background-color: #fff" i],
html[data-ftu-theme="dark"] .z-window > .z-window-content[style*="background-color:white" i],
html[data-ftu-theme="dark"] .z-window > .z-window-content[style*="background-color: white" i],
html[data-ftu-theme="dark"] .z-window[style*="background-color: white" i],
html[data-ftu-theme="dark"] .z-window[style*="background-color:#fff" i],
html[data-ftu-theme="dark"] .z-panel[style*="background-color: white" i],
html[data-ftu-theme="dark"] .z-div[style*="background-color: white" i] {
	background: var(--ftu-bg-surface) !important;
	background-color: var(--ftu-bg-surface) !important;
	color: var(--ftu-text-primary) !important;
}
html[data-ftu-theme="dark"] .popup-dialog .dialog-content,
html[data-ftu-theme="dark"] .popup-dialog .dialog-content td,
html[data-ftu-theme="dark"] .popup-dialog .dialog-content .z-div,
html[data-ftu-theme="dark"] .popup-dialog .dialog-content .z-vbox,
html[data-ftu-theme="dark"] .popup-dialog .dialog-content .z-hbox,
html[data-ftu-theme="dark"] .popup-dialog .dialog-content .z-label:not([class*="MessageBox"]) {
	background-color: transparent !important;
	color: #f1f5f9 !important;
}

.popup-dialog.z-window-overlapped .dialog-footer,
.popup-dialog.z-window-highlighted .dialog-footer,
.popup-dialog.z-window-modal .dialog-footer {
	padding: 12px 16px 10px 16px !important;
}
.popup-dialog.z-window.z-window-overlapped.z-window-shadow,
.popup-dialog.z-window.z-window-noborder.z-window-highlighted.z-window-shadow {
	width: 600px;
}
@media screen and (max-width: 600px) {
	.popup-dialog.z-window.z-window-overlapped.z-window-shadow,
	.popup-dialog.z-window.z-window-noborder.z-window-highlighted.z-window-shadow {
		width: 96vw;
	}
}

.dialog-footer {
	margin-bottom: 0;
	background-color: var(--ftu-bg-surface-subtle);
	border-top: 1px solid var(--ftu-border-subtle);
	box-shadow: none;
}

<%-- Compact Vbox popup dialogs (e.g. WReportExportDialog with hardcoded 150px height) must auto-fit so footer buttons are never clipped --%>
.popup-dialog.z-window-highlighted:has(> .z-window-content > .z-vbox):not(:has(.z-borderlayout)),
.popup-dialog.z-window-modal:has(> .z-window-content > .z-vbox):not(:has(.z-borderlayout)) {
	height: auto !important;
	min-height: 165px;
	max-height: 90vh;
}
.popup-dialog.z-window-highlighted:has(> .z-window-content > .z-vbox):not(:has(.z-borderlayout)) > .z-window-content,
.popup-dialog.z-window-modal:has(> .z-window-content > .z-vbox):not(:has(.z-borderlayout)) > .z-window-content {
	height: auto !important;
	overflow: visible;
}
.popup-dialog > .z-window-content > .z-vbox > tbody > tr > td > .dialog-content {
	width: 100%;
	box-sizing: border-box;
}
.popup-dialog > .z-window-content > .z-vbox .dialog-content .z-label {
	white-space: nowrap;
}

<%-- Notification Message --%>
.z-notification .z-notification-content {
	width: 400px;
}
.z-notification {
	padding: 3px !important;
}
.z-notification-info .z-notification-left {
	border-right-color: transparent;
}
.z-notification-left + .z-notification-icon {
	left: 12px;
}

<%-- Quick Form Read-only Component --%>
.quickform-readonly .z-textbox-readonly,
.quickform-readonly .z-intbox-readonly,
.quickform-readonly .z-longbox-readonly,
.quickform-readonly .z-doublebox-readonly,
.quickform-readonly .z-decimalbox-readonly,
.quickform-readonly .z-datebox-readonly,
.quickform-readonly .z-timebox-readonly,
.quickform-readonly .editor-input-disd,
.quickform-readonly .z-textbox[readonly],
.quickform-readonly .z-intbox[readonly],
.quickform-readonly .z-longbox[readonly],
.quickform-readonly .z-doublebox[readonly],
.quickform-readonly .z-decimalbox[readonly],
.quickform-readonly .z-datebox[readonly],
.quickform-readonly .z-timebox[readonly] {
	color: var(--ftu-text-secondary) !important;
	opacity: 0.9;
}

<%-- Quick Entry Form --%>
.quick-form.z-window .z-center-body > .z-div {
	border: none;
	width: 100%;
	height: 99%;
}
.quick-form.z-window .adtab-grid.z-row .z-cell {
	border-top: 2px solid transparent;
	border-bottom: 2px solid transparent;
}
.quick-form.z-window .adtab-grid.z-row.current-row .z-cell {
	border-top: 2px solid var(--ftu-brand-text) !important;
	border-bottom: 2px solid var(--ftu-brand-text) !important;
}
.quick-form.z-window .z-south-body > .z-div > .z-div {
	height: 20px;
}
.quick-form.z-window .z-south-body .confirm-panel {
	padding-top: 9px;
}

<%-- Record ID Editor Dialog --%>
.recordid-dialog {
	min-width: 400px;
}
.recordid-dialog-content {
	display: flex;
	padding: 12px;
}
.recordid-dialog-labels {
	display: grid;
	text-align: right;
	align-items: center;
}
.recordid-dialog-fields {
	display: grid;
	width: 77%;
}
.recordid-dialog-fields .editor-button {
	top: 8px !important;
}
.recordid-dialog-content .z-combobox,
.recordid-dialog-content .z-textbox {
	width: 98% !important;
	margin: 8px 5px;
}
.recordid-dialog-confirm {
	text-align: end;
	padding: 10px 14px;
	background: var(--ftu-bg-surface-subtle);
	border-top: 1px solid var(--ftu-border-subtle);
}
.recordid-dialog-confirm .z-button {
	margin: 0 5px !important;
	height: 30px;
	padding: 0 12px;
}

.attachment-dialog .z-borderlayout,
.attachment-dialog .z-north,
.attachment-dialog .z-center,
.attachment-dialog .z-center-body {
	background: var(--ftu-bg-surface) !important;
	background-color: var(--ftu-bg-surface) !important;
	color: var(--ftu-text-primary);
}
.attachment-dialog .z-north {
	padding: 8px;
	border-bottom: 1px solid var(--ftu-border-subtle) !important;
}
.attachment-dialog .z-south.dialog-footer {
	background: var(--ftu-bg-surface-subtle) !important;
	background-color: var(--ftu-bg-surface-subtle) !important;
	border-top: 1px solid var(--ftu-border-subtle) !important;
}
.attachment-dialog .z-center-body > .z-div {
	background: transparent !important;
}
.attachment-dialog .z-iframe {
	border: 1px solid var(--ftu-border-subtle);
	border-radius: var(--ftu-radius-sm);
}
