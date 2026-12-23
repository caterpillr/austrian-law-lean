# Bericht: FinStrG Paket 4, §§ 53 bis 74b (Zuständigkeit, Grundsätze, Behörden, Senate), 23. 12. 2026

Branch `finstrg-paket-4`, baut auf Paket 3 (PR #1304, in main) auf. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Was dazukommt

* `FinStrG/Verfahrensgrundsaetze.lean`: §§ 54, 56 bis 57 (Rückkehr vom Gericht, Eingaben, Vernehmung mit Aufnahme oder Video, Übersetzungshilfe, Fristsetzungsantrag, Verbot der neuerlichen Verfolgung).
* `FinStrG/Behoerden.lean`: §§ 58, 59, 61, 62, 64 (Zollamt Österreich oder Amt für Betrugsbekämpfung, Antrag auf den Spruchsenat, Verbindung, Beschwerdeinstanz, Unzuständigkeit).
* `FinStrG/Spruchsenate.lean`: §§ 65 bis 68, 71a (Besetzung, Amtsdauer, Senat nach Berufsgruppe, Geschäftsverteilung).
* `FinStrG/Datenschutz.lean`: §§ 57a bis 57e.
* `FinStrG/Befangenheit.lean`: §§ 72 bis 74.
* `FinStrG/Rechtsschutzbeauftragter.lean`: §§ 74a, 74b.
* `Fragen/FinanzstrafrechtVerfahren.lean`: sechs Fragen.

Erweitert: `Zustaendigkeit` (§ 53: Wertgrenzen nach Tagen, Beteiligte, Verbände, Beweissicherung) und `Geltung` (sechs Fassungstage). § 55 ist seit 21. August 1996 außer Kraft, § 60 seit 2021, § 63 seit 2014.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `grenzenHeute`, `einzelnGericht` | § 53 Abs 1, 2 | „strafbestimmender Wertbetrag) 150 000 Euro übersteigt“; „der Wertbetrag von 75 000 Euro“ |
| `gruppeGericht` | § 53 Abs 1, 3 | „alle diese Vergehen in die sachliche Zuständigkeit derselben Finanzstrafbehörde fielen“ |
| `organBeteiligter`, `nurBehoerdlicheFolgen` | § 53 Abs 4 | „der anderen vorsätzlich an der Tat Beteiligten“; „nur die einer Ahndung durch die Finanzstrafbehörde verbunden“ |
| `verbandBeimGericht`, `nurBehoerdlicheFolgenVerband` | § 53 Abs 4a | „nach den Abs. 1, 1a, 2 oder 3 zur Ahndung von Finanzvergehen des Täters“ |
| `beweissicherungAnfechtbar` | § 53 Abs 8 | „wegen Unzuständigkeit nicht anfechtbar“ |
| `folgeFuerBehoerde` | § 54 Abs 5, 6 | „so hat die Finanzstrafbehörde das Finanzstrafverfahren fortzusetzen“; „anders als durch Unzuständigkeitsentscheidung rechtskräftig beendet“ |
| `wertbetragNachRueckkehrCent` | § 54 Abs 5 | „kein höherer strafbestimmender Wertbetrag zugrunde gelegt werden, als er der finanzstrafbehördlichen Zuständigkeit entspricht“ |
| `eingebracht` | § 56 Abs 2 | „nur insoweit zulässig, als dies in einer Verordnung des Bundesministers für Finanzen“ |
| `verbandAbsehenErlaubt` | § 56 Abs 5 Z 4 | „verzichtbar erscheint, es sei denn, dass die Verfolgung geboten ist“ |
| `aufnahmeZulaessig` | § 56a Abs 1 | „ausdrücklich darüber informiert worden ist und die Vernehmung zur Gänze aufgenommen wird“ |
| `videovernehmung` | § 56b Abs 1a | „wegen Krankheit, Gebrechlichkeit oder wegen eines sonstigen begründeten Hindernisses nicht in der Lage“ |
| `informationspflicht` | § 57 Abs 3 | „darf nur so lange unterbleiben, als besondere Umstände befürchten lassen“ |
| `dolmetscherantragRechtzeitig` | § 57 Abs 4a | „spätestens eine Woche vor Beginn der Amtshandlung einzubringen“ |
| `fristsetzungsantrag` | § 57 Abs 6 | „innerhalb von zwei Jahren ab Eintritt der Verpflichtung der Behörde“ |
| `verfolgungsverbotNach57Abs8` | § 57 Abs 8 | „die neuerliche Verfolgung desselben Verdächtigen wegen derselben Tat unzulässig“ |
| `weiterverarbeitung` | § 57a Abs 3 | „insbesondere auch für Zwecke der Abgabenerhebung, der Betrugsbekämpfung oder der Aufsicht“ |
| `berichtigung` | § 57c Abs 2 | „Mit Ausnahme des Inhalts von Beweismitteln“ |
| `loeschpflichtNach57d` | § 57d Abs 1 | „längstens jedoch nach Ablauf von sechzig Jahren ab Erfassung zu löschen“ |
| `behoerde` | § 58 Abs 1 | „bei oder im Zusammenhang mit der Ein-, Aus- oder Durchfuhr von Waren“; „für alle übrigen Finanzvergehen das Amt für Betrugsbekämpfung“ |
| `antragRechtzeitig` | § 58 Abs 2 lit b | „im Einspruch gegen die Strafverfügung, in den übrigen Fällen bis zum Beginn der mündlichen Verhandlung“ |
| `spruchsenatFuer` | § 59 | „auch nur hinsichtlich einer dieser Personen zutreffen“ |
| `verbinden` | § 61 | „die Strafverfahren wegen aller Taten zu verbinden“; „dienlich scheint“ |
| `Behoerden.entscheider` | § 62 Abs 2 | „gegen ein Erkenntnis oder einen sonstigen Bescheid eines Spruchsenates richtet“ |
| `senatFuehrtZuEnde` | § 64 Abs 2 | „hat auch dann das Verfahren zu Ende zu führen“ |
| `ersterFuehrtWeiter` | § 64 Abs 3 | „der zuerst mit der Sache befasst wurde“ |
| `spruchsenat`, `imAmt` | § 66 Abs 2, § 67 Abs 3 | „bestehen aus drei Mitgliedern“; „bis zur Wiederbesetzung der Stellen im Amt zu bleiben“ |
| `senat` | § 68 Abs 3 | „bleibt bei Pensionierung oder Arbeitslosigkeit bestehen“ |
| `bfgSenat` | § 71a Abs 2 | „bestehen aus vier Mitgliedern“ |
| `befangen` | § 72 Abs 1 | „innerhalb der letzten fünf Jahre bestellt waren“; „wenn sonstige wichtige Gründe vorliegen“ |
| `handeltTrotzdem` | § 72 Abs 2 | „dies gilt nicht in den im Abs. 1 lit. a bezeichneten Fällen“ |
| `rechtzeitigImSenat` | § 74 Abs 1, 2 | „binnen drei Tagen nach Zustellung der Vorladung“; „spätestens jedoch bis zum Ende der Beweisaufnahme“ |
| `senatGibtStatt` | § 74 Abs 1 | „Bei Stimmengleichheit gibt die Stimme des Vorsitzenden den Ausschlag.“ |
| `Rechtsschutzbeauftragter.imAmt` | § 74a Abs 3, 4 | „mit Wirksamkeit der Neu- oder Wiederbestellung“; „auf die Dauer von fünf Jahren“ |
| `beschwerdeBis` | § 74b Abs 1, 2 | „dieses Recht erlischt mit dem Ablauf der Beschwerdefrist des Beschuldigten“ |

Nicht aus dem Gesetz, sondern aus der Rechtsprechung: dass die Grenze am Tag der Entscheidung erster Instanz zählt (`organNachRecht`, OGH 13 Os 47/25y, RS0135543), welcher Freispruch als Unzuständigkeitsentscheidung gilt (`folgeFuerBehoerde`, VwGH 2002/13/0222) und dass eine E-Mail nicht als eingebracht gilt (`eingebracht`, VwGH Ra 2023/16/0016, 2011/16/0143).

## Befunde

* **Alte Tat, neue Grenze:** Wer 2022 vorsätzlich 120 000 Euro hinterzogen hat, kommt seit 22. Juli 2023 vor den Spruchsenat, nicht vor Gericht. Weil die Grenzen seit 2002 nur gestiegen sind, ist die spätere nie ungünstiger (`entscheidungstag_ist_am_guenstigsten`).
* **Schmuggel und Steuerhinterziehung im Inland** fallen seit 2021 unter verschiedene Behörden und werden deshalb nicht zusammengerechnet. Entschieden ist das nicht; #42 bleibt offen.
* **Wer im Einspruch keinen Senat verlangt,** kann ihn danach nicht mehr verlangen.
* **Nach der Rückkehr vom Gericht ist der Betrag gedeckelt,** auch wenn die Behörde später mehr feststellt.
* **Wird ein Beisitzer abgelehnt,** entscheidet im Spruchsenat praktisch der Vorsitzende allein.
* **Rechtsschutzbeauftragter:** Ob das Amt nach fünf Jahren ohne Neubestellung endet, sagt das Gesetz nicht eindeutig. Ergebnis `offen`.

## Auslegungen, bitte prüfen

* **Spruchsenat bei alten Taten** (Gegenlesart in `organMitSenatsgrenzeNachTatzeit`): Es gilt die Wertgrenze am Tag der Entscheidung, weil es Verfahrensrecht ist. Eine Entscheidung dazu ist nicht gefunden; 13 Os 47/25y betrifft die Grenze zum Gericht.
* **Dieselbe Behörde bei Taten vor 2021** (`dieselbeBehoerde`): Nach § 265 Abs 2d und 2e muss dieselbe Behörde auch nach altem Recht zuständig gewesen sein.
* **Fünf Jahre bei der Befangenheit (§ 72 Abs 1 lit b):** gerechnet vom Tag der Amtshandlung zurück, der letzte Tag der Vertretung zählt mit.
* **Nicht genannter Zweck bei Daten (§ 57a Abs 3):** `offen`, weil die Aufzählung nur beispielhaft ist.
* **Umsatzsteuerbetrug bis Ende 2020:** Er zog nach dem Wortlaut des § 53 Abs 3 andere Vergehen nicht mit.
* **§ 59:** Auch wer die Strafverfügung hingenommen hat, zählt für die anderen mit (Gegenlesart in `spruchsenatFuerNurMitEinspruch`).
* **Verband bei Taten vor 2026** und **Freispruch vor Gericht ohne Verhältnis der Scheinkonkurrenz:** `offen`.

## Bestehende Definitionen

* `Zustaendigkeit.organ` rechnet unverändert mit den heutigen Grenzen; neu ist `organNachRecht` mit dem Tag der Entscheidung. Die Hilfsfunktionen nehmen die Grenzen jetzt als Eingabe. Die Aufrufer sind geprüft.
* `Verjaehrung.behoerdeZustaendig`: Beschreibung um OGH RS0086486 ergänzt, Ergebnis unverändert.

## Gesucht

OGH, VwGH und VfGH nach Norm und im Volltext; Suchworte, Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* Zusammentreffen mit gerichtlich strafbaren Handlungen nach dem StGB (§ 53 Abs 7), Vergütung, Gelöbnis und Veröffentlichung bei den Spruchsenaten (§§ 69 bis 71), welche Behörde vor 2021 zuständig war, § 265 Abs 2c.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* `FinStrG/Zustaendigkeit.lean`: Die heutigen Wertgrenzen galten bisher für jede Zeit. Zeile in `CORRECTIONS.md`; Grenztage 21. und 22. Juli 2023 in `organ_grenztage_2023`. Für Entscheidungen seit 22. Juli 2023 ändert sich nichts.
* Zwei Antworten in `Fragen/Finanzstrafrecht.lean` haben je einen Satz mehr: Die Grenzen gelten auch für ältere Taten, über die erst jetzt entschieden wird; bei Taten vor 2021 muss schon damals dieselbe Behörde zuständig gewesen sein. Sechs Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren (342 Schritte): ohne Fehler und Warnung.
* **Mutation**, getötete von gültigen Mutanten: Zustaendigkeit 115 von 119, Verfahrensgrundsaetze 58 von 62, Behoerden 38 von 39, Befangenheit 48 von 48, Spruchsenate 41 von 41, Datenschutz 35 von 35, Rechtsschutzbeauftragter 37 von 37. Der erste Lauf ließ fünfzehn weitere Mutanten überleben; dafür gibt es jetzt eigene Beispiele, und die betroffenen Definitionen liefen danach noch einmal. Die übrigen Überlebenden sind gleichwertig: In Zustaendigkeit ändert sich nur der Vergleichstag `heute` um einen Tag oder ein Jahr, in dem dasselbe Recht gilt; sonst sind Seiten von `Wertung.und` oder `Wertung.oder` vertauscht. Keinen gültigen Mutanten haben `gerichtsGrenzeCent`, `spruchsenatGrenzeCent`, `antragRechtzeitig`, `informationspflicht` und `vorsitzendeImVorausVerteilt`.
* **Skripte:** `check_sources.sh --ohne-tests` und alle Python-Tests in `verify/` ohne Fehler; `zitate.py` für alle neuen und geänderten FinStrG-Module ohne Fehlzitat; `hinweise.py --nur-fehler` ohne Treffer in FinStrG. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Tabelle oben:** Alle Zitate wurden maschinell gegen die RIS-Texte abgeglichen.
* **Doppelte Satznamen:** keine.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
