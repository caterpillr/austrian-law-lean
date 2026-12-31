# Review 2026-12-28: NÖ LVBG (Aufnahme, Geldleistungen, Vorrückung, Sonderurlaub, Ergänzung Beendigung)

Klassen: 1 falsches Ergebnis, 2 irreführend/unvollständig, 3 kleiner, 4 Prosa. Pfade unter `AustrianLawLean/`. Nichts gebaut, keine Datei im Repo geändert.

## Klasse 1
1. **15. November ist nach diesem Gesetz Feiertag.** `NOeLVBG/Geldleistungen.lean`: `monatsentgeltTag`, `sonderzahlungTag`, Lesart „Arbeitstag“, Befund 1; `Fragen/VertragsbediensteteBezuege.lean`: `frage_noe_viertes_quartal`.
   § 14a Abs 5 (`LNO40071248`): „Als Feiertag im Sinne dieses Gesetzes gelten: … 15. November (Fest des Landespatrones) …“; § 26 Abs 2: „Sind diese Tage keine Arbeitstage, so ist die Sonderzahlung am vorhergehenden Arbeitstag auszuzahlen.“
   Modell: `sonderzahlungTag 2027 4` = 15. 11. (Montag), ebenso das Novemberentgelt. Richtig: 12. 11. 2027. Der Modulsatz, das Gesetz sage nichts, ist falsch.
   Vorschlag: eigener LVBG-Kalender (ARG plus 15. 11.); Beispiele 12. 11. 2027 und 14. 11. 2028; Befund und Antwort „vor dem 15. November, weil dieser Feiertag ist“; Satz statt `sonderzahlungsMonat 4 = some 11`.
2. **§ 10 Abs 6 Z 5 zu eng.** `NOeLVBG/Aufnahme.lean`: `Ende.zeitablauf`, `ausgenommen`. Text: „ein auf bestimmte Zeit eingegangenes Dienstverhältnis endet.“ Er verlangt keinen Zeitablauf.
   Befristetes Verhältnis, vorzeitig durch Kündigung oder einvernehmlich beendet: Modell `some .ja`. Vorschlag: eigenes Feld `befristet` (dann `nein`; will man die enge Lesart „durch Zeitablauf“ behalten, `offen`).
3. **§ 10 Abs 6 Z 3 nur bei Beendigung durch Bedienstete.** `Aufnahme.lean`: `Ende.durchBediensteten`. Text: „das Land dem Vertragsbediensteten einen wichtigen Grund zur vorzeitigen Auflösung oder zur Kündigung … gegeben hat“.
   Einvernehmliche Lösung (`.sonst`) nach einem solchen Grund: Modell `some .ja` und `ersatz` dreifach. Vorschlag: `landGabGrund` als eigenes Feld, unabhängig von der Beendigungsart.
4. **§ 28: Ausscheidensmonat überschreibt jedes Vierteljahr.** `Geldleistungen.lean`: `bemessungsMonat`. `bemessungsMonat 1 (some 11) = some 11`, obwohl die Zahlung für das 1. Vierteljahr im März längst nach dem Märzbezug zustand.
   „als Monat der Auszahlung gilt beim Ausscheiden … der Monat des Ausscheidens“ trifft nur die noch offene Zahlung. Vorschlag: nur anwenden, wenn das Ausscheiden vor dem Zahltag im betreffenden Vierteljahr liegt, frühere Vierteljahre unberührt, spätere `none`. Auch `sonderzahlungTag` nennt beim Ausscheiden (§ 26 Abs 2 Satz 3) still den regulären Tag: Eingabe oder Hinweis im Doc.

## Klasse 2
5. `Sonderurlaub.lean`: `unberuecksichtigtZuVerfuegen`. 400 Tage Karenz mit Rechtsanspruch oder nach Abs 4 ergeben `.ja`, obwohl sie nach § 49 Abs 3 und 4 „voll wirksam“ bleiben (ebenso Frühkarenz, Abs 9). Abs 3/4 stehen unter „Nicht modelliert“, die Funktion schließt sie aber nicht aus. Vorschlag: Eingabe `vollWirksam` je Abschnitt oder Voraussetzung im Doc.
6. `Fragen/VertragsbediensteteBeendigung.lean`: `frage_noe_anfechtung`. „Haben Sie … nicht innerhalb des Monats gegen Entschädigung anerkannt, ist auch die Entschädigung … ausgeschlossen“. Für eine Anerkennung nach Fristende sagt `entschaedigungAusgeschlossen` aber `offen` (OGH Rz 6.2 offen gelassen). Vorschlag: „Ohne jede Anerkennung ausgeschlossen; nach Fristablauf anerkannt: offen.“
   Umgekehrt nennt der Kopf von `Geldleistungen.lean` (Rechtsprechung) die Anerkennung ohne die Monatsfrist: ergänzen.
7. `NOeLVBG/Beendigung.lean`: 9 ObA 28/25w fehlt in `## Rechtsprechung` (dort „kein Treffer“), und es gibt keine `## Spannungen`, obwohl § 63 Abs 6 Satz 2 („führt zum Ausschluss einer Entschädigung“) und der OGH (Rz 9: insoweit unanwendbar) in Spannung stehen. Beides ergänzen (Art: Einschränkung). Zitat und Wiedergabe der Entscheidung sind sonst treu.
8. `frage_noe_fruehkarenz`: „Reicht es …? Nein.“ § 49 Abs 6 nennt keine Folge der verspäteten Bekanntgabe. Vorschlag: „Die Frist ist versäumt (spätestens 15. April); ob der Anspruch damit verloren ist, sagt das Gesetz nicht.“
9. `Geldleistungen.lean`: `zeitraum`/`anspruch` rechnen nur ganze Monate; § 62 Abs 1 kennt 1 und 2 Wochen (unter einem Jahr). Diese Fälle sind nicht ausdrückbar. Auch „Verschulden des Dienstgebers“ ist keine Eingabe. Vorschlag: Zeitraum in Tagen oder beides unter „Nicht modelliert“/Annahmen nennen.
10. `Vorrueckung.lean`: `termin_nach_vortag`, Doc „liegt höchstens ein Jahr nach dem maßgebenden Tag“; bewiesen ist nur Kalenderjahr d oder d+1. Doc und Name anpassen oder die Tagesschranke beweisen.

## Klasse 3
11. `Aufnahme.imZeitraum`: Ende 30. 9. 2026, am 31. 3. 2027 sicher `nein`. Ob sechs Monate nach einem Monatsletzten am 30. oder 31. 3. enden, ist eine Lesart: `offen`.
12. `Aufnahme.staatsbuergerschaft`: Drittstaat mit `ausnahmeAbs2 := .nein` gibt `nein`; gleichgestellte Personen nach Unionsrecht oder Abkommen (Schweiz, Familienangehörige; § 72 Z 5, 6) fehlen unter „Nicht modelliert“.
13. `ausserordentlichImRahmen`: § 30 Abs 3 nennt für den 1. 1./1. 7. nur die „höhere Entlohnungsstufe“, nicht die Höchststufenzulage.
14. `ruht`: eine frühere Verhinderung „nur Erhaltung“ vor dem 6. 1. 2026 zählt als Beginn der Kette. § 49 Abs 6 Satz 3 (Ende bei Aufhebung des Haushalts) fehlt unter „Nicht modelliert“. Höchststufenzulage Schema II steht in § 24 Abs 2, zitiert ist nur § 23 Abs 3.

## Klasse 4
15. `austritt_mindestens_drei_monate` sagt „höchstens drei Monate ohne Einrechnung“, der Name das Gegenteil. „Unbegrenzt überschreiten“ (`Aufnahme.lean`) ist kein Gesetzeswortlaut, also ‚…‘. `frage_noe_vorrueckung`: „Ja“ auf „Ab wann“.

## Gegenprobe
Vor dem Lesen des Modells selbst beantwortet: §§ 4, 25 Abs 4, 29 Abs 3, 30 Abs 2, 49 Abs 2 und 6, § 7 Abs 4 und § 27 Abs 1 decken sich; Abweichungen sind 1, 8 und 11. § 69: Ausschlüsse richtig angegeben.
„Nicht modelliert“ nachgelesen: § 25 Abs 5 (betrifft § 40 Abs 7, nicht Krankheit: ohne Folge), § 26 Abs 2 Satz 3 (Fund 4), § 49 Abs 3/4 (Fund 5).
Judikatur wiederholt: Entscheidungstexte Justiz, Suchworte ‚NÖ LVBG‘: 28 Treffer wie angegeben; Rechtssätze zur Norm: 7, keiner zu §§ 4, 10, 26, 28, 29, 49. Die 28 Volltexte nicht alle gelesen. 9 ObA 225/01f trägt das Zitat.

## Erledigung

| Fund | Stand | Was geschah |
|---|---|---|
| 1 | behoben | `lvbgKalender` (gesetzliche Feiertage und 15. November) in `Geldleistungen`, fest verdrahtet statt Kalenderparameter; neuer Satz `fuenfzehnter_november_nie_arbeitstag`; Lesart, Befund und `frage_noe_viertes_quartal` berichtigt (12. November 2027). Der 15. November steht auch in der Fassung des § 14a zum 1. Jänner 2015. |
| 2 | behoben | `Wechsel.befristet`; Z 5 gilt für jedes Ende eines befristeten Verhältnisses. |
| 3 | behoben | `Wechsel.landGabGrund`, unabhängig davon, wer beendet; `Ende` unterscheidet nur noch, ob das Land beendet hat. |
| 4 | behoben | `bemessungsMonat` mit dem Tag des Ausscheidens: bezahlte Vierteljahre bleiben, spätere sind `none`. `sonderzahlungTag` nennt die Grenze (§ 26 Abs 2 Satz 3). |
| 5 | behoben | Eingabe `Urlaubsabschnitt.vollWirksam`; für den letzten Urlaub der Kette wird nichts verfügt. |
| 6 | behoben | Antwort von `frage_noe_anfechtung` und Kopf von `Geldleistungen` nennen die Monatsfrist und den offenen Fall. |
| 7 | behoben | `Beendigung`: Entscheidung unter Rechtsprechung, neuer Abschnitt Spannungen (Einschränkung). |
| 8 | behoben | Antwort von `frage_noe_fruehkarenz`: Frist versäumt, Rechtsfolge im Gesetz nicht genannt. |
| 9 | als Grenze ausgewiesen | Ein- und Zwei-Wochen-Fristen unter Nicht modelliert; das Verschulden des Dienstgebers ist als Annahme genannt. |
| 10 | behoben | Doc-Kommentar von `termin_nach_vortag` sagt nur, was bewiesen ist. |
| 11 | behoben | `imZeitraum` ist eine `Wertung`; nach einem Monatsletzten ist der Rest des sechsten Folgemonats `offen`. |
| 12 | als Grenze ausgewiesen | `Aufnahme`, Nicht modelliert. |
| 13 | als Lesart ausgewiesen | `Vorrueckung`, Lesarten und Doc von `ausserordentlichTagZulaessig`. |
| 14 | behoben | `ruht` beginnt keine Kette mit einer Erhaltungskur vor dem 6. 1. 2026 (mit Beispiel); § 24 Abs 2 genannt. § 49 Abs 6 Satz 3 unter Nicht modelliert. |
| 15 | behoben | Satz heißt `austritt_bis_drei_monate_voll`; Überschrift ohne Zitatzeichen; Frage zur Vorrückung als Ja/Nein-Frage. |
