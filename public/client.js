'use strict';

$(document).ready(function () {
	// Minimal client JS — most layout is handled via templates and SCSS
	// We keep harmony.js loaded for core functionality (NProgress, search, drafts, etc.)
});

$(window).on('action:ajaxify.end', function (ev, data) {
	// Highlight active nav link based on URL
	var url = data.url || '';
	$('.vb-nav-link').removeClass('active');
	$('.vb-nav-links .vb-nav-link').each(function () {
		var href = $(this).attr('href');
		if (href && url.indexOf(href.replace(/^\//, '')) === 0) {
			$(this).addClass('active');
		}
	});
});
