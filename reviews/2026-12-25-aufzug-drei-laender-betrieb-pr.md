# Zweites Review: Aufzugsrecht Kärnten, Niederösterreich, Tirol (Betrieb, Sperre, Strafe, sicherheitstechnische Prüfung)

Keine Rechtsauskunft. Vorgehen: zuerst Gesetzestexte, Fragen und Signaturen (eigene Antworten und Grenztage), danach die Modelle,
zuletzt das erste Review (`reviews/2026-12-25-aufzug-drei-laender-betrieb.md`). Besonders geprüft: die nach diesem Review ergänzten
Stichtage. Kein Build. Zusätzlich gelesen: § 22 VStG (`NOR40147707`), § 11a K-AG, §§ 1 und 23 TAHG, §§ 10 und 11 TAHV (auch in der
Fassung vom 1. Jänner 2016). Die Entscheidungstextabfragen ‚Hebeanlagenprüfer‘ (1 Treffer) und ‚sicherheitstechnische Prüfung
UND Aufzug‘ (6 Treffer, ohne ‚UND‘ dieselben 6) sind reproduzierbar.

## Ergebnis

Kein Fund der Klasse 1. Die Grenztage stimmen (Monats- und Zweimonatsfristen, 30. April 2013, Baujahrtermine in Niederösterreich
und Tirol, 31. Dezember 2022 und 1. August 2010 als freie Tage mit `offen`, 30 Minuten, 0,15 m/s, Alter 18, Beginn- und Vortage der
Stichtage). Die elf Antworten decken sich inhaltlich mit den eigenen. § 11a K-AG, § 23 TAHG und § 10 TAHV ändern an den Ergebnissen
nichts; § 11 TAHV dagegen schon (Fund 2).

## Klasse 2: Widerspruch zum Text oder zur eigenen Prosa

1. **`Fragen/Aufzugsbetrieb.lean`: Keine der elf Fragen erscheint auf der Webseite.** Die Docstrings beginnen mit
   ‚**Frage (Kärnten):**‘ usw. und haben keine Marke ‚**Antwort:**‘. `fragen_abschnitte` in `site/build.py` erkennt eine Frage nur an
   der Zeichenfolge ‚**Frage:**‘ und trennt die Antwort an ‚**Antwort:**‘; alles andere läuft als Hilfsdefinition. Vorschlag:
   ‚**Frage:** In Kärnten: …‘ und ‚**Antwort:** Ja/Nein/Offen, …‘, dazu eine Überschrift `/-! ## … -/` und die `open`-Form wie in
   `Fragen/Aufzuege.lean` (PAKET.md, Punkt 4).
2. **`TirAufzHG.Sicherheitspruefung.pruefungRechtzeitig`: die Übergangsregel des § 11 Abs 1 TAHV fehlt.** Vorgezogene Prüfungen,
   die dem II. Abschnitt entsprechen und vor dem 1. August 2015 durchgeführt wurden, ‚gelten mit Inkrafttreten dieser Verordnung
   als durchgeführt‘. Das Modell gibt für jeden Tag davor `offen`: `pruefungRechtzeitig ⟨true, 100, false, false, false, 1960,
   false⟩ ⟨2014, 5, 1⟩`. Der Kopf sagt ‚Nach § 11 TAHV gelten vorgezogene Prüfungen‘ und führt § 11 zugleich unter ‚Nicht
   modelliert‘. Vorschlag: Eingabe `entsprichtAbschnittII : Wertung`; für Tage vor `fassungAb` bei erfasstem Aufzug dieses Ergebnis
   (`ja` wird `ja`, sonst `offen`), mit zwei Beispielen.
3. **Köpfe `TirAufzHG/Betrieb.lean` und `NOeAufzO/Betrieb.lean`, Annahme 2, sind veraltet.** Dort steht noch, die übrigen
   Funktionen hätten ‚keinen Stichtag und setzen einen Vorfall ab diesem Tag voraus‘; im selben Kopf steht ‚Jede
   Entscheidungsfunktion kennt den Tag des beurteilten Vorgangs‘, und der Code prüft ihn. Vorschlag: Annahme 2 wie in
   `KtnAG/Betrieb.lean` fassen (‚Für frühere Vorfälle geben die Funktionen `offen` oder `none`.‘).

## Klasse 3: Unvollständig oder zu weit

4. **`NOeAufzO.Betrieb.fernueberwachungRechtzeitig` prüft den Stichtag am falschen Datum.** `letzte.lt fassungAb` ergibt `offen`,
   auch wenn der beurteilte Tag weit nach dem 1. März 2017 liegt. Gegenbeispiel: letzte Überprüfung 1. Februar 2017, Tag
   1. Jänner 2027: `offen`, obwohl § 19 Abs 2 ATV ‚längstens nach fünf Jahren‘ eine neue verlangt. Vorschlag: `tag.lt fassungAb`
   ergibt `offen`; bei `letzte` vor `fassungAb` gilt `.nein`, wenn die fünf Jahre abgelaufen sind, sonst `offen`; Beispiel dazu.
5. **Kärnten und Tirol: die Subsidiarität des § 22 Abs 1 VStG fehlt.** ‚Soweit die Verwaltungsvorschriften nicht anderes bestimmen,
   ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte
   fallenden strafbaren Handlung bildet.‘ `hoechststrafeEuro` und `versuchStrafbar` beider Länder fragen das nicht, und die Köpfe
   nennen nur die früheren Klauseln der Landesgesetze; das liest sich, als gelte heute keine Subsidiarität. Vorschlag: in beiden
   Köpfen unter den Annahmen ‚Vorausgesetzt ist, dass die Tat nicht gerichtlich strafbar ist (§ 22 Abs 1 VStG)‘, oder eine Eingabe
   `gerichtlichStrafbar` wie bei `NOeAufzO.Betrieb.strafrahmen`.
6. **`TirAufzHG.Sicherheitspruefung.pruefpflichtig`: CE-Kennzeichen ohne ASV vor dem 7. Juli 2026.** § 6 Abs 1 TAHV knüpft an das
   Inverkehrbringen nach der ASV an (‚und daher insbesondere nicht mit einer CE-Kennzeichnung versehen‘), derselbe Wortlaut wie
   § 3 K-AV. Kärnten gibt für diesen Fall `offen`, Tirol `.nein`. Vorschlag: vor `krisenwarenAb` bei `ceKennzeichen && !nachAsv`
   `offen`.
7. **Ebenda, `pruefungRechtzeitig`: die Pflicht wird am Tag der Prüfung beurteilt, nicht an der Frist.** Ein Aufzug von 1960 mit
   Hinweis als krisenrelevante Ware, geprüft am 1. August 2026, ergibt `offen`, obwohl die Frist am 1. August 2016 ablief, als die
   Ausnahme noch nicht galt. Vorschlag: `pruefpflichtig` am Fristende (`baujahrTermin`/`umbauTermin`) auswerten oder die Lesart im
   Docstring nennen.
8. **`Fragen`, `noe_baujahr_1970`: eine Bedingung der Antwort fehlt in der Frage.** ‚Nicht umgebaut‘ steht nur in der Antwort; mit
   Umbau nach der ÖNORM ergibt das Modell `offen`. Auch gilt § 13 Abs 2 ATV nur für Personenaufzüge. Vorschlag: ‚Ein nicht
   umgebauter Personenaufzug von 1970 ohne CE-Kennzeichnung …‘.
9. **`tir_ohne_waerter`: ‚betrieben wird‘ fehlt.** § 12 Abs 3 lit e erfasst eine Anlage, die ohne Beauftragung ‚betrieben wird‘.
   Weder die Frage noch `Zustand.ohneBetreuung` nennen den Betrieb. Vorschlag: ‚Muss die Behörde den Betrieb eines Güteraufzugs
   untersagen, der ohne Wärter und ohne Betreuungsunternehmen läuft?‘ und den Docstring des Feldes ebenso fassen.

## Klasse 4: Prosa

10. `noe_befreiung`: § 17 Abs 2 ATV misst bis zum Eintreffen ‚beim Personenaufzug‘, nicht ‚bei den Eingeschlossenen‘.
11. `Fragen/Aufzugsbetrieb.lean` hat elf Fragen; PAKET.md nennt drei bis sechs.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Behoben: alle elf Fragen mit ‚**Frage:**‘ und ‚**Antwort:**‘ und Abschnittsüberschrift, in Alltagssprache. |
| 2 | Behoben: `pruefungRechtzeitig` hat die Eingabe `entsprichtAbschnittII`; vor dem 1. August 2015 `ja`, wenn die Prüfung dem II. Abschnitt entspricht, sonst `offen`; zwei Beispiele, Kopf berichtigt. |
| 3 | Behoben: Annahme 2 in beiden Köpfen wie in `KtnAG/Betrieb.lean`. |
| 4 | Behoben: der Stichtag gilt für den beurteilten Tag. Bei einer letzten Prüfung vor dem 1. März 2017 `nein` erst, wenn auch seit diesem Tag fünf Jahre vergangen sind (Übergang nicht gelesen), sonst `offen`. |
| 5 | Behoben: beide Köpfe nennen § 22 Abs 1 VStG als Voraussetzung. |
| 6 | Behoben: CE-Kennzeichen ohne Inverkehrbringen nach der ASV ist vor dem 7. Juli 2026 `offen`. |
| 7 | Behoben: die Erfassung wird beim Inkrafttreten der Verordnung beurteilt (im Docstring als Lesart), Beispiel dazu. |
| 8 | Behoben: die Frage nennt den nicht umgebauten Personenaufzug. |
| 9 | Behoben: Frage und Docstring des Feldes nennen den Betrieb. |
| 10 | Behoben: ‚beim Personenaufzug‘. |
| 11 | Nicht geändert: elf Fragen zu drei Ländern und zwei Modulen je Land, rund vier je Land. |
