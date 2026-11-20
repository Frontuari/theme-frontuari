<%-- Frontuari Prime — Field Editors, Inline Lookup Buttons & Mandatory States --%>

.editor-box {
	display: inline-flex;
	padding: 0;
	margin: 0;
	position: relative;
	align-items: center;
	gap: 2px;
}

.editor-input {
	box-sizing: border-box;
	-moz-box-sizing: border-box;
	display: inline-block;
	width: 100%;
	flex: auto;
}
.editor-input.mobile.z-decimalbox {
	padding-right: 5px;
}

<%-- Inline Field Lookup / Action Button --%>
.editor-button,
.z-button.editor-button,
.z-button-os.editor-button {
	padding: 0 !important;
	margin: 0 !important;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	background: transparent !important;
	background-image: none !important;
	width: 26px;
	min-width: 26px;
	height: 26px;
	min-height: 26px;
	border: 1px solid transparent !important;
	border-radius: var(--ftu-radius-sm);
	box-shadow: none !important;
	flex: auto;
	color: var(--ftu-text-secondary) !important;
}
.z-button.editor-button > i,
.z-button-os.editor-button > i {
	color: var(--ftu-text-secondary);
}
.z-button.editor-button:hover,
.z-button-os.editor-button:hover {
	background: var(--ftu-primary-soft) !important;
	border-color: var(--ftu-primary-border) !important;
}
.z-button.editor-button:hover > i,
.z-button-os.editor-button:hover > i {
	color: var(--ftu-brand-text) !important;
}
.editor-button img {
	vertical-align: middle;
	width: 18px;
	height: 18px;
	padding: 1px;
}

<%-- Chosenbox --%>
.z-chosenbox {
	background-image: none;
}
.z-chosenbox:has(> input:focus) {
	background: var(--ftu-input-focus-bg) !important;
	border-color: var(--ftu-primary) !important;
	box-shadow: 0 0 0 3px var(--ftu-focus-ring);
}

.editor-box + .btn-negate.z-button > .z-icon-ExcludeSelected::before,
.editor-box + .btn-negate.z-button > .z-icon-IncludeSelected::before {
	color: var(--ftu-text-secondary);
}
.editor-box + .btn-negate.z-button {
	background: none !important;
	border: none !important;
	box-shadow: none !important;
	margin: 0 !important;
	padding: 0 !important;
	min-width: 16px;
	width: 16px;
	height: 12px;
	min-height: 12px;
	font-size: 14px;
	position: absolute;
	top: 5px;
	right: 30px;
	z-index: 2000;
}
.editor-box + .btn-negate.z-button:focus {
	border: none !important;
	box-shadow: none !important;
}
.editor-box + .btn-negate.z-button [class^="z-icon-"] {
	font-size: 14px;
	padding: 0;
	line-height: 14px;
}

<%-- Datetime box --%>
.datetime-box {
	display: flex;
	flex-wrap: wrap;
	gap: 4px;
}

<%-- Combobox editor in grid view --%>
span.grid-combobox-editor {
	width: 100% !important;
	position: relative;
}
.grid-combobox-editor input {
	width: 100% !important;
	padding-right: 26px;
	border-right: 0;
}
.grid-combobox-editor.z-combobox-disabled input {
	padding-right: 5px;
}
.grid-combobox-editor .z-combobox-button {
	position: absolute;
	right: 0;
}
.grid-combobox-editor input:focus {
	border-right: 0;
}
.grid-combobox-editor input:focus + .z-combobox-button {
	border-left: 1px solid var(--ftu-primary);
}

<%-- Payment rule --%>
.payment-rule-editor {
	display: inline-flex;
	padding: 0;
	margin: 0;
	position: relative;
}
.payment-rule-editor .z-combobox {
	width: 100%;
}
.payment-rule-editor .z-combobox-input {
	display: inline-block;
	padding-right: 46px;
	width: 100%;
}
.payment-rule-editor .z-combobox-input.editor-input-disd {
	padding-right: 24px !important;
}
.payment-rule-editor .z-combobox-button {
	position: absolute;
	right: 0;
}
.payment-rule-editor .z-combobox .z-combobox-button-hover {
	background-position: 0 0;
}
.payment-rule-editor > .editor-button {
	border-radius: 0;
	right: 25px;
	border: none;
	top: 1px;
	min-height: 22px;
}

<%-- Chart & Image Fields --%>
.chart-field {
	padding: 10px;
}
.image-field {
	cursor: pointer;
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-xs);
	height: 26px;
	width: 26px;
	background: var(--ftu-bg-surface);
}
.image-field.image-field-readonly {
	cursor: default;
	border: none;
}
.image-fit {
	object-fit: scale-down;
}
.z-cell.image-field-cell {
	z-index: 1;
}

<%-- HTML Field --%>
.html-field {
	cursor: pointer;
	overflow: auto;
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-sm);
	background: var(--ftu-bg-input);
	color: var(--ftu-text-primary);
}
.html-field:hover {
	border-color: var(--ftu-border-strong);
}
.html-field:focus {
	border-color: var(--ftu-primary);
	box-shadow: 0 0 0 3px var(--ftu-focus-ring);
}

.dashboard-field-panel.z-panel,
.dashboard-field-panel.z-panel > .z-panel-body,
.dashboard-field-panel.z-panel > .z-panel-body > .z-panelchildren {
	overflow: visible;
}

<%-- Field Labels, Mandatory & Zoomable States --%>
.field-label {
	position: relative;
	float: right;
	color: var(--ftu-text-secondary);
	font-weight: 500;
}
.mandatory-decorator-text {
	text-decoration: none;
	font-size: xx-small;
	vertical-align: top;
	color: var(--ftu-mandatory-label);
}

.idempiere-mandatory,
.idempiere-mandatory input,
.idempiere-mandatory a {
	border-color: var(--ftu-danger) !important;
}
.idempiere-mandatory input:not(:focus) {
	background-color: var(--ftu-danger-soft);
}

.idempiere-mandatory-label {
	color: var(--ftu-mandatory-label) !important;
	font-weight: 600;
}

.idempiere-zoomable-label {
	cursor: pointer;
	text-decoration: underline;
	text-decoration-color: var(--ftu-border-strong);
	text-underline-offset: 2px;
	transition: color 0.14s ease, text-decoration-color 0.14s ease;
}
.idempiere-zoomable-label:hover {
	color: var(--ftu-brand-text) !important;
	text-decoration-color: var(--ftu-brand-text);
}

<%-- Range button for datebox --%>
.z-toolbarbutton:has(> span > i.z-icon-History) {
	padding: 2px;
	min-width: 24px;
	border: none;
}
.z-toolbarbutton:has(> span > i.z-icon-History):hover {
	background-color: var(--ftu-primary-soft) !important;
	color: var(--ftu-brand-text) !important;
}
.date-picker-calendar-button {
	position: absolute;
	right: 0;
	top: 5px;
}
.date-picker-container {
	padding-left: 5px;
}
.date-picker-component {
	display: inline-grid;
	min-height: 25px;
	border-radius: var(--ftu-radius-sm);
	margin: 0 5px 5px 0 !important;
}
.date-picker-component .z-listbox {
	border: none;
}
.date-picker-label {
	font-weight: 600;
	margin: 5px;
	color: var(--ftu-text-primary);
}

<%-- Record ID Editor --%>
.recordid-editor {
	display: inline-flex;
	position: relative;
	align-items: center;
	gap: 2px;
}
.recordid-editor > input {
	flex: auto;
}
.recordid-editor .z-toolbarbutton {
	margin: 0;
	background-image: none;
	position: relative;
	width: 26px;
	min-width: 26px;
	height: 26px;
	min-height: 26px;
	right: auto !important;
	padding: 0;
	flex: auto;
}
.recordid-editor .z-toolbarbutton:hover {
	background-color: var(--ftu-primary-soft);
	color: var(--ftu-brand-text);
}

.z-button:not(.editor-button):not(.btn-cancel):not(.btn-help):not(.btn-sorttab):not(.ftu-header-menu-btn) [class^="z-icon-"],
.z-button-os:not(.editor-button) [class^="z-icon-"] {
	color: #ffffff;
}

<%-- Full size image hover --%>
.fullsize-image {
	padding: 6px;
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-md);
	background: var(--ftu-bg-surface-elevated);
	box-shadow: var(--ftu-shadow-md);
}
