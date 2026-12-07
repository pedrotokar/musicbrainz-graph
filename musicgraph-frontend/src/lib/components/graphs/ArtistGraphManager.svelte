<script lang="ts">
    //TODO: figure out how to sinalize that an API Error occured
    //TODO: Change interaction registry from array to map

    //Svelte imports
    import { SvelteSet } from "svelte/reactivity";

    //Type Imports
    import type { GraphNode, GraphEdge, FilterState, EdgeContext } from "$lib/types"

    //Utility Imports
    import { getEdgeId } from "$lib/utils";

    //Modules Imports
    import { GraphInteraction } from "$lib/interactions/abstractInteraction"
    import { ExpandInteraction } from "$lib/interactions/expandInteraction"
    import { PathInteraction } from "$lib/interactions/pathInteraction"
    import { relationshipData } from "./relationships";

    //Component Imports
    import Graph from '$lib/components/graphs/Graph.svelte';
	import InteractionList from "../filters/InteractionList.svelte";
    import RelationshipFilter from "../filters/RelationshipFilter.svelte";
    import DateFilter from "../filters/DateFilter.svelte";
    import ArtistSearch from "../ArtistSearch.svelte";


    //Graph data structure for now
    let nodes: GraphNode[] = $state([]);
    let edges: GraphEdge[] = $state([]);
    // eslint-disable-next-line svelte/prefer-svelte-reactivity
    let nodeMap: Map<string, GraphNode> = new Map;
    // eslint-disable-next-line svelte/prefer-svelte-reactivity
    let edgeMap: Map<string, GraphEdge> = new Map;
    // eslint-disable-next-line svelte/prefer-svelte-reactivity
    let nodeOwnershipMap: Map<string, Set<string>> = new Map;
    // eslint-disable-next-line svelte/prefer-svelte-reactivity
    let edgeOwnershipMap: Map<string, Map<string, EdgeContext>> = new Map;
    
    // let graphChangesCounter = $state(0);

    
    // ------------------ Implementing interaction handling ------------------
    //                         (command-like pattern)
    let activeInteractions: GraphInteraction[] = $state([]);
    let selectedInteraction: GraphInteraction | undefined = $state();

    function addInteraction(interaction: GraphInteraction){
        try {
            const graphData = interaction.getOwnedElements();
            
            for (const newNode of graphData["nodes"]){
                if (!nodeMap.has(newNode.id)){
                    nodes.push(newNode);
                    nodeMap.set(newNode.id, newNode);
                }
                if (!nodeOwnershipMap.has(newNode.id)){
                    nodeOwnershipMap.set(newNode.id, new Set());
                } 
                nodeOwnershipMap.get(newNode.id)?.add(interaction.getId());
            }
            for (const newEdge of graphData["edges"]){
                const relativeDirection = interaction.getEdgeContext(newEdge);
                if(relativeDirection){
                    const newEdgeId = getEdgeId(newEdge);
                    if (!edgeMap.has(newEdgeId)){
                        edges.push(newEdge);
                        edgeMap.set(newEdgeId, newEdge)
                    }
                    if (!edgeOwnershipMap.has(newEdgeId)){
                        edgeOwnershipMap.set(newEdgeId, new Map());
                    } 
                    edgeOwnershipMap.get(newEdgeId)?.set(interaction.getId(), relativeDirection);
                } else {
                    continue;
                }
            }
            
            // graphChangesCounter += 1;
            activeInteractions.push(interaction);
        } catch (e) {
            console.error("Wasn't abble to add interaction", interaction, e);
        } finally {
            console.log("finished adding interaction", interaction);
        }
    }

    function removeInteraction(interactionId: string){
        const interaction = activeInteractions.find((interaction) => interaction.getId() == interactionId);
        if (interaction){
            try {
                
                const ownedElements = interaction.getOwnedElementIds();

                for(const ownedNodeId of ownedElements["nodes"]){
                    nodeOwnershipMap.get(ownedNodeId)?.delete(interactionId);
                    
                    if (nodeOwnershipMap.get(ownedNodeId)?.size === 0){
                        nodeOwnershipMap.delete(ownedNodeId);
                        nodeMap.delete(ownedNodeId);
                        const index = nodes.findIndex(n => n.id === ownedNodeId);
                        if (index !== -1) nodes.splice(index, 1);
                    }
                }

                for(const ownedEdgeId of ownedElements["edges"]){
                    edgeOwnershipMap.get(ownedEdgeId)?.delete(interactionId);
                    
                    if (edgeOwnershipMap.get(ownedEdgeId)?.size === 0){
                        edgeOwnershipMap.delete(ownedEdgeId);
                        edgeMap.delete(ownedEdgeId);
                        const index = edges.findIndex(e => getEdgeId(e) === ownedEdgeId);
                        if (index !== -1) edges.splice(index, 1);
                    }
                }

                // graphChangesCounter += 1;
                const index = activeInteractions.findIndex((interaction) => interaction.getId() == interactionId);
                if (index !== -1) activeInteractions.splice(index, 1);

                if (selectedInteraction?.getId() === interactionId) {
                    const fallback = activeInteractions.at(-1);
                    if (fallback) {
                        selectInteraction(fallback);
                    } else {
                        selectedInteraction = undefined;
                        lastFocusIntentId = undefined;
                    }
                }

            } catch (e) {
                console.error("Wasn't abble to remove interaction", interaction, e);
            } finally {
                console.log("finished removing interaction", interaction);
            }
        } else {
            console.log(`Interaction ${interactionId} wasn't present in active interactions`);
        }
    }

    // ------------------ Implementing concurrent expansion ------------------
    // Expansions don't block each other: each node being fetched is tracked in
    // pendingNodeIds and their fetches are running in parallel. This code helps
    // ensuring the camera only follows the latest interaction the user asked
    // for, so a slow response that arrives late won't steal the focus
    const pendingNodeIds = new SvelteSet<string>();
    let lastFocusIntentId: string | undefined = undefined;
    let focusTarget: { nodeId: string, scale: number | undefined } | undefined = $state();

    function requestFocus(nodeId: string | undefined, scale?: number | undefined){
        if (nodeId) focusTarget = { nodeId, scale };
    }

    function selectInteraction(interaction: GraphInteraction){
        selectedInteraction = interaction;
        // Explicit user choice: always becomes the latest intent
        lastFocusIntentId = interaction.getFocusNodeId();
        requestFocus(lastFocusIntentId);
    }

    async function expandArtist(artistId: string) {
        if (pendingNodeIds.has(artistId)) return; // already on its way
        pendingNodeIds.add(artistId);
        lastFocusIntentId = artistId;
        try {
            const newInteraction = await ExpandInteraction.create(artistId);
            if (!activeInteractions.some((interaction) => interaction.getId() == newInteraction.getId())) {
                addInteraction(newInteraction);
            }
            // Only take over selection/camera if the user hasn't asked for something else meanwhile
            if (lastFocusIntentId === artistId) {
                selectedInteraction = newInteraction;
                requestFocus(newInteraction.getFocusNodeId(), 1);
            }
            // applyFilter();
        } catch (e) {
            console.warn("Expand interaction failed:", e instanceof Error ? e.message : e);
        } finally {
            pendingNodeIds.delete(artistId);
            console.log("finished expanding");
        }
    }

    // ------------------ Implementing entrypoint search flux ------------------
    let isEntrypointOpen = $state(true);

    async function handleEntrypointArtistSelected(artistId: string) {
        isEntrypointOpen = false;
        await expandArtist(artistId);
    }

    // ------------------ Implementing shortest path search flux ------------------
    const pendingPathKeys = new SvelteSet<string>();
    let isPathSearchOpen = $state(false);
    let pathSourceArtist: GraphNode | undefined = $state();

    function startPathSearch(sourceArtistId: string) {
        const artist = nodeMap.get(sourceArtistId) || nodes.find(n => n.id === sourceArtistId);
        if (artist) {
            pathSourceArtist = artist;
            isPathSearchOpen = true;
        }
    }

    function closePathSearch() {
        isPathSearchOpen = false;
        pathSourceArtist = undefined;
    }

    async function handlePathTargetSelected(targetArtistId: string) {
        const sourceId = pathSourceArtist?.id;
        closePathSearch();
        if (sourceId) {
            await findPath(sourceId, targetArtistId);
        }
    }

    async function findPath(sourceArtistId: string, targetArtistId: string) {
        if (sourceArtistId === targetArtistId) {
            console.warn("Source and target must be different artists.");
            return;
        }
        const pathKey = `${sourceArtistId}->${targetArtistId}`;
        if (pendingPathKeys.has(pathKey)) return;
        pendingPathKeys.add(pathKey);
        lastFocusIntentId = targetArtistId;

        try {
            const newInteraction = await PathInteraction.create(sourceArtistId, targetArtistId);
            if (!activeInteractions.some((interaction) => interaction.getId() == newInteraction.getId())) {
                addInteraction(newInteraction);
            }
            if (lastFocusIntentId === targetArtistId) {
                selectedInteraction = newInteraction;
                requestFocus(newInteraction.getFocusNodeId(), 1);
            }
        } catch (e) {
            console.warn("Path interaction failed:", e instanceof Error ? e.message : e);
        } finally {
            pendingPathKeys.delete(pathKey);
        }
    }

    // ------------------ Implementing filtering handling ------------------

    //Filter state
    let activeFilters: FilterState = $state(initiateFilterState());

    // Date filter state
    let cutoffYear: number = $state(new Date().getFullYear());
    let hideUndated: boolean = $state(false);

    function getEdgeYear(edge: GraphEdge): number | null {
        const rawDate = edge.parameters?.start_date || edge.parameters?.date;
        if (!rawDate) return null;
        const yearStr = String(rawDate).trim().slice(0, 4);
        const parsed = parseInt(yearStr, 10);
        return isNaN(parsed) ? null : parsed;
    }

    let minEdgeYear = $derived.by(() => {
        let min: number | null = null;
        for (const edge of edges) {
            const y = getEdgeYear(edge);
            if (y !== null && y > 1900) {
                if (min === null || y < min) {
                    min = y;
                }
            }
        }
        return min !== null ? Math.min(min, new Date().getFullYear()) : 1900;
    });

    function isEdgeWithinDateFilter(edge: GraphEdge, cutoff: number, hideWithoutDate: boolean): boolean {
        const year = getEdgeYear(edge);
        if (year === null || year <= 1900) {
            return !hideWithoutDate;
        }
        return year <= cutoff;
    }

    function initiateFilterState(){
        const initialState: FilterState = {};
        for (const [key, config] of Object.entries(relationshipData)) {
            if (config.bidirectional) {
                initialState[key] = { bidirectional: true, show: true };
            } else {
                initialState[key] = { bidirectional: false, showForward: true, showBackward: true };
            }
        }
        return initialState;
    };

    function auxGetEdgeVisibility(edge: GraphEdge, interactionId: string, direction: EdgeContext){
        const interaction = activeInteractions.find(
            (interaction) => interaction.getId() == interactionId
        );
        const interactionLock = interaction?.shouldAlwaysShowEdge(edge);
        if (interactionLock) return true;

        if (!isEdgeWithinDateFilter(edge, cutoffYear, hideUndated)) return false;

        let filterLock;
        const filterStatus = activeFilters[edge.type];
        if(filterStatus.bidirectional) {
            filterLock = filterStatus.show;
        } else {
            if (direction == "forward") filterLock = filterStatus.showForward;
            else if (direction == "backward") filterLock = filterStatus.showBackward;
        }

        return filterLock;
    }

    let filteredEdges: GraphEdge[] = $derived(edges.filter((edge) => {
        const edgeOwners = edgeOwnershipMap.get(getEdgeId(edge));
        if(edgeOwners){
            for(const [interactionId, direction] of edgeOwners){
                if(auxGetEdgeVisibility(edge, interactionId, direction)) return true;
            }
            return false;
        } else {
            console.error(`Edge ${edge} does not have any owner!`);
            return false;
        }
    }))


    function auxGetNodeVisibility(node: GraphNode, interactionId: string){
        const interaction = activeInteractions.find(
            (interaction) => interaction.getId() == interactionId
        )
        return interaction?.shouldAlwaysShowNode(node);
    }

    let filteredNodes: GraphNode[] = $derived.by(() => {
        // eslint-disable-next-line svelte/prefer-svelte-reactivity
        const nodeMask: Map<string, number> = new Map();
        filteredEdges.forEach((edge) => {
            nodeMask.set(edge.source, (nodeMask.get(edge.source) || 0) + 1);
            nodeMask.set(edge.target, (nodeMask.get(edge.target) || 0) + 1);
        })
        return nodes.filter((node) => {
            const nodeOwners = nodeOwnershipMap.get(node.id);
            if(nodeOwners){
                //If any interaction requires node presence, then fix it
                for(const interactionId of nodeOwners){
                    if(auxGetNodeVisibility(node, interactionId)) return true;
                }
                //Otherwise do it based on the incoming edge count
                const incomingEdgeCount = nodeMask.get(node.id);
                if (incomingEdgeCount) return incomingEdgeCount > 0
                return false;
            } else {
                console.error(`Node ${node} does not have any owner!`);
                return false;
            }
        })
    })

    // $inspect("Active interactions: ", activeInteractions);
    // $inspect("Loaded nodes and edges were updated: ", nodes, edges);
    // $inspect("graphChangesCounter", graphChangesCounter);
    // $inspect("Active filters", activeFilters);
    // $inspect("Focus target", focusTarget);

    

</script>

<div class="graph-layout">
    <div class="graph-canvas">
        <Graph nodes={filteredNodes} edges={filteredEdges} onClickCallbackFunction={expandArtist} onRequestPathFunction={startPathSearch} selectedInteraction={selectedInteraction} activeFilters={activeFilters} pendingNodeIds={pendingNodeIds} focusTarget={focusTarget}/>
    </div>
    
    <div class="hud-overlay">
        <div class="hud-left-column">
            <div class="hud-panel color-legend-filter">
                <RelationshipFilter activeFilters={activeFilters}/>
            </div>

            <div class="hud-panel date-filter-panel">
                <DateFilter bind:cutoffYear bind:hideUndated minYear={minEdgeYear} />
            </div>
        </div>
        
        <div class="hud-panel interaction-list">
            <InteractionList activeInteractions={activeInteractions} selectedInteraction={selectedInteraction} removeInteractionCallback={removeInteraction} selectInteractionCallback={selectInteraction}/>
        </div>
        
        <div class="hud-panel search-bar">
            <ArtistSearch onArtistSelectFunction={expandArtist}/>
        </div>
        
    </div>

    {#if isEntrypointOpen}
        <div class="modal-backdrop entrypoint-backdrop" role="presentation">
            <div class="modal-dialog entrypoint-dialog" role="dialog" aria-modal="true" tabindex="-1">
                <div class="modal-header">
                    <div>
                        <h3>MusicBrainz Network Viewer</h3>
                        <p class="modal-subtitle">Busque um artista ou banda para começar a explorar o grafo.</p>
                    </div>
                </div>
                <div class="modal-body">
                    <div class="modal-search-wrapper">
                        <ArtistSearch onArtistSelectFunction={handleEntrypointArtistSelected} />
                    </div>
                </div>
            </div>
        </div>
    {/if}

    {#if isPathSearchOpen && pathSourceArtist}
        <div class="modal-backdrop" onclick={closePathSearch} role="presentation">
            <!-- svelte-ignore a11y_click_events_have_key_events -->
            <!-- svelte-ignore a11y_no_noninteractive_element_interactions -->
            <div class="modal-dialog" onclick={(e) => e.stopPropagation()} role="dialog" aria-modal="true" tabindex="-1">
                <div class="modal-header">
                    <div>
                        <h3>Traçar caminho mais curto</h3>
                        <p class="modal-subtitle">Origem: <strong>{pathSourceArtist.display_name}</strong></p>
                    </div>
                    <button type="button" class="modal-close-btn" onclick={closePathSearch} aria-label="Fechar">✕</button>
                </div>
                <div class="modal-body">
                    <p class="modal-instruction">Selecione o artista de destino:</p>
                    <div class="modal-search-wrapper">
                        <ArtistSearch onArtistSelectFunction={handlePathTargetSelected} />
                    </div>
                </div>
            </div>
        </div>
    {/if}
</div>


<!-- {#each nodes as node (node.id)}    
<p>
    {node.id} - {node.display_name}
</p>
{/each}

{#each edges as edge (getEdgeId(edge))}
<p>
    {edge.source} -> {edge.target} - {edge.type}
</p>
{/each} -->



<style>
.graph-layout {
    position: relative;
    width: 100%;
    height: 100%;
    overflow: hidden;
}

.graph-canvas {
    position: absolute;
    z-index: 0;
    inset: 0;
}

.hud-overlay {
    --center-hud-width: 450px;
    position: absolute;
    z-index: 10;
    inset: 0;
    pointer-events: none;
}

.hud-panel {
    position: absolute;
    pointer-events: auto;
    background: var(--bg-surface-alpha);
    color: var(--text-primary);

    backdrop-filter: blur(8px);
    border-radius: 8px;
    box-shadow: 0 4px 16px rgba(0, 0, 0, 0.45);
    border: 1px solid var(--border-color);
}

.hud-left-column {
    position: absolute;
    top: 20px;
    left: 20px;
    display: flex;
    flex-direction: column;
    gap: 12px;
    width: max-content;
    max-width: 380px;
    pointer-events: none;
}

.hud-left-column > .hud-panel {
    position: relative;
    width: 100%;
    box-sizing: border-box;
}

.search-bar {
    top: 20px;
    left: 50%;
    transform: translateX(-50%);
    width: var(--center-hud-width);
    max-width: calc(100% - 40px);
    background: transparent;
    border: none;
    box-shadow: none;
    backdrop-filter: none;
}

.interaction-list {
    bottom: 20px;
    left: 50%;
    transform: translateX(-50%);
    width: var(--center-hud-width);
    max-width: calc(100% - 40px);
    padding: 12px 14px;
    box-sizing: border-box;

    max-height: calc(100% - 120px);
    overflow-y: auto;
}

.color-legend-filter {
    padding: 12px 14px;
}

.date-filter-panel {
    width: 100%;
}

.modal-backdrop {
    position: fixed;
    inset: 0;
    z-index: 100;
    background: rgba(8, 5, 12, 0.72);
    backdrop-filter: blur(6px);
    display: flex;
    align-items: center;
    justify-content: center;
}

.modal-dialog {
    background: var(--bg-surface);
    color: var(--text-primary);
    border-radius: 12px;
    box-shadow: 0 12px 32px rgba(0, 0, 0, 0.6);
    width: 440px;
    max-width: 90vw;
    padding: 24px;
    display: flex;
    flex-direction: column;
    gap: 16px;
    position: relative;
    border: 1px solid var(--border-accent);
}

.modal-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
}

.modal-header h3 {
    margin: 0;
    font-size: 18px;
    color: var(--text-primary);
}

.modal-subtitle {
    margin: 4px 0 0 0;
    font-size: 13px;
    color: var(--text-secondary);
}

.modal-subtitle strong {
    color: var(--accent);
}

.modal-close-btn {
    background: none;
    border: none;
    font-size: 16px;
    color: var(--text-secondary);
    cursor: pointer;
    padding: 4px 8px;
    border-radius: 6px;
}

.modal-close-btn:hover {
    background: var(--bg-surface-hover);
    color: var(--text-primary);
}

.modal-instruction {
    margin: 0 0 8px 0;
    font-size: 13px;
    color: var(--text-secondary);
}

.modal-search-wrapper {
    position: relative;
    width: 100%;
}

</style>
