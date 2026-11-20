<%-- Frontuari Prime — Form Labels, Confirm Panels & Status Bars --%>
.form-label {
	text-align: right;
	color: var(--ftu-text-secondary);
	font-weight: 500;
}
.form-label-heading {
	text-align: center;
	font-family: var(--ftu-font-display);
	font-weight: 700;
	color: var(--ftu-text-primary);
}
td.form-label-above-input div.form-label {
	text-align: left;
}
td.form-label-above-input div.form-label > span.z-label {
	font-weight: 500;
	font-size: smaller !important;
	color: var(--ftu-text-secondary);
}
td.form-label-above-input.z-cell {
	padding-top: 5px;
	padding-bottom: 5px;
}
td.form-label-above-input.login-label {
	text-align: left;
}
td.form-label-above-input.login-label .z-label,
.form-label-above-input .idempiere-label.z-label {
	font-weight: 500;
	font-size: smaller !important;
	color: var(--ftu-text-secondary);
}
.form-label-above-input.z-window .login-box-body,
.form-label-above-input.adwindow-form,
.form-label-above-input.input-paramenter-layout {
	padding-left: 1em !important;
	padding-right: 1em !important;
}

<%-- Responsive / Mobile Full-Width Stacked Form Fields (fixes 50% column split from Group colspan & YesNo spacer cells) --%>
@media screen and (max-width: 499px) {
	.adwindow-form.form-label-above-input > .z-grid-body > table,
	.input-paramenter-layout.form-label-above-input > .z-grid-body > table {
		display: block !important;
		width: 100% !important;
		table-layout: auto !important;
	}
	.adwindow-form.form-label-above-input > .z-grid-body > table > colgroup,
	.adwindow-form.form-label-above-input > .z-grid-body > table > colgroup > col,
	.input-paramenter-layout.form-label-above-input > .z-grid-body > table > colgroup,
	.input-paramenter-layout.form-label-above-input > .z-grid-body > table > colgroup > col {
		display: block;
		width: 100% !important;
		height: 0;
	}
	.adwindow-form.form-label-above-input > .z-grid-body > table > tbody.z-rows,
	.input-paramenter-layout.form-label-above-input > .z-grid-body > table > tbody.z-rows {
		display: block;
		width: 100% !important;
	}
	.adwindow-form.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr.z-row,
	.adwindow-form.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr.z-group,
	.input-paramenter-layout.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr.z-row,
	.input-paramenter-layout.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr.z-group {
		display: block;
		width: 100% !important;
		box-sizing: border-box;
	}
	.adwindow-form.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr[style*="display: none"],
	.adwindow-form.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr[style*="display:none"],
	.input-paramenter-layout.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr[style*="display: none"],
	.input-paramenter-layout.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr[style*="display:none"] {
		display: none !important;
	}
	.adwindow-form.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr > td.z-cell,
	.adwindow-form.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr > td.z-group-inner,
	.input-paramenter-layout.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr > td.z-cell {
		display: block;
		width: 100% !important;
		box-sizing: border-box;
	}
	.adwindow-form.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr > td.z-cell[style*="display: none"],
	.adwindow-form.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr > td.z-cell[style*="display:none"] {
		display: none !important;
	}
	.adwindow-form.form-label-above-input > .z-grid-body > table > tbody.z-rows > tr > td.z-cell:not(.form-label-above-input):has(> .z-space:only-child) {
		display: none !important;
	}
}

@media screen and (max-width: 767px) {
	.form-label-above-input.adwindow-form {
		padding-left: 10px !important;
		padding-right: 10px !important;
		box-sizing: border-box;
	}
	td.form-label-above-input.z-cell,
	td.form-label-above-input.z-cell > .z-div {
		width: 100% !important;
		max-width: 100% !important;
		box-sizing: border-box;
	}
	td.form-label-above-input.z-cell > .z-div > .z-textbox,
	td.form-label-above-input.z-cell > .z-div > .z-decimalbox,
	td.form-label-above-input.z-cell > .z-div > .z-intbox,
	td.form-label-above-input.z-cell > .z-div > .z-longbox,
	td.form-label-above-input.z-cell > .z-div > .z-doublebox,
	td.form-label-above-input.z-cell > .z-div > .z-combobox,
	td.form-label-above-input.z-cell > .z-div > .z-bandbox,
	td.form-label-above-input.z-cell > .z-div > .z-chosenbox,
	td.form-label-above-input.z-cell > .z-div > .html-field {
		width: 100% !important;
		max-width: 100% !important;
		box-sizing: border-box !important;
	}
	td.form-label-above-input.z-cell > .z-div > .z-combobox > .z-combobox-input,
	td.form-label-above-input.z-cell > .z-div > .z-bandbox > .z-bandbox-input {
		width: 100% !important;
		box-sizing: border-box !important;
	}
	td.form-label-above-input.z-cell > .z-div > .editor-box,
	td.form-label-above-input.z-cell > .z-div > .payment-rule-editor,
	td.form-label-above-input.z-cell > .z-div > .recordid-editor,
	td.form-label-above-input.z-cell > .z-div > .z-datebox,
	td.form-label-above-input.z-cell > .z-div > .z-timebox {
		display: flex !important;
		width: 100% !important;
		max-width: 100% !important;
		box-sizing: border-box !important;
	}
	td.form-label-above-input.z-cell > .z-div > .editor-box > .editor-input,
	td.form-label-above-input.z-cell > .z-div > .payment-rule-editor > .z-combobox,
	td.form-label-above-input.z-cell > .z-div > .recordid-editor > input,
	td.form-label-above-input.z-cell > .z-div > .z-datebox > .z-datebox-input,
	td.form-label-above-input.z-cell > .z-div > .z-timebox > .z-timebox-input {
		flex: 1 1 auto !important;
		width: 100% !important;
		min-width: 0 !important;
		box-sizing: border-box !important;
	}
	td.form-label-above-input.z-cell > .z-div > .editor-box > .editor-button,
	td.form-label-above-input.z-cell > .z-div > .payment-rule-editor > .editor-button,
	td.form-label-above-input.z-cell > .z-div > .recordid-editor > .z-toolbarbutton,
	td.form-label-above-input.z-cell > .z-div > .z-datebox > .z-datebox-button {
		flex: 0 0 26px !important;
	}
	td.form-label-above-input.z-cell > .z-div > .datetime-box {
		display: flex !important;
		width: 100% !important;
		max-width: 100% !important;
		gap: 6px;
		box-sizing: border-box !important;
	}
	td.form-label-above-input.z-cell > .z-div > .datetime-box > .z-datebox {
		flex: 1 1 56% !important;
		min-width: 0;
	}
	td.form-label-above-input.z-cell > .z-div > .datetime-box > .z-timebox {
		flex: 1 1 38% !important;
		min-width: 0;
	}
}

.form-button {
	width: 99%;
}
.form-button img {
	width: 16px;
	height: 16px;
}

<%-- Confirm Panel --%>
.confirm-panel {
	width: auto;
	height: auto;
	position: relative;
	padding-left: 4px;
	padding-right: 4px;
}
.confirm-panel-right {
	float: right;
	padding: 2px;
	display: inline-flex;
	align-items: center;
	gap: 6px;
}
.confirm-panel-left {
	float: left;
	display: inline-flex;
	align-items: center;
	gap: 6px;
}
.confirm-panel-center {
	padding-left: 6px;
	float: left;
}

<%-- Busy Dialog --%>
.busy-dialog {
	cursor: wait;
	background-color: transparent;
}
.busy-dialog-box {
	background-color: var(--ftu-bg-surface-elevated);
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-md);
	box-shadow: var(--ftu-shadow-md);
	padding: 10px 14px;
}
.busy-dialog-img {
	height: 16px;
	width: 16px;
	background: transparent no-repeat center;
	background-image: url(../images/progress3.gif) !important;
	vertical-align: middle;
	display: inline-block;
	margin-right: 6px;
}
.busy-dialog-label {
	color: var(--ftu-text-primary);
	font-weight: 500;
}

<%-- Status Bar --%>
.status {
	width: 100%;
	height: 30px;
	background: var(--ftu-bg-surface-subtle);
	color: var(--ftu-text-secondary);
}
.status-db {
	white-space: nowrap;
	padding: 0 6px;
	cursor: pointer;
	width: 100%;
	height: 100%;
	margin: 0;
	border-left: solid 1px var(--ftu-border-default);
	display: inline-block;
}
.status-info {
	padding-right: 10px;
	border-left: solid 1px var(--ftu-border-default);
}
.status-selected {
	padding-right: 6px;
	border-right: solid 1px var(--ftu-border-default);
}
.status-border {
	border: solid 1px var(--ftu-border-default);
}

.report-wizard-footer {
	width: 100%;
}
.workflow-panel-table {
	border: 0;
}
