<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Frontuari Prime — Application Menu Tree --%>
.menu-treecell-cnt {
	border: 0;
	margin: 0;
	padding: 0;
	font-family: var(--ftu-font-sans);
	${fontSizeM};
	font-weight: 500;
	color: var(--ftu-text-primary);
	overflow-x: hidden;
	white-space: nowrap;
	text-overflow: ellipsis !important;
	cursor: pointer;
}

div.z-tree-body td.menu-tree-cell {
	cursor: pointer;
	padding: 1px 3px;
	${fontSizeM};
	font-weight: 500;
	overflow: visible;
}

div.menu-tree-cell-cnt {
	border: 0;
	margin: 0;
	padding: 0;
	font-family: var(--ftu-font-sans);
	${fontSizeM};
	font-weight: 500;
	white-space: nowrap;
}

td.menu-tree-cell-disd * {
	color: var(--ftu-text-disabled) !important;
	cursor: default !important;
}

td.menu-tree-cell-disd a:visited,
td.menu-tree-cell-disd a:hover {
	text-decoration: none !important;
	cursor: default !important;
	border-color: var(--ftu-border-subtle) !important;
}

div.z-dottree-body td.menu-tree-cell,
div.z-filetree-body td.menu-tree-cell,
div.z-vfiletree-body td.menu-tree-cell {
	cursor: pointer;
	padding: 1px 3px;
	${fontSizeM};
	font-weight: 500;
	overflow: visible;
}
