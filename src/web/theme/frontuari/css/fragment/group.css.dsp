<%-- Frontuari Prime — Collapsible Form Field Groups & List Groups --%>
tr.z-group {
	background: transparent;
}

.z-group-header .z-label,
.z-group .z-group-content {
	color: var(--ftu-brand-text);
	width: auto;
	font-weight: 600;
	font-size: 12.5px;
	letter-spacing: 0.01em;
}

.z-group td.z-group-inner {
	overflow: hidden !important;
	border-bottom: 1.5px solid var(--ftu-primary-border) !important;
	border-top: 0 !important;
	padding: 8px 4px 4px 4px;
	background: transparent !important;
}

.mobile .z-group td.z-group-inner {
	padding: 10px 4px 6px 4px;
}
.mobile .z-group td.z-group-inner .z-group-icon {
	height: 24px;
	line-height: 24px;
	font-size: 20px;
}
.mobile .z-group td.z-group-inner .z-label {
	line-height: 24px;
}

.z-group-icon {
	display: inline-block;
	font-family: FontAwesome;
	font-weight: normal;
	font-style: normal;
	color: var(--ftu-brand-text);
	-webkit-font-smoothing: antialiased;
	-moz-osx-font-smoothing: grayscale;
}
.z-group-icon-close:before {
	content: "\f0da";
	font-weight: 900;
}
.z-group-icon-open:before {
	content: "\f0d7";
	font-weight: 900;
}

div.z-listbox-body .z-listgroup-header {
	padding-top: 5px;
	padding-bottom: 5px;
	border-bottom: 1px solid var(--ftu-border-default);
}
.z-listgroup-inner {
	background: var(--ftu-bg-surface-subtle) !important;
	border-color: var(--ftu-border-default) !important;
}
.z-listgroup.z-listgroup-open .z-listgroup-inner {
	border-bottom: 2px solid var(--ftu-brand-text) !important;
}
.z-listgroup.z-listgroup-open .z-listgroup-inner .z-listgroup-icon,
.z-listgroup.z-listgroup-open .z-listgroup-inner .z-listcell-content {
	color: var(--ftu-brand-text) !important;
	font-weight: 600;
}
.z-listgroup-header-content > .z-listitem-checkable.z-listitem-checkbox {
	display: none;
}
.z-listgroup-icon {
	display: inline-block;
	font-weight: bold;
	font-style: normal;
	height: 22px;
	width: 22px;
	font-size: 18px;
	padding-top: 2px;
	color: var(--ftu-brand-text);
}
.z-icon-listgroup-close::before {
	content: "\f105";
}
.z-icon-listgroup-open::before {
	content: "\f107";
}
