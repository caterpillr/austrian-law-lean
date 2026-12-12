# Semantisches Review vom 12. Dezember 2026 (zweiter Reviewer): Wohnsitzabgaben, Stufen, Monotonie, Vorarlberger Deckel, Anpassungsverordnungen

Reviewer: ein weiteres KI-Modell, unabhängig vom Autor und vom Reviewer der Datei `reviews/2026-12-11-zweitwohnsitz-staffel-grenzen.md`
(dieses Review wurde erst nach dem eigenen Urteil gelesen). Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3.

## Gegenstand

* `AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean` (Kopf, Zitate, Annahme 9, Abschnitt „Vertiefung“, Pflichtfelder `Wohnung.neubau` und `Wohnung.kat`).
* `AustrianLawLean/Fragen/Landesabgaben1.lean` (`frage_vorarlberg_150`, `frage_tirol_mindestbetrag`, `frage_salzburg_fuenf_prozent`).
* Die Zeile „Zweitwohnsitzabgaben: Anpassungsverordnungen nachgerechnet“ in `site/befunde.md`, die Zeile des Moduls in `site/module.md`, der Eintrag `LTI40053571` in `stand.json`.

## Prüfumfang

* RIS (4 Abrufe über das Gate): TFLAG § 4 (`LTI40048099`), ZWAG Salzburg § 13 (`LSB40026221`) und § 7 (`LSB40026215`), K-ZWAG § 7 in der Fassung vom 17. 12. 2013 (`LKT40004694`).
  Wörtlich im RIS: alle Zitate aus TFLAG § 4 Abs 3 und 4 (einschließlich der Schreibweise „m 2“), ZWAG § 7 Abs 4 und § 13 Abs 4, K-ZWAG § 7 Abs 2 lit a bis d, Abs 3 Satz 2 und
  Anmerkung (in der Fassung vom 17. 12. 2013 gleicher Wortlaut des Abs 3, wie im Kopf behauptet). Alle Tabellenwerte `tirolMin`, `tirolMaxGrund`, `sbgGrund`, `ktnGrund`
  stimmen mit dem Gesetzestext; die Neubauspalte des Gesetzes ist genau das Doppelte (ZWAG § 13 Abs 2).
  **Nicht von mir abgerufen** (Abruflimit; nur der Vorgänger-Review hat sie gelesen): Verordnung LGBl. Nr. 85/2025 § 1 (`LTI40053571`), die Salzburger Verordnungen,
  ZAG Vorarlberg § 5, K-ZWAG 2027 § 8.
* Lean: Nichtleerheit der Eindeutigkeitssätze, Gleichheit `stufe ktnGrenzen` mit den Zeilen für n < 400, Rundung der Kärntner Funktion an den Grenzen in einer Testdatei
  mit `decide` bestätigt (Datei gelöscht). `python3 verify/kernlogik.py`: 0 harte Verstöße, Bestand 1476 gleich der Datei `verify/bool_defaults.json`, der Eintrag der Datei ist weg.
* Handrechnung: alle Rundungen und Grenzen (Tirol 280 mal 1,102 = 308,56 usw.; Kärnten 55 mal 1,179 = 64,845; Vorarlberg 149 und 151 m²; Salzburg 1.050 mal 1,05 = 1.102,50 und 2.730 mal 1,05 = 2.866,50).

## Gesamturteil

Die Sätze beweisen, was ihre Docstrings sagen: Keine Ungleichung ist verdreht (`rahmen_monoton`: „nie niedriger“ = `≤` auf Mindest- und Höchstbetrag;
`innerhalb_bleibt_ausser_tirol`: Min 0 und monotones Max; `tirol_stufen`/`sbg_stufen`/`ktn_stufen`: „bis X“ als `n ≤ X`, „von mehr als X“ als `X < n`, Grenzen beidseitig
abgesichert). Die Rundungsfunktionen runden wie dokumentiert (`anpassenEuro`: ab 50 Cent auf; `anpassenZehnCentKtn`: Rest genau 5 Cent ab, darüber auf, mit der Lesart in Annahme 9 gekennzeichnet).
Die Änderung an `Wohnung.neubau` und `Wohnung.kat` ist verhaltensgleich: Alle Verwender (`Fragen/Landesabgaben1.lean`, `Faelle/Landesabgaben1.lean`, die neuen Sätze) schreiben
den Konstruktor positionell mit allen fünf Feldern; kein anderes Modul baut eine `Wohnung`. Die Eintragszeile in `verify/bool_defaults.json` ist zu Recht gesenkt.
Die Funde sind Prosa- und Hygienepunkte.

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 6.**

## Klasse 3: Überzogene Behauptungen

**1. Die Zeile in `site/befunde.md` stellt die Nachrechnung als Tatsache dar; die Lesart und die ungelesene Neubauspalte 2025 fehlen**
(`site/befunde.md`, Zeile „Zweitwohnsitzabgaben: Anpassungsverordnungen nachgerechnet“; Quelle der Aussagen: `AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`, Annahme (9),
`sbg_vo_fuenf_prozent`, `sbg_neubau_rundung`)

* *Behauptung:* „Die sieben Tiroler Höchstbeträge ab 2026 sind die Beträge des Gesetzes mal 1,102 …; die Salzburger Beträge ab 2027 sind die ab 2025 mal 1,05 … (auf vier
  Kommastellen der einzige passende Faktor), wobei die Spalte der Neubauwohnungen für sich gerundet ist …“
* *Tatsächlich bewiesen:* Mit einem Faktor je Verordnung lässt sich jede Betragsliste nachrechnen und der Faktor ist in der genannten Auflösung eindeutig. Dass die Verordnung
  so entstanden ist, ist die **Lesart** in Annahme (9) („ein Faktor je Verordnung, Indexwerte nicht gelesen, Faktor steht in keiner Verordnung“); der Kopf des Moduls sagt das
  ausdrücklich, die Befunde-Zeile nicht (AGENTS.md 3.3: „Befund … unter zusätzlichen Annahmen … muss diese Annahme ausdrücklich nennen“). Die Neubauspalte 2025 steht im
  Modell nur als `sbg2026.map (· * 2)`; `sbg2026` ist laut Docstring die Spalte der *sonstigen* Wohnungen. Dass die Verordnung LGBl. Nr. 88/2024 für Neubauwohnungen genau das Doppelte
  nennt, ist im Modul nicht als gelesen ausgewiesen; das letzte Konjunkt von `sbg_vo_fuenf_prozent` und das Konjunkt „Spalte für sich gerundet“ hängen daran (mit dem
  Faktor 1,05 wäre eine eigene Neubauspalte 2025 allerdings genau das Doppelte, wenn das Gesetz verdoppelt; ich habe die Verordnung nicht selbst abgerufen).
* *Gegenbeispiel:* keines im Zahlenwerk; die Lücke ist die Aussageform.
* *Vorschlag:* In der Befunde-Zeile ergänzen: „(Lesart: ein Faktor je Verordnung; die Indexwerte sind nicht gelesen; der Faktor steht in keiner Verordnung)“. Im Modul die
  Neubauspalte 2025 entweder aus Verordnung LGBl. Nr. 88/2024 § 2 als eigene Liste aufnehmen und mit `decide` gegen `sbg2026.map (· * 2)` vergleichen, oder im Docstring von
  `sbg_vo_fuenf_prozent` („Neubauspalte 2025: das Doppelte der Spalte der sonstigen Wohnungen, wie im Gesetz, nicht eigens gelesen“) ausweisen.

## Klasse 4: Kleinere Unschärfen

**2. Die Eindeutigkeitssätze haben kein Beispiel, das ihre Hypothesen erfüllt**
(`tirol_vo_faktor_eindeutig`, `sbg_vo_faktor_eindeutig`, `ktn_vo_faktor_eindeutig`; ebenso die allgemeinen Hilfssätze `rahmen_unabhaengig_von_flaeche`, `min_null_ausser_tirol`)

* Die Hypothesen sind erfüllbar (ich habe `anpassenEuro 28000 1102 1000 = 30900`, `anpassenEuro 56000 1102 1000 = 61700`, `anpassenEuro 105000 10500 10000 = 110300`,
  `anpassenEuro 262500 10500 10000 = 275600`, `anpassenZehnCentKtn 3500 1179 1000 = 4130` und `anpassenZehnCentKtn 5500 1179 1000 = 6480` mit `decide` bestätigt), aber im Modul
  steht kein `example`, das den Satz mit dem eindeutigen Faktor anwendet (`tirol_vo_faktor` zeigt die Gleichungen nur über die ganze Liste). Vorschlag: je ein `example : p = 1102 := tirol_vo_faktor_eindeutig 1102 (by decide) (by decide)`
  bzw. die Gegenrichtung zeigen, damit die Nichtleere sichtbar ist. Die Sätze `rahmen_unabhaengig_von_flaeche` und `min_null_ausser_tirol` werden in `innerhalb_bleibt_ausser_tirol` benutzt, dessen `example` Salzburg trägt; für Tirol-Leerstand (`min` 0 bei Basismietwert) gibt es keines.

**3. `frage_vorarlberg_150`: der zweite Absatz der Antwort ist nicht Teil des Beweises, und das Beispiel „15 Euro je m²“ liegt bei 200 m² über dem Jahreshöchstbetrag**
(`AustrianLawLean/Fragen/Landesabgaben1.lean`)

* Der Fragesatz beweist nur: Höchstbetrag 150 m² = 200 m² = 2.775 Euro, 2.775,01 Euro darüber. „Verlangt die Gemeinde weniger als den Höchstsatz je m² (etwa 15 Euro), kann die Abgabe
  für 200 m² trotzdem höher sein“ steht im Fragesatz nicht. Außerdem ergäbe 15 Euro mal 200 m² = 3.000 Euro, mehr als 2.775 Euro; der Satz der Gemeinde wäre für diese Fläche
  selbst nicht zulässig (nur gedeckelt gedacht). Ein Beispiel ohne diese Spannung wäre 12 Euro je m² (1.800 Euro für 150 m², 2.400 Euro für 200 m²). Vorschlag: „etwa 12 Euro“ und
  im Fragesatz `pruefe … ⟨150, …⟩ 180000 = .innerhalb ∧ pruefe … ⟨200, …⟩ 240000 = .innerhalb` ergänzen.

**4. `frage_tirol_mindestbetrag`: der Schlusssatz („in den anderen Ländern … bleibt ein zulässiger Betrag für jede größere Wohnung zulässig“) hängt an `innerhalb_bleibt_ausser_tirol`, nicht am Fragesatz**
(`AustrianLawLean/Fragen/Landesabgaben1.lean`). Der Satz ist bewiesen, aber nur unter den Annahmen des Moduls (dieselbe Wohnung mit größerer Fläche, gleicher Monatszahl und gleicher Fassung/Stufe; Tiroler Leerstand eingeschlossen, Vorarlberg nur für Beträge des Gesetzes). Vorschlag: „im Modell“ und
„nach den Beträgen des Gesetzes“ ergänzen oder den Satz mit `innerhalb_bleibt_ausser_tirol` im Fragensatz belegen.

**5. `rahmen_monoton` und die Befunde-Zeile sagen „jedes Land“; für Burgenland, Niederösterreich, Oberösterreich, Wien (`nichtGefunden`) und Vorarlberg-geltend (`geltenderWertNichtGelesen`) ist der Satz leer**
(`AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`, Docstring und Befund-Bullet „Eine größere Wohnung hat nie einen niedrigeren Rahmen“). Der Docstring sagt „alle Länder mit gelesenem Rahmen“, der Befund-Bullet „für jedes Land“. Vorschlag: im Bullet „für jedes Land, für das das Modell einen Rahmen liefert“.

**6. Die Änderung von `Wohnung.neubau` und `Wohnung.kat` ist nur im Docstring der Felder und in `verify/bool_defaults.json` sichtbar**
(`AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`, `structure Wohnung`; keine Zeile im Modulkopf unter „Annahmen“ oder in `CORRECTIONS.md`). Die Änderung ist verhaltensgleich (alle Aufrufe positionell, ich habe im Repository keinen anderen Aufruf gefunden), aber `Wohnung.kat := .c` war eine stille Tatsachen-Voreinstellung (niedrigster Vorarlberger Satz); das Entfernen ist eine kleine Korrektur im Sinn von AGENTS.md 3.2. Vorschlag: eine Zeile in `CORRECTIONS.md` („`Wohnung.kat` und `Wohnung.neubau` ohne Voreinstellung; Verhalten unverändert“) oder zumindest ein Satz in Annahme (1).

**7. Der Salzburger Faktor 1,05 liegt genau auf der Schwelle des Gesetzes („um mehr als 5 %“); im Modul steht das als Tatsache der Zahlen, nicht als Spannung**
(`AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`, Befund-Bullet „5 % ist zugleich die Schwelle, deren Überschreiten § 7 Abs 4 ZWAG für eine Anpassung verlangt“). § 7 Abs 4 (im RIS gelesen): „um mehr als 5 % geändert hat“. Ein Faktor von genau 1,05 entspricht nach der Lesart (Faktor = Indexänderung) keiner auslösenden Änderung; das Modul stellt das als Zusammenfall dar und weist auf die Auflösung (vier Kommastellen, Intervall bis knapp 1,0501) hin, was die Aussage trägt. Ein Verweis auf `## Spannungen` ist nicht nötig, weil Indexwerte ungelesen sind; es genügt, den Satz mit „Lesart“ zu verknüpfen (siehe Fund 1).

## Geprüft ohne Fund

* `tirol_stufen`, `sbg_stufen`, `ktn_stufen`: Äquivalenz mit lit a bis g, Z 1 bis 8 und lit a bis d für jede Fläche; Grenzwerte gehören zur unteren Stufe, wie im Wortlaut („bis 30 m 2“; „von mehr als 30 m 2 bis 60 m 2“). Die 2027er Lesart bei genau 90 m² ist gekennzeichnet (nicht selbst abgerufen).
* Beidseitige Grenzen: `tirol_grenzen_beidseitig`, `sbg_grenzen_beidseitig`, `ktn_grenzen_beidseitig`, `vbg_150_beidseitig` (149/150/151 m² in allen Kategorien, alle Euro-Beträge nachgerechnet).
* `tirol_mindestbetrag_steigt`: 200 Euro ist für 30 m² zulässig (115 bis 309 Euro), für 31 m² nicht (ab 230 Euro); 250 Euro für beide. Docstring „zwischen 230 und 309“ stimmt.
* `tirol_vo_faktor_nachbarn`: 1,101 gibt 308/617, 1,103 gibt 309/618 Euro; Docstring ordnet richtig zu.
* `sbg_neubau_rundung`: Abweichungen 0, 0, −1, +1 Euro usw.; „bis zu einen Euro, in beide Richtungen“ stimmt (2.205 statt 2.206 bei 70 bis 100 m², 2.867 statt 2.866 bei 100 bis 130 m²).
* `ktn_vo_faktor`: 11,79 → 11,80, 23,58 → 23,60, 41,265 → 41,30, 64,845 → 64,80 (Rest 4,5 Cent); mit 1,18 wären es 64,90 Euro. `ktn_rundung_grenze` bestätigt (41,25 → 41,20 und 41,26 → 41,30).
* Sätze, die nur Definitionen entfalten, sind ausgewiesen (`stufe_nil`, Hilfssätze); `rahmen_monoton` und `vbg_deckel_150` sind im Docstring ausdrücklich als Folge der Tabellen bzw. Zahlen bezeichnet, nicht als eigene Anordnung des Gesetzes.
* Fragen beginnen alle mit „Ja:“ oder „Nein:“ und stimmen mit den Sätzen überein (`frage_vorarlberg_150` Nein, `frage_tirol_mindestbetrag` Ja, `frage_salzburg_fuenf_prozent` Ja).
* Modultabelle (`site/module.md`): nennt nur Satznamen, die existieren; sie behauptet nicht mehr als bewiesen. `stand.json` `LTI40053571`: Eintrag vollständig, die Gesetzesnummer `20001037` wurde nicht gegen das RIS geprüft (kein Abruf übrig).
* Kernlogik-Gate: keine neue `Wertung`, keine Bool-Projektion, keine neue Bool-Voreinstellung; Bestand 1 → 0 und Datei `verify/bool_defaults.json` stimmen überein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 3) | `site/befunde.md`: Die Zeile beginnt jetzt mit der Lesart („Unter der Lesart, dass alle Beträge einer Verordnung mit demselben Faktor angepasst sind (die Verordnungen nennen keinen Faktor, die Indexwerte sind nicht gelesen) …“). Neubauspalte 2025: im RIS-Text der Verordnung LGBl. Nr. 88/2024 § 2 (`LSB40028686`, Fassung vom 11. 12. 2026) nachgelesen, sie lautet 840, 1.470, 2.100, 2.730, 3.360, 3.990, 4.620 und 5.250 Euro, genau das Doppelte; neues `example` nach `sbg_vo_fuenf_prozent` vergleicht `sbg2026.map (· * 2)` mit diesen Beträgen. |
| 2 | Beispiele ergänzt: zu den drei Eindeutigkeitssätzen (Annahmen mit 1,102, 1,0500 und 1,179 erfüllt, Gegenbeispiel 1,100, 1,0400 und 1,180), zu `rahmen_unabhaengig_von_flaeche` und `min_null_ausser_tirol` (Salzburg), zu `stufe_mono`, `stufe_le_laenge`, den drei Stufensätzen, `wert_stufe_mono` und `vbg_deckel_150`. Ein eigenes Beispiel für den Tiroler Leerstand ist nicht ergänzt: `innerhalb_bleibt_ausser_tirol` hängt nicht davon ab. |
| 3 | `frage_vorarlberg_150`: Beispiel 12 Euro je m² (1.800 und 2.400 Euro), beide Beträge im Fragesatz als `.innerhalb` bewiesen. |
| 4 | `frage_tirol_mindestbetrag`: Schlusssatz mit „im Modell“, Verweis auf `innerhalb_bleibt_ausser_tirol`, „für Länder, für die das Modell einen Rahmen liefert“ und „in Vorarlberg nach den Beträgen des Gesetzes“. |
| 5 | Befund-Punkt im Modulkopf: „für jedes Land, für das das Modell einen Rahmen liefert“. Die Zeile in `site/befunde.md` nennt nur Tirol, Salzburg und Vorarlberg. |
| 6 | Keine Änderung in `CORRECTIONS.md`: Das Verhalten ist unverändert (kein Aufruf im Repository nutzte die Voreinstellungen, Gate-Bestand 1 → 0), kein Ergebnis eines veröffentlichten Modells ändert sich. Der PR-Text nennt die Änderung an der Definition gleich zu Beginn. |
| 7 | Mit Fund 1 erledigt: Die Befunde-Zeile nennt die Lesart; der Modulkopf sagt bereits, dass die Indexwerte nicht gelesen sind, deshalb keine Spannung. |

Zu „Gesetzesnummer 20001037 nicht geprüft“: Der RIS-Abruf der Verordnung (Fassung vom 11. 12. 2026) nennt „Höchstbeträge der Freizeitwohnsitzabgabe, Gesetzesnummer 20001037“.

Keine Rechtsauskunft. Siehe README.
