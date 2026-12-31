# Zweites Review: KJH-Verordnungen Kärnten (K) und Salzburg (S), Fragen (F), 31. 12. 2026
Methode: erst Normtexte und Signaturen, dann Modell, dann erstes Review. Kein Build, keine Datei im Repo geändert, keine RIS-Abfrage.
K = KrntKJHKV/Kraefte.lean, S = SbgKJHWV/Wohnformen.lean, F = Fragen/KjhVerordnungenRest.lean.

## Klasse 1 (falsches Ergebnis)
1. F `frage_einfuehrung_kaernten` (Frage und Antwort): „ohne Ausbildung und ohne Erfahrung“, Antwort „Ja, 100 Einheiten“.
   § 4 Abs 1 gilt nur für Fachkräfte. Ohne Ausbildung und Erfahrung ist man in der Regel keine (§ 3 Abs 1, 6, 7; Ausnahmen
   § 13 Abs 1, § 14 Abs 1). Als sonstige Kraft mit regelmäßigem Kontakt zu Minderjährigen gilt § 16 Abs 6: 16 Einheiten in 2 Jahren.
   Fix: Frage auf „als Fachkraft mit abgeschlossener Ausbildung, ohne Berufserfahrung in der Kinder- und Jugendhilfe“; Antwort
   um einen Satz zu § 16 Abs 6 ergänzen. Satz bleibt unverändert.

## Klasse 2 (irreführend, Bedingung fehlt)
2. F dieselbe Antwort, K `fristPflicht`/`uebergangsfall`: „§ 17, das ist offen“. Offen ist nichts: § 17 Abs 6 nimmt am 1. 7. 2024
   Eingesetzte (oder 1 Jahr in den 10 Jahren davor) aus; Abs 7 gibt für Einsatz danach und vor 1. 7. 2025 die Fristen 1. 7. 2028
   (§ 4, § 5 Abs 3) und 1. 7. 2027 (§ 16 Abs 6). Fix (Minimum): Antwort „das Modell rechnet diese Fälle nicht; der Text nimmt
   einen Teil aus und setzt sonst Fristen bis 1. 7. 2027 bzw. 2028“. Besser: Abs 7 rechnen und `uebergang` (Abs 6) → `.nichtPflichtig`.
3. K `zweiDrittelAusbildung`: `true` auch für die nach § 14 Abs 3 Ausgeschlossenen (§ 5, § 6 Abs 2, § 7 Abs 1, § 8 Abs 1,
   Einrichtungen § 9 Abs 1, § 11, § 12); Anleitung und Reflexionsgespräch (Abs 1) fehlen. Kopf „Nicht modelliert“ nennt Abs 2 bis 3
   nur „Psychotherapie in Ausbildung“, was für Abs 3 falsch ist. Fix: Docstring „nur die Ausbildungsschwelle; Anleitung,
   Reflexionsgespräch und die Ausschlüsse des Abs 3 nicht geprüft“, Kopf berichtigen. (Im ersten Review offen geblieben.)
4. S Kopf „Nicht modelliert“ und `Form`: § 1 Abs 2 fehlt ganz (Kinderdörfer, Sonderwohnformen für minderjährige Fremde,
   Mutter-Kind-Einrichtungen, Krisen- und Eltern-Kind-Einrichtungen für Säuglinge/Kleinkinder fallen nicht unter die Verordnung).
   Alle Funktionen setzen den Anwendungsbereich still voraus. Fix: im Kopf und in F (WG-Frage) als Annahme nennen.

## Klasse 3 (klein)
5. F `frage_abgabe_salzburg`: Beispieljahr 2027, der 30. 6. 2027 ist ein Mittwoch; „1./2. Juli offen wegen Wochenende“ ist für dieses
   Jahr gegenstandslos (Modell vorsichtig, nicht falsch). Fix: Jahr 2029 (30. 6. Samstag) oder Antwort „das Modell prüft den Wochentag nicht“.
6. K `fristPflicht`, S `abgabeRechtzeitig`: Fristende von Hand (Ende + 3 Tage, fester 2. Juli), AGENTS.md verlangt
   `Grundlagen/Fristende.lean`. Fix: Bausteine verwenden oder die Abweichung im Kopf begründen.
7. F `frage_elementarpaedagogik_kaernten`: § 3 Abs 6 (psychosoziale Ausbildung und Kenntnisse auf andere Weise) fehlt in der
   Antwort neben Abs 7. Fix: als weiteren möglichen Weg nennen.
8. K `istFachkraft`: „einer der drei Wege genügt“ ohne Vorbehalt; § 12 Abs 4 schließt Abs 6 aus, §§ 8 bis 14 weichen ab.
   Fix: Docstring „allgemein nach § 3; Sonderregeln, insbesondere § 12 Abs 4, nicht geprüft“.
9. S Kopf „Geltungsbeginn“: „§ 7 Abs 2 (seit 26. November 2015)“ ist das Datum der Dokumentfassung; § 22 Abs 3 ändert 2015 nur
   § 7 Abs 4, Abs 2 gilt laut § 22 Abs 2 seit 1. 7. 2010. Fix: „davor nicht gelesen“.
10. S `auslastungMindest`: nach der Korrektur ist der Wert keine Mindestauslastung (höher ist `offen`). Fix: umbenennen oder Docstring.
11. S Modultabelle nennt `abgabeRechtzeitig` in der Spalte für Sätze; es ist eine Definition. Fix: `intensivAnteil_weniger_genuegt` allein.
12. K Kopf: „Fassung: Fassung:“ doppelt, Satz „Frühjahr 2020: …“ unverständlich, Dokumentnummer des gelesenen § 17
    (`LKT40019800`) fehlt; `LKT40017822` ist die alte Fassung ohne Abs 7. Fix: redigieren, Nummer ergänzen.

## Geprüft, ohne Fund
Fragen-Sätze Strafregister, WG-Plätze, Inkrafttreten; Praxisdeckel, 10 Jahre, 24 Monate, Drittel, zwei Drittel (§ 12 Abs 3),
§ 16 Abs 6/7 Zahlen; Salzburg Plätze, 5 %, 20/30 m², 97/94 %, Nachtstunden, Beidienst, 5 Jahre, § 21 Abs 1; Satznamen gegen Aussage.
Nicht geprüft: Build, Rechtsprechung, Materialien.

## Erledigung

* Klasse 1 (Frage zum Einführungslehrgang): Frage auf Fachkräfte mit Ausbildung gestellt, § 16 Abs 6 und § 17 Abs 6 und 7 in der Antwort genannt.
* Klasse 2: Docstring von `zweiDrittelAusbildung` und Kopf zu § 14 Abs 2 und 3 berichtigt; § 1 Abs 2 Salzburg unter „Nicht modelliert“.
* Klasse 3: Kopftexte berichtigt. Offen gelassen: Fristenden ohne `Grundlagen/Fristende` (am und nach dem Jahrestag `offen`), Wortwahl `auslastungMindest`, Jahr der Abgabefrage, § 3 Abs 6 in der Antwort zur Elementarpädagogik, Vorbehalt bei `istFachkraft`.
