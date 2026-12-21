# StPO als Diagramme (21. 12. 2026)

Neue Unterseite `diagramme/stpo.html` (`site/stpo-diagramme.md`), gebaut wie die ZPO-Seite (`reviews/2026-12-17-zpo-diagramme.md`): Diagramme aus Lean, `tools/DotExport.lean`,
eingebettete SVG mit Knoten- und Übergangslisten. Lupe, Vollbild und Dunkelmodus kommen unverändert von den vorhandenen Bausteinen. Beim Bau der Bilder wurde kein StPO-Modul geändert; die
Behebung nach dem Review ändert `Beendigung` und dessen Aufrufer (unten).

## Diagramme

| Bild | Abgeleitet aus | Von Hand | Sätze (Auswahl) |
|---|---|---|---|
| `stpo-ablauf` | erste Phase: `Beendigung.ausgang`; Fristen: `opferFristEnde`, `einspruchFristEnde`, `anmeldefristTage`, `ausfuehrungsfristEnde`; Form: `anklageform` | alles nach der weiteren Verfolgung, Fragetexte, die Fristworte (per Satz an die Funktionen gebunden) | `ablaufWeg_endet_im_ergebnis`, `_folgt_kanten`, `_antworten`, `form_kanten` |
| `stpo-zustaendigkeit` | `SachlicheZustaendigkeit.zustaendigkeit` und die drei Kriterien | Fragetexte | `zustaendigkeitWeg_besteht` (genau dann), `_offen`, `_antworten`, Endknoten erreichbar |
| `stpo-uhaft` | `Haft.pruefeUhaft` | Fragetexte | `uhaftWeg_endet_im_ergebnis`, `_folgt_kanten`, `_antworten`, Endknoten erreichbar |
| `stpo-haftfristen` | `haftfrist`, `HaftHoechstdauer.hoechstdauerMonate` | die Kette der Fortsetzungen | `haftfrist_kanten`, `hoechstdauerWeg_endet_im_ergebnis` |
| `stpo-rechtsmittel` | `anmeldefristTage`, `rechtsmittelgericht`, `oghEntscheidetUeberBerufung`, Ausführungsfristen | Anordnung | `kanten_nur_mit_frist`, `instanz_kanten`, `kanten_genau`, `nbWochen_diagramm` |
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
  `docs/`-Links und die 15 Namen in Code-Schrift per Lean geprüft (vorhanden, im genannten Modul). Vollbau und `verify/check_links.sh` siehe „Gate“.
* Seite 200 KB (Hinweisgrenze 100 KB, Fehler ab 1 MB).
* **Nicht geprüft:** Ansicht im Browser (auch Dunkelmodus); die Bilder wurden als PNG angesehen. Dunkelmodus beruht auf dem vorhandenen CSS-Filter wie bei der ZPO.

## Widersprüche zwischen StPO-Modulen

Beim Bau gefunden: `Beendigung` rechnete die Ausführungsfrist der Berufung und die Anmeldefrist ohne die Verschiebung des § 84 Abs 1 Z 5, `AusfuehrungNichtigkeitsbeschwerde` mit ihr. Das war
kein Unterschied im Umfang, sondern ein Fehler; behoben (Befunde 1 und 2, `CORRECTIONS.md`). Die Brückensätze heißen jetzt `ausfuehrung_wie_beendigung` und `anmeldung_wie_beendigung`.

## Review und Behebung

Review: `reviews/2026-12-21-stpo-diagramme-review.md`. Alle 18 Befunde am Text geprüft (`tools/saetze.py`, offline; Befund 15 an den Daten); alle trugen.

| # | Behebung |
|---|---|
| 1 | `ausfuehrungsfristEnde` rechnet vier Wochen nach § 84 über `Fristberechnung84`; Kanten sagen „vier Wochen“. |
| 2 | `anmeldungRechtzeitig` verschiebt das Ende nach § 84 Abs 1 Z 5; Aufrufer (auch `VerfahrenGegenAbwesende`) nachgezogen. |
| 3 | Knoten Landesgericht (Senat) auf § 31 (`NOR40279849`). |
| 4 | Prüfknoten für den Strafantrag mit Zurückweisung/Einstellung, Strafverfügung (§ 491), sonst Hauptverhandlung. |
| 5 | Kantentext zu § 213 Abs 4 mit Zuständigkeitsbedenken, Vorlage nach § 213 Abs 6, Knoten § 215 Abs 4. |
| 6 | Kanten von der angemeldeten Berufung: „allein (oder § 285i)“ zum OLG, „neben Nichtigkeitsbeschwerde, außer § 285i“ zum OGH. |
| 7 | Knoten „nicht zulässig“ entfernt; Kantentexte „auch wegen Nichtigkeit“ und „nur Strafe und Ansprüche“, Sätze auf der Seite. |
| 8 | Fristen im Wortlaut mit Fristbeginn; die Varianten des § 195 Abs 2 auf der Seite; § 427 Abs 3 unter „Nicht modelliert“. |
| 9 | Kante „Sachverhalt geklärt und Verurteilung nahe liegend“, Schleife „sonst: weiter ermitteln“, Satz zu Wertungen und fehlender Vollständigkeit. |
| 10 | Entscheidung über die Fortführung mit beiden Ausgängen, Einstellungen keine Endknoten; Knoten „Enthaftung“; Vorbehalt § 178 Abs 2 an zwölf und vierundzwanzig Monaten. |
| 11 | `kanten_nur_mit_frist` ist eine Gleichheit je Gericht und Rechtsmittel. |
| 12 | `form_kanten` prüft die Kanten samt Beschriftung. |
| 13 | `kanten_genau`: genau die verlangten Kanten, jede einmal; § 296-Beschriftungen in `nb_und_berufung_an_ogh`. |
| 14 | Frage zu § 192 als „Absehen (einzelne von mehreren Taten, Ermessen) oder anderer Einstellungsgrund?“. |
| 15 | Seitentext: Zählung je Paragraph (§ 344: 30 der 70 Paare), unsichere Verweise fehlen (§ 438 → § 173). |
| 16 | Seitentext: besondere Zuständigkeitsbestimmungen fehlen im Bild. |
| 17 | Kopf und Docstrings von `Beendigung` berichtigt. |
| 18 | Nur teilweise: `stpo_verweise.py` nimmt `KOPF` und `ohne_fassung` aus `zpo_verweise.py`. `main`/`erzeugen`, die Kantensammlung und die beiden `…_ohne_verweis` in `site/build.py` bleiben offen. |

Proben zu 11 bis 13 (abgeänderte Diagramme, nicht im Repo): je eine fehlende, falsch gehängte und zusätzliche Kante; alle Prüfungen ergaben `false`.
Mutation der geänderten Funktionen in `Beendigung`: 6 Mutanten, 5 gültig, 5 getötet, 1 ungültig.

## Gate

Volles Gate auf 722bd093 (main 059b64de eingemergt), alle 18 Prüfungen grün, einschließlich Vollbau, `check_links.sh` und der
31 Negativkontrollen (alle abgelehnt, 1944 s). Die Bilder Ablauf und Rechtsmittel wurden nach der Behebung neu gerendert und angesehen,
die Seite selbst nicht im Browser.
