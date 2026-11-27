<%-- Frontuari Prime — Standard & Advanced Find Window --%>
.find-window-simple .z-south .z-hbox, .find-window-advanced .z-south .z-hbox {
	margin-top: 5px;
}

.find-window-simple .img-btn, .find-window-simple .img-btn.btn-ok.z-button, .find-window-simple .img-btn.btn-cancel.z-button,
.find-window-advanced .img-btn, .find-window-advanced .img-btn.btn-ok.z-button, .find-window-advanced .img-btn.btn-cancel.z-button {
	margin: 0 2px;
}

.find-window .z-window-content {
	padding-bottom: 0px;
}
.find-window .z-grid.z-flex-item,
.find-window .z-listbox.z-flex-item,
.find-window .z-toolbar,
.find-window .z-south-body>.z-hbox {
	width: calc(100% - 1px);
}
.find-window .z-toolbar {
	border-bottom: 0px;
}

<%-- Dark Mode Find Window & Saved Query Toolbar (overrides hardcoded background-color: #fff) --%>
html[data-ftu-theme="dark"] .find-window,
html[data-ftu-theme="dark"] .find-window > .z-window-content,
html[data-ftu-theme="dark"] .find-window .z-window,
html[data-ftu-theme="dark"] .find-window .z-window > .z-window-content,
html[data-ftu-theme="dark"] .find-window .z-tabpanels,
html[data-ftu-theme="dark"] .find-window .z-tabpanel,
html[data-ftu-theme="dark"] .find-window .z-borderlayout,
html[data-ftu-theme="dark"] .find-window .z-north,
html[data-ftu-theme="dark"] .find-window .z-center,
html[data-ftu-theme="dark"] .find-window .z-south {
	background: var(--ftu-bg-surface) !important;
	background-color: var(--ftu-bg-surface) !important;
	color: var(--ftu-text-primary) !important;
}
html[data-ftu-theme="dark"] .find-window {
	border: 1px solid var(--ftu-border-default) !important;
}
html[data-ftu-theme="dark"] .find-window .toolbar {
	background: var(--ftu-bg-surface-subtle) !important;
	background-color: var(--ftu-bg-surface-subtle) !important;
	border-bottom: 1px solid var(--ftu-border-subtle);
	padding: 6px 10px;
	color: var(--ftu-text-primary) !important;
}
html[data-ftu-theme="dark"] .find-window .toolbar .z-label {
	color: var(--ftu-text-primary) !important;
	font-weight: 500;
}
html[data-ftu-theme="dark"] .find-window .toolbar .z-toolbarbutton,
html[data-ftu-theme="dark"] .find-window .toolbar .z-toolbarbutton [class^="z-icon-"] {
	color: var(--ftu-text-secondary) !important;
}
html[data-ftu-theme="dark"] .find-window .toolbar .z-toolbarbutton:hover,
html[data-ftu-theme="dark"] .find-window .toolbar .z-toolbarbutton:hover [class^="z-icon-"] {
	color: var(--ftu-brand-text) !important;
	background-color: var(--ftu-primary-soft) !important;
}
html[data-ftu-theme="dark"] .find-window .statusbar {
	background: var(--ftu-bg-surface-subtle) !important;
	background-color: var(--ftu-bg-surface-subtle) !important;
	border-top: 1px solid var(--ftu-border-subtle);
	color: var(--ftu-text-secondary) !important;
}
