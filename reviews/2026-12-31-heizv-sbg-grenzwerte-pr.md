# Review: Salzburger HeizV 2010, Emissionsgrenzwerte (§§ 17 bis 20a, 38, 39)

Geprüft gegen den RIS-Text (Gesamtfassung, frühere Fassung § 20 `LSB40011525`, § 18 `LSB40022771`); keine neue RIS-Abfrage, kein Build, kein
Mutationstest. **Einschränkung zum Verfahren:** Der Diff enthielt Modell und Fragen in einer Datei und wurde auf einmal gelesen; die Tabellen wurden
danach gegen den Text geprüft, aber nicht blind.

## Tabellen und Übergang: kein Fehler gefunden

* § 18: alle Zahlen, Brennstoffzeilen, Fußnoten (6 % bzw. 3 % O2; Rußzahl nicht für Ölbrennwertgeräte), Grenze „unter 100 kW“.
* § 20 heute: Spalten „< 0,25“ und „0,25 bis < 1“, Gaswerte, Ammoniak, 15 % O2. § 20 alt: „bis 0,25 / > 0,25 – 2,5 / > 2,5“, Erdgas „bis 2,5 / > 2,5“,
  Biogas „bis 0,25 / > 0,25“, Holzgas-CO 1 500 in beiden Spalten, 5 % O2, beide Befreiungen ohne Leistungsgrenze. § 20a Abs 2: richtig.
* Übergang: vor dem 1. 7. 2010 errichtet: unter 1 MW keine Grenzwerte, ab 1 MW § 20a. Nach dem 1. 7. 2010 errichtet und vor dem 20. 12. 2018 in Betrieb:
  Fassung 2015 (unter 1 MW dauernd, 1 bis unter 5 MW bis 31. 12. 2029, ab 5 MW bis 31. 12. 2024). Ab 20. 12. 2018 in Betrieb: §§ 20, 20a.
  Für Feuerungsanlagen gibt es keine Übergangsregel zu den Werten. Das Modell stimmt, außer F2.
* PRUEFBLATT: §§ 13, 16 und 30 bis 37 nachgelesen, „no effect“ trifft zu (§ 13 Z 1 Satz 2 und § 30 Abs 3 setzen keine eigenen Werte).

## Klasse 1 (verdrehte Ungleichung, Rundung)

Keine.

## Klasse 2 (sachlicher Widerspruch)

**F1. `site/beitraege/befunde/HeizV-Sbg-Grenzwerte.md` ist kaputt.** Die Datei besteht nur aus der Überschrift „## Neu, noch nicht eingeordnet“ und einer
Zeile `   ]`. Der Befundtext fehlt, die Webseite würde eine Klammer zeigen. Reparatur: den Listenpunkt einsetzen. Dabei den Satz aus
`uebergabe.json` nicht unverändert nehmen: Er sagt „zwischen Juli 2010 und dem 20. Dezember 2018 in Betrieb“; § 39 Abs 4 verlangt **errichtet** nach dem
1. 7. 2010 **und** in Betrieb vor dem 20. 12. 2018.

## Klasse 3 (überzogen oder unvollständig)

**F2. `bhkwRegel` sagt `offen`, wo beide Lesarten dasselbe ergeben.** Errichtet am 1. 7. 2010, in Betrieb vor dem 20. 12. 2018: ab 5 MW seit 1. 1. 2025
(und 1 bis unter 5 MW ab 2030) führen „gehört zu § 39 Abs 4“ und „gehört nicht dazu“ beide zu § 20a. Gegenbeispiel:
`bhkwRegel ⟨2027,1,1⟩ ⟨2010,7,1⟩ ⟨2010,9,1⟩ 6000000` ergibt `.offen`, richtig ist `.p20a`. Reparatur: in diesem Fall offen nur, wenn § 39 Abs 4 am
Stichtag noch zur Fassung 2015 führen würde; dazu ein Satz.

**F3. `frage_russzahl_brennwert`:** Die Frage nennt keine Leistung, die Antwort „Nein“ gilt aber nur unter 100 kW. Ab 100 kW ergibt das Modell selbst
`.anlage2`. In die Frage „(20 kW)“ aufnehmen.

**F4. Befund „Ältere große Werke haben keine Übergangsfrist“:** „ein jüngeres bis 5 MW erst ab 2030“ lässt die Bedingung „in Betrieb vor dem
20. 12. 2018“ weg (später in Betrieb genommene fallen sofort unter § 20a) und meint „1 bis unter 5 MW“.

## Klasse 4 (kleinere Unschärfen)

* `bhkwRegel`, Docstring: „… (§ 38 Abs 4 nennt „vor“, § 39 Abs 4 „nach“ diesem Tag), Die Gegenlesart“: Komma statt Punkt.
* `regel_grenzen`: die 5-MW-Grenze ist nicht von unten geprüft; Vorschlag `⟨2027,1,1⟩ … 4999999 = .fassung2015`.
* `mitInsel`: bei `anschlussUnverhaeltnismaessig = .offen` wird auch ein Feld ohne Wert (`.keinWert`) zu `.offen`, obwohl beide Ausgänge gleich sind.
* § 26a Abs 3 (über 10 MW, kontinuierliche Messung: eingehalten nach Anlage 3 FAV 2019) fehlt im Docstring von `eingehalten`, der nur §§ 25 Abs 3 und
  26 Abs 3 nennt; ein einzelner Wert über der Grenze ist dort nicht ohne Weiteres ein `.nein`. Unter „Nicht modelliert“ nennen.
* `frage_pellets_co` und `frage_gas_abgasverlust`: Beim CO fehlt der Bezugssauerstoff (6 %) in Frage oder Antwort.
* `frage_heizungsalzburggrenzwerte_drei_jahre`: `musterMangel` setzt eine Emissionsüberschreitung von höchstens 100 % voraus, die Frage sagt das nicht.
* § 39 gilt in der zitierten Fassung seit 25. 3. 2022, `bhkwRegel` antwortet ab 1. 6. 2020; die Vorfassung ist nicht gelesen.

## Erledigung

| Fund | Was geschah |
|---|---|
| F1 | Befunddatei repariert, Satz nach § 39 Abs 4 berichtigt („nach dem 1. Juli 2010 errichtet und vor dem 20. Dezember 2018 in Betrieb“). |
| F2 | `bhkwRegel` antwortet am Errichtungstag 1. Juli 2010 `p20a`, wenn beide Lesarten dorthin führen; Beispiel in `regel_grenzen`. |
| F3 | Die Frage nennt die Leistung (20 kW). |
| F4 | Befund „Ältere große Werke“ nennt die Bedingungen der jüngeren Werke und „1 bis unter 5 MW“. |
| Klasse 4 | Docstring-Zeichensetzung, Beispiel unter 5 MW, `mitInsel` ohne Wert, § 26a Abs 3 unter „Nicht modelliert“, Bezugssauerstoff (Pellets) und Annahme in der Drei-Jahre-Frage ergänzt. § 39 Abs 4 lautet zum 1. Jänner 2021 und 24. März 2022 wie heute (im Kopf vermerkt). |
