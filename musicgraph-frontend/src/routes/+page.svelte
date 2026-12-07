<script>
    import ArtistGraphManager from '$lib/components/graphs/ArtistGraphManager.svelte';
</script>

<div class="page-container">
    <h1>MusicBrainz Network Viewer</h1>
    <div class="manager-area">
        <ArtistGraphManager />
    </div>
</div>

<style>
    .page-container {
        display: flex;
        flex-direction: column;
        width: 100%;
        height: 100%;
        overflow: hidden;
        background-color: var(--bg-base);
        color: var(--text-primary);
    }

    h1 {
        margin: 0;
        padding: 10px 16px;
        flex-shrink: 0;
        font-size: 1.15rem;
        font-weight: 600;
        background-color: var(--bg-mantle);
        border-bottom: 1px solid var(--border-color);
        color: var(--text-primary);
    }

    .manager-area {
        flex: 1;
        position: relative;
        overflow: hidden;
    }
</style>
