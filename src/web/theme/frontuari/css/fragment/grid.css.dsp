<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Frontuari Prime — Modern Data Grids & Listboxes --%>

.z-grid,
.z-listbox {
	background: var(--ftu-bg-surface);
	border: 1px solid var(--ftu-border-subtle);
	border-radius: var(--ftu-radius-sm);
}

.z-grid .z-column,
.z-listheader {
	background-color: var(--ftu-table-header-bg);
	border-left: 1px solid var(--ftu-table-header-border);
	border-bottom: 1px solid var(--ftu-table-header-border);
	transition: background-color 0.14s ease;
}
.z-columns th:first-child,
.z-listhead th:first-child {
	border-left: none;
}

.z-grid-header,
.z-listbox-header,
.z-columns-bar,
.z-listhead-bar {
	background-color: var(--ftu-table-header-bg);
	border-color: var(--ftu-table-header-border);
}

.z-column-hover,
.z-listheader-hover {
	background-color: var(--ftu-table-header-hover);
}
.z-column-button,
.z-listheader-button {
	color: var(--ftu-text-secondary);
	box-shadow: inset 1px 0 var(--ftu-table-header-border);
}

<%-- Grid Rows & Active Row Highlight --%>
.z-grid-body,
.z-listbox-body {
	background-color: var(--ftu-bg-surface);
}
.z-grid .z-row-inner,
.z-grid .z-cell,
.z-listbox .z-listcell {
	background-color: var(--ftu-bg-surface);
	color: var(--ftu-text-primary);
	border-top: 1px solid var(--ftu-border-subtle);
}
.z-grid-odd > .z-row-inner,
.z-grid-odd > .z-cell,
.z-listbox-odd > .z-listcell {
	background-color: var(--ftu-row-alt-bg);
}
.z-row:hover > .z-row-inner,
.z-row:hover > .z-cell,
.z-listitem:hover > .z-listcell {
	background-color: var(--ftu-row-hover-bg);
}
.z-row:hover > .z-row-inner > .z-row-content,
.z-listitem:hover > .z-listcell > .z-listcell-content {
	color: var(--ftu-text-primary);
}

.z-grid tbody tr.grid-inactive-row td.z-cell {
	background-image: none !important;
}
.z-grid tbody tr.grid-inactive-row td.row-indicator-selected {
	background-image: url(${c:encodeURL('~./theme/frontuari/images/EditRecord16.png')}) !important;
	background-position: center;
	background-repeat: no-repeat;
	background-size: 16px 16px;
	cursor: pointer;
}
.z-grid tbody tr.grid-inactive-row span.row-indicator-selected.z-icon-Edit,
.z-grid tbody tr.highlight span.row-indicator-selected.z-icon-Edit {
	font-family: FontAwesome;
	font-size: larger;
	color: var(--ftu-brand-text);
}

<%-- Current Active Record Row in ADWindow Grid --%>
.z-grid tbody tr.highlight td.z-cell {
	background-color: var(--ftu-row-highlight-bg) !important;
	background-image: none !important;
	color: var(--ftu-text-primary) !important;
}
.z-grid tbody tr.highlight td.z-cell:first-child {
	box-shadow: inset 3px 0 0 var(--ftu-brand-text);
}
.z-grid tbody tr.highlight td.row-indicator-selected {
	background-color: var(--ftu-row-highlight-bg) !important;
	background-image: url(${c:encodeURL('~./theme/frontuari/images/EditRecord16.png')}) !important;
	background-position: center;
	background-repeat: no-repeat;
	background-size: 16px 16px;
	cursor: pointer;
}
.z-grid tbody tr.highlight td.row-indicator {
	background-color: transparent !important;
	background-image: none !important;
}

<%-- Empty Body & Footers --%>
tbody.z-grid-empty-body td,
.z-grid-emptybody td,
tbody.z-listbox-empty-body td {
	text-align: left;
	color: var(--ftu-text-muted);
}
.z-grid-body .z-grid-emptybody .z-grid-emptybody-content,
.z-listbox-body .z-listbox-emptybody .z-listbox-emptybody-content {
	background: var(--ftu-bg-surface);
	color: var(--ftu-text-muted);
}
.z-grid-footer,
.z-grid-footer .z-footer,
.z-grid-footer .z-foot-bar,
.z-listbox-footer,
.z-listbox-footer .z-listfooter,
.z-listbox-footer .z-listfoot-bar {
	background: var(--ftu-bg-surface-subtle);
	border-color: var(--ftu-border-subtle);
	color: var(--ftu-text-secondary);
}
.z-footer-content,
.z-listfooter-content {
	color: var(--ftu-text-secondary);
	font-weight: 600;
}

div.z-column-cnt,
div.z-grid-header div.z-auxheader-cnt {
	padding: 6px 4px 5px;
}
.z-grid-body .z-cell {
	padding: 4px 6px;
}

<%-- Text overflow for grid cell --%>
.z-cell > span.z-label {
	overflow: hidden;
	text-overflow: ellipsis;
	display: inline-block;
	width: 100%;
	vertical-align: middle;
}
.z-listcell > div.z-listcell-content {
	overflow: hidden;
	text-overflow: ellipsis;
	display: inline-block;
	width: 100%;
}
@media only screen and (max-device-width: 700px) {
	.z-listcell > div.z-listcell-content {
		white-space: pre-line;
	}
}

.z-column-content,
.z-listheader-content {
	color: var(--ftu-table-header-text);
	font-weight: 600;
	font-size: 12px;
	letter-spacing: 0.01em;
	padding: 5px 6px 4px;
}
.z-listcell-content {
	color: var(--ftu-text-primary);
	padding: 4px 6px 3px;
}

.z-column-content:hover,
.z-listheader-content:hover {
	color: var(--ftu-brand-text);
}
.z-listcell-content:hover {
	color: var(--ftu-text-primary);
}

.z-listheader-sort .z-listheader-content:active,
.z-column-sort .z-column-content:active {
	background: var(--ftu-primary-soft-strong);
	color: var(--ftu-brand-text);
}

.z-column-sort .z-column-sorticon,
.z-listheader-sort .z-listheader-sorticon {
	color: var(--ftu-brand-text);
}

<%-- Selected Listitems --%>
.z-listitem.z-listitem-selected > .z-listcell,
.z-listitem.z-listitem-selected:hover > .z-listcell,
.z-listitem.z-listitem-selected.z-listitem-focus > .z-listcell,
.z-listitem.z-listitem-selected.z-listitem-focus:hover > .z-listcell,
.z-listitem-focus > .z-listcell {
	background-color: var(--ftu-row-selected-bg);
}
.z-listitem.z-listitem-selected > .z-listcell > .z-listcell-content,
.z-listitem.z-listitem-selected:hover .z-listcell-content,
.z-listitem.z-listitem-selected.z-listitem-focus > .z-listcell > .z-listcell-content,
.z-listitem-focus .z-listcell-content {
	color: var(--ftu-text-primary);
}

<%-- Form Grid Layout (Transparent Canvas, No Cell Borders) --%>
.grid-layout {
	border: none !important;
	margin: 0 !important;
	padding: 0 !important;
	background-color: transparent !important;
}
.grid-layout .z-row-inner,
.grid-layout .z-cell {
	border: none !important;
	background-color: transparent !important;
}
.grid-layout tr.z-row-over > td.z-row-inner,
.grid-layout tr.z-row-over > .z-cell,
.grid-layout tr.z-row:hover > td.z-row-inner,
.grid-layout tr.z-row:hover > .z-cell {
	border: none !important;
	background: transparent !important;
	background-image: none !important;
}

div.z-listbox-body .z-listcell {
	padding: 2px 4px;
}
.z-listbox-autopaging .z-listcell-cnt {
	height: 22px;
}
.z-row .z-cell,
.z-listitem .z-listcell,
.z-listitem.z-listitem-selected > .z-listcell {
	border-left: 1px solid var(--ftu-grid-vline);
}
.z-row .z-cell:first-child,
.z-listitem .z-listcell:first-child,
.z-listitem.z-listitem-selected > .z-listcell:first-child {
	border-left: none;
}
.z-listcell-content:has(> .z-listitem-checkbox) {
	padding: 2px 4px 1px 2px;
}

<%-- Color Editor --%>
div.grid-view-color-fieldtype-display {
	height: 20px;
	display: flex;
	align-items: center;
	justify-content: center;
}
div.grid-view-color-fieldtype-display > div {
	width: 95%;
	height: 80%;
	border-radius: var(--ftu-radius-xs);
}
