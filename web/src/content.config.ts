// Schnittstelle zwischen Python und Astro: die Dateien, die `site/build.py --daten .daten` schreibt.
// Weicht eine Datei vom Schema ab, bricht der Bau ab (konzepte/astro-umstieg.md, Abschnitt 3b).
import { defineCollection } from 'astro:content';
import { file, glob } from 'astro/loaders';
import { z } from 'astro/zod';

// Register aller Seiten in der Reihenfolge des Baus. Seiten der Art „text“ bringen ihr HTML-Fragment mit (Markdown, Lean-Code und
// Links auf die API löst Python auf); die übrigen baut eine eigene Route aus eigenen Daten (U3).
const seiten = defineCollection({
  loader: file('.daten/seiten.json'),
  schema: z.object({
    nr: z.number().int().nonnegative(),  // Reihenfolge des Baus (Suche zeigt Treffer in dieser Reihenfolge)
    pfad: z.string().regex(/^[a-z0-9][a-z0-9/_-]*\.html$/),
    titel: z.string().min(1),
    aktuell: z.string(),   // die Hauptseite im Menü
    bereich: z.string(),   // steht in der Suche neben dem Titel (Gruppe im Menü oder Name der Hauptseite)
    stichworte: z.string().optional(),   // weitere Wörter für die Suche (site/suche.json, Name im Menü)
    art: z.enum(['text', 'gesetz-1', 'gesetz-2', 'gesetze-sachgebiet', 'steuern', 'grundrechte']),
    body: z.string().optional(),
    // Text mit Einschüben: HTML-Teile, dazwischen Tabellen, Karten und Blöcke aus Daten (`einschub_teile` in site/build.py)
    teile: z.array(z.union([
      z.object({ html: z.string() }),
      z.object({ tabelle: z.object({
        klasse: z.string(), labels: z.boolean(), sortierbar: z.boolean().optional(),
        spalten: z.array(z.object({ titel: z.string(), filter: z.string().nullable(), html: z.string().optional() })),
        zeilen: z.array(z.object({ id: z.string().optional(), wahl: z.string().optional(), zellen: z.array(z.string()) })),
      }) }),
      z.object({ karten: z.object({ klasse: z.string().optional(),
                                    eintraege: z.array(z.object({ href: z.string(), titel: z.string(), kurz: z.string() })) }) }),
      // gesetze.html: die ersten `top` Zeilen der Liste aller Gesetze
      z.object({ gesetzeUebersicht: z.object({}) }),
      // karte.html: die Umfangskarte, ihre Daten als eigene Datei der Seite (nachgeladen)
      z.object({ umfangKarte: z.object({ daten: z.string() }) }),
      // steuern.html: Zählung der Liste
      z.object({ steuernKennzahl: z.object({ alle: z.number().int(), abgeschafft: z.number().int(), land: z.number().int(),
                                             bund: z.number().int(), modelliert: z.number().int() }) }),
    ])).optional(),
  }).refine((s) => (s.art === 'text') === ((s.body === undefined) !== (s.teile === undefined)),
            'body oder teile genau bei Seiten der Art „text“'),
});

// Seiten „Gesetze“ (tools/gesetze_seite.py): je Gesetz die Gliederung und die Seiten seiner Einheiten mit allen Paragraphen.
const anteil = { x: z.number().int().nonnegative(), n: z.number().int().nonnegative() };
const pfad = z.string().regex(/^gesetze\/[a-z0-9-]+(\/[a-z0-9-]+)?\.html$/);
// Zelle „Lean-Module“: Links auf die Module, dazu je Art (Fälle, Fragen, Prüfungen, Befunde) die Seiten, die den Paragraphen zitieren
const module = z.object({
  links: z.array(z.object({ name: z.string(), href: z.string() })),
  weitere: z.array(z.object({ bez: z.string(), eintraege: z.array(z.object({ href: z.string(), titel: z.string() })).min(1) })),
});
// Zustand eines Paragraphen (tools/gesetze_seite.py, `status_von`): formalisiert und erfasst (beide grün), erfasst nicht formalisiert (nf),
// unklar (kein Hash; kuenftig: mit angekündigter künftiger Fassung), nicht erfasst
const status = z.enum(['formal', 'ja', 'nf', 'unklar', 'kuenftig', 'nein']);
// Hinweis zu einer aufgehobenen oder überholten Bestimmung: Text aus `stand/` (RIS-Vermerk, Ende der Fassung) und, wo `stand/` es sicher sagt,
// der Link auf die Zeile des Nachfolgers in der geltenden Fassung
const hinweis = z.object({ text: z.string().nullable(), ersetzt: z.object({ href: z.string(), bez: z.string() }).nullable() });
// Zeilen der Tabelle aller Bestimmungen (einer Einheit oder, bei einem kleinen Gesetz, des ganzen Gesetzes): vor jeder Untereinheit eine Zeile mit Namen und Anteil
const reihen = z.array(z.discriminatedUnion('art', [
  z.object({ art: z.literal('gruppe'), id: z.string(), tiefe: z.number().int(), name: z.string(), ...anteil }),
  z.object({ art: z.literal('zeile'), nr: z.string(), ris: z.url(), ueberschrift: z.string(), status, id: z.string().nullable(), hinweis: hinweis.nullable(),
             module: module.nullable() }),
]));
const gesetze = defineCollection({
  loader: glob({ pattern: '*.json', base: '.daten/gesetze' }),
  schema: z.object({
    pfad, kurz: z.string(), titel: z.string(), gesetzesnummer: z.string(), fassung: z.string(), ris: z.url(), ...anteil,
    // nur Landesgesetze: Bundesland und die Seite seines Landesrechts (Brotkrume)
    land: z.string().optional(), oben: z.object({ href: z.string(), name: z.string() }).optional(),
    gliederung: z.array(z.discriminatedUnion('art', [
      z.object({ art: z.literal('gl'), tiefe: z.number().int().nonnegative(), name: z.string(), href: z.string().nullable(), ...anteil }),
      z.object({ art: z.literal('teile'), tiefe: z.number().int().nonnegative(), teile: z.array(z.object({ bez: z.string(), href: z.string(), ...anteil })) }),
      z.object({ art: z.literal('kopf'), href: z.string(), ...anteil }),
    ])),
    ausserhalb: z.array(z.object({ ris: z.url(), bez: z.string(), status, hinweis: z.string(), zusatz: hinweis.nullable(), module })),
    einheiten: z.array(z.object({
      pfad, titel: z.string(), ...anteil, reihen,
    })),
    // nur bei einem kleinen Gesetz ohne Unterseiten: die Tabelle aller Bestimmungen statt der Gliederung
    tabelle: reihen.optional(),
  }),
});

// Einstieg auf gesetze.html (früher gesetze/alle.html): Übersicht der Sachgebiete (RIS-Index) und Gruppen kleiner Gesetze.
const gesetzZeile = z.object({
  kurz: z.string(), titel: z.string(), kreis: z.string(), href: z.string(), ris: z.boolean(), risHref: z.url(),
  index: z.string(), ...anteil,
});
const gesetzeAlle = defineCollection({
  loader: file('.daten/gesetze-alle.json', { parser: (text) => [{ id: 'alle', ...JSON.parse(text) }] }),
  schema: z.object({
    ausserhalb: z.number().int().nonnegative(),
    anzahl: z.number().int().positive(),   // Zahl der Gesetze in den Sachgebieten
    // Gruppen kleiner Gesetze (tools/gesetzesgruppen.py, `uebersicht`): je Gruppe eine Zeile mit Link auf ihre Seite
    // `formal`: Schema und Instanzen in Lean (tools/gruppen_formal.py); `modell_*`: Einträge mit Dokumenten im Modell (stand/ oder Instanzen),
    // `zusatz_*`: davon die, die nicht einzeln in der Liste aller Gesetze stehen (kommen zu deren Summen dazu)
    gruppen: z.array(z.object({ id: z.string(), name: z.string(), href: z.string(), n: z.number().int().positive(),
                                einheit: z.string(), dokumente: z.number().int().positive(), formal: z.boolean(),
                                modell_n: z.number().int().nonnegative(), modell_x: z.number().int().nonnegative(),
                                modell_dokumente: z.number().int().nonnegative(), zusatz_n: z.number().int().nonnegative(),
                                zusatz_x: z.number().int().nonnegative(), zusatz_dokumente: z.number().int().nonnegative() })),
    systematik: z.object({ quelle: z.string().url(), abgerufen: z.string() }),   // Herkunft der Bezeichnungen: Index des Bundesrechts im RIS
    sachgebiete: z.array(z.object({
      id: z.string(), pfad: z.string().regex(/^gesetze\/sachgebiet\/[a-z0-9-]+\.html$/),
      code: z.string(), name: z.string(), anzahl: z.number().int().positive(), ...anteil,
    })),
  }),
});

// Seiten gesetze/sachgebiet/<id>.html (tools/gesetze_seite.py): je Sachgebiet der Bundesrechts-Systematik (1x–9x) plus je Bundesland `landesrecht-<land>` und `ohne-zuordnung`.
const sachgebiete = defineCollection({
  loader: glob({ pattern: '*.json', base: '.daten/sachgebiete' }),
  schema: z.object({
    id: z.string(),
    pfad: z.string().regex(/^gesetze\/sachgebiet\/[a-z0-9-]+\.html$/),
    code: z.string(),
    name: z.string(),
    anzahl: z.number().int().positive(),
    ...anteil,
    systematik: z.object({ quelle: z.string().url(), abgerufen: z.string() }),
    gruppen: z.array(z.object({
      code: z.string(),
      name: z.string(),
      titel: z.string(),
      anzahl: z.number().int().positive(),
      ...anteil,
      zeilen: z.array(gesetzZeile).min(1),
    })).min(1),
  }),
});

// Titel, Rechtsstand und Menü (`MENUE` in site/build.py, Entscheidung 8.5).
const allgemein = defineCollection({
  loader: file('.daten/allgemein.json', { parser: (text) => [{ id: 'allgemein', ...JSON.parse(text) }] }),
  schema: z.object({
    format: z.literal(1),
    titel: z.string(),
    repo: z.url(),
    rechtsstand: z.string(),
    veroeffentlicht: z.object({ tag: z.string(), commit: z.string().regex(/^[0-9a-f]{40}$/) }),   // Fußzeile: Tag des Baus und Commit
    menue: z.array(z.object({
      titel: z.string(),
      // Abschnitte mit Zwischentitel (leer: ohne)
      abschnitte: z.array(z.object({ titel: z.string(),
      // `unter`: optionales Untermenü (dritte Ebene), im Kopf seitlich aufklappend; `trenner`: Strich nach dem Eintrag
      eintraege: z.array(z.object({ ziel: z.string(), name: z.string(),
                                    unter: z.array(z.object({ ziel: z.string(), name: z.string(),
                                                              trenner: z.boolean().optional() })).optional() })) })),
    })),
    // Ziele aus dem Menü für die Suche, die Astro selbst baut (Gruppen gleichartiger Verordnungen): Titel, Ziel, Gruppe, Stichwörter
    suchziele: z.array(z.tuple([z.string(), z.string(), z.string(), z.string()])),
  }),
});

// Seiten steuern/<gruppe>.html (`steuern_daten` in site/build.py). Felder mit `Html` am Ende des Kommentars sind maskiertes HTML aus
// Python mit Links auf Dokumentnummern des RIS; alles andere ist reiner Text.
const steuern = defineCollection({
  loader: glob({ pattern: '*.json', base: '.daten/steuern' }),
  schema: z.object({
    pfad: z.string().regex(/^steuern\/[a-z0-9-]+\.html$/), gruppe: z.string(),
    n: z.number().int().positive(), modelliert: z.number().int().nonnegative(),
    abschnitte: z.array(z.object({
      anker: z.string().nullable(), kopf: z.string().nullable(),
      zeilen: z.array(z.object({
        name: z.string(), volksmund: z.array(z.string()),
        belege: z.string().nullable(),    // Html
        anmerkung: z.string().nullable(), // Html
        quelle: z.string(),               // Html
        grundlage: z.array(z.object({ href: z.url(), text: z.string() })),
        satz: z.object({ kurz: z.string(), rest: z.string().nullable() }).nullable(),  // Html
        erhebung: z.string().nullable(),  // Html
        module: z.array(z.object({ name: z.string(), href: z.string() })),
        satzname: z.object({ name: z.string(), href: z.string().nullable() }).nullable(),
      })).min(1),
    })).min(1),
  }),
});

// Seiten grundrechte/<katalog>.html (`grundrechte_daten` in site/build.py, tools/grundrechte_karte.py). Einleitung und Zellen sind
// HTML aus Python mit aufgelösten, relativen Links (die Seite liegt unter demselben Pfad wie im Bau mit Python).
const nachbar = z.object({ titel: z.string(), pfad: z.string() }).nullable();
const grundrechte = defineCollection({
  loader: glob({ pattern: '*.json', base: '.daten/grundrechte' }),
  schema: z.object({
    pfad: z.string().regex(/^grundrechte\/[a-z0-9-]+\.html$/), titel: z.string(), einleitung: z.string(),
    spalten: z.array(z.object({ titel: z.string(), filter: z.string().nullable() })).length(6),
    zeilen: z.array(z.object({ id: z.string(), wahl: z.string(), zellen: z.array(z.string()).length(6) })),
    vor: nachbar, nach: nachbar,
  }),
});

// Seiten gesetze/gruppen/<id>.html (tools/gesetzesgruppen.py, Regeln in site/gesetzesgruppen.json): gleichartige kleine Gesetze
// und Verordnungen je Gruppe in einer Tabelle, bei räumlichem Bezug mit Karte (Geodaten: site/gruppen-geo.json, Statistik Austria).
// Ein Ort aus dem Titel. `art`: wie er zugeordnet wurde (heutige Gemeinde, im Titel anders geschriebene Gemeinde, umbenannte oder
// früher eigene Gemeinde, Kurzform, Ortschaft); `hinweis` begründet jede Zuordnung, die keine heutige Gemeinde mit diesem Namen ist.
const ortZ = z.object({ name: z.string().nullable(), gemeinde: z.string().nullable(), land: z.string().nullable(),
                        x: z.number().nullable(), y: z.number().nullable(),
                        art: z.enum(['gemeinde', 'schreibung', 'umbenannt', 'frueher', 'kurzform', 'ortschaft']).nullable(),
                        hinweis: z.string().nullable(), seite: z.string().nullable(),  // `seite`: Unterseite unter „Abweichungen im RIS“
                        stufe: z.enum(['markt', 'stadt']).optional() });  // nur bei den Markt- und Stadterhebungen: Stufe der Verleihung
const grafikZeilen = z.array(z.number().int().nonnegative());
const grafikOhne = z.array(z.object({ zeile: z.number().int().nonnegative(), grund: z.string() }));
const grafik = z.object({
  art: z.enum(['raster', 'leiste', 'balken']), titel: z.string(), was: z.string(), text: z.array(z.string()),
  raster: z.object({
    spalten: z.array(z.string()).length(12), monate: z.array(z.string()).length(12), ohne: grafikOhne,
    zeilen: z.array(z.object({ label: z.string(), zellen: z.array(z.object({
      n: z.number().int().nonnegative(), zeilen: grafikZeilen, status: z.enum(['da', 'luecke', 'aussen']) })).length(12) })),
  }).nullable(),
  leiste: z.object({
    ohne: grafikOhne, punkte: z.array(z.object({ label: z.string(), n: z.number().int().nonnegative(), zeilen: grafikZeilen })),
  }).nullable(),
  tafeln: z.array(z.object({
    titel: z.string(), hinweis: z.string(), ohne: grafikOhne,
    eintraege: z.array(z.object({ label: z.string(), n: z.number().int().positive(), zeilen: grafikZeilen })),
  })),
});
const gruppen = defineCollection({
  loader: glob({ pattern: '*.json', base: '.daten/gruppen' }),
  schema: z.object({
    id: z.string(), pfad: z.string().regex(/^gesetze\/gruppen\/[a-z0-9-]+\.html$/), name: z.string(),
    stand: z.string(),  // Stand von site/umfang.json (Zahl der Dokumente im RIS)
    einheit: z.tuple([z.string(), z.string()]), beschreibung: z.string(), regel: z.string(),
    n: z.number().int().positive(), dokumente: z.number().int().positive(), im_modell: z.number().int().nonnegative(),
    dokumente_modell: z.number().int().nonnegative(),  // Dokumente im Modell, gezählt wie auf der Umfangskarte (stand/ und Instanzen)
    formal: z.boolean(), datei: z.string().nullable(),  // formal erfasst (Schema und Instanzen in Lean): die Datei mit den Instanzen
    kreise: z.array(z.string()), rechtsgrundlagen: z.array(z.object({ titel: z.string(), href: z.url() })),
    art: z.enum(['notare', 'gemeinden', 'strassen', 'section-control', 'markt-stadt']).nullable(),
    spalte_art: z.string().nullable(),  // Kopf der Spalte „art“ in der Tabelle (z. B. „Art“, „Straße“)
    grafik: grafik.nullable(),  // Raster, Leiste oder Balken aus den Titeln (tools/gesetzesgruppen.py, `grafik`)
    zeilen: z.array(z.object({
      titel: z.string(), href: z.url(), kreis: z.string(), typ: z.string(), nr: z.string(), dokumente: z.number().int().positive(),
      gekuerzt: z.boolean(), modell: z.boolean(), x: z.number().int().nonnegative(), gruppe: z.boolean(),
      art: z.string().nullable(), orte: z.array(ortZ),
    })).min(1),
    nicht_zugeordnet: z.array(z.object({ zeile: z.number().int().nonnegative(), ort: z.string().nullable(), grund: z.string() })),
    karte: z.object({
      breite: z.number(), hoehe: z.number(), stufen: z.array(z.string()),
      laender: z.array(z.object({ name: z.string(), d: z.string(), mitte: z.tuple([z.number(), z.number()]),
                                  n: z.number().int(), stufe: z.number().int(), zeilen: z.array(z.number().int()) })),
      orte: z.array(z.object({ name: z.string(), land: z.string(), x: z.number(), y: z.number(), n: z.number().int(),
                               ort: z.boolean(),  // true: früher eigene Gemeinde oder Ortschaft, keine heutige Gemeinde (hohler Punkt)
                               gemeinde: z.string().nullable(), zeilen: z.array(z.number().int()),
                               stufe: z.enum(['markt', 'stadt']).optional() })),  // nur bei den Markt- und Stadterhebungen: die höhere Stufe der Gemeinde
      quelle: z.string(), lizenz: z.string(), lizenz_url: z.url(), meta_url: z.url(),
    }).nullable(),
  }),
});

export const collections = { seiten, allgemein, gesetze, gesetzeAlle, sachgebiete, steuern, grundrechte, gruppen };
