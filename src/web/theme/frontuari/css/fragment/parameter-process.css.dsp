<%-- Frontuari Prime — Process & Report Parameter Dialogs --%>
.process-modal-dialog {
	width: 620px;
}
.process-modal-dialog .main-parameter-layout {
	height: auto;
	flex-basis: auto;
}
.process-modal-dialog.z-window > .z-window-content {
	flex: 1 1 auto;
}
@media screen and (max-width: 600px) {
	.process-modal-dialog {
		width: 96vw;
	}
}

.main-parameter-layout {
	height: 100%;
}
.main-parameter-layout,
.top-parameter-layout,
.bottom-parameter-layout,
.message-parameter-layout,
.input-paramenter-layout,
.option-paramenter-layout,
.report-option-container,
.bottom-container {
	width: 100%;
}
.report-option-container {
	display: flex;
	flex-wrap: wrap;
	flex-direction: row;
	align-items: center;
}
.report-option-container div {
	padding: 2px;
}

@supports (not (-moz-appearance: none)) {
	.report-option-container {
		height: 100% !important;
	}
}

.top-parameter-layout {
	overflow: auto;
	padding-bottom: 2vh;
	flex-basis: auto;
}

.bottom-parameter-layout {
	padding: 8px 12px;
	border-top: 1px solid var(--ftu-border-subtle);
	background: var(--ftu-bg-surface-subtle);
	overflow: visible;
}
.bottom-container {
	overflow: hidden;
}
.save-parameter-container {
	overflow-x: auto;
	overflow-y: hidden;
}
.button-container {
	float: right;
	overflow: hidden;
	padding: 4px;
}
@media screen and (max-width: 500px) {
	.save-parameter-container .saved-parameter-label {
		display: none;
	}
}
@media screen and (min-width: 501px) {
	.save-parameter-container .saved-parameter-list > input::-webkit-input-placeholder,
	.option-input-parameter.print-format-list > input::-webkit-input-placeholder {
		color: transparent;
	}
	.save-parameter-container .saved-parameter-list > input::-moz-placeholder,
	.option-input-parameter.print-format-list > input::-moz-placeholder {
		color: transparent;
	}
}

.message-parameter {
	max-height: 300pt;
	overflow: auto;
	margin: 12px 14px;
	line-height: 1.45;
	color: var(--ftu-text-secondary);
}
.message-parameter p {
	margin-bottom: 10px;
}
.message-parameter hr {
	border: none;
	border-top: 1px solid var(--ftu-border-default);
	margin: 10px 0;
}

.result-parameter-layout {
	overflow: auto;
}
.result-parameter-layout .message-parameter {
	max-height: none;
	word-break: break-word;
	overflow-wrap: anywhere;
}

<%-- Dark Mode Process Completion Summary & Log Readability (replaces unreadable #0000FF font color with crisp white) --%>
html[data-ftu-theme="dark"] .message-parameter,
html[data-ftu-theme="dark"] .result-parameter-layout,
html[data-ftu-theme="dark"] .result-parameter-layout .message-parameter,
html[data-ftu-theme="dark"] .result-parameter-layout .message-parameter p,
html[data-ftu-theme="dark"] .result-parameter-layout .z-html,
html[data-ftu-theme="dark"] .result-parameter-layout .z-label {
	color: #ffffff !important;
}
html[data-ftu-theme="dark"] .message-parameter font:not([color="#FF0000" i]):not([color="red" i]),
html[data-ftu-theme="dark"] .result-parameter-layout font:not([color="#FF0000" i]):not([color="red" i]) {
	color: #ffffff !important;
}
html[data-ftu-theme="dark"] .message-parameter font[color="#FF0000" i],
html[data-ftu-theme="dark"] .message-parameter font[color="red" i],
html[data-ftu-theme="dark"] .result-parameter-layout font[color="#FF0000" i],
html[data-ftu-theme="dark"] .result-parameter-layout font[color="red" i] {
	color: var(--ftu-danger) !important;
}
html[data-ftu-theme="dark"] .result-parameter-layout table#logrecords {
	border-collapse: collapse;
	border-color: var(--ftu-border-default);
	color: #ffffff;
	margin: 8px 14px;
	width: calc(100% - 28px) !important;
}
html[data-ftu-theme="dark"] .result-parameter-layout table#logrecords td {
	padding: 6px 10px;
	border: 1px solid var(--ftu-border-subtle);
	color: #ffffff;
}
html[data-ftu-theme="dark"] .result-parameter-layout table#logrecords td:empty {
	display: none;
}

.input-paramenter-layout {
	width: 74%;
	margin-left: 5%;
	margin-right: 21%;
}
@media screen and (max-width: 700px) {
	.input-paramenter-layout {
		width: 90% !important;
		margin-left: 2% !important;
		margin-right: 8% !important;
	}
}
@media screen and (max-width: 500px) {
	.input-paramenter-layout {
		width: 100% !important;
		margin-left: 0 !important;
		margin-right: 0 !important;
	}
	.option-input-parameter.z-label.print-format-label,
	.option-input-parameter.z-label.view-report-label {
		display: none;
	}
}
.popup-dialog .input-paramenter-layout {
	width: 90%;
}
@media screen and (max-width: 400px) {
	.option-input-parameter.print-format-list {
		width: 180px !important;
	}
}
@media screen and (max-width: 320px) {
	.option-input-parameter.print-format-list {
		width: 150px !important;
	}
}
