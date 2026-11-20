<%-- Frontuari Prime — Modern Dashboard Gadgets & Cards --%>
.z-panel-noborder {
	border: none !important;
}
.z-panelchildren {
	border: none;
	height: 100%;
}
.z-panel-head {
	padding-bottom: 0;
	border: none;
	background: var(--ftu-bg-surface-subtle);
}
.z-panel-head .z-panel-header {
	margin-top: 0;
	padding: 6px 8px 6px 12px;
	border-bottom: 1px solid var(--ftu-border-subtle);
	color: var(--ftu-text-primary);
	font-weight: 600;
	font-size: 13px;
	letter-spacing: 0.01em;
}
.z-caption .z-caption-content {
	cursor: move;
	padding: 0;
	color: var(--ftu-text-primary);
	font-weight: 600;
}
.z-panel-icon {
	font-size: 11px !important;
	color: var(--ftu-text-muted) !important;
	margin: 4px 2px 0 0 !important;
	line-height: 24px !important;
	border: 0 !important;
	border-radius: var(--ftu-radius-xs) !important;
	transition: color 0.14s ease, background-color 0.14s ease;
}
.z-panel-icon:hover {
	color: var(--ftu-brand-text) !important;
	background: var(--ftu-primary-soft) !important;
}

<%-- Dashboard Widget Card --%>
.dashboard-layout {
	width: 100%;
	height: 100%;
	position: relative;
}

.dashboard-widget.z-panel {
	display: flex;
	flex-direction: column;
	justify-content: stretch;
	border: 1px solid var(--ftu-border-subtle);
	border-radius: var(--ftu-radius-lg);
	background: var(--ftu-bg-surface);
	box-shadow: var(--ftu-shadow-xs);
	transition: box-shadow 0.18s ease, border-color 0.18s ease;
}
.dashboard-widget.z-panel > .z-panel-head {
	border-radius: var(--ftu-radius-lg) var(--ftu-radius-lg) 0 0;
}
.dashboard-widget.z-panel.z-panel-collapsed {
	height: auto !important;
	flex: 0 0 auto;
}
.dashboard-widget.z-panel.z-panel-collapsed > .z-panel-head {
	border-radius: var(--ftu-radius-lg);
}
.dashboard-widget.z-panel.z-panel-collapsed > .z-panel-head .z-panel-header {
	border-bottom-color: transparent;
}
.dashboard-widget.z-panel:hover {
	box-shadow: var(--ftu-shadow-sm);
	border-color: var(--ftu-border-default);
}
.dashboard-widget > .z-panel-body {
	flex-grow: 1;
	background: var(--ftu-bg-surface);
	border-radius: 0 0 var(--ftu-radius-lg) var(--ftu-radius-lg);
}
<%-- Prevent ZK 10 Panel._fixHgh() from locking .z-panelchildren to 0px/12px height after collapse & re-expand --%>
.dashboard-widget:not(.dashboard-widget-max) > .z-panel-body > .z-panelchildren {
	height: auto !important;
	min-height: 0;
}
@media screen and (max-width: 767px) {
	.dashboard-widget:not(.dashboard-widget-max).z-panel {
		height: auto !important;
	}
	.dashboard-widget:not(.dashboard-widget-max) .z-window-embedded,
	.dashboard-widget:not(.dashboard-widget-max) .z-window-embedded > .z-window-content {
		height: auto !important;
	}
}
.dashboard-widget {
	margin-top: 4px;
	margin-left: auto;
	margin-right: auto;
	position: relative;
	width: 98.5%;
	height: 100%;
}
.dashboard-widget-max {
	margin: auto;
	width: auto;
}
.dashboard-widget.dashboard-widget-max > .z-panel-body > .z-panelchildren {
	overflow: auto;
}

<%-- Favourites Gadget --%>
.favourites-box {
	width: 100%;
	margin: auto;
	padding: 4px 0;
}
.favourites-box .z-vbox {
	width: 100%;
}
.favourites-box .z-hbox {
	padding: 1px 6px;
	width: 100%;
}
.favourites-box .z-toolbar-start {
	float: right;
}
.favourites-box .trash-font-icon {
	font-family: FontAwesome;
	font-size: 18px;
	color: var(--ftu-text-muted);
}
.fav-new-btn img {
	height: 16px;
	width: 16px;
}

<%-- Recent Items Gadget --%>
.recentitems-box {
	width: 100%;
	margin: auto;
	padding: 4px 4px;
	box-sizing: border-box;
}
.recentitems-box .z-panelchildren {
	padding: 0;
}
.recentitems-box .menu-href [class^="z-icon-"] {
	font-size: 13px !important;
	color: var(--ftu-brand-text);
}
.recentitems-box A {
	display: flex;
	align-items: center;
	padding: 4px 12px;
	margin: 1px 4px;
	line-height: 22px;
	border-radius: var(--ftu-radius-sm);
	color: var(--ftu-text-primary) !important;
	transition: background-color 0.14s ease, color 0.14s ease;
}
.recentitems-box A.menu-href:hover {
	background: var(--ftu-primary-soft);
	color: var(--ftu-brand-text) !important;
	text-decoration: none !important;
}
.recentitems-box .z-toolbar-start {
	float: right;
}
.recentitems-box A.trash-toolbarbutton {
	display: inline-block;
	padding: 2px 10px;
	border: none;
}
.recentitems-box .z-toolbar .z-toolbar-content {
	display: inline-flex;
	align-items: center;
}
.recentitems-box .trash-font-icon {
	font-family: FontAwesome;
	font-size: 12px;
	color: var(--ftu-text-muted);
}

<%-- Embedded Report Content --%>
.dashboard-report-iframe {
	min-height: 300px;
	border: 1px solid var(--ftu-border-subtle);
	border-radius: var(--ftu-radius-sm);
	margin: auto;
	width: 99%;
	background: #ffffff;
}
.dashboard-report-toolbar .z-toolbar-content {
	display: block;
}
.dashboard-report-toolbar .rowcount-label {
	float: right;
	padding: 5px;
	color: var(--ftu-text-secondary);
}
.fill-mandatory-process-para-wrapper {
	padding: 12px;
	display: flex;
	flex-direction: column;
	max-width: 500px;
}
.fill-mandatory-process-para-text {
	background: var(--ftu-danger);
	color: #ffffff;
	padding: 10px 14px;
	border-radius: var(--ftu-radius-md);
	font-weight: 500;
}

<%-- Views Gadget --%>
.views-box {
	width: 100%;
	margin: auto;
	padding: 4px;
	box-sizing: border-box;
}
.views-box .z-vbox {
	width: 100%;
}
.views-box .z-toolbarbutton {
	width: 100%;
	padding: 5px 12px;
	line-height: 22px;
	border-radius: var(--ftu-radius-sm);
	color: var(--ftu-text-primary);
}
.views-box .z-toolbarbutton:hover {
	background: var(--ftu-primary-soft);
	color: var(--ftu-brand-text);
}
.views-box .link img {
	height: 16px;
	width: 16px;
}
.views-box .z-toolbarbutton [class^="z-icon"] {
	text-align: center;
	color: var(--ftu-brand-text);
}
.views-box .z-toolbarbutton [class^="z-icon"]:before {
	width: 16px;
	display: inline-block;
}
.views-box .z-toolbarbutton .z-toolbarbutton-content {
	justify-content: left;
}

<%-- Activities / Document Status Gadget (DPDocumentStatus / WDocumentStatusIndicator) --%>
.activities-box {
	width: 100%;
	margin: auto;
	padding: 6px 12px;
	box-sizing: border-box;
	border-radius: var(--ftu-radius-sm);
	cursor: pointer;
	transition: background-color 0.14s ease;
}
.activities-box:hover {
	background: var(--ftu-primary-soft);
}
<%-- In Dark Mode, default uncolored labels (which iDempiere emits as inline color:#000000) become white while custom configured PrintColors remain untouched --%>
html[data-ftu-theme="dark"] .activities-box,
html[data-ftu-theme="dark"] .activities-box .z-label:not([style*="color"]) {
	color: #ffffff;
}
html[data-ftu-theme="dark"] .activities-box .z-label[style*="color:#000000" i],
html[data-ftu-theme="dark"] .activities-box .z-label[style*="color: #000000" i],
html[data-ftu-theme="dark"] .activities-box .z-label[style*="color:#000;" i],
html[data-ftu-theme="dark"] .activities-box .z-label[style*="color: #000;" i],
html[data-ftu-theme="dark"] .activities-box .z-label[style*="color:rgb(0, 0, 0)" i],
html[data-ftu-theme="dark"] .activities-box .z-label[style*="color: rgb(0, 0, 0)" i],
html[data-ftu-theme="dark"] .activities-box .z-label[style*="color:rgb(0,0,0)" i],
html[data-ftu-theme="dark"] .activities-box .z-label[style*="color: rgb(0,0,0)" i],
html[data-ftu-theme="dark"] .activities-box .z-label[style*="color:black" i],
html[data-ftu-theme="dark"] .activities-box .z-label[style*="color: black" i] {
	color: #ffffff !important;
}
.activities-box .z-vbox {
	width: 100%;
	gap: 4px;
}
.activities-box .z-button {
	text-align: left;
	justify-content: flex-start;
	width: 100%;
	background: var(--ftu-btn-secondary-bg);
	color: var(--ftu-text-primary);
	border: 1px solid var(--ftu-border-subtle);
	box-shadow: none;
}
.activities-box .z-button:hover {
	background: var(--ftu-primary-soft);
	border-color: var(--ftu-primary-border);
	color: var(--ftu-brand-text);
}

<%-- Performance Indicator --%>
.performance-indicator {
	margin: auto;
	position: relative;
}
.performance-indicator img {
	display: block;
	margin: 0;
}
.performance-indicator-box {
	background-color: var(--ftu-bg-surface-subtle);
	border: 1px solid var(--ftu-border-default);
	border-radius: var(--ftu-radius-md);
	cursor: pointer;
	overflow: hidden;
}
.performance-indicator-title {
	text-align: center;
	background-color: var(--ftu-table-header-bg);
	color: var(--ftu-table-header-text);
	font-weight: 600;
	border-bottom: 1px solid var(--ftu-border-default);
	padding: 6px 8px;
	min-height: 44px;
	width: 100%;
	box-sizing: border-box;
	display: flex;
	justify-content: center;
	align-items: center;
}
.performance-panel .z-grid {
	border: none;
	margin: 0;
	padding: 0;
	position: relative;
	width: 100%;
}
.gauge-indicator-title {
	text-align: center;
	padding: 3px 4px;
	line-height: 14px;
	color: var(--ftu-text-secondary);
	font-weight: 600;
}
.performance-gadget {
	display: flex;
	justify-content: center;
	align-items: center;
	cursor: pointer;
}
.performance-gadget > .z-div {
	width: 100%;
}

@media screen and (min-width: 768px) {
	.dashboard-row .chart-gadget {
		max-height: 300px;
	}
}
@media screen and (max-width: 767px) {
	.dashboard-row .chart-gadget {
		max-height: 150px;
	}
}

.dashboard-widget.dashboard-widget-max .chart-gadget {
	height: 100% !important;
}
.chart-gadget {
	text-align: center !important;
}

<%-- Status Line Gadget --%>
.statusline-wrapper {
	height: 100%;
}
.statusline-gadget {
	display: flex;
	flex-direction: column;
	justify-content: center;
	align-items: center;
	height: 100%;
	padding: 12px 8px;
}

<%-- Help Gadget --%>
.help-content {
	padding: 8px;
	font-size: 12.5px;
	font-weight: normal;
	line-height: 1.45em;
	color: var(--ftu-text-secondary);
}
.help-content p {
	margin-bottom: 8px;
}
.mobile .help-content {
	font-size: 14px;
}

<%-- User Favorite Dashboard Panel --%>
.fav-tree-panel .z-panelchildren {
	padding: 2px;
	color: var(--ftu-text-primary) !important;
}
.fav-tree-panel .z-treerow .z-treecell {
	border-top: 0;
}
.fav-toolbar-div {
	position: relative;
	width: 100%;
}
.fav-tree-btn {
	margin-left: 5px !important;
	padding: 3px 15px;
	border: 1px solid var(--ftu-border-default);
}
.fav-folder-textbox {
	width: 100%;
}
.fav-expand-mode {
	transform: rotate(180deg);
}
.fav-mobile-ctx-menu {
	margin: 0 5px;
	padding: 0 5px;
	vertical-align: middle;
}
.new-toolbarbutton.z-toolbarbutton {
	padding: 2px 6px;
}

.dashboard-content-help-icon {
	padding: 5px;
	cursor: default;
	visibility: hidden;
	color: var(--ftu-text-muted);
}
.z-caption:hover .dashboard-content-help-icon {
	visibility: visible;
}
.dashboard-content-help-popup {
	display: none;
}
.dashboard-content-help-icon:hover ~ .dashboard-content-help-popup {
	display: inline-flex;
	background: var(--ftu-bg-surface-elevated);
	color: var(--ftu-text-primary);
	border: 1px solid var(--ftu-border-default);
	box-shadow: var(--ftu-shadow-md);
	border-radius: var(--ftu-radius-sm);
	padding: 6px 10px;
	position: fixed;
	z-index: 1800;
	max-width: 300px;
}
.dashboard-content-help .z-popup-content {
	background: var(--ftu-bg-surface-elevated);
	color: var(--ftu-text-primary);
	border-radius: var(--ftu-radius-sm);
}
.dashboard-widget .z-toolbar {
	padding: 6px 12px 2px 12px;
	border-bottom: none;
}
.dashboard-widget .z-row-content {
	padding: 2px 6px;
}
.dashboard-widget .z-row-inner {
	border-top: none;
}
