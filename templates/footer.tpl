		</div><!-- /.vb-content#content -->
	</main>

	<!-- FOOTER -->
	<footer class="vb-footer">
		<div class="vb-footer-inner">
			<span>Powered by <a href="https://nodebb.org" target="_blank">NodeBB</a></span>
			{{{ each footer }}}&middot; {footer.content}{{{ end }}}
		</div>
	</footer>

	{{{ if !config.theme.topMobilebar }}}
	<!-- IMPORT partials/mobile-footer.tpl -->
	{{{ else }}}
	<div class="fixed-bottom d-lg-none">
		<!-- IMPORT partials/topic/navigator-mobile.tpl -->
	</div>
	{{{ end }}}

	{{{ if !isSpider }}}
	<div>
		<div component="toaster/tray" class="alert-window fixed-bottom mb-5 mb-md-2 me-2 me-md-5 ms-auto" style="width:300px; z-index: 1090;">
			<!-- IMPORT partials/reconnect-alert.tpl -->
		</div>
	</div>
	{{{ end }}}

	<!-- IMPORT partials/footer/js.tpl -->
</body>
</html>
