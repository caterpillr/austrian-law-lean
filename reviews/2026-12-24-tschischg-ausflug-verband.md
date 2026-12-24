# Gegenprüfung: TSchischG, Ausflugsverkehr, Fortbildung, Verband, Disziplin, Aufsicht (24. 12. 2026)

## Gegenstand

`AustrianLawLean/TSchischG/{Ausflugsverkehr,Fortbildung,Verband,Disziplin,Aufsicht}.lean` und `Fragen/SchischulVerband.lean`,
gegen die Gesamtfassung und das Erkenntnis LVwG-2024/24/2763-1 (gespeicherte Seiten, keine neuen RIS-Abrufe). Zuerst eigene Antworten
aus dem Gesetzestext, dann Vergleich. Kein Build, nur Lesen.

Die Randfälle stimmen mit der eigenen Rechnung überein: Meldung 19. 12. 2026 offen; Tätigkeit 1. 5. 2027 bis 31. 5. 2028; Inhaber am
1. 1. 2027 nein; Disziplinartat 3. 3. 2025 bis 3. 3. 2028; § 58 Abs 3 am 4. 1. 2027 offen; Aufsichtsorgan sicher ab 5. 1. 2027.

## Befunde

1. **Klasse 1. `Aufsicht.wahlUngueltig`: Aufhebung von Amts wegen wird verneint.** § 55 Abs 7: Die Landesregierung hat „auf Antrag ...
   oder von Amts wegen“ die Wahl für ungültig zu erklären. Die Funktion verlangt `antragRechtzeitig`; `wahlUngueltig .ja .ja false = .nein`,
   auch wenn am selben Tag `amtswegigZulaessig` gilt. Der Docstring nennt den Amtsweg.
   Vorschlag: Eingaben Antrag (rechtzeitig, von anwesendem Wahlberechtigten) und Stichtag; `antrag || amtswegigZulaessig`; Beispiel ohne
   Antrag innerhalb der zwei Monate mit `.ja`.

2. **Klasse 2. `Fortbildung.anzuerkennenNachLvwG`, `lvwg_ohne_regelung`, Kopf (Befunde, Spannungen): Erkenntnis verkürzt.** Die
   Erwägungen (V) sagen zuerst selbst: maßgeblich sei nach dem klaren Wortlaut »allein die fachlich-inhaltliche Gleichwertigkeit und nicht
   eine gesetzliche Grundlage«. Erst danach stellt das Gericht auf fehlende Rechtsgrundlage ab und begründet daneben inhaltlich (USI: keine
   prüfbaren Ausbildungsziele oder Leistungsüberprüfungen; BSA: kein Bezug zu den Tiroler Ausbildungsrichtlinien und Standards). Das Modell
   macht daraus eine harte Bedingung „gleich wie die Inhalte beurteilt werden“; das trägt die Entscheidung nicht. Kopf und Spannung
   verschweigen den Gegensatz und die inhaltlichen Gründe. Das wörtliche Zitat und die Revisionszulassung stimmen.
   Vorschlag: Ohne Regelung/Aufsicht `offen` (bzw. Lesart mit beiden Sätzen), beide Stellen im Kopf zitieren, Satz und Spannung anpassen.

3. **Klasse 2. `Aufsicht.aufhebungsfristBis` / `beschlussWirksam`: Höchstfrist still verschoben.** § 55 Abs 5 ist eine Frist der Behörde,
   an deren Ablauf keine Parteihandlung hängt. Mitteilung 13. 11. 2026: sechs Wochen bis 25. 12.; das Modell sagt am 26. 12. „nicht wirksam“.
   AGENTS.md verlangt hier offen oder den rechnerischen Tag mit benannter Lesart; `amtswegigZulaessig` verschiebt im selben Modul nicht.
   Außerdem sagt `aufgehoben_nie_wirksam` mehr als die Eingabe hergibt: Eine verspätete Aufhebung (nach der Frist) ist nicht unterschieden.
   Vorschlag: zwischen 25. und 28. 12. `offen`; Parameter „innerhalb der Frist aufgehoben“.

4. **Klasse 3. `Verband.angenommenImUmlauf`: Lesart fest verdrahtet.** § 45 Abs 6 mit Abs 5: Eine erklärte Enthaltung kann auch als
   „keine Stimmabgabe“, also Ablehnung, gelten; dann ist `⟨3,1,6⟩` bei 10 abgelehnt, das Modell sagt `some true`. Der Docstring nennt die
   Lesart, aber kein Satz zeigt den Unterschied. Außerdem fehlt die Voraussetzung „In dringenden Fällen“ (weder Eingabe noch Annahme).
   Vorschlag: bei Abweichung offen (oder Gegenlesart als Funktion); Dringlichkeit in „Nicht modelliert“ oder als Eingabe.

5. **Klasse 2. `Fragen.frage_umlauf`.** „Der Verband“ kann nicht im Umlauf beschließen, nur der Landesausschuss und nur in dringenden
   Fällen (§ 45 Abs 6); die Antwort nennt beides nicht. „Zehn Mitglieder“ und 3+1+6=10 passt nicht zum Docstring, wonach
   `stimmberechtigt` die „übrigen“ Mitglieder sind (bei zehn also neun; die Stimme des Präsidenten ist nirgends behandelt).
   Vorschlag: „Landesausschuss, dringender Fall“, Zahlen mit neun Empfängern oder Annahme zur Präsidentenstimme nennen.

6. **Klasse 3. `Aufsicht.organIstPartei`, PRUEFBLATT „§ 51 no effect“.** § 51 Abs 1a wendet § 52 Abs 1 und 2 sowie § 54 (ohne Abs 2
   lit e) auf die Unterstützungspersonen der BVB an, und dem Verband kommt dort **keine** Parteistellung zu. Der Docstring sagt „der Verband
   ist in jedem Fall Partei“. § 51 hat also Wirkung auf das Paket.
   Vorschlag: Docstring auf Aufsichtsorgane des Verbandes einschränken, § 51 Abs 1a unter „Nicht modelliert“, Prüfblatt berichtigen.

7. **Klasse 3. `Ausflugsverkehr.Pflichten.folgemeldungen`: 18-Monats-Meldung.** § 57 Abs 1 lit i nennt „§ 4b Abs. 1, 1b oder 2“, nicht
   Abs 1a; Abs 1 gilt mit Europäischem Berufsausweis nicht. Ob die versäumte 18-Monats-Wiederholung strafbar ist (etwa über „§ 4a Abs. 4“),
   ist offen; das Modell und der Kopf sagen dazu nichts. Vorschlag: als Wortlautfrage in den Kopf, dafür Ausgang `offen`.

8. **Klasse 3. `Disziplin.neuwahlRechtzeitig`.** Inkrafttreten ist „mit dem Ablauf“ des 2. 1. 2026; nach dieser Zählung endet das Jahr am
   2. 1. 2027 (Samstag), und der 3. 1. wäre nicht sicher `ja`. Die Lesart ist nicht genannt. Zudem gibt eine Wahl vor dem 3. 1. 2026 `ja`,
   obwohl § 58 Abs 3 die Wahl nach der neuen Fassung verlangt. Vorschlag: Gegenlesart nennen, frühere Tage `nein` oder `offen`.

9. **Klasse 3. `Fortbildung.eingehalten` und `frage_inhaber_fortbildung`.** § 40 Abs 3 (triftige Verhinderung, dann nächste Veranstaltung)
   geht weder in die Funktion noch in die Antwort „Nein“ ein. Vorschlag: Vorbehalt in Antwort und Docstring.

10. **Klasse 4. Prosa.** (a) `frage_jahresmeldung`: „Ja, bis ...“ auf eine „Bis wann“-Frage; „31. Mai 2028“ ist nur als Berichtsjahr
    bewiesen. (b) `frage_versicherung_ohne_lehrkraefte`: „gleich wie die übrigen Wertungen ausgehen“ zeigt der Satz nur am Muster.
    (c) Docstring `eingehalten_ja_gdw` („Am Tag der letzten Teilnahme ...“) beschreibt nicht den Satz. (d) `Verband`, Überschrift
    „§ 44 Abs 2“: nur § 45 Abs 2 ist modelliert.

## Geprüft ohne Befund

Richtung von `tatbestandLitI`, `darfAusueben`, `massnahme51a`; Beschlussfähigkeit §§ 44 Abs 5, 45 Abs 5; Grenzen 5 v. H., 1 000 Euro,
fünf Jahre, drei Jahre; Stichproben der Wortlautzitate §§ 45, 50, 51a, 52, 54, 57. PRUEFBLATT „no effect“: § 56 und § 56d bestätigt,
§ 51 nicht (Befund 6).

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 | `Aufsicht.wahlUngueltig` hat die Eingabe `amtswegig`; ohne Antrag, aber bei zulässiger Aufhebung von Amts wegen, ist eine erwiesene, einflussreiche Rechtswidrigkeit `ja`. Beispiele ergänzt. |
| 2 | `Fortbildung.Auswaertige.anzuerkennenNachLvwG` gibt für ungeregelte Veranstalter höchstens `offen`; Satz und Modulkopf nennen den Widerspruch in den Erwägungen und die inhaltlichen Mängel. |
| 3 | `Aufsicht.aufhebungsfrist` rechnet beide Enden (`offen` dazwischen); `beschlussWirksam` nimmt den Tag der Aufhebung und unterscheidet rechtzeitige von verspäteter Aufhebung. |
| 4 | `Verband.angenommenImUmlauf` hat die Eingabe `dringend`; beide Lesarten zur Enthaltung werden gerechnet, bei Abweichung `none` (Beispiel). |
| 5 | Frage neu gestellt: Landesausschuss, dringender Fall, neun übrige Mitglieder. |
| 6 | Neue Funktion `Aufsicht.verbandIstPartei` (§ 51 Abs 1a), Docstring und Modulkopf berichtigt. |
| 7 | Feld `ebaMeldung` getrennt; fehlt nur die Meldung nach § 4b Abs 1a, ist der Tatbestand `offen` (Lesart, vermerkt). |
| 8 | `Disziplin.neuwahlRechtzeitig`: bis 2. Jänner 2027 `ja`, 3. und 4. Jänner `offen`; Gegenlesart im Docstring; Wahl vor dem Inkrafttreten `offen`. |
| 9 | Verhinderung nach § 40 Abs 3 in Docstring und Frage vorbehalten. |
| 10 | Frage zur Jahresmeldung als Ja-Frage, beide Daten bewiesen; allgemeiner Satz für die Versicherungsfrage; Docstring und Zwischenüberschrift berichtigt. |
