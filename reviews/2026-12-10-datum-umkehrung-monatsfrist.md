# Semantisches Review vom 10. Dezember 2026: Umkehrung der Tageszählung und Länge der Monatsfrist (`b30c297..b925363`)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitt 3 und `PAKET.md` („Nicht-Leerheit“, „Grenzen beidseitig absichern“, „Häufige Fehler“). Gegenstand sind die zwei Commits `0dd95d0` (Datum: Umkehrung `ofTag`/`toTag` und Länge der Monatsfrist allgemein bewiesen) und `b925363` (Integration). Das Review liest nur. Es ändert keine Datei außer diesem Bericht und macht keine git- oder GitHub-Aktion.

| Commit | Inhalt |
|---|---|
| `0dd95d0` | `Grundlagen/Datum.lean` (Abschnitte „Umkehrung der Tageszählung“ und „Länge von Monats- und Jahresfristen“, Kopf), `BAO/Beschwerde.lean` (`monat_mind_vier_wochen`, `bao_frist_nie_kuerzer_als_vwgvg` ohne Voraussetzung, `monat_vier_wochen_grenze`, Befunde), `BAO/Fristen.lean` (Kommentar), `Fragen/Monatsfrist.lean` (neu, vier Fragen) |
| `b925363` | `AustrianLawLean.lean` (Import), `site/befunde.md`, `site/build.py` (`FRAGEN_GRUPPE`), `site/module.md` |

## Werkzeuge und Quellen

* **RIS (zwei Abfragen über `ris_gate.py`):** `AVG § 32` (`NOR12063019`) und `ABGB § 902` (`NOR12018626`), Fassung vom 10. 12. 2026. Das Zitat „mit Ablauf des letzten Tages dieses Monats“ in `frage_31_jaenner` steht wörtlich in § 32 Abs 2 Satz 2 AVG. § 902 Abs 2 ABGB („fällt auf denjenigen Tag … wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats“) trägt die Klemmregel von `plusMonate`, wie im Docstring von `monatsfrist_laenge` angegeben. § 108 Abs 2 und 3 BAO, § 245 Abs 1 und 3 BAO, § 33 Abs 2 AVG und § 7 Abs 4 VwGVG sind mit den Wortlautzitaten in den Köpfen von `BAO/Fristen.lean`, `BAO/Beschwerde.lean`, `AVG/Fristen.lean` und `VwGVG/Beschwerde.lean` verglichen, nicht neu abgefragt. Die Zuordnung stimmt: Abs 2 für die Rechnung, Abs 3 für die Verschiebung, § 245 Abs 3 Satz 2 BAO („Durch einen Antrag auf Fristverlängerung wird der Lauf der Beschwerdefrist gehemmt.“) für die Hemmung in Frage 3.
* **Kalender (Python `datetime`):** 31. 1. 2023 Dienstag, 28. 2. 2023 Dienstag (28 Tage), 29. 2. 2024 Donnerstag, 28. 2. 2025 Freitag (365 Tage), 1. 3. 2023 bis 1. 3. 2024 366 Tage, 15. 1. 2026 Donnerstag bis 15. 2. 2026 **Sonntag** (31 Tage), 3. 12. 2026 Donnerstag, 31. 12. 2026 Donnerstag, 3. 1. 2027 Sonntag, 4. 1. 2027 Montag, 1. 1. 2000 Samstag, 30. 1. 2023 Montag. **Alle Datums- und Wochentagsangaben im Diff stimmen.** Brute-Force-Rechnung 2000 bis 2599: Das rechnerische Ende einer Monatsfrist liegt 28 bis 31 Tage nach dem Beginn, wie `monatsfrist_laenge` sagt.
* **Schranken der Jahreszählung:** `400 * tageVorJahr (2000 + y) - 146097 * y` liegt für `y < 4000` zwischen −288 und 591, also innerhalb der bewiesenen −396 bis 699. Die Abweichung beträgt −0,72 bis +1,48 Tage. Damit stimmen die Prosa („weniger als zwei Tage“) und die Docstrings von `tageVorJahr_unten` und `tageVorJahr_oben` („mindestens … − 1“, „höchstens … + 2“, schwächer als nötig, aber richtig).
* **Lean (Testdatei `paket/tmp-review/Test.lean`, `lake env lean -M 2048`, nicht im Repo):** Die zwei Gegenbeispiele zu Fund 1 laufen mit `decide` durch (siehe dort).
* **Hygiene:** Die hinzugefügten Zeilen enthalten kein `sorry`, kein `axiom`, kein `native_decide`, kein `decide +native`, kein `#exit` und kein `debug.*`. Das frühere `decide +kernel` über 1096 Tage samt `maxRecDepth 100000` ist entfallen; die neuen `decide` rechnen nur Einzelfälle. Alle in Docstrings, Köpfen, `site/befunde.md` und `site/module.md` genannten neuen Namen gibt es genau einmal (`ofTag_toTag`, `toTag_ofTag`, `ofTag_spec`, `ofTag_gueltig`, `toTag_inj`, `toTag_plusTage`, `wochentag_plusTage`, `ofTagJahr_spec`, `monatsfrist_laenge`, `monatsfrist_grenzen`, `jahresfrist_laenge`, `jahresfrist_grenzen`, `plusMonate_mono`, `monat_mind_vier_wochen`, `monat_vier_wochen_grenze`). Auf den alten Namen `monat_mind_vier_wochen_2026_bis_2028` verweist keine Stelle mehr, außer dem historischen Review `reviews/2026-12-05-datumstyp.md`.
* **Nicht gelaufen:** `lake build`, `verify/*`, `check_links.sh` (laut Commit grün; nicht nachgeprüft).

## Was stimmt (kurz)

* **Umkehrung:** `ofTag_spec` gilt für jede Tageszahl, `ofTag_toTag` für gültige Daten ab 2000. Der Kopf sagt genau das, und die Einschränkung „vor 2000“ steht weiter unter „Prüfung der Zählung“ und „Nicht modelliert“. `ofTag_eq` entfaltet nur die Definition und ist als solcher *ausgewiesen*. `ofTagJahr` und `ofTagMonat` rechnen dasselbe wie `ofTag` (durch `rfl` in `ofTag_eq` gesichert).
* **Monats- und Jahresfrist:** `monatsfrist_laenge` beweist beide Seiten, untere und obere Grenze. Beide Grenzen werden erreicht (`monatsfrist_grenzen`), damit ist die Frist beidseitig abgesichert. Die Voraussetzungen (gültig, ab 2000) erfüllen die Beispiele, der Satz gilt also nicht leer. Gleiches gilt für `jahresfrist_laenge` und `jahresfrist_grenzen`. Die Docstrings sagen „rechnerisches Ende“.
* **Monotonie:** `plusMonate_mono` beweist „nicht früher“ (`≤`), und der Docstring sagt „nicht streng“. Das passende Gegenbeispiel `plusMonate_nicht_streng` (30. und 31. 1. 2023) stimmt. Die Richtung ist richtig.
* **BAO gegen VwGVG:** `bao_frist_nie_kuerzer_als_vwgvg` braucht keine Voraussetzung mehr. Er gilt für jeden Kalender `k`, und beide Seiten verwenden dasselbe `k`. Das ist sachlich gedeckt, denn § 108 Abs 3 BAO und § 33 Abs 2 AVG zählen wörtlich dieselben freien Tage auf. Die Annahme „ohne Hemmung“ steht im Docstring. Die Gleichheit am Rand zeigt `monat_vier_wochen_grenze`: Ab 31. 1. 2023 enden beide rechnerisch am selben Tag.
* **`site/befunde.md`** sagt „für jeden Zustelltag ab 2000“ und „rechnerisch immer 28 bis 31 Tage“, genau was bewiesen ist.

## Funde

### Klasse 1: verdrehte Ungleichungen oder Rundungsrichtung

Keine.

### Klasse 2: sachliche Widersprüche

Keine.

### Klasse 3: überzogene Behauptungen

1. **`Fragen/Monatsfrist.lean`, `frage_31_jaenner` und `frage_29_februar`: Die Obergrenze ist ohne „rechnerisch“ formuliert.**
   * **Behauptung:** `frage_31_jaenner` sagt in der Antwort: „Ein Monat ist dabei nie kürzer als 28 und nie länger als 31 Tage (`monatsfrist_laenge`).“ `frage_29_februar` sagt: „Eine Jahresfrist ist im Modell immer 365 oder 366 Tage lang (`jahresfrist_laenge`).“
   * **Lean:** `monatsfrist_laenge` und `jahresfrist_laenge` beweisen die Länge bis zum *rechnerischen* Ende (`plusMonate d 1`, `plusJahre d 1`). Danach verschiebt das Modell das Ende über freie Tage (`verschiebe`, § 33 Abs 2 AVG, § 108 Abs 3 BAO), und dann gilt die Obergrenze nicht mehr. Die Untergrenze bleibt richtig (`fristEnde_ge_rohEnde`).
   * **Gegenbeispiele im Modell** (Testdatei, `decide`):
     `monatsfristEnde kalender2026 (tagNr 2026 11 25) = tagNr 2026 11 25 + 33`: Eine Monatsfrist ab Mittwoch, 25. 11. 2026, endet am Montag, 28. 12. 2026. Dasselbe steht schon im Repo, im dritten Teil von `BAO.Saeumnis.faelligkeit_beispiele`.
     `fristEnde kalender2026 (.jahre 1) ⟨2025, 12, 24⟩ = tagNr 2025 12 24 + 369`: Eine Jahresfrist ab 24. 12. 2025 endet rechnerisch am Donnerstag, 24. 12. 2026. Dieser Tag ist frei, ebenso 25. und 26. Dezember (Feiertage) und 27. Dezember (Sonntag). Die Frist endet also erst am Montag, 28. 12. 2026.
     Wer nur die Antwort liest, etwa auf der Webseite, versteht „nie länger als 31 Tage“ als Aussage über den letzten Tag, an dem man noch einbringen kann. Der Dateikopf erklärt „rechnerisch“ zwar, aber diese zwei Sätze benutzen das Wort nicht. „Im Modell immer“ ist zudem falsch, denn das Modell rechnet selbst die 369 Tage.
   * **Vorschlag:** Den ersten Satz ändern zu „Rechnerisch ist eine Monatsfrist nie kürzer als 28 und nie länger als 31 Tage (`monatsfrist_laenge`); fällt das Ende auf einen freien Tag, kann der letzte Tag später liegen (ab 25. November 2026 erst der 28. Dezember, 33 Tage).“ Den zweiten ändern zu „Rechnerisch ist eine Jahresfrist im Modell immer 365 oder 366 Tage lang …“. Wahlweise das Beispiel mit 33 Tagen als benannten Satz `monatsfrist_verschoben_laenger` aufnehmen, als Gegenstück zu `monatsfrist_laenge`, damit die Grenze zwischen rechnerischem und verschobenem Ende im Kernel steht.

### Klasse 4: kleinere Unschärfen

2. **„Samstag, Sonntag oder Feiertag“ statt der Aufzählung des Gesetzes.**
   * **Stellen:** Kopf von `Fragen/Monatsfrist.lean` („wenn das Ende auf einen Samstag, Sonntag oder Feiertag fällt (§ 33 Abs 2 AVG, § 108 Abs 3 BAO)“), `frage_bao_nie_kuerzer` („über Samstage, Sonntage und Feiertage“), Docstring von `BAO.Beschwerde.bao_frist_nie_kuerzer_als_vwgvg` („wegen Samstag, Sonntag oder Feiertag (§ 108 Abs 3 BAO, § 33 Abs 2 AVG)“), Docstring von `Grundlagen.Datum.monatsfrist_laenge` („vor einer Verschiebung wegen Samstag, Sonntag oder Feiertag“).
   * **Gesetz:** Beide Normen sagen „Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember“. Karfreitag und 24. Dezember sind keine gesetzlichen Feiertage; das Modell trennt sie eigens (`Kalender.keineFeiertage`). PAKET.md verlangt in „Alltagswort statt Fachbegriff“ die Begriffe des Gesetzes. Für die Leserin der Fragen ist gerade der 24. Dezember ein häufiger Fall.
   * **Vorschlag:** „… auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember fällt“, in Docstrings kürzer „auf einen nach § 33 Abs 2 AVG (§ 108 Abs 3 BAO) freien Tag“.
3. **`frage_bao_nie_kuerzer`: Die Annahme „keine Hemmung“ ist enger als nötig, und es fehlt der Hinweis, in welche Richtung eine Hemmung wirkt.**
   * **Befund:** Die Antwort nennt als Annahme „keine Hemmung (etwa durch einen Antrag auf Fristverlängerung nach § 245 Abs 3 BAO)“. Die Zuordnung zu § 245 Abs 3 Satz 2 stimmt. Eine Hemmung verlängert aber nur die BAO-Frist (`hemmung_nie_verkuerzt`), und das VwGVG kennt keine Hemmung. Das „Nein“ gilt daher auch mit Hemmung. So wie die Antwort jetzt lautet, kann man meinen, eine Hemmung könnte die Reihenfolge umdrehen.
   * **Vorschlag:** Den Satz „Mit Hemmung erst recht nicht, sie verlängert nur die Frist der BAO (`hemmung_nie_verkuerzt`).“ anfügen. Besser noch: die Frage allgemein beweisen, als `∀ h, VwGVG.Beschwerde.beschwerdefristEnde k .bescheid z ≤ monatsfristEnde k z h`, mit `Nat.le_trans` aus `bao_frist_nie_kuerzer_als_vwgvg` und `hemmung_nie_verkuerzt`.
4. **`Grundlagen/Datum.lean`, `monat_existiert`: Der Docstring sagt „in genau einem“, bewiesen ist nur die Existenz.**
   * **Lean:** Der Satz lautet `∃ m, 1 ≤ m ∧ m ≤ 12 ∧ …`, nicht `∃!`. Die Eindeutigkeit folgt zwar aus `ofTagMonat_eq`, denn beide Kandidaten sind gleich `ofTagMonat j dj`, steht aber nicht in diesem Satz.
   * **Vorschlag:** „liegt in einem der Monate 1 bis 12 (eindeutig: `ofTagMonat_eq`)“ oder einen kleinen Eindeutigkeitssatz ergänzen.
5. **`Fragen/Monatsfrist.lean`, `frage_31_jaenner`: „(§ 32 Abs 2 AVG, gleich § 108 Abs 2 BAO)“ direkt nach einem wörtlichen Zitat.**
   * **Befund:** Das Zitat „mit Ablauf des letzten Tages dieses Monats“ ist wörtlich § 32 Abs 2 AVG (RIS geprüft). § 108 Abs 2 BAO lautet anders („dem für den Beginn der Frist maßgebenden Tag“, „in dem letzten Monat“, „dieses Monates“). „Gleich“ kann man so lesen, als stünde der Wortlaut auch in der BAO.
   * **Vorschlag:** „inhaltlich gleich § 108 Abs 2 BAO“.
6. **`BAO/Beschwerde.lean`, `monat_vier_wochen_grenze`, und `Grundlagen/Datum.lean`, `monatsfrist_grenzen`: Das Beispiel für 31 Tage endet an einem Sonntag.**
   * **Befund:** Der 15. 2. 2026 ist ein Sonntag. „Bei Bekanntgabe am 15. Jänner 2026 liegen 31 Tage dazwischen“ (Docstring von `monat_vier_wochen_grenze`, ohne „rechnerisch“) gilt nur für das rechnerische Ende. Die Beschwerdefrist endet tatsächlich am Montag, 16. 2. 2026, nach 32 Tagen. Das ist kein Fehler im Satz, aber ein unglückliches Randbeispiel, gerade neben Fund 1. `frage_monat_28_bis_31` verweist darauf.
   * **Vorschlag:** Ein Beispiel wählen, dessen Ende ein Werktag ist, etwa Freitag, 16. 1. 2026, bis Montag, 16. 2. 2026 (31 Tage, beide Werktage). Oder im Docstring „rechnerisch (der 15. Februar 2026 ist ein Sonntag, letzter Tag ist der 16. Februar)“ ergänzen.
7. **Folgearbeit außerhalb des Diffs: `BAO/Saeumnis.lean`, `faelligkeit_ge_28_tage`, trägt noch die Voraussetzung „sofern der Monat so lang ist“.**
   * **Befund:** Die Voraussetzung `d.toTag + 28 ≤ (plusMonate d 1).toTag` ist jetzt für jedes gültige Datum ab 2000 bewiesen (`Grundlagen.Datum.monatsfrist_laenge`). Der Docstring deutet weiter an, ein Monat könne kürzer sein. Derselbe Fall ist in `BAO/Beschwerde.lean` behoben, hier nicht.
   * **Vorschlag:** Eine Fassung `(hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr)` statt `h` (Beweis: `(monatsfrist_laenge d hd h2000).1` und `fristEnde_ge_rohEnde`). Den Docstring und den Kopf (Zeile 79) nachziehen.
8. **Folgearbeit außerhalb des Diffs: `LAG/Urlaub.lean`, Docstring von `karenz_verlaengert`: „die allgemeine Monotonie von `Datum.plusMonate` ist nicht bewiesen“.**
   * **Befund:** Neben dem neuen `plusMonate_mono` liest sich das wie eine veraltete Stelle. Der neue Satz beweist aber die Monotonie im *Beginntag* bei fester Monatszahl. `karenz_verlaengert` bräuchte die Monotonie in der *Zahl der Monate* (24 gegen 24 + Karenzmonate), und die ist weiter nicht bewiesen. Der Satz in LAG stimmt also noch, ist aber jetzt mehrdeutig.
   * **Vorschlag:** „die Monotonie von `Datum.plusMonate` in der Zahl der Monate ist nicht bewiesen (`plusMonate_mono` gilt nur im Beginntag)“. Oder den Satz `n ≤ n' → toTag (plusMonate d n) ≤ toTag (plusMonate d n')` beweisen (über `lt_of_monatsindex` und `toTag_lt` wie in `plusMonate_mono`) und `karenz_verlaengert` damit allgemein machen.

### Hinweise ohne Fundklasse

* `site/build.py`: `"Monatsfrist": 7` legt die Fragen unter „Staat und Bürger“ ab. Die thematisch nächsten Fragenseiten stehen in Gruppe 6 („Verwaltungsverfahren“, „Strafe und Verwaltung“) und 5 („Abgabenverfahren“). Gruppe 6 läge näher; die Entscheidung liegt beim Hauptagenten.
* `toTag_plusTage`, `wochentag_plusTage` („für jedes Datum“) sind als Gleichung über Tageszahlen für jedes `d` wahr. Für Daten vor 2000 ist die Tageszahl selbst aber nicht kalendarisch; das steht unter „Nicht modelliert“ und ist daher kein Fund.
* Rechtsprechung ist nicht berührt: Der Diff bringt keine neue Rechtsaussage, nur allgemeine Beweise für die schon modellierte Rechnung. Die Spannungen und die Rechtsprechung in `AVG/Fristen.lean` und `BAO/Fristen.lean` bleiben unverändert.

## Zahlen

Klasse 1: 0, Klasse 2: 0, Klasse 3: 1 (Fund 1), Klasse 4: 7 (Funde 2 bis 8, davon 7 und 8 Folgearbeit außerhalb des Diffs). Keine Kandidaten für Issues: Alle Funde sind Korrekturen an Prosa oder Code, keine offenen Rechtsfragen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `Fragen/Monatsfrist.lean`: „rechnerisch“ in `frage_31_jaenner`, `frage_monat_28_bis_31` und `frage_29_februar` ergänzt; neue Frage `frage_verschoben_laenger` (Bekanntgabe 25. 11. 2026, letzter Tag Montag 28. 12. 2026, 33 Tage, `decide`). Kopf von `Grundlagen/Datum.lean` und Docstring von `monatsfrist_laenge` sagen jetzt, dass die Frist nach der Verschiebung länger sein kann (Verweis auf `BAO.Saeumnis.faelligkeit_beispiele`). |
| 2 | Wortlaut „Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember“ im Kopf der Fragen-Datei, in `frage_bao_nie_kuerzer`, `bao_frist_nie_kuerzer_als_vwgvg` und `monatsfrist_laenge`. |
| 3 | `frage_bao_nie_kuerzer` gilt jetzt für jede Hemmung `h` (Beweis mit `Nat.le_trans` aus `bao_frist_nie_kuerzer_als_vwgvg` und `hemmung_nie_verkuerzt`); die Antwort nennt die Richtung der Hemmung. |
| 4 | Docstring von `monat_existiert`: „in einem der Monate“, Eindeutigkeit über `ofTagMonat_eq`. |
| 5 | „inhaltlich gleich § 108 Abs 2 BAO“. |
| 6 | Grenzbeispiel für 31 Tage auf Freitag 16. 1. 2026 bis Montag 16. 2. 2026 umgestellt (`monatsfrist_grenzen`, `monat_vier_wochen_grenze`, Kopf von `Grundlagen/Datum.lean`, Fragen). |
| 7 | `BAO/Saeumnis.lean`: neuer Satz `faelligkeit_mind_28_tage` ohne Voraussetzung `h` (gültiges Datum ab 2000); `faelligkeit_ge_28_tage` bleibt (keine Aufrufer brechen), Docstring verweist auf den neuen Satz, Kopf nennt ihn. |
| 8 | Neuer Satz `plusMonate_mono_monate` (Monotonie in der Zahl der Monate). `LAG/Urlaub.lean` selbst nicht geändert (dort liefen in den letzten 24 Stunden Änderungen upstream); der Hinweis geht in den PR-Text als Folgearbeit. |
| Hinweis Gruppe | `FRAGEN_GRUPPE["Monatsfrist"]` auf 6 gesetzt. |
