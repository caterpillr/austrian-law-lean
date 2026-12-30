# Zweites Review: Kunstrückgabegesetz (§ 1 Abs 1, § 3 Abs 7, § 4 Abs 1), 30. 12. 2026

## Umfang und Vorgehen

`AustrianLawLean/KunstRG/Rueckgabe.lean` und `AustrianLawLean/Fragen/KunstRG.lean` gegen den zwischengespeicherten RIS-Text (Fassung
vom 30. 12. 2026). Zuerst wurden nur Gesetzestext, Fragen und Funktionssignaturen gelesen und eigene Antworten samt Grenztagen
notiert, danach Modell und Antworten, zuletzt `reviews/2026-12-30-kunstrg-rueckgabe.md`. Nicht geprüft: Build und Gate (nicht
gelaufen), Vorfassung, Materialien; keine Abfrage beim RIS.

Ohne Befund: Die Antworten der drei Fragen stimmen mit der eigenen Lesung überein (Ja, Ja, Nein), ebenso der 8. und 9. Mai 1945 in
`ziffer1`, die Hälfte der Mitglieder in `beschlussfaehig` (4 von 8), Stimmengleichheit, die Tage vor und nach dem Jahrestag in
`befreiungFrist` und die Klemmung bei Übereignung am 29. Februar.

## Befunde

### Klasse 1 (falsches Ergebnis)

Keine.

### Klasse 2 (falsche Lesart, Grenze oder Angabe)

1. **Rechtsprechungssuche überzeichnet.** Der Abschnitt `## Rechtsprechung` in `KunstRG/Rueckgabe.lean` nennt eine Suche in „Vwgh,
   Lvwg, Vfgh, Justiz“. Die vorliegende Aufzeichnung der Suche nennt nur Vwgh, Lvwg und Vfgh. Für die ordentlichen Gerichte ist damit
   nichts belegt. Abhilfe: Justiz nachfragen oder aus dem Satz (auch in der Beschreibung des Beitrags) streichen.
2. **`befreiungFrist`: Stichtag am Tag der Übereignung.** Die Frage, ob heute verkauft werden darf, beantwortet die geltende Fassung von
   § 4 Abs 1; sie erfasst Gegenstände, „die nach den Bestimmungen dieses Bundesgesetzes übereignet werden“, und § 7 begrenzt das
   nicht. Übereignung 15. 6. 2005, Verkauf 30. 12. 2026: nach dem geltenden Text befreit (bis 2030), Modell `.offen`. Übereignung 2000,
   Verkauf 2026: die 25 Jahre sind jedenfalls abgelaufen, sofern die Vorfassung keine längere Dauer kannte, Modell `.offen`. Betroffen
   sind alle Übereignungen von 1998 bis 2009. Abhilfe: den Stichtag an den Tag der Handlung (`tag`) binden, oder im Kopf begründen,
   warum für ältere Übereignungen die Vorfassung maßgeblich sein könnte.
3. **`beschlossen`: beratende Stimme nur in Prosa.** Der Fund aus dem ersten Review wirkt fort: `beschlossen ⟨2026,3,1⟩ 8 5 3 2`
   ergibt `.ja`, auch wenn eine der drei Ja-Stimmen von der Finanzprokuratur stammt (dann 2 zu 2, kein Beschluss). Die Funktion hat
   keine Eingabe dafür, und die Parameter `ja`, `nein` sind nicht als Stimmen der Stimmberechtigten benannt. Die „Erledigung“ nennt ein
   Beispiel; die Beispiele bei 4 von 8 zeigen Mehrheit, Gleichstand und Enthaltung, keines die beratende Stimme. Abhilfe: Eingabe
   „beratendes Mitglied anwesend“ (dann `ja + nein < anwesend`) oder umbenannte Parameter samt Beispiel. Dass die Finanzprokuratur beim
   Anwesenheitsquorum mitzählt, ist als Lesart auch im Kopf zu nennen.

### Klasse 3 (Wortlaut, Vollständigkeit, Prosa, Beispiele)

4. **Jahrestag.** Nach § 902 Abs 2 ABGB endet eine nach Jahren bestimmte Frist mit dem Tag gleicher Zahl; das spräche für `.ja` am
   Jahrestag. `.offen` ist als Lesart vertretbar, aber der Kopf nennt § 902 nicht und sagt zugleich, die Frist „endet am Jahrestag“.
5. **§ 1 Abs 2.** Die Begründung „Index nicht im Gesetz“ trägt nur Satz 2. Ob vor der Rückgabe etwas zurückzuerstatten ist (nur Z 1,
   nur bei Gegenleistung des Bundes, nicht für Zahlungen nach § 2b Nationalfondsgesetz), ist eine Regel ohne Index und mit Eingaben
   modellierbar. Mindestens unter `## Nicht modelliert` als Voraussetzung der Rückgabe benennen.
6. **Einstufung „no effect“ im Prüfblatt.** § 5 ordnet eine Abgabenbefreiung an, § 2 Abs 1 Z 2 die Übereignung an den Nationalfonds und
   § 2 Abs 2 die Anhörung des Beirats: Das sind Rechtsfolgen, richtig wäre „nicht modelliert“. § 3 Abs 5 enthält eine Bestellung auf
   drei Jahre. Bei § 4b (Abs 2 letzter Satz, Abs 3) gilt dasselbe in geringem Maß. Als allgemeine Bestimmung für die Fristdauer
   gehört ABGB § 902 hin, nicht nur § 903. Der Hinweis, für die Endtage von Z 2a fehle ein Beispiel, ist überholt.
7. **`## Befunde`, zweiter Punkt, und Docstring.** „Die Befreiung endet mit dem Jahrestag, nicht mit einem Verfahren“ und „ob die
   Übereignung nach § 4 Abs 2 ein Verfahren braucht, ist nicht modelliert“ sind unklar bzw. falsch: § 4 Abs 2 verlangt ausdrücklich
   die Anzeige an das Bundesdenkmalamt und dessen Schweigen über sechs Wochen. Ebenso unverständlich ist bei
   `befreiung_nach_jahrestag` „Der Satz setzt den Jahrestag voraus: Ohne ihn lieferte die Funktion nie `nein`.“
8. **Code-Schrift.** `Fassungsübersicht` im Modulkopf (`## Geltungsbeginn`) ist keine Deklaration und steht nicht in
   `site/code-ohne-api.txt`; die Linkprüfung der Webseite dürfte daran scheitern (nicht ausgeführt). Ohne Backticks schreiben.
9. **Grenzbeispiele.** `ziffer2a` hat kein Beispiel außerhalb des Zeitraums und keines am oberen Ende (29. 1. 1933, 8. 5. und
   9. 5. 1945); eine Verschiebung der oberen Grenze bliebe nach Lektüre unbemerkt (kein Mutationslauf). Für den Stichtag fehlt ein
   Beispiel am 24. 11. 2009, für `beschlossen` eines davor. Die „Erledigung“ des ersten Reviews nennt vier Fälle zu `ziffer2a`; sie
   decken nur 1940 und den 30. 1. 1933.


## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | Behoben: Die Justiz ist als nicht abgefragt genannt. |
| 2 | Beantwortet: Die Grenze bleibt (Vorfassung nicht gelesen); der Kopf sagt jetzt, dass `befreiungFrist` für ältere Übereignungen `offen` antwortet. |
| 3 | Behoben im Docstring von `beschlossen`: Stimmen sind ohne die beratende Stimme zu zählen. |
| 4 | Behoben: § 902 Abs 2 ABGB als Gegenlesart genannt. |
| 5 | Offen: die Rückerstattung bleibt unter „Nicht modelliert“. |
| 6 | Teilweise: §§ 2 und 5 im Prüfblatt als nicht modelliert geführt. |
| 7 | Behoben: Befund und Docstring neu gefasst. |
| 8 | Behoben: keine Code-Schrift mehr. |
| 9 | Behoben: Beispiel zu den Rändern der Z 2a und zum Stichtag ergänzt. |
