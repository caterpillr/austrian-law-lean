# Review (zweite Durchsicht): HDG §§ 3, 47, 48 und MBFG §§ 6, 13a

Geprüft gegen die lokalen RIS-Texte (Gesetzesnummern 20008766 und 20003064) und die lokalen VwGH-Rechtssätze; keine Abfrage im RIS
oder Web, kein Lean-Build. Vorgehen: erst Gesetzestext und nur die Fragen aus `Fragen/Heer1.lean` selbst beantwortet, dann mit dem
Modell verglichen, dann die nicht gelesenen Paragraphen geprüft, zuletzt das frühere Review gelesen. Pfade liegen unter
`AustrianLawLean/`. Keine Rechtsauskunft.

## Vergleich mit den eigenen Antworten

Die fünf Fragen und alle Grenzwerte stimmen überein: Einleitung am 10. Juli 2020 rechtzeitig (außerhalb eines Einsatzes, siehe
Fund 2), 15 Tage nein und 14 Tage ja, 150 von 1.000 Euro zulässig, Beihilfe 1.500 Euro, Geltendmachung am 1. März 2019 rechtzeitig.
Sechs Monate ab 31. August 2019 enden am 29. Februar 2020, drei Jahre ab 29. Februar 2020 am 28. Februar 2023, 15/20 vH und 14/21
Tage wie im Modell. Die Unterschiede liegen in den Voraussetzungen und Texten unten.

## Funde

### 1. Klasse 2: `HDG/Strafrahmen`, `Lage.einsatz`: Einsatzrahmen auch nach dem Ende des Einsatzes

`Lage.einsatz` ist als ‚Pflichtverletzung während eines Einsatzes‘ beschrieben (Docstring von `Lage`, Kopf). `geldbussenSatz` und
`ausgangsHoechstTage` geben dafür 20 vH und 21 Tage, unabhängig davon, wann entschieden wird. § 82 Abs 3 sagt: Wird das Verfahren
erst nach Beendigung des Einsatzes eingeleitet (Z 1) oder bis dahin eingeleitet, aber nicht eingestellt oder rechtskräftig
abgeschlossen (Z 2), ‚ist dieses Hauptstück auf dieses Verfahren nicht mehr anzuwenden‘. Ebenso VwGH Ra 2014/09/0004.

Gegenbeispiel: Grundwehrdiener, Pflichtverletzung im Einsatz, Verfahren nach dem Einsatz eingeleitet.
`ausgangsverbotTage .einsatz 21` und `geldbusseZulaessig .einsatz _ 100000 20000` geben `ja`; nach § 82 Abs 3 gelten 14 Tage und
15 vH.

Behebung: `einsatz` bedeutet ‚während des Einsatzes begangen und die Entscheidung ergeht noch während dieses Einsatzes‘. Sonst wählt
man die Lage nach der Stellung des Beschuldigten (§§ 46, 51). Docstring, Kopf und Befunde anpassen, § 82 Abs 3 zitieren, ein Beispiel
für die Entscheidung nach dem Einsatz ergänzen (am besten eine kleine Funktion `lage`, die beide Eingaben liest).

### 2. Klasse 2: `HDG/Verjaehrung.bestrafungZulaessig`: § 82 Abs 1 verkehrt herum

Der Docstring beschreibt die Eingabe `einsatz` als ‚Pflichtverletzung während eines Einsatzes, § 82 Abs 1‘. § 82 Abs 1 betrifft das
Gegenteil: eine Pflichtverletzung, ‚die der Soldat vor diesem Einsatz begangen hat‘; ihretwegen ist die Einleitung während des
Einsatzes nicht zulässig. Der Abschnitt ‚Nicht modelliert‘ verweist auf `einsatz` (§ 79), also dieselbe Verwechslung.

Gegenbeispiel: Tat am 1. Februar 2021, Einsatz ab 15. Februar, Einleitung am 1. März 2021 im Einsatz. Wer die Frage des Docstrings
richtig beantwortet (nicht während eines Einsatzes begangen, `.nein`), bekommt `ja`. Ein während des Einsatzes eingeleitetes
Verfahren wegen dieser Tat ist aber unzulässig; ein früher eingeleitetes ist unterbrochen (§ 82 Abs 2). `einleitungRechtzeitig` und
`frage_einleitung_halbjahr` haben gar keine Einsatz-Bedingung.

Behebung: Eingabe neu fassen als ‚Tat vor einem Einsatz begangen und Einleitung oder Bestrafung fällt in diesen Einsatz‘:
`.nein` rechnet, `.ja` ergibt `.nein` (§ 82 Abs 1 und 2), `.offen` ergibt `.offen`. Beispiel für alle drei Fälle. In der Frage
‚außerhalb eines Einsatzes‘ ergänzen.

### 3. Klasse 2: `HDG/Strafrahmen`, Befunde: ‚das Gesetz rundet nicht‘ ist falsch

§ 77 Abs 3: ‚Beträge nach diesem Bundesgesetz sind nötigenfalls auf ganze Cent kaufmännisch zu runden.‘

Gegenbeispiel: Bemessungsgrundlage 1.010 Cent, 15 vH sind 151,5 Cent. `geldbusseZulaessig .grundwehr ⟨2022, 1, 10⟩ 1010 152` gibt
`nein`. Wird der Höchstbetrag kaufmännisch gerundet, sind 152 Cent zulässig. Ob § 77 Abs 3 auch den Höchstbetrag erfasst, ist eine
Lesart.

Behebung: Satz streichen, § 77 Abs 3 zitieren; im Fenster `vh · bg < 100 · betrag` und `100 · betrag ≤ vh · bg + 50` `offen`
antworten (beide Lesarten), mit Beispiel 151 `ja`, 152 `offen`, 153 `nein`. Das Beispiel 1001/151 bleibt `nein` (150,15 rundet auf
150). `geldbusse_ja_im_hoechstrahmen` bleibt richtig.

### 4. Klasse 2: `MBFG/Geldleistungen`, ‚Nicht modelliert‘: § 3 Abs 3 falsch beschrieben

Der Kopf nennt ‚§ 3 Abs 3 … (Anspruchsverlust bei Abbruch der Berufsförderung)‘. § 3 Abs 3 knüpft den Verlust an die vorzeitige
Beendigung des Dienstverhältnisses (§ 151 Abs 4 Z 2 und 3 BDG, § 32 Abs 2 Z 1 und 3 VBG) und an § 53 HDG (Entlassung als
Disziplinarstrafe), nicht an einen Abbruch.

Folge: Für eine entlassene Person gibt `beihilfeAnspruch .ja .nein` `ja`.

Behebung: ‚§ 3 Abs 3 (Verlust des Anspruchs auf Berufsförderung bei bestimmter vorzeitiger Beendigung des Dienstverhältnisses, auch
durch Entlassung nach § 53 HDG)‘. Dazu § 3 Abs 5 nennen (ohne Fortschrittsnachweis tritt der Bescheid außer Kraft) und § 5 Abs 3.

### 5. Klasse 3: `HDG/Strafrahmen`, Befunde und Docstring von `teilweiserEntzug`

‚Der teilweise Entzug nach § 48 Abs 2 setzt „überwiegen mildernde Umstände“ voraus‘ und ‚(nur bei überwiegenden mildernden
Umständen)‘ sagen mehr als der Text: Bei überwiegender Milderung ist *nur* teilweise zu entziehen; dass der teilweise Entzug sonst
ausscheidet, steht nicht da (§ 48 Abs 1: ‚vollen oder teilweisen‘). Der zweite Teil des Docstrings sagt selbst, dass `nein` keine
Antwort gibt. Behebung: ‚Bei überwiegenden mildernden Umständen ist nur teilweise zu entziehen; ob sonst ein teilweiser Entzug
zulässig ist, beantwortet das Modell nicht.‘

### 6. Klasse 3: `bestrafungZulaessig`: Name sagt ‚zulässig‘, andere Hindernisse fehlen

Nicht genannt sind: Unterbrechung während eines Strafverfahrens (§ 5 Abs 3), Einstellung eines Kommandantenverfahrens durch
Disziplinaranzeige (§ 62 Abs 4) oder durch Ausscheiden aus dem Präsenzstand (§ 85 Abs 7). Behebung: unter ‚Nicht modelliert‘
aufnehmen und im Docstring ‚nur die Fristen und § 82‘ sagen, oder umbenennen (`bestrafungFristgerecht`).

### 7. Klasse 3: Aussagen zu Übergang und Inkrafttreten

* `HDG/Verjaehrung`, Geltungsbeginn: ‚Übergangsrecht … § 90 … ändert an § 3 nichts‘. § 90 Abs 3 lässt für die Disziplinarkommission
  und ihre Verfahren die alte Rechtslage bis 30. September 2020 weiter gelten, also auch den alten § 3. Die 2. Dienstrechts-Novelle
  2019 nennt in § 89 Abs 3 nur § 3 Abs 4 Z 2. Behebung: ‚Für bei der Disziplinarkommission anhängige Verfahren galt bis 30. September
  2020 die alte Rechtslage (§ 90 Abs 3); geändert wurde in § 3 nur Abs 4 Z 2, den das Modell nicht rechnet.‘
* `HDG/Strafrahmen`, Kopf und `geltungsbeginn`: § 89 Abs 6 setzt nur § 47 Abs 3a in Kraft, nicht Abs 1. Das Dokument `NOR40235230`
  des ganzen § 47 gilt seit 1. August 2021; ob Abs 1 vorher anders lautete, ist nicht gelesen. So formulieren.

### 8. Klasse 4

* `einleitungRechtzeitig` gibt `ja` für eine Einleitung vor der Kenntnis (`⟨2021,5,1⟩ ⟨2021,1,1⟩ ⟨2021,2,1⟩`), was nicht vorkommen
  kann; `MBFG/Verjaehrung` antwortet in solchen Fällen `offen`. Behebung: `Datum.le kenntnis einleitung` verlangen.
* `teilweiserEntzug`: Die sechs Stunden stehen im Satz über das Eintreffen in der Unterkunft; für außerhalb Wohnende nennt der
  folgende Satz keine Zahl. `.ja 7 = .nein` setzt die Grenze auch für sie an; als Lesart nennen.
* `Lage.sonstige`: § 52 Abs 1 begrenzt auch für die anderen Soldaten die Geldbuße mit 15 vH (nicht nur Bemessungsgrundlage, wie unter
  ‚Nicht modelliert‘ steht). Ausbildungsdienst bis zum sechsten Monat fällt unter `grundwehr` (§ 83 Abs 1 Z 1 und Abs 4).
* Grenzbeispiele fehlen weiterhin (im früheren Review als offen geführt): § 3 Abs 1 Z 2 Tag danach, Abs 2 letzter Tag und Tag danach,
  29. Februar, Kenntnis am 31. August, Rückforderung einen Tag nach Fristende.

Außerhalb der semantischen Prüfung aufgefallen: `HDG/Strafrahmen` hat keine Zeile `-- Modultabelle:`; `AustrianLawLean.lean` und
`site/module.md` führen die neuen Module noch nicht.

## Nicht gelesene Paragraphen: Wirkung auf das Modell

### MBFG 2004

* § 0: keine Wirkung (ohne Text).
* § 1: keine Rechnung; Abs 2 erweitert den Personenkreis, der Kreis ist nicht Eingabe.
* § 2: keine Wirkung auf § 6 (Bewilligung während des Dienstes; Voraussetzung in `berufsfoerderung` enthalten).
* § 3: ändert das Ergebnis: Abs 3 Anspruchsverlust (Fund 4), Abs 2 Dauer, Abs 5 Außerkrafttreten des Bescheids.
* § 4: keine Wirkung (Zuständigkeit).
* § 5: keine Wirkung auf §§ 6, 13a (Kostenersatz; Abs 3 nur Ausbildungskosten).
* § 6: modelliert; Abs 3 und 4 als nicht gerechnet genannt.
* § 7: keine Wirkung auf die Rechnung (Übergenüsse, guter Glaube); neben § 13a Abs 2 nicht geprüft.
* § 8: kann den Anspruch ruhen lassen (Abs 2, bei Krankheit ab dem 25. Tag); genannt.
* §§ 9 bis 12: keine Wirkung (Sozialversicherung, Überbrückungshilfe, Rechenzentrum, Gebühren).
* § 13: keine Wirkung (Verweise dynamisch).
* § 13a: modelliert; Abs 3 und 4 genannt.
* § 14: Inkrafttreten § 6 1. Jänner 2004, § 13a 30. Juni 2015: stimmt.
* § 15: Altfälle nach MilBFG; `beihilfeAm` prüft das nicht, im Kopf offengelegt.
* § 16: keine Wirkung (Vollziehung).

### HDG 2014

* § 2: keine Wirkung auf Rahmen und Fristen (Pflichtverletzung, Verschulden, Ermahnung sind vorausgesetzt).
* § 4: keine Wirkung (Anzeigepflicht; die Hemmung steht in § 3 Abs 4, führt nur zu `offen`).
* § 5 (zusätzlich): Abs 3 unterbricht das Verfahren (Fund 6).
* § 23: AVG §§ 32, 33 als offene Lesart genannt; kein anderes Ergebnis.
* § 31 (zusätzlich): verlängert nur; im Kopf genannt.
* § 36 (Treffer § 3): Abs 6 neuer Lauf der sechs Monate bei Wiederaufnahme; genannt. Abs 2 keine strengere Strafe, keine Wirkung.
* § 50 (Treffer § 47): Ersatzgeldstrafe; nach der Entlassung tritt sie an die Stelle des Ausgangsverbots (Abs 3), das Modell gibt
  dafür weiter `ja`; § 50 als nicht modelliert genannt.
* § 51: `sonstige` hat kein Ausgangsverbot; `offen` ist vorsichtig.
* § 52: ändert eine mögliche Antwort für `sonstige` (15 vH, Geldstrafe bis 350 vH), Fund 8.
* §§ 53 bis 56: keine Wirkung auf die Modelle (§ 53 wirkt über MBFG § 3 Abs 3, Fund 4).
* § 61: die Einleitung ist die erste Verfolgungshandlung; bestimmt die Eingabe, keine andere Rechnung.
* § 62: Abs 4 Einstellung durch Anzeige (Fund 6; Fristwahrung nach VwGH Ra 2021/09/0040 genannt).
* §§ 63, 64: keine Wirkung auf Höchstmaße (abgekürztes Verfahren erlaubt nicht mehr als Ausgangsverbot bzw. Geldbuße).
* §§ 72 bis 75: keine Wirkung (Einleitungsbeschluss, Verhandlung, Erkenntnis, Laienrichter).
* § 77 (Treffer § 47): Abs 3 Rundung (Fund 3).
* § 79: bestimmt den Einsatz; richtig wiedergegeben.
* § 80: 20 vH und 21 Tage richtig; Anwendung begrenzt durch § 82 Abs 3 (Fund 1).
* § 81: keine Wirkung (Verfahren im Einsatz).
* § 82: ändert Ergebnisse: Abs 1 und 2 (Fund 2), Abs 3 (Fund 1); Abs 4 bis 9 Vollstreckung und Überprüfung, keine Wirkung.
* § 83: Ausbildungsdienst wechselt die Lage (Fund 8).
* § 84: keine Wirkung.
* § 85: die Lage richtet sich nach der Stellung im Verfahren (Abs 1, 2, 5); Abs 7 Einstellung (Fund 6).
* § 89: Abs 3 und 6 zum Inkrafttreten (Fund 7).
* § 90: Abs 3 altes Recht für die Disziplinarkommission (Fund 7); Abs 1 und 2 keine Wirkung.

## Verhältnis zum früheren Review

Die Funde 1 bis 4 und 7 stehen dort nicht. Fund 8 (sechs Stunden, Grenzbeispiele) war dort schon angesprochen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 Einsatz und spätere Entscheidung (§ 82 Abs 3) | Behoben: `Lage.einsatz` heißt jetzt „im Einsatz begangen und währenddessen entschieden“; Kopf und Befund ergänzt. |
| 2 Eingabe `einsatz` (§ 82 Abs 1 und 2) | Behoben: Eingabe `vorEinsatz`, `ja` ergibt `nein`; Funktion heißt `bestrafungFristgerecht`; Beispiele und Frage ergänzt. |
| 3 Rundung (§ 77 Abs 3) | Behoben: Betrag zwischen exakter und gerundeter Grenze ist `offen`; Beispiele 151/152/153 Cent. |
| 4 § 3 Abs 3 MBFG | Behoben: Text berichtigt, § 3 Abs 5 und § 5 Abs 3 genannt. |
| 5 „nur teilweise“ | Behoben: Befund und Docstring neu gefasst. |
| 6 „zulässig“ sagt zu viel | Behoben: Umbenennung, §§ 5 Abs 3, 62 Abs 4, 85 Abs 7 unter „Nicht modelliert“. |
| 7 §§ 89 und 90 | Behoben: beide Sätze neu gefasst. |
| 8 Einleitung vor Kenntnis, Sechs-Stunden-Lesart, § 52, § 83 | Behoben (`offen`; Lesart benannt; Hinweise ergänzt). Weitere Grenzbeispiele aus dem ersten Review wurden nicht ergänzt. |

Aus der Prüfung der Sätze: `einleitungRechtzeitig_ja_gdw` und `einleitungRechtzeitig_nie_nein` ersetzen den bloß hinreichenden Satz;
Bestrafung vor der Einleitung ist immer `nein`; mehr als sechs Stunden teilweiser Entzug sind immer `nein`
(`teilweiserEntzug_ueber_sechs_nein`); die Frage zur Einleitung nennt, dass kein Einsatz läuft; Sätze, die nur eine Definition
entfalten, sind als ausgewiesen gekennzeichnet.
