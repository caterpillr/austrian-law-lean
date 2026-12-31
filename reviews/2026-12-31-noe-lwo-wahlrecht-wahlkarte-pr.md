# Zweitprüfung: NÖ LWO 2018, §§ 16 bis 60 und 84 (Verzeichnis, Wahlvorschläge, Wahlkarte, Stimmzettel, Fristenzeilen)

Geprüft: `AustrianLawLean/NOeLWO/` (Termine, Waehlerverzeichnis, Wahlvorschlag, Stimmabgabe, Stimmzettel), die Fragen,
`AustrianLawLean/Alltagsfristen/NOeLWO.lean` und `site/beitraege/fristen/NOeLWO.md`. Grundlage: Gesamttext (Stand 31. 12. 2026) und
gespeicherte Seiten. Ohne neuen RIS-Abruf und ohne Build.

## Vorgehen

* Vor dem Modell aus dem Text gerechnet (Wahltag 3. 3. 2030, Stichtag 4. 12. 2029): Vorlage 4. 2. 13 Uhr, Ergänzung und
  Zurücknahme 8. 2., Abschluss 12./13. 2., Wahlkarte 27. 2. bzw. 1. 3. 12 Uhr, Anlegung 22. 12., Berichtigung bei Beginn 27. 12.
  bis 5. 1. sicher und am 6. 1. offen, Entscheidung 12./13. 1., Beschwerde 6. 1., Unterschriften 25/26/40. Das Modell stimmt darin
  überein (Entscheidung: Fund 6).
* Prüfblatt: §§ 23/25/26, 38 bis 40 und 45 bis 49/51 bis 55 nachgelesen; keine Wirkung auf die modellierten Ergebnisse, bestätigt.
* Rechtsprechung an den gespeicherten Seiten wiederholt: Normsuche bei VfGH, VwGH, LVwG ohne Treffer; WI2/2025 zurückgewiesen;
  LVwG-W-11/001-2015 wendet die alte Wahlordnung an. Bestätigt.
* Frühere Prüfung, Klassen 1 und 2 (Funde 1 bis 12): im Code erledigt. Bei Fund 3 bleibt ein Rest (Funde 1 und 6 unten).

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine Funde.

## Klasse 2 (Widerspruch zwischen Text, Modell und Prosa)

1. `Waehlerverzeichnis.lean`, Docstring von `lwo_beispiel_termine`: ‚Berichtigungen bis 6. Jänner 2030 einzubringen und bis
   13. Jänner zu entscheiden‘. `berichtigungRechtzeitig` gibt für den 6. 1. `offen`. Richtig: ‚bis 5. Jänner sicher, am 6. offen;
   Entscheidung bis 12. oder 13. Jänner‘.
2. `Waehlerverzeichnis.lean`, Abschnitt ‚Geltungsbeginn‘: ‚für Stichtage vor dem 1. Mai 2020 `offen`‘. Die Funktion vergleicht den
   Beginn der Einsicht, nicht den Stichtag. Richtig: ‚für einen Einsichtsbeginn vor dem 1. Mai 2020‘.
3. `site/beitraege/fristen/NOeLWO.md`, Zeile Beschwerde: ‚schriftlich bei der Gemeinde‘. § 24 Abs 1 sagt ‚schriftlich Beschwerde
   an das Landesverwaltungsgericht erheben‘ und nennt keine Einbringungsstelle; Abs 2 und 3 (Verständigung durch die Gemeinde,
   Weiterleitung) lassen nur darauf schließen. Richtig: ‚schriftlich an das Landesverwaltungsgericht‘, die Einbringung bei der
   Gemeindewahlbehörde höchstens als Schluss kennzeichnen. Danach die Prüfsumme der Zeile erneuern.

## Klasse 3 (überzogen oder nicht abgedeckt)

4. `Wahlvorschlag.lean`, `bewerberAufnehmbar`: § 28 Abs 4 verlangt beim Bezirkswahlvorschlag die Eintragung ‚im Wirkungsbereich
   der betreffenden Bezirksbauernkammer‘. Der Docstring sagt nur ‚in einem Wählerverzeichnis‘; wer in einem anderen Bezirk steht,
   ergibt so `true`. Richtig: Eingabe `ebene` samt ‚im Wirkungsbereich‘, oder die Eingabe so benennen und beschreiben.
5. `Stimmabgabe.lean`, `rechtzeitigEingelangt`, Ziel `eigenerSprengel`: Eine Karte, die vor dem Wahltag bei der
   Sprengelwahlbehörde einlangt, ergibt `false` und damit über `nichtig` ‚nichtig‘. § 56 Abs 2 erlaubt diesen Weg ‚am Wahltag‘,
   Abs 4 Z 2 sagt aber ‚bis zum Wahlschluss‘. Richtig: `offen`, oder die Lesart unter ‚Annahmen‘ mit Beispiel nennen.
6. `Waehlerverzeichnis.lean`, `entscheidungBis`: ein fester Tag (13. 1.), obwohl die Zählweise offen ist. Der Docstring sagt es,
   das Ergebnis nicht. Richtig: beide Enden, oder die Lesart in Beispiel und Befund mitführen (siehe Fund 1).
7. Stellen-Tags beanspruchen mehr als modelliert: `@key p33` (Streichung auf den anderen Vorschlägen und Verbleib auf dem zuerst
   eingelangten fehlen), `@key p34/abs1` (Streichen der Überzähligen und Veröffentlichung fehlen), `@key p56/abs2` (nur die
   Einlangensfrist; Inhalt der Erklärung und Verschließen fehlen), `@key p28/abs4` (Unterzeichnende fehlen). Richtig: Tags auf
   Sätze einschränken und den Rest als `@nicht-modelliert` mit Grund führen.
8. `Stimmzettel.lean`, Befunde und Modultabelle: ‚Verschiedene Parteien auf zwei Zetteln‘ und ‚Leerer Zettel neben dem gültigen
   schadet nicht‘ stehen als Allaussagen; die genannten Sätze prüfen nur Beispiele. Richtig: allgemeine Sätze oder ‚im Beispiel‘.

## Klasse 4 (kleinere Unschärfen)

9. `Stimmzettel.lean`, `lwo_hoechstens_eine_stimme`: Name und Befund (‚höchstens eine Stimme‘) folgen aus dem Typ `Stimme`;
   bewiesen ist die Herkunft von einem amtlichen Zettel.
10. `Stimmzettel.lean`, `gewaehlt`: `markiert := [1, 1]` (dieselbe Liste zweimal gekennzeichnet) ist ungültig, obwohl § 60 Abs 1 Z 4
    zwei Listen meint. Richtig: Doppel entfernen oder an der Eingabe ‚jede Liste einmal‘ verlangen.
11. `Wahlvorschlag.lean`, `entscheidungsErklaerungBis`: Bei einer Aufforderung nach dem 23. Tag kommt ein Tag vor der
    Aufforderung heraus (10. 2. ergibt 8. 2.). Richtig: `none`.
12. `Wahlvorschlag.lean`, `zurueckgezogen`: mehr Unterfertigte als Unterzeichner (10, 20) ergibt `ja`. Unmögliche Eingabe abfangen
    oder die Zahl als ‚davon Unterzeichner des Vorschlags‘ beschreiben.
13. `Termine.lean`, Docstring von `inkraft2022`: § 42 fehlt in der Aufzählung (der Modulkopf nennt ihn).
14. `Stimmabgabe.lean`, `lwo_duplikat_nie`: `rfl`-Satz, nicht als ausgewiesen gekennzeichnet.
15. `Fragen`, `lwo_frage_wahlkarte_spaet`, und `Alltagsfristen`, `nlwo_fristen_wahlkarte`: Die Prosa nennt auch den
    Sprengel-Weg bzw. die Übergabe, der Satz beweist nur den verneinten Fall. Richtig: zweite Konjunktion ergänzen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Docstring von `lwo_beispiel_termine` berichtigt: sicher bis 5. 1., 6. 1. offen, Entscheidung 12. oder 13. 1. |
| 2 | Geltungsbeginn spricht jetzt vom Einsichtsbeginn. |
| 3 | Zeile der Übersicht: Beschwerde schriftlich an das Landesverwaltungsgericht; Prüfsumme erneuert. |
| 4 | Parameter und Docstring von `bewerberAufnehmbar` nennen das je Ebene verlangte Verzeichnis. |
| 5 | Einlangen bei der eigenen Sprengelwahlbehörde vor dem Wahltag: `none` statt „nicht rechtzeitig“. |
| 6 | `entscheidungBisFrueher` rechnet die zweite Zählweise; im Beispiel stehen beide Enden. |
| 7 | Tags auf die abgebildeten Sätze beschränkt, der Rest als nicht modelliert; zu § 34 Abs 1 (ein Satz) nennt der Docstring das Fehlende. |
| 8 | Befunde sagen „im Beispiel“. |
| 9 | Befund und Docstring zu `lwo_hoechstens_eine_stimme` umformuliert. |
| 10 | Eingabe beschrieben: jede Liste höchstens einmal. |
| 11 | Aufforderung nach dem 23. Tag vor dem Wahltag: `none`, mit Beispiel. |
| 12 | Mehr Unterfertigte als Unterzeichner: `none`, mit Beispiel. |
| 13 | § 42 im Docstring ergänzt. |
| 14 | `lwo_duplikat_nie` als ausgewiesen gekennzeichnet. |
| 15 | Frage und Übersichtssatz zeigen jetzt auch den zweiten Weg. |
