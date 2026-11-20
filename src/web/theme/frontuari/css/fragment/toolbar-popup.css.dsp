<%-- Frontuari Prime — Toolbar Report Popup Window --%>
.toolbar-popup-window {
	border: 1px solid var(--ftu-border-default);
	background: var(--ftu-bg-surface-elevated);
}
.toolbar-popup-window .z-window-content {
	padding: 0;
	background: var(--ftu-bg-surface-elevated);
}
.toolbar-popup-window.z-window.z-window-noheader {
	padding: 6px;
	padding-bottom: 0;
}
.toolbar-popup-window::before {
	border-bottom: 7px solid var(--ftu-border-default);
	border-left: 7px solid transparent;
	border-right: 7px solid transparent;
	content: "";
	display: inline-block;
	left: 9px;
	position: absolute;
	top: -7px;
}
.toolbar-popup-window::after {
	border-bottom: 6px solid var(--ftu-bg-surface-elevated);
	border-left: 6px solid transparent;
	border-right: 6px solid transparent;
	content: "";
	display: inline-block;
	left: 10px;
	position: absolute;
	top: -6px;
}
.toolbar-popup-window .dialog-footer {
	padding: 6px;
}
