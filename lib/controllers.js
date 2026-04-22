'use strict';

const Theme = {};

Theme.init = function (params, callback) {
	const router = params.router;
	const middleware = params.middleware;

	router.get('/admin/plugins/theme-vbulletin', middleware.admin.buildHeader, renderAdmin);
	router.get('/api/admin/plugins/theme-vbulletin', renderAdmin);

	function renderAdmin(req, res, next) {
		res.render('admin/plugins/theme-vbulletin', {
			title: 'vBulletin Classic Theme',
		});
	}

	callback();
};

module.exports = Theme;
