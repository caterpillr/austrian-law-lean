# Review: Arbeitsrecht einzelner Berufe, Teil 1 (28. 12. 2026)

Dateien: `AustrianLawLean/KAAZG/Arbeitszeit.lean` (K), `Baeckerei/Arbeitszeit.lean` (B), `SFBZG/Betriebszeiten.lean` (S), `Fragen/ArbeitBesondereBerufe.lean` (F).
Quellen: die gestern abgerufenen Gesamttexte 10009051, 10009018, 10006768, Rechtssatzdateien und INDEX (kein RIS-Zugriff, kein Build). Erst Gesetzestext und eigene Antworten, dann Modell.

## Klasse 1: falsches Ergebnis oder falsche Lesart

1. F, Frage „Inhaber allein im Betrieb“: „nach Z 4 lit a zulässig, sofern sie nicht das erkennbare Erscheinungsbild des Gewerbes hat“. Die Bedingung steht nur in lit b („b) außerhalb der Betriebsstätte … und nicht das … Erscheinungsbild … aufweisen“). Wer in der Betriebsstätte erkennbar gewerbetypisch arbeitet (Bäcker bäckt), ist nach lit a zulässig; `taetigkeitZulaessig` ist richtig, der Text der Antwort falsch.
2. B, Befund „Wochenendruhe …“: „nicht früher als Samstag 13 Uhr beginnen“ ist das Gegenteil von § 9 Abs 2 („spätestens Samstag um 13 Uhr … zu beginnen“); Beginn Samstag 8 Uhr ist erlaubt.
3. B, `spaetesterBeginn`/`wochenendruheEingehalten` und F, Frage „Wochenendruhe“: § 9 Abs 2 erlaubt für Abschluss-, Reinigungs-, Instandhaltungs-, Instandsetzungsarbeiten Beginn bis Samstag 15 Uhr. Beginn Sa 14, Ende Mo 2 Uhr (36 h) gibt `false`; die Antwort „Erst bei mehrschichtiger Arbeitsweise gilt … der spätere Beginn“ ist falsch. Die Begründung im Kopf (Überschneidung mit 18 Uhr) trifft nur Schichtbetrieb, nicht den Normalbetrieb.
4. B, `fruehestesEnde true`: § 9 Abs 3 Satz 2 („darf am Sonntag frühestens um 12 Uhr enden“ bei Betriebsvereinbarung bzw. schriftlicher Vereinbarung) fehlt ohne Hinweis. Mehrschichtig Sa 0 Uhr bis So 12 Uhr (36 h) mit Vereinbarung gibt `false`.
5. K, `durchrechnungMaxWochen`: „26 mit Betriebsvereinbarung (§ 3 Abs 4 Z 1)“ für den Zeitraum des § 3 Abs 2. § 3 Abs 4 Z 1 verlängert nur „den Durchrechnungszeitraum nach § 4 Abs. 1, 4 und 5“; für § 3 Abs 2 bleibt es bei 17 Wochen. Außerdem fehlt das Einvernehmen mit der Personalvertretung (§ 3 Abs 5).
6. K, `ruhezeitEingehalten`: 660 Minuten sind auch nach einem 25-h-Dienst `true`, obwohl § 7 Abs 3 die folgende Ruhezeit um mindestens 11 h (hier 12 h, zusammen 23 h) verlängert. Kein Parameter, kein Offen, Docstring ohne Einschränkung. Der Wortlaut ist auch nicht „offen“, wie „Nicht modelliert“ sagt: verlängert wird „die folgende Ruhezeit“, also 11 h + max(Dauer − 13 h, 11 h).
7. S, `strafeOffenhaltenHoechstens (.gastgewerbe false) true false = some 726`: Gastgewerbe außerhalb der Sperrzeiten wird nach § 4 Abs 2 „nach den … Strafbestimmungen der Gewerbeordnung“ geahndet; § 4 Abs 1 Z 1 nimmt Z 3 eigens aus. Sichere 726 Euro sind nicht gedeckt (mindestens offen).

## Klasse 2: fehlende Bedingung oder Grenze

8. B, Beispiele zu `wochenendruheEingehalten`: Die 13-Uhr-Grenze prüft keines allein. Sa 13:01 bis Mo 1 Uhr, Sa 14 bis Mo 1 Uhr und F (Sa 14 bis So 21 Uhr, 31 h) scheitern schon an den 36 h. Ein Mutant „Samstag 14 Uhr“ überlebt, und das Beispiel in F belegt seine Antwort nicht (nötig etwa Sa 14 bis Mo 2 Uhr). Auch die 18/18-Grenzen mehrschichtig sind ungetestet (`sonntagUm 18 0 + 2160 - 1080` ist Mo 12 Uhr).
9. B, `tagesmaxMitUeberstundenMin`, Befund und F „zehn Stunden“: „Bei Vorliegen eines erhöhten Arbeitsbedarfes“ (§ 3 Abs 1) fehlt als Eingabe und Annahme. „Obergrenze des Tages“ gilt nicht absolut: § 3 Abs 2 (Betriebsstörung, Verderb) erlaubt mehr, § 2 Abs 5 beim Schichtwechsel bis 12 h. Für Jugendliche gilt § 3 nicht (§ 1 Abs 4).
10. B, `istNachtarbeitnehmer`: „während der Nacht mindestens drei Stunden“ (§ 8a Abs 2) fehlt im Docstring, `regelmaessig` und `naechte` sagen es nicht. `false 47 = false` steht sicher, obwohl ein abweichender Kollektivvertrag nicht eingegeben werden kann. § 8b Abs 2 Z 2 (30 Nächte für Untersuchungen) fehlt ohne Hinweis.
11. B, `wochenendruheEingehalten` = `false` auch bei Wochenruhe (§ 10), Schichtregelung bis 24 h (§ 11 Abs 2) und Ausnahmen (§ 17). § 17 fehlt ganz; „§ 14 bis § 19 (Strafen, Verweisungen, Inkrafttreten)“ ist falsch (§§ 14 bis 19 sind Feiertage, Ausnahmen, Aushang, Aufzeichnung; Strafen § 20).
12. K, F Frage 1 (sicheres „Nein“) und Funktionen: § 8 Abs 1 und 2 (§§ 3, 4, 6, 7 nicht anwendbar) und § 1 Abs 3, 4 (leitende Dienstnehmer, Jugendliche) sind weder Eingabe noch Annahme. §§ 1, 2 (Arbeitszeit ohne Pausen, 24 h, Montag bis Sonntag), § 4 Abs 6, § 13 fehlen in „Nicht modelliert“.
13. K, „Nicht modelliert“ und `zweiPausenNoetig`: „durch den Höchstwert 25 Stunden … nicht erreichbar“ ist falsch, denn § 8 Abs 3 lässt Ausnahmen „von § 4 Abs. 4 Z 1 und 3 sowie Abs. 5“ zu. Dienste über 25 und 32 h sind möglich; auch `tagesarbeitszeitEingehalten`, `wocheMaxMin`, `verlaengerteDiensteZulaessig` kennen diese Ausnahme nicht.
14. S, F „ohne Verordnung … Ja, bis zu 726 Euro“: Ohne Verordnung darf offen sein, wer unter Z 1 lit a, Z 2 oder Z 3 fällt. Die Antwort braucht diese Annahme; ebenso „andere Vorschriften“, nicht nur „strengeres Arbeitsrecht“ (§ 4 Abs 1).
15. S, Verkauf: Der Kopf sagt, für den Verkauf gebe das Modell keine Aussage, aber keine Funktion hat dafür eine Eingabe oder einen Offen-Ausgang (F spricht vom „Geschäft“). § 2 Abs 1 Z 4 „sinngemäß“ für Geschäftsführer und Gesellschafter fehlt ohne Hinweis.
16. S, `strafeAm`: `none` bedeutet vor 2002 „unbekannt“, danach „keine Übertretung nach dieser Vorschrift“; beides ist nicht unterscheidbar.

## Klasse 3: Wortlaut, Docstring, Kopf

17. K, Kopf „Rechtsprechung“: Laut INDEX wurde `judikatur "AZG"` gesucht (über 1000 Treffer), gelesen sind die 14 neuesten. „Abfrage zu KA-AZG: Die 14 Treffer“ und „also keinen Rechtssatz“ sind nicht belegt.
18. K, Kopf: Abs 4b wurde nicht erst mit BGBl. I 168/2021 eingeführt (§ 15 Abs 2m: schon BGBl. I 76/2014, ab 2015). „§ 15 Abs 2a bis 2p betreffen Fassungen vor 2015“ ist falsch (2m bis 2p: 2015 bis 2022).
19. S, Kopf „Rechtsprechung“: „Die Rechtssätze betreffen die Ausübung, nicht das Offenhalten“ ist falsch (90/19/0049 und 93/11/0246: Normen § 2 Abs 2, § 4 Abs 1 Z 2). Von 12 Einträgen sind 2 „Kein RS“. VwGH 2006/04/0171 (Subsidiarität, trifft `strengerRecht`) fehlt.
20. S, Befund „Fassung 2002“: `strafeAb` gibt es nicht (gemeint `strafeAm`; der Link-Check der Webseite wird scheitern). Titel nennt § 1, der nicht modelliert ist.
21. B, Kopf „Nicht modelliert“: „nur der Normalfall (Samstag 13 Uhr, Sonntag 20 Uhr) ist modelliert“, der Code modelliert aber auch 18/18. „regelmäßig oder 48 Nächte“ steht in „…“, ist aber kein Gesetzeswortlaut.
22. F, Frage 5.30 Uhr: „Offen“ passt nicht zur Regel „Wo ein Gesetz schweigt“: Das Gesetz sagt je Zweck Klares (§ 8a nein, §§ 5 und 8b ja).
23. K und B: `wocheMaxMin`, `durchrechnungMaxWochen`, `wocheUeberstundenMaxMin` haben kein Beispiel (60/72/50 h ungeprüft).

## Bestandene Prüfungen

- Alle übrigen Zitate in „…“ der drei Köpfe stehen wortgleich im Text; Dokumentnummern und Geltungsdaten passen zum INDEX.
- K: 13 h/13 h 1 min, 25 h/25 h 1 min, 48-h-Schnitt, 55/52/48 an 30. 6./1. 7. 2021, 2025, 2028, Zustimmung plus Vereinbarung, 6 h Pause, 11 h Grundruhe, 6/8 Dienste (Lesart genannt).
- B: 8/9/10 h, 10 Überstunden, Nachtzuschlag an 20, 4, 6 Uhr, Nacht 22 bis 5 bzw. 6 Uhr, 36 h und spätestes/frühestes im Normalbetrieb ohne Abschlussarbeiten.
- S: Automat, Z 4 lit a/b in `taetigkeitZulaessig`, kein Offenhalten nach Z 4, „bis zu 726“ als Höchstbetrag, Subsidiarität, beide Sätze halten, was ihr Name sagt.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| K1 (F Frage Inhaber) | behoben: Antwort nennt nur § 2 Abs 1 Z 4 lit a; Frage neu gefasst |
| B2 (Befund „nicht früher als 13 Uhr“) | behoben: „spätestens … 13 Uhr“ |
| B3 (Abschluss 15 Uhr, Schicht 18 Uhr) | behoben: `spaetesterBeginn` mit Abschlussparameter; Abschluss und Schicht zusammen → `none`; Frage korrigiert |
| B4 (Sonntag 12 Uhr mit Vereinbarung) | behoben: `fruehestesEnde` mit `bvZwoelf`; Beispiele |
| K5 (26 Wochen nur für § 4) | behoben: `durchrechnungMaxWochen` trennt § 3 Abs 2 (17) und verlängerte Dienste (26 mit BV) |
| K6 (Ruhezeit nach 25 h) | behoben als Lesart: `ruheNachVerlaengertemDienst` (23 h nach 25 h); `ruhezeitEingehalten` nur Grundruhe |
| S7 (Gastgewerbe 726 Euro) | behoben: Gastgewerbe liefert `none` (§ 4 Abs 2, GewO) |
| B8 (Wochenende-Beispiele) | behoben: Beispiele für 13/14 Uhr, Abschluss, Schicht, BV; Beispiel der Frage korrigiert |
| B9 (Arbeitsbedarf, Obergrenze) | teilweise: Voraussetzung nicht eingegeben, aber in Befund und Docstring benannt; § 3 Abs 2 und Jugendliche in „Nicht modelliert“ |
| B10 (Nachtarbeitnehmer, 30 Nächte) | teilweise: Docstring und Eingaben benannt; § 8b Abs 2 Z 2 nicht modelliert |
| B11 (§ 14–19 falsch, § 17) | behoben: Abschnitt „Nicht modelliert“ neu, §§ 14, 14a, 15, 16, 17, 18, 19, 20 einzeln |
| K12 (§§ 1, 2, 8 Abs 1–2, § 4 Abs 6, § 13) | behoben in „Nicht modelliert“ (§ 1 Abs 2–4, § 2, § 8, § 4 Abs 6, § 13); Eingabe für Geltungsbereich bleibt offen |
| K13 (25-h-Grenze „nicht erreichbar“) | behoben: § 8 Abs 3 als Ausnahme benannt; Werte gelten nur ohne Ausnahme |
| S14 (ohne Verordnung „Ja“) | behoben: Antwort nennt Bedingungen (Z 1 lit a, Z 2, Z 3) und andere Vorschriften |
| S15 (Verkauf, § 2 Abs 1 Z 4 sinngemäß) | behoben: Verkauf und „sinngemäß“ in „Nicht modelliert“ |
| S16 (`none` doppelte Bedeutung) | teilweise: Docstring unterscheidet vor 2002 von „keine Strafe“; Gründe nicht getrennt ausgegeben (offen in PR.md) |
| K17 (Judikatur-Angabe „AZG“) | behoben: Abfrage „KA-AZG § 4“ im VwGH (10 Rechtssätze, überwiegend Fassung 1997, Strafrecht) nachgelesen und im Kopf beschrieben |
| K18 (Abs 4b, Abs 2a–2p) | behoben: heutiger Abs 4b seit 1. 7. 2021; § 15 Abs 2m bis 2p benannt |
| S19 (Rechtssätze betreffen Ausübung) | behoben: Kopf nennt die Entscheidungen zu § 2 Abs 2 und § 4 Abs 1 Z 2; 2006/04/0171 als nicht gelesen |
| S20 (`strafeAb`) | behoben: `strafeAm` mit Datum; Titel ohne § 1 |
| B21 (Kopf „Normalfall“, „…“ um Nächte) | behoben: Kopf neu, Zitate entfernt |
| F22 (5.30 Uhr „Offen“) | behoben: Antwort „Nein“ je Zweck mit Bezug auf § 8a und § 8b |
| K23 (fehlende Beispiele für Wochen- und Diensthöchstwerte) | behoben: Beispiele für `wocheMaxMin` und `durchrechnungMaxWochen` |

Nicht erneut geprüft: nach den Änderungen wurde kein zweiter Review-Durchgang gemacht; die Lean-Beweise bauen, die Zitate sind mit `zitate.py` geprüft.
