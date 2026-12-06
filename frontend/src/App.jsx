import { useEffect, useRef, useState } from 'react';
import './App.css';

const imageFiles = import.meta.glob('./assets/*.png', {
  eager: true,
  query: '?url',
  import: 'default',
});

const imagesByName = Object.fromEntries(
  Object.entries(imageFiles).map(([path, url]) => {
    const filename = path.split('/').pop();
    const name = filename.replace(/\.[^.]+$/, '').toLowerCase();
    return [name, url];
  })
);

function usePokemonData(url, selectedName) {
  const [result, setResult] = useState({
    url: null,
    data: null,
    error: '',
  });

  useEffect(() => {
    if (!url) return;

    const controller = new AbortController();

    async function load() {
      try {
        const response = await fetch(url, { signal: controller.signal });

        if (!response.ok) {
          throw new Error('Could not load Pokémon data.');
        }

        const data = await response.json();

        if (!controller.signal.aborted) {
          setResult({ url, data, error: '' });
        }
      } catch (error) {
        if (!controller.signal.aborted) {
          setResult(previous => ({
            url,
            data: previous.data?.evolutions?.includes(selectedName)
              ? previous.data
              : null,
            error: error.message,
          }));
        }
      }
    }

    load();
    return () => controller.abort();
  }, [url, selectedName]);

  if (result.url === url) {
    return { ...result, loading: false };
  }

  const sameEvolutionLine = result.data?.evolutions?.includes(selectedName);

  return {
    data: sameEvolutionLine ? result.data : null,
    error: '',
    loading: Boolean(url),
  };
}

function PokemonModal({
  selected,
  details,
  error,
  loading,
  onSelect,
  onDismiss,
}) {
  const dialogRef = useRef(null);

  useEffect(() => {
    const dialog = dialogRef.current;
    dialog.showModal();
    return () => dialog.close();
  }, []);

  const displayedName = details?.name ?? selected;
  const imageUrl = imagesByName[displayedName.toLowerCase()];

  return (
    <dialog
      ref={dialogRef}
      className="pokemon-modal"
      aria-labelledby="pokemon-modal-title"
      aria-busy={loading}
      onCancel={event => {
        event.preventDefault();
        onDismiss();
      }}
      onClick={event => {
        if (event.target === event.currentTarget) {
          onDismiss();
        }
      }}
    >
      <div className="pokemon-modal-content">
        <button
          type="button"
          className="pokemon-modal-close"
          aria-label="Close Pokémon details"
          onClick={onDismiss}
        >
          ×
        </button>

        <header className="pokemon-modal-header">
          {imageUrl && <img src={imageUrl}/>}

          <div>
            <h2 id="pokemon-modal-title">{displayedName}</h2>

            {details && (
              <div className="type-badges">
                {details.types.map(type => (
                  <span key={type} className="type-badge" data-type={type}>
                    {type}
                  </span>
                ))}
              </div>
            )}
          </div>

          {details?.region && <p className="pokemon-modal-region">{details.region}</p>}
        </header>

        {error && <p role="alert">{error}</p>}
        {loading && !details && <p role="status">Loading details…</p>}

        {details && (
          <>
            <h3>Moves</h3>
            <ul className="pokemon-moves">
              {details.moves.map(({ name, type }) => (
                <li key={`${name}-${type}`}>
                  {name}
                  <span className="type-badge" data-type={type}>
                    {type}
                  </span>
                </li>
              ))}
            </ul>

            <h3>Evolution Line</h3>
            <ol className="pokemon-evolutions">
              {details.evolutions.map((name, index) => {
                const evolutionImage = imagesByName[name.toLowerCase()];
                const isDisplayed = name === displayedName;

                return (
                  <li key={name}>
                    {index > 0 && (
                      <span className="evolution-arrow" aria-hidden="true">&rarr;</span>
                    )}
                    <button
                      type="button"
                      className="evolution-card"
                      aria-current={isDisplayed ? 'true' : undefined}
                      onClick={() => onSelect(name)}
                    >
                      {evolutionImage && <img src={evolutionImage} alt="" />}
                      <span>{name}</span>
                    </button>
                  </li>
                );
              })}
            </ol>
          </>
        )}
      </div>
    </dialog>
  );
}

export default function App() {
  const [selected, setSelected] = useState('');
  const [search, setSearch] = useState('');
  const [selectedType, setSelectedType] = useState('');
  const {
    data: pokemon,
    error: listError,
    loading: listLoading,
  } = usePokemonData('/api/pokemon');

  const {
    data: details,
    error: detailError,
    loading: detailLoading,
  } = usePokemonData(
    selected ? `/api/pokemon/${encodeURIComponent(selected)}` : null,
    selected
  );

  const availableTypes = [...new Set(pokemon?.flatMap(({ types }) => types ?? []))].sort();
  const searchTerm = search.trim().toLowerCase();
  const matchingPokemon = pokemon?.filter(({ name, types }) =>
    name.toLowerCase().includes(searchTerm) &&
    (!selectedType || types?.includes(selectedType))
  );

  return (
    <main className="explorer">
      <h1>Pokémon Explorer</h1>

      {selected && (
        <PokemonModal
          selected={selected}
          details={details}
          error={detailError}
          loading={detailLoading}
          onSelect={setSelected}
          onDismiss={() => setSelected('')}
        />
      )}

      {listError && <p role="alert">{listError}</p>}
      {listLoading && <p role="status">Loading Pokémon…</p>}
      {pokemon?.length === 0 && <p>No Pokémon found.</p>}

      {pokemon?.length > 0 && (
        <div className="pokemon-filters">
          <label>
            Search by Pokémon name
            <input
              type="search"
              value={search}
              onChange={event => setSearch(event.target.value)}
            />
          </label>
          <label>
            Pokémon type
            <select
              value={selectedType}
              onChange={event => setSelectedType(event.target.value)}
            >
              <option value="">All types</option>
              {availableTypes.map(type => (
                <option key={type} value={type}>{type}</option>
              ))}
            </select>
          </label>
        </div>
      )}

      {pokemon?.length > 0 && matchingPokemon.length === 0 && (
        <p role="status">No Pokémon match your search and filters.</p>
      )}

      <ul className="pokemon-grid">
        {matchingPokemon?.map(({ name, types }) => {
          const imageUrl = imagesByName[name.toLowerCase()];

          return (
            <li key={name}>
              <button
                type="button"
                className="pokemon-card"
                onClick={() => setSelected(name)}
              >
                <span className="pokemon-art">
                  {imageUrl && <img src={imageUrl}/>}
                </span>

                <strong>{name}</strong>

                <span className="type-badges">
                  {(types ?? []).map(type => (
                    <span key={type} className="type-badge" data-type={type}>
                      {type}
                    </span>
                  ))}
                </span>
              </button>
            </li>
          );
        })}
      </ul>
    </main>
  );
}
