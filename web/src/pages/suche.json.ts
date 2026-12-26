// Suchverzeichnis für web/src/scripts/suche.ts: [Titel, Pfad, Bereich, Stichwörter?] je Seite, in der Reihenfolge des Baus, davor die
// Sprungziele des Menüs. Fragen und Paragraphen stehen in eigenen Dateien (`suche_daten` in site/build.py), die nur bei Bedarf geladen werden.
import type { APIRoute } from 'astro';
import { getCollection, getEntry } from 'astro:content';

export const GET: APIRoute = async () => {
  const { suchziele } = (await getEntry('allgemein', 'allgemein'))!.data;
  const seiten = (await getCollection('seiten')).sort((a, b) => a.data.nr - b.data.nr);
  return new Response(JSON.stringify([...suchziele, ...seiten.map(({ data }) =>
    [data.titel, data.pfad, data.bereich, ...(data.stichworte ? [data.stichworte] : [])])]));
};
