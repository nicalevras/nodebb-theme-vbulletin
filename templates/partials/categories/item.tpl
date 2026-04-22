<li component="categories/category" data-cid="{./cid}" class="vb-table-row {./unread-class}" itemprop="itemListElement">
	<meta itemprop="name" content="{./name}">

	<!-- Forum Name & Description -->
	<div class="vb-col-forum">
		<div class="vb-forum-icon">
			{buildCategoryIcon(@value, "24px", "rounded-0")}
		</div>
		<div class="vb-forum-info">
			<h2 class="vb-forum-title">
				<!-- IMPORT partials/categories/link.tpl -->
			</h2>
			{{{ if ./descriptionParsed }}}
			<div class="vb-forum-desc">{./descriptionParsed}</div>
			{{{ end }}}
			{{{ if !config.hideSubCategories }}}
			{{{ if ./children.length }}}
			<!-- IMPORT partials/categories/children.tpl -->
			{{{ end }}}
			{{{ end }}}
		</div>
	</div>

	<!-- Thread Count -->
	<div class="vb-col-stats">
		<span class="vb-stat-number">{humanReadableNumber(./totalTopicCount, 0)}</span>
	</div>

	<!-- Post Count -->
	<div class="vb-col-stats">
		<span class="vb-stat-number">{humanReadableNumber(./totalPostCount, 0)}</span>
	</div>

	<!-- Last Post -->
	{{{ if !config.hideCategoryLastPost }}}
	<div class="vb-col-lastpost">
		{{{ if ./teaser }}}
		<div component="topic/teaser" class="vb-lastpost-content">
			<!-- IMPORT partials/categories/lastpost.tpl -->
		</div>
		{{{ else }}}
		<span class="vb-no-posts">-</span>
		{{{ end }}}
	</div>
	{{{ else }}}
	<div class="vb-col-lastpost">
		<span class="vb-no-posts">-</span>
	</div>
	{{{ end }}}
</li>
