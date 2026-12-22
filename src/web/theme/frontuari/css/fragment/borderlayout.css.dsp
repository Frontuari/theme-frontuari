<%-- Frontuari Prime — Borderlayout & Splitters --%>
.z-south-collapsed,
.z-north-collapsed {
	height: 26px;
	padding: 0 0 0 6px;
	border: none;
	background: var(--ftu-bg-surface-subtle);
}

.z-south-collapsed:hover,
.z-east-collapsed:hover,
.z-west-collapsed:hover,
.z-north-collapsed:hover {
	background: var(--ftu-primary-soft);
}

.z-south-collapsed .z-borderlayout-icon,
.z-north-collapsed .z-borderlayout-icon {
	height: 14px;
	line-height: 14px;
}

.z-west-collapsed,
.z-east-collapsed {
	cursor: pointer;
	width: 26px;
	border: none;
	background: var(--ftu-bg-surface-subtle);
}
.z-west-collapsed > .z-borderlayout-icon {
	right: 0;
}
.z-east-collapsed > .z-borderlayout-icon {
	left: 0;
}

.z-borderlayout,
.z-north,
.z-center,
.z-south {
	border: none;
}
.z-borderlayout {
	background: var(--ftu-bg-surface);
}

.z-east-splitter-button,
.z-west-splitter-button,
.z-north-splitter-button,
.z-south-splitter-button {
	opacity: 1.0;
	color: var(--ftu-text-muted);
}
.z-east-splitter-button-over,
.z-west-splitter-button-over,
.z-north-splitter-button-over,
.z-south-splitter-button-over {
	color: var(--ftu-brand-text);
}

.z-north-slide > .z-north {
	box-shadow: var(--ftu-shadow-md);
	padding-bottom: 1px;
}
.z-south-slide > .z-south {
	box-shadow: var(--ftu-shadow-md);
	padding-top: 1px;
}
.z-west-slide > .z-west {
	border-right: 1px solid var(--ftu-border-default);
	box-shadow: var(--ftu-shadow-md);
	padding-right: 4px;
}
.z-east-slide > .z-east {
	border-left: 1px solid var(--ftu-border-default);
	box-shadow: var(--ftu-shadow-md);
	padding-left: 4px;
}
.z-north-slide > .z-north-collapsed, .z-north-slide > .z-south-collapsed, .z-north-slide > .z-west-collapsed, .z-north-slide > .z-center-collapsed, .z-north-slide > .z-east-collapsed,
.z-south-slide > .z-north-collapsed, .z-south-slide > .z-south-collapsed, .z-south-slide > .z-west-collapsed, .z-south-slide > .z-center-collapsed, .z-south-slide > .z-east-collapsed,
.z-west-slide > .z-north-collapsed, .z-west-slide > .z-south-collapsed, .z-west-slide > .z-west-collapsed, .z-west-slide > .z-center-collapsed, .z-west-slide > .z-east-collapsed,
.z-center-slide > .z-north-collapsed, .z-center-slide > .z-south-collapsed, .z-center-slide > .z-west-collapsed, .z-center-slide > .z-center-collapsed, .z-center-slide > .z-east-collapsed,
.z-east-slide > .z-north-collapsed, .z-east-slide > .z-south-collapsed, .z-east-slide > .z-west-collapsed, .z-east-slide > .z-center-collapsed, .z-east-slide > .z-east-collapsed {
	background: var(--ftu-bg-surface-subtle);
}
.z-south-slide > .south-collapsible-with-title.z-south > .z-south-header {
	display: none;
}
.z-south-slide > .south-collapsible-with-title.z-south > .z-south-body {
	height: 100% !important;
}

.z-north-splitter,
.z-south-splitter {
	cursor: ns-resize;
	border-left: none;
	border-right: none;
}
.z-east-icon,
.z-west-icon,
.z-north-icon,
.z-south-icon {
	font-size: 10px;
}
.z-east-splitter,
.z-west-splitter,
.z-north-splitter,
.z-south-splitter {
	background-color: var(--ftu-bg-surface-subtle);
	border-color: var(--ftu-border-subtle);
}
.z-south-icon,
.z-north-icon,
.z-north-icon.z-icon-ellipsis-h,
.z-south-icon.z-icon-ellipsis-h {
	top: -2px;
	visibility: visible;
}
.z-west-icon.z-icon-ellipsis-v,
.z-east-icon.z-icon-ellipsis-v {
	left: -2px;
	visibility: visible;
}
