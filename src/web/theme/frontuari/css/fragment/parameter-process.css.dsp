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

.result-parameter-layout {
	overflow: auto;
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
