<!DOCTYPE html>
<html lang="{function.localeToHTML, userLang, defaultLang}" {{{if languageDirection}}}data-dir="{languageDirection}" style="direction: {languageDirection};"{{{end}}}>
<head>
	<title>{browserTitle}</title>
	{{{each metaTags}}}{function.buildMetaTag}{{{end}}}
	<link rel="stylesheet" type="text/css" href="{relative_path}/assets/client{{{if bootswatchSkin}}}-{bootswatchSkin}{{{end}}}{{{ if (languageDirection=="rtl") }}}-rtl{{{ end }}}.css?{config.cache-buster}" />
	{{{each linkTags}}}{function.buildLinkTag}{{{end}}}

	<script>
		var config = JSON.parse('{{configJSON}}');
		var app = {
			user: JSON.parse('{{userJSON}}')
		};
		document.documentElement.style.setProperty('--panel-offset', `0px`);
	</script>

	{{{if useCustomHTML}}}
	{{customHTML}}
	{{{end}}}
	{{{if useCustomCSS}}}
	<style>{{customCSS}}</style>
	{{{end}}}
</head>

<body class="{bodyClass} skin-{{{if bootswatchSkin}}}{bootswatchSkin}{{{else}}}noskin{{{end}}}">
	<a class="visually-hidden-focusable position-absolute top-0 start-0 p-3 m-3 bg-body" style="z-index: 1021;" href="#content">[[global:skip-to-content]]</a>

	<!-- TOP NAVIGATION BAR -->
	<nav class="vb-topnav">
		<div class="vb-topnav-inner">
			<!-- Brand -->
			<a component="siteTitle" class="vb-brand" href="{relative_path}/">
				{{{ if brand:logo }}}
				<img component="brand/logo" alt="{brand:logo:alt}" class="vb-brand-logo" src="{brand:logo}?{config.cache-buster}" />
				{{{ end }}}
				{{{ if config.showSiteTitle }}}
				<span class="vb-brand-text">{config.siteTitle}</span>
				{{{ end }}}
			</a>

			<!-- Navigation Links -->
			<div class="vb-nav-links">
				{{{ each navigation }}}
				{{{ if displayMenuItem(@root, @index) }}}
				<a href="{./route}" class="vb-nav-link{{{ if ./id }}} vb-nav-{./id}{{{ end }}}" {{{ if ./targetBlank }}} target="_blank"{{{ end }}} title="{./title}">
					{{{ if ./iconClass }}}<i class="fa {./iconClass}"></i>{{{ end }}}
					<span>{./text}</span>
				</a>
				{{{ end }}}
				{{{ end }}}
			</div>

			<!-- Right Side: Search + User -->
			<div class="vb-nav-right">
				<form action="{relative_path}/search" method="GET" class="vb-search-form">
					<input type="text" name="term" class="vb-search-input" placeholder="Search forums..." />
				</form>

				{{{ if config.loggedIn }}}
				<a href="{relative_path}/user/{user.userslug}" class="vb-nav-link" title="{user.username}">
					<i class="fa fa-user"></i>
					<span class="d-none d-xl-inline">{user.username}</span>
				</a>
				<a href="{relative_path}/notifications" class="vb-nav-link" title="Notifications">
					<i class="fa fa-bell"></i>
				</a>
				<a href="{relative_path}/me/chats" class="vb-nav-link" title="Chats">
					<i class="fa fa-comment"></i>
				</a>
				{{{ else }}}
				<a href="{relative_path}/login" class="vb-nav-link vb-nav-auth">Login</a>
				<a href="{relative_path}/register" class="vb-nav-link vb-nav-auth vb-nav-register">Register</a>
				{{{ end }}}
			</div>
		</div>
	</nav>

	<!-- MAIN CONTENT — full width, no sidebars -->
	<main id="panel" class="vb-main">
		<div class="vb-content" id="content">
		<!-- IMPORT partials/noscript/warning.tpl -->
		<!-- IMPORT partials/noscript/message.tpl -->
