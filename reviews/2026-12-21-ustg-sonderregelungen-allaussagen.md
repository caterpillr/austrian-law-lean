Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: Allaussagen zu den Sonderregelungen §§ 25a, 25b, 26a UStG

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md Abschnitt 3, ohne RIS-Abfrage (Normtexte aus
`.ris-cache/NOR40218718.txt`, `NOR40246176.txt`, `NOR40278069.txt`; Definitionen aus `AustrianLawLean/UStG/Sonderregelungen.lean`):
`AustrianLawLean/UStG/SonderregelungenAllaussagen.lean`, `AustrianLawLean/Fragen/UStGSonderregelungenAllaussagen.lean`.
Beide Module bauen (`lake build … --wfail`, grün).

Ergebnis: keine Klasse-1-Funde. Die Sätze selbst sind richtig formuliert und beweisen, was ihre Hypothesen sagen: Richtung der
Ungleichungen, Grenzen (28 bis 31, 30 oder 31, genau 15, 10 bis 40, 16 gegen 15 Tage) und Jahres-Hypothesen (≥ 2000, ≥ 2001 für `toTag w - 16`
ohne Nat-Unterlauf) stimmen von Hand nachgerechnet; die Beispiele erreichen beide Grenzen (28 und 31, 30 und 31, 10 und 40, 730 und 731, 0 und 30).
`beendigung_gdw` und `gesperrt_gdw` sind echte Äquivalenzen, `beendigung_lesarten_unterschied` ist als Äquivalenz im zweiten Teil richtig.
Die Zitate im Kopf stimmen mit dem Wortlaut im Zwischenspeicher überein. Drei Funde der Klasse 2, zwei der Klasse 3, drei der Klasse 4.

## Klasse 2

**1. `Sonderregelungen.vertretersperre_eigenschaften` und Befund „Sperre und Ausschluss“, Beispiel `vertretersperre_beispiele`: Verschiebung um einen Tag in der Prosa.**
Der Befund sagt, die Sperre des Vertreters „reicht 0 bis 30 Tage über die des Unternehmers hinaus“; das Beispiel nennt den 30. 11. 2026 „kein Unterschied“;
der Docstring sagt „höchstens 30 Tage darüber hinaus“. Bewiesen ist ein Vergleich von Datumsangaben: `plusJahre w 2 ≤ vertreterGesperrtBis w ≤ plusJahre w 2 + 30`.
Aber `plusJahre w 2` ist der erste freie Tag des Unternehmers (`gesperrt` ist `heute < plusJahre w 2`), `vertreterGesperrtBis` dagegen der letzte gesperrte Tag
des Vertreters („bis zum Ende des gleichnamigen Monats“, Kopf von `vertreterGesperrtBis`). Beim Entzug am 30. 11. 2026 ist der Vertreter am 30. 11. 2028 noch gesperrt,
der Unternehmer nicht mehr (im Beispiel selbst: `gesperrt ⟨2026,11,15⟩ ⟨2028,11,15⟩ = false`, der Vertreter bis 30. 11.). Die Sperre des Vertreters ist also 1 bis 31 Tage
länger, nicht 0 bis 30. Die Datumsangabe im Satz ist richtig, die Aussage über die Länge nicht. Abhilfe: im Befund und in den Docstrings vom letzten gesperrten Tag sprechen
(„der letzte Sperrtag des Vertreters liegt 0 bis 30 Tage nach dem ersten freien Tag des Unternehmers“) oder den Satz auf `plusJahre w 2 - 1` beziehen.

**2. `Sonderregelungen.sperre_laenge` (Docstring) und `Fragen.UStGSonderregelungenAllaussagen.frage_sperre_730_tage`: „je nachdem, ob ein 29. Februar in den zwei Jahren liegt“ ist falsch an der Klemmgrenze und nicht bewiesen.**
Der Satz beweist nur: unter 730 Tagen gesperrt, ab 731 nicht mehr. Die Prosa fügt hinzu, dazwischen hänge es davon ab, ob ein 29. Februar in der Sperre liege.
Gegenbeispiel (von Hand mit `plusJahre_zwei` gerechnet): Wirksamkeit am 29. 2. 2024. Die Sperre liegt zwar mit dem Schalttag 29. 2. 2024 selbst „in den zwei Jahren“,
`plusJahre w 2` ist aber der 28. 2. 2026 (Klemmregel), das sind 730 Tage. Der Zusammenhang ist also nicht „29. Februar in der Sperre ⇒ 731“; er gilt für die
Beispiele, nicht allgemein. In der Frage steht dieselbe Behauptung als Begründung des „Nein“. Abhilfe: „730 oder 731 Tage; 731 zum Beispiel bei Wirksamkeit am 1. 3. 2027“ und den
Klemmfall (29. 2.) benennen oder streichen, da nicht bewiesen. Die Lesart (Ende am Tag vor dem Jahrestag) nennen beide Texte, das ist in Ordnung.

**3. `Sonderregelungen.faelligkeit26a_frueher` (Docstring), `Fragen.UStGSonderregelungenAllaussagen.frage_einfuhr_frueher`: § 25b Abs 13 Satz 2 gilt nach dem Text nur für Umsätze gemäß Abs 11.**
Docstring und Frage sagen, die Steuer nach § 25b sei am letzten Tag des Folgemonats fällig („Steuer nach § 25b Abs 13 Satz 2“) und stellen das der Fälligkeit nach § 26a gegenüber.
§ 25b Abs 13 beginnt aber „Die Steuerschuld für Umsätze gemäß Abs. 11 entsteht …“ und Satz 2 „Die Steuer ist spätestens am letzten Tag (Fälligkeitstag) des folgenden Monates zu entrichten“ steht in diesem Absatz;
Abs 11 betrifft im Inland ausgeführte Umsätze eines Unternehmers, der in einem anderen Mitgliedstaat der Sonderregelung unterliegt. Für den Einfuhr-Versandhandel im Übrigen nennt § 25b in Abs 3
nur die Frist zur Abgabe der Erklärung, keinen Zahlungstermin. Der Satz vergleicht deshalb die Modellfristen (`erklaerungsfrist .monat`, im Basismodul auch als Fälligkeitstag geführt), nicht zwei Zahlungstermine
für dieselbe Art Umsatz. Die Antwort „Ja, muss früher bezahlt werden“ geht über Satz und Text hinaus (zudem sind es verschiedene Steuerschuldner und Umsätze: § 26a Abfuhrverpflichteter bei der Einfuhr).
Der Docstring nennt zwar „Vergleich der beiden Modellfristen, keine Aussage des Gesetzes“, die Frage aber nicht den Anwendungsbereich von Abs 13. Abhilfe: Frage umformulieren („Liegt die modellierte Frist nach § 26a vor der modellierten Frist nach § 25b?“) und den Anwendungsbereich (Abs 13 nur Umsätze nach Abs 11) nennen; Antwort „Im Modell ja“ statt „Ja … muss“.

## Klasse 3

**4. `Sonderregelungen.sperre_laenge` und `gesperrt_gdw`: Hypothese `Wirksamkeit ≤ heute` fehlt, der erste Teil gilt für Tage vor der Wirksamkeit.**
`gesperrt w h = Datum.lt h (plusJahre w 2)` ist auch für `h < w` wahr. Der erste Teil „(toTag h < toTag w + 730 → gesperrt)“ umfasst also die Zeit vor Wirksamkeit, in der nach § 25a Abs 10 Satz 1 und § 25b Abs 8 Z 1 Satz 1 („ab Wirksamkeit“) noch keine Sperre läuft. Docstring („Vor Ablauf von 730 Tagen ist der Unternehmer gesperrt“) und Frage („Vor 730 Tagen ist man gesperrt“) lesen sich so, als gelte das ab Wirksamkeit. Der Fehler liegt im Basismodul (`gesperrt` kennt keinen Beginn); der Satz sollte aber `toTag w ≤ toTag h` als Hypothese tragen oder der Docstring die Eigenschaft ausweisen. Ein Beispiel für `h < w` fehlt (und würde „gesperrt“ zeigen).

**5. `Sonderregelungen.ausschluss_wirkt_spaeter`, dritter Teil (`ausschlussWirkung25b true _ (some d) = d`): unbenannte Lesart.**
§ 25b Abs 7 Z 1 Schlussteil hat zwei Sätze, die bei einem Ausschluss nach lit d zusammen mit einer Ortsänderung kollidieren können (Satz 2: Wirkung ab dem Tag der Änderung; Satz 3: ab dem Folgetag der Übermittlung). Das Modell lässt die Ortsänderung vorgehen und der Satz beweist das für `wiederholterVerstoss = true` und beliebiges `d` ohne Hinweis auf die Lesart. Nach AGENTS.md („Offene Lesarten nicht im Code entscheiden“) gehört die Vorrangfrage mindestens in den Docstring und in die „Wortlautfragen“ unter `## Spannungen`. Dasselbe gilt für `d` beliebig, auch weit nach der Übermittlung (das Modell prüft nicht, ob `d` zum Fall passt); der Docstring sagt nur den Rückwirkungsfall.

## Klasse 4

**6. `## Spannungen`, erster Punkt:** „`Sonderregelungen.beendigung_lesarten_unterschied` zeigt für jedes Datum, dass sie genau einen Tag auseinanderliegen“. Der Tagesabstand 16 gegen 15 steht in `beendigungsfrist_abstand` (für gültige Daten ab 2001);
`beendigung_lesarten_unterschied` betrifft die Entscheidungen (Erklärung genau 15 Tage vorher). „Für jedes Datum“ ohne „gültig, ab 2001“ ist ungenau.

**7. `ausschluss_wirkt_spaeter`, Docstring:** Der Fettdruck sagt „wirkt nie am Tag der Übermittlung, für jedes gültige Datum“; die Einschränkung „ohne Änderung des Ortes“ folgt erst im Fließtext. Der Klammerzusatz „bei wiederholtem Verstoß am Folgetag“ steht
in einem Satz, der auch § 25a nennt; eine solche Regel gibt es nur in § 25b Abs 7 Z 1 Satz 3 (§ 25a Abs 9 hat sie nicht). Der Teil `∀ d, … = d` ist eine reine Entfaltung (`rfl`) und nicht als „ausgewiesen“ gekennzeichnet.

**8. Kopf von `UStG/SonderregelungenAllaussagen.lean`:** § 25b Abs 13 Satz 2 wird in Docstrings und Fragen angeführt, steht aber nicht in der Zitatliste des Kopfes (im Kopf von `UStG.Sonderregelungen` schon); nach der Regel zu Zitaten sollte jede zitierte Bestimmung dort mit Wortlaut stehen.

## Zu den Prüfpunkten

* **Lesart A/B der Fünfzehn-Tage-Frist:** `beendigungsfrist_abstand`, `beendigung_gdw`, `beendigung_lesarten_gdw` und `beendigung_lesarten_unterschied` stimmen mit den Definitionen überein (A: Erklärung ≤ Wirkung − 16, B: ≤ Wirkung − 15; Unterschied nur bei genau 15 Tagen und Periodenbeginn). Beide Lesarten sind benannt, die Frage antwortet „Offen“; richtig.
* **Ende der zweijährigen Sperre:** als Lesart genannt (Annahme 2, Spannungen); `gesperrt_gdw` ist eine echte Äquivalenz; Beispiele beidseitig (30. 1. 2028 gesperrt, 31. 1. 2028 nicht). Der andere Lesart-Fall ist unter „Nicht modelliert“ geführt, in Ordnung.
* **Vertretersperre „zwei Jahre nach dem Monat“:** Lesart (Ende des gleichnamigen Monats zwei Jahre später) ist plausibel und als Lesart genannt; Fund 1 betrifft nur die Prosa zum Vergleich.
* **13 bis 16 Tage zwischen § 26a und § 25b:** Als Vergleich von Modellfristen gekennzeichnet (Docstring), die Frage nicht ganz (Fund 3). Die Grenzen 13 (Jänner) und 16 (Februar, Nicht-Schaltjahr) werden in `faelligkeit26a_abstand_beispiele` erreicht.
* **Rechtsprechung:** keine behauptet; Abschnitt nennt die nicht abgefragten Gerichte. Mutationstest: „Noch nicht gelaufen“ steht ehrlich im Kopf.
* **Fragen:** alle vier beginnen mit Ja, Offen, Nein, Ja; Antworten stimmen mit den Sätzen überein bis auf die Begründungen in Fund 2 und Fund 3.

## Zählung

Klasse 1: 0. Klasse 2: 3 (Funde 1 bis 3). Klasse 3: 2 (Funde 4 und 5). Klasse 4: 3 (Funde 6 bis 8).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Docstring von `vertretersperre_eigenschaften`, Befund und `vertretersperre_beispiele` sprechen vom letzten gesperrten Tag des Vertreters gegen den ersten freien Tag des Unternehmers (0 bis 30 Tage danach, der Vertreter ist 1 bis 31 Tage länger gesperrt, Lesarten beider Enden). |
| 2 | Die Behauptung zum 29. Februar ist aus `sperre_laenge`, `frage_sperre_730_tage` und `sperre_laenge_beispiele` gestrichen; genannt sind nur die bewiesenen Schranken 730/731 und die Beispiele, „welche Beginne welche Länge haben, ist nicht bewiesen“. |
| 3 | Docstring von `faelligkeit26a_frueher` und die Frage `frage_einfuhr_frueher` nennen nur den Vergleich der Modellfristen (§ 26a Abs 5 Satz 4 gegen § 25b Abs 3 Satz 1); § 25b Abs 13 wird nur noch als „nicht verglichen“ erwähnt; Antwort „Ja, im Modell“. |
| 4 | `sperre_laenge` trägt die Hypothese `toTag w ≤ toTag h` im ersten Teil (auch in der Frage und den Beispielen). `gesperrt_gdw` bleibt ohne Hypothese (die Äquivalenz gilt für jeden Tag; Docstring von `sperre_laenge` sagt „ab der Wirksamkeit“). |
| 5 | Docstring von `ausschluss_wirkt_spaeter` nennt den Vorrang der Ortsänderung bei lit d als Lesart (Satz 2 vor Satz 3), den Fall, dass `d` beliebig ist, und kennzeichnet den dritten Teil als ausgewiesen. |
| 6 | `## Spannungen` verweist auf `beendigungsfrist_abstand` (gültige Daten ab 2001) und `beendigung_lesarten_unterschied`. |
| 7 | Überschrift des Docstrings von `ausschluss_wirkt_spaeter` mit „ohne Änderung des Ortes“, Folgetag nur für § 25b Abs 7 Z 1 lit d. |
| 8 | § 25b Abs 13 steht nur als „nicht verglichen“ im Docstring (siehe Fund 3), nicht als Quelle. |

Mutationstest: von Hand nachgeholt (siehe Abschnitt „Mutationstest“ im Modulkopf); sieben Mutanten, alle gebrochen.
