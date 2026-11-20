<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%-- Frontuari Prime — Modern Tree Components --%>
.z-tree {
	background: var(--ftu-bg-surface);
	border-color: var(--ftu-border-subtle);
	border-radius: var(--ftu-radius-sm);
}
.z-tree-header,
.z-treecol,
.z-treecols-bar {
	background: var(--ftu-table-header-bg);
	border-color: var(--ftu-table-header-border);
}
.z-treecol-content {
	color: var(--ftu-table-header-text);
	font-weight: 600;
}
.z-tree-footer,
.z-tree-footer .z-treefooter,
.z-tree-footer .z-treefoot-bar {
	background: var(--ftu-bg-surface-subtle);
	border-color: var(--ftu-border-subtle);
}
.z-treerow .z-treecell {
	background: transparent;
	border-top: 1px solid var(--ftu-border-subtle);
}
.z-treerow:hover > .z-treecell {
	background: var(--ftu-row-hover-bg);
}
.z-treerow.z-treerow-selected > .z-treecell,
.z-treerow.z-treerow-selected:hover > .z-treecell,
.z-treerow-focus > .z-treecell {
	background: var(--ftu-row-selected-bg);
}
.z-tree-icon {
	color: var(--ftu-text-secondary);
}

.z-treecell-content {
	${fontFamilyC};
	${fontSizeM};
	color: var(--ftu-text-primary);
}
@media screen and (min-width: 768px) {
	.z-treecell-content {
		padding: 2px 3px;
	}
}
@media screen and (max-width: 767px) {
	.z-treecell-content {
		padding: 4px 3px;
	}
}
.z-treecell-content > .menu-href.z-a {
	margin-left: 6px;
}
.z-treecell-text {
	margin-left: 2px;
	color: var(--ftu-text-primary);
}

div.z-treefooter-content,
div.z-treecell-content,
tr.z-treerow,
tr.z-treerow a,
tr.z-treerow a:visited {
	color: var(--ftu-text-primary);
}

.tree-moveitem-btn {
	padding: 2px 6px;
	border-radius: var(--ftu-radius-xs);
}
.tree-moveitem-btn.pressed {
	background: var(--ftu-primary-soft-strong);
	box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.2);
}
