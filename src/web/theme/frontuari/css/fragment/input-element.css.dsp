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
	border: 1px solid var(--ftu-border-default);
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
	border: 1px solid var(--ftu-border-default);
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

<%-- Readonly & Disabled States --%>
.z-combobox-disabled,
.z-combobox[disabled] {
	color: var(--ftu-text-secondary) !important;
	cursor: default !important;
}
.z-combobox-disabled > input,
.z-bandbox-disabled > input,
.z-datebox-disabled > input,
.z-timebox-disabled > input {
	color: var(--ftu-text-secondary) !important;
	background-color: var(--ftu-bg-surface-muted) !important;
	border-color: var(--ftu-border-subtle) !important;
	cursor: default !important;
}
.z-combobox-disabled > a,
.z-combobox-disabled > span,
.z-bandbox-disabled > a,
.z-datebox-disabled > a {
	background-color: var(--ftu-bg-surface-muted) !important;
	color: var(--ftu-text-disabled) !important;
	border-color: var(--ftu-border-subtle) !important;
}
.z-combobox-text-disabled {
	background-color: var(--ftu-bg-surface-muted) !important;
}
.z-combobox-readonly > input,
.z-bandbox-readonly > input,
.z-datebox-readonly > input {
	background-color: var(--ftu-bg-surface-muted);
	color: var(--ftu-text-primary);
}
.z-combobox-readonly .z-combobox-button,
.z-bandbox-readonly .z-bandbox-button,
.z-datebox-readonly .z-datebox-button {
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
.z-datebox-readonly,
.z-timebox-readonly,
.editor-input-disd,
.z-textbox[readonly],
.z-intbox[readonly],
.z-longbox[readonly],
.z-doublebox[readonly],
.z-decimalbox[readonly],
.z-datebox[readonly],
.z-timebox[readonly] {
	background-color: var(--ftu-bg-surface-muted);
	color: var(--ftu-text-primary);
	border-color: var(--ftu-border-subtle);
}

.z-textbox[disabled],
.z-intbox[disabled],
.z-longbox[disabled],
.z-doublebox[disabled],
.z-decimalbox[disabled],
.z-datebox[disabled],
.z-timebox[disabled] {
	color: var(--ftu-text-secondary) !important;
	background-color: var(--ftu-bg-surface-muted) !important;
	cursor: default !important;
	opacity: 1 !important;
	border: 1px solid var(--ftu-border-subtle);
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

input[type="checkbox"]:checked {
	background-color: var(--ftu-primary);
}
input[type="checkbox"]:focus {
	border-color: var(--ftu-primary);
	box-shadow: 0 0 0 2px var(--ftu-focus-ring);
	outline: none;
}

.z-label {
	color: var(--ftu-text-primary);
}
