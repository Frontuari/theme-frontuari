<%-- Frontuari Prime — Info Window --%>
.info-panel .z-window-overlapped,
.info-panel .z-window-highlighted {
	background-color: var(--ftu-bg-surface) !important;
}
.info-panel .z-window-highlighted .z-window-content {
	padding: 0;
}
.info-panel.z-window .z-borderlayout > div > .z-north {
	max-height: 50%;
	background: var(--ftu-bg-canvas);
}

.info-panel .z-grid {
	border: none !important;
	background: transparent;
}

.info-panel .z-listbox {
	width: 99% !important;
	position: relative;
	margin: auto;
}
.info-panel .z-listheader > .z-listheader-content {
	white-space: pre-line;
	text-overflow: ellipsis;
}

.info-panel .z-south {
	margin-top: 2px;
	background: var(--ftu-bg-surface-subtle);
}

.info-panel .statusBar > div > .z-west,
.info-panel .statusBar > div > .z-east {
	border: none;
}
