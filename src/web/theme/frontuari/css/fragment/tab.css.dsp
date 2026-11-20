<%-- Frontuari Prime — Modern Tabbox & Distinct Card-Tab Separation --%>
.z-tabbox {
	background: var(--ftu-bg-surface);
	border-color: var(--ftu-border-subtle);
}
.z-tabs {
	background: var(--ftu-tabstrip-bg) !important;
	border-bottom: 1px solid var(--ftu-tab-border) !important;
	padding: 4px 6px 0 6px;
}
.z-tabs-content {
	border-bottom: none !important;
}
.z-tab {
	background: var(--ftu-tab-inactive-bg) !important;
	border: 1px solid var(--ftu-tab-border) !important;
	border-bottom: none !important;
	border-radius: var(--ftu-radius-sm) var(--ftu-radius-sm) 0 0 !important;
	margin-right: 4px !important;
	box-sizing: border-box;
	transition: background-color 0.14s ease, border-color 0.14s ease, color 0.14s ease;
}
.z-tab:not(.z-tab-selected):hover {
	background: var(--ftu-tab-inactive-hover-bg) !important;
	border-color: var(--ftu-primary-border) !important;
}
.z-tab-text {
	color: var(--ftu-text-secondary);
	font-weight: 500;
}
.z-tab:not(.z-tab-selected):hover .z-tab-text {
	color: var(--ftu-text-primary);
}
.z-tab-selected,
.z-tab-selected:hover {
	background: var(--ftu-tab-active-bg) !important;
	border-color: var(--ftu-tab-active-border) !important;
	border-top: 2.5px solid var(--ftu-brand-text) !important;
	border-bottom: 1px solid var(--ftu-tab-active-bg) !important;
	margin-bottom: -1px;
	position: relative;
	z-index: 2;
	box-shadow: 0 -1px 4px rgba(13, 30, 62, 0.06);
}
.z-tab-selected .z-tab-text,
.z-tab-selected .z-tab-text:hover {
	color: var(--ftu-brand-text);
	font-weight: 600;
}
.z-tab-selected .z-tab-button {
	color: var(--ftu-brand-text);
}
.z-tabpanel {
	border-top-color: var(--ftu-tab-border);
	color: var(--ftu-text-primary);
}

.z-tab-close {
	top: 4px;
	margin-right: 2px;
	padding-right: 18px;
}

.z-tab-button {
	width: 22px;
	color: var(--ftu-text-muted);
	transition: color 0.14s ease;
}
.z-tab-button:hover {
	color: var(--ftu-danger);
}

.z-tab-button [class*="z-icon-"] {
	font-weight: 400;
	font-size: 10px;
}

.z-tabbox-icon.z-tabbox-left-scroll,
.z-tabbox-icon.z-tabbox-right-scroll {
	padding: 0;
	border-radius: 0;
	background: var(--ftu-tabstrip-bg) !important;
	border-color: var(--ftu-tab-border) !important;
	color: var(--ftu-text-secondary) !important;
	margin-top: 0;
}
.z-tabbox-icon.z-tabbox-left-scroll:hover,
.z-tabbox-icon.z-tabbox-right-scroll:hover {
	color: var(--ftu-brand-text) !important;
	background: var(--ftu-primary-soft) !important;
}

.z-tabbox-icon.z-tabbox-left-scroll .z-icon-chevron-left,
.z-tabbox-icon.z-tabbox-right-scroll .z-icon-chevron-right {
	opacity: 1;
}
