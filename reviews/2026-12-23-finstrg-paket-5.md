# Bericht: FinStrG Paket 5, §§ 75 bis 88 (Beschuldigte, Verteidigung, Einleitung, Haft), 23. 12. 2026

Branch `finstrg-paket-5`. Stand nach dem Review vom 23. 12. 2026 (`2026-12-23-finstrg-paket-5-review.md`). Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Was dazukommt

* `FinStrG/Beteiligte.lean`: §§ 75, 76, 79 (Beschuldigte und Verdächtige, Nebenbeteiligte, Akteneinsicht).
* `FinStrG/Verteidigung.lean`: §§ 77, 78 (Zulassung, Verzicht, Verfahrenshilfe, Fristen, Gespräche in Haft).
* `FinStrG/Einleitung.lean`: §§ 80 bis 84 (Meldepflicht, Einleiten oder Absehen, Verständigung, Vernehmung).
* `FinStrG/Untersuchungshaft.lean`: §§ 85 bis 88, § 181 Abs 1 (Festnahme, Untersuchungshaft, Höchstdauer, gelindere Mittel, Sicherheit).
* `Fragen/FinanzstrafrechtRechte.lean`: sieben Fragen.

Erweitert: `Geltung` um den Fassungstag 18. April 2024 (BGBl. I Nr. 34/2024). Wiederverwendet: `Behoerden.istSpruchsenat`, `Selbstanzeige.Ergebnis`, `StPO.Verteidiger.massgeblicheErklaerung`, `PersFrBVG.Festnahme` (24 und 48 Stunden), `BAO.Fristen`.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `stellung`, `hatBeschuldigtenrechte` | § 75 | „vom Zeitpunkt der Verständigung über die Einleitung des Strafverfahrens (§ 83 Abs. 2) oder der ersten Vernehmung gemäß § 83 Abs. 3“; „eine Verfolgungshandlung (§ 14 Abs. 3) gerichtet wurde“ |
| `verfallsbeteiligt` | § 76 lit a | „Verfallsbeteiligt ist auch, wer ein solches Recht behauptet“ |
| `akteneinsicht` | § 79 Abs 1 bis 3 | „in jeder Lage des Verfahrens und auch nach dessen Abschluss“; „die Einsichtnahme ist jedoch noch vor Abschluß des Untersuchungsverfahrens zu gestatten“ |
| `verweigerungGesondertAnfechtbar` | § 79 Abs 4 | „ein abgesondertes Rechtsmittel nicht zulässig“ |
| `verteidigerInVerhandlung` | § 77 Abs 1, § 78 Abs 1 | „die in § 48 Abs. 1 Z 5 StPO genannten Personen sowie Steuerberater zugelassen“; „die als Zeugen für diese Verhandlung geladen sind“ |
| `ausschlussVonBeweisaufnahmeErlaubt` | § 78 Abs 2 | „die eine spätere Wiederholung nicht zulassen“ |
| `verzichtOrdnungsgemaess` | § 77 Abs 1 | „die jederzeitige Möglichkeit, diesen zu widerrufen, hinzuweisen“ |
| `massgeblicheErklaerung` | § 77 Abs 1 | „so gelten die Erklärungen des Beschuldigten“ |
| `verteidigerBeizugeben` | § 77 Abs 3, 3a | „gemäß § 58 Abs. 2 einem Spruchsenat“; „wenn und soweit dies im Interesse der Rechtspflege“; „wenn der Beschuldigte schutzbedürftig (§ 61 Abs. 2 Z 2 StPO) ist“ |
| `fristEndeMitAntrag` | § 77 Abs 6 | „von neuem zu laufen“ |
| `ueberwachungErlaubt` | § 78 Abs 3 | „ohne dabei überwacht zu werden“ |
| `meldepflichtig` | §§ 80, 81 | „soweit sie nicht selbst als solche einzuschreiten haben“; „die Österreichische Gesundheitskasse und das Arbeitsmarktservice sind verpflichtet“ |
| `folge`, `andererGrund` | § 82 Abs 2, 3 | „hat die Finanzstrafbehörde das Strafverfahren einzuleiten“; „hat sie nur dann abzusehen“; „nicht anzunehmen ist, daß die Finanzstrafbehörde eine strengere Strafe verhängen werde“ |
| `verstaendigungsform` | § 83 Abs 2 | „Die Verständigung bedarf eines Bescheides, wenn das Strafverfahren wegen Verdachts eines vorsätzlichen Finanzvergehens“ (2008 bis 2010) |
| `belehrungVollstaendig` | § 84 Abs 1 | „sich zur Sache zu äußern oder nicht auszusagen und sich zuvor mit einem Verteidiger zu beraten“ |
| `aufVerteidigerWarten` | §§ 84 Abs 2, 85 Abs 4 | „so ist die Vernehmung bis zum Eintreffen des Verteidigers aufzuschieben“ |
| `mittelZulaessig` | § 84 Abs 4 | „nicht durch Zwangsstrafen zur Herausgabe von Tatgegenständen und Beweismitteln verhalten werden“ |
| `freiheitsentzugMoeglich` | §§ 85 Abs 1, 181 Abs 1 | „mit Ausnahme einer Finanzordnungswidrigkeit“; „Jugendliche dürfen weder nach § 85 festgenommen“ |
| `festnahme` | § 85 Abs 1 bis 3 | „bedarf eines Bescheides des Vorsitzenden eines Spruchsenates“; „wegen Gefahr im Verzug nicht tunlich ist“ |
| `bescheidRechtzeitig`, `haftRechtzeitigVeranlasst` | § 85 Abs 2, 4 | „innerhalb der nächsten 24 Stunden“; „spätestens vor Ablauf von 48 Stunden nach der Festnahme“ |
| `fluchtgefahr`, `haftgrund` | § 86 Abs 1, 2 | „Fluchtgefahr ist jedenfalls nicht anzunehmen“; „es sei denn, daß er bereits Anstalten zur Flucht getroffen hat“ |
| `untersuchungshaft` | §§ 86 bis 88 | „auch nach seiner Vernehmung dringend eines vorsätzlichen Finanzvergehens“; „eines oder mehrerer gelinderer Mittel erreicht werden können“ |
| `hoechstdauerMonate`, `hoechstdauerEingehalten` | § 87 Abs 4 | „Sie darf einen Monat, bei Fluchtgefahr zwei Monate nicht übersteigen.“ |
| `darfUeberEnthaftung` | § 87 Abs 5 | „auch ohne Befassung des Vorsitzenden des Spruchsenates die Untersuchungshaft aufzuheben“ |
| `verfaellt`, `wirdFrei` | § 88 Abs 5, 7 | „wenn der Beschuldigte flüchtet oder sich verbirgt“ |

Nicht aus dem Gesetz, sondern aus der Rechtsprechung: dass nur eine sicher wirksame Selbstanzeige die Einleitung hindert (`folge`, VwGH 2010/16/0073; andere offene Gründe ergeben `offen`), dass die Verweigerung der Einsicht nach dem Ende des Verfahrens anfechtbar ist (VwGH Ro 2023/16/0010) und dass interne Schriftstücke immer ausgenommen sind (VwGH Ro 2017/15/0021, zu § 90 Abs 2 BAO).

## Befunde

* **Schon eine Hausdurchsuchung gibt die Rechte eines Beschuldigten,** auch ohne Verständigung von der Einleitung.
* **Seit 2026:** Akteneinsicht ohne Begründung; bei jeder Vernehmung ist auf den Verteidiger zu warten; bei Schutzbedürftigen ist der Verteidiger „jedenfalls erforderlich“.
* **Ohne Spruchsenat keine Verfahrenshilfe,** außer bei Haftentscheidungen. Wer mittellos ist, muss bei kleineren Beträgen zuerst den Senat verlangen.
* **Gegen die Einleitung gibt es seit 2016 kein eigenes Rechtsmittel.**
* **Untersuchungshaft höchstens einen Monat, bei Fluchtgefahr zwei.** Wer hier geordnet lebt und wohnt, kommt nicht wegen Fluchtgefahr in Untersuchungshaft, solange er keine Flucht vorbereitet.

## Auslegungen, bitte prüfen

* **Zählt die Verwahrung zur Höchstdauer der Untersuchungshaft?** Für die Tage zwischen beiden Rechnungen `offen`. Keine Entscheidung gefunden (VwGH, VfGH; Suchworte im Modulkopf).
* **Sicherheit bei mehreren Haftgründen (§ 88 Abs 2):** Sie beseitigt nur die Haft wegen Fluchtgefahr.
* **Interne Schriftstücke (§ 79 Abs 2):** Die Entscheidung zu § 90 Abs 2 BAO ist auf den gleich gebauten § 79 Abs 2 übertragen.
* **Fluchtgefahr bei der Festnahme:** Ob § 86 Abs 2 (geordnete Verhältnisse) auch hier gilt, ist `offen`.
* **Höchstdauer:** Endet sie an einem freien Tag, wird sie nicht verlängert (Gegenlesart `haftendeMitVerschiebung`). Räumt eine Sicherheit die Fluchtgefahr aus, steht sie nicht fest.
* **Sicherheit nach der Flucht:** `offen`, solange der Verfall nicht ausgesprochen ist.
* **Warten auf den Verteidiger bei Festgenommenen seit 2024:** Die Ausnahme des § 84 Abs 2 gilt auch hier.

## Gesucht

OGH, VwGH und VfGH nach Norm und im Volltext; Suchworte, Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* Verteidiger für Jugendliche von Amts wegen (§ 180 Abs 2, Paket 10), Untersuchungshaft bei Jugendlichen vor 23. Juli 2019 (höchstens `offen`), Belehrung und Verständigung von Angehörigen bei der Festnahme (§ 85 Abs 3a, 6), Vollzug der Haft (§ 87 Abs 7), Höhe der Sicherheit.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine. Sieben Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren (398 Schritte): ohne Fehler und Warnung.
* **Mutation**, getötete von gültigen Mutanten: Beteiligte 32 von 33, Verteidigung 48 von 51 (beide vor dem Review; seither dort nur Texte geändert), nach dem Review Einleitung 50 von 52, Untersuchungshaft 92 von 98. Die Überlebenden sind gleichwertig: Sie vertauschen Seiten von `Wertung.und` oder `Wertung.oder`; in `untersuchungshaft` steht einmal `haftgrund` statt `fluchtgefahr`, obwohl die anderen Haftgründe dort ohnehin dazukommen.
* **Skripte:** `check_sources.sh --ohne-tests` und die Python-Tests in `verify/` ohne Fehler; `zitate.py` für die neuen Module ohne Fehlzitat; `hinweise.py --nur-fehler` ohne Treffer in FinStrG. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Zitate:** Gesetz, Rechtsprechung und Materialien sind maschinell gegen die geladenen Texte abgeglichen, bei der Rechtsprechung auch, ob das Zitat aus der genannten Entscheidung stammt.
* **Doppelte Satznamen:** keine.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.

## Gate

Volles Gate am 23. Dezember 2026 auf `7d1fe48d`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
