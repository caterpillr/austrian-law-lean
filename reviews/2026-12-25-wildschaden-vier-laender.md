# Semantisches Review vom 25. Dezember 2026: Jagd- und Wildschaden in Burgenland, Steiermark, Tirol und Vorarlberg

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/BgldJagdG/Wildschaden.lean`, `StmkJagdG/Wildschaden.lean`, `TirJagdG/Wildschaden.lean`, `VbgJagdG/Wildschaden.lean`,
`Fragen/WildschadenWest.lean`, `Faelle/WildschadenVerbiss.lean`.

## Prüfumfang

* Zuerst Gesetzestext (geltend und frühere Fassungen), Fragentexte und Signaturen gelesen und Antworten und Grenztage notiert, dann mit
  dem Modell verglichen.
* Wortlautzitate „…“ der vier Module gegen die Gesetzestexte verglichen: keine Abweichung.
* Gegenbeispiele zu 1.1, 1.2, 1.3 und 2.2 mit `#eval` gegen die gebauten Module nachgerechnet.
* Prüfblatt, Stichprobe: Bgld § 111, Tirol §§ 69 bis 73 (Überschriften, § 69 Anfang), Vorarlberg §§ 63, 70, 70a: kein Einfluss auf den
  Ersatzanspruch gefunden. Abfrage `JagdG Bgld 2017 §112` (LVwG, 4 Treffer) und `JagdG Stmk §64` (RS0126981, Wortlaut stimmt) wiederholt.

**Funde: Klasse 1: 3, Klasse 2: 4, Klasse 3: 4, Klasse 4: 4.**

## Klasse 1: Falsches Ergebnis

**1.1 Steiermark: Die 100-Euro-Grenze gilt seit 6. Februar 2024, nicht erst seit 14. Mai 2025**
`StmkJagdG/Wildschaden.lean`, `beginnUntergrenze`, `ueberUntergrenze`, `gewahrt`, `bagatellgrenze`, Dateikopf, `## Befunde`.
`LST40032052` (gültig 6. 2. 2024 bis 13. 5. 2025, LGBl. Nr. 21/2024) beginnt mit „Ein Anspruch auf Schadenersatz besteht nur dann, wenn
der Schaden 100 Euro übersteigt.“ § 84 nennt für LGBl. Nr. 21/2024 „§ 71 Abs. 1, …“ (6. 2. 2024) und für LGBl. Nr. 31/2025 nur
„§ 71 Abs. 1 zweiter und dritter Satz“. Gegenbeispiel: `gewahrt (altMeldung ⟨2024, 6, 1⟩ .empfangsbestaetigung 5000) = some .ja`,
richtig ist `.nein`. Falsch sind auch der Kopf (‚ohne die Untergrenze von 100 Euro‘), „Ab dem 14. Mai 2025“, „davor gab es keine
Grenze“, die Beispiele zum 13./14. 5. 2025 und das Prüfblatt.
Vorschlag: Grenze an `beginn2024` knüpfen (`beginnUntergrenze` entfällt), Beispiele auf 5./6. 2. 2024.

**1.2 Vorarlberg: § 59 Abs 3 befreit nur beim forstlichen Bewuchs**
`VbgJagdG/Wildschaden.lean`, `Schaden.schutzmittelNichtAngebracht`, `ersatz`.
Abs 3 handelt von „bestimmte[n] Grundstücke[n] mit besonders gefährdetem forstlichen Bewuchs“ und Mitteln „zum Schutz einzelner
Pflanzen“. Das Modell schließt damit jeden Wildschaden aus, auch an Feldfrüchten. Gegenbeispiel: Hasen an Feldfrüchten mit
`schutzmittelNichtAngebracht := true` ergibt `some .nein`, richtig ist `.ja`. Das Beispiel
`{ musterSchaden with schutzmittelNichtAngebracht := true }` (Acker) legt das falsche Ergebnis fest.
Vorschlag: Der Ausschluss greift nur bei forstlichem Bewuchs (eigener Gegenstand oder Feld `besondersGefaehrdeterForst`).

**1.3 Vorarlberg: Der Rechtsweg schließt einen Tag zu früh, die neun Monate laufen einen Tag zu früh ab**
`VbgJagdG/Wildschaden.lean`, `rechtsweg`.
Die Jahresfrist endet mit Ablauf des entsprechenden Tages (§ 902 Abs 2 ABGB). Am 1. 6. 2029 sind bei Schaden am 1. 6. 2026 noch „weniger
als drei Jahre verstrichen“; `rechtsweg ⟨2026,6,1⟩ ⟨2026,8,1⟩ ⟨2029,6,1⟩ .keinVergleich = false`. Ebenso `.ausstehend` am 1. 5. 2027:
Die neun Monate ab 1. 8. 2026 sind erst mit Ablauf dieses Tages (eines Samstags und Feiertags) um, das Modell sagt `true`. Die Steiermark
rechnet im selben Paket anders (`verjaehrt`, Sechsmonatsfrist in `rechtsweg`).
Vorschlag: beide Grenzen wie in `bis` rechnen, die Verschiebung am freien Tag offen lassen (Ergebnistyp `Wertung`).

## Klasse 2: Überzogene Lesart oder fehlende Bedingung

**2.1 Burgenland: § 105 Abs 2 und 3 gelten erst seit 1. Jänner 2018**
`BgldJagdG/Wildschaden.lean`, Dateikopf (`## Geltungsbeginn`), `hundertsatz`, `hoechstgrenzeCent`, `aliquot`.
Das RIS setzt vor § 105 (`LBG40018993`) die Anmerkung „§ 105 Abs. 2 und 3 treten mit 1. Jänner 2018 in Kraft.“ Der Kopf sagt, die
Paragraphen stünden seit 1. Mai 2017 in dieser Fassung; die Funktionen ohne Datum geben 90 %, 80 %, 100 % und die Grenze auch für
Schäden von Mai bis Dezember 2017. Vorschlag: im Kopf und im Prüfblatt nennen, unter „Nicht modelliert“ ausweisen oder datieren.

**2.2 Höchst- und Verjährungsfristen werden still verschoben**
`BgldJagdG` `gewahrt` (Höchstfrist), `StmkJagdG` `verjaehrt`.
`AGENTS.md` 3.2 verlangt hier beide Enden und dazwischen offen. Gegenbeispiele: Eintritt 29. 5. 2026, Meldung Montag 30. 11. 2026 (das
Ende ist Sonntag, 29. 11.) ergibt `.ja`; `verjaehrt ⟨2026,6,2⟩ ⟨2029,6,4⟩ = .nein` (Ende Samstag, 2. 6. 2029). Der Docstring von `bis`
nennt zwar eine Lesart, trennt aber Melde- und Höchstfrist nicht.

**2.3 Vorarlberg: Ein Empfangstag für beide Seiten**
`VbgJagdG` `vergleich`, `Fragen` `frage_vbg_schweigen`.
§ 60 Abs 4: „innerhalb eines Monats nach Erhalt des Gutachtens“, also für jede Seite ab ihrem Erhalt. Die Frage sagt nur, wann die
fragende Person das Gutachten erhielt. Hat der Jagdnutzungsberechtigte es am 10. 6. erhalten, kann er am 2. 7. noch widersprechen; die
Antwort „Ja“ stimmt dann nicht. Vorschlag: zwei Empfangstage oder die Annahme ‚beide am 1. Juni erhalten‘ in Frage und Docstring.

**2.4 `ausschluss_laesst_abgb_offen` beweist nichts über das ABGB**
`StmkJagdG`, `ausschluss_laesst_abgb_offen`, `## Befunde`.
Der Satz zeigt nur `haftet tag s = some .nichtNachJagdgesetz`. Der Name (und die Modultabelle) sagt mehr. Vorschlag: umbenennen
(etwa `ausschluss_nur_nach_jagdgesetz`), die ABGB-Haftung bei RS0126981 belassen.

## Klasse 3: Kleinere Lücken

**3.1 `haftet` prüft die Vorkehrungen nicht und sagt das nicht.** `StmkJagdG` (§ 63 Abs 1: „nur dann zu ersetzen“) und `BgldJagdG`
(§ 109 Abs 1 und 2, § 110 Abs 3) geben `.nachJagdgesetz` bzw. `some true` auch für den ungeschützten Garten. Die Einzelfunktionen sind
nicht verbunden; Docstring von `haftet` und `## Nicht modelliert` sollten das sagen. Tirol und Vorarlberg verbinden beides.

**3.2 Golfplatz-Frage.** `frage_stmk_golfplatz`: Die wichtigste Antwort fehlt. Ausgeschlossen ist nur der Wildschaden (lit b); der
Jagdschaden (lit a) ist auch auf dem Golfplatz nach dem Jagdgesetz zu ersetzen (im Modell so, siehe Beispiel zu `haftet`). Außerdem ist
der Satz „Nein, sagt nur das Jagdgesetz nichts zu ersetzen“ verunglückt.

**3.3 Burgenland, Befund zur Höchstgrenze.** „Höchstens 30 Euro je Hektar und Jagdjahr“ steht ohne den Vorbehalt, den
`## Nicht modelliert` selbst nennt (bei Tragen zur Gänze offen, ob die Grenze gilt).

**3.4 Vorarlberg, Schlichtung.** `rechtsweg` liest `antrag`, prüft aber die vier Monate (`antragRechtzeitig`) nicht; `vergleich` sagt
nichts zum Hinweis des Schlichters auf die Rechtswirkung (§ 60 Abs 4 Satz 2). Beides unter Annahmen nennen.

## Klasse 4: Stil

**4.1** `versaeumte_meldung_ohne_entschuldigung`, `nach_hoechstfrist_nie`, `bagatellgrenze`, `ohne_meldung_in_zwei_wochen`,
`geschont_seit_2022_nicht`, `geschont_davor_ersetzt`, `vereitelt_verliert`, `schweigen_ist_vergleich`, `rechtsweg_nie_nach_drei_jahren`
entfalten im Wesentlichen die Definition. Sie sind nicht so ausgewiesen und stehen als Befund bzw. in der Modultabelle (`AGENTS.md` 3.2).

**4.2** Burgenland, Befund „Ab zwei Wochen ist der Anspruch weg“: bei Wald sind es vier Wochen.

**4.3** Burgenland, `## Rechtsprechung`, E 025/15/2024.003/002: Die Eingabe ging an die Behörde; das gehört zur Wiedergabe.

**4.4** Prüfblatt: Zeile Stmk § 63 sagt ‚unverändert: nur Anm.‘ und ‚Funktionen ohne Stichtag‘; der Modulkopf nennt Unterschiede der
früheren Fassung, und beide Funktionen haben den Stichtag `beginn2024`. `frage_bgld_prozent` belegt nur die 90 %, nicht den zweiten
Teil der Antwort (Höchstgrenze).

## Ohne Befund

Tirol §§ 54, 55 (Jagdbarkeit, Schonung ab 1. 4. 2022, Vorkehrungen, Vereitelung); Burgenland Meldefristen (15./16. 6., 29./30. 6. 2026),
Hundertsätze, Ortsüblichkeit, Zaun 120 cm; Vorarlberg §§ 59 Abs 1 und 2, 60 Abs 1, 3 und 5; der Fall `WildschadenVerbiss`.

## Erledigung

Alle Funde wurden gegen Code und RIS-Text geprüft und am 25. Dezember 2026 bearbeitet (vom Autor; die Korrekturen selbst sind
nicht nochmals unabhängig geprüft).

| Fund | Erledigung |
|---|---|
| 1.1 | Behoben: Die 100-Euro-Grenze hängt an `beginn2024`; die spätere Untergrenze ist entfallen; Kopf, Befund, Beispiele (5./6. 2. 2024) und `bagatellgrenze` angepasst. |
| 1.2 | Behoben: Die Befreiung nach § 59 Abs 3 greift nur bei `sonstigerBewuchs`; Beispiele für Feldfrucht (ersetzt) und sonstigen Bewuchs (nicht ersetzt). |
| 1.3 | Behoben: `rechtsweg` gibt eine `Wertung`; drei Jahre und neun Monate enden mit Ablauf des Tages, ein Ende an einem freien Tag bleibt offen. |
| 2.1 | Behoben: `hundertsatz` und `hoechstgrenzeCent` haben einen Stichtag und geben vor dem 1. 1. 2018 `none`; § 170 Abs 4 (`LBG40026698`) zitiert und im Stand. |
| 2.2 | Behoben: `bisHoechst` (offen zwischen rechnerischem und verschobenem Ende) für die Höchstfrist im Burgenland, die Verjährung und die sechs Monate in der Steiermark und die Fristen des § 60 Abs 6 in Vorarlberg. |
| 2.3 | Behoben: `vergleich` hat je Seite Empfangstag und Widerspruch; die Frage nennt beide Empfangstage. |
| 2.4 | Behoben: umbenannt in `ausschluss_nach_jagdgesetz`; der Docstring sagt, dass nichts über das ABGB ausgesagt ist. |
| 3.1 | Behoben: Docstrings von `haftet` und „Nicht modelliert“ in beiden Modulen. |
| 3.2 | Behoben: Antwort neu gefasst, Jagdschaden auf dem Golfplatz als zweiter Teil des Satzes. |
| 3.3 | Behoben: Vorbehalt im Befund. |
| 3.4 | Behoben: beide Punkte unter „Nicht modelliert“, die Frist auch im Docstring. |
| 4.1 | Behoben: als „ausgewiesen“ gekennzeichnet und aus Befunden und Modultabelle genommen; in Tirol neu `novelle_2022_nur_enger` (Vergleich der beiden Fassungen). |
| 4.2 | Behoben: „bei Wald nach vier“. |
| 4.3 | Behoben: „Eingabe an die Behörde“. |
| 4.4 | Behoben: `frage_bgld_prozent` belegt auch die Kürzung; die Prüftabelle des Autors (nicht Teil des Repositorys) berichtigt. |
