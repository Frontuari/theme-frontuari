<%-- Frontuari Prime — Modern Button System --%>
.z-button,
.z-button-os {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	padding: 5px 18px;
	min-height: 30px;
	cursor: pointer;
	gap: 6px;
	font-family: var(--ftu-font-sans);
	font-weight: 600;
	font-size: 12.5px;
	letter-spacing: 0.01em;
	border-radius: var(--ftu-radius-sm);
	border: 1px solid transparent;
	background: var(--ftu-btn-primary-bg);
	color: var(--ftu-text-on-primary);
	box-shadow: var(--ftu-shadow-xs);
	transition: background 0.15s ease, border-color 0.15s ease, box-shadow 0.15s ease, transform 0.12s ease, color 0.15s ease;
}

.z-button:hover,
.z-button-os:hover {
	color: var(--ftu-text-on-primary);
	border-color: transparent;
	background: var(--ftu-btn-primary-hover);
	box-shadow: var(--ftu-shadow-sm);
}

.z-button:focus,
.z-button-os:focus {
	color: var(--ftu-text-on-primary);
	background: var(--ftu-btn-primary-bg);
	border-color: var(--ftu-accent-cyan);
	box-shadow: 0 0 0 3px var(--ftu-focus-ring);
	outline: none;
}

.z-button:active,
.z-button-os:active {
	background: var(--ftu-btn-primary-active);
	transform: translateY(0.5px);
}

.z-button[disabled],
.z-button-os[disabled] {
	background: var(--ftu-bg-surface-muted) !important;
	color: var(--ftu-text-disabled) !important;
	border-color: var(--ftu-border-subtle) !important;
	box-shadow: none !important;
	cursor: default;
}

.z-button.btn-small {
	padding: 2px 8px;
	min-height: 24px;
	font-size: 11.5px;
}
.z-button.btn-medium {
	padding: 4px 12px;
	min-height: 28px;
}

.img-btn img {
	height: 20px;
	width: 20px;
	background-color: transparent;
}

.txt-btn img,
.small-img-btn img,
.img-txt-btn img {
	height: 16px;
	width: 16px;
	background-color: transparent;
	vertical-align: middle;
	display: inline-block;
}

.btn-sorttab {
	background: var(--ftu-btn-secondary-bg);
	color: var(--ftu-text-primary);
	border: 1px solid var(--ftu-btn-secondary-border);
	box-shadow: var(--ftu-shadow-xs);
	text-shadow: none;
}
.btn-sorttab:hover {
	background: var(--ftu-btn-secondary-hover);
	color: var(--ftu-brand-text);
}

<%-- Secondary Action Buttons (Cancel / Help) --%>
.btn-cancel,
.btn-help {
	background: var(--ftu-btn-secondary-bg) !important;
	color: var(--ftu-text-primary) !important;
	border: 1px solid var(--ftu-btn-secondary-border) !important;
	box-shadow: var(--ftu-shadow-xs);
}

.btn-cancel:hover,
.btn-help:hover {
	background: var(--ftu-btn-secondary-hover) !important;
	color: var(--ftu-text-primary) !important;
	border-color: var(--ftu-border-strong) !important;
}

.btn-cancel:focus,
.btn-help:focus {
	background: var(--ftu-btn-secondary-bg) !important;
	color: var(--ftu-text-primary) !important;
	border-color: var(--ftu-primary) !important;
	box-shadow: 0 0 0 3px var(--ftu-focus-ring);
}

.z-icon-Help,
.z-icon-Cancel {
	color: var(--ftu-text-secondary) !important;
}
.btn-cancel:hover .z-icon-Cancel {
	color: var(--ftu-danger) !important;
}
.btn-help:hover .z-icon-Help {
	color: var(--ftu-brand-text) !important;
}

.z-button [class^="z-icon-"][disabled],
.z-button-os [class^="z-icon-"][disabled] {
	font-size: larger;
	color: var(--ftu-text-disabled);
	padding-left: 2px;
	padding-right: 2px;
}
.z-button.xlarge-toolbarbutton [class^="z-icon-"] {
	font-size: 24px;
}
.z-button.large-toolbarbutton [class^="z-icon-"] {
	font-size: 20px;
}
.z-button.medium-toolbarbutton [class^="z-icon-"] {
	font-size: 16px;
}
.z-button.small-toolbarbutton [class^="z-icon-"] {
	font-size: 12px;
}
.btn-ok.z-button [class^="z-icon-"]:before {
	color: #ffffff;
}

<%-- WebOpenPOS Button Support --%>
.wpos-button.z-button {
	border-radius: var(--ftu-radius-md);
	transition: all 0.2s ease;
	box-shadow: var(--ftu-shadow-sm);
}
.wpos-button.z-button:hover {
	box-shadow: var(--ftu-shadow-md);
	transform: translateY(-2px);
}

.z-combobox-button,
.z-bandbox-button,
.z-datebox-button,
.z-timebox-button,
.z-spinner-button,
.z-doublespinner-button {
	vertical-align: top;
}
.z-bandbox-button [class*="z-icon-"],
.z-combobox-button [class*="z-icon-"] {
	font-size: 15px;
}

.mobile .login-btn {
	font-size: 0 !important;
}
