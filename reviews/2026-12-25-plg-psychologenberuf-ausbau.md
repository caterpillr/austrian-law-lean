# Semantisches Review vom 25. Dezember 2026: PlG 2013 Ausbildung, Berufsliste, Berufspflichten, Strafen (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/PsychG/Ausbildung.lean`, `Berufsliste.lean`, `Berufspflichten.lean`, `Strafen.lean`,
`AustrianLawLean/Fragen/Psychologenberuf.lean`, dazu die kleine Änderung in `PsychG/Berechtigung.lean`.

## Prüfumfang

* Zuerst Normtext, Fragen und Signaturen gelesen und eigene Antworten notiert, dann mit dem Modell verglichen.
* Zusätzlich gelesen: §§ 6, 12, 22, 28, 30a, 40, 49, 49a und § 21 in der Fassung bis 31. 12. 2024 (`NOR40179778`).
* `tools/zitate.py` für die vier Module: ohne Fehler. Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind von Hand aus den
  Definitionen gerechnet.
* Judikaturabfrage „PsychologenG 2013“ (VwGH) wiederholt: 8 Treffer, wie im Prüfblatt.

**Funde: Klasse 1: 1, Klasse 2: 4, Klasse 3: 5, Klasse 4: 6.**

## Klasse 1: Falsche Grenze

**1.1 § 21b Abs 11: Die Sperre ist einen Tag zu früh um**
`Berufsliste.lean`, `sperreAbgelaufen`, `sperre_fuenf_jahre`.
„Frühestens nach Ablauf von fünf Jahren“: Die fünf Jahre nach der Rechtskraft am 30. 4. 2023 enden mit Ablauf des 30. 4. 2028, möglich
ist die Wiedereintragung ab dem 1. 5. 2028. Das Modell antwortet schon für den 30. 4. 2028 mit `.ja`, und der Satz schreibt das fest.
`ZPO/Raeumungsfrist573.lean` liest „nach Ablauf“ als den Tag nach dem Fristende.
Vorschlag: `Datum.lt (rechtskraft.plusJahre 5) antrag`, Beispiele 30. 4. `nein`, 1. 5. `ja`.

## Klasse 2: Sachliche Widersprüche

**2.1 § 15 Abs 1 Z 1 lit d: Die 300 Stunden fehlen, die Frage antwortet „Ja“**
`Ausbildung.lean`, `Praxis`, `praxisErfuellt`; `Fragen`, `frage_praxis_gesundheit`.
§ 15 verlangt für die Gesundheitspsychologie Aufgaben in multiprofessioneller Zusammenarbeit „im Ausmaß von zumindest 300 Stunden“.
`praxisErfuellt .gesundheit` ist auch bei null solchen Stunden `true`. Die Antwort „Ja, was die Zahlen der §§ 8 und 15 PlG betrifft“ ist
damit falsch: Das ist eine Zahl des § 15. Der Kopf nennt die Lücke, die Antwort verneint sie.
Ebenfalls fehlt ohne Vermerk „im Rahmen von Arbeitsverhältnissen“ (§ 8 Abs 1 Z 2 lit aa und ba).
Vorschlag: Feld `teamStunden` (nur Gesundheit, mindestens 300, Beispiel 299) und das Arbeitsverhältnis als Eingabe; Frage anpassen.

**2.2 § 21b Abs 4, 7 und 8: `zuEntziehen` sagt `.ja`, wo zuerst Maßnahmen zu prüfen sind**
`Berufsliste.lean`, `zuEntziehen`.
Bei beeinträchtigter Eignung oder Vertrauenswürdigkeit hat die Behörde zu prüfen, ob Maßnahmen nach Abs 6 genügen (Abs 4), sie
anzuordnen (Abs 7) und erst bei Nichterfüllung oder Erfolglosigkeit zu entziehen (Abs 8); gelingt die Wiederherstellung, wird das
Verfahren eingestellt. `zuEntziehen` mit `vertrauenswuerdig := .nein` ergibt trotzdem `.ja`. „Abs 4 bis 10 nicht modelliert“ deckt das
nicht, weil Abs 4 und 8 das Ergebnis selbst ändern. § 30b ist gleich gebaut.
Vorschlag: Eingabe `massnahmenFuehrenZumZiel : Wertung := .offen`; bei Z 4 lit a und b daraus `.offen`, `.nein` oder `.ja`.

**2.3 §§ 20, 29 Abs 5: „insbesondere“ wird zur zwingenden Voraussetzung**
`Berufsliste.lean`, `spezialisierungenZulaessig`.
Verlangt sind nachweisbare Kenntnisse, „die insbesondere im Rahmen einer mehrjährigen beruflichen schwerpunktspezifischen Tätigkeit und
eines zumindest 120 Einheiten umfassenden Weiterbildungscurriculums erworben wurden“. Ein Curriculum mit 119 Einheiten ergibt im Modell
hart `.nein`. Dazu erlaubt § 48 Abs 6 den am 1. 7. 2014 Eingetragenen den Hinweis ohne diese Vorgaben (fünf Jahre Tätigkeit):
`spezialisierungenZulaessig 1 .ja [0] = .nein` ist für sie falsch; die Zeile „Nicht modelliert“ rettet das `nein` nicht.
Umgekehrt ergibt `.ja` sich ohne die Anforderung an die Methode (Satz 2) und ohne „nach Erlangung der Berufsberechtigung“.
Vorschlag: unter 120 Einheiten und beim Altfall `.offen`; Satz 2 als Wertung.

**2.4 § 47 Abs 3 Z 2 und 3: Zwei verschiedenartige Vorstrafen werden addiert**
`Strafen.lean`, `Umstaende.vorstrafen`, `strafrahmen`.
Z 2 verlangt zwei Strafen wegen unbefugter Berufsausübung oder Heranziehung, Z 3 („oder … bereits zweimal“) zwei wegen unbefugter
Tätigkeiten nach §§ 13 Abs 2, 22 Abs 2. Eine Strafe nach Z 2 und eine nach Z 3 erfüllt keine der beiden. Das Feld zählt beide zusammen
(„nach Abs 3 Z 2 oder 3“), also 25 000 Euro. Zu Lasten der Beschuldigten.
Vorschlag: zwei Zähler, Beispiel 1 + 1 ergibt 15 000 bzw. 5 000 Euro.

## Klasse 3: Unvollständig oder überzogen

**3.1 Ruhen und Sperre gehen in Berechtigung und Eintragung nicht ein**
`Berufsliste.lean`, `berechtigtSelbstaendig`, `eintragungsfaehig`, `darfBezeichnung`.
Wer verzichtet hat oder unter einer Maßnahme nach § 21b Abs 6 Z 11 oder 12 steht, bekommt `berechtigtSelbstaendig = .ja`, obwohl die
Berechtigung ruht. Wem vor zwei Jahren mangels Vertrauenswürdigkeit entzogen wurde, bekommt mit sonst erfüllten Merkmalen
`eintragungsfaehig = .ja`. `Titellage.verzichtet` kennt das Ruhen durch Maßnahme nicht.
Vorschlag: `ruht` und `sperreAbgelaufen` als Eingaben einbeziehen oder im Docstring und unter „Nicht modelliert“ ausdrücklich ausnehmen.

**3.2 §§ 20, 29: `.nein`, wo der Text schweigt oder selbst ins Leere weist**
`Berufsliste.lean`, `darfBezeichnung`.
(a) `⟨true, false, true, false, false⟩` (eingetragen und berechtigt, übt in Österreich nicht aus, Führung nicht privat, etwa im
Ausland) ergibt `.nein`; Abs 2 regelt nur das Private, Abs 3 behält die Bezeichnung den in Abs 1 Genannten vor. (b) Ob die Person mit
ruhender Berechtigung weiter eine Person nach Abs 1 ist, ist offen; ohne Zusatz ergibt sich `.nein`. (c) Wer vor 2025 verzichtet hat,
dessen Berechtigung ist erloschen: § 20 Abs 2 Z 1 („erloschen ist“, § 21 Abs 1 Z 3 alt) trifft ihn dem Wortlaut nach, das Modell kennt
nur den ruhenden Verzicht.
Vorschlag: diese Fälle `.offen`, Altverzicht als eigenes Feld.

**3.3 `ruht` wendet § 21a auf Verzichte vor 2025 an**
`Berufsliste.lean`, `ruht`.
Ein am 1. 3. 2024 eingetroffener Verzicht ergibt für 2026 `.ja` (ruht). Damals führte der Verzicht zum Erlöschen (§ 21 Abs 1 Z 3 alt),
eine Übergangsregel dazu ist im Modell nicht genannt (§ 49a betrifft anhängige Verfahren).
Vorschlag: `verzichtEingetroffen` vor dem 1. 1. 2025 ergibt `.offen`.

**3.4 § 32 Abs 3: Die Vertretung überstimmt die entscheidungsfähige Person**
`Berufspflichten.lean`, `behandlungZulaessig`.
`behandlungZulaessig false true = true`, ohne zu fragen, ob die Person entscheidungsfähig ist. Das „oder“ des Textes sagt nicht, dass
die Vertretung anstelle einer entscheidungsfähigen, ablehnenden Person einwilligen kann (anders § 37 Abs 2 zur Entbindung).
Vorschlag: Eingabe `entscheidungsfaehig`; in diesem Fall `.offen` oder `.nein` mit Fundstelle im ABGB.

**3.5 § 35 Abs 2 (Einsicht und Auskunft aus der Dokumentation) fehlt ohne Vermerk**
`Berufspflichten.lean`, `auskunft`, Kopf „Nicht modelliert“.
§ 35 Abs 2 gibt auch der Patientin Auskunft und Einsicht nur, „soweit diese das Vertrauensverhältnis … nicht gefährden“.
`auskunft .patient .ja = some .ja` (§ 36 Abs 1) stimmt für die Leistungen, nicht für die Akte; der Kopf nennt nur Abs 1 Z 1 bis 11 als
ausgelassen.
Vorschlag: eigene Funktion für § 35 Abs 2 oder mindestens im Docstring von `auskunft` und im Kopf nennen.

## Klasse 4: Kleinere Unschärfen

1. `aufbewahren`, Beispielkommentar: „ab 2029 `nein`“; nach der Definition und dem Beispiel gilt `nein` schon ab 2. 3. 2028.
2. `theorieDauerErreicht`: 15. 3. 2023 bis 14. 3. 2024 (beide Tage mitgezählt) sind zwölf Monate; das Beispiel legt `false` fest. Der
   Klammersatz („der letzte Tag des zwölften Monats zählt, der Tag des Jahrestags genügt“) ist unklar. Gegenlesart nennen oder diesen
   Tag offen lassen.
3. `Aenderung.unterbrechung` in ganzen Monaten: „drei Monate und zwei Wochen“ ist mehr als drei Monate, aber nicht darstellbar.
4. `frage_gutachten_ohne_berechtigung`: Die Antwort beginnt mit „Offen“, der Satz zeigt nur zwei feste Beträge.
5. Nicht vermerkt: § 11 Abs 3 (praktische Zeiten) und Abs 5; die Lesart „ein Drittel je Inhaltsblock“ zu § 11 Abs 2; § 48 Abs 2
   (Fristen zwei und fünf Jahre, rechenbar) und Abs 4 und 5 (nur Aufbaumodul und Praxis); § 12 Abs 7 (dreimalige Wiederholung).
6. `Berufsliste.lean` führt VwGH Ra 2024/11/0199 vom 25. 2. 2026 nicht an, der Ra 2023/11/0042 für § 16 Abs 1 Z 4 bestätigt.

## Geprüfte Lesarten ohne Fund

* §§ 19, 28 Abs 1 ohne Z 7: durch §§ 18, 27 Abs 1 getragen und benannt.
* §§ 20, 29 Abs 2 Z 1: Der Verweis geht tatsächlich ins Leere; alt war Z 3 der Verzicht.
* § 47 Abs 4 Z 1 (Verweis auf § 6 Abs 5 statt Abs 6): richtig erkannt, `offen` vertretbar. Abs 3 auf Abs 4: `offen` vertretbar.
* § 35 Abs 3, Beginn der zehn Jahre: als Lesart benannt.
* § 37 Abs 4 bis 6 und § 39 Abs 2: stimmen mit dem Text überein.
* § 8 Abs 1: Die Zahlen gehen auf (116 400 bzw. 150 000 Minuten).

## Prüfblatt des Autors, Stichprobe

§§ 12, 40 und 49 neu gelesen. § 40 (Verständigungs- und Auskunftspflichten) und § 49 (alte Einrichtungen) ändern kein gerechnetes
Ergebnis. § 12 ist zu Recht als „nicht modelliert“ geführt, enthält aber rechenbare Regeln (Abs 7, siehe Klasse 4).
Der Grenztag „30. 4. 2028 um“ im Prüfblatt ist Fund 1.1.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1.1 Sperre fünf Jahre | behoben: `Berufsliste.sperreAbgelaufen` erst nach dem Jahrestag; Beispiele 30. 4. nein, 1. 5. ja |
| 2.1 Praxis Gesundheitspsychologie | behoben: `Ausbildung.Praxis` mit `teamStunden` (300) und `imArbeitsverhaeltnis`; Frage ergänzt |
| 2.2 Entziehung ohne Maßnahmen | behoben: `Berufsliste.zuEntziehen` mit der Wertung `massnahmenErfolglos` für Eignung und Vertrauen |
| 2.3 Spezialisierungen | behoben: Methode und Erwerb nach der Berechtigung als Wertungen, unter 120 Einheiten und Altfall `offen` |
| 2.4 Vorstrafen Z 2 und Z 3 | behoben: zwei Zähler, `Strafen.zweimalBestraft` |
| 3.1 Ruhen und Sperre | behoben: `Berufsliste.darfAusueben`; die Sperre bleibt eigene Prüfung und steht im Doc-Kommentar |
| 3.2 `darfBezeichnung` | behoben: Altverzicht als Eingabe, `offen` bei Nichtausübung ohne Zusatz; bei Ruhen ohne privaten Zusatz bleibt `nein`, weil Abs 3 die Bezeichnung vorbehält und jede Lesart der Z 1 den Zusatz verlangt |
| 3.3 Verzicht vor 2025 | behoben: `Berufsliste.ruht` gibt `offen` |
| 3.4 Einwilligung | behoben: `Berufspflichten.behandlungZulaessig` mit Entscheidungsfähigkeit |
| 3.5 Einsicht § 35 Abs 2 | behoben: `Berufspflichten.einsicht` |
| 4 Kommentar `aufbewahren` | behoben |
| 4 zwölf Monate | behoben: Tag vor dem Jahrestag `offen` |
| 4 Unterbrechung | behoben: Beginn und voraussichtliches Ende als Daten |
| 4 Frage Gutachten | behoben: neu gefasst |
| 4 nicht Modelliertes vermerkt | behoben in den Köpfen von `Ausbildung` |
| 4 VwGH Ra 2024/11/0199 | im Kopf von `Berufsliste` angeführt |
