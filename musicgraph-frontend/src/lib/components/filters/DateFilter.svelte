<script lang="ts">
    interface Props {
        cutoffYear?: number;
        hideUndated?: boolean;
        minYear?: number;
        maxYear?: number;
    }

    let {
        cutoffYear = $bindable(new Date().getFullYear()),
        hideUndated = $bindable(false),
        minYear = 1900,
        maxYear = new Date().getFullYear()
    }: Props = $props();

    let effectiveMinYear = $derived(Math.min(minYear, maxYear));

    $effect(() => {
        if (cutoffYear < effectiveMinYear) {
            cutoffYear = effectiveMinYear;
        }
    });
</script>

<div class="date-filter-container">
    <div class="header">
        <span class="title">Filtro temporal</span>
        <span class="current-year">{cutoffYear}</span>
    </div>

    <div class="slider-row">
        <span class="range-bound">{effectiveMinYear}</span>
        <input 
            type="range" 
            min={effectiveMinYear} 
            max={maxYear} 
            step="1"
            bind:value={cutoffYear}
            class="year-slider"
            aria-label="Ano de corte dos relacionamentos"
        />
        <span class="range-bound">{maxYear}</span>
    </div>

    <div class="checkbox-row">
        <label class="checkbox-label">
            <input type="checkbox" bind:checked={hideUndated} />
            <span>Ocultar arestas sem data</span>
        </label>
        {#if cutoffYear !== maxYear || hideUndated}
            <button 
                type="button" 
                class="reset-btn" 
                onclick={() => { cutoffYear = maxYear; hideUndated = false; }}>
                Resetar
            </button>
        {/if}
    </div>
</div>

<style>
    .date-filter-container {
        display: flex;
        flex-direction: column;
        gap: 10px;
        padding: 12px 14px;
        font-family: inherit;
        user-select: none;
    }

    .header {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .title {
        font-size: 14px;
        font-weight: 700;
        color: #000;
    }

    .current-year {
        font-size: 13px;
        font-weight: 700;
        background: #000;
        color: #feffc0;
        padding: 2px 8px;
        border-radius: 4px;
    }

    .slider-row {
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .range-bound {
        font-size: 11px;
        font-weight: 600;
        color: #333;
    }

    .year-slider {
        flex: 1;
        cursor: pointer;
        accent-color: #000;
    }

    .checkbox-row {
        display: flex;
        align-items: center;
        justify-content: space-between;
        font-size: 12px;
    }

    .checkbox-label {
        display: flex;
        align-items: center;
        gap: 6px;
        cursor: pointer;
        color: #111;
    }

    .checkbox-label input {
        cursor: pointer;
        accent-color: #000;
    }

    .reset-btn {
        background: none;
        border: 1px solid #666;
        border-radius: 4px;
        font-size: 11px;
        padding: 2px 6px;
        cursor: pointer;
        color: #222;
        transition: background-color 0.15s ease;
    }

    .reset-btn:hover {
        background-color: rgba(0, 0, 0, 0.08);
    }
</style>
