# Semantisches Review vom 25. Dezember 2026: Grundverkehrsgesetze Burgenland, Kärnten, Niederösterreich, Oberösterreich (Verfahren)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/BglGVG/Verfahren.lean`, `KGVG/Verfahren.lean`, `NoeGVG/Verfahren.lean`, `OoeGVG/Verfahren.lean`,
`Grundlagen/GrundverkehrFrist.lean`, `Fragen/GrundverkehrVerfahren.lean`.

## Prüfumfang

* Zuerst die vier Gesetzestexte, die Signaturen und die Fragen ohne Antworten gelesen, dann mit dem Modell verglichen. Die neun Antworten
  stimmen im Ergebnis mit dem Gesetz überein (zu Kärnten, Preisgrenze, siehe 2.1).
* Frühere Fassungen im RIS nachgelesen: Oö. §§ 10, 15, 17, 20, 21, 35 (Stand 1. 6. 2004), NÖ § 24 (entfallen, bestätigt).
* Prüfblatt: Bgld § 17, NÖ §§ 28 und 33 nachgelesen; VwGH-Abfrage „GVG Bgld 2007“ wiederholt (0 Treffer, bestätigt). Die zitierten Sätze
  aus Ra 2019/11/0187 und Ro 2025/11/0011 stehen in den Rechtssätzen.
* Kein Bau, keine Lean-Gegenproben; Gegenbeispiele von Hand aus den Definitionen.

**Funde: Klasse 1: 3, Klasse 2: 6, Klasse 3: 6.**

## Klasse 1: Falsches Ergebnis

**1.1 Oö.: § 15 Abs 2 hatte bis Mai 2006 eine andere Regel**
`OoeGVG/Verfahren.lean`, `nachAufforderung`, `fassungAb`, Abschnitt „Geltungsbeginn“.
Die Fassung ab 2003 (`LOO40003927`) sagt: unwirksam, „wenn nicht binnen zwei Jahren nach Ablauf der hiefür bestimmten Frist (§ 10 Abs. 1) die
erforderliche Genehmigung beantragt wird“. Eine Aufforderung mit vier Wochen kennt § 15 dort nicht. Das Modell antwortet für 2003 bis 2006
trotzdem mit der Vierwochenregel. Daneben lautet § 35 Abs 2 damals anders (Z 1 nur 3 600 Euro, Z 6 nicht genannt).
Vorschlag: eigenes Stichtagsdatum (`LOO40018982` und Vorgänger) für § 15 Abs 2; davor `none`. „Nicht gelesen“ im Kopf ersetzen.

**1.2 Bgld: § 6 Abs 1 ohne die Schranken der Abs 2 und 4**
`BglGVG/Verfahren.lean`, `genehmigungWegenUnabwendbarkeit`.
`genehmigungWegenUnabwendbarkeit true .ja = .ja`, also „ist zu genehmigen“. Liegt der Preis erheblich über dem Verkehrswert (§ 6 Abs 2 Satz 1)
oder will eine geeignete Person eintreten (Abs 4), ist der Erwerb trotzdem nicht zuzulassen. Genau diese Fälle liefert `zulassung`.
Vorschlag: `zulassung k` als Eingabe verwenden; `.ja` nur bei `keinHindernis`.

**1.3 NÖ: Adoption „seit mehr als zehn Jahren“ in vollendeten Jahren**
`NoeGVG/Verfahren.lean`, `Ausnahme18.adoptionJahre`, `genehmigungsfrei18`.
Eine Adoption von zehn Jahren und fünf Monaten besteht seit mehr als zehn Jahren, hat aber zehn vollendete Jahre; das Modell sagt
`false` (`10 < j`).
Vorschlag: Dauer in Monaten oder Tagen (Datum der Adoption), mit Grenzbeispielen am zehnten Jahrestag und am Tag danach.

## Klasse 2: Irreführend oder fehlende Voraussetzung

**2.1 K-GVG: Wen der Preis betrifft**
`KGVG/Verfahren.lean`, `anbotPreisCent` (Docstring), Frage `ktn_preisgrenze`.
Lit l Z 1 verlangt den Preis von „den Eigentümern oder Pächtern dieser Betriebe“; der „sofern“-Satz beschränkt, welche davon zählen, wenn
Angehörige betroffen sind, und ist sprachlich eher auf Pächter zu lesen. Der Docstring stellt die Preisregel als Regel für „Angehörige als
Anbotsteller“ dar. Die Frage fragt nach einem „Nachkommen des Eigentümers eines Nachbarbetriebs“, ohne dass er Eigentümer oder Pächter ist.
Vorschlag: Docstring auf „Eigentümer oder Pächter“ stellen, die Lesart des „sofern“ nennen; in der Frage „als Pächter des Nachbarbetriebs
meiner Eltern“.

**2.2 K-GVG § 25: Die Wiederversteigerung fehlt**
`KGVG/Verfahren.lean`, `geringstesGebotCent`.
Hat der erste Meistbietende den Antrag nicht fristgerecht gestellt, gelten nach § 25 Abs 8 die Bestimmungen der EO über die
Wiederversteigerung. Die Funktion liefert auch dann den halben Schätzwert; der Docstring nennt nur „Ausnahme des Abs 7“ (so verweist Abs 5,
gemeint ist offenbar Abs 8).
Vorschlag: Eingabe „erster Antrag versäumt“ mit `none`; den Verweis auf Abs 7 als möglichen Textfehler prüfen.

**2.3 K-GVG § 17: Heilung nach fünf Jahren ist eine fest verdrahtete Lesart**
`KGVG/Verfahren.lean`, `unwirksamDurchVersaeumnis`, `nach_fuenf_jahren_nicht_mehr`.
Die Zweijahresfrist läuft lange vor den fünf Jahren ab. Ob ein bereits unwirksames Geschäft mit dem fünften Jahr wieder als wirksam gilt,
ist dem Wortlaut „nicht anzuwenden“ allein nicht sicher zu entnehmen. Das Modell sagt `.nein`, ohne das als Lesart zu nennen.
Vorschlag: als Lesart ausweisen oder für diesen Fall `.offen`.

**2.4 NÖ § 31 Abs 2 und 3: „vollständiger Antrag“ fehlt**
`NoeGVG/Verfahren.lean`, `zulassungGiltAlsErteilt`.
Die zehn Wochen laufen „nach dem Einlangen eines vollständigen Antrages“, und die Fiktion setzt einen Antrag in den vier Wochen voraus. Der
Docstring sagt nur „nach dem Einlangen“.
Vorschlag: beides im Docstring nennen oder als Eingaben führen.

**2.5 Oö. § 17 Abs 1: „längstens mit vier Wochen“**
`OoeGVG/Verfahren.lean`, `nachAufforderung`.
Die Behörde setzt die Frist fest und darf sie kürzer setzen. Bei zwei Wochen sagt das Modell am 20. Tag `ja`. Nur § 15 Abs 2 hat fest vier
Wochen. Ebenso K § 21 Abs 1 („unverzüglich, längstens aber binnen vier Wochen“).
Vorschlag: die gesetzte Frist als Eingabe, vier Wochen nur als Obergrenze.

**2.6 K-GVG § 34 Abs 1 lit c: „vor Ablauf von fünf Jahren“**
`KGVG/Verfahren.lean`, `zweckaenderungStrafbar`.
Bei Erwerb am 10. 6. 2022 läuft die Frist nach der üblichen Zählung (§ 32 Abs 2 AVG) erst mit Ende des 10. 6. 2027 ab. Eine Änderung an diesem
Tag liegt also noch vor dem Ablauf; das Modell sagt `some false`. Die übrigen Fristen des Moduls zählen den Jahrestag mit.
Vorschlag: `Datum.le`, oder diesen einen Tag offen lassen.

## Klasse 3: Kleinigkeiten

* 3.1 `OoeGVG/Verfahren.lean`, Beispiel zu `sicherheitHoechstCent`: „anders als in anderen Ländern, die 72 700 Euro nennen“ stimmt für NÖ
  nicht (§ 36 Abs 4: 75 000 Euro und 20 %). Besser „anders als Burgenland“.
* 3.2 `KGVG/Verfahren.lean`: § 31 Abs 2 Satz 2 (sechs Monate für das Landesverwaltungsgericht) steht weder im Modell noch unter „Nicht
  modelliert“; dass Vorab-Anträge nach § 9 Abs 3 nicht erfasst sind, sollte bei `giltAlsGenehmigt` stehen.
* 3.3 `NoeGVG/Verfahren.lean`: `stellungnahmeNachAnmeldefrist` verschiebt nur das Gesamtende. Ist Tag 21 ein Feiertag an einem Werktag, beginnen
  die zwei Wochen erst später als gerechnet. § 11 Abs 7 Z 1 fehlt unter „Nicht modelliert“.
* 3.4 Bgld und NÖ: Das Übergangsrecht knüpft an den Vertrag (§ 33 bzw. § 39 Abs 3), die Fristfunktionen für Aufforderung, Einlangen oder
  Bekanntmachung prüfen nur deren Datum. Als Annahme nennen.
* 3.5 `Fragen/GrundverkehrVerfahren.lean`, `ktn_schweigen`: Die Antwort setzt einen Antrag in den vier Wochen nach der Bekanntmachung voraus.
* 3.6 Prüfblatt: NÖ § 33 ist nicht „ohne Wirkung“: Für Entscheidungen nach § 31 Abs 2 gelten § 6 Abs 2 Z 1 und 4 nicht (betrifft das Ergebnis
  im Modul zur Genehmigung). NÖ § 28 Abs 2 ist eine eigene Verweigerungsregel, die in den drei anderen Ländern modelliert ist, hier nicht.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | Behoben: `novelle2006` (30. 5. 2006, am RIS-Fassungsstand bestimmt); `nachAufforderung` und `hoechststrafeAm` geben davor `none`; `nachAufforderungEintragung` für § 17 (schon seit 2003); Abschnitt „Geltungsbeginn“ neu. |
| 1.2 | Behoben: `genehmigungWegenUnabwendbarkeit` wertet `zulassung` mit aus; Satz `preis_sperrt_unabwendbarkeit`. |
| 1.3 | Behoben: `Ausnahme18.adoptionSeit` und `stichtag` als Daten; Grenzbeispiele am zehnten Jahrestag und danach. |
| Nachtrag | Dieselbe Fehlerart im Burgenland (`bestandErfasst`, Dauer in vollen Monaten) behoben: jetzt erster und letzter Tag der Überlassung. |
| 2.1 | Behoben: Docstring von `anbotPreisCent` und Frage auf Eigentümer oder Pächter, Lesart des „sofern“ genannt. |
| 2.2 | Behoben: Eingabe `ersterAntragVersaeumt` gibt `none`; Verweis auf „Abs. 7“ als Lesart (gemeint Abs 8) genannt. |
| 2.3 | Behoben: `unwirksamDurchVersaeumnis` gibt nach fünf Jahren für das schon unwirksame Geschäft `offen` (`nach_fuenf_jahren_offen`). |
| 2.4 | Behoben: `zulassungGiltAlsErteilt` hat die Eingaben „fristgerecht“ und „vollständig“. |
| 2.5 | Behoben: gesetzte Frist als Eingabe (K `nachAufforderung`, Oö. `nachAufforderungEintragung`), höchstens 28 Tage. |
| 2.6 | Behoben: `zweckaenderungStrafbar` zählt den Jahrestag mit (§ 32 Abs 2 AVG). |
| 3.1 | Behoben: Kommentar nennt nur das Burgenland. |
| 3.2 | Behoben: „Nicht modelliert“ und Docstring von `giltAlsGenehmigt` ergänzt. |
| 3.3 | Als Lesart und unter „Nicht modelliert“ genannt; nicht gerechnet. |
| 3.4 | Als Annahme im Abschnitt „Geltungsbeginn“ beider Module genannt. |
| 3.5 | Behoben: Die Frage nennt den fristgerechten Antrag. |
| 3.6 | NÖ §§ 28 und 33 unter „Nicht modelliert“ genannt. |
