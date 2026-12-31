# Review 31. 12. 2026: ARHG Auslieferung, EStA-DG, Fragen Rechtshilfe

Grundlage: lokale RIS-Gesamttexte (10002441, 20011552). Kein Lean-Lauf; Modellergebnisse sind von Hand aus den Definitionen gerechnet. Dateien: A = `ARHG/Auslieferung.lean`, E = `EStADG/Durchfuehrung.lean`, F = `Fragen/Rechtshilfe.lean`.

## Befunde

### Klasse 1 (falsche Aussage oder falsches Ergebnis)
1. F `frage_abwesenheit_ja`: „hat auch kein Rechtsmittel ergriffen“ wird als `verzichtOderVersaeumnis := nein` kodiert. Das ist nach § 19a Abs 1 Z 3 lit b gerade umgekehrt: „innerhalb der bestehenden Fristen … kein Rechtsmittel ergriffen hat“ erfüllt die Alternative, wenn Zustellung und Belehrung vorliegen. Darüber sagt die Frage nichts. Vorschlag: in der Frage „das Urteil wurde ihr nie zugestellt“ (oder Antwort „Das ist offen“).
2. F `frage_kosten_grenze`: Gefragt ist nach genau 100.000 Euro, die Antwort beginnt mit „Ja“; das Modell gibt `offen` („jedenfalls …, wenn die Kosten 100.000 Euro übersteigen“). Vorschlag: „Das ist offen. …“.
3. A `todesstrafeHindernis` (§ 20 Abs 3): Für Art-3-widrige Strafen wird `todesstrafeZugesichert` (keine Todesstrafe) wiederverwendet. `art3Strafe := ja, todesstrafeZugesichert := ja` ergibt kein Hindernis, obwohl die Art-3-widrige Strafe nicht ausgeschlossen ist. Zudem heilt die Zusicherung auch die Vollstreckung, obwohl Abs 3 auch Abs 2 („zur Vollstreckung … unzulässig“, ohne Zusicherung) sinngemäß anwendet. Vorschlag: eigenes Feld für die Zusicherung; bei Vollstreckung Hindernis ohne Heilung.
4. A `hindernisse`, Zeile 255 (§ 11 Abs 2): `verfolgung || vollstreckung`, ohne Feld für den Zweck des Ersuchens. Vollstreckungsersuchen mit 1 Monat Rest zu einer Tat mit 24/24 Monaten (`musterFall` mit `vollstreckung := ⟨true, [1]⟩`): `keinHindernisHier`. „noch mindestens vier Monate zu vollstrecken“ wirkt nicht. Vorschlag: Zweck als Eingabe, je Zweck nur dessen Tatbestand.
5. A Kopf Z. 101–102 („Dieses Hindernis steht fest, unabhängig von allen anderen Eingaben“): falsch, mit `vorrangVertrag := true` oder Stichtag vor 1. 11. 2025 ergibt ein Österreicher `nichtGeregelt`. Vorschlag: beide Bedingungen nennen.
6. A Kopf Z. 117–118: § 78 betreffe „nicht die §§ 11 bis 22“. § 78 Abs 5 nennt „§§ 17, 17a“, und Z. 58 stützt sich selbst darauf. Vorschlag: Abs 5 ausnehmen.
7. A Kopf Z. 103–104: „sind alle drei verneint, liegt das Hindernis vor (`abwesenheit_hindernis_nur_ohne_alternative`)“. Der Satz beweist nur die Gegenrichtung (`= ja → alle nein`); auch `beispiel_abwesenheit_offen` deckt den Fall nicht (nur `frage_abwesenheit_ja`). PRUEFBLATT Abschnitt 4 behauptet dasselbe. Vorschlag: Äquivalenz beweisen.
8. A Kopf Z. 9–10 und Modultabelle: „§§ 10 bis 22“ sind nicht modelliert (§§ 10, 13, 16, 17a fehlen); „zehn Bestimmungen“, aufgezählt sind elf.

### Klasse 2 (fehlende Bedingung)
9. A § 16 fehlt ganz, Begründung „Ermessen und Abwägung ohne Rechenregel“ trägt nicht. Abs 1 ist ein hartes Verbot („die der österreichischen Gerichtsbarkeit unterliegen, ist unzulässig“), mit Ausnahmen Abs 2 Z 1/2 und Rückausnahmen Abs 3 (rechtskräftig verurteilt, freigesprochen, außer Verfolgung gesetzt außer nach § 9 Abs 3; bei Z 2 erhebliche Schlechterstellung). Heute: inländische Tat ergibt `keinHindernisHier`. Vorschlag: mit Wertungen einbauen.
10. A § 11 Abs 3 fehlt („darf zusätzlich auch … wegen anderer strafbarer Handlungen … ausgeliefert werden“): eine Tat unter der Schwelle neben einer auslieferungsfähigen ist nicht `unzulaessig`. „ohne eigene Prüffrage“ stimmt nicht; Befund Z. 99–100 einschränken.
11. A `fiskalischVerletzt` (§ 15 Z 2): „ausschließlich“ gilt laut Einleitungssatz auch für Z 2, ebenso „nach österreichischem Recht“; Docstring und Name lassen beides weg (ein Betrug mit Abgabenverletzung würde bejaht). Vorschlag: `ausschliesslichFiskalisch`.
12. A `verzichtOderVersaeumnis` (§ 19a Abs 1 Z 3): „nach Zustellung des … Urteils und nach Belehrung“ fehlt im Feld, der Kopf zitiert Z 3 nur als „…“.
13. A § 19a Abs 2: Sind die Voraussetzungen nicht feststellbar, ist „eine ausreichende Zusicherung“ einzuholen. Das Modell sagt `unzulaessig` bzw. `offen` ohne Eingabe für die Zusicherung. Ihre Wirkung steht nicht ausdrücklich im Text: als offene Lesart führen (Eingabe, mit Zusicherung nicht `unzulaessig`).
14. A `verfolgungAusGrund` (§ 19 Z 3): „oder … andere schwerwiegende Nachteile zu erwarten hätte“ fehlt.
15. A `oesterreichMonate` (§ 11 Abs 1 Satz 2): Es ist „nicht von den durch § 5 Z 4 des Jugendgerichtsgesetzes 1988 geänderten Strafdrohungen auszugehen“; fehlt in Docstring und Kopf (sonst bei Jugendlichen falsche Eingabe). Ebenso § 8 (unbestimmte Maßnahme: Höchstmaß).
16. A § 17a („kann … für unzulässig erklärt werden“) fehlt: abgeurteilt, vollstreckt, ohne Anerkennungspflicht ergibt `keinHindernisHier`. Vorschlag: `offen`. Befund Z. 105–106 nennt §§ 16, 17a, 11 Abs 3 nicht.
17. E `anklageGrund`, Kopf Z. 45–46, Docstring `beispiele_anklage`: Parameter `ruftInlandsgerichtAn` und Kopf lassen „entgegen Art. 36 Abs. 3 EUStA-VO“ weg; so gelesen wäre jede Anklage in Österreich zurückzuweisen (nur der Funktions-Docstring nennt es). Vorschlag: umbenennen und Text ergänzen.
18. E „Nicht modelliert“: § 14 Abs 3 Z 1 bis 3 ist keine Verweisnorm, sondern eine eigene Oder-Regel („hat sich … auszusprechen … wenn“); auch §§ 9 Satz 2 und 10a enthalten Regeln mit Voraussetzungen. Begründung trägt nicht.

### Klasse 3 (Formulierung)
19. A `vorrangVertrag`, Kopf Z. 63: „Unionsrecht“ wird § 1 zugeschrieben; § 1 nennt nur „zwischenstaatliche Vereinbarungen“.
20. E „§ 15 Abs 2 Satz 2 und 3“: Die Zurückweisung ist nur Satz 3 (Satz 1 Einspruch, Satz 2 Mitteilung an das OLG).
21. E Kopf Z. 60: `aussergewoehnlich_nie_nein` beweist „nie `nein`“, nicht „darunter offen“ (nur `grenze_kosten` am Grenzwert).
22. F `frage_staatsbuerger_nein`: Die Annahme „kein Vertrag und kein Unionsrecht geht vor“ gehört in die Antwort (Europäischer Haftbefehl). `frage_zustimmung_ja`: Fall des Art. 25 Abs. 4 EUStA-VO nicht genannt (auch `zustimmung` hat dafür weder Eingabe noch ausgewiesene Annahme).

### Klasse 4 (Stil)
23. A: Für §§ 15, 17, 19, 20, 21, 22 gibt es keinen Satz (ABGLEICH: nur „Verknüpfung in …“); eine vertauschte Verknüpfung fiele nicht auf. A Kopf Z. 9 „Zweite Hauptteil“ statt „II. Hauptstück“.

## Geprüft ohne Befund
§ 11 Abs 1 Grenze 12/13 Monate und Vorsatz; § 11 Abs 2 Summe und Grenze 3/4 (für sich); § 12 Abs 1; § 14 Z 1/2 samt Ausnahme; § 17 (drei Bedingungen); § 18; § 20 Abs 1 und 2; § 21; § 22 Verknüpfung; § 6 Und-Verknüpfung; § 16 strikt größer; § 27 31. 10./1. 11. unter der Datumsannahme; alle Fragen nennen Österreich.
Nicht prüfbar: Inkrafttreten 1. 11. 2025 und übrige Fassungsdaten, NOR-Nummern, Trefferzahlen der Rechtsprechung (kein RIS-Zugriff).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Frage geändert: Annahme „das Urteil wurde nie zugestellt“ (Fragen/Rechtshilfe.lean) |
| 2 | Frage geändert: Antwort „Das ist offen“ bei genau 100.000 Euro |
| 3 | § 20 Abs 3 aus dem Modell genommen (Feld `art3Strafe` entfernt); Vollstreckung ist nicht mehr durch Zusicherung geheilt |
| 4 | Feld `zurVerfolgung` wählt den Tatbestand; Beispiel `beispiel_vollstreckung_ein_monat` |
| 5 | Kopf korrigiert: Vorbehalt Vertrag und Stichtag benannt |
| 6 | Kopf korrigiert: § 78 Abs 5 betrifft §§ 17, 17a |
| 7 | Äquivalenz `abwesenheit_hindernis_nur_ohne_alternative` (Iff) |
| 8 | Modultabelle und Kopf auf die tatsächlich modellierten Bestimmungen geändert |
| 9 | § 16 Abs 1 bis 3 als Wertungen eingebaut; Beispiel `beispiel_gerichtsbarkeit` |
| 10 | Teilweise: Grenze im Befund und Kopf genannt (Zusatzauslieferung nicht erfasst); keine Regel eingebaut |
| 11 | Feld umbenannt in `ausschliesslichFiskalisch`; „nach österreichischem Recht ausschließlich“ im Docstring |
| 12 | Docstring § 19a Abs 1 Z 3 mit Zustellung und Belehrung |
| 13 | Teilweise: Zusicherung nach § 19a Abs 2 nicht modelliert; im Kopf als Lesart benannt |
| 14 | Docstring § 19 Z 3 um „andere schwerwiegende Nachteile“ ergänzt |
| 15 | Docstring § 11 Abs 1 Satz 2 (JGG-Hinweis) ergänzt |
| 16 | Teilweise: § 17a nicht modelliert, Grenze im Befund („keinHindernisHier“ ist nicht „zulässig“) |
| 17 | Parameter und Kopf: „Satz 3“ und Art. 36 Abs 3 EUStA-VO genannt |
| 18 | Teilweise: § 14 Abs 3 als nicht modellierte Regel benannt (nicht mehr als Verweis) |
| 19 | Kopf korrigiert: nur Vertrag, nicht Unionsrecht, in § 1 |
| 20 | Zitat „§ 15 Abs 2 Satz 3“ |
| 21 | Satz `aussergewoehnlich_unter_grenze_offen` ergänzt |
| 22 | Fragen: Annahmen (kein Vorrang, Art. 25 Abs 4 EUStA-VO) in den Antworten |
| 23 | Nicht behoben: Sätze für §§ 15, 17, 19, 20, 21, 22 ARHG fehlen weiterhin (nur Verknüpfung). Offener Punkt im PR. „Zweite Hauptteil“ im Kopf korrigiert |
