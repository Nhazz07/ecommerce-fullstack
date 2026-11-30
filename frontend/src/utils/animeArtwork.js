const CACHE_KEY = "anteiku_series_art_v1";

function readCache() {
  try {
    return JSON.parse(localStorage.getItem(CACHE_KEY)) || {};
  } catch {
    return {};
  }
}

function writeCache(map) {
  try {
    localStorage.setItem(CACHE_KEY, JSON.stringify(map));
  } catch {
    // ignore storage quota errors
  }
}

/**
 * Fetches official widescreen anime banners / posters from AniList's public GraphQL API
 * in a single batched request, with localStorage caching.
 */
export async function fetchAnimeSeriesArtwork(seriesNames) {
  const uniqueNames = [...new Set((seriesNames || []).filter(Boolean))];
  const cache = readCache();
  const missing = uniqueNames.filter((name) => !cache[name]);

  if (missing.length === 0) {
    return cache;
  }

  const fields = missing
    .map((name, idx) => {
      const escaped = JSON.stringify(name);
      return `s${idx}: Media(search: ${escaped}, type: ANIME, sort: POPULARITY_DESC) { bannerImage coverImage { extraLarge large } }`;
    })
    .join("\n");

  const query = `query { ${fields} }`;

  try {
    const response = await fetch("https://graphql.anilist.co", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Accept: "application/json",
      },
      body: JSON.stringify({ query }),
    });

    if (!response.ok) return cache;
    const json = await response.json();
    const data = json?.data || {};
    const updated = { ...cache };

    missing.forEach((name, idx) => {
      const media = data[`s${idx}`];
      const url = media?.bannerImage || media?.coverImage?.extraLarge || media?.coverImage?.large;
      if (url) {
        updated[name] = url;
      }
    });

    writeCache(updated);
    return updated;
  } catch {
    return cache;
  }
}
