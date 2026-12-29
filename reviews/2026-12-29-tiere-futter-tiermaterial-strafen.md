# Review 2026-12-29: tiere-futter-tiermaterial-strafen

Zuerst Gesetzestext, dann `review.diff`. Kein Netz, kein RIS, Lean nicht gebaut.

## Befunde

**1-A (Klasse 1)** `FMG1999/Strafen.lean`: `strafeAm`, Modulkopf, `Ausgang.strengerGeregelt`.
NOR40152546 § 21 Abs 1 (2014 bis 24. 7. 2020): „sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Bestimmungen einer strengeren Strafe unterliegt“. Die Gerichtsklausel fehlt erst ab 25. 7. 2020.
Der Kopf behauptet „ab 2014 und ab 2020 gleich“: falsch. Für eine gerichtlich strafbare Tat von 2014 bis 2020 liefert `strafeAm d .nein` eine Verwaltungsübertretung.
Ändern: Eingabe `gerichtlich : Wertung` wie in TMatG, wirksam nur bis `fristFassungEnde`; Kopf je Fassung zitieren; Beispiel an beiden Seiten 24./25. 7. 2020; Modultabelle und Frage 1 nachziehen.

**1-B (Klasse 1)** `Fragen/TiereFutter.lean`: `frage_lieferschein_aufbewahrung`.
§ 18 Abs 2: „für eine Dauer von drei Jahren“. Die Frage spricht von Lieferscheinen eines Geschäftsjahres, das am 2. 2. 2024 *begann*; diese entstehen über das ganze Jahr. Nach der eigenen Lesart ist ein Schein vom 1. 12. 2024 am 2. 2. 2027 noch aufzubewahren. „Nein“ ist falsch.
Ändern: nach einem Lieferschein *vom* 2. 2. 2024 fragen; Antwort „Das ist offen“ (Beginn ungeregelt), Modellwert nur als Lesart. Andere Aufbewahrungspflichten (UGB, BAO: nicht geprüft) ausdrücklich nennen, damit niemand die Scheine wegwirft.

**1-C (Klasse 1)** `FMG1999/Aufbewahrung.lean`: `pflichtAm`, `fmg_aufbewahrung_jahrestag`, Kopf „Zählweise“.
Die Pflicht ist am Jahrestag `erloschen`. Nach der üblichen Zählung (§ 902 Abs 2 ABGB, so auch zitiert an `Datum.plusMonate`) endet die Frist erst mit dem Tag gleicher Zahl; der 2. 2. 2027 gehört noch dazu. Der Kopf beruft sich auf die „übliche Berechnung“ und rechnet einen Tag kürzer. (§ 902 nicht aus den Prüftexten, sondern aus Rechtskenntnis und dem Docstring im Repo.)
Ändern: `besteht`, wenn Stichtag ≤ `plusJahre`; Beispiele 2. 2. / 3. 2. 2027.

**2-A (Klasse 2)** `Aufbewahrung.lean`: Beginn der Dauer fest verdrahtet.
AGENTS.md „Offene Lesarten nicht im Code entscheiden“: Eine feste Lesart braucht einen Satz, der den Unterschied an einem Beispiel zeigt. Er fehlt. Ändern: Satz ergänzen (Entstehung gegen späteren Beginn) oder Beginn als Eingabe führen.

**2-B (Klasse 2)** `Aufbewahrung.lean`: § 20 Abs 2 fehlt.
„die für die Kontrolle maßgeblichen Unterlagen über Lieferanten und Abnehmer … aufzubewahren; § 18 Abs. 1 bis 3 ist anzuwenden.“ Gerade Lieferunterlagen fallen darunter. Ändern: im Kopf nennen (oder unter „Nicht modelliert“); der Adressat „Betriebsinhaber, die … in Verkehr bringen oder herstellen“ gehört als Annahme dazu.

**2-C (Klasse 2)** `Fragen/TiereFutter.lean`: `frage_verfolgung_offen`.
Antwort „Das ist offen“, der Satz beweist nur `.einJahr` und `.nichtGeregelt`; kein Ausgang „offen“, kein Beginn. Zudem passt „ab 25. 7. 2020“ nicht zur gestellten Frage zu 2016. Ändern: Docstring auf das Bewiesene beschränken („Das Gesetz nennt ein Jahr; ab wann, ist hier nicht modelliert“).

**2-D (Klasse 2)** `Strafen.lean`: `verfolgungsfrist`, Übergang 2020.
§ 24 Abs 7 ordnet für das Außerkrafttreten des alten Abs 2 keinen Übergang an (keiner im Text). `.einJahr` für jede Tat bis 24. 7. 2020, auch wenn das Jahr am 25. 7. 2020 noch lief, ist eine Lesart; der Kopf setzt sie nur als Tatsache („für die Taten … begangen“). Ändern: als Lesart mit Gegenlesart kennzeichnen.

**3-A** `Strafen.lean`: COVID-Hemmung (22. 3. bis 30. 4. 2020) steht nur im PRUEFBLATT, nicht im Modulkopf. Als „nicht geprüft“ aufnehmen.
**3-B** `Strafen.lean` Kopf: „Die Fassung 20. 7. 2002 bis 31. 12. 2013 und die Fassung 21. 6. bis 31. 12. 2013“ ist unverständlich (Jahr fehlt, Überschneidung); `RIS-WANT.md` gehört nicht in den Kopf (auch TMatG). „Gesamttext in Kraft 29. 12. 2026“ meint wohl den Abrufstand.
**3-C** `Strafen.lean`: „Es verweist auf das VStG (§ 31)“ liest sich, als verweise das Gesetz. Gemeint ist das Modell.
**3-D** `fmg_vor_entstehung_keine_frist`, `strenger_nicht_vu`, `tmatg_gerichtlich_nicht_vu` heißen „Nicht-Trivial“, entfalten aber nur die Definition: als „Ausgewiesen“ kennzeichnen. Damit hat das Paket keinen nicht-trivialen Satz und keinen Rechtsprechungssatz (AGENTS.md, Mindestumfang).
**3-E** `frage_tiermaterial_strafe`: § 14 Z 1 sagt „ohne eine gemäß § 3 **erforderliche** Registrierung oder Zulassung“; „erforderliche“ in die Frage.

## Geprüft ohne Befund

- Beträge: 7 270 € = 727 000 Cent; 15 000 Euro = 1 500 000 Cent; beide als Obergrenze („bis zu“).
- Daten und Richtung: 1. 1. 2014 (einschließlich), 24. 7. 2020 (einschließlich) / 25. 7. 2020, 20. 7. 2002, 12. 1. 2013.
- TMatG § 14: beide Vorrangregeln mit `oder`, `ja` schließt aus, `offen` bleibt offen; „sofern nicht“ richtig herum.
- FMG ab 25. 7. 2020: nur strengere Strafe, richtig abgebildet.
- Vor den gelesenen Fassungen `nichtGelesen`, fehlende Frist `nichtGeregelt`; nirgends als „nein“ oder „erlaubt“ ausgegeben.
- § 21 Abs 2 (2014 bis 2020): ein Jahr, kein Endtag gerechnet.
- § 18 Abs 2: Wortlaut und Dauer in beiden Fassungen gleich.
- Zitate in „…“ aus § 21 (je für die 2020er Fassung), § 18 Abs 2, § 21 Abs 2 alt und § 14 TMG sind wörtlich (Auslassungen gekennzeichnet).
- LVwG-S-604/001-2025: Rechtssatz im lokalen Fallbestand vorhanden, im Kopf sinngemäß richtig und in der Reichweite begrenzt.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1-A Gerichtsklausel § 21 Abs 1 | Erledigt: `FMG1999/Strafen.lean`, `strafeAm` nimmt `gerichtlich` nur bis 24. 7. 2020 auf; Satz `gerichtlich_nur_bis_2020`; Kopf je Fassung zitiert. |
| 1-B Lieferschein-Frage | Erledigt: Frage auf den Lieferschein vom 2. 2. 2024 umgestellt; andere Aufbewahrungspflichten genannt. |
| 1-C Jahrestag | Erledigt: `pflichtAm` mit `le`; am Jahrestag besteht die Pflicht, am Folgetag ist sie erloschen (Lesart, Gegenlesart nicht ausgegeben). |
| 2-A Beginn der Dauer | Erledigt: Beispiel im Kopf zeigt den Unterschied; die Wahl der Entstehung ist Lesart. |
| 2-B § 20 Abs 2 | Erledigt: im Kopf als Ausweitung auf Lieferanten- und Abnehmerunterlagen genannt, Adressat als Lesart. |
| 2-C Verfolgungs-Frage | Erledigt: Frage und Antwort auf das Bewiesene beschränkt; Beginn nicht modelliert. |
| 2-D Übergang 2020 | Erledigt: als Lesart im Kopf vermerkt (Tatzeit maßgeblich). |
| 3-A COVID-Hemmung | Erledigt: im Kopf unter „Nicht geprüft“. |
| 3-B Fassungstext | Erledigt: Kopf neu gefasst; `RIS-WANT.md` nur noch in der Ortsangabe. |
| 3-C „verweist“ | Erledigt: Satz auf das Modell bezogen. |
| 3-D „Nicht-Trivial“ | Teilweise: die entfaltenden Sätze sind als „Ausgewiesen“ bezeichnet; der nichttriviale Satz ist `gerichtlich_nur_bis_2020`. |
| 3-E „erforderliche“ | Erledigt: in der Frage ergänzt. |
