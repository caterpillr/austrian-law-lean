# Review PR #1600

**Funde: K1: 0 · K2: 2 · K3: 5 · K4: 6.** Vor dem Merge beheben: K3-1, K3-2, K2-1, K2-2, K3-3. Inoffiziell, keine Rechtsauskunft.

## K2

**K2-1 `FGasG/Strafen.lean` `verkaufsverbot` und Frage `frage_verkaufsverbot_ohne_nachweis`: Gegenregel der VO (EU) 2024/573 fehlt.**
Art 11 Abs 1 (letzter Unterabsatz): „Ein Jahr nach den in Anhang IV aufgeführten Zeitpunkten ist die anschließende … Lieferung oder Bereitstellung von Erzeugnissen oder Einrichtungen, die vor dem in Unterabsatz 1 genannten Datum rechtmäßig in Verkehr gebracht wurden bzw. werden, für Dritte in der Union nur zulässig, wenn nachgewiesen wird …“. Nach EU-Recht braucht es den Nachweis also erst ab einem Jahr nach dem Verbotsdatum. § 6b verlangt ihn ab dem Verbotsdatum; Modell und Frage sagen dann `verboten` / „Nein“. Beispiel: Gerät mit Verbot ab 1. 1. 2025 in beiden Listen, Verkauf im März 2025 ohne Nachweis.
Ob § 6b hier als strengere Maßnahme bestehen darf (Art 193 AEUV), habe ich nicht geprüft; entschieden ist es im PR nirgends.
Vorschlag: `## Spannungen`-Eintrag; im ersten Jahr nach dem Datum (ab 11. 3. 2024) `offen`; Antwort anpassen. Außerdem nennt der Docstring `inVerbotsliste` als Ausnahmen nur die des alten Art 11; die neuen (Art 11 Abs 1 Unterabs 2, Abs 2) ergänzen.

**K2-2 `GutsAG/Selbstkuendigung.lean` `mannBerechtigtZumAustritt`: `true` aus nur notwendigen Bedingungen.**
§ 22a Abs 4: „Abs. 3 gilt auch für männliche Dienstnehmer, sofern sie eine Karenz … in Anspruch nehmen und ihren vorzeitigen Austritt … spätestens drei Monate vor Ende der Karenz erklären.“ Dazu fünf Jahre Dauer (Abs 3). Die Funktion heißt „berechtigt“ und gibt `true` ohne Dauer und Frist.
Vorschlag: in „Voraussetzung nicht entgegen“ umbenennen und im Docstring so sagen, oder Dauer und Frist einbeziehen.

## K3

**K3-1 `tools/stellen.py` meldet 11 Fehler (auf main 0).** `stand/Ooe-LRHG-20000737.json` hat dieselbe Gesetzesnummer wie `stand/Tir-VergNG-2018-20000737.json`. Dadurch werden die Schlüssel `20000737/p4` und `/p9` in `TirVergabenachpruefung/Fristen.lean` (Zeilen 81 bis 88, 172) mehrdeutig: „§ 4 gibt es mehrmals … Schlüssel mit Dokumentnummer schreiben“.
Vorschlag: Schlüssel in beiden Gesetzen mit `@LOO…`/`@LTI…` schreiben (AGENTS.md 3d) und auch die Zuordnung der neuen OÖ-Schlüssel prüfen.

**K3-2 `stellen.py --streng` über die PR-Module: 59 Fehler** (11 davon K3-1, der Rest Sätze ohne `@key`/`@nicht-modelliert`):
* `OoeLVBG/Zeitwertkonto`: § 25c Abs 2, 3, 4, 6 (23 Sätze)
* `OoeLVBG/Aufnahme`: § 22 Abs 1a S 2–6, Abs 2 S 1, 2, 5–8
* `OoeLVBG/Teilzeit`: § 25a Abs 6 S 2–4, Abs 9 S 1, 4, 5
* `TirStrG`: § 18 Abs 1 S 1, § 23 Abs 4 S 2, 3, § 29 Abs 1 S 2, § 46 Abs 2 S 2, 3, § 48 Abs 1 S 1, Abs 3 S 2, 3, Abs 6 S 2
* `GutsAG/Ersatz`: § 30 Abs 3 S 3, § 31 Abs 1 S 1, 3, 4
* `TAG`: § 46 Abs 1 S 2, 3, Abs 8 S 2–4

**K3-3 `OoeLVBG/Teilzeit.lean` `imAlter`/`teilzeit`: unmögliche Eingabe ergibt Anspruch.** Liegt der Stichtag vor der Geburt, ist er auch vor dem Schuleintritt, also `zuGewaehren`. § 25a Abs 3: „zur Pflege oder Betreuung … eines eigenen Kindes“. Die Schwesterfunktion `OoeBeamteG.Teilzeit.zeitlich` sagt dann `nein`.
Vorschlag: vor der Geburt `none` oder `nein`; Beispiel dazu.

**K3-4 `OoeLVBG/Zeitwertkonto.lean` `zeitwertzulage`: offensichtlich widersinniges Ergebnis ohne Spannung.** § 25c Abs 6: „des auf eine Wochenstunde entfallenden jeweiligen Monatsbezugs mit der Anzahl der Ausgleichswochenstunden multipliziert mit 4,33“. Wörtlich gerechnet: 4.000 Euro bei 40 Stunden, 10 Ausgleichsstunden ergeben 4.330 Euro Zulage, neben dem Teilzeitbezug. Der Monatsbezug je Wochenstunde ist schon ein Monatswert; der Faktor 4,33 zählt die Wochen ein zweites Mal. Die Rechnung folgt dem Wortlaut, das gehört aber offengelegt.
Vorschlag: `## Spannungen` und `offen` oder beide Lesarten; Materialien ansehen.

**K3-5 Übersichtsseiten, fehlende Zeilen** (die fünf wichtigsten):
1. Fristen: Dienstwohnung nach vorzeitiger Auflösung, 3 bzw. 14 Tage (§ 27 GutsAngG).
2. Fristen: Austritt mit Abfertigung spätestens 3 bzw. 2 Monate vor Ende der Karenz (§ 22a Abs 3, 4 GutsAngG).
3. Fristen: Oö. Vertragsbedienstete, Karenz statt Teilzeit binnen einer Woche (§ 25a Abs 7 Oö. LVBG). Für Beamte (§ 67 Abs 6 Oö. LBG) steht die Zeile schon auf main.
4. Altersgrenzen: Oö. Vertragsbedienstete, Teilzeit fürs Kind bis 8 (§ 25a Abs 3); die Beamtenzeile gibt es.
5. Altersgrenzen: Sprengmittel erst ab 21, Schießmittel ab 18 (§ 4 SprengmG).
Eine Betragsübersicht ist nicht nötig: keine jährlichen Alltagsbeträge.

## K4

* **K4-1** `frage_treibhausgas_strafe`: „Ja, wenn die unterlassene Prüfung zu den schwereren Verstößen … zählt“. § 7 Abs 1 Z 1 lit b nennt sie ausdrücklich. „wenn“ streichen.
* **K4-2** Frage zu § 51a Oö. LVBG: „Nein, …, wenn … und keine Ausnahme passt“. Richtig: „Das kommt darauf an.“
* **K4-3** `site/beitraege/befunde/APneu.md`: „Das Modell lässt das offen“ (Dienstwohnung) und „nach dieser Lesart“ (Sprengmittel) reden über das Modell. Bei der Dienstwohnung fehlt „bei zwei Monaten Verlängerung“.
* **K4-4** Fristenzeile Tirol § 23 Abs 2: „hier nicht geprüft, früher handeln“, obwohl `vorstellungRechtzeitig` das Wochenende verschiebt. Es fehlt: bei der Behörde einbringen, nicht beim Obmann.
* **K4-5** Fristenzeile § 34 GutsAngG: „wegen Entlassung oder Austritt“ lässt den Rücktritt (§ 31) weg.
* **K4-6** Zu viele Fragen. Nützlich sind: Dienstwohnung, Klagefrist, Entlassungsentgelt, Karenzaustritt, Gastvertrag, Beschäftigungsrecht, Teilzeit, Bildungskarenz, Folgebeschäftigung, Gemeindebeitrag, Erstattung, Bewilligung. Weg können: `frage_tat_vor_2010`, `frage_treibhausgas_strafe`, `…_keine_mindeststrafe`, `…_neue_verordnung`, `frage_befristung_fuenf_jahre` und die meisten der sechs Rechnungshof-Fragen (Amtszeit, Großvorhaben, Klubauftrag).

## Wortvergleich

| Funktionen | Stelle | Ergebnis |
|---|---|---|
| `alterNachVollendung`, `anspruchAbs1`, `maxRaten`, `ratenBeginn`, `halbeCent`, `austrittRechtzeitig` | § 22a GutsAngG | stimmt |
| `mannBerechtigtZumAustritt` | § 22a Abs 4, 5 | K2-2 |
| `raeumungNachTod`, `raeumungNachAufloesung`, `verlaengerungMoeglich`, `hoechstMonate`, `sterbeEntgeltCent` | §§ 21, 23, 27 | stimmt (§ 27 gegen das Zitat im Kopf) |
| `sofortOhneAbzugCent`, `restCent`, `ruecktritt…`, `ruecktrittsErsatzCent`, `klageRechtzeitig` | §§ 29–31, 34 | stimmt |
| `zuErteilen`, `erloschen`, `privatstrasse`, `beseitigungAufzutragen`, `vorzeitigerBeginnUntersagen`, `winterdienstVerzichtbar`, `pruefAbstandJahre` | §§ 44, 46, 48, 74b Tir. StrG | stimmt |
| `mindestbeitragProzent`, `zustimmungGenuegt`, `gueterwegWirksam`, `vorstellungRechtzeitig`, `erstattungCent`, `vollversammlung…`, `vertretungZulaessig`, `angenommen` | §§ 18, 20, 23, 26, 28 | stimmt |
| `verlaesslichkeit`, `anspruchSprengmittelschein`, `befristungEingehalten`, `gerichtlich`, `verwaltung` | §§ 4, 5, 24, 43, 44 SprengmG | stimmt |
| `strafrahmen` | § 7 FGasG | stimmt (Beträge, Verweis offen) |
| `verkaufsverbot` | § 6b | Wortlaut stimmt; K2-1 |
| `fassung`, `gastvertrag`, `gilt`, `fiktiv…` | §§ 41, 46 TAG | stimmt |
| `monatlicheGewaehrleistung`, `aufloesungZulaessig`, `abholfristEnde` | §§ 8, 18, 21 TAG | stimmt |
| `teilzeit` | § 25a Oö. LVBG | K3-3; sonst wie § 67 Oö. LBG (dort heißt der Abs 4 „aus wichtigen dienstlichen Gründen“, hier nicht) |
| `genehmigung`, `beitraegeAusgesetzt`, `konsumations…`, `restAuszahlung` | § 25c | stimmt |
| `zeitwertzulage` | § 25c Abs 6 | wörtlich, K3-4 |
| `gewaehrbar` | § 48a | stimmt |
| `aufnahme`, `vorrueckung`, `untersagt`, `ersatz` | §§ 3, 11, 22, 64a, 51a | stimmt |
| Kärnten / OÖ Rechnungshof: Schwelle, acht Wochen, Altersende, 6 Monate, Stellungnahme | §§ 3, 10, 15 K-LRHG; §§ 4, 6, 11 Oö. LRHG | stimmt |

## Stichprobe und Werkzeuge

* Sechs „behobene“ Funde stehen im Code (`mindestalter21`; Klubsperre am Tag selbst `offen`; Wiederbestellung Freitag/Samstag; `untersagt` gibt `none`; Frühjahr 2020 bei der Vorstellung; `hoechstesEnde` über drei Monate `none`). Die Felder `unter21`/`ausnahme` sind laut Nachtrag ersetzt.
* `hinweise.py` 0/0; `zitate.py --offline` OK (34 Dokumente ohne Text); `kernlogik.py` 0 harte Verstöße; doppelte Sätze: keine Ausgabe.
* `stand/`: nur Zugänge.
* Fassungen am 2. 1. 2027: §§ 25a, 25c, 22 Oö. LVBG unverändert.
* VwGH Ra 2026/07/0122 (L02, Jahresfrist ab Rechtskraft) und RS0028477 bestätigt.

## Nicht geprüft

Übrige Rechtsprechungszitate (darunter 9 ObA 77/22x, RS0028184, RS0028296); Art 193 AEUV; Materialien zu § 25c; § 29 Tir. StrG am Text; § 3 Abs 5 K-LRHG, § 13 K-LRHG, §§ 2, 8, 9 Oö. LRHG am Text; Fassungen ab 2027 der übrigen Gesetze (Abfragen ohne Ergebnis oder nicht gemacht); kein Build, keine Mutation, kein Gate.
