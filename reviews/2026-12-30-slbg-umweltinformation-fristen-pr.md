# Zweites Review: UUIG Salzburg §§ 26 bis 31, § 52 Abs 19 (30. Dezember 2026)

M = `AustrianLawLean/SbgUIG/Umweltinformation.lean`, F = `AustrianLawLean/Fragen/StatistikGeodaten1.lean`.

Vorgehen: Zuerst wurden nur Gesetzestext, Fragen und Signaturen gelesen und die Randtage selbst bestimmt, danach wurde das Modell Stelle für Stelle
verglichen, zuletzt das erste Review. Ohne RIS-Abfrage. Lean und Gate wurden nicht ausgeführt: Die Werte unten sind von Hand aus den Definitionen
gerechnet. Klassen: 1 falsches Ergebnis oder falsche Aussage, 2 Widerspruch oder still entschiedene Lesart, 3 Unschärfe oder Lücke.

Kein Fund der Klasse 1.

## Klasse 2

1. **M `rechtzeitigErledigung`, `covidOffen` (§ 27; COVID-19-VwBG § 2): Die nicht wirksame Verlängerung wirkt trotzdem.** `covidOffen` bekommt immer
   `verlaengerteFrist` als Ende, auch bei `verlaengert = .nein`. Beispiel: Einlangen 20. 2. 2020, `.nein`, Tag 30. 3. 2020. Die Frist endete am
   Donnerstag, 19. 3., vor dem Zeitraum, also `nein`. Das Modell prüft die Berührung am verlängerten Ende (16. 4.) und gibt `offen`. Auch bei
   berührter Grundfrist reicht `offen` zu weit, weil das späteste Ende aus der verlängerten Frist stammt. Der Befund zu `covidOffen` („bis zu ihrem
   eigenen Ende“) trifft hier nicht zu; sein erster Satz ist zudem unverständlich („Berührt eine Frist vor der Stelle …“).
   Vorschlag: Grundfrist und verlängerte Frist je für sich durch `covidOffen` führen und dann verknüpfen.

2. **M `verlaengerteFrist` (§ 27 Abs 2 „um einen weiteren Monat“): Eine Lesart ist fest verdrahtet, die Gegenlesart fehlt.**
   * Einlangen 31. 1. 2027: Das Modell rechnet 28. 2. plus einen Monat = 28. 3. (Ostersonntag, verschoben 30. 3.) und sagt am 31. 3. bei
     `verlaengert = .ja` `nein`. Liest man die verlängerte Frist als zwei Monate ab dem Einlangen, endet sie am Mittwoch, 31. 3.
   * Einlangen 23. 12. 2026: Die Grundfrist endet am Samstag, 23. 1. Rückt sie auf Montag, 25. 1., und wird von dort verlängert, endet die Frist am
     25. 2. Das Modell rechnet vom 23. 1. und sagt am 24. 2. `nein`.
   Vorschlag: Zwischen den Lesarten `offen`, oder beide im Doc-Kommentar und an einem Satz nennen.

3. **M `erledigungsfrist`, „Geltungsbeginn“, „Nicht modelliert“ (§ 52 Abs 19 Z 2, § 26 Abs 2): Die Präzisierung wechselt still das Recht.** Ein
   einziger Parameter `einlangen` bestimmt Fristbeginn und Fassung. Begehren am 1. 12. 2026, Präzisierung am 5. 1. 2027: Das Verfahren lief am
   23. 12. bereits, nach dem Text spricht viel für die alten vier Wochen (Ende 2. 2.). Wer nach M den Beginn als `einlangen` übergibt, bekommt einen
   Monat (Ende 5. 2.) und am 4. 2. `ja`. Das erste Review (Fund 5) wurde nur durch eine Benennung erledigt; „der Aufrufer wählt den Tag“ erlaubt kein
   `offen` und widerspricht dem Satz im Kopf, dass vor dem 23. 12. eingelangte Begehren bei den alten Fristen bleiben.
   Vorschlag: Einlangen des Begehrens und Einlangen der Präzisierung trennen; Fassung nach dem ersten, bei Fiktion nach § 26 Abs 2 `offen`.

4. **Befundtext (`site/beitraege/befunde/APneu.md`): „Schnellere Antwort, längere Frist.“** Die Frist ist von vier Wochen auf einen Monat gewachsen.
   Für eine schnellere Antwort gibt es im Text nichts („unverzüglich“ galt schon vorher). Die erste Hälfte der Überschrift ist zu streichen.

## Klasse 3

5. **M `mitzuteilen`, `ueberschreitung` (§ 28 Abs 2 Schlussteil): `offen`, wo der Wortlaut eher `nein` sagt.** „weiters“ fügt für Z 4 die Gründe des
   § 29 Abs 2 Z 6 und 7 zu jenen des Abs 1 hinzu. Nach der zweiten Lesart (beide nötig) wäre ein offensichtlich missbräuchliches Begehren bei Z 1
   ablehnbar, bei Z 4 aber nicht, und ein Geheimhaltungsgrund nach § 29 Abs 2 („hat zu unterbleiben“) allein ohne Wirkung. Wird die Lesart behalten,
   sollte der Befund sagen, was für sie spricht.

6. **M `emissionAblehnbar`, Befund (§ 28 Abs 3 Satz 2).** „Bei Informationen über Emissionen dürfen von den Gründen des § 29 Abs 2 nur Z 1, 4 und 5
   herangezogen werden“ gilt ohne Einschränkung. Der Satz steht aber in Abs 3 („Andere als die im Abs. 2 genannten“), und `mitzuteilen` lässt bei
   Überschreitungen von Emissionsgrenzwerten (Abs 2 Z 4, also auch Emissionsinformationen) Z 6 und 7 wirken. Befund und Doc-Kommentar auf die
   Informationen nach Abs 3 beschränken oder die offene Frage nennen.

7. **M `rechtzeitigErledigung`, Doc-Kommentar zu `verlaengert` (§ 27 Abs 2 Sätze 2 und 3).** Als Inhalt der Wertung ist nur die rechtzeitige
   Mitteilung genannt. Es fehlen die Voraussetzung (wegen Umfang oder Komplexität nicht in der Frist möglich) und die Schriftform.

8. **M „Nicht modelliert“ (§ 27 Abs 2 Satz 3).** Die Frist für die Mitteilung der Verlängerung (ein Monat neu, drei Wochen alt) ist eine
   rechenbare Frist und könnte wie die anderen gerechnet werden.

9. **M `rechtzeitigBescheid`, F `frage_bescheid_zwei_monate` (§ 31 Abs 1).** Die Voraussetzung „nicht oder nicht im begehrten Umfang mitgeteilt“ ist
   weder Eingabe noch genannte Annahme: Nach vollständiger Mitteilung sagt die Funktion nach zwei Monaten `nein`. Die Antwort auf die Frage nennt
   die Ausnahme des § 31 Abs 4 (Datenschutz) nicht.

10. **M „Nicht modelliert“ (§ 24 Abs 4, § 26 Abs 3).** Langt das Begehren bei einer unzuständigen Stelle ein und wird weitergeleitet, sagt das
    Modell nicht, mit welchem Einlangen die Fristen der §§ 27 und 31 beginnen. Die offene Frage sollte genannt werden.

11. **M Sätze und Beispiele.** `verlaengerteFrist` wird in keinem Satz ausgewertet, und kein Beispiel setzt `verlaengert = .ja`: Eine falsche Zahl
    in der Verlängerung (alt oder neu) bräche nichts. Zu `rechtzeitigBescheid` und `rechtzeitigGeheimhaltung` fehlt je der erste verspätete Tag, zur
    Corona-Regel jedes Beispiel. Vorschlag: `verlaengerteFrist ⟨2026,12,22⟩ = ⟨2027,2,16⟩`, `verlaengerteFrist ⟨2027,1,11⟩ = ⟨2027,3,11⟩`,
    `rechtzeitigBescheid ⟨2027,1,15⟩ ⟨2027,3,16⟩ = .nein`, `rechtzeitigGeheimhaltung ⟨2027,2,1⟩ ⟨2027,2,16⟩ = .nein`.

12. **Übersichtsseite Fristen.** Das Paket bringt Alltagsfristen, aber keine Zeile unter `site/beitraege/fristen/` (samt Modul und Test) und keine
    Begründung, warum nichts ergänzt wird.

## Selbst bestimmte Randtage, ohne Abweichung

* Alt, Einlangen 22. 12. 2026: Grundfrist 19. 1. 2027; verlängert 16. 2. 2027.
* Neu, Einlangen 23. 12. 2026: Samstag, 23. 1. 2027; `offen` bis Montag, 25. 1.; ab 26. 1. `nein` (ohne Verlängerung).
* 11. 1. 2027: 11. 2. 2027. 31. 1. 2027: Grundfrist Sonntag, 28. 2., `offen` bis 1. 3.
* Bescheid: 15. 1. 2027 bis 15. 3. 2027; 31. 12. 2026 bis Sonntag, 28. 2., `offen` bis 1. 3.
* Geheimhaltung: Verständigung 1. 2. 2027 bis 15. 2. 2027.
* § 28 Abs 3 Satz 2: ausgeschlossen Z 2, 3, 6, 7, 8. Kategorien Z 1, 2, 3, 5 nur § 29 Abs 1.

## Prüfblatt: drei als wirkungslos eingeordnete Stellen nachgelesen

* § 24: Für Fristen und Ergebnisse weitgehend ohne Wirkung; Abs 4 (Weiterleitung durch Organe des öffentlichen Sicherheitsdienstes) berührt aber den
  Fristbeginn (Fund 10).
* § 32: bestätigt. Keine zahlenmäßige Frist; Abs 5 (§ 29 sinngemäß) betrifft die Veröffentlichung.
* § 48: bestätigt. Befreiung von Landes- und Gemeindeverwaltungsabgaben ohne Frist.


## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | Behoben: Corona-Hemmung für Grundfrist und verlängerte Frist je für sich. |
| 2 | Behoben: `verlaengertRechtzeitig` gibt `offen`, wo eine andere Lesart des Anschlusses noch reicht. |
| 3, 10 | Als nicht abgebildet im Kopf genannt. |
| 4 | Behoben: Überschrift des Befunds neu. |
| 5 | Unverändert: beide Lesarten sind vertretbar, `offen` bleibt. |
| 6, 7 | Behoben: Docstrings ergänzt. |
| 8 | Als nicht modelliert genannt. |
| 9 | Behoben: § 31 Abs 4 in der Antwort. |
| 11 | Teilweise: Beispiele zu Verlängerung, Corona und erstem verspäteten Tag beim Bescheid ergänzt. |
| 12 | Keine Fristen-Zeile: Es sind Fristen der Behörde, nicht der Leserin oder des Lesers. |
