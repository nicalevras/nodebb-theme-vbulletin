<div data-widget-area="header">
	{{{ each widgets.header }}}
	{{widgets.header.html}}
	{{{ end }}}
</div>

<div class="vb-forum-table">
	<!-- Table Header -->
	<div class="vb-table-head">
		<div class="vb-col-forum">Forum</div>
		<div class="vb-col-stats">Threads</div>
		<div class="vb-col-stats">Posts</div>
		<div class="vb-col-lastpost">Last Post</div>
	</div>

	<!-- Category Rows -->
	<ul class="vb-table-body list-unstyled" itemscope itemtype="http://www.schema.org/ItemList">
		{{{ each categories }}}
		<!-- IMPORT partials/categories/item.tpl -->
		{{{ end }}}
	</ul>
</div>

<!-- IMPORT partials/paginator.tpl -->

<div data-widget-area="footer">
	{{{ each widgets.footer }}}
	{{widgets.footer.html}}
	{{{ end }}}
</div>
