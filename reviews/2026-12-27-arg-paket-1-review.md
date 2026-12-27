# Review ARG Paket 1 (§§ 1 bis 18), `main...arg-1`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer (zweiter Leser).

Ergebnis: **so nicht mergen.** K1: 2, K2: 8, K3: 4, K4: 5. Die Werkzeuge sind grün. Die Fehler liegen zwischen Wortlaut und Modell und in den Laientexten.
Pfade relativ zu `AustrianLawLean/ARG/`, wenn nicht anders angegeben. Nichts gebaut; Aussagen über Funktionswerte folgen aus dem Code und den mitbewiesenen Beispielen.

## K1: falsches Rechtsergebnis

### K1.1 Baum und Seite übergehen Schwangere und Stillende
`DiagrammSonntagsarbeit.lean:82–106`, `site/dot/sonntagsarbeit.*`, `site/sonntagsarbeit-diagramm.md:14`.
§ 7 Abs 1 MSchG: „Werdende und stillende Mütter dürfen - abgesehen von den durch die Abs. 2 und 3 zugelassenen Ausnahmen - an Sonn- und gesetzlichen Feiertagen nicht beschäftigt werden.“
Weder Bild noch Seitentext nennen sie. Eine Schwangere, deren Arbeit nach dem ARG erlaubt ist, landet bei „Die Arbeit ist erlaubt … Fragen Sie nach, bevor Sie ablehnen: Sonst droht die Kündigung.“, obwohl sie meist gar nicht beschäftigt werden darf.
Vorschlag: im ersten Kasten und unter ‚Für wen der Baum nicht gilt‘ ergänzen: ‚Für Schwangere und Stillende gilt ein eigenes Verbot mit wenigen Ausnahmen (§ 7 MSchG).‘

### K1.2 `neueErsatzruheMinuten` gibt für jede andere Arbeit neue Ersatzruhe
`SchichtUndErsatzruhe5.lean:185`, Beispiel Zeile 284 (`neueErsatzruheMinuten false 120 = 120`).
§ 6 Abs 4 Satz 2: „Hiefür gebührt keine weitere Ersatzruhe.“ Zum anderen Fall sagt der Satz nichts.
Der `false`-Zweig liefert alle Arbeitsminuten als neuen Anspruch, also auch für gewöhnliche Werktagsarbeit. Während der ersten Ersatzruhe wird nach Abs 3 nachgeholt, es entsteht keine zusätzliche.
Vorschlag: `if waehrendNachgeholterErsatzruhe then some 0 else none`; das Beispiel `= 120` streichen.

## K2: Umkehrschluss, unehrlicher Typ, Widerspruch

### K2.1 Frage Ersatzruhe: ‚Ja‘ ohne die Grundvoraussetzung
`Fragen/SonntagsarbeitImAlltag.lean:39–41`.
§ 6 Abs 1: „Der Arbeitnehmer, der während seiner wöchentlichen Ruhezeit (§ 2 Abs. 1 Z 3) beschäftigt wird, …“
Wer nach seiner Einteilung regelmäßig sonntags arbeitet, hat statt der Wochenendruhe die Wochenruhe (§ 4); der Sonntag ist dann nicht seine Ruhezeit, und es gibt keine Ersatzruhe.
Vorschlag: in die Frage ‚Ihr Sonntag wäre eigentlich frei gewesen.‘

### K2.2 Befunde-Seite § 12b: ‚Sicher ablehnen kann nur …‘
`site/befunde.md:33`. Sicher ablehnen kann auch, wer am 8. Dezember im Geschäft arbeiten soll (§ 13a), und wer ohne Betriebsrat gar nichts vereinbart hat, darf auf dieser Grundlage nicht einmal beschäftigt werden. Die Überschrift ‚Vier Wochenenden im Jahr auf Vereinbarung sind keine Pflicht für alle‘ ist für Laien nicht verständlich.
Vorschlag: ‚Nicht immer: Die vier zusätzlichen Arbeitswochenenden im Jahr können Sie ablehnen, wenn es keinen Betriebsrat gibt und Sie sie selbst vereinbart haben. Gibt es eine Betriebsvereinbarung, sagt das Gesetz über ein Ablehnungsrecht nichts (§ 12b ARG).‘

### K2.3 Befunde-Seite Großbaustelle: Bedingung fehlt
`site/befunde.md:34`. § 5 Abs 5: „… oder zur Gänze entfallen, wenn in einem vierwöchigen Durchrechnungszeitraum eine durchschnittliche wöchentliche Ruhezeit von 36 Stunden gesichert ist.“ (Bei Zeitungen ebenso.)
Der Satz sagt, die Ruhe könne ‚ganz entfallen‘, ohne den Schnitt von 36 Stunden. Falsche Aussage zu Lasten der Beschäftigten.
Vorschlag: ‚… solange im Schnitt von vier Wochen 36 Stunden bleiben‘; bei den Baustellen ‚im öffentlichen Interesse betriebene‘.

### K2.4 `achterDezember`: `some false`, wo § 13a nur nicht greift
`BetriebsvereinbarungAusnahme12b.lean:213`, Satz `arg_achter_dezember`.
§ 13a Satz 1 ist eine Erlaubnis. Für den 8. Dezember am Sonntag, für Nichtverkaufsstellen und für andere Tätigkeiten liefert die Funktion ‚darf nicht beschäftigt werden‘, obwohl §§ 10 bis 18 dort erlauben können (etwa § 18 am Bahnhof am Sonntag).
Vorschlag: außerhalb des Tatbestands `none` bzw. `offen`; `some false` nur bei Ablehnung.

### K2.5 `istWochenruheBegriff`: Ruhe über die Wochengrenze zählt nicht
`ArbeitsruheGeltung1.lean:240`. Verlangt `beginn + dauer ≤ 7 Tage`.
§ 2 Abs 1 Z 2: „eine ununterbrochene Ruhezeit von 36 Stunden in der Kalenderwoche“. Das Projekt zitiert selbst RS0117622 (`Wochenruhe.lean`), wonach Ruhezeiten angerechnet werden, ‚auch wenn sie in andere Kalenderwochen hineinragen‘ (nur einmal). Eine Ruhe von Sonntag 20 Uhr bis Dienstag 8 Uhr ergibt `false`.
Vorschlag: `offen`, wenn die Ruhe hineinragt, oder nur den Anteil prüfen und die Lesart nennen.

### K2.6 Antworten für Zeiten, in denen es die Regel nicht gab
* `anfechtungRechtzeitig` (`BetriebsvereinbarungAusnahme12b.lean:173`) gibt für einen Zugang 2017 `ja`; § 12b gilt erst seit 1. September 2018. Ebenso `ablehnungsrecht`, `benachteiligungVerboten`.
* Kein Stichtag auch bei `verkaufOk`, `uhrzeitOk`, `Grund.traegt`, `zulassungspflicht15`, `schichtplanOk`, obwohl §§ 5, 10, 11, 15, 17, 18 laut Fundstellen mehrfach geändert wurden.
* `argGilt` antwortet zu Z 2, 6 (lit d und e), 7, 9 für jeden Tag, das Landarbeitsgesetz 2021 auch für 2010.
Vorschlag: Stichtag, davor `offen`; mindestens im Kopf sagen, dass die Funktionen ohne Datum nur die gelesene Fassung rechnen.

### K2.7 Baum: 8. Dezember vor Notfall
`DiagrammSonntagsarbeit.lean:93–98`. Der 8.-Dezember-Kasten kommt vor der Erlaubnisfrage. Bei einem Notfall nach § 11 im Geschäft an diesem Tag sagt der Baum „Nein. Sie dürfen ohne Grund ablehnen.“ § 13a Satz 2 gibt das Recht für ‚die Beschäftigung am 8. Dezember‘ nach Satz 1; § 11 ist eine eigene Grundlage.
Vorschlag: im Kasten ‚an einem gewöhnlichen Verkaufstag (kein Notfall)‘ oder die Erlaubnisfrage zuerst.

### K2.8 Weitere `nein`, die mehr ausschließen als der Text
* `schichtplanOk` (`SchichtUndErsatzruhe5.lean:135`): `nein` auch für einen nach § 5 Abs 3 zugelassenen Schichtplan.
* `bereitschaftsdienstAnzeigeOk` (`SonntagsarbeitGruende10.lean:314`): Anzeige am Tag des Beginns, aber Stunden davor, ist `false`; „vorher“ verlangt keinen früheren Tag.
* `zulassungspflicht15` (Zeile 268): ohne Anhörung ‚keine Pflicht‘; die Anhörung ist ein Verfahrensschritt der Behörde, keine Voraussetzung, die dem Antragsteller den Anspruch nimmt.
Vorschlag: jeweils `offen`, beim Schichtplan die Zulassung als Eingabe.

## K3: fehlende Prüfung

### K3.1 Einschlägige VwGH-Entscheidung zu § 12b übersehen
VwGH 23. April 2021, Ra 2019/11/0164 (`ECLI:AT:VWGH:2021:RA2019110164.L02`, Zurückweisungsbeschluss): § 12b erlaubt Ausnahmen nur bei „vorübergehend“ auftretendem besonderen Bedarf im genannten Ausmaß; »Dem entspricht die gegenständliche Betriebsvereinbarung mangels zeitlicher Limitierung der vereinbarten Feiertagsarbeit schon von vornherein nicht.« Dort auch VwGH 5. September 2018, Ro 2017/11/0022 zu ‚vorübergehend‘ (nicht gelesen).
Die erste Norm-Abfrage VwGH ‚ARG §12b‘ findet sie. Im Modul wurde nur die Justiz abgefragt. Rechtssatz L01 derselben Entscheidung betrifft § 12 ARG mit § 1 Abs 2 ARG-Verordnung (Arbeiten, die nicht davor oder danach möglich sind).
Vorschlag: L01 und L02 in die Module; bei `ausnahme` sagen, dass eine Vereinbarung ohne zeitliche Grenze nicht genügt.

### K3.2 ‚VfGH, Norm ARG: 0 Treffer‘ ist falsch
`ArbeitsruheGeltung1.lean:54`, Bericht Abschnitt Rechtsprechung. Der VfGH führt die Norm als ‚ArbeitsruheG‘. Die Volltextsuche ‚Arbeitsruhegesetz‘ ergibt 19 Treffer, darunter B1519/01 (§ 3 Abs 1), G344/01 (§ 9 Abs 5, Spitalsärzte; nicht zitiert), G66/11 (§ 3), G228/2019 (§ 7a).
Vorschlag: Vermerk berichtigen, G344/01 lesen.

### K3.3 `@key` ohne oder mit halber Rechnung
* `Wochenruhe.lean:154` `p6/abs1/satz1`: Die Anrechnung auf die Wochenarbeitszeit wird nicht gerechnet; das Modul führt sie selbst unter ‚Nicht modelliert‘.
* `MaerkteMessen16.lean:115` `p17/abs6/satz2`: nur ein RIS-Vermerk über den aufgehobenen Abs 7, als `@nicht-modelliert` führen (wie `p12/abs2/satz3`).

### K3.4 Unmögliche und jahresübergreifende Eingaben
`BetriebsvereinbarungAusnahme12b.lean:74,116,132`: ‚Die Wochenenden des Jahres‘ sind fortlaufend nummeriert. Die Vierer-Folge läuft aber über den Jahreswechsel; mit Nummern je Jahr bleibt sie unerkannt und das Ergebnis ist `ja`. `bisherImJahr` kleiner als die Zahl der `andereWochenenden` desselben Jahres wird entschieden.
Vorschlag: Nummern ausdrücklich jahresübergreifend; Grenztest.

## K4: Text

1. `site/befunde.md:32` und Frage 8. Dezember: ‚niemand‘ ist zu weit. Für Jugendliche gilt das ARG nicht (§ 1 Abs 2 Z 6 lit c), und § 13a deckt nur den Kleinverkauf (RS0131612).
2. `site/befunde.md:35`: Die zweite Bedingung der Z 7 fehlt (aus technischen Gründen nur im Stillstand möglich). ‚Nein: Umsatz … erlaubt keine Umbauarbeit‘ ist schwer lesbar; Vorschlag ‚Nein: Entgehender Umsatz allein rechtfertigt keinen Umbau am Sonntag.‘
3. `DiagrammSonntagsarbeit.lean:106` Blatt Betriebsvereinbarung: Der Warnhinweis des Nachbarblatts fehlt (nachfragen, sonst droht Kündigung oder Entlassung).
4. `site/sonntagsarbeit-diagramm.md:17`: § 8 Abs 2 verlangt das Geltendmachen schon bei der Vereinbarung, spätestens zwei Tage vorher, bei späterer Vereinbarung sofort. ‚Spätestens zwei Tage vorher‘ allein führt bei kurzfristiger Einteilung in die Irre.
5. `reviews/2026-12-27-arg-paket-1.md`: ‚Norm-Abfragen (Justiz, VwGH) stehen mit Trefferzahlen in den Modulköpfen‘ stimmt für § 12b nicht (K3.1); den VfGH-Vermerk berichtigen (K3.2).

## Antworten auf die Einzelfragen (soweit kein Befund)

* `stand/`: die Datei hat nur Zusätze; jede in den ARG-Modulen zitierte Dokumentnummer steht darin.
* Fehler aus dem AZG-Review: gemeinsame Voraussetzungen (§§ 11, 15 Abs 2, 17 Abs 6) sind da; ‚und‘/‚oder‘ stimmt; der Notfall steht im Baum vor den Ablehnungsblättern, außer beim 8. Dezember (K2.7). Keine Bool-Wertungen gefunden.
* § 1: alle Ziffern mit Gegenausnahmen stimmen; Stichtage 2005, 2011, 2018 beidseitig geprüft. Lesarten zu Z 3, Z 5 und Abs 3 sind offengelegt.
* §§ 10 bis 11: jede Ziffer mit ihrer Einschränkung; § 11 Abs 1 Z 1 und 2 richtig. Vier Tage vor dem 1. August 2017 an der Vorfassung bestätigt. Fristen von Hand: Beginn 7. 9. 2026, Ende 17. 9.; Beginn 2. 9., Ende Samstag 12. 9., noch Montag 14.; Beginn 14. 12., Ende 24. 12., AVG und EuFrÜb gehen auseinander (`offen`).
* § 8 Abs 2: Arbeit Sonntag 13. 9., Freitag 11. `ja`, Samstag 12. `nein`; richtig.
* § 12b: `offen` mit Betriebsrat trägt, weil Abs 3 Satz 2 nur ‚in diesem Fall‘ gewährt.
* §§ 16 bis 18: Zahlen (80 m², zwei Wochen, 9–18 bzw. 10–19 Uhr, 3 bis 10 Tage, höchstens zweimal) stimmen. Es gibt keine 60-Stunden-Grenze in § 17.
* Zweite Modelle (`AZG.Ruhezeiten`, `LAG.Ruhezeit`, `OeZG`, Fragen zu Feiertagen, Feiertags-Übersicht): kein Widerspruch gefunden, nur überflogen. Lücken gegenüber MSchG: K1.1. KJBG ist im Baum über ‚unter 18‘ abgefangen.
* `@nicht-modelliert`: die Gründe tragen; `p11/abs3` ist knapp (‚zur Sicherstellung der nach Abs 1 notwendigen Arbeiten‘ ist eine Bedingung), ohne Folge für die Ergebnisse.
* `site/build.py`: nur Zusätze, keine Gruppe verloren. Fragen ohne Dubletten, Satznamen eindeutig, Modultabellen passen. `CORRECTIONS.md`: keine veröffentlichten Ergebnisse geändert.
* ARG-Verordnung als eigenes Paket: lohnt. Ohne sie endet die häufigste Laienfrage (darf meine Branche sonntags arbeiten?) bei `offen`.

## Zitate, ECLI, Rechtsprechung

`tools/zitate.py` mit Netz für die sechs ARG-Module: OK. Im Volltext gelesen und in der Einordnung bestätigt: RS0115486, RS0113368, RS0052228, RS0051695, RS0051786, VwGH 96/11/0098, 88/08/0114, 93/11/0269, 95/11/0327, 99/11/0325 (X04 bis X06), 1 Ob 82/23z (Rufbereitschaft), B1519/01 (Freiwilligkeit half nicht).

## Werkzeuge

`tools/stellen.py --streng` (0 Fehler), `tools/stellen.py --bericht` (160 Stellen genannt), `tools/hinweise.py` (nichts zu ARG), `verify/zitate_gate.py`, `verify/check_sources.sh --ohne-tests`, `verify/kernlogik.py`, `doppelte-saetze.py`: OK.

## Nicht geprüft

* Nichts gebaut, kein Gate, keine Mutation.
* RS0129760, VwGH 97/11/0188, 92/18/0354, 90/19/0318, RS0052477, RS0131612, RS0114528: Wortlaut nur über `zitate.py`, Einordnung nicht am Volltext; 2006/08/0228 nur angerissen. Ro 2017/11/0022 und G344/01 nicht gelesen.
* Eigene Suchen: VwGH zu §§ 1, 9, 12a, 14, 15 und OLG nicht gesondert. Die Grenze von 16 Abrufen wurde überschritten: etwa elf Suchabfragen, dazu Volltextabrufe je Treffer (innerhalb einer Abfrage mit 1 s statt 8 s Abstand).
* EuGH C-193/17 (Cresco) und RL 2003/88/EG: kein Ergebnis des Pakets hängt daran.
* §§ 19 bis 22g ARG darauf, ob sie § 6a verdrängen; die Vorfassungen der §§ 5, 10, 13, 15, 17, 18.

## Erledigung

Bericht eines KI-Agenten der Maintainer. Alle 19 Befunde am Normtext geprüft; alle tragen und sind umgesetzt.

* **K1.1:** Erster Kasten und Seite nennen das eigene Verbot für Schwangere und Stillende (§ 7 MSchG, gelesen). Die fünf Fragen sagen einer Schwangeren
  nichts Falsches; keine behandelt, ob sie sonntags arbeiten darf. Der Baum prüft § 7 MSchG weiterhin nicht.
* **K1.2:** `neueErsatzruheMinuten` gibt nur während der nachgeholten Ersatzruhe `some 0`, sonst `none`; das Argument Arbeitsminuten entfiel.
  Beispiel: andere Arbeit von 120 Minuten ergab 120, jetzt `none`.
* **K2.1:** Die Frage nennt, dass der Sonntag eigentlich frei gewesen wäre.
* **K2.2, K2.3, K4.1, K4.2:** Befunde-Seite und Frage zum 8. Dezember nach Vorschlag neu gefasst.
* **K2.4, K2.7:** `achterDezember` gibt außerhalb des Tatbestands `none`, `some false` nur bei Ablehnung. Im Baum fragt der Kasten nach gewöhnlichem
  Verkauf ohne Notfall und ohne andere Erlaubnis. Beispiel: 8. Dezember 2024 (Sonntag) ergab `some false`, jetzt `none`; der Notfall bleibt `ja`.
  `OeZG`, `Faelle/Adventsgeschaeft`, `ARG/Feiertage` und die Feiertagsseite sagen nichts Abweichendes.
* **K2.5:** RS0117622 gelesen. Eine Ruhe, die in die nächste Woche ragt, zählt (Lesart, nur für eine Woche), wie in `ARG/Wochenruhe`.
  Beispiel: Sonntag 20 Uhr, 36 Stunden ergab `false`, jetzt `true`.
* **K2.6:** `ablehnungsrecht` und `benachteiligungVerboten` nehmen den Tag, `anfechtungRechtzeitig` prüft den Zugang; vor dem 1. September 2018 `offen`
  (Beispiel: Zugang September 2017 ergab `ja`). § 11 hatte den Stichtag schon, § 13a rechnet ab 2000. Die übrigen Funktionen ohne Datum rechnen
  die gelesene Fassung, das steht in den Köpfen. § 7a ist nicht Teil dieses Pakets.
* **K2.8:** `schichtplanOk` nimmt die Zulassung nach § 5 Abs 3 als Eingabe; `bereitschaftsdienstAnzeigeOk` ist am Tag des Beginns `offen`;
  `zulassungspflicht15` ist ohne Anhörung `offen` (ohne Antrag weiter `nein`).
* **K3.1:** Ra 2019/11/0164 (Entscheidung samt L01, L02) und Ro 2017/11/0022 gelesen und mit ECLI aufgenommen; neue Eingabe
  `zeitlichBegrenzt`. Für die Einzelvereinbarung ist die Grenze eine Analogie, im Kopf so genannt. Ro 2017/11/0022 betrifft § 7 Abs 4 AZG.
* **K3.2:** Vermerk berichtigt (Norm ‚ArbeitsruheG‘: 9 Treffer in den Rechtssätzen), G344/01 gelesen und aufgenommen.
* **K3.3:** `restArbeitszeit` rechnet die Anrechnung der Ersatzruhe; kein bisheriges Ergebnis ändert sich, daher keine Zeile in `CORRECTIONS.md`.
  § 17 Abs 6 zweiter Satz ist als nicht modelliert geführt.
* **K3.4:** Andere Wochenenden werden mit Datum angegeben, die Wochen laufen über den Jahreswechsel; widersprüchliche Angaben ergeben `none`.
  Beispiel: drei Sonntage im Dezember 2026 und der 3. Jänner 2027 ergeben `nein`.
* **K4.3, K4.4:** Warnhinweis im Blatt Betriebsvereinbarung (Bild neu erzeugt und angesehen); Zeitpunkt des Verlangens nach § 8 Abs 2 ergänzt.
* **K4.5:** Paketbericht berichtigt.

**Gemeinsamer Kern:** § 1 Abs 2 Z 3 und 5 lauten wie Z 7 und 8 AZG, die Stichtage sind gleich; das Modul benützt die Funktionen des AZG-Moduls.

**Mutation** (`-j 1`, geänderte und neue Funktionen): erster Lauf 125 gültige Mutanten, 13 Überlebende in der Wochenend-Zählung und beim
Stichtag der Anfechtung; mit zwei neuen Sätzen und einem weiteren Fall sind alle getötet (betroffene Funktionen erneut gelaufen).

**Offen:** § 7 MSchG ist im Baum nur Hinweis. Kein Gate und kein Vollbau (Vorgabe).

## Gate

Volles Gate am 27. Dezember 2026 auf `f2390b0fe`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
