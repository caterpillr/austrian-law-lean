# Bericht: FinStrG Paket 12, §§ 220 bis 250 (Wiederaufnahme, Kosten, Vollzug, Flüchtige, Nebenbeteiligte, Artikel II), 24. 12. 2026

Branch `finstrg-paket-12`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Was dazukommt

* `FinStrG/GerichtWiederaufnahme.lean`: §§ 220 bis 226.
* `FinStrG/GerichtKostenVollzug.lean`: §§ 227 bis 230, § 265 Abs 6.
* `FinStrG/GerichtFluechtige.lean`: §§ 231 bis 235.
* `FinStrG/GerichtNebenbeteiligte.lean`: §§ 236 bis 245.
* `FinStrG/Artikel2.lean`: §§ 248 und 250.
* `Fragen/FinanzstrafrechtGerichtFolgen.lean`: acht Fragen.
* `site/fehler/finstrg-245-abs-1-verweis-abs-3.md`: § 245 Abs 1 verweist auf den falschen Absatz.

Wiederverwendet: `StPO.VerfahrenGegenAbwesende`, `StPO.SelbstaendigesVermoegensverfahren`, `StPO.AntragEinstellung`, `StPO.Fristberechnung84`, `StPO.BeitragKostenAngeklagter`, `StPO.ZahlungsaufschubGeldstrafe`, `StGB.Beguenstigung`, `StGB.Verleumdung`, `Geldstrafenvollzug` (§ 171), `Verfall` (§ 18), `Anwendungsbereich` (§ 1), `Strafrahmen`. An StPO und StGB ist nichts geändert.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `zaehltAlsNeu` | §§ 220 Abs 2, 223 | „Neuen Tatsachen und Beweisen stehen bei einer Wiederaufnahme zugunsten des Verurteilten rechtskräftige Entscheidungen und Verfügungen der Abgabenbehörden gleich“ |
| `zurueckholen`, `vergehenZaehlt` | § 220 Abs 1, 2, 5 | „nur nach Wiederaufnahme“; „nicht gegründet werden“ |
| `folge` | §§ 221, 222 | „im Schuld- und Strafausspruch wegen des Finanzvergehens aufzuheben“; „einen zu hohen strafbestimmenden Wertbetrag zugrunde gelegt hat“ |
| `entscheider` | §§ 221, 226, OGH 13 Os 93/10s | „entscheidet das Rechtsmittelgericht endgültig“ |
| `neuesUrteil` | § 224 | „nicht die Folgen einer gerichtlichen Verurteilung, sondern nur die einer Ahndung durch die Finanzstrafbehörde“ |
| `verrechnung` | § 227 | „sie fallen nicht unter die Pauschalkosten“; „zu berücksichtigen“ |
| `beitragsregel`, `nochZuZahlen` | § 228a, § 265 Abs 6 | „gilt für den Ersatzanspruch § 393a StPO“; „der bereits zugesprochene Beitrag zu berücksichtigen ist“ |
| `einforderung`, `nachVerwertung`, `gegenVerteilung` | § 229 | „so ist vom Verurteilten Wertersatz einzufordern“; „sind im Verhältnis ihrer Höhe zu befriedigen“ |
| `aushaftend`, `nochZuVerbuessen` | § 230 Abs 1 | „Sie verringert sich im Verhältnis zu dem verbüßten Teil“ |
| `fluechtig` | § 231 | „sich der inländischen Gerichtsbarkeit dadurch entzieht“; „wer sonst unauffindbar ist“ |
| `verteidigerBestellen` | § 232 | „von Amts wegen ein Verteidiger zu bestellen“ |
| `beschlagnahmePflicht` | § 233 | „zur Sicherung der Geldstrafe, des Verfalls und des Wertersatzes“ |
| `zugestelltAm`, `inAbwesenheit`, `einspruchBis` | § 235, § 427 Abs 1 und 3 StPO | „sobald sie seinem Verteidiger zugestellt sind“ |
| `zuBeteiligen` | § 237 | „einen im Inland wohnhaften Bevollmächtigten“ |
| `berufungNach238`, `anmeldungNebenbeteiligter` | §§ 238, 239, § 294 StPO | „Der Staatsanwaltschaft und allen anderen Verfahrensbeteiligten steht die Berufung zu“ |
| `entschaedigung240`, `kostenHoechstens` | §§ 240, 241 | „die ohne ihr Einschreiten nicht entstanden wären“ |
| `ergaenzungsurteil`, `innerhalbDreierJahre`, `wertersatzBeiErfolg`, `verurteilteBeizuziehen`, `anfechtung242` | § 242 | „nur binnen sechs Wochen nach Wegfall des Hindernisses und niemals später als drei Jahre nach Rechtskraft des Urteils“ |
| `selbstaendigerVerfall`, `besetzung` | § 243, § 445 StPO | „eine Entscheidung des Gerichts über den Verfall nicht zulässig“ |
| `entschaedigung245` | § 245 | „später entdeckt, aber des Finanzvergehens nicht schuldig erkannt“ |
| `beurteile248`, `beurteile250` | §§ 248, 250 | „absichtlich ganz oder zum Teil entzieht“; „mit Ausnahme der Finanzordnungswidrigkeiten falsch verdächtigt“ |

## Umkehrschlüsse

Die Lehren aus dem Review zu Paket 11 sind auf diese Module angewandt. `offen` sind deshalb unter anderem: der Verteidiger für jemanden, der nicht flüchtig ist (§ 61 StPO), und für Flüchtige mit eigenem Verteidiger, die Berufung zu Punkten, die § 238 nicht nennt, die Beiziehung der Verurteilten bei Pfandrecht und Haftung, Erkenntnisse des Bundesfinanzgerichts nach § 223, der Beitrag zu den Verteidigungskosten bei Einstellung durch das Oberlandesgericht und § 245 nach einem Freispruch wegen Unzuständigkeit. `entschaedigung245` und `beschlagnahmePflicht` antworten nur zu ihrer Bestimmung; das steht im Docstring.

Tage vor dem 1. Jänner 2008: keine Antwort (`none`), außer beim Beitrag zu den Verteidigungskosten, der seit 1986 gerechnet ist.

## Befunde

* **Wer nur wegen Unzuständigkeit freigesprochen wird, bekommt seit 2024 denselben Beitrag zu den Verteidigungskosten wie jeder Freigesprochene.** Für 2023 ist nicht geklärt, ob es einen Beitrag gibt.
* **Ein zu hoher Wertbetrag hilft auf zwei Wegen:** Bleibt das Gericht zuständig, wird die Strafe neu bemessen; sonst wird die Verurteilung aufgehoben.
* **Eine Strafe des Gerichts kann ohne die Folgen einer gerichtlichen Verurteilung sein** (§ 224 Abs 2).
* **Für den Flüchtigen läuft die Frist gegen das Abwesenheitsurteil, ohne dass er davon weiß.**
* **Der Nebenbeteiligte muss die Berufung ab der Verkündung anmelden, die Finanzstrafbehörde erst ab der Zustellung,** wenn beide nicht vertreten waren.
* **Wer die Vortat ahndet, bestimmt die Strafe des Helfers und des falschen Anzeigers** (§§ 248 und 250 gegen §§ 299 und 297 StGB).

## Auslegungen, bitte prüfen

Alle stehen mit beiden Lesarten im Kopf der Module.

* **Freispruch wegen Unzuständigkeit im Jahr 2023:** kein Beitrag oder voller Beitrag, `offen`; Stichtag ist die Rechtskraft.
* **Erkenntnisse des Bundesfinanzgerichts nach § 223:** `offen`.
* **Drei Jahre nach § 242, wenn der letzte Tag kein Werktag ist:** dazwischen `offen`.
* **Klage gegen den Bund binnen dreißig Jahren (§ 444 Abs 2 StPO) neben § 242:** nicht geklärt, nicht gerechnet.
* **Verjährung bei der Wiederaufnahme nach § 220** (§§ 352, 355 StPO): Ist die Tat verjährt, `offen`.
* **Abgabenentscheidungen außerhalb des § 223** (zum Nachteil oder nur mit anderen Tatsachen): `offen`.
* **Wiedereinsetzung für Flüchtige** (§ 364 StPO): Frist gerechnet, Reichweite offen.
* **Beginn der Anmeldefrist für nicht geladene Nebenbeteiligte:** nicht geklärt, kein Tag.
* **Rundung nach § 230:** zugunsten des Verurteilten.

## Gesucht

OGH, VwGH und VfGH nach Norm zu jedem Paragraphen; Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. Keine Treffer zu §§ 224, 228a, 233, 239, 244, 245 und 250. Materialien: ErläutRV 874, 1960 und 2007 BlgNR XXIV. GP, AB 16 BlgNR XXVIII. GP. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* §§ 225, 234, 246, 247, 249, 251 und 252 sind aufgehoben. Weitere Grenzen stehen unter „Nicht modelliert“.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine. Acht Fragen sind neu.

## Prüfungen

Die Zahlen gelten für den Stand vor dem Review; was danach lief, steht am Ende.

* **Build:** `lake build --wfail` der fünf Module und der Fragen nach dem Einmischen von main (200 Schritte): ohne Fehler und Warnung. Der Zweig ändert kein bestehendes Modul, daher gibt es keine anderen Importeure.
* **Mutation,** getötete von gültigen Mutanten: GerichtWiederaufnahme 47 von 49, GerichtKostenVollzug 46 von 47, GerichtFluechtige 16 von 18, GerichtNebenbeteiligte 55 von 56, Artikel2 12 von 12. Die sechs Überlebenden sind gleichwertig: vertauschte Seiten von `Wertung.und`, einer Summe oder eines Minimums, in `zugestelltAm` „vor“ statt „vor oder am selben Tag“, und in `allein` zwei Eingaben von `Zustaendigkeit.organ`, auf die es bei einem einzelnen Vergehen und der Frage „Gericht oder nicht“ nicht ankommt.
* **Skripte:** `check_sources.sh --ohne-tests` und die Python-Tests in `verify/` ohne Fehler; `hinweise.py --nur-fehler` ohne Treffer in FinStrG. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`, `zitate.py` nur ein Zitat in `FinStrG/Schenkungsmeldung.lean`; beide Dateien ändert der Zweig nicht.
* **Zitate:** Gesetz, Rechtsprechung und Materialien sind maschinell gegen die geladenen Texte abgeglichen, Zitate mit Auslassung Teil für Teil.
* **Doppelte Satznamen:** keine neuen.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.

### Nach dem Review

* **Build:** `lake build --wfail` der fünf Module und beider Fragendateien zum gerichtlichen Verfahren, nach dem Einmischen von main (208 Schritte): ohne Fehler und Warnung. In `FinStrG/GerichtUrteil.lean` ist nur ein Satz im Modulkopf geändert.
* **Mutation** der geänderten Funktionen, getötete von gültigen Mutanten: `zaehltAlsNeu`, `zurueckholen` und `entscheider` 29 von 29, `gegenVerteilung` 3 von 3, `berufungNach238`, `anmeldungNebenbeteiligter` und `kostenHoechstens` 29 von 30. Der Überlebende ist gleichwertig (Beginn und Dauer der Frist vertauscht, beide werden addiert).
* **Skripte, Tests und Zitate** sind wiederholt, mit demselben Ergebnis wie oben; `zitate.py` lief nur über die geänderten Dateien.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
