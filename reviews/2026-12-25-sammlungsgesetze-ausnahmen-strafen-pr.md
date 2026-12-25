# Review vor dem Pull Request: Sammlungsgesetze der Länder, Ausnahmen, Aufsicht, Strafen, Übergang

Inoffiziell, keine Rechtsauskunft.

Datum: 25. Dezember 2026. Gegenstand: die Module `StmkSG/Pflichten.lean`, `SbgSG/Pflichten.lean`, `TirSG/Pflichten.lean`,
`VbgSG/Pflichten.lean`, `KtnSG/Pflichten.lean`, `WrSG/Pflichten.lean`, `Fragen/SammlungenPflichten.lean`, der Eintrag in
`site/befunde.md`. Vorgehen: zuerst eigene Antworten und Grenzfälle aus den Gesetzestexten (RIS-Gesamtfassungen im Zwischenspeicher)
und dem VStG, dann Vergleich mit dem Code. Kein Lean-Build.

## Ergebnis

Klasse 1 (verdrehte Ungleichung oder Rundung): kein Fund. Klasse 2: zwei Funde. Klasse 3: vier Funde. Klasse 4: fünf Punkte. Die
Ausnahmekataloge aller sechs Länder, die Zuständigkeiten, die Höchststrafen und der Vorarlberger Verfall stimmen mit dem Wortlaut
überein.

## Klasse 2: Widerspruch zwischen Text und Modell

**P1.** `WrSG/Pflichten.lean`, `strafRegel` und `wr_versuch_nur_erschleichen`: `strafRegel .erschleichenVersucht true g u` gibt
`.versuchStraflos`. § 8 Abs 1 Z 3 lautet: „versucht, durch unwahre Angaben die Bewilligung zu einer öffentlichen Sammlung zu
erlangen,“. Wer die Bewilligung mit unwahren Angaben nicht erlangt, hat also die Tat begangen; mit `versuch = true` (so liegt der Fall
nahe) sagt das Modell „straflos“, und der Satz beweist das für alle `v`. Vorschlag: `if versuch && v != .erschleichenVersucht`; im Satz
die Voraussetzung `v ≠ .erschleichenVersucht` ergänzen und `strafRegel .erschleichenVersucht true false u = .strafbar ⟨210000, u⟩`
beweisen.

**P2.** `VbgSG/Pflichten.lean`: Kopf, Überschrift „Aufsicht (§ 5 Abs 3, § 6, § 7 Abs 2)“, Modultabelle („§§ 3, 5 bis 7, 9“) und
`stand/Vbg-Sammlungsgesetz-20000262.json` führen § 6 als modelliert. Unter „Nicht modelliert“ steht „§ 6 (Rechenschaft auf Verlangen)
außer der Pflicht selbst“. Keine Definition bildet die Pflicht ab, auch `VbgSG.Sammlung` nicht („§ 6 (Rechenschaft) … nicht
modelliert“). § 6: „Über das Ergebnis der Sammlung und dessen Verwendung hat ihr Veranstalter der Bewilligungsbehörde über deren
Verlangen unter Vorlage entsprechender Nachweise Rechenschaft abzulegen.“ Vorschlag: eine kleine Funktion (Verlangen und Veranstalter
ergeben die Pflicht) mit Beispiel, oder § 6 aus Kopf, Tabelle und `dateien` streichen.

## Klasse 3: überzogen oder fehlende Ausnahme

**P3.** `SbgSG/Pflichten.lean`, `StmkSG/Pflichten.lean`, `TirSG/Pflichten.lean`, `strafRegel`; `Fragen`, `frage_sbg_arrest`: Der
Vorrang der gerichtlichen Strafbarkeit fehlt. § 22 Abs 1 VStG: „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine
Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
strafbaren Handlung bildet.“ Salzburg § 10 und die Abs 1 in der Steiermark und in Tirol bestimmen nichts anderes (nur Stmk § 10 Abs 2
und Tir § 10 Abs 2 gelten „unbeschadet“). Weder Funktion noch Kopf nennen das; die Antwort „Ja“ (Arrest in Salzburg) nennt nur § 3b
des Landes-Polizeistrafgesetzes. Vorschlag: in den drei Köpfen unter „Nicht modelliert“ aufnehmen (wie Vorarlberg) und die Antwort um
„und die Tat auch keine gerichtlich strafbare Handlung ist“ ergänzen.

**P4.** `site/befunde.md`: „gehen auseinander … In Wien ist auch die bloße Teilnahme an einer unbewilligten Sammlung strafbar“. Das
ist kein Unterschied: Salzburg § 10 Abs 1 nennt ausdrücklich „die Veranstaltung einer öffentlichen Sammlung ohne behördliche
Bewilligung, die Mitwirkung daran“. `SbgSG.Pflichten.strafRegel` kennt die Mitwirkung nicht. Vorschlag: „In Salzburg und Wien ist auch
die Mitwirkung strafbar“, oder den Satz durch einen anderen ersetzen.

**P5.** `KtnSG/Pflichten.lean`, `## Befunde`, `ktn_verfall_nur_mit_erschwerung_oder_lit_a`: „Wie in Tirol, aber ohne eine Bestimmung
über den Verfall ohne verfolgbare Person.“ Das K-SG hat keine, der selbständige Verfall steht aber allgemein in § 17 Abs 3 VStG: „Kann
keine bestimmte Person verfolgt oder bestraft werden, so kann auf den Verfall selbständig erkannt werden, wenn im übrigen die
Voraussetzungen dafür vorliegen.“ Der Befund legt sonst nahe, in Kärnten gehe das nicht. Vorschlag: „das K-SG regelt ihn nicht selbst
(es gilt § 17 Abs 3 VStG, nicht modelliert)“.

**P6.** `SbgSG/Pflichten.lean`, `sbg_betrieb_strasse_bleibt_oeffentlich` (auch in der Modultabelle): „Wer … nicht nur bei den dort
Beschäftigten sammelt, sammelt öffentlich.“ Der Satz zeigt nur, dass die Betriebsklausel des § 2 Abs 3 nicht greift
(`keinOeffentlichesSammeln … = false`). Ob öffentlich gesammelt wird, hängt weiter an § 2 Abs 1 und 2 (Aufforderung an eine Mehrheit
von Personen). Das Wort „Straße“ kommt in den Eingaben nicht vor. Vorschlag: Docstring „fällt nicht unter die Ausnahme des § 2 Abs 3“,
Name entsprechend, in der Tabelle ein anderer Satz.

## Klasse 4: Text

* **P7.** `Fragen/SammlungenPflichten.lean`, Alltagssprache: `frage_stmk_auflage` „entscheidet das Modell nicht“;
  `frage_wr_wohnhaus` „bleibt eine Wertung“; `frage_sbg_feuerwehr_abrechnung` „(siehe `SbgSG.Sammlung`)“. Vorschlag: „ist damit nicht
  geklärt“; „ob die Sammlung herkömmlich ist, hängt davon ab, was in diesem Haus üblich ist“; den Verweis streichen.
* **P8.** `frage_wr_mitwirken`: Die Annahme, dass die Sammlung eine Bewilligung braucht (keine Ausnahme nach § 7), steht nicht in der
  Antwort.
* **P9.** `StmkSG/Pflichten.lean`, `## Befunde`: „die Folge ist der Widerruf (§ 8 Abs 3)“. § 8 Abs 3 verlangt den Verstoß „während der
  Durchführung der Sammlung“; eine Auflage zur Abrechnung oder Verwendung kann später verletzt werden. „während der Durchführung“
  ergänzen.
* **P10.** Sätze, die nur eine Definition entfalten, stehen als Schlüsselsatz in der Modultabelle oder in `site/befunde.md`
  (AGENTS.md 3.2): `wr_versuch_nur_erschleichen` und `vbg_ersatzgeldstrafe_ueber_rahmen` (selbst als ausgewiesen gekennzeichnet),
  ebenso `stmk_versuch_nicht_strafbar`, `stmk_auflagen_nicht_in_strafkatalog`, `wr_teilnahme_strafbar`.
* **P11.** `SbgSG/Pflichten.lean`, „Nicht modelliert“: „§ 11 (gegenstandslos)“. Die Gesamtfassung führt zwei § 11; der zweite regelt das
  Inkrafttreten (§ 3 Abs 1 ab 27. Februar 1999, § 10 Abs 1 ab 1. Jänner 2002) und trägt die Stichtage des Moduls.

## Geprüft ohne Fund

* Geltungsbeginn: jede Funktion mit Datumsparameter gibt am Vortag `none`. Die Regeln ohne Datum (etwa Unterlagen, Befugnisse in
  Vorarlberg, Ausweis in Kärnten, `verfallRegel` in der Steiermark) behaupten keinen Zeitpunkt.
* Übergang: Stmk § 11 Abs 3 und Tir § 11 entsprechen dem Wortlaut.
* Als ohne Wirkung geführt und nachgelesen: Stmk § 10a (nur anhängige Verfahren 2005), Sbg § 11 (siehe P11), Wr § 9 (eigener
  Wirkungsbereich).
* Rechtsprechung, ohne „UND“ wiederholt: Landesverwaltungsgerichte, Entscheidungstexte, ‚Sammlungsgesetz‘ (nur VGW-001/003/25424/2014),
  ‚K-SG‘ (zwei Treffer zu anderen Gesetzen), ‚Sbg SammlungsG‘, ‚SammlungsG Slbg‘, ‚SammlungsG Stmk‘ (je 0); Norm ‚SammlungsG Vlbg §9‘
  (0); VwGH ‚K-SG §9‘ (Rechtssätze, 0) und ‚SammlungsG Wr §7‘ (Entscheidungstexte, 0). Nichts Neues.

## Erledigung

| Befund | Was geschah |
|---|---|
| P1 | `WrSG.Pflichten.strafRegel`: der versuchte Erschleichungstatbestand bleibt strafbar; Satz angepasst. |
| P2 | § 6 VbgSG nicht mehr als modelliert ausgewiesen. |
| P3 | Vorrang nach § 22 Abs 1 VStG in den drei Köpfen als nicht modelliert genannt; Salzburger Frage nennt die Annahme. |
| P4 | Befund: Salzburg und Wien. |
| P5 | Verweis auf § 17 Abs 3 VStG. |
| P6 | Satz umbenannt und Kommentar auf die Ausnahme beschränkt. |
| P7, P8, P9 | Texte berichtigt. |
| P10 | Sätze gekennzeichnet und in den Modultabellen ersetzt; die Befunde in den Köpfen beschreiben den Wortlaut und bleiben. |
| P11 | Zeile unter ‚Nicht modelliert‘ nennt beide § 11. |
