<%-- Frontuari Prime — Modern Action Toolbars --%>
.toolbar {
	padding: 0;
}

.toolbar-button {
	background-color: transparent;
	margin-left: 1px;
	margin-right: 1px;
	width: 30px;
	height: 30px;
	padding: 2px;
	border-radius: var(--ftu-radius-sm);
	transition: background-color 0.14s ease, color 0.14s ease, transform 0.12s ease;
}
.toolbar-button .z-toolbarbutton-content {
	width: 24px;
	height: 24px;
	padding: 1px;
	border: none;
}

.toolbar-overflow-popup-vertical .toolbar-button,
.toolbar-overflow-popup-vertical .toolbar-button .z-toolbarbutton-content {
	width: auto;
}

.depressed img {
	border-width: 1px;
	border-color: var(--ftu-primary-border);
	background-color: var(--ftu-primary-soft-strong);
	border-radius: var(--ftu-radius-xs);
	padding: 0 1px;
}

.disableFilter img {
	opacity: 0.25;
	background-color: transparent;
}
html[data-ftu-theme="dark"] .toolbar-button:not([disabled]) img {
	filter: brightness(1.12) contrast(1.04);
}

.z-toolbar {
	padding: 5px 12px 5px 6px;
	background: var(--ftu-bg-surface);
	border-bottom: 1px solid var(--ftu-border-subtle);
}

.z-toolbar.z-toolbar-tabs {
	padding-top: 0;
	padding-bottom: 0;
	background: var(--ftu-tabstrip-bg) !important;
	background-color: var(--ftu-tabstrip-bg) !important;
	background-image: none !important;
	border-bottom: 1px solid var(--ftu-tab-border) !important;
	color: var(--ftu-text-secondary);
}
.z-toolbar-start {
	width: 100%;
}
.z-toolbarbutton [class^="z-icon-"] {
	color: inherit;
}
.z-toolbarbutton.toolbarbutton-with-text [class^="z-icon-"] {
	padding-right: 5px;
}
.z-toolbarbutton.xlarge-toolbarbutton [class^="z-icon-"] {
	font-size: 24px;
}
.z-toolbarbutton.large-toolbarbutton [class^="z-icon-"] {
	font-size: 20px;
}
.z-toolbarbutton.medium-toolbarbutton [class^="z-icon-"] {
	font-size: 16px;
}
.z-toolbarbutton.small-toolbarbutton [class^="z-icon-"] {
	font-size: 12px;
}
.z-toolbarbutton {
	display: inline-flex;
	align-items: center;
	color: var(--ftu-text-secondary);
	flex-shrink: 0;
	border-radius: var(--ftu-radius-sm);
	border: 1px solid transparent;
	transition: background-color 0.14s ease, color 0.14s ease, border-color 0.14s ease;
}
.z-toolbarbutton:hover {
	color: var(--ftu-brand-text);
	background-color: var(--ftu-primary-soft);
	border-color: transparent;
}
.z-toolbarbutton:focus {
	color: var(--ftu-brand-text);
	background-color: var(--ftu-primary-soft);
	border-color: var(--ftu-primary-border);
	box-shadow: 0 0 0 2px var(--ftu-focus-ring);
}
.z-toolbarbutton:active {
	color: var(--ftu-text-on-primary);
	background-color: var(--ftu-primary);
}
.z-toolbarbutton .z-toolbarbutton-content {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
}
.z-toolbar-content {
	display: flex;
	align-items: center;
}
.z-toolbar.space-between-content .z-toolbar-content {
	justify-content: space-between;
}
.z-toolbarbutton-checked {
	color: var(--ftu-text-on-primary) !important;
	background-color: var(--ftu-primary) !important;
	box-shadow: var(--ftu-shadow-xs);
}
.z-toolbarbutton[disabled],
.z-toolbarbutton[disabled]:hover {
	background-color: transparent !important;
	color: var(--ftu-text-disabled) !important;
	border-color: transparent !important;
}

<%-- Toolbar button with font icon --%>
@media screen and (max-width: 767px) {
	.font-icon-toolbar-button.toolbar-button [class^="z-icon-"] {
		font-size: 18px;
		color: inherit;
	}
}
@media screen and (min-width: 768px) {
	.font-icon-toolbar-button.toolbar-button [class^="z-icon-"] {
		font-size: 16px;
		color: inherit;
	}
}

.font-icon-toolbar-button.toolbar-button {
	color: var(--ftu-text-secondary);
}
.font-icon-toolbar-button.toolbar-button:hover {
	color: var(--ftu-brand-text);
	background-color: var(--ftu-primary-soft);
}
.font-icon-toolbar-button.toolbar-button.z-toolbarbutton-checked,
.font-icon-toolbar-button.toolbar-button.z-toolbarbutton-checked:hover {
	color: var(--ftu-text-on-primary) !important;
	background-color: var(--ftu-primary) !important;
}
.font-icon-toolbar-button.toolbar-button,
.font-icon-toolbar-button.toolbar-button .z-toolbarbutton-content {
	display: inline-flex;
	align-items: center;
	justify-content: center;
}
.font-icon-toolbar-button .z-toolbarbutton-content {
	color: inherit;
}
.font-icon-menuitem i {
	vertical-align: middle;
}
.toolbar-overflow-popup-vertical .font-icon-toolbar-button.toolbar-button,
.toolbar-overflow-popup-vertical .font-icon-toolbar-button.toolbar-button .z-toolbarbutton-content {
	justify-content: flex-start;
}

.toolbar-searchbox {
	margin-right: 10px;
	margin-left: 10px;
	border: 1px;
}
@media screen and (max-width: 768px) {
	.toolbar-searchbox {
		display: none;
		width: 0;
	}
}
