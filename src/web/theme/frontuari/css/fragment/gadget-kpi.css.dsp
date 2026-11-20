<%-- Frontuari Prime — KPI Dashboard Gadgets (Galano Grotesque Metrics + Corbel Subtitles) --%>
.kpi-arrow {
	border: solid;
	border-width: 0 3px 3px 0;
	display: inline-block;
	padding: 3px;
	text-align: center;
	vertical-align: middle;
}

.kpi-arrow-up {
	transform: rotate(-135deg);
	-webkit-transform: rotate(-135deg);
}

.kpi-arrow-down {
	transform: rotate(45deg);
	-webkit-transform: rotate(45deg);
}

.kpi-arrow-right {
	transform: rotate(-45deg);
	-webkit-transform: rotate(-45deg);
}

.kpi-data-negative {
	color: var(--ftu-danger);
}

.kpi-data-positive {
	color: var(--ftu-success);
}

.kpi-title {
	font-family: var(--ftu-font-sans);
	font-size: 34px;
	font-weight: 700;
	letter-spacing: -0.02em;
	color: var(--ftu-brand-text);
	text-align: center;
	padding: 6px 6px 8px 6px;
}

<%-- Corbel Secondary Font strictly for featured KPI callout titles (Manual Page 13) --%>
.kpi-text {
	font-family: var(--ftu-font-display);
	font-size: 15.5px;
	font-weight: 700;
	color: var(--ftu-text-primary);
	text-align: center;
	padding: 4px 6px;
}

.kpi-sub-text {
	font-family: var(--ftu-font-sans);
	font-size: 12.5px;
	text-align: center;
	padding: 4px 6px;
	color: var(--ftu-text-muted);
}

.kpi-inline {
	display: inline;
}
