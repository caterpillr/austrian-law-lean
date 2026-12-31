# Review: Beiträge je Spitalstag (K-KAO § 57, Vorarlberger Spitalgesetz § 85)

Schritt 1 nur mit Gesetzestext, Fragen und Signaturen, dann Vergleich. Kein Lean-Lauf; Befunde aus dem Code gelesen.
KKAO = `AustrianLawLean/KKAO/Aufenthaltskostenbeitrag.lean`, Vlbg = `AustrianLawLean/VlbgSpitalG/Kostenbeitrag.lean`,
Fragen = `AustrianLawLean/Fragen/Krankenanstaltengesetze.lean`. Keine Rechtsauskunft.

## Klasse 1 (verdrehte Implikation)

1. Vlbg `vlbg_haerte_offen_gleicher_betrag`, Docstring: „Offene Härte gibt nur dann denselben Betrag wie `nein`, wenn beide
   Sätze gleich sind.“ Bewiesen ist die Gegenrichtung (gleiche Sätze, dann gleiches Ergebnis). Das „nur dann“ ist falsch:
   bei Minderjährigen ist das Ergebnis auch mit 782 und 542 in beiden Fällen null. Abhilfe: „Sind beide Sätze gleich, gibt
   offene Härte dasselbe Ergebnis wie `nein`.“

## Klasse 2 (Widerspruch zum Text oder zum Modell)

2. § 85 Abs 7 passt nur „Der Kostenbeitrag gemäß Abs. 1“ an. Vlbg, Kopf: „§ 85 Abs 7: Die Beträge verändern sich zum
   1. Jänner“ und „die Textfassung nennt nur die Ausgangsbeträge (… `satzAbs2`, `satzAbs3`)“. Fragen,
   `frage_vorarlberg_kostenbeitrag`: nach 7,82, 1,45 und 0,73 Euro „Die Beträge ändern sich zum 1. Jänner mit dem
   Preisindex“. Fragen, Kopf: „Die Beträge der Textfassung sind Ausgangsbeträge“. 1,45 und 0,73 Euro sind in beiden Ländern
   fest (so auch KKAO, Kopf). Abhilfe: überall „nur der Kostenbeitrag nach Abs 1 (in Kärnten der Aufenthaltskostenbeitrag)
   wird angepasst“; in der Antwort „7,82 Euro (Ausgangsbetrag; der heutige Betrag steht in einer Verordnung)“.
3. Vlbg, Kopf, „Höchstdauer je Beitrag (Lesart)“: „Das Modell zählt je Beitrag“ und „daher trifft die Frage nur
   Sonderklasse-Patienten mit Ausnahme-Tagen“. `Tatsachen.vorher` ist ein einziger Zähler („für die schon ein Beitrag
   angefallen ist“) für alle drei Beiträge, also eine gemeinsame Zählung. Beispiel: 28 Tage Sonderklasse (nur Abs 3), danach
   5 Tage allgemeine Klasse: mit `vorher = 28` ist der Kostenbeitrag null, bei Zählung je Beitrag wären es 39,10 Euro.
   Abhilfe: Lesart als „gemeinsame Zählung“ benennen, Gegenlesart „je Beitrag“, betroffen ist der Wechsel der Klasse im
   selben Jahr (oder ein zweiter Zähler wie `vorher5` in KKAO).
4. Vlbg `kostenbeitrag` mit `verringert = none`: Der Docstring von `satzVerringert` sagt, der Aufrufer gebe `none` ein, wenn
   keine Verordnung nach Abs 1 Satz 2 gilt. Ohne Verordnung gilt aber sicher der volle Betrag. Das Modell gibt bei Härte
   `.ja` `keinBetragErfasst` und bei `.offen` `offen`, statt 3910 im Beispiel mit 5 Tagen. Abhilfe: im Docstring von
   `kostenbeitrag` und im Kopf verlangen, dass `haerte` die Härte nach der Verordnung ist und ohne Verordnung `.nein`
   eingegeben wird; `none` heißt nur „Betrag nicht erfasst“.

## Klasse 3 (Prosa sagt mehr als der Satz, fehlender Fall)

5. Vlbg, Befund 1: „Offene Härte ergibt nur dann einen Betrag, wenn …“. `vlbg_haerte_offen_gleicher_betrag` und
   `vlbg_haerte_offen_null` beweisen nur, dass die beiden Bedingungen genügen. Abhilfe: „nur dann“ streichen.
6. KKAO, Befund 3 und `kaernten_hoechstdauer`: „getrennte Zählung“ zeigt der Satz nicht, weil er beide Zähler auf 28
   setzt. Vorschlag: Beispiel mit `vorher := 28, vorher5 := 0` (Abs 1 null, Abs 5 `.cent 365` bei 5 Tagen).
7. KKAO, Kopf zu Abs 1 und Feld `zurGaenzeGetragen`: Der Text nennt neben den Gebührenersätzen auch „Entgelte durch eine
   Körperschaft öffentlichen Rechts“ mit Krankenfürsorge. Wer so gedeckt ist, sollte das Feld erkennbar bejahen können;
   die Entgelte ergänzen.

## Klasse 4 (kleiner)

8. Vlbg, „Nicht modelliert“: Art. II des Spitalgesetzes enthält eine bedingte spätere Fassung (ab Kundmachung des
   Außerkrafttretens der Vereinbarung nach Art. 15a B-VG), die auch § 85 Abs 1, 2 und 4 ändert. Sie fehlt.
9. § 87 Abs 2 Spitalgesetz (kann) und § 65 Abs 2 K-KAO (hat): Bei bestimmten fremden Staatsangehörigen treten durch
   Verordnung die tatsächlichen Behandlungskosten an die Stelle der Kostenbeiträge bzw. Aufenthaltskostenbeiträge. Die
   Module nennen nur „ausländische Staatsangehörige“; diese Folge für §§ 85 und 57 dazuschreiben.
10. KKAO, Kopf zu Abs 5: Der Wert 0,73 Euro lässt sich belegen. Anlage 1 der K-KAO (Übergang bis 31. Dezember 2001) nennt
    „an die Stelle des Betrages 0,73 Euro der Betrag S 10,-“. Die Ziffer „2“ steht im RIS als gewöhnlicher Text, ohne
    Fußnotenauszeichnung, vermutlich ein beschädigtes Eurozeichen. „die Kundmachung ist zu prüfen“ passt nicht zu einem
    festen Betrag.
11. KKAO, Kopf: „die Beträge sind Eingaben“ gilt nicht für Abs 4 und 5 (feste Sätze). Die Klammer zu Abs 4 („ohne eigene
    Höchstdauer, die Abs 1 begrenzt“) ist unverständlich. Vlbg, Kopf: Eine Funktion mit Stichtag gibt es nur für den
    Kostenbeitrag (`kostenbeitragAm`), nicht für Abs 2 und 3.
12. `frage_vorarlberg_sonderklasse`: Die Ausnahmen des § 85 Abs 5 (etwa unter 18 Jahren) fehlen in der Antwort.

## Geprüft ohne Befund

Wörtliche Zitate in beiden Modulköpfen; 3,63, 1,45, 0,73, 7,82, 5,42 Euro, 73 Cent, 28 Tage; 18,15, 7,25, 39,10, 2,19 und
7,30 Euro; Personenkreise (§ 57 Abs 1 und 5, § 85 Abs 3 und 4, „oder“ in lit a und b samt Schlussteil); Ausnahmen (§ 57
Abs 2 und 7, § 85 Abs 5 lit a bis f); Zählung von Aufnahme- und Entlassungstag; Überstellungstag. Die vier Antworten zu
Ja oder Nein gehen im Grundfall richtig aus. Nachgelesen aus den als „ohne Wirkung“ geführten Stellen: K-KAO §§ 56 und 58,
Vorarlberg § 86 (ohne Wirkung); § 87 Abs 2 nennt die Kostenbeiträge dagegen ausdrücklich (Befund 9).

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | Doc-Kommentar berichtigt; Satz `vlbg_haerte_offen_verschieden` ergänzt, der Befund stützt sich auf ihn. |
| 2 | Kopf und Frage: nach § 85 Abs 7 wird nur der Kostenbeitrag nach Abs 1 angepasst; 7,82 Euro als Ausgangsbetrag. |
| 3 | Lesart als gemeinsame Zählung benannt, Gegenlesart je Beitrag, Beispiel ergänzt. |
| 4 | Doc-Kommentar von `kostenbeitrag`: ohne Verordnung `haerte = .nein`. |
| 5 | „nur dann“ gestrichen. |
| 6 | Beispiel mit 28 Tagen für Abs 1 und keinem für Abs 5 ergänzt. |
| 7 | Entgelte einer Körperschaft öffentlichen Rechts in Kopf und Feld ergänzt. |
| 8, 9 | Unter „Nicht modelliert“ ergänzt (Art. II; § 87 Abs 2 und § 65 Abs 2). |
| 10, 11 | Kopf berichtigt. Stichtagsfunktionen für Abs 2 und 3 nicht ergänzt. |
| 12 | Antwort nennt die Ausnahmen des § 85 Abs 5. |
