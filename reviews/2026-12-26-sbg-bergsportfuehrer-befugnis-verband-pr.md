# Review vor dem Pull Request: Salzburger Bergsportführergesetz, §§ 1 bis 12 und 16 bis 29, 26. 12. 2026

Zweite unabhängige Gegenprüfung (keine Rechtsauskunft). Zuerst Gesetzestext, Fragen und Signaturen mit eigenen Antworten und Grenztagen,
dann die Module, dann das erste Review. Die Antworten der Fragen stimmen im Ergebnis mit den eigenen überein. Nichts neu gebaut; die
genannten Gegenbeispiele sind aus den Definitionen abgelesen.

## Klasse 1 und 2

Keine Funde. Die Funde F1 bis F12 des ersten Reviews sind im Code erledigt, soweit hier nachgelesen.

## Klasse 3: fehlende Voraussetzung, überzogene Aussage

**G1. `SbgBSFG/Umfang.vereinAusgenommen`: Ausbilden im Verein wird wie Führen beurteilt, ohne Hinweis.** § 1 Abs 2 Z 4 lit a nennt nur
„das Führen und Begleiten“, lit c nur das „führende oder begleitende Vereinsmitglied“; Z 3 nennt dagegen „Führens, Begleitens und
Ausbildens“, und § 2 Z 1 zählt die Vermittlung von Kenntnissen zu den Bergsportführertätigkeiten. Ob ein Kurs des Vereins unter die
Ausnahme fällt, ist damit eine Lesart; das Modell antwortet `ja` oder `nein`. Vorschlag: Tätigkeit als Eingabe (`ausbilden` ergibt
`offen`) oder die Lesart im Docstring und unter ‚Lesarten‘ nennen.

**G2. `SbgBSFG/Verband.beitragHoeheZulaessig`: ‚zulässig‘ prüft nur die Untergrenze.** § 18 Abs 6 Satz 3 verlangt auch: „Alle
Beitragspflichtigen haben einen Mitgliedsbeitrag in gleicher Höhe zu entrichten“. Ein ermäßigter Beitrag für freiwillige Mitglieder
über 25 % ergibt `true`. Vorschlag: in `beitragMindesthoeheErfuellt` umbenennen oder `gleichFuerAlle : Bool` als Eingabe ergänzen.

**G3. `SbgBSFG/Verband.verbindlichkeitFormgerecht`: Vertretung durch den Vizepräsidenten fehlt.** § 23 Abs 2: „Im Fall seiner
Verhinderung wird der Präsident in allen seinen Aufgaben durch den Vizepräsidenten vertreten“, ebenso bei erledigter Funktion. Mit
`praesidentUnterschrieben = false` kommt `false`, auch wenn der Vizepräsident in diesem Fall unterschrieben hat. Vorschlag: Eingabe in
`praesidentOderVertreterUnterschrieben` umbenennen und im Docstring auf § 23 Abs 2 verweisen.

**G4. `SbgBSFG/Verband`: unmögliche Eingaben werden sicher beantwortet.** `vollversammlungBeschlussfaehig` mit `mitglieder = 10,
anwesend = 11` oder `anwesend = 0, praesidentOderVizeAnwesend = true` ergibt `ja`; `vorstandBeschlussfaehig true 10` und
`angenommenVorstand 9 0` ergeben `true`, obwohl der Vorstand nach § 22 Abs 1 „aus fünf Mitgliedern“ besteht; `vorstandRichtig 5 9 9 5`
ergibt `true`. Vorschlag: `none` oder `offen`, wenn die Zahl der Anwesenden die der Mitglieder (beim Vorstand fünf) übersteigt oder der
Vorsitzende bei niemandem anwesend sein soll.

**G5. `SbgBSFG/Umfang.organisatorischBefugt`: „erforderlichen“ fehlt.** § 4 Abs 2 Z 2 und § 5 Abs 2 erlauben nur „die zur Durchführung
einer beabsichtigten“ Tour „erforderlichen organisatorischen Maßnahmen“. Die Funktion liest nur Bewilligung und Tourart. Vorschlag:
Eingabe `erforderlich : Wertung` oder die Annahme im Docstring nennen.

**G6. `SbgBSFG/Umfang.schitour_eintaegig_ausnahme`: ‚Jede Bedingung ist notwendig‘ ist nicht bewiesen.** Für `schilehrerOderBegleiter`
und `imErlaubtenRahmen` gibt es kein Gegenbeispiel; eine Definition ohne „im Rahmen des erlaubten Schiunterrichts bzw
Schischulbetriebs“ bestünde den Satz. Vorschlag: beide Fälle mit `some false` ergänzen.

**G7. Docstrings mit ‚nie‘ oder Allaussage, bewiesen ist weniger.**
(a) `Umfang.nicht_erwerbsmaessig_nie_bewilligung`: ‚bei einer Ausnahme nach § 1 Abs 2 gilt das Gesetz gar nicht‘ folgt nicht aus dem
Satz (er spricht nur über `erwerb = false`). Halbsatz streichen oder `∀`-Satz für `.ja` ergänzen.
(b) `Ausbildung.pruefung_praxis_offen`: ‚Die Praxis allein genügt nie‘ steht nur für 100 Tage und `richtlinien = .ja`. Satz mit `∀`
über Dauer und Richtlinien ergänzen.
(c) `Verband.disziplinar_voraussetzungen` (‚Nichtmitglieder trifft § 27 nicht‘) und `Ausbildung.lehrgang_alter_grenze` (‚ohne
Eignungsprüfung nie‘): je ein Beispiel. Allquantor ergänzen oder ‚im Beispiel‘ schreiben.

## Klasse 4: Prosa, kleinere Unschärfe

**G8. `Fragen/BergsportSalzburg`: Das Land fehlt in den meisten Fragen.** Nur `frage_canyoning_mit_bergfuehrerschein` nennt Salzburg.
Bei Schilehrer, Verein, Hilfe, Ausrüstung, Fortbildung, Lehrgang, Prüfung, freiwilliger Mitgliedschaft, Vollversammlung und
Disziplinarausschuss ist für sich gelesen nicht erkennbar, welches Recht gilt. Vorschlag: je Frage ‚in Salzburg‘ bzw. ‚des Salzburger
Bergsportführerverbands‘.

**G9. Dateiköpfe von `Umfang`, `Ausbildung` und `Verband`: ‚jede Funktion antwortet davor mit `none`‘ stimmt nicht.** Ohne Stichtag sind
u. a. `vereinAusgenommen`, `erwerbsmaessig`, `alpin`, `noetigeBewilligung`, `bewilligungFrage`, `berufsbezeichnung`,
`achtzehnVollendet` und `inschrift`. Vorschlag: ‚jede Funktion mit Stichtag‘.

**G10. `Umfang.Dienstleister` und `bewilligungFrage`:** „im Rahmen der unionsrechtlich garantierten Dienstleistungsfreiheit“ (§ 6) steht
nur im Docstring der Struktur, keine Eingabe prüft es. Wer sich in Salzburg niederlässt und die Felder erfüllt, bekommt `ja`. Vorschlag:
die Annahme (anderswo niedergelassen, nur grenzüberschreitende Dienstleistung) bei `dienstleistungZulaessig` nennen.

**G11. Befunde ohne ihre Annahme.** `Umfang`: ‚Ein Berg- und Schiführer darf keine Canyoningtouren führen‘ gilt nur erwerbsmäßig und ohne
zusätzliche Canyoningführerbewilligung (§ 3 Abs 1). `Verband`: Der Befund zur freiwilligen Mitgliedschaft nennt die Lesart
‚abschließend‘ nicht, die bei `freiwilligAufnehmbar` steht. `Verband.Endgrund` hat zudem keinen Wert für den Wegfall der
Eigenberechtigung oder der fachlichen Befähigung (§ 13 Abs 1 Z 1 und 5 mit § 15 Abs 2 Z 1).

**G12. `Verband.einberufung_grenze`:** Der Satzname kommt schon in `BVG/Nationalrat` vor. Vorschlag: `vorstand_einberufung_grenze`.

**G13. `Umfang.alpin_sonst` und `Verband.inschrift_beide`** sind `rfl`-Entfaltungen ohne den Hinweis im Docstring.

## Prüfblatt

Neu gelesen (als ohne Wirkung geführt): § 11 (Verweis auf das Anerkennungsgesetz; im Modul richtig als ‚nicht modelliert‘ geführt), § 20
(Aufzählung der Organe), § 31 (Umsetzungshinweis). Kein Widerspruch für § 20 und § 31. Judikatur wiederholt: Norm ‚Bergsportführer‘,
Vwgh: 0 Treffer, wie angegeben.

## Erledigung

| Fund | Entscheidung |
|---|---|
| G1 | Annahme (Führen und Begleiten) am Docstring von `vereinAusgenommen` genannt. |
| G2 | In `beitragMindesthoeheErfuellt` umbenannt; die Gleichheit der Beiträge als nicht geprüft genannt. |
| G3 | Parameter `praesidentOderVertreterUnterschrieben`, § 23 Abs 2 genannt. |
| G4 | Unmögliche Zahlen geben `none` bzw. `offen`. |
| G5 | Annahme (erforderliche Maßnahme) am Docstring genannt. |
| G6 | Beide fehlenden Fälle in `schitour_eintaegig_ausnahme` ergänzt. |
| G7 | Docstrings auf das Bewiesene eingeschränkt. |
| G8 | Jede Frage nennt Salzburg. |
| G9 | „jede Funktion mit Stichtag“. |
| G10 | Annahme am Docstring von `dienstleistungZulaessig`. |
| G11 | Befunde mit ihren Annahmen versehen. `Verband.Endgrund` bleibt ohne eigenen Wert für den Verlust der Eigenberechtigung oder Befähigung: § 18 Abs 4 nennt beide nicht. |
| G12 | `vorstand_einberufung_grenze`. |
| G13 | `alpin_sonst` und `inschrift_beide` als ausgewiesen gekennzeichnet. |
