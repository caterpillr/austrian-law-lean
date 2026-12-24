# Bericht: FinStrG Paket 10, §§ 171 bis 194e (Einbringung, Vollzug, Jugendliche, Kosten, Tilgung, Gnade, Entschädigung, Register), 24. 12. 2026

Branch `finstrg-paket-10`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Was dazukommt

* `FinStrG/Geldstrafenvollzug.lean`: §§ 171 bis 174 (Fälligkeit, Rang der Pfandgläubiger, Sicherstellungsauftrag, Tod, Verwertung).
* `FinStrG/Strafvollzug.lean`: §§ 175 bis 179 mit §§ 3 und 3a StVG (Antritt, Vorführung, Aufschub, Widerruf, Umfang der Ersatzfreiheitsstrafe, gemeinnützige Leistungen).
* `FinStrG/Jugendverfahren.lean`: §§ 180 bis 184.
* `FinStrG/Kosten.lean`: § 185.
* `FinStrG/Tilgung.lean`: §§ 186, 187, 194a bis 194e (Tilgung, Gnade, Finanzstrafregister).
* `FinStrG/Entschaedigung.lean`: §§ 188 bis 194.
* `Fragen/FinanzstrafrechtVollzug.lean`: acht Fragen.
* `site/fehler/finstrg-188-abs-3-lit-b-verweis-23-abs-4.md`: Verweis auf den falschen Absatz.
* `FinStrG/Geltung.lean`: nur Überschriften, keine neue Novelle. In `Vollstreckungsverjaehrung` und `Erkenntnis` zeigen die Verweise jetzt auf die neuen Module.

Wiederverwendet: `BAO.Fristen`, `StVG.Aufschub` (§ 176 Abs 2 entspricht § 5 Abs 2 StVG), `StVG.Strafzeit`, `StVG.Arbeitsverguetung`, `StEG.Hoehe`, `JGG.Geltung`, `Untersuchungshaft` (Fluchtgefahr, Sicherheit).

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `faelligAm`, `wertersatzFaellig` | § 171 Abs 1, 3, 4 | „mit Ablauf eines Monats nach Rechtskraft der Entscheidung fällig“; „wird der Wertersatz fällig, wenn die verfallenen Gegenstände nicht in den Gewahrsam der Finanzstrafbehörde gebracht werden können“ |
| `zahleRang`, `befriedigung`, `wertersatzNachVerwertung` | § 171 Abs 4 | „sind im Verhältnis ihrer Höhe zu befriedigen“; „aufgewendet worden ist“ |
| `nachEinleitung` | § 172 Abs 2 | „erst nach Einleitung des Finanzstrafverfahrens“ |
| `todesfolge` | § 173 | „ist das Strafverfahren einzustellen“; „nicht auf die Erben über“ |
| `verbleib` | § 174 | „wenn sie nicht nach § 171 Abs. 4 zu verwerten sind“; „weder verwertet noch verwendet werden können“; „auf kurzem Weg“ |
| `anstaltErlaubt`, `antrittBis`, `schritt`, `fahndung` | § 175 Abs 1, 2, 3, 6 | „binnen einem Monat nach der Zustellung der Aufforderung“; „es sei denn, daß Fluchtgefahr“ |
| `aufzuschieben`, `militaerischGesperrt` | § 176 | „so lange aufzuschieben, bis dieser Zustand aufgehört hat“; „Auf Antrag des Standeskörpers“ |
| `triftig`, `aufschubAufAntrag`, `laengerAlsRegel`, `aufschiebendeWirkung`, `sicherheitVerfaellt`, `sicherheitFrei` | § 177 | „kann die Finanzstrafbehörde bei Vorliegen triftiger Gründe“; „soll in der Regel nicht mehr als sechs Monate betragen“; „kraft Gesetzes nicht zu“ |
| `widerruf` | § 178 | „unverzüglich anzutreten“; „in diesen Fällen gilt § 175 Abs. 2 vierter Satz sinngemäß“ |
| `stundenFuerOffenenTeil`, `nochZuVollziehen` | § 175 Abs 4, § 179 Abs 2 | „nur in dem Umfang vollzogen werden, der dem nicht bezahlten oder nicht eingebrachten Teil“ entspricht |
| `leistungsstand`, `leistungsfolge` | § 179 Abs 3, § 3a Abs 2, 4 StVG | „so wird diese Frist gehemmt“; „so läuft die Frist des § 3 Abs. 2 fort“; „nicht oder nicht vollständig erbringt“ |
| `hervorgehobenerFall`, `verteidigerVonAmtsWegen` | § 180 Abs 2 | „erforderlich ist“; „Dies gilt insbesondere“; „bleibt aufrecht“ |
| `beistand` | § 182 Abs 1 | „nicht bekannt oder nicht erreichbar“; „hat die Finanzstrafbehörde“ „eine solche zu bestellen“ |
| `dokumentation` | § 182 Abs 2 | „keinen Verteidiger beizieht oder kein Verteidiger beizugeben ist und auch kein gesetzlicher Vertreter bzw. keine Vertrauensperson anwesend ist“ |
| `pflegepersonBerechtigt`, `darfBeiwohnen`, `darfFuerJugendlichenHandeln`, `vertreterRechtzeitig`, `verzichtMitunterfertigt` | § 182 Abs 3 bis 5 | „auch gegen den Willen des Beschuldigten zu dessen Gunsten“; „bedarf der Mitunterfertigung“ |
| `abschriftAn`, `jugendstrafvollzug` | §§ 183, 184 | „zum Zeitpunkt des Antrittes einer Ersatzfreiheitsstrafe das 18. Lebensjahr noch nicht vollendet“ |
| `pauschale`, `anteil`, `eigeneAuslagen`, `zuErsetzendeAuslagen`, `Auslage.vomNebenbeteiligten` | § 185 Abs 1, 2 | „mit 10 v. H. der verhängten Geldstrafe“; „nur insoweit zu ersetzen, als sie den Pauschalkostenbeitrag übersteigen“ (Schlussteil, für lit b und c) |
| `pflichtBekaempfbar`, `faellig`, `vollzugsbeitrag` | § 185 Abs 3, 4, 6 | „kann nur die ziffernmäßige Höhe“; „weder ein vorsätzliches noch ein grob fahrlässiges Verschulden trifft“ |
| `fristJahre`, `einzelEnde`, `laeuftNoch`, `gruppen`, `getilgt` | § 186 | „sobald die Strafen vollzogen oder nachgesehen worden sind oder die Vollstreckbarkeit verjährt ist“; „nur gemeinsam“ |
| `gnadentraeger`, `mittelMoeglich`, `gnadenantwort` | § 187 | „durch die Finanzstrafbehörden verhängte Strafen“; „steht nur dem Bundespräsidenten“ zu |
| `geschuetzt`, `ausgeschlossen`, `minderbar`, `pruefe`, `zuEntschaedigendeTage` | § 188 | „soweit eine Anrechnung der Vorhaft“; „weder ausgeschlossen noch gemindert“ |
| `klageMoeglich`, `verjaehrungsende`, `verjaehrt`, `rueckforderung` | §§ 190, 191, 194 | „nicht binnen sechs Monaten“; „nach Ablauf des Jahres“; „gutgläubig verbraucht“ |
| `loeschung`, `auskunft` | §§ 194c, 194d | „spätestens zwei Jahre“; „Nur den Finanzstrafbehörden, dem Bundesfinanzgericht und dem Bundesministerium für Finanzen“ |

Aus der Rechtsprechung und nicht aus dem Gesetz: Ohne Einigung mit einer Einrichtung kommt es nie zu einem Aufschub, der zu widerrufen oder zu verlängern wäre (VwGH Ra 2025/16/0042); Geldnot allein ist kein Gnadengrund (99/13/0046).

## Umkehrschlüsse

Jedes `nein` und `false` ist darauf durchgesehen, ob das Gesetz die Sache wirklich verneint. Geändert: Ob ein vor dem 20. Juli 2022 beigegebener Verteidiger weiter beigegeben bleibt, ist `offen` statt `nein`; das Gesetz schwieg dazu. Ob Erziehungsberechtigte, die nicht gesetzliche Vertreter sind, Rechtsmittel erheben dürfen, ist `offen` statt `nein`. Umgekehrt ist die Auskunft über getilgte Bestrafungen für andere als finanzstrafrechtliche Zwecke jetzt für alle Stellen `verboten` (§ 186 Abs 2). `offen` oder `keineGrundlage` liefern auch die Auskunft an nicht genannte Stellen, die Umwandlung und Freigabe durch den Bundespräsidenten, die Anwesenheit nicht genannter Personen, Zwangs- und Ordnungsstrafen nach dem Tod und die Klage nach einer Anerkennung.

## Befunde

* **Ohne Fluchtgefahr muss niemand die Haft antreten, solange der Verfassungs- oder Verwaltungsgerichtshof nicht entschieden hat,** auch ohne aufschiebende Wirkung.
* **Jede Zahlung verkürzt die Ersatzfreiheitsstrafe, auch nach dem Antritt.**
* **Wer sich zu gemeinnützigen Leistungen bereit erklärt, aber keine Einrichtung findet, hat noch keinen Aufschub.**
* **Wortlaut und Materialien widersprechen einander bei der Aufnahme der Vernehmung Jugendlicher** (§ 182 Abs 2).
* **Pauschalkosten und Barauslagen ergeben zusammen den höheren der beiden Beträge, nie die Summe.**
* **Eine neue Strafe hält alle noch nicht getilgten am Leben.**
* **Entschädigung:** § 191 regelt keine Hemmung durch die Aufforderung. Wer erst im letzten halben Jahr auffordert und bis zum Jahresende keine Antwort hat, kann nach dem Wortlaut erst nach dem Ende der Verjährungsfrist klagen; ob der Anspruch dann verjährt ist, ist offen.
* **Der Verweis in § 188 Abs 3 lit b auf § 23 Abs 4 zeigt auf den falschen Absatz;** die Anrechnung der Vorhaft steht seit 5. Juni 2004 in § 23 Abs 5.
* **Vom 1. August 2013 bis 28. Februar 2014 verwies § 178 auf den falschen Satz des § 175 Abs 2.**

## Auslegungen, bitte prüfen

Alle stehen mit beiden Lesarten im Kopf der Module; das Ergebnis ist jeweils `offen`, soweit nicht anders gesagt.

* **Fälligkeit des Wertersatzes, wenn keine der verfallenen Sachen zustande kommt:** beide Tage (`spaetestens`).
* **Fristende an einem freien Tag** bei den Monatsfristen für Antritt und Einvernehmen, der Tilgungsfrist und der Verjährung der Entschädigung: Genannt ist der Tag ohne Verschiebung, bis zum nächsten Werktag ist es `offen`; die Antwort an Laien nennt den früheren Tag.
* **Fluchtgefahr, die erst nach der Aufforderung entsteht.**
* **Teilzahlung:** nach Stunden, zugunsten des Bestraften abgerundet.
* **Verteidiger des Jugendlichen in den „insbesondere“-Fällen.**
* **Geldstrafe und Freiheitsstrafe nebeneinander:** eine gemeinsame Grenze von 500 Euro.
* **Gnade, wenn das Bundesfinanzgericht die Strafe der Behörde bestätigt hat.**
* **Angerechnete Hafttage bei einer Grundrechtsverletzung:** kleinste und größte Zahl.
* **Grundrechtsverletzung und vorsätzlich herbeigeführter Verdacht** (§ 188 Abs 3 lit a und Abs 6).
* **Erklärung zu gemeinnützigen Leistungen vor der Aufforderung zum Strafantritt.**
* **Hemmung der Verjährung während der Aufforderung oder der Wiederaufnahme.**

## Gesucht

VwGH, OGH und VfGH nach Norm zu jedem Paragraphen; Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. Zu §§ 171, 174, 178, 180 bis 184, 188 bis 194e gibt es keine Treffer. Materialien: ErläutRV 874 und 2007 BlgNR XXIV. GP, AB 644 BlgNR XXVI. GP, ErläutRV 1534 BlgNR XXVII. GP. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* Zwangsweise Abnahme (§ 171 Abs 2), Hausgeld und Lockerungen (§ 175 Abs 1), Kosten bei Jugendlichen und nach erfolgloser Wiederaufnahme (§ 185 Abs 7 und 8), Inhalt und Betrieb des Registers (§§ 194b, 194e), Auskunft an den Betroffenen (§ 194d Abs 3), Zuständigkeit für die Klage (§ 192); mit Gründen in den Modulköpfen.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine. Acht Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren, nach dem Einmischen von main mit Paket 9: ohne Fehler und Warnung.
* **Mutation,** getötete von gültigen Mutanten: Geldstrafenvollzug 37 von 37, Strafvollzug 91 von 94, Jugendverfahren 67 von 71, Kosten 43 von 44, Tilgung 63 von 65, Entschädigung 48 von 55. Vier der 17 Überlebenden zeigten fehlende Beispiele in `pauschale`, `laeuftNoch` und `klageMoeglich` (zwei); diese sind ergänzt, und die drei Funktionen haben beim zweiten Lauf keine Überlebenden. Die übrigen 13 sind gleichwertig: vertauschte Seiten von `Wertung.und` und `Wertung.oder` oder von zwei gleich behandelten Eingaben, in `loeschung` „vor“ statt „vor oder gleich“ bei gleichen Tagen.
* **Nach dem Review:** Importeure auf dem Stand von main mit StVG Paket 6, VbVG und #1314 neu gebaut (480 Schritte, `--wfail`), danach ein Beispiel ergänzt und Modul samt Fragen neu gebaut. Mutation der zwölf neuen oder geänderten Funktionen: ein fehlendes Beispiel in `leistungsstand` ergänzt; die sechs übrigen Überlebenden sind gleichwertig (vertauschte Seiten von `Wertung.oder`, zwei gleich behandelte Eingaben, ein Tag, der auf beiden Wegen derselbe ist).
* **Skripte:** `check_sources.sh --ohne-tests` und die Python-Tests in `verify/` ohne Fehler; `hinweise.py --nur-fehler` ohne Treffer in FinStrG. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Zitate:** Gesetz, Rechtsprechung und Materialien sind maschinell gegen die geladenen Texte abgeglichen, bei der Rechtsprechung auch, ob das Zitat aus der genannten Entscheidung stammt.
* **Nach den Lehren aus Paket 9 durchgesehen:** Fristen, die auf eine Lesart festgelegt waren, zu weite `nein`, Tage vor 2000 und Quellen der Materialien (Regierungsvorlage, nicht Ministerialentwurf).
* **Doppelte Satznamen:** keine neuen.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
