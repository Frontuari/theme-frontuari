<%-- Modern ZK 10 Widget Normalization & Complete Light/Dark Surface Coverage --%>

<%-- Typography inheritance across ZK components while preserving FontAwesome icon glyphs --%>
.z-label,
.z-a,
.z-button,
.z-toolbarbutton,
.z-textbox,
.z-decimalbox,
.z-intbox,
.z-longbox,
.z-doublebox,
.z-combobox-input,
.z-bandbox-input,
.z-datebox-input,
.z-timebox-input,
.z-spinner-input,
.z-doublespinner-input,
.z-comboitem,
.z-column-content,
.z-row-content,
.z-cell,
.z-listheader-content,
.z-listcell-content,
.z-treecol-content,
.z-treecell-content,
.z-tab,
.z-window-header,
.z-panel-header,
.z-caption-content,
.z-groupbox-title-content,
.z-menu-text,
.z-menuitem-text,
.z-popup-content,
.z-notification-content,
.z-toast-content,
.z-paging-button,
.z-paging-input,
.z-paging-text,
.z-paging-info,
.z-calendar,
.z-calendar th,
.z-calendar-title,
.z-chosenbox-item-content,
.z-chosenbox-sel-item-cnt,
.z-chosenbox-input,
.z-chosenbox-inp,
.z-chosenbox-popup,
.z-chosenbox-pp,
.z-chosenbox-option {
	font-family: var(--ftu-font-sans);
}

<%-- Links --%>
.z-a {
	color: var(--ftu-brand-text);
	text-decoration: none;
	transition: color 0.15s ease;
}
.z-a:hover {
	color: var(--ftu-primary-hover);
	text-decoration: underline;
}

<%-- Panels, Groupboxes & Captions --%>
.z-panel {
	background: var(--ftu-bg-surface);
	border: 1px solid var(--ftu-border-subtle);
	border-radius: var(--ftu-radius-md);
}
.z-panel-head {
	background: var(--ftu-bg-surface-subtle);
}
.z-panel-header {
	color: var(--ftu-text-primary);
	font-weight: 600;
}
.z-panel-body {
	background: var(--ftu-bg-surface);
	color: var(--ftu-text-primary);
}
.z-groupbox > .z-groupbox-header {
	color: var(--ftu-text-primary);
	background: transparent;
	border-color: var(--ftu-border-default);
}
.z-groupbox-title-content {
	font-weight: 600;
	color: var(--ftu-brand-text);
	background: var(--ftu-bg-surface);
	padding: 0 6px;
}
.z-groupbox-content {
	border-color: var(--ftu-border-default);
	background: var(--ftu-bg-surface);
	color: var(--ftu-text-primary);
	border-radius: 0 0 var(--ftu-radius-sm) var(--ftu-radius-sm);
}
.z-groupbox-3d > .z-groupbox-header {
	background: var(--ftu-bg-surface-subtle);
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-sm) var(--ftu-radius-sm) 0 0;
}

<%-- Popups, Menus, Dropdowns & Comboboxes --%>
.z-popup-content,
.z-menupopup,
.z-combobox-popup,
.z-bandbox-popup,
.z-datebox-popup,
.z-timebox-popup,
.z-chosenbox-popup,
.z-chosenbox-pp,
.z-toolbar-popup {
	background-color: var(--ftu-bg-surface-elevated);
	color: var(--ftu-text-primary);
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-md);
	box-shadow: var(--ftu-shadow-md);
}
.z-menubar {
	background: var(--ftu-bg-surface);
	border-color: var(--ftu-border-subtle);
}
.z-menu-content,
.z-menuitem-content,
.z-menupopup .z-menu-content,
.z-menupopup .z-menuitem-content {
	color: var(--ftu-text-primary);
	background: transparent;
	border-radius: var(--ftu-radius-sm);
	padding: 4px 10px;
	transition: background-color 0.12s ease, color 0.12s ease;
}
.z-menu-content:hover,
.z-menuitem-content:hover,
.z-menupopup .z-menu-hover > .z-menu-content,
.z-menupopup .z-menuitem-hover > .z-menuitem-content {
	background-color: var(--ftu-primary-soft);
	color: var(--ftu-brand-text);
}
.z-menu-selected > .z-menu-content,
.z-menuitem-selected > .z-menuitem-content,
.z-menu-content:active:not([disabled]),
.z-menuitem-content:active:not([disabled]) {
	background-color: var(--ftu-primary);
	color: var(--ftu-text-on-primary);
}
.z-menu-content[disabled],
.z-menuitem-content[disabled],
.z-menupopup .z-menu-content[disabled],
.z-menupopup .z-menuitem-content[disabled],
.z-menupopup .z-menu-content[disabled]:hover,
.z-menupopup .z-menuitem-content[disabled]:hover,
.z-menupopup .z-menu-content[disabled]:focus,
.z-menupopup .z-menuitem-content[disabled]:focus,
.z-menupopup .z-menu-content[disabled]:active,
.z-menupopup .z-menuitem-content[disabled]:active {
	background: transparent !important;
	background-color: transparent !important;
	color: var(--ftu-text-disabled) !important;
	cursor: not-allowed !important;
}
.z-menupopup .z-menuseparator {
	border-bottom-color: var(--ftu-border-subtle);
}

<%-- Comboitems & Chosenbox Options --%>
.z-comboitem,
.z-comboitem a,
.z-comboitem a:visited {
	color: var(--ftu-text-primary);
	border-radius: var(--ftu-radius-xs);
	padding: 4px 8px;
}
.z-comboitem-inner,
.z-comboitem-content {
	color: var(--ftu-text-secondary);
}
.z-comboitem:hover {
	background-color: var(--ftu-primary-soft);
}
.z-comboitem-selected {
	background-color: var(--ftu-primary-soft-strong);
	color: var(--ftu-brand-text);
	font-weight: 600;
}
.z-chosenbox {
	background: var(--ftu-bg-input) !important;
	background-color: var(--ftu-bg-input) !important;
	background-image: none !important;
	border: 1px solid var(--ftu-input-border) !important;
	border-radius: var(--ftu-radius-sm) !important;
	color: var(--ftu-text-primary) !important;
}
.z-chosenbox-focus {
	border-color: var(--ftu-primary) !important;
	box-shadow: 0 0 0 3px var(--ftu-focus-ring) !important;
}
.z-chosenbox-input,
.z-chosenbox-inp {
	color: var(--ftu-text-primary) !important;
	background: transparent !important;
	border: 0 !important;
	outline: none !important;
	box-shadow: none !important;
}
.z-chosenbox-item,
.z-chosenbox-sel-item {
	background: var(--ftu-primary-soft-strong) !important;
	background-color: var(--ftu-primary-soft-strong) !important;
	background-image: none !important;
	color: var(--ftu-text-primary) !important;
	border: 1px solid var(--ftu-primary-border) !important;
	border-radius: var(--ftu-radius-xs) !important;
}
.z-chosenbox-item-content,
.z-chosenbox-sel-item-cnt {
	color: var(--ftu-text-primary) !important;
}
.z-chosenbox-item-focus,
.z-chosenbox-sel-item-focus {
	background: var(--ftu-primary) !important;
	background-color: var(--ftu-primary) !important;
	border-color: var(--ftu-primary-hover) !important;
	color: var(--ftu-text-on-primary) !important;
}
.z-chosenbox-item-focus .z-chosenbox-item-content,
.z-chosenbox-sel-item-focus .z-chosenbox-sel-item-cnt {
	color: var(--ftu-text-on-primary) !important;
}
.z-chosenbox-pp,
.z-chosenbox-popup {
	background: var(--ftu-bg-surface-elevated) !important;
	background-color: var(--ftu-bg-surface-elevated) !important;
	color: var(--ftu-text-primary) !important;
	border: 1px solid var(--ftu-border-default) !important;
	border-radius: var(--ftu-radius-md) !important;
	box-shadow: var(--ftu-shadow-md) !important;
}
.z-chosenbox-select {
	background: transparent !important;
	color: var(--ftu-text-primary) !important;
}
.z-chosenbox-option {
	background-color: transparent !important;
	color: var(--ftu-text-primary) !important;
	padding: 5px 10px !important;
	border-radius: var(--ftu-radius-xs);
}
.z-chosenbox-option:hover,
.z-chosenbox-option-hover,
.z-chosenbox-option-over {
	background: var(--ftu-primary-soft-strong) !important;
	background-color: var(--ftu-primary-soft-strong) !important;
	color: var(--ftu-text-primary) !important;
}
.z-chosenbox-empty {
	background: transparent !important;
	color: var(--ftu-text-muted) !important;
	padding: 6px 10px !important;
}
.z-chosenbox-empty-creatable {
	background: var(--ftu-primary-soft) !important;
	color: var(--ftu-brand-text) !important;
}

<%-- Datebox / Calendar Widget --%>
.z-calendar {
	background-color: var(--ftu-bg-surface-elevated);
	color: var(--ftu-text-primary);
	border-radius: var(--ftu-radius-md);
}
.z-calendar th {
	color: var(--ftu-text-muted);
	font-weight: 600;
}
.z-calendar-title,
.z-calendar-cell,
.z-calendar-weekday,
.z-calendar-weekend {
	color: var(--ftu-text-primary);
}
.z-calendar-title:hover {
	color: var(--ftu-brand-text);
}
.z-calendar-icon {
	color: var(--ftu-text-secondary);
}
.z-calendar-icon:hover {
	color: var(--ftu-brand-text);
}
.z-calendar-cell:hover {
	background: var(--ftu-primary-soft);
	color: var(--ftu-brand-text);
}
.z-calendar-outside,
.z-calendar-outrange,
.z-calendar-weekofyear {
	color: var(--ftu-text-disabled) !important;
}
.z-calendar-selected,
.z-calendar-selected:hover {
	background: var(--ftu-primary);
	color: var(--ftu-text-on-primary);
}
.z-calendar-today {
	background-color: var(--ftu-bg-surface-subtle);
	border-color: var(--ftu-border-default);
}
.z-calendar-today .z-calendar-title {
	color: var(--ftu-brand-text);
	font-weight: 600;
}
.z-calendar-today:hover {
	background-color: var(--ftu-primary-soft);
}

<%-- Paging Bar --%>
.z-paging {
	background: var(--ftu-bg-surface-subtle);
	border-color: var(--ftu-border-subtle);
}
.z-paging-button {
	color: var(--ftu-text-secondary);
	border-radius: var(--ftu-radius-sm);
}
.z-paging-button:hover {
	background-color: var(--ftu-primary-soft);
	color: var(--ftu-brand-text);
}
.z-paging-button:active {
	background-color: var(--ftu-primary);
	color: var(--ftu-text-on-primary);
}
.z-paging-button[disabled] {
	color: var(--ftu-text-disabled);
}
.z-paging-input {
	background: var(--ftu-bg-input);
	color: var(--ftu-text-primary);
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-xs);
}
.z-paging-text,
.z-paging-info {
	color: var(--ftu-text-secondary);
}
.z-grid-paging-top,
.z-grid-paging-bottom,
.z-listbox-paging-top,
.z-listbox-paging-bottom,
.z-tree-paging-top,
.z-tree-paging-bottom {
	border-color: var(--ftu-border-subtle);
}

<%-- Checkboxes, Radios & Switches --%>
.z-checkbox-content,
.z-radio-content {
	color: var(--ftu-text-primary);
	margin-left: 4px;
}
input[type="checkbox"],
input[type="radio"] {
	accent-color: var(--ftu-primary);
}
.z-checkbox-switch-on > .z-checkbox-mold,
.z-checkbox-toggle-on > .z-checkbox-mold {
	background-color: var(--ftu-primary);
}
.z-listitem-checkable,
.z-listheader-checkable,
.z-listgroup-checkable,
.z-treerow-checkable,
.z-treecol-checkable {
	background: var(--ftu-bg-input);
	border-color: var(--ftu-border-default);
	color: var(--ftu-brand-text);
}
.z-listitem-selected > .z-listcell > .z-listcell-content > .z-listitem-checkable .z-listitem-icon.z-icon-radio,
.z-treerow-selected > .z-treecell > .z-treecell-content > .z-treerow-checkable .z-treerow-icon.z-icon-radio {
	background: var(--ftu-primary);
}

<%-- Notifications, Toasts, Messageboxes & Errorboxes --%>
.z-notification-info .z-notification-content,
.z-notification-warning .z-notification-content,
.z-notification-error .z-notification-content,
.z-toast-info .z-toast-content,
.z-toast-warning .z-toast-content,
.z-toast-error .z-toast-content {
	background-color: var(--ftu-bg-surface-elevated);
	color: var(--ftu-text-primary);
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-md);
	box-shadow: var(--ftu-shadow-lg);
}
.z-notification-info .z-notification-close > .z-notification-icon,
.z-notification-warning .z-notification-close > .z-notification-icon,
.z-notification-error .z-notification-close > .z-notification-icon,
.z-toast-info .z-toast-close > .z-toast-icon,
.z-toast-warning .z-toast-close > .z-toast-icon,
.z-toast-error .z-toast-close > .z-toast-icon {
	color: var(--ftu-text-secondary);
}
.z-messagebox .z-label {
	color: var(--ftu-text-primary);
}
.z-errorbox-content {
	background: var(--ftu-danger-soft);
	color: var(--ftu-danger);
	border: 1px solid var(--ftu-danger);
	border-radius: var(--ftu-radius-sm);
	box-shadow: var(--ftu-shadow-md);
}
.z-separator-vertical-bar {
	border-left-color: var(--ftu-border-default);
}
.z-separator-horizontal-bar {
	border-top-color: var(--ftu-border-subtle);
}

<%-- Borderlayout Base Regions in Dark/Light --%>
.z-borderlayout,
.z-north,
.z-south,
.z-west,
.z-east,
.z-center {
	background: var(--ftu-bg-surface);
	color: var(--ftu-text-primary);
}
.z-north-body,
.z-south-body,
.z-west-body,
.z-east-body,
.z-center-body {
	color: var(--ftu-text-primary);
}
.z-north-header,
.z-south-header,
.z-west-header,
.z-east-header,
.z-center-header {
	background: var(--ftu-bg-surface-subtle);
	color: var(--ftu-text-primary);
	border-bottom-color: var(--ftu-border-subtle);
}
.z-west-collapsed,
.z-east-collapsed,
.z-north-collapsed,
.z-south-collapsed {
	background: var(--ftu-bg-surface-subtle);
	color: var(--ftu-text-secondary);
	border-color: var(--ftu-border-subtle);
}
.z-borderlayout-icon {
	color: var(--ftu-text-secondary);
}
.z-borderlayout-icon:hover {
	color: var(--ftu-brand-text);
}

<%-- PA Performance Analysis Legacy Tables (PAPanel.css override) --%>
.pa-content {
	background-color: var(--ftu-bg-surface) !important;
	color: var(--ftu-text-primary) !important;
}
.pa-hrefNode {
	color: var(--ftu-brand-text) !important;
}
.pa-dataGrid {
	background-color: var(--ftu-bg-surface) !important;
	border-color: var(--ftu-border-default) !important;
	color: var(--ftu-text-primary) !important;
}
.pa-dataGrid th,
.pa-label {
	background-color: var(--ftu-table-header-bg) !important;
	color: var(--ftu-table-header-text) !important;
	border-color: var(--ftu-border-default) !important;
	font-weight: 600 !important;
}
.pa-dataGrid td,
.pa-tdlabel,
.pa-tdvalue {
	background-color: var(--ftu-bg-surface) !important;
	color: var(--ftu-text-primary) !important;
	border-color: var(--ftu-border-subtle) !important;
}
