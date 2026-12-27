# Review MSchG Paket 1 (§§ 1 bis 14), `main...mschg-1`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer (zweiter Leser).

Ergebnis: **so nicht mergen.** K1: 4, K2: 10, K3: 4, K4: 3. Die Werkzeuge sind grün. Die schweren Fehler liegen im Entscheidungsbaum und in der Liste darunter: vier Wege zu falscher Entwarnung oder zu „gilt für Sie nicht“.
Pfade relativ zu `AustrianLawLean/MSchG/`, wenn nicht anders angegeben. Nichts gebaut; Aussagen über Funktionswerte folgen aus dem Code und den mitbewiesenen Beispielen. Normtext: RIS, geltende Fassung (Gesamtfassung vom 26. 12. 2026), CC BY 4.0.

## Fragen an die Maintainer

1. Soll der Baum Heimarbeiterinnen und Frauen im Privathaushalt weiter führen (K2.7), oder schon bei der ersten Frage auf die Sonderregeln verweisen? Vorschlag: verweisen.

## K1: falsches Rechtsergebnis

### K1.1 Nachtdienst: „eine Ausnahme für Ihre Branche“ führt zu ‚kein Verbot‘
`DiagrammSchwangerArbeit.lean:86` `fragZeiten`, `site/dot/schwanger-arbeit.*`, `site/schwanger-arbeit-diagramm.md:30`.
§ 6 Abs 2: „… als Krankenpflegepersonal in Kranken-, Heil-, Pflege- oder Wohlfahrtsanstalten oder in mehrschichtigen Betrieben beschäftigt sind, dürfen bis zweiundzwanzig Uhr, … beschäftigt werden, sofern im Anschluß an die Nachtarbeit eine ununterbrochene Ruhezeit von mindestens elf Stunden gewährt wird.“
Gefragt wird, ob Sie zwischen 20 und 6 Uhr arbeiten, „ohne dass eine Ausnahme unter dem Bild für Ihre Branche gilt“. Eine schwangere Krankenpflegerin im Nachtdienst (20 bis 6 Uhr) findet unter dem Bild eine Ausnahme für ‚Pflege‘, antwortet ‚nein‘ und kommt bei normaler Stundenzahl zu „Aus diesen Fragen folgt kein Verbot“. Dasselbe gilt für die Kellnerin bis 2 Uhr. Die Ausnahme deckt aber höchstens 22 Uhr (Gastgewerbe nur mit Bewilligung).
Dazu im Text darunter:
* „Pflege“ ist zu weit: nur Krankenpflegepersonal in Anstalten (Hauskrankenpflege, Ordination nicht).
* „mit Bewilligung oder Ausnahme Arbeit bis 22 oder 23 Uhr“ sagt nicht, dass 23 Uhr nur bei Bühne und Kino mit Bewilligung geht; 24 Uhr nach dem Theaterarbeitsgesetz fehlt.
* Zum Sonntag steht keine einzige Branche („nur in bestimmten Betrieben … und nur mit einer Ruhezeit unter der Woche“). Die Frage ist für Sonntage nicht beantwortbar.
Vorschlag: Zwei Fragen: (a) ‚Arbeiten Sie je zwischen 22 und 6 Uhr?‘ → verboten (Theaterarbeitsgesetz als Ausnahme nennen); (b) ‚zwischen 20 und 22 Uhr‘ → Ausnahmen mit Uhrzeit, Ruhezeit und Bewilligung einzeln. Sonntag getrennt fragen und die Fälle des § 7 Abs 2 Z 1 bis 4 nennen.

### K1.2 Die Liste unter dem Bild lässt verbotene Arbeiten aus
`site/schwanger-arbeit-diagramm.md:13–24`, `DiagrammSchwangerArbeit.lean:85` `fragListe`.
§ 4 Abs 1: „Werdende Mütter dürfen keinesfalls mit schweren körperlichen Arbeiten … beschäftigt werden“. Abs 2 Z 1: „… oder regelmäßig Lasten von mehr als 8 kg Gewicht oder gelegentlich Lasten von mehr als 15 kg Gewicht ohne mechanische Hilfsmittel von Hand bewegt oder befördert werden“. Z 3: „Arbeiten, bei denen die Gefahr einer Berufserkrankung … gegeben ist“.
Weder Frage noch Liste nennen: schwere körperliche Arbeit, Bewegen oder Befördern über 8 bzw. 15 kg, die Grenze bei mechanischen Hilfsmitteln, Gefahr einer Berufskrankheit, leistungsbezogene Prämienarbeit (nach der 20. Woche jedenfalls untersagt) und sonstige Arbeit mit höherem Entgelt durch höheres Tempo. Wer regelmäßig 12 kg schiebt oder trägt, ohne zu ‚heben‘, oder schwer körperlich arbeitet, findet nichts und kommt zu ‚kein Verbot‘.
Vorschlag: die fehlenden Punkte in die Liste, die 8/15 kg auch in die Frage.

### K1.3 Zeugnis des Amtsarztes oder Arbeitsinspektionsarztes fehlt
`DiagrammSchwangerArbeit.lean:84` `fragGeburt`.
§ 3 Abs 3: „Eine Freistellung wegen anderer als der in dieser Verordnung genannter medizinischer Indikationen ist im Einzelfall auf Grund eines Zeugnisses eines Arbeitsinspektionsarztes oder eines Amtsarztes vorzunehmen.“
Gefragt wird nur nach der Bescheinigung einer Fachärztin. Eine Frau mit amtsärztlichem Zeugnis antwortet ‚nein‘ und kann bei ‚kein Verbot‘ landen. Das eigene Modul rechnet den Fall richtig (`freistellungsZeugnis false false true = true`), der Baum fragt ihn nicht.
Vorschlag: ‚… oder hat eine Fachärztin, ein Amtsarzt oder ein Arbeitsinspektionsarzt bescheinigt …‘.

### K1.4 Lehrerinnen im Landesdienst werden weggeschickt
`DiagrammSchwangerArbeit.lean:83` `fragAngestellt`.
§ 1 Abs 3: „Abweichend von Abs. 2 Z 2 ist dieses Bundesgesetz auf Dienstnehmerinnen anzuwenden, deren Dienstrecht gemäß Art. 14 Abs. 2 oder Art. 14a Abs. 3 lit. b B-VG gesetzlich vom Bund zu regeln ist.“
Der Kasten sagt „Nein bei … Dienst bei Land oder Gemeinde außerhalb eines Betriebs“. Eine Volksschullehrerin antwortet ‚nein‘ und liest „Dieser Baum gilt für Sie nicht“. Die Ausnahme steht weder im Kasten noch auf der Seite, obwohl `geltung` sie rechnet.
Vorschlag: ‚(Ja auch als Landes- oder Gemeindebedienstete, deren Dienstrecht der Bund regelt, etwa als Lehrerin an öffentlichen Pflichtschulen.)‘ (Beispielgruppe vor dem Einsetzen an Art 14 Abs 2 B-VG prüfen.)

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2.1 `entgeltVerlust` vergisst die Arbeitsunfähigkeit
`VerboteneArbeiten4.lean:322`.
§ 5 Abs 2: „… solange sie arbeitsunfähig sind. Die Dienstnehmerinnen sind verpflichtet, ihre Arbeitsunfähigkeit ohne Verzug dem Dienstgeber anzuzeigen … Kommt eine Dienstnehmerin diesen Verpflichtungen nicht nach, so verliert sie für die Dauer der Säumnis den Anspruch auf das Entgelt.“
`entgeltVerlust false false false = true`: Entgeltverlust ohne jede Arbeitsunfähigkeit.
Vorschlag: Eingabe `arbeitsunfaehig` vor die ganze Bedingung.

### K2.2 `wiederaufnahmeAntrag`: ‚nein‘ ohne angeordnete Folge
`BefristungEntgelt10.lean:163`.
§ 10 Abs 5 Satz 3: „Mit der Antragstellung hat sich die Dienstnehmerin beim Dienstgeber zur Wiederaufnahme der Arbeit zu melden.“
`meldetSich = false` gibt `.nein` (mitbewiesen). Satz 1 macht die Unwirksamkeit nur vom Antrag abhängig, Satz 3 nennt keine Folge (AGENTS.md: Ordnungsvorschrift ohne Rechtsfolge ist kein Ausschlussgrund).
Vorschlag: ohne Meldung `.offen`.

### K2.3 `verbotNachEntbindung` sagt ‚nein‘ mitten im absoluten Verbot
`VerboteneArbeiten4.lean:303`.
§ 5 Abs 1: „Dienstnehmerinnen dürfen bis zum Ablauf von acht Wochen nach ihrer Entbindung nicht beschäftigt werden.“
Am Tag 10 mit 3 kg liefert die Funktion `.nein` (Ziffer 1 trifft nicht zu). Der Name und der Docstring („Verboten bis zum Ablauf von zwölf Wochen …“) versprechen die Antwort, ob verboten ist.
Vorschlag: statt `.nein` `.offen`, oder Name und Docstring auf ‚nach Abs 3‘ beschränken und Abs 1 (8 bzw. mindestens 12 Wochen) davor rechnen.

### K2.4 „Ja, Sie bekommen Lohn“ ohne die Voraussetzung des § 14
`Fragen/SchwangerArbeiten.lean:50–53`, `site/befunde.md:110`, `site/schwanger-arbeit-diagramm.md:35`.
§ 14 Abs 1 und 2 gelten nur für „§ 2b, … § 4, … § 4a, … § 5 Abs. 3 und 4 oder … § 6“ und für § 3 Abs 3.
Die Frage „ich darf sie nicht mehr machen“ und die Seite (direkt nach Nacht und Sonntag) nennen den Grund nicht. Wegen Sonntags- (§ 7) oder Überstundenverbot (§ 8) gibt es nach § 14 nichts; das Modul sagt das selbst (`.nichtVonParagraph14`). Die Befunde-Überschrift „wer in der Schwangerschaft nichts Erlaubtes tun kann“ ist außerdem für Laien unverständlich.
Vorschlag: ‚Ja, wenn der Grund eine verbotene oder gefährliche Arbeit, die Nachtarbeit oder eine Freistellung mit Zeugnis ist. Für weggefallene Sonntags- oder Überstunden gibt es diesen Lohn nicht.‘ (Überstunden-Satz bleibt, RS0070949.)

### K2.5 Befunde-Seite Befristung: ‚rechtzeitig‘ fehlt
`site/befunde.md:108`.
„Haben Sie die Schwangerschaft gemeldet, läuft er bis zum Beginn des Beschäftigungsverbots weiter.“ Die Meldung muss vor dem Ablauf kommen (OGH RS0121663, Beisatz T1 zu 9 ObA 133/19b), außer sie unterblieb unverschuldet. Die Frage in `Fragen/` hat das richtig.
Vorschlag: ‚Haben Sie die Schwangerschaft vor dem Ablauf gemeldet, …‘.

### K2.6 § 22a fehlt: Beamtinnen und Vertragsbedienstete
`BefristungEntgelt10.lean:345` `entgeltAnspruch`.
§ 22a: „Beamtinnen und Vertragsbedienstete, die gemäß § 3 Abs. 3 nicht beschäftigt werden dürfen, haben keinen Anspruch nach § 14 Abs. 2 für Zeiten, während derer ein Anspruch nach § 13d Gehaltsgesetz 1956 (GehG), BGBl Nr. 54 oder § 24b VBG besteht.“
Für sie liefert die Funktion `some .schnittVorVerbot`; die Ausnahme ist weder Eingabe noch Annahme.
Vorschlag: Eingabe oder ausgewiesene Annahme ‚nicht Beamtin/Vertragsbedienstete‘.

### K2.7 Heimarbeit und Haushalt: Baum wendet §§ 6 bis 8 an
`DiagrammSchwangerArbeit.lean:83`, `:137` `zeitenAus`; `GeltungGefahren1.lean:141` `abweichungenAbschnitt`.
§ 31 Abs 2: „Die §§ 6 bis 8 gelten mit der Maßgabe, daß auf einen Ausgabe- und Abrechnungsnachweis keine größere Arbeitsmenge ausgegeben werden darf, als …“. § 25: „Die §§ 7 … und 16 … sind nicht anzuwenden.“ (in die Hausgemeinschaft aufgenommene Hausangestellte, § 24).
Der Baum fragt die Heimarbeiterin ausdrücklich als ‚ja‘ und antwortet ihr mit Uhrzeit-, Sonntags- und Stundenverbot; der Hausangestellten sagt er bei Sonntagsarbeit „Nein“, obwohl § 7 nicht gilt. `abweichungenAbschnitt` gibt nur die Abschnittsnummer zurück.
Vorschlag: beide Gruppen bei der ersten Frage auf die Sonderregeln verweisen.

### K2.8 Befund zu freien Dienstnehmerinnen widerspricht § 5 Abs 3
`GeltungGefahren1.lean:51–53`.
§ 1 Abs 5: „Auf freie Dienstnehmerinnen … sind § 3 sowie § 5 Abs. 1 und 3 anzuwenden.“
Der Befund sagt „nur der Zeitraum rund um die Geburt …, nicht die Liste verbotener Arbeiten des § 4“. § 5 Abs 3 wendet die Ziffern 1 bis 4, 8, 9, 12 und 13 des § 4 Abs 2 zwölf Wochen lang an, und § 3 Abs 3 (Zeugnis) gilt jederzeit in der Schwangerschaft.
Vorschlag: beides nennen.

### K2.9 „Über Ihre normale Arbeitszeit“
`DiagrammSchwangerArbeit.lean:87` `fragLang`.
§ 8: „über die gesetzlich oder in einem Kollektivvertrag festgesetzte tägliche Normalarbeitszeit hinaus“.
Eine Teilzeitkraft mit 4 Stunden, die einmal 6 arbeitet, liest ‚meine normale Arbeitszeit‘ und bekommt „Nein. So lange dürfen Sie nicht arbeiten“.
Vorschlag: ‚über die tägliche Normalarbeitszeit nach Gesetz oder Kollektivvertrag‘.

### K2.10 Verschiebungsregel fest verdrahtet
`GeltungGefahren1.lean:307` `klageRechtzeitig`, `BefristungEntgelt10.lean:166`.
AGENTS.md: „Der Rahmen der Verschiebung … ist ein Parameter, nie fest verdrahtet“. Beide setzen `Regel.zivilrecht`; dass § 10 Abs 8 eine materielle Frist ist (Postlauf zählt), steht nirgends als Lesart. Mit der Gegenlesart (Klagefrist nach ZPO, Postlauf nicht eingerechnet) wäre das `.nein` am Folgetag nicht sicher.
Vorschlag: Regel als Parameter oder Lesart samt Gegenlesart im Kopf.

## K3: fehlende Prüfung

1. `VerboteneArbeiten4.lean:339` `behoerdenAuftrag`: § 5 Abs 4 verlangt „in den ersten Monaten nach ihrer Entbindung“; die Voraussetzung fehlt (`true` gibt auch Jahre später `.kann`). Ähnlich `:243` `schutzpflichtTabakrauch` ohne die Eingabe, ob sie selbst raucht (Satz 2 meint „die werdende Mutter“ des Satzes 1).
2. `GeltungGefahren1.lean:216` `@key p2a/abs5`: die Pflicht, die Ergebnisse „schriftlich festzuhalten“, wird nicht gerechnet. § 18a Abs 1 (Personalvertretung statt Betriebsrat) fehlt.
3. Unmögliche Eingaben werden entschieden: `klageRechtzeitig` mit Klage vor Ausspruch (`.ja`), `wiederaufnahmeAntrag` mit Antrag vor Wiederaufnahme (`.ja`, obwohl „innerhalb von zwei Monaten nach Wiederaufnahme“), `sonntagErlaubt` mit mehr gleichartigen anderen als Dienstnehmern.
4. `DiagrammSchwangerArbeit.lean:126` `listeAus` und `:174` `schwanger_baum_wie_modell`: § 4 Abs 1 und 3 (schwere Arbeit, Unfallgefahr) und die Entscheidung des Inspektorats kommen in `lageZu` nicht vor, obwohl `verbotWerdende` sie hat. „Die Fragen rechnen wie die Module“ sagt mehr, als der Satz zeigt. Kein Beispiel prüft den Baum an der Acht-Wochen-Grenze (8 gegen 9) oder bei Stehen in Woche 19 gegen 20.

## K4: Text

1. „ab der 20. Schwangerschaftswoche“ (`site/schwanger-arbeit-diagramm.md:15` und `:21`, `VerboteneArbeiten4.lean:64`): Das Gesetz sagt „nach Ablauf der 20. Schwangerschaftswoche“, also ab der 21. Woche. Der Code rechnet richtig (20 abgelaufene Wochen).
2. VfGH G95/2024: `VerboteneArbeiten4.lean:44` sagt „abgewiesen“, `BefristungEntgelt10.lean:34` „abgelehnt“. Das sind verschiedene Erledigungen; eines ist falsch. Welches, habe ich nicht geprüft (Entscheidungsart nicht gelesen). Der zitierte Satz steht im Rechtssatz.
3. `Aufloesung.lean:22–26`: `@nicht-modelliert … gerechnet in …` ist ein Widerspruch in sich; was anderswo gerechnet wird, gehört dort als `@key` markiert.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `geltung` | § 1 | stimmt (ohne Stichtag für Abs 5) |
| `abweichungenAbschnitt` | § 2 | stimmt, Inhalt der Abweichungen nicht gerechnet (K2.7) |
| `zuBeurteilen`, `ueberpruefen` | § 2a Abs 2, 3 | stimmt |
| `unterrichtungGenuegt` | § 2a Abs 5 | stimmt für die Empfänger, halb (K3.2) |
| `stufe` | § 2b | stimmt |
| `sonderfreistellungNeu`, `…Nachwirkung`, `alteFassungWeiter` | § 3a | stimmt |
| `anfechtungFreie`, `klageRechtzeitig` | § 10 Abs 8 | Tatbestand stimmt; K2.10, K3.3 |
| `faellt` | § 4 Abs 2 Z 1 bis 13 | stimmt, Schwellen 5/10/8/15 kg, 20 Wochen, 240 Minuten, 100 mbar |
| `verbotWerdende` | § 4 Abs 1 bis 4 | stimmt |
| `verbotEinzelfall` | § 4 Abs 5 | stimmt |
| `verbotTabakrauch`, `schutzpflichtTabakrauch` | § 4 Abs 6 | Satz 1 stimmt; Satz 2 siehe K3.1 |
| `verbotStillende`, `stillMeldungErfuellt`, `abmeldungOffen` | § 4a | stimmt, Ziffern 1, 3, 4, 9, 12, 13 |
| `verbotNachEntbindung` | § 5 Abs 3 | Ziffern und 84. Tag stimmen; K2.3 |
| `zulassungAusgeschlossen` | § 5 Abs 2 Satz 1 | stimmt |
| `entgeltVerlust` | § 5 Abs 2 | Abweichung (K2.1) |
| `behoerdenAuftrag` | § 5 Abs 4 | Abweichung (K3.1) |
| `freistellungsZeugnis`, `freistellungWirkt` | § 3 Abs 3, 3a | stimmt |
| `schlussStunde`, `einsatzErlaubt` | § 6 | stimmt (20, 22, 23, 24 Uhr, elf Stunden) |
| `sonntagErlaubt`, `ruheGenuegt`, `waehrendRuheVerboten` | § 7 | stimmt |
| `arbeitszeitErlaubt` | § 8 | stimmt |
| `ausruhenErmoeglichen` | § 8a | stimmt |
| `stillzeit`, `stillzeitBehandlungZulaessig` | § 9 Abs 1, 2 | stimmt |
| `dienstgeberTraegtNachweiskosten`, `meldungFaelligAb`, `abschriftAusstehend`, `vorsorgeEntgelt` | § 3 Abs 5, 6, 8 | stimmt |
| `zustimmungNachAbs4` | § 10 Abs 4 | stimmt |
| `wiederaufnahmeAntrag` | § 10 Abs 5 | Abweichung (K2.2) |
| `gerechtfertigt`, `ablaufFolge`, `ablaufBeiTermin`, `wochengeldNachAbs3` | § 10a | stimmt |
| `bewilligungBis` | § 11 | stimmt |
| `parteiNach13` | § 13 | stimmt |
| `entgeltAnspruch`, `zeitraumTage`, `basisStunden`, `saisonEntgelt`, `sonderzahlungAnteil` | § 14 | stimmt, außer § 22a (K2.6) |

## Fragen des Auftrags, kurz

* `stand/`: Gegenüber main ging nichts verloren. Die im Paket neu zitierten Dokumentnummern sind vorhanden; sieben Nummern fehlen in älteren, nicht geänderten Modulen (`Schutzfristen`, `KarenzSchutz`, `SchutzfristenAllgemein`).
* `@key`: jede Stelle hat eine Funktion; halb gerechnet sind § 2a Abs 5 (K3.2) und § 2 (K2.7).
* Diagramm, Lohn: § 14 wird genannt, aber zu weit (K2.4). „Schutz und Lohn hängen daran“ ist als Rat vertretbar.
* §§ 6 bis 8 gelten im Modul richtig auch für Stillende. § 9 Abs 3 und 4 (Ermessen) und § 3 Abs 3 Satz 2 (Verordnung) sind tragend als nicht modelliert begründet.
* Befristung: Die Grundregel samt Grenzen (RS0121663, RS0134752, RS0081565) passt; die Vermutung, der Fünf-Arbeitstage-Weg des § 10 Abs 2 fehle, ist durch den Beisatz zu 9 ObA 133/19b widerlegt.

## Rechtsprechung: geprüft

Wortlaut oder Aussage am Rechtssatz geprüft, passt: RS0121663, RS0134752, RS0081565, RS0070937, RS0070949, VwGH 84/11/0113, 96/11/0274, VfGH G95/2024 (Satz). Eigene Suche `MuttSchG §10a` und `§14` (Justiz): kein Rechtssatz gefunden, der einem Ergebnis widerspricht (Titel und Normen gesichtet, nicht alle gelesen).

**Abrufgrenze überschritten:** 18 Abrufe statt höchstens 16 (die VfGH-Suche mit `--text` holte drei Dokumente einzeln). Danach nichts mehr abgerufen.

## Werkzeuge

`tools/zitate.py` (ohne `--offline`, vier neue Module, 8 s Pause): OK. `tools/stellen.py --streng`: 0 Fehler; Bericht 1 bis 14: 180 Stellen, 0 ohne Nennung. `tools/hinweise.py --nur-fehler`: 0. `verify/zitate_gate.py`, `verify/kernlogik.py` (0 harte Verstöße), `verify/check_sources.sh --ohne-tests`: OK. `doppelte-saetze.py`: kein Treffer. `zitate.py --offline` meldet sechs Zitate in `Entlassungsschutz.lean` an Zeilen, die das Paket nicht geändert hat. `zitate.py` hat neue Dokumenttexte in den gemeinsamen Zwischenspeicher gelegt, sonst wurde nichts geändert; keine `.lake` angelegt.

## Nicht geprüft

* RS0121535, RS0113372, RS0113734, RS0115025, RS0016838; VwGH 86/08/0081 und 2009/12/0187; VfGH G166/2017 und G160/2016; die Art der Erledigung zu G95/2024.
* Die Vermerke „0 Treffer“ und „je 1 Treffer“ in den Modulköpfen; keine Volltextsuche in Entscheidungstexten; OLG nicht.
* EuGH zur Richtlinie 92/85/EWG (kein Befund hängt davon ab).
* Verordnung zu § 3 Abs 3; Fassungen vor der gelesenen (§§ 4, 6, 7 ohne Stichtag); ASVG (Wochengeld) nicht gegengelesen.
* `site/build.py`, Links der neuen Seite, Bild (SVG nur über die `.dot`-Datei gelesen); Mutation, Gate, Bau.

## Erledigung

Stand: 27. Dezember 2026. Alle Befunde am Normtext geprüft (RIS, geltende Fassung, aus dem Zwischenspeicher).

**Frage an die Maintainer:** Heimarbeit und Privathaushalt führt der Baum nicht weiter, sondern verweist auf Sonderregeln
(Vorschlag des Reviews).

| Befund | Erledigung |
| --- | --- |
| K1.1 | Zwei Zeitfragen: nach 22 Uhr (Ausnahmen nur Bühne und Kino mit Bewilligung bis 23, Theaterarbeitsgesetz bis 24 Uhr), dann nach 20 Uhr oder Sonntag. Unter dem Bild je Branche Uhrzeit und Bewilligung, alle Fälle des § 7 Abs 2 und 3 samt Ersatzruhe. Beispiel: Pflege 20 bis 6 Uhr ergibt ‚Nein‘; Bühne mit Bewilligung 20 bis 23 Uhr nicht. |
| K1.2 | Frage und Liste nennen jede Ziffer des § 4 Abs 2 sowie Abs 1, 3 und 6, Bewegen über 8 bzw. 15 kg mit Zahlen. |
| K1.3 | Die Frage nennt Fachärztin, Amtsarzt und Arbeitsinspektionsarzt; gerechnet mit `freistellungsZeugnis`. |
| K1.4 | Lehrerinnen an öffentlichen Pflichtschulen im ersten Kasten (Art 14 Abs 2 B-VG gelesen); Beispiel Landesdienst mit Bundesdienstrecht. |
| K2.1 | Eingabe `arbeitsunfaehig`; ohne sie `none`. Beispiel: ohne Arbeitsunfähigkeit und ohne Anzeige kein Verlust mehr. |
| K2.2 | Ohne Meldung zur Arbeit `offen` (bei Fristversäumnis weiter `nein`). |
| K2.3 | § 5 Abs 1 mit `Schutzfristen.schutzfristNachTage` davor; das Ergebnis ist nie `nein`. Beispiel: Tag 10, 3 kg: `ja`. |
| K2.4 | Frage, Befunde-Seite und Diagrammseite nennen die Gründe des § 14 und dass Sonntags- und Überstundenausfall nicht zählen. |
| K2.5 | ‚vor dem Ablauf gemeldet‘. |
| K2.6 | § 22a, § 13d GehG und § 24b VBG gelesen; Eingabe `dienstrechtsAnspruch`, Ausgang `ruhtDienstrecht`. Beispiel: Freistellung mit Zeugnis, keine Beschäftigung: ohne Anspruch `schnittVorVerbot`, mit Anspruch `ruhtDienstrecht`. |
| K2.7 | Eigenes Endblatt ‚Sonderregeln‘ für Heimarbeit und in den Haushalt aufgenommene Hausangestellte. Beispiel: Haushalt mit Sonntagsarbeit endet nicht mehr bei ‚Nein‘. |
| K2.8 | Befund und Endkasten nennen § 3 Abs 3 und § 5 Abs 3. |
| K2.9 | ‚tägliche Normalarbeitszeit nach Gesetz oder Kollektivvertrag‘. |
| K2.10 | Regel ist Parameter; Lesart (materielle Frist, Einlangen, Verschiebung wie in `AZG.Ueberstunden7` und `ARG.BetriebsvereinbarungAusnahme12b`) und Gegenlesart im Kopf, für § 10 Abs 5 ebenso. Anders als dort ist eine spätere Klage `nein`, weil § 10 Abs 8 den Beginn nennt. Beispiel: Ausspruch 7. 3. 2026, Klage 23. 3.: mit Verschiebung `ja`, ohne `nein`. |
| K3.1 | `behoerdenAuftrag` mit ‚in den ersten Monaten‘ als Wertung; `schutzpflichtTabakrauch` mit `raucht`. |
| K3.2 | `pflichtenAbs5Erfuellt` (schriftlich festhalten und unterrichten); Personalvertretung nach § 18a Abs 1. |
| K3.3 | Klage vor Ausspruch, Antrag vor Wiederaufnahme und unmögliche Zahlen in `sonntagErlaubt` ergeben `none`. |
| K3.4 | Der Baum rechnet § 4 Abs 1, 3 und 4 mit `verbotWerdende`; Beispiele an acht und neun Wochen, 20. und 21. Woche, 22 Uhr. |
| K4.1 | ‚ab der 21. Schwangerschaftswoche‘. |
| K4.2 | Spruch im VfGH-Volltext: die Behandlung des Antrags wird abgelehnt (Beschluss). ‚abgewiesen‘ berichtigt. |
| K4.3 | Nicht umgesetzt: `tools/stellen.py` erlaubt ‚siehe Modul X‘ als Begründung ausdrücklich. Ein `@key` in `MSchG.Mutterschutz` nähme das ganze ältere Modul neu in die Abdeckungsprüfung (81 offene Stellen der §§ 15 ff), das gehört nicht in dieses Paket. |

**Rechtsprechung nachgeprüft:** RS0121535, RS0113372, RS0113734, RS0115025, RS0016838, VwGH 86/08/0081 und 2009/12/0187
stimmen mit den Zitaten in den Modulen überein (RS0115025 hat einen zweiten, nicht zitierten Satz). Justiz,
Normabfrage `MuttSchG §4` und `§4a`: je 1 Treffer, wie vermerkt. Die übrigen Trefferzahlen sind nicht neu abgefragt.

**Offen:** Kein Gate, kein Vollbau, `site/build.py` und der Link-Check liefen nicht. VfGH G166/2017 und G160/2016 und die
Verordnung zu § 3 Abs 3 sind nicht nachgelesen.

**Mutation:** siehe Paketbericht.

## Gate

Volles Gate am 27. Dezember 2026 auf `b480397a2`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
