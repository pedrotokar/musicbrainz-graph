import type { GenericAPIResponse, PathAPIResponse, SearchResult } from '$lib/types';
export const URL_API = import.meta.env.VITE_API_URL ?? "http://127.0.0.1:8000";

export async function performArtistSearch(query: string, controller: AbortController): Promise<SearchResult[]> {
    const params = new URLSearchParams({ q: query });
    const response = await fetch(`${URL_API}/artist/search?${params.toString()}`, { signal: controller.signal });
    if (!response.ok) {
        throw new Error(`HTTP error! status: ${response.status}`);
    }
    const rawSearchData = await response.json() as SearchResult[];
    console.log(rawSearchData);
    return rawSearchData;
}

export async function getArtistAdjacentNodes(artistId: string): Promise<GenericAPIResponse> {
    const response = await fetch(`${URL_API}/artist/${artistId}/adjacent`);
    const rawGraphData = await response.json() as GenericAPIResponse;
    console.log(rawGraphData);
    return rawGraphData;
}


export async function getArtistShortestPath(sourceArtistId: string, targetArtistId: string): Promise<PathAPIResponse> {
    const response = await fetch(`${URL_API}/artist/${sourceArtistId}/shortest/${targetArtistId}`);
    if (!response.ok) {
        let errorDetail = `HTTP error! status: ${response.status}`;
        try {
            const errorBody = await response.json();
            if (errorBody && errorBody.detail) {
                errorDetail = errorBody.detail;
            }
        } catch {
            // ignore JSON parse error
        }
        throw new Error(errorDetail);
    }
    const rawGraphData = await response.json() as PathAPIResponse;
    return rawGraphData;
}
//    return normalizeGraph(rawGraphData);

// function normalizeGraph(rawGraphData: any) {
//     const nodeMap = new Map(rawGraphData["nodes"].map(n => [n.id, n]));

//     for(const node of rawGraphData["nodes"]){
//         nodeMap.set(node["id"], node);
//     }

//     for(const edge of rawGraphData["edges"]){
//         const sourceNode = nodeMap.get(edge["source"]);
//         const targetNode = nodeMap.get(edge["target"]);
//         if (!sourceNode || !targetNode){
//             console.warn(`API returned edge from ${edge["source"]} to ${edge["target"]} but one of them weren't in returned nodes (${sourceNode} | ${targetNode})`);
//             continue;
//         }
//         edge["source"] = nodeMap.get(edge["source"]);
//         edge["target"] = nodeMap.get(edge["target"]);
//     }

//     return rawGraphData;
// }
