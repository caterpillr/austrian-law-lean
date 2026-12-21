# StPO als Diagramme (21. 12. 2026)

Neue Unterseite `diagramme/stpo.html` (`site/stpo-diagramme.md`), gebaut wie die ZPO-Seite (`reviews/2026-12-17-zpo-diagramme.md`): Diagramme aus Lean, `tools/DotExport.lean`,
eingebettete SVG mit Knoten- und Übergangslisten. Lupe, Vollbild und Dunkelmodus kommen unverändert von den vorhandenen Bausteinen. Kein StPO-Modul wurde geändert.

## Diagramme

| Bild | Abgeleitet aus | Von Hand | Sätze (Auswahl) |
|---|---|---|---|
| `stpo-ablauf` | erste Phase: `Beendigung.ausgang`; Fristen: `opferFristEnde`, `einspruchFristEnde`, `anmeldefristTage`, `ausfuehrungsfristEnde`; Form: `anklageform` | alles nach der weiteren Verfolgung, Fragetexte, die 14 Tage (per `rfl` an die Funktionen gebunden) | `ablaufWeg_endet_im_ergebnis`, `_folgt_kanten`, `_antworten`, `form_kanten` |
| `stpo-zustaendigkeit` | `SachlicheZustaendigkeit.zustaendigkeit` und die drei Kriterien | Fragetexte | `zustaendigkeitWeg_besteht` (genau dann), `_offen`, `_antworten`, Endknoten erreichbar |
| `stpo-uhaft` | `Haft.pruefeUhaft` | Fragetexte | `uhaftWeg_endet_im_ergebnis`, `_folgt_kanten`, `_antworten`, Endknoten erreichbar |
| `stpo-haftfristen` | `haftfrist`, `HaftHoechstdauer.hoechstdauerMonate` | die Kette der Fortsetzungen | `haftfrist_kanten`, `hoechstdauerWeg_endet_im_ergebnis` |
| `stpo-rechtsmittel` | `anmeldefristTage`, `rechtsmittelgericht`, `oghEntscheidetUeberBerufung`, Ausführungsfristen | Anordnung | `kanten_nur_mit_frist`, `instanz_kanten`, `nbWochen_diagramm` |
| `stpo-verweise` | erzeugt: Überschriften aus `site/gesetze/StPO.json`, Textverweise aus `tools/verweisgraph.py` (`tools/stpo_verweise.py`) | Schwelle 8, ohne Ausgang Schlussbestimmungen | `kanten_genau_ab_schwelle`, `verweise_wohlgeformt` |

Je Bild außerdem: jeder Knoten ist ein Link, das Diagramm ist wohlgeformt.

## Abweichungen

* **Verweise je Hauptstück, nicht je Modul:** rund 200 Module ergäben kein lesbares Bild. Gezeichnet ab acht Paaren; die Schlussbestimmungen (§§ 514 bis 517) würden mit ihren Aufzählungen
  alles überdecken und sind als Ausgangspunkt weggelassen. Seite und Modulkopf sagen, dass ein fehlender Pfeil nichts heißt.
* **Diversion (§§ 198 ff) und Mandatsverfahren (§ 491) nicht als eigene Bäume:** Fünf Bilder zum Verfahren sollten genügen; die Diversion erscheint als Ergebnis im Ablauf.
* **Gate-Code geändert:** `verify/check_sources.sh` Schritt 19 und `verify/test_stpo_verweise.py` (neu), `tools/DotExport.lean`, `site/build.py`. Für den PR Label `negativkontrollen` prüfen.

## Prüfungen

* Neue Module einzeln gebaut mit `--wfail` (BEGRENZT_MAX=5G): Ablauf 1,0 s, Zuständigkeit 1,6 s, Haft 9 s, Rechtsmittel 0,6 s, Verweise 14 s, Daten 0,6 s.
* `tools/dot_export.sh --pruefen` OK (alle bisherigen DOT byte-gleich; SVG nur für die sechs neuen gerendert).
* `zitate.py`, `zitate_gate.py`, `hinweise.py`, `verify/kernlogik.py`, `module_erzeugen.py --pruefen`, `stpo_verweise.py --pruefen`, `test_stpo_verweise`, `test_zpo_verweise`, `test_module_erzeugen`: OK.
* Die Blockzitate der Seite stehen wörtlich in den Modulköpfen.
* Seite gebaut (`site/build.py --daten`, Astro) ohne API-Index und ohne API-Dokumentation: relative Links und Anker der Seite (ohne `docs/`) lösen auf; die 38 Deklarationen hinter den
  `docs/`-Links und die 15 Namen in Code-Schrift per Lean geprüft (vorhanden, im genannten Modul). **Nicht gelaufen:** `verify/check_links.sh`, Gate, Vollbau.
* Seite 200 KB (Hinweisgrenze 100 KB, Fehler ab 1 MB).
* **Nicht geprüft:** Ansicht im Browser (auch Dunkelmodus); die Bilder wurden als PNG angesehen. Dunkelmodus beruht auf dem vorhandenen CSS-Filter wie bei der ZPO.

## Widersprüche zwischen StPO-Modulen

Keine gefunden. Unterschiede im Umfang: `Beendigung` rechnet die Ausführungsfrist als 28 Tage ohne Verschiebung, `AusfuehrungNichtigkeitsbeschwerde` mit Verschiebung auf den Werktag (dort
durch `ausfuehrung_nie_frueher_als_beendigung` verbunden); der Modulkopf von `Beendigung` nennt die Anklage nicht modelliert, was inzwischen `AnklageErhebung` tut.
