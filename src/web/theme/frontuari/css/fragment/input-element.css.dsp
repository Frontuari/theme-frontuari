<%-- Frontuari Prime — Modern Form Inputs, Comboboxes, Dateboxes & Checkboxes --%>

<%-- Attachment Item Chip --%>
.z-attachment-item {
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-sm);
	background-color: var(--ftu-bg-surface-subtle);
	color: var(--ftu-text-primary);
	width: auto !important;
	display: inline-block;
	margin-right: 6px;
	margin-bottom: 6px;
	padding: 2px 8px;
}
.z-attachment-item-del-button {
	float: right;
	background-color: transparent;
}

<%-- Core Input Elements --%>
.z-textbox,
.z-decimalbox,
.z-intbox,
.z-longbox,
.z-doublebox,
.z-datebox-input,
.z-timebox-input,
.z-combobox-input,
.z-bandbox-input,
.z-spinner-input,
.z-doublespinner-input {
	background-color: var(--ftu-bg-input);
	color: var(--ftu-text-primary);
	border: 1px solid var(--ftu-input-border);
	border-radius: var(--ftu-radius-sm);
	min-height: 26px;
	padding: 4px 7px;
	transition: border-color 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
}

.z-combobox-input,
.z-bandbox-input,
.z-datebox-input,
.z-timebox-input,
.z-spinner-input,
.z-doublespinner-input {
	padding-right: 28px;
}

.z-combobox-input.z-combobox-input-full,
.z-bandbox-input.z-bandbox-input-full,
.z-datebox-input.z-datebox-input-full,
.z-timebox-input.z-timebox-input-full {
	padding-right: 7px;
}

.z-textbox:hover,
.z-decimalbox:hover,
.z-intbox:hover,
.z-longbox:hover,
.z-doublebox:hover,
.z-combobox-input.z-combobox-hover,
.z-combobox-input.z-combobox-hover + .z-combobox-button,
.z-bandbox-input.z-bandbox-hover,
.z-bandbox-input.z-bandbox-hover + .z-bandbox-button,
.z-datebox-input.z-datebox-hover,
.z-timebox-input.z-timebox-hover {
	border-color: var(--ftu-border-strong);
}

<%-- Modern Accessible Focus Ring (replaces legacy #FFFFCC yellow) --%>
input:not([type="checkbox"]):not([type="radio"]):focus,
textarea:focus,
.z-textbox:focus,
.z-decimalbox:focus,
.z-intbox:focus,
.z-longbox:focus,
.z-doublebox:focus,
.z-combobox-input:focus,
.z-bandbox-input:focus,
.z-datebox-input:focus,
.z-timebox-input:focus,
.z-spinner-input:focus,
.z-doublespinner-input:focus,
select:focus {
	background-color: var(--ftu-input-focus-bg);
	border-color: var(--ftu-primary) !important;
	box-shadow: 0 0 0 3px var(--ftu-focus-ring);
	outline: none;
}

.z-textbox::placeholder,
.z-decimalbox::placeholder,
.z-intbox::placeholder,
.z-combobox-input::placeholder,
.z-bandbox-input::placeholder,
.z-datebox-input::placeholder {
	color: var(--ftu-text-muted);
	opacity: 0.75;
}

<%-- Combobox / Bandbox / Spinner Trigger Buttons --%>
.z-combobox-button,
.z-bandbox-button,
.z-timebox-button,
.z-spinner-button,
.z-doublespinner-button {
	background-color: var(--ftu-bg-surface-subtle);
	color: var(--ftu-text-secondary);
	border: 1px solid var(--ftu-input-border);
	border-radius: 0 var(--ftu-radius-sm) var(--ftu-radius-sm) 0;
	min-height: 26px;
	height: 26px;
	transition: background-color 0.14s ease, color 0.14s ease, border-color 0.14s ease;
}
.z-combobox-button:hover,
.z-bandbox-button:hover {
	background-color: var(--ftu-primary-soft);
	border-color: var(--ftu-primary-border);
	color: var(--ftu-brand-text);
}
.z-combobox-button:active,
.z-bandbox-button:active {
	background-color: var(--ftu-primary);
	border-color: var(--ftu-primary);
	color: #ffffff;
}
.z-timebox-button > a,
.z-spinner-button > a,
.z-doublespinner-button > a {
	color: var(--ftu-text-secondary);
}
.z-timebox-button > a:hover,
.z-spinner-button > a:hover,
.z-doublespinner-button > a:hover {
	background: var(--ftu-primary-soft);
	color: var(--ftu-brand-text);
}

<%-- Readonly & Disabled States (Clear Distinction Across Light & Dark Modes) --%>
.z-combobox-disabled,
.z-combobox[disabled] {
	color: var(--ftu-text-readonly) !important;
	cursor: default !important;
}
.z-combobox-disabled > input,
.z-bandbox-disabled > input,
.z-datebox-disabled > input,
.z-timebox-disabled > input,
.z-spinner-disabled > input,
.z-doublespinner-disabled > input,
.z-datebox-readonly > input,
.z-timebox-readonly > input,
.z-spinner-readonly > input,
.z-doublespinner-readonly > input {
	color: var(--ftu-text-readonly) !important;
	background-color: var(--ftu-bg-input-readonly) !important;
	border: 1px solid var(--ftu-input-readonly-border) !important;
	cursor: default !important;
}
.z-combobox-disabled > a,
.z-combobox-disabled > span,
.z-bandbox-disabled > a,
.z-datebox-disabled > a,
.z-timebox-disabled > a,
.z-timebox-disabled > span,
.z-spinner-disabled > a,
.z-spinner-disabled > span,
.z-doublespinner-disabled > a,
.z-doublespinner-disabled > span,
.z-datebox-readonly .z-datebox-button,
.z-timebox-readonly .z-timebox-button,
.z-spinner-readonly .z-spinner-button,
.z-doublespinner-readonly .z-doublespinner-button {
	background-color: var(--ftu-bg-input-readonly) !important;
	color: var(--ftu-text-disabled) !important;
	border-color: var(--ftu-input-readonly-border) !important;
}
.z-combobox-text-disabled {
	background-color: var(--ftu-bg-input-readonly) !important;
}
<%-- Active non-typing dropdowns (e.g. Select Query / Report Type) remain interactive --%>
.z-combobox-readonly:not(.z-combobox-disabled) > input,
.z-bandbox-readonly:not(.z-bandbox-disabled) > input {
	background-color: var(--ftu-bg-input);
	color: var(--ftu-text-primary);
	border-color: var(--ftu-input-border);
}
.z-combobox-readonly:not(.z-combobox-disabled) .z-combobox-button,
.z-bandbox-readonly:not(.z-bandbox-disabled) .z-bandbox-button {
	background-color: var(--ftu-bg-surface-subtle);
	color: var(--ftu-text-secondary);
}

.z-comboitem {
	min-height: 18px;
}

.z-textbox-readonly,
.z-intbox-readonly,
.z-longbox-readonly,
.z-doublebox-readonly,
.z-decimalbox-readonly,
.editor-input-disd,
.z-textbox[readonly],
.z-intbox[readonly],
.z-longbox[readonly],
.z-doublebox[readonly],
.z-decimalbox[readonly],
.z-datebox-input[readonly],
.z-timebox-input[readonly],
.z-spinner-input[readonly],
.z-doublespinner-input[readonly],
.z-textbox[disabled],
.z-intbox[disabled],
.z-longbox[disabled],
.z-doublebox[disabled],
.z-decimalbox[disabled],
.z-datebox-input[disabled],
.z-timebox-input[disabled],
.z-spinner-input[disabled],
.z-doublespinner-input[disabled] {
	background-color: var(--ftu-bg-input-readonly) !important;
	color: var(--ftu-text-readonly) !important;
	border: 1px solid var(--ftu-input-readonly-border) !important;
	cursor: default !important;
	opacity: 1 !important;
}

<%-- Active composite lookup boxes (Location, Locator, PAttribute) whose button is enabled stay visually editable --%>
html[data-ftu-theme="dark"] .editor-box:has(> .editor-button:not([disabled])) > .editor-input[readonly]:not(.editor-input-disd) {
	background-color: var(--ftu-bg-input) !important;
	color: var(--ftu-text-primary) !important;
	border-color: var(--ftu-input-border) !important;
	cursor: pointer !important;
}

.z-chosenbox.z-chosenbox-disabled {
	background-color: var(--ftu-bg-input-readonly) !important;
	border-color: var(--ftu-input-readonly-border) !important;
	color: var(--ftu-text-readonly) !important;
}

<%-- Workaround for IDEMPIERE-692 --%>
.z-combobox-popup {
	max-height: 240px;
}

<%-- Datebox --%>
.z-datebox {
	display: inline-flex;
	align-items: center;
	min-height: 26px;
}
.z-datebox-input {
	padding-right: 6px;
	flex: auto;
}
.z-datebox-input:focus + .z-datebox-button {
	border: none;
}
.z-datebox-button {
	border: none;
	border-radius: var(--ftu-radius-sm);
	position: relative;
	width: 26px;
	min-width: 26px;
	height: 26px;
	min-height: 26px;
	flex: auto;
	background: transparent;
	color: var(--ftu-text-secondary);
	padding: 0;
	margin-left: 2px;
	transition: background-color 0.14s ease, color 0.14s ease;
}
.z-datebox-button:hover {
	background-color: var(--ftu-primary-soft) !important;
}
.z-datebox-button > i {
	line-height: 26px;
	font-size: 14px;
}
.z-datebox-button:hover > i {
	color: var(--ftu-brand-text);
}

.z-timebox {
	display: inline-flex;
	min-height: 26px;
}
.z-timebox-button > a > i {
	line-height: 12px;
	transform: translateY(-1px);
}

input[type="checkbox"]:not([disabled]):checked,
input[type="checkbox"]:not([disabled]):indeterminate {
	background-color: var(--ftu-primary);
	border-color: var(--ftu-primary);
	color: #ffffff;
}
html:not([data-ftu-theme="dark"]) input[type="checkbox"][disabled]:checked,
html:not([data-ftu-theme="dark"]) input[type="checkbox"][disabled]:indeterminate {
	background-color: #4f77b3 !important;
	border-color: #3d639c !important;
	color: #ffffff !important;
	-webkit-text-fill-color: #ffffff;
	accent-color: #4f77b3;
	opacity: 1 !important;
}
html:not([data-ftu-theme="dark"]) input[type="checkbox"][disabled]:checked::before,
html:not([data-ftu-theme="dark"]) input[type="checkbox"][disabled]:indeterminate::before {
	color: #ffffff !important;
}
html:not([data-ftu-theme="dark"]) input[type="checkbox"][disabled]:not(:checked):not(:indeterminate) {
	background-color: var(--ftu-bg-input-readonly) !important;
	border-color: var(--ftu-border-default) !important;
}
input[type="checkbox"]:focus {
	border-color: var(--ftu-primary);
	box-shadow: 0 0 0 2px var(--ftu-focus-ring);
	outline: none;
}

.z-label {
	color: var(--ftu-text-primary);
}
