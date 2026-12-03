 <script lang="ts">
	import type { SearchResult } from '$lib/types';

	import { performArtistSearch } from '$lib/fetcher/api-fetcher';

	interface Props {
		onArtistSelectFunction: (nodeId: string) => void;
	}
	let { onArtistSelectFunction }: Props = $props();

	// Variables controlling the search state
	let userInput = $state("");
	let searchResults: SearchResult[] = $state([]);
	let searchState = $state("IDLE");
	let selectedIndex = $state(-1);

	// DOM references for outside-click handling and keyboard scroll
	let containerEl: HTMLDivElement | undefined = $state();
	let resultsListEl: HTMLUListElement | undefined = $state();

	// Variables to help handling input debouncing
	let debounceTimer: ReturnType<typeof setTimeout> | undefined;
	let requestController: AbortController = new AbortController();

	 // Debug
    let requestsInterrompidos = $state(0)
    let typeEvents = $state(0)

	let showDropdown = $derived(
		searchResults.length > 0 ||
			searchState === "SEARCHING" ||
			searchState === "EMPTY" ||
			searchState === "ERROR"
	);

	// Keep the keyboard-highlighted option visible while scrolling
	$effect(() => {
		if (selectedIndex >= 0 && resultsListEl) {
			const selectedItem = resultsListEl.children[selectedIndex] as HTMLElement | undefined;
			selectedItem?.scrollIntoView({ block: "nearest" });
		}
	});

	// ------------------ Search logic management functions ------------------
	function closeDropdown() {
		searchResults = [];
		selectedIndex = -1;
		searchState = "IDLE";
	}

	function selectArtist(artist: SearchResult) {
		onArtistSelectFunction(artist.id);
		closeDropdown();
		userInput = "";
	}

	function performSearch(query: string) {
		const cleanQuery = query.trim();
		if (cleanQuery.length < 3) {
			closeDropdown();
			return;
		}

		searchState = "SEARCHING";
		selectedIndex = -1;

		requestController.abort();
		requestController = new AbortController();

		performArtistSearch(cleanQuery, requestController)
			.then((data) => {
				if (data.length > 0) {
					searchResults = data;
					searchState = "SUCCESS";
				} else {
					searchResults = [];
					searchState = "EMPTY";
				}
			})
			.catch((error) => {
				if (error.name === "AbortError") {
					return;
				}
				console.error("Unexpected error while searching for artists:", error);
				searchResults = [];
				searchState = "ERROR";
			});
	}

	// ------------------- User input processing functions -------------------
	// This function is used to implement the debouncing. It assures that the
	// input is used only when the debouncing ended
	function handleInput() {
		searchState = "TYPING";
		selectedIndex = -1;

		requestController.abort(); //User started to type, so I cancel the request

		clearTimeout(debounceTimer);
		debounceTimer = setTimeout(() => {
			performSearch(userInput);
		}, 1000);
	}

	// This function handles the results navigation with the keyboard
	function handleKeydown(event: KeyboardEvent) {
		if (event.key === "ArrowDown") {
			if (searchResults.length > 0) {
				event.preventDefault();
				selectedIndex = (selectedIndex + 1) % searchResults.length;
			}
		} else if (event.key === "ArrowUp") {
			if (searchResults.length > 0) {
				event.preventDefault();
				selectedIndex = (selectedIndex - 1 + searchResults.length) % searchResults.length;
			}
		} else if (event.key === "Enter") {
			event.preventDefault();
			if (selectedIndex >= 0 && selectedIndex < searchResults.length) {
				selectArtist(searchResults[selectedIndex]);
			} else {
				clearTimeout(debounceTimer);
				performSearch(userInput);
			}
		} else if (event.key === "Escape") {
			closeDropdown();
			(event.currentTarget as HTMLElement)?.blur();
		}
	}

	function handleWindowClick(event: MouseEvent) {
		if (containerEl && !containerEl.contains(event.target as Node)) {
			closeDropdown();
		}
	}
</script>

<svelte:window onclick={handleWindowClick} />

<div class="search-container" bind:this={containerEl}>
	<input
		class="search-input"
		type="text"
		bind:value={userInput}
		oninput={handleInput}
		onkeydown={handleKeydown}
		required
		placeholder="Busque por um artista ou banda"
		autocomplete="off"
	/>

	{#if showDropdown}
		<div class="search-results">
			{#if searchState === "SEARCHING"}
				<div class="search-status">Buscando...</div>
			{:else if searchState === "EMPTY"}
				<div class="search-status">Nenhum artista encontrado</div>
			{:else if searchState === "ERROR"}
				<div class="search-status search-status-error">Erro ao buscar artistas</div>
			{:else}
				<ul class="results-list" role="listbox" bind:this={resultsListEl}>
					{#each searchResults as result, index (result.id)}
						<!-- svelte-ignore a11y_click_events_have_key_events -->
						<li
							class="result-item"
							role="option"
							aria-selected={index === selectedIndex}
							class:selected={index === selectedIndex}
							onclick={() => selectArtist(result)}
							onmouseenter={() => {
								selectedIndex = index;
							}}
						>
							<span class="artist-name" title={result.name}>{result.name}</span>
							{#if result.disambiguation}
								<span class="artist-disambiguation" title={result.disambiguation}>
									{result.disambiguation}
								</span>
							{/if}
						</li>
					{/each}
				</ul>
			{/if}
		</div>
	{/if}

<!-- <h4> Debug </h4>
input do cara: {userInput} <br>
debounce timer: {debounceTimer} <br>
estado da pesquisa: {searchState} <br>
requests interrompidos: {requestsInterrompidos} <br>
eventos: {typeEvents} <br>
item selecionado: {selectedIndex} -->
</div>

<style>
	/* ===== Variáveis de fácil ajuste de tamanho e proporção ===== */
	.search-container {
		--search-width: 100%;
		--search-input-height: 44px;
		--search-input-padding-x: 14px;
		--search-input-font-size: 15px;

		--result-item-height: 54px;
		--max-visible-results: 4;
		--result-name-font-size: 14px;
		--result-desc-font-size: 12px;

		position: relative;
		width: var(--search-width);
		box-sizing: border-box;
	}

	/* ===== Caixa de input ===== */
	.search-input {
		width: 100%;
		height: var(--search-input-height);
		padding: 0 var(--search-input-padding-x);
		font-size: var(--search-input-font-size);
		line-height: 1.4;
		color: var(--text-primary);
		background-color: var(--bg-mantle);
		border: 1px solid var(--border-color);
		border-radius: 8px;
		box-sizing: border-box;
		outline: none;
		transition:
			border-color 0.15s ease,
			box-shadow 0.15s ease;
	}

	.search-input::placeholder {
		color: var(--text-muted);
	}

	.search-input:focus {
		border-color: var(--accent);
		box-shadow: 0 0 0 2px rgba(201, 126, 212, 0.22);
	}

	/* ===== Dropdown flutuante de resultados ===== */
	.search-results {
		position: absolute;
		top: calc(100% + 6px);
		left: 0;
		right: 0;
		z-index: 1000;
		background-color: var(--bg-surface);
		border: 1px solid var(--border-accent);
		border-radius: 8px;
		box-shadow: 0 10px 28px rgba(0, 0, 0, 0.55);
		overflow: hidden;
	}

	.results-list {
		list-style: none;
		margin: 0;
		padding: 0;
		max-height: calc(var(--result-item-height) * var(--max-visible-results));
		overflow-y: auto;
	}

	/* ===== Cada item da lista ===== */
	.result-item {
		height: var(--result-item-height);
		padding: 0 14px;
		display: flex;
		flex-direction: column;
		justify-content: center;
		gap: 2px;
		box-sizing: border-box;
		cursor: pointer;
		border-bottom: 1px solid var(--border-color);
		transition: background-color 0.1s ease;
	}

	.result-item:last-child {
		border-bottom: none;
	}

	.result-item.selected {
		background-color: var(--bg-surface-hover);
	}

	.artist-name {
		font-size: var(--result-name-font-size);
		font-weight: 500;
		color: var(--text-primary);
		white-space: nowrap;
		overflow: hidden;
		text-overflow: ellipsis;
	}

	.artist-disambiguation {
		font-size: var(--result-desc-font-size);
		color: var(--text-secondary);
		white-space: nowrap;
		overflow: hidden;
		text-overflow: ellipsis;
	}

	/* ===== Mensagens de estado (buscando / vazio / erro) ===== */
	.search-status {
		padding: 12px 14px;
		font-size: 13px;
		color: var(--text-secondary);
	}

	.search-status-error {
		color: #f38ba8;
	}
</style>
