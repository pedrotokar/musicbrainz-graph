<script lang="ts">
    /* eslint-disable svelte/no-at-html-tags */
    /* How does this component work?

    Its main and only purporse is to display the graph and manage interactive
    events based on the graph. It DOESN'T do anything related to managing
    the original graph data structure nor it does implement any interactive
    feature that isn't based/done on the original graph plot.

    We receive the nodes, the edges, an counter variable so we know the 
    original graph data changed and a click callback function. We don't want 
    to mess our original graph data with the d3 physics simulation variables, 
    so we have an internal copy of the nodes that is actually used by the d3 
    simulation. 
    
    So, when the data gets updated externally, we need to:
    1 - add the new nodes and their related edges to the simulation
    2 - trigger the simulation restart with the diffed data
    We have a function to do 1 and other to do 2. And we trigger it in a effect
    that only listens to our change indicator. When a click is issued on any
    node, the callback function is called with the node id, leaving to the
    parent ID how to actually change the original grpah data. 
    
    Also the node displaying is handled by Svelte, and not d3. This makes
    adding some auxiliary styles on the graph an easier task. d3 only changes
    the underlying node simulation data, that is reflected on the screen by
    svelte.
    */

    //TODO: Improve node coloring and context handling in general (registry is a good option!)

    //Svelte and D3 imports
    import { onMount, untrack } from "svelte";
    import { computePosition, flip, shift, offset, autoUpdate } from '@floating-ui/dom';
    import * as d3 from "d3";

    //Type imports
    import type { D3ZoomEvent, ZoomBehavior, D3DragEvent, DragBehavior } from "d3";
    import type { GraphNode, GraphEdge, SimulationNode, SimulationEdge, NodeContext, FilterState, EdgeContext } from "$lib/types";
    import { getEdgeId } from "$lib/utils";

    import { relationshipData, RELATIONSHIP_PRIORITY_ORDER } from "$lib/components/graphs/relationships";
	import type { GraphInteraction } from "$lib/interactions/abstractInteraction";

    interface Props {
        nodes: GraphNode[];
        edges: GraphEdge[];
//        graphChangesCounter: number;
        onClickCallbackFunction: (nodeId: string) => void;
        onRequestPathFunction?: (nodeId: string) => void;
        selectedInteraction: GraphInteraction | undefined;
        activeFilters: FilterState;
        pendingNodeIds: Set<string>;
        // Wrapped in an object so focusing the same node twice still triggers the effect
        focusTarget: { nodeId: string, scale: number | undefined } | undefined;
    }

    let { nodes, edges, onClickCallbackFunction, onRequestPathFunction, selectedInteraction, activeFilters, pendingNodeIds, focusTarget }: Props = $props();

    let simulationNodes: SimulationNode[] = $state([])
    let simulationEdges: SimulationEdge[] = $state([])


    // --------- Common functions to all hovering dependent features ---------

    let hoveredNode: SimulationNode | undefined = $state()
    let hoveredElement: SVGElement | undefined = $state()
    let tooltipTimeout: ReturnType<typeof setTimeout> | undefined;

        function handleNodeMouseEnter(event: MouseEvent, node: SimulationNode) {
        if (tooltipTimeout) {
            clearTimeout(tooltipTimeout);
            tooltipTimeout = undefined;
        }
        hoveredElement = event.currentTarget as SVGElement;
        hoveredNode = node;
    }

    function handleNodeMouseLeave() {
        tooltipTimeout = setTimeout(() => {
            hoveredElement = undefined;
            hoveredNode = undefined;
        }, 250);
    }

    function handleTooltipMouseEnter() {
        if (tooltipTimeout) {
            clearTimeout(tooltipTimeout);
            tooltipTimeout = undefined;
        }
    }

    function handleTooltipMouseLeave() {
        tooltipTimeout = setTimeout(() => {
            hoveredElement = undefined;
            hoveredNode = undefined;
        }, 250);
    }

    let innerWidth: number = $state(1280);
    let innerHeight: number = $state(720);
    let svgNode: SVGSVGElement | undefined = $state();

    // ------------------ Implementing outside data merging ------------------

    function syncSimulationGraph(outsideNodes: GraphNode[], outsideEdges: GraphEdge[]){
        let simulationNodesMap = new Map(simulationNodes.map(n => [n.id, n]));

        simulationNodes = outsideNodes.map((outsideNode) => {
            const simulationNode = simulationNodesMap.get(outsideNode.id);
            if (simulationNode){
                return {
                    ...outsideNode,
                    x: simulationNode.x,
                    y: simulationNode.y,
                    vx: simulationNode.vx,
                    vy: simulationNode.vy
                }
            } else {
                return {... outsideNode};
            }
        });

        simulationNodesMap = new Map(simulationNodes.map(n => [n["id"], n]));
        simulationEdges = outsideEdges.flatMap((outsideEdge) => {
            const sourceNode = simulationNodesMap.get(outsideEdge.source);
            const targetNode = simulationNodesMap.get(outsideEdge.target);
            if(sourceNode && targetNode){
                return {
                    ...outsideEdge,
                    source: sourceNode,
                    target: targetNode
                };
            }
            else{
                return []
            }
        })
    }

    // ------------------ Implementing interaction features ------------------
    
    // Used to implement the click feature.
    async function onNodeClick(node: SimulationNode){
        await onClickCallbackFunction(node.id);
    }

    function onNodeKeydown(event: KeyboardEvent, node: SimulationNode) {
        if (event.key === "Enter" || event.key === " ") {
            event.preventDefault();
            onNodeClick(node);
        }
    }

    // Used to implement the drag feature. D3 only helps handling the physics 
    // and not the screen writing. 
    // What I'm doing here is creating an svelte action factory: I get a action
    // that is tied to the node that's being passed onto the function. This is
    // done because the action is tied to the html element and not the data node
    function draggable(node: SimulationNode){
        return (nodeElement: SVGElement) => {

            const drag: DragBehavior<SVGElement, SimulationNode, SimulationNode> = d3.drag<SVGElement, SimulationNode, SimulationNode>()
                .on("start", (event: D3DragEvent<SVGElement, SimulationNode, SimulationNode>) => {
                    if (!event.active) simulation.alphaTarget(0.3).restart();
                    node.fx = node.x;
                    node.fy = node.y;
                })
                .on("drag", (event: D3DragEvent<SVGElement, SimulationNode, SimulationNode>) => {
                    node.fx = event.x;
                    node.fy = event.y;
                })
                .on("end", (event: D3DragEvent<SVGElement, SimulationNode, SimulationNode>) => {
                    if (!event.active) simulation.alphaTarget(0);
                    node.fx = null;
                    node.fy = null;
                });

            d3.select(nodeElement).datum(node).call(drag);
            return {
                destroy() {
                    d3.select(nodeElement).on(".drag", null);
                }
            }
        }
    }

    // Used to implement the zooming feature. D3 only helps giving the
    // information on how I should update the svg, and not in updating it
    let zoomAppliedTransform: {x: number, y: number, k: number} = $state({x: 0, y: 0, k: 1})
    const MIN_ZOOM = 0.2
    const MAX_ZOOM = 3.5
    const ZOOM_STEP = 0.3

    function onZoom(event: D3ZoomEvent<SVGSVGElement, unknown>){
        zoomAppliedTransform.x = event.transform.x;
        zoomAppliedTransform.y = event.transform.y;
        zoomAppliedTransform.k = event.transform.k;
    }

    let zoomBehavior: ZoomBehavior<SVGSVGElement, unknown> = d3.zoom<SVGSVGElement, unknown>()
        .scaleExtent([MIN_ZOOM, MAX_ZOOM])
        .on("zoom", onZoom);

    function adjustZoom(delta: number) {
        if (!svgNode) return;
        const currentK = d3.zoomTransform(svgNode).k;
        const targetK = Math.min(Math.max(currentK + delta, MIN_ZOOM), MAX_ZOOM);

        d3.select<SVGSVGElement, unknown>(svgNode)
            .transition()
            .duration(200)
            .call(zoomBehavior.scaleTo, targetK, [0, 0]);
    }

    // Helper function used to implement the focus control feature. This function
    // uses native d3 calls to send the zoom to a specific node
    function zoomToNode(node: SimulationNode, scale?: number, duration = 750) {
        if (!svgNode || node.x === undefined || node.y === undefined) return;

        // Keep the user's current zoom level unless a scale is given
        const targetScale = scale ?? d3.zoomTransform(svgNode).k;
        const k = Math.min(Math.max(targetScale, MIN_ZOOM), MAX_ZOOM);

        const targetTransform = d3.zoomIdentity
            .translate(-node.x * k, -node.y * k)
            .scale(k);

        d3.select<SVGSVGElement, unknown>(svgNode)
            .transition()
            .duration(duration)
            .call(zoomBehavior.transform, targetTransform);
    }


    // ------------------- Implementing the tooltip feature-------------------
    
    // This is an action called in the tooltip tag. It makes the element position
    // to be tied with the hovered node with the help of floating UI lib. 
    function tooltipPosition(tooltipElement: HTMLElement){
        $effect(() => {
            //Will be updated every time the hovered node changes
            function updatePosition(){
                if(hoveredElement){
                    computePosition( 
                        //This function does the hard lifiting of calculating the 
                        //tooltip position based on the hoveredElement element
                        hoveredElement, 
                        tooltipElement, 
                        {
                            placement: "right", 
                            middleware: [flip(), shift(), offset(8)]
                        }
                    ).then(({x, y}) => {
                        Object.assign(tooltipElement.style, {
                            left: `${x}px`,
                            top:  `${y}px`
                        })
                    })
                }
            }
            if(hoveredElement){
                const cleanup = autoUpdate(
                    hoveredElement,
                    tooltipElement,
                    updatePosition
                );

                return () => {
                    cleanup();
                }
            }
        })
    }


    function getTooltipFromContext(context: NodeContext) {
        switch (context.role) {
            case "origin":
                return "Este é o nó de origem";
            case "unrelated":
                return "";
            case "related": {
                let tooltipString = "";
                if (context.pathStep) {
                    tooltipString += `<strong>Passo ${context.pathStep.position} de ${context.pathStep.length - 1}</strong><br/>`;
                }
                for (const edge of context.edges) {
                    const relationshipDict = relationshipData[edge.type] || relationshipData["DEFAULT"];
                    if (!relationshipDict) return "Erro!";

                    const sourceNode = nodes.find(n => n.id === edge.source);
                    const targetNode = nodes.find(n => n.id === edge.target);
                    const sourceName = sourceNode?.display_name || "Desconhecido";
                    const targetName = targetNode?.display_name || "Desconhecido";

                    if (relationshipDict.tooltipGenerator) {
                        tooltipString += relationshipDict.tooltipGenerator(edge, sourceName, targetName);
                    }
                }
                return tooltipString;
            }
            default: {
                const _exhaustive: never = context;
                return "";
            }
        }
    }

    function getNodeTooltip(node: SimulationNode) {
        if(selectedInteraction){
            const nodeContext = selectedInteraction.getNodeContext(node);
            return getTooltipFromContext(nodeContext);
        } else {
            console.error(`Tried to render tooltip for node ${node} but there was no active interaction (check why there is nodes if there aren't interactions)`)
        }
    }

    // --------------------- Implementing mouse highlight ---------------------

    let adjacentNodeIds = $derived.by(() => {
        if (!hoveredNode) return new Set<string>();

        // eslint-disable-next-line svelte/prefer-svelte-reactivity
        const ids = new Set<string>();
        for (const edge of simulationEdges) {
            if (edge.source.id === hoveredNode.id && edge.target.id !== hoveredNode.id) {
                ids.add(edge.target.id);
            } else if (edge.target.id === hoveredNode.id && edge.source.id !== hoveredNode.id){
                ids.add(edge.source.id);
            }
        }
        return ids;
    });

    function isConnectedEdge(edge: SimulationEdge, hovered: SimulationNode | undefined): boolean {
        if (!hovered) return false;
        if (edge.source.id === hovered.id && edge.target.id === hovered.id) return false;
        return edge.source.id === hovered.id || edge.target.id === hovered.id;
    }

    // ---------------------- Implementing color legend ----------------------
    //Used to implement the node coloring feature
    //Since I've decided not to embed the color management in the interaction
    //itself, I need to go from context based on interaction to the actual color
    //and that's what I'm doing here
 
    function isEdgeVisible(edge: GraphEdge, direction: EdgeContext): boolean {
        if (selectedInteraction?.shouldAlwaysShowEdge(edge)) return true;
        const filterStatus = activeFilters[edge.type];
        if (!filterStatus) return true;
        if (filterStatus.bidirectional) {
            return filterStatus.show;
        } else {
            if (direction === "forward") return filterStatus.showForward;
            if (direction === "backward") return filterStatus.showBackward;
            return false;
        }
    }

    function getRelationshipPriority(type: string): number {
        const index = RELATIONSHIP_PRIORITY_ORDER.indexOf(type);
        return index !== -1 ? index : Number.MAX_SAFE_INTEGER;
    }

    function getColorFromContext(context: NodeContext) {
        switch (context.role) {
            case "origin":
                return "#3b82f6";
            case "unrelated":
                return "#4b5563";
            case "related": {
                if (!selectedInteraction) return "#4b5563";

                // Filter out edges that are hidden by the active filters
                const activeEdgesWithDirection = context.edges
                    .map((edge) => ({
                        edge,
                        direction: selectedInteraction!.getEdgeContext(edge),
                    }))
                    .filter(({ edge, direction }) => isEdgeVisible(edge, direction));

                if (activeEdgesWithDirection.length === 0) {
                    return "#4b5563";
                }

                // Sort edges by priority order (lower index = higher priority), and forward before backward
                activeEdgesWithDirection.sort((a, b) => {
                    const priorityDiff = getRelationshipPriority(a.edge.type) - getRelationshipPriority(b.edge.type);
                    if (priorityDiff !== 0) return priorityDiff;

                    if (a.direction === "forward" && b.direction === "backward") return -1;
                    if (a.direction === "backward" && b.direction === "forward") return 1;
                    return 0;
                });

                const winning = activeEdgesWithDirection[0];
                const relationshipDict = relationshipData[winning.edge.type] || relationshipData["DEFAULT"];
                if (!relationshipDict) return "#000000";

                if (relationshipDict.bidirectional) {
                    return relationshipDict.color;
                } else {
                    const dir = winning.direction === "backward" ? "backward" : "forward";
                    return relationshipDict[dir].color;
                }
            }
            default: {
                const _exhaustive: never = context;
                return "#4b5563";
            }
        }
    }

    function getNodeColor(node: SimulationNode) {
        if(selectedInteraction){
            const nodeContext = selectedInteraction.getNodeContext(node);
            return getColorFromContext(nodeContext);
        } else {
            console.error(`Tried to render node ${node} but there was no active interaction (check why there is nodes if there aren't interactions)`)
        }
    }

    // ------------------ Implementing simulation management ------------------
    let simulation: d3.Simulation<SimulationNode, SimulationEdge>;

    function setupSimulation(){
        simulation = d3.forceSimulation(simulationNodes)
            .force("link", d3.forceLink<SimulationNode, SimulationEdge>(simulationEdges).id((d) => d.id).distance(100))
            .force("charge", d3.forceManyBody().strength(-300))
//            .force("collide", d3.forceCollide<SimulationNode>().radius(22).iterations(2))
            .force("center", d3.forceCenter(0, 0));
        if(svgNode){
            d3.select<SVGSVGElement, unknown>(svgNode).call(zoomBehavior);
        } else {
            console.error("Somehow setupSimulation was called before the svg was \
             drawn and consequently when svgNode variable is still undefined")
        }
//        setTimeout(() => {simulation.stop()}, 5000)
        console.log("Setup initial graph simulation");
    }
    
    function updateSimulation() {
        if(simulation){
            simulation.nodes(simulationNodes);
            const linkForce = simulation.force("link") as d3.ForceLink<SimulationNode, SimulationEdge>
            linkForce!.links(simulationEdges);
            simulation.alpha(0.4).restart();
            
            // for (let i = 0; i < 20; i++){
            //     simulation.tick();
            // }
        
            console.log("Updated Graph simulation with synced nodes");
//            setTimeout(() => {simulation.stop()}, 5000)
        } else {
            console.error("Somehow updateSimulation was called before the \
            simulation var was actually initialised with a simulation")
        }

    }

    // ------------------ Implementing orchestration based on events ------------------

    $effect(() => {
        console.log("Effect on graph component was called", nodes, edges);
        if(!simulation){
            return;
        }
        untrack(() => {
            syncSimulationGraph(nodes, edges);
            updateSimulation();
        })
    })

    // Moves the camera when the parent sends a new focus target. The parent
    // controls which node will be focused and the component only reacts to it.
    // Since sometimes the focus was being applied when the simulation was still
    // too warm, it checks if the simulation is warm before applying it. if it
    // is, then it waits for 60 simulation ticks before settling anything. 
    // future logic idea: I can inside the tick check the simulation alpha
    // instead of choosing a random tick number and sticking with it like
    // I do now
    $effect(() => {
        console.log("Focus effect on graph component was called", focusTarget);
        if(!simulation){
            return;
        }

        const focusId = focusTarget?.nodeId;
        if (!focusId || !svgNode) return;

        untrack(() => {
            if(simulation.alpha() < 0.05){
                const target = simulationNodes.find(n => n.id === focusId);
                if(target) zoomToNode(target, focusTarget.scale);
            }
            else {
                let ticks = 0;
                simulation.on("tick.focus", null);
                simulation.on("tick.focus", () => {
                    ticks++;
                    if (ticks >= 60) {
                        simulation.on("tick.focus", null);
                        const target = simulationNodes.find(n => n.id === focusId);
                        if (target && target.x !== undefined && target.y !== undefined) {
                            zoomToNode(target, focusTarget.scale);
                        }
                    }
                })
            }
        })
    })

    onMount(() => {
        setupSimulation();
        syncSimulationGraph(nodes, edges)
        updateSimulation();
    })


</script>


<div class = "graph-svg-wrapper" bind:clientWidth={innerWidth} bind:clientHeight={innerHeight}>
    <svg id="ArtistGraphSVG"
         width="{innerWidth}" height="{innerHeight}"
         viewBox="{-innerWidth/2}, {-innerHeight/2}, {innerWidth}, {innerHeight}"
         bind:this={svgNode}
    >
        <g stroke="#999" stroke-width="1.5" class="edges" transform="translate({zoomAppliedTransform.x}, {zoomAppliedTransform.y}) scale({zoomAppliedTransform.k})">
            {#each simulationEdges as edge (getEdgeId(edge))}
                <line class="edge {edge.type}"
                    class:highlighted={isConnectedEdge(edge, hoveredNode)}
                    //marker-end="url(#arrowhead-{edge.type})"
                    x1={edge.source.x} y1={edge.source.y}
                    x2={edge.target.x} y2={edge.target.y}/>
            {/each}
        </g>
        <g class="nodes" transform="translate({zoomAppliedTransform.x}, {zoomAppliedTransform.y}) scale({zoomAppliedTransform.k})">
            {#each simulationNodes as node (node.id)}
                <!-- <g transform="translate({node.x},{node.y})" on:click={() => {addNodeRelations(node.id); simulation.nodes(nodes); simulation.force("link").links(edges); simulation.alpha(1).restart();}}> -->
                <g transform="translate({node.x},{node.y})" 
                   class="node"
                   class:hovered={hoveredNode?.id === node.id}
                   class:adjacent={adjacentNodeIds.has(node.id)}
                   class:loading={pendingNodeIds.has(node.id)}
                   {@attach draggable(node)} 
                   onclick={() => onNodeClick(node)} onkeydown={(event) => onNodeKeydown(event, node)} 
                   onmouseenter={(event) => handleNodeMouseEnter(event, node)} 
                   onmouseleave={() => handleNodeMouseLeave()}
                   role="button" tabindex="0"
                   >
                    <!-- <circle r="20" fill="blue"/> -->
                    <circle r="20" fill={getNodeColor(node)}/>
                    <text dy="0.35em" text-anchor="middle" dominant-baseline="middle" font-size="10px">{node.display_name}</text> 
                </g>
            {/each}
        </g>
    </svg>
    <div class="zoom-controls">
        <button type="button" class="zoom-btn" onclick={() => adjustZoom(ZOOM_STEP)} aria-label="Aumentar zoom">+</button>
        <button type="button" class="zoom-btn" onclick={() => adjustZoom(-ZOOM_STEP)} aria-label="Diminuir zoom">−</button>
    </div>
</div>

{#if hoveredNode}
<div id="tooltip" {@attach tooltipPosition}
     onmouseenter={handleTooltipMouseEnter}
     onmouseleave={handleTooltipMouseLeave}
     role="tooltip">
    <div class="tooltip-header">
        <a
            href="https://musicbrainz.org/artist/{hoveredNode.id}"
            target="_blank"
            rel="noopener noreferrer"
            class="tooltip-artist-link"
        >
            <span>{hoveredNode.display_name}</span>
            <span class="tooltip-external-hint">MusicBrainz ↗</span>
        </a>
    </div>
    {#if onRequestPathFunction}
        <div class="tooltip-actions">
            <button 
                type="button" 
                class="tooltip-btn"
                onclick={() => { if (hoveredNode) onRequestPathFunction?.(hoveredNode.id); }}>
                Traçar caminho mais curto
            </button>
        </div>
    {/if}
    {@html getNodeTooltip(hoveredNode)}
</div>
{/if}

<style>
    .graph-svg-wrapper {
        position: relative;
        width: 100%;
        height: 100%;
    }

    .zoom-controls {
        position: absolute;
        right: 20px;
        bottom: 20px;
        z-index: 5;
        display: flex;
        flex-direction: column;
        background: var(--bg-surface-alpha);
        backdrop-filter: blur(8px);
        border: 1px solid var(--border-color);
        border-radius: 8px;
        box-shadow: 0 4px 16px rgba(0, 0, 0, 0.45);
        overflow: hidden;
    }

    .zoom-btn {
        width: 36px;
        height: 36px;
        background: transparent;
        color: var(--text-primary);
        border: none;
        font-size: 18px;
        line-height: 1;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: background-color 0.15s ease;
    }

    .zoom-btn + .zoom-btn {
        border-top: 1px solid var(--border-color);
    }

    .zoom-btn:hover {
        background-color: var(--bg-surface-hover);
    }

    #tooltip {
        --tooltip-list-max-items: 10;
        --tooltip-item-height: 1.6em;

        width: max-content;
        max-width: 340px;
        max-height: 75vh;
        overflow-y: auto;
        position: absolute;
        top: 0;
        left: 0;
        z-index: 20;
        background-color: var(--bg-surface);
        color: var(--text-primary);
        border: 1px solid var(--border-accent);
        border-radius: 8px;
        padding: 10px 12px;
        font-size: 13px;
        line-height: 1.45;
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.55);
        scrollbar-width: thin;
        scrollbar-color: var(--border-accent) transparent;
    }

    #tooltip :global(ul) {
        margin: 6px 0 10px 2px;
        padding: 2px 6px 2px 20px;
        border-left: 2px solid var(--border-accent);
        max-height: calc(var(--tooltip-item-height) * var(--tooltip-list-max-items));
        overflow-y: auto;
        scrollbar-width: thin;
        scrollbar-color: var(--border-accent) transparent;
    }

    #tooltip :global(ul:last-child) {
        margin-bottom: 0;
    }

    #tooltip :global(li) {
        padding: 1px 0;
    }

    #tooltip :global(li::marker) {
        color: var(--text-muted);
    }

    #tooltip :global(a) {
        color: var(--accent);
        text-decoration: none;
    }

    #tooltip :global(a:hover) {
        color: var(--accent-hover);
        text-decoration: underline;
    }

    .tooltip-header {
        margin-bottom: 8px;
    }

    #tooltip .tooltip-artist-link {
        display: flex;
        align-items: baseline;
        justify-content: space-between;
        gap: 12px;
        font-size: 14px;
        font-weight: 700;
        color: var(--text-primary);
        text-decoration: none;
    }

    #tooltip .tooltip-artist-link:hover {
        color: var(--accent-hover);
        text-decoration: none;
    }

    #tooltip .tooltip-external-hint {
        font-size: 11px;
        font-weight: 500;
        color: var(--text-secondary);
        flex-shrink: 0;
    }

    #tooltip .tooltip-artist-link:hover .tooltip-external-hint {
        color: var(--accent-hover);
        text-decoration: underline;
    }

    #tooltip::-webkit-scrollbar,
    #tooltip :global(ul)::-webkit-scrollbar {
        width: 5px;
    }

    #tooltip::-webkit-scrollbar-track,
    #tooltip :global(ul)::-webkit-scrollbar-track {
        background: transparent;
    }

    #tooltip::-webkit-scrollbar-thumb,
    #tooltip :global(ul)::-webkit-scrollbar-thumb {
        background-color: var(--border-accent);
        border-radius: 999px;
    }

    .tooltip-actions {
        margin-bottom: 8px;
        padding-bottom: 6px;
        border-bottom: 1px solid var(--border-color);
    }

    .tooltip-btn {
        width: 100%;
        background-color: var(--bg-surface-hover);
        color: var(--text-primary);
        border: 1px solid var(--border-accent);
        border-radius: 4px;
        padding: 5px 10px;
        font-size: 11px;
        font-weight: 600;
        cursor: pointer;
        transition: background-color 0.15s ease, color 0.15s ease;
    }

    .tooltip-btn:hover {
        background-color: var(--accent);
        color: var(--bg-base);
    }

    .edge, .node circle, .node text {
        transition: stroke 0.15s ease, stroke-width 0.15s ease, r 0.15s ease;
    }

    .node circle {
        stroke: rgba(237, 227, 242, 0.4);
        stroke-width: 1.5px;
    }

    .node text {
        fill: #ffffff;
        paint-order: stroke;
        stroke: rgba(12, 8, 16, 0.75);
        stroke-width: 2.5px;
        stroke-linejoin: round;
        pointer-events: none;
        user-select: none;
    }

    /* Highlighted Edges */
    .edge.highlighted {
        stroke: #ede3f2;
        stroke-width: 3px;
    }

    /* Hovered Node */
    .node.hovered circle {
        stroke: #ffffff;
        stroke-width: 3.5px;
        r: 23px;
    }

    .node.hovered text {
        font-weight: bold;
        font-size: 11px;
    }

    /* Adjacent Nodes */
    .node.adjacent circle {
        stroke: rgba(237, 227, 242, 0.85);
        stroke-width: 2.5px;
        stroke-dasharray: 4 2;
    }

    .node.adjacent text {
        font-weight: 600;
    }

    /* Nodes waiting for a backend expansion response */
    @keyframes pulse-ring {
        0%   { r: 20px; stroke-width: 2px; }
        50%  { r: 25px; stroke-width: 4px; }
        100% { r: 20px; stroke-width: 2px; }
    }

    .node.loading circle {
        stroke: #f59e0b;
        animation: pulse-ring 1.2s infinite ease-in-out;
    }
</style>
