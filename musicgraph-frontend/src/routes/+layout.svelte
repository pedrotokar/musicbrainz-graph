<script lang="ts">
	import favicon from '$lib/assets/favicon.svg';

	let { children } = $props();
</script>

<svelte:head>
	<title>MusicBrainz Network Viewer</title>
	<link rel="icon" href={favicon} />
</svelte:head>

{@render children()}

<style>
:global(:root) {
	--bg-base: #0c0810;
	--bg-mantle: #120c18;
	--bg-surface: #181020;
	--bg-surface-alpha: rgba(24, 16, 32, 0.88);
	--bg-surface-hover: #251930;

	--border-color: #342342;
	--border-accent: #68427d;

	--accent: #c97ed4;
	--accent-hover: #d99ae3;

	--text-primary: #ede3f2;
	--text-secondary: #a896b6;
	--text-muted: #756384;
}

:global(html, body){
	margin: 0;
	padding: 0;
	width: 100%;
	height: 100%;
	overflow: hidden;
	background-color: var(--bg-base);
	color: var(--text-primary);
	color-scheme: dark;
	font-family: "Proxima Nova", "Nunito Sans", system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
}

:global(input, button, select, textarea) {
	font-family: inherit;
}
</style>
