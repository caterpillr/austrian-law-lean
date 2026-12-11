# Semantisches Review vom 11. Dezember 2026: PR #738 (pzauner), AP 177 Teil 6: Wertungsfelder in ABGB/Adoption, ABGB/AdoptionEnde und DSG/Grundrecht, mit Aufrufern in IFG, LFG und UIG

Geprüft nach `AGENTS.md` (Abschnitte 3 und 4, besonders 3.2 Wertungen) und `.agents/skills/semantische-pruefung/SKILL.md`; Muster in Gliederung und Strenge: `reviews/2026-12-11-pr647-wertungen-teil5.md` und `reviews/2026-12-11-pr626-wertungen-teil4.md`. Gegenstand: Branch `pr738` (Commit `dfa6b12` von pzauner, Merge `8c3c971` mit `main`), lokal. `git diff main...pr738` zeigt **dreizehn Dateien** (3183 Zeilen neu, 432 weg), alle unter `AustrianLawLean/`: `ABGB/Adoption`, `ABGB/AdoptionEnde`, `DSG/Grundrecht`, `DSG/Beschraenkung` (eine Zeile im Kopf), `IFG/Geheimhaltung`, `IFG/Pflicht`, `IFG/Zugang`, `LFG/Betrieb`, `UIG/Schranken` sowie die Aufrufer `Faelle/Drohnen`, `Faelle/Informationsbegehren`, `Faelle/Stiefkindadoption` und `Fragen/Adoption`. `main` hat sich seit dem Merge nicht bewegt.

Die Funde sind im Arbeitsbaum behoben, soweit sie sich in der Sache klären ließen (geändert wurden zwei Absätze in Modulköpfen: `DSG/Beschraenkung.lean` und `IFG/Geheimhaltung.lean`; kein Code, keine Beweise; keine git- oder gh-Aktion). Was offen bleibt, steht unter „Issue-Kandidaten“.

## Gesamturteil: übernehmen (mergen: ja), mit zwei kleinen Prosa-Korrekturen

Der Verhaltenserhalt ist **belegt**. Für alle geprüften Eingaben mit entschiedenen Werten (`ja`/`nein`, Tatsachen) liefert jede geänderte Funktion dasselbe Ergebnis wie auf `main`: rund **13,0 Millionen Vergleiche** alt gegen neu in neun Modulen, **null Abweichungen** (Tabelle unten). Die Umstellung auf dreiwertige Eingaben ist korrekt (ein entschiedenes Ergebnis bleibt bei jeder Verfeinerung), monoton und exakt (jeder Offen-Ausgang besitzt zwei verschiedene Ergebnisse unter den entschiedenen Verfeinerungen): bei rund 3,8 Millionen Eingaben und rund 18 Millionen entschiedenen Verfeinerungen **keine einzige Abweichung**. Eine absichtlich falsche Vergleichsfunktion (Offen wird zu `nein` bzw. `zulaessig`) wird von demselben Prüfstand mit Tausenden Abweichungen erkannt, der Prüfstand ist also scharf.

Regel 3.2 ist eingehalten: Alle umgestellten Wertungsfelder haben nur `.offen` als Voreinstellung (kein `Wertung := .ja` oder `.nein`, kein `Bool := true/false` für ein umgestelltes Feld); ein feststehender Mangel schlägt ein offenes Element (Kleene: `Lage.bewilligbar`, `widerrufbar`, `aufhebbar`, `beurteile`, `pruefeDatenschutzNebenUIG`, `geheim`); die Reihenfolge der Prüfstufen ist erhalten (entschieden an Zahlen, siehe unten); Offen liest sich nirgends als „zulässig“, „frei“ oder „bewilligbar“ (`Lage.offen_nie_bewilligbar`, `beurteile_offen_nie_zulaessig`). Die Docstrings sagen genau, was bewiesen ist; nur die **PR-Beschreibung** behauptet für `IFG.Pflicht`, `IFG.Zugang` und `LFG.Betrieb` den vollen Satz `_entschieden`/`_monoton`/`_bestimmt_bleibt`/`_exakt`, bewiesen sind dort drei von vier (siehe Fund 3.1).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1 (nur die PR-Beschreibung), Klasse 4: 4 (2 behoben).

## Werkzeuge und Quellen

* **Diff Datei für Datei gelesen** (alle dreizehn), je Funktion alt (`git show main:<Datei>`) gegen neu.
* **Alt gegen neu, maschinell** (Scratchpad `/tmp/claude-1000/-home-hsy-p-austrian-law-lean/9e919411-d247-467b-b049-7f084630e9a9/scratchpad/rv738/`, nichts im Repo): die Dateien von `main` wurden unter den Namensräumen `GrundrechtAlt`, `GeheimhaltungAlt`, `PflichtAlt`, `ZugangAlt`, `BetriebAlt`, `AdoptionAlt`, `AdoptionEndeAlt` und `SchrankenAlt` übersetzt (`mk.py`) und mit den PR-Fassungen in einer Datei verglichen (`cmpDsg.code`, `cmpIfg.code`, `cmpAdopt.code`, `cmpUig.code`, ausgeführt mit `lake env lean` über `tools/begrenzt.sh`; Ergebnisse sind `Repr`-Vergleiche für Aufzählungstypen, `Wertung.ofBool` für Bool gegen `Wertung`). Dreiwertig geprüft: **Korrektheit** (nicht-offenes Ergebnis ändert sich bei keiner entschiedenen Verfeinerung), **Exaktheit** (offenes Ergebnis hat unter den entschiedenen Verfeinerungen mindestens zwei verschiedene Ergebnisse), **Monotonie** (Einzelschritt `offen` → `ja`/`nein` ändert ein nicht-offenes Ergebnis nicht) und „offen bei entschiedener Eingabe“ (darf nie vorkommen).

  **Entschieden, alt gegen neu (alle Abweichungen: 0):**

  | Funktion | Eingaben | Vergleiche |
  |---|---|---|
  | `DSG.Grundrecht`: `beurteile` (Repr), `interesseBesteht`, `verwendungZulaessig`; `LFG.Betrieb.aufnahme` (beide `betriebZulaessig`); `UIG.pruefeDatenschutzNebenUIG` | alle 2 048 (Datum, Eingriff) mit entschiedenen Werten (8 × 2⁸); UIG zusätzlich 7 Kernlagen × 3 `abs4` × 3 Personenlagen je Paar | 139 264 |
  | `IFG.Geheimhaltung`: `geheim`, `geheimPrivat` (beide `wettbewerb`), `grundVorhanden`, `Z7.interesseBetroffen`, `Z7.erfuellt` | alle 2¹⁴ Bool-Belegungen × 9 Personenbezüge (kein, 8 entschiedene `Datum`) = 147 456 Lagen, je 6 Funktionen | 884 736 |
  | `IFG.Pflicht.pflicht` | 3 000 zufällige Lagen × 7 Stellen × 2 Stichtage × 2 × 3 × 2 | 504 000 |
  | `IFG.Zugang.entscheide` | 300 zufällige Lagen × alle 2¹¹ Bool-Belegungen des Begehrens × 7 Stellen | 4 300 800 |
  | `ABGB.Adoption`: `Ausnahme.vorliegt`, `einwilligungVertreter`, `Zustimmungsberechtigter.stand` und `Stand.genuegt`, `Anhoerung.recht` | vollständig: 128, 4, 640, 64 Eingaben | 1 476 |
  | `ABGB.Adoption.Lage`: `hindernisse`, `bewilligbar`, `offeneHindernisse = []`, `zustimmungsHindernisse`, `beziehungsHindernisse`, `eheHindernisse` | 1 000 000 zufällige Lagen (107 129 bewilligbar, 892 871 mit Hindernis; Alter, Ehe, Beziehung, 0 bis 3 Zustimmungsberechtigte, alle Wertungen entschieden) | 6 000 000 |
  | `ABGB.AdoptionEnde`: `widerrufsgruende`, `widerrufsgruendeWortlaut`, `widerrufbar`, `widerrufbarWortlaut`, `aufhebungsgruende`, `aufhebbar` | alle 1 536 `WiderrufLage` und alle 768 `AufhebungLage` | 9 984 |
  | `ABGB.AdoptionEnde.beendigungZulaessig` | alle 1 536 × 768 Paare | 1 179 648 |

  Zusammen **13 019 908 Vergleiche, 0 Abweichungen.**

  **Dreiwertig (Korrektheit, Exaktheit, Monotonie; alle Abweichungen: 0):**

  | Funktion | Eingaben (davon Offen-Ausgang) | entschiedene Verfeinerungen (je Funktion) |
  |---|---|---|
  | `Grundrecht.interesseBesteht` | 27 (7) | 64 |
  | `Grundrecht.beurteile`, `verwendungZulaessig`, `Eingriff.beschraenkungZulaessig`, `LFG.Betrieb.aufnahme true`/`false` | alle 118 098 Paare (27 `Datum` × 4 374 `Eingriff`); offen: 32 120, 14 214, 40 554, 14 214, 0 | 2 097 152 |
  | `IFG.Geheimhaltung`: `geheim`, `geheimPrivat false`/`true`, `Lage.grundVorhanden` | je 458 752 (14, 14, 0, 56) | je 1 064 960 |
  | `IFG.Pflicht.pflicht`, `IFG.Zugang.entscheide` | je 150 000 zufällige Fälle (je 1) | 348 337 und 348 342 |
  | `UIG.pruefeDatenschutzNebenUIG` | 93 786 (26 614): 7 Kernlagen × 29 Personenlagen × 231 `Eingriff` × 2 `abs4` | 728 160 |
  | `ABGB.Adoption`: `Lage.bewilligbar`, `Zustimmungsberechtigter.stand`, `Ausnahme.vorliegt` | 300 000 (16 155), 449 573 (18 285), 100 193 (2 780) | 741 663, 539 624, 120 162 |
  | `ABGB.Adoption.Lage.hindernisse` (Monotonie: feststehende Hindernisse gehen unter Verfeinerung nie verloren; entschiedene Verfeinerungen haben nie offene Hindernisse) | 580 128 Einzelschritte | 0 verlorene, 0 offene |
  | `ABGB.AdoptionEnde`: `widerrufbar`, `widerrufbarWortlaut`, `aufhebbar` | alle 2 304 (252), 2 304 (180), 3 888 (672) | 3 072, 3 072, 12 288 |
  | `ABGB.AdoptionEnde.beendigungZulaessig` | 155 520 (8 960): 40 `WiderrufLage` × alle 3 888 `AufhebungLage` | 651 264 |

  **Negativkontrollen:** `Grundrecht.beurteile` mit „Offen → zulässig“ ergibt 32 120 Verstöße gegen die Korrektheit und 54 278 gegen die Monotonie; `AdoptionEnde.widerrufbar` mit „Offen → nein“ ergibt 252 und 252. Der Prüfstand ist scharf.

  *Methodenhinweis:* Ein erster Lauf von `IFG.Zugang.entscheide` zeigte 307 200 „Abweichungen“. Ursache war nur der Zeilenumbruch der `Repr`-Ausgabe (der Namensraum `…Alt` ist drei Zeichen länger); mit einzeiliger Ausgabe (`Format.pretty` mit Breite 10⁶) sind es 0, ebenso bei allen anderen Läufen (Wiederholung).
* **Normtexte** (`tools/ris.py`, Fassung 11.12.2026): ABGB §§ 24, 195, 196, 200, 201, 203, DSG § 1 und IFG § 6 im Wortlaut gelesen und mit allen vom PR neu hinzugefügten Wortlautzitaten verglichen (alle stimmen; Fund 4.2 betraf eine Quellenangabe). `tools/zitate.py` über die dreizehn Dateien: **39 „nicht gefunden“, auf `main` 38**; die 38 sind Rechtssatz- und Entscheidungszitate (bekannter Fehlalarm), das eine neue ist `Faelle/Stiefkindadoption.lean:104` („ohne einen Grund zu nennen“), ein Zitat aus dem Sachverhalt desselben Moduls (Zeile 17), kein Normzitat.
* **Rechtsprechung:** Die vom PR **neu** eingefügten Zeilen enthalten keine neuen Rechtssatz- oder Entscheidungszitate, nur zwei Aktenzeichen in Docstrings bereits vorhandener Befunde (VwGH Ra 2026/09/0019 in `IFG/Geheimhaltung`, Ra 2022/10/0063 in `UIG/Schranken`); beide stehen unverändert auf `main`. Die RIS-Angaben in den Köpfen stehen auf `main` und wurden früher geprüft.
* **PR-Beschreibung** (`gh pr view 738`, nur lesend): Abgleich in (e).
* **Code-Namen:** `verify/check_links.sh` löst alle Verweise auf (siehe Gate).
* **Aufrufer** (`grep` im ganzen Repo außer `reviews/`): Neben den dreizehn Dateien nennen nur `site/grundrechte.json` (Eintrag `DSG.Grundrecht.beurteile`) und `PLAN.md` geänderte Namen; die übrigen Treffer von „Betrieb“ und „Aufnahme“ in `AWG/Betrieb`, `KflG/Konzession` und `KSchG/Geltungsbereich` sind andere Bezeichner. `interesseBestehtFestgestellt` (entfernt) hat im ganzen Repo keinen Aufrufer mehr. Der Voll-Build bestätigt: keine unbehandelten Aufrufer.
* **Grundrechte-Karte:** `python3 tools/grundrechte_karte.py --pruefen` → „OK: 0 Fehler“ (nur die bekannten Hinweise zu 28 modellierten Einträgen ohne Frage/Fall/Praxisfall); der Eintrag für `DSG/Grundrecht` in `site/grundrechte.json` bleibt gültig.
* **Gate** nach den Korrekturen: Ergebnisse am Ende.

## Die Prüfaufträge

### (a) Verhaltenserhalt und die beschriebenen Verhaltensänderungen

Entschieden bleibt alles gleich (Tabelle oben). **Gewollte Verhaltensänderungen** (alle in Köpfen, Docstrings und Beispielen offengelegt):

1. `LFG.Betrieb.aufnahme` nimmt `(betriebZulaessig : Bool) (d : Datum) (e : Eingriff)` statt `Beurteilung`. Der einzige Aufrufer `Faelle/Drohnen.lena_aufnahme` ist angepasst und um den Fall `datenschutzOffen` ergänzt. Ergebnis auf entschiedenen Eingaben: unverändert (siehe Tabelle).
2. `Grundrecht.Datum` und `Eingriff`: Felder wechseln von erforderlichen `Bool`-Feldern auf `Wertung := .offen`. Wer Strukturen mit `{ … := true }` schreibt, muss auf `.ja`/`.nein` umstellen (die vier Aufrufer sind angepasst; der Build bestätigt: keine weiteren).
3. `interesseBestehtFestgestellt` entfällt (keine Aufrufer). `Beurteilung.offen`, `Einwilligung.ersetzbarkeitOffen`, `Stand.ersetzbarkeitOffen`, `Ergebnis.offen` (IFG), `Pflicht.offenGeheimhaltung`, `Ausgang.offenGeheimhaltung` und `Aufnahme.datenschutzOffen` sind neue Konstruktoren: Wer die Typen mit `match` ohne Platzhalter auswertet, muss den neuen Fall behandeln (im Repo behandelt).
4. `Faelle/Stiefkindadoption`: `anliegenLeiblichenKindes := .nein` ist eine **neue ausdrückliche Annahme** (vorher stilles `false` aus der Voreinstellung); sie steht im Docstring der Lage. Ebenso `weigerungGerechtfertigt := .nein` (Sachverhalt: „ohne einen Grund zu nennen“) und `wohlUndBeziehung := .ja`.

### (b) Wertungen (AGENTS.md 3.2)

* **Voreinstellungen:** Alle 22 Strukturfelder (7 in `Adoption`, 5 in `AdoptionEnde`, 10 in `Grundrecht`) haben `.offen`; der 23. Fall, `einwilligungVertreter … (weigerungGerechtfertigt : Wertung)`, ist ein Parameter ohne Voreinstellung. Es gibt keine `Wertung := .ja`/`.nein` und kein `Bool := true/false` für ein umgestelltes Feld.
* **Feststehender Mangel schlägt Offen (Kleene):** `Lage.bewilligbar` ist `nein`, sobald ein feststehendes Hindernis besteht (`unter25`, `nichtEntscheidungsfaehig`, fehlende Zustimmung, `Antrag.eheHindernisse` mit `Ausnahme.vorliegt = nein`), auch wenn Wertungen offen sind (`variante_zu_jung` zeigt es mit `wohlUndBeziehung := .offen`); `widerrufbar`/`aufhebbar` sind `ja`, sobald ein feststehender Grund besteht; `beurteile` meldet bei `interesseBesteht = nein` zuerst `keinGeheimhaltungsanspruch`; `pruefeDatenschutzNebenUIG` stellt „kein schutzwürdiges Interesse“ vor `offenDatenschutz`. Der Lauf bestätigt jeweils die Kleene-Eigenschaft (Korrektheit 0 Abweichungen).
* **Reihenfolge der Prüfstufen:** In `IFG.Zugang.entscheide` unverändert (Recht → Zuständigkeit → Formmangel privat → Missbrauch/Beeinträchtigung → Geheimhaltung); die vollständigen Vergleiche mit allen 2¹¹ Belegungen und sieben Stellen belegen es. `Lage.hindernisse` hat dieselbe Reihenfolge der Teillisten wie auf `main` (Listen gleich als `Repr`).
* **Offen wirkt nirgends wie „ja“ oder „zulässig“:** `Stand.genuegt .ersetzbarkeitOffen = false` (zu Recht: beide möglichen Entscheidungen genügen mangels gerichtlicher Ersetzung nicht); `Lage.offen_nie_bewilligbar`; `beurteile_offen_nie_zulaessig`; `Eingriff.beschraenkungZulaessig` offen bei offener Zustimmung ohne `zustimmung = ja`; `verwendungZulaessig_exakt` und `aufnahme_exakt` verhindern das frühere stille „zulässig bei privater Zustimmung und offenem Interesse“ (so die Beschreibung; im Lauf bestätigt: `aufnahme true` hat bei 14 214 Eingaben ein offenes Ergebnis, ohne Verstoß).
* **Verbleibende `Bool`-Parameter** sind in `Adoption`, `AdoptionEnde` und im Kopf von `IFG/Geheimhaltung` offengelegt. Sie sind keine Mängel dieses PR, aber teils Wertungen im Sinne von 3.2 (Fund 4.3).

### (c) Docstrings, Modulköpfe, `site/module.md`

* Die neuen Absätze „Wertungen (AP 177)“ in `ABGB/Adoption`, `ABGB/AdoptionEnde` und `DSG/Grundrecht` stimmen mit dem Code überein: sieben, fünf und zehn Felder; Aufzählung der Sätze und Funktionen; Zeile für Zeile verglichen. Der Kopf von `DSG/Grundrecht` sagt zu Recht, dass `DSG.Beschraenkung.Lage.istBeschraenkung` bei offener `zustimmung` wie „nicht ja“ behandelt wird und deshalb nicht monoton ist (stimmt; so in `DSG/Beschraenkung` auch geschrieben).
* Alle neuen `Wertungsannahme`-Zeilen in `Faelle/Stiefkindadoption`, `Fragen/Adoption`, `Faelle/Drohnen` und `Faelle/Informationsbegehren` nennen die Annahmen ausdrücklich; die Fragen beginnen mit „Ja.“/„Nein.“ bzw. nennen das Ergebnis `Wertung.offen` (Frage `frage_vater_verweigert`: „Nein.“, belegt mit `.nein`, `.ja` und offener Variante `Stand.ersetzbarkeitOffen`).
* `site/module.md` und `PLAN.md` sind absichtlich nicht angefasst (Maintainer-Vorgabe laut Beschreibung). Die Beispielsätze in `site/module.md` für die neun Module (zum Beispiel `ohne_grund_keine_geheimhaltung`, `unter_25_nie_bewilligbar`) existieren weiter (Gate: `check_links` grün). Nach dem Merge nachzutragen: Zeilen und Zahlen in `site/module.md`, Stand in `PLAN.md`, `stand.json`; im Kopf von `Grundlagen/Wertung.lean` die Aufzählung der noch offenen Module.

### (d) Code-Schrift

`verify/check_links.sh` grün (Gate). Die neuen Wörter in Code-Schrift sind echte Namen (`Wertung.offen`, `Stand.ersetzbarkeitOffen`, `Lage.offeneHindernisse` und so weiter); Namen wie `Z7.personenbezogen` und `Aufnahme.datenschutzOffen` sind Deklarationen.

### (e) Beschreibung des PR

* **Zahlen:** „23 Wertungen“ (8 + 5 + 10) stimmt (22 Strukturfelder und ein Parameter, siehe (b)); „13 `.lean`-Dateien“ stimmt; „Schließt #685 und #574, teilweise #669, Verweis #672, #675 bleibt offen“ passt zum Code (nur `Beschraenkung.istBeschraenkung` bleibt unmonoton).
* **Sätze:** Die genannten Sätze existieren (alle in Frage kommenden Namen per `grep` geprüft: `Eingriff.beschraenkungZulaessig_*`, `verwendungZulaessig_*`, `beurteile_*`, `interesseBesteht_*`, `geheim_*`, `geheimPrivat_*`, `pflicht_*`, `entscheide_*`, `aufnahme_*`, `verwendungZulaessig_konsistent_beurteile`). **Nicht** vorhanden sind `_entschieden` für `geheimPrivat`, `pflicht`, `entscheide` und `aufnahme` (siehe Fund 3.1) sowie jeder Satz zu `UIG.pruefeDatenschutzNebenUIG` über das vorhandene `personenDatenLage_grundVorhanden_mono` hinaus.
* **Die Zahlen aus den Gegenproben der Beschreibung** (118 098 Paare, 5 184 + 192 IFG-Konstellationen, 3 776 Vergleiche) bestätigen meine unabhängig gewählten Läufe (Tabellen oben, rund 13,0 Millionen entschiedene und 3,8 Millionen dreiwertige Eingaben); die Beschreibung ist in diesem Punkt eher zu vorsichtig.
* „6/6 Gates“ und „2767 Jobs“: Nach dem Merge mit `main` sind es 2 779 Jobs (Gate unten), kein Widerspruch.
* Nicht zu beanstanden: `Gemini 4 Neon` als Autor und der Hinweis „Commit bewusst unsigniert“ stehen offen in der Beschreibung.

## Funde

### Klasse 1

Keine.

### Klasse 2

Keine.

### Klasse 3

**3.1 Die PR-Beschreibung nennt für `IFG.Pflicht`, `IFG.Zugang` und `LFG.Betrieb` den Satz `_entschieden` mit, bewiesen sind dort nur `_monoton`, `_bestimmt_bleibt`, `_exakt`.** Unter Punkt 3 steht: „Nachgewiesene Eigenschaften (`_entschieden`, `_monoton`, `_bestimmt_bleibt`, `_exakt`) … `IFG.Pflicht` (`pflicht_*`), `IFG.Zugang` (`entscheide_*`) und `LFG.Betrieb` (`aufnahme_*`)“. `pflicht_entschieden`, `entscheide_entschieden`, `aufnahme_entschieden`, `geheimPrivat_entschieden` gibt es nicht; `UIG.pruefeDatenschutzNebenUIG` hat gar keinen der vier Sätze. Die **Docstrings und Köpfe** im Code sagen es richtig (`IFG/Pflicht`: „Monotonie, Bestimmtheitserhalt und Exaktheit … sind bewiesen“; `LFG/Betrieb`: ebenso mit drei Namen), und der Verhaltenserhalt ist in meinen Läufen belegt (Tabelle oben: 4 300 800 Vergleiche bei `entscheide`, 504 000 bei `pflicht`, 139 264 bei `Betrieb`/UIG, alle 0). Es ist also keine Änderung am Code nötig, nur die Beschreibung (Commit-Text nach dem Merge) enthält mehr, als der Beweis hergibt. Nicht behoben, weil die Beschreibung nicht im Repo liegt; die Rückmeldung unten weist darauf hin, die Frage nach einem allgemeinen Satz steht unter „Issue-Kandidaten“.

### Klasse 4

**4.1 `DSG/Beschraenkung.lean` Kopf, Zeile 27: der geänderte Satz widerspricht sich im Wortlaut.** „Das Modul ändert `DSG.Grundrecht` nicht: Dessen `Eingriff` wurde in AP 177 Teil 6 … umgestellt, während `Lage.istBeschraenkung` …“. Ein Modul ändert `DSG.Grundrecht` ohnehin nicht, gemeint ist: Dieses Modul bleibt unverändert, obwohl `Eingriff` dreiwertig wurde; offen bleibt `istBeschraenkung` bei offener `zustimmung`. **Behoben** (nur Prosa): „Dieses Modul bleibt in AP 177 Teil 6 unverändert, obwohl `DSG.Grundrecht.Eingriff` dort auf dreiwertige Wertungen umgestellt wurde. Offen bleibt hier ein Punkt: `Lage.istBeschraenkung` behandelt eine offene `zustimmung` wie eine nicht erteilte und ist deshalb bei Verfeinerung nicht monoton (Kandidat für ein Folge-Issue zur Angleichung).“

**4.2 `IFG/Geheimhaltung.lean` Kopf, „Annahmen“: das Zitat „überwiegend“ in Z 7 ist keine wörtliche Stelle.** § 6 Abs 1 Z 7 lautet „im überwiegenden berechtigten Interesse eines anderen“, die Abwägung selbst steht im letzten Satz von Abs 1 („Zu diesem Zweck sind alle in Betracht kommenden Interessen … gegeneinander abzuwägen“). **Behoben:** „… ob die Interessenabwägung (§ 6 Abs 1 letzter Satz; „im überwiegenden berechtigten Interesse eines anderen“ in Z 7) zugunsten der Geheimhaltung ausgeht …“.

**4.3 Verbleibende `Bool`-Felder mit Voreinstellung, die Wertungen im Sinne von 3.2 sind (offengelegt, nicht Teil dieses PR).** In `IFG/Geheimhaltung`: `Z7.ueberwiegt : Bool := false` und `Lage.erforderlichUndVerhaeltnismaessig : Bool := false` (die beiden Abwägungswertungen aus § 6 Abs 1 Z 7 und letzter Satz: „überwiegend“, „erforderlich und verhältnismäßig“) sowie `wettbewerb`; in `IFG/Pflicht`: `Information.interesseAngenommen := true`; in `ABGB/Adoption`: `Annehmender.entscheidungsfaehig := true`, `Ausnahme.anderer_nicht_imstande := false`, `Zustimmungsberechtigter.aeusserungDauerhaftUnfaehig := false`; in `AdoptionEnde`: `annehmenderNichtEntscheidungsfaehig := false`. Die Köpfe nennen sie ausdrücklich als `Bool`-Parameter und verweisen auf #672 (Fähigkeits- und Äußerungsparameter). Die beiden Abwägungswertungen in `IFG/Geheimhaltung` sind aber keine Fähigkeitsparameter, und `ueberwiegt := false` entscheidet stillschweigend gegen die Geheimhaltung (der Ausgang `frei` hängt daran). Siehe Issue-Kandidat 1.

**4.4 `UIG.pruefeDatenschutzNebenUIG` hat keine eigenen Sätze zu Monotonie und Exaktheit.** Der PR beweist nur `personenDatenLage_grundVorhanden_mono` und den Befund `datenschutz_offen_bei_offener_lage`; meine Läufe über 93 786 Eingaben mit 728 160 entschiedenen Verfeinerungen zeigen keine Abweichung (siehe Issue-Kandidat 2).

## Gut gelöst (zur Kenntnis)

* **Trennung von feststehenden und offenen Punkten** (`Lage.hindernisse` gegen `Lage.offeneHindernisse`, `widerrufsgruende` gegen `offeneWiderrufsgruende`): Der Code sagt, was feststeht und was nicht; `bewilligbar_eq_kleene` und `widerrufbar_eq_kleene` beweisen, dass die Fallunterscheidung genau das Kleene-„oder“ der Teilprüfungen ist.
* **`verwendungZulaessig` als eigene Gesamtprüfung** statt Komposition über `beurteile`: Das beseitigt das stille „zulässig“ bei privater Zustimmung und offenem schutzwürdigem Interesse (`aufnahme_exakt` zeigt es).
* **Beispiele, die Offen und ein feststehendes Hindernis nebeneinander zeigen** (`variante_zu_jung`: Alter schlägt offene Wertungen; Stiefkindadoption: `.offen` bei ungeprüftem Anliegen, `.ja` nach Annahme).
* **Die Wertungsannahmen stehen in den Docstrings der Fälle**, nicht als stilles `false` in der Struktur: `anliegenLeiblichenKindes := .nein` ist nun eine ausgesprochene Annahme.
* **Ehrliche Offenlegung** der verbliebenen Bool-Parameter und der Nichtmonotonie von `istBeschraenkung` in den Köpfen und in der PR-Beschreibung.

## Issue-Kandidaten

Nur Fragen, die der Code nicht entscheiden kann.

### Sollen `Z7.ueberwiegt` und `Lage.erforderlichUndVerhaeltnismaessig` (IFG § 6 Abs 1) `Wertung` mit Voreinstellung `.offen` werden?
**Frage:** Beide Felder sind `Bool := false` und tragen die Abwägung nach § 6 Abs 1 Z 7 („überwiegenden berechtigten Interesse“) und letzter Satz („erforderlich und verhältnismäßig“). `AGENTS.md` 3.2 verlangt für Wertungen `Wertung` mit `.offen` als einzige Voreinstellung; mit `false` fällt der Ausgang stillschweigend auf `frei`. Soll `IFG.Geheimhaltung` die Abwägung dreiwertig machen (mit `Ergebnis.offen` an dieser Stelle, wie schon bei `Z7.personenbezogen`), oder gilt die Abwägung hier als Aufruferparameter mit ausdrücklicher Annahme am Ergebnis? Betrifft auch `IFG.Pflicht.Information.interesseAngenommen := true` und `IFG.Zugang.Begehren.wettbewerb`.

### Soll `UIG.pruefeDatenschutzNebenUIG` (und `IFG.Pflicht`, `IFG.Zugang`, `LFG.Betrieb`) einen Lean-Satz zu `_entschieden` bekommen, oder die Beschreibung der AP 177-Pakete die Sätze je Modul nur nennen, soweit sie bewiesen sind?
**Frage:** In Teil 5 stand dieselbe Frage zur Exaktheit (#675). Hier fehlt für vier Funktionen der Nachweis, dass die neue Funktion auf entschiedenen Eingaben das frühere Bool-Ergebnis liefert (nur Läufe, keine Sätze), und für `pruefeDatenschutzNebenUIG` zusätzlich Monotonie und Exaktheit. Soll ein allgemeiner Satz (zum Beispiel in `Grundlagen/Wertung.lean`: „Funktion `f : α → Wertung` ist genau dann Kleene-korrekt, wenn …“) die Einzelbeweise ersetzen, oder genügt der Lauf mit Beispielen?

### Soll `DSG.Beschraenkung.Lage.istBeschraenkung` bei offener `zustimmung` oder offenem `lebenswichtig` ein Ergebnis `offen` liefern (statt „nicht ja“ wie „keine Zustimmung“) und damit monoton werden?
**Frage:** Der Kopf von `DSG/Grundrecht` und der von `DSG/Beschraenkung` sagen beide, dass `istBeschraenkung` eine offene Zustimmung wie eine nicht erteilte behandelt (und bei Verfeinerung zu `ja` von „Beschränkung“ auf „keine Beschränkung“ springt). Soll die Funktion dreiwertig werden (Rückgabe `Wertung`), mit Anpassung von `beschraenkung`, `pruefeAbs4` und der Aufrufer (`#669`, Rest)? Welche Aufrufer ergeben sich?

## Rückmeldung für pzauner

Danke für den Umbau: Er ist sorgfältig, die Beschreibung ehrlich (auch die offengelegten Bool-Parameter und die Nichtmonotonie von `istBeschraenkung`), und das Wichtigste stimmt. Ich habe die alten Fassungen von `ABGB/Adoption`, `ABGB/AdoptionEnde`, `DSG/Grundrecht`, `IFG/Geheimhaltung`, `IFG/Pflicht`, `IFG/Zugang`, `LFG/Betrieb` und `UIG/Schranken` unter anderem Namen neben die neuen gelegt und gegeneinander laufen lassen: alle 2 048 entschiedenen (Datum, Eingriff)-Paare, alle 147 456 Lagen der Geheimhaltung, 4,3 Millionen Zugangs-Entscheidungen, eine Million Adoptionslagen und alle 1,18 Millionen Beendigungspaare bei der Adoption: bei entschiedenen Werten **keine einzige Abweichung** (rund 13 Millionen Vergleiche). Die Dreiwertigkeit (Korrektheit, Exaktheit, Monotonie) habe ich ebenfalls ausgezählt (rund 3,8 Millionen Eingaben, 18 Millionen entschiedene Verfeinerungen): keine Abweichung; ein absichtlich falscher Vergleich (Offen wird zu `nein` oder `zulaessig`) schlägt an, der Prüfstand ist also scharf. Die Sätze von Kleene (feststehender Mangel schlägt Offen) und die Reihenfolge der Prüfstufen stimmen. `site/grundrechte.json` und die Grundrechte-Karte bleiben gültig (`--pruefen`: 0 Fehler).

Was ich geändert habe (nur Prosa, kein Code, kein Beweis): (1) In `DSG/Beschraenkung` war der geänderte Satz im Kopf in sich widersprüchlich („Das Modul ändert `DSG.Grundrecht` nicht: Dessen `Eingriff` wurde … umgestellt“); jetzt steht dort, dass das Modul unverändert bleibt und `istBeschraenkung` bei offener `zustimmung` nicht monoton ist. (2) In `IFG/Geheimhaltung` habe ich das Zitat „überwiegend“ in Z 7 durch den Wortlaut „im überwiegenden berechtigten Interesse eines anderen“ ersetzt (die Abwägung selbst steht im letzten Satz von Abs 1).

Für die Beschreibung: bitte berichtigen, dass `_entschieden` nur für `DSG.Grundrecht`, `IFG.Geheimhaltung` (`geheim`) und die beiden ABGB-Module als Lean-Satz bewiesen ist; für `pflicht`, `entscheide`, `aufnahme` und `geheimPrivat` sind es `_monoton`, `_bestimmt_bleibt` und `_exakt`, und `UIG.pruefeDatenschutzNebenUIG` hat keinen eigenen Satz (der Verhaltenserhalt dort ist nur belegt durch Läufe). Das ist keine Änderung am Code, nur an der Beschreibung. Die Zahlen nach dem Merge (`site/module.md`, `PLAN.md`, `stand.json`) trägt die Maintainerin oder der Maintainer nach, wie von Dir vorgesehen. Ein kleiner Hinweis für Teil 7 oder ein eigenes Paket: `Z7.ueberwiegt` und `Lage.erforderlichUndVerhaeltnismaessig` in `IFG/Geheimhaltung` sind echte Abwägungswertungen mit `Bool := false`; sie gehören nach 3.2 eigentlich auf `Wertung` mit `.offen` (Issue-Kandidat 1).

## Gate (nach den Korrekturen)

Lauf nach der letzten Änderung (`tools/begrenzt.sh`, `BEGRENZT_MAX=5G`), alles grün (`GATE-OK`):

* `lake build AustrianLawLean --wfail`: Build completed successfully (2779 Jobs).
* `verify/check_sources.sh`: OK: Quellen.
* `lake env lean verify/Axioms.lean`: OK, 189 019 Deklarationen, Axiome nur `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: OK.
* `verify/check_links.sh`: OK, alle Verweise auflösbar (173 990 Einträge im Index).
* `python3 tools/grundrechte_karte.py --pruefen`: OK, 0 Fehler.
* `git diff --check` und `grep` nach `sorry`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `partial`, `#exit`, `debug.`, `IO.`, `System.`, `Process` in den hinzugefügten Zeilen: keine Treffer; keine Datei außerhalb von `AustrianLawLean/`, keine Skripte, keine Netzzugriffe.
* `git status`: geändert sind `AustrianLawLean/DSG/Beschraenkung.lean` und `AustrianLawLean/IFG/Geheimhaltung.lean` (beide unter den dreizehn Dateien des PR; nur Prosa); neu sind diese Review-Datei und `paket/PR738R.json`. Ich habe keine git- oder gh-Schreibaktion ausgeführt.
