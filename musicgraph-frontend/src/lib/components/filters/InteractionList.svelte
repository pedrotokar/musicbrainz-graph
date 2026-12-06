<script lang="ts">
	import { GraphInteraction } from "$lib/interactions/abstractInteraction";

	import close from "$lib/assets/close.svg";

	interface Props {
		activeInteractions: GraphInteraction[];
		selectedInteraction: GraphInteraction | undefined;
		removeInteractionCallback: (interactionId: string) => void;
		selectInteractionCallback: (interaction: GraphInteraction) => void;
	}
	let {
		activeInteractions,
		selectedInteraction,
		removeInteractionCallback,
		selectInteractionCallback
	}: Props = $props();
</script>

<div class="container">
	<div class="header">
		<h4>Artistas expandidos:</h4>
		<span class="hint">Selecione uma interação para focar nela</span>
	</div>
	<div id="artist-container">
		{#each activeInteractions as interaction, index (interaction.getId())}
			<div
				class="expand-interaction-wrapper"
				class:hid={index > 4}
				role="button"
				tabindex="0"
				class:selected={selectedInteraction
					? interaction.getId() === selectedInteraction.getId()
					: false}
				onclick={() => selectInteractionCallback(interaction)}
				onkeydown={(e) => {
					if (e.key === "Enter" || e.key === " ") {
						e.preventDefault();
						selectInteractionCallback(interaction);
					}
				}}
			>
				<div class="expand-interaction-text">
					{interaction.getShowText()}
				</div>
				<div class="remove-button">
					<button
						onclick={(e) => {
							e.stopPropagation();
							removeInteractionCallback(interaction.getId());
						}}
						onkeydown={(e) => e.stopPropagation()}
					>
						<img src={close} height="13rem" alt="close" />
					</button>
				</div>
			</div>
		{/each}
		{#if activeInteractions.length > 5}
			<div class="reticences">...</div>
		{/if}
	</div>
</div>

<style>
	.header {
		display: flex;
		align-items: baseline;
		justify-content: space-between;
		flex-wrap: wrap;
		gap: 6px;
		margin-bottom: 8px;
	}

	h4 {
		margin: 0;
		font-size: 14px;
		color: var(--text-primary);
	}

	.hint {
		font-size: 11px;
		color: var(--text-secondary);
	}

	.container {
		z-index: 1000;
		width: 100%;
		box-sizing: border-box;
	}

	#artist-container {
		display: flex;
		flex-wrap: wrap;
		gap: 6px;
	}

	.expand-interaction-wrapper:hover {
		background-color: var(--accent) !important;
		border-color: var(--accent) !important;
		cursor: pointer;
	}

	.expand-interaction-wrapper:hover .expand-interaction-text {
		color: var(--bg-base);
	}

	.expand-interaction-wrapper:hover img {
		filter: invert(1);
	}

	.expand-interaction-wrapper.selected {
		background-color: var(--accent) !important;
		border-color: var(--accent) !important;
	}

	.expand-interaction-wrapper.selected img {
		filter: invert(1);
	}

	.expand-interaction-wrapper.selected .expand-interaction-text {
		color: var(--bg-base) !important;
		font-weight: bold;
	}

	#artist-container .expand-interaction-wrapper {
		background-color: var(--bg-surface-hover);
		border: 1px solid var(--border-color);

		display: flex;
		align-items: center;
		justify-content: center;

		border-radius: 4px;
	}

	#artist-container .expand-interaction-wrapper.hid {
		display: none;
	}

	.container:hover #artist-container .expand-interaction-wrapper.hid {
		display: flex;
	}

	#artist-container .expand-interaction-text {
		padding: 0 3px 0 1ch;
		font-size: 85%;
		color: var(--text-primary);
	}

	#artist-container .remove-button {
		width: 20px;
		border-radius: 0 4px 4px 0;
	}

	#artist-container .remove-button:hover {
		background-color: #c94a6a;
	}

	.reticences {
		display: flex;
		align-items: center;
		padding: 0 6px;
		font-size: 85%;
		color: var(--text-secondary);
	}

	.container:hover .reticences {
		display: none;
	}

	button {
		cursor: pointer;
		border: 0;
		margin: auto;
		display: flex;
		align-items: center;
		justify-content: center;
		padding: 4px;
		background-color: transparent;
	}
</style>
