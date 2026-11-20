<%-- Frontuari Prime — Online Help Window --%>
.help-window {
	position: relative;
	color: var(--ftu-text-primary);
}
.help-window-header {
	padding: 12px 20px;
}
.help-window-title {
	font-family: var(--ftu-font-display);
	font-weight: 700;
	color: var(--ftu-brand-text);
}
.help-window-tabs {
	color: var(--ftu-brand-text);
}
.help-window-content {
	border-top: 1px solid var(--ftu-border-subtle);
}
.help-window-content-r {
	border-left: 1px solid var(--ftu-border-subtle);
	padding: 8px 12px;
}
.help-window-tab {
	border-bottom: 1px solid var(--ftu-border-subtle);
}
.help-window-tab-header {
	background-color: var(--ftu-table-header-bg);
}
.help-window-tab-name {
	padding: 5px 15px !important;
	color: var(--ftu-table-header-text);
	font-weight: 600;
}
.help-window-tab-description {
	padding: 5px !important;
}
.help-window-fields {
	border-bottom: 1px solid var(--ftu-border-subtle);
	color: var(--ftu-brand-text);
	font-weight: 600;
	padding: 6px 15px;
}
.help-window-field {
	border-bottom: 1px solid var(--ftu-border-subtle);
	padding: 6px 15px;
}
.help-window-field-name {
	color: var(--ftu-brand-text);
	font-weight: 600;
}

.help-window p,
.help-window h3,
.help-window h4,
.help-window h5 {
	display: inline;
}

.help-window-content-r a {
	color: var(--ftu-brand-text) !important;
	text-decoration: underline;
}
.help-window-content-r a:hover {
	text-decoration: none;
}

.help-window-content-l a {
	color: var(--ftu-text-primary) !important;
	text-decoration: none;
}
.help-window-content-l td {
	padding: 8px 20px;
	border-bottom: 1px solid var(--ftu-border-subtle);
}
.help-window-tab td {
	padding: 5px 15px 0 15px;
}
.help-window-content-l tr:hover td {
	background-color: var(--ftu-primary-soft);
}
