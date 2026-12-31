# Review (vor dem PR): Oö. LVBG §§ 9a, 25b, 40, 43, 49, 72a bis 72c

Semantische Gegenprüfung vom 29. 12. 2026. Zuerst wurden die Fragen und Grenzfälle aus dem gespeicherten Wortlaut beantwortet,
danach wurde mit `OoeLVBG/Geschenke.lean`, `Freijahr.lean`, `Urlaubsvorgriff.lean`, `KarenzurlaubPflege.lean`, `Praktikum.lean`
und `Fragen/LandesdienstOoeKarenzPraktikum.lean` verglichen. Zusätzlich gelesen: §§ 4, 29, 49a, 50, 51, 53, 55, 70, 73a, aus
der gespeicherten Gesamtfassung § 15 Abs 3, § 21 Abs 2 und §§ 82, 83, 86 bis 88; die Schlussbestimmungen §§ 75 bis 88 nach
Verweisen auf die modellierten Bestimmungen durchsucht (keine). Rechtssätze zu ‚Oö. LVBG §49‘ (VwGH) und ‚LVBG OÖ 1994‘
(Justiz, VwGH): 0 Treffer. Kein Build. Keine Rechtsauskunft.

**Antworten:** Die zehn Antworten der Fragen stimmen mit der eigenen Lösung überein. Schwellen und Fristen (3/72 und 1/12 Monate,
ein Drittel, Stufe 3, 40. Geburtstag, zwei Monate, zwei Wochen, 9 Monate, 74 %, 20 Tage, zehn Arbeitstage, die sechs Fälle des
§ 40 Abs 2, der Katalog des § 72a Abs 3 für die bestehenden Paragraphen) stimmen mit dem Wortlaut überein.

## Klasse 1 (falsches Rechtsergebnis)

Kein Fund.

## Klasse 2 (Widerspruch zwischen Text und Modell)

Kein Fund.

## Klasse 3 (überzogene Behauptung)

**3.1 `OoeLVBG/Freijahr.lean`, `nie_bewilligt`: der Satz sagt nichts über das Modell.** `Ermessen` hat nur die Konstruktoren
`ausgeschlossen` und `imErmessen`; „`none` oder `some .imErmessen` oder `some (.ausgeschlossen g)`“ gilt deshalb für jeden Wert
des Typs `Option Ermessen`, also auch für jede falsche `gewaehrbar`. Docstring und Befund („Auch bei allen Voraussetzungen liegt
die Freistellung im Ermessen“) sind damit nicht belegt, der Satz steht auch in der Modultabelle. Vorschlag: unter den
Voraussetzungen als Hypothesen (unbefristet, Grenzen eingehalten, Drittel, `dienstlicheGruende = .nein`, Stichtag ab 2015)
`gewaehrbar t a = some .imErmessen` beweisen; dass es keine Bewilligung gibt, folgt schon aus dem Typ.

**3.2 `OoeLVBG/Praktikum.lean`, `krank_hoechstens_zwanzig`: „frühere Tage eingerechnet“ ist nicht bewiesen.** Docstring und
Befund sagen „Fortsetzungserkrankungen mitgerechnet“, bewiesen ist nur `m ≤ 20`. Ein Modell, das `vorher` ignoriert
(`some (min kalenderTage 20)`), erfüllt den Satz. Vorschlag: `m ≤ 20 - vorher` (gilt in allen Zweigen).

**3.3 `OoeLVBG/Geschenke.lean`, `fordern_nur_abs2_oder_7` und `an_das_land`: „nie“ und „nur“ ohne Allsatz.** Der Befund „Fordern
ist nie durch Abs 4 oder 6 gedeckt“ ruht auf zwei Beispielen; „nur bei allen sechs Merkmalen“ auf einem Fall mit fehlender Z 5
(und gilt so nicht allgemein, denn Abs 2 trägt auch ohne Abs 7). Vorschlag: für jedes `z` mit
`handlung = .fordernOderVerschaffen`, `amtsbezug = .ja`, `aufmerksamkeit z = .nein` und `auftragErfuellt z.dienstauftrag = .nein`
gilt `verboten z = .ja`; für Abs 7 analog zu `veranstaltung_alle_vier`: fehlt ein Merkmal fest, ist `auftragErfuellt` `.nein`.

## Klasse 4 (Text, kleinere Unschärfen)

**4.1 `Freijahr.lean`, Docstring von `drittel`:** „bei 48 Monaten ab dem 16. Monat“. `antrittNachMonaten` zählt abgelaufene Monate;
zulässig ist der Antritt nach 16 Monaten, also ab dem 17. Monat.

**4.2 `Freijahr.lean`, `hemmung_verlaengert`:** entfaltet nur `rahmenEnde r h = r + h` und steht trotzdem als Befund und in der
Modultabelle.

**4.3 `Urlaubsvorgriff.mehrauslagen` und `Praktikum.krankTage`: „unbekannt“, obwohl das Ergebnis feststeht.** `mehrauslagen` mit
`unzumutbar = .offen`, eigene 100, Angehörige 50, Reisegebühren 1 000 gibt `none`; beide Antworten der offenen Frage ergeben 0.
Ebenso `krankTage` mit `vorsatzOderGrob = .offen` und `kalenderTage = 0`.

**4.4 `Geschenke.meldepflichtig` und `uebertragbar`** nehmen keinen Stichtag und wenden die Fassung vom 1. 10. 2024 auch auf
frühere Vorgänge an; § 9a Abs 3 in der Fassung 2015 (`LOO40015965`) regelt die Meldung anders (Vorgesetzte, Untersagung binnen
eines Monats, Rückgabe). Der Abschnitt ‚Geltungsbeginn‘ nennt nur `bewerten`.


## Erledigung

| Fund | Was geschah |
|---|---|
| 3.1 | `nie_bewilligt` durch `alle_voraussetzungen_nur_ermessen` ersetzt. |
| 3.2 | `krank_hoechstens_zwanzig` beweist `m ≤ 20 - vorher`. |
| 3.3 | Allsatz `fordern_allgemein` ergänzt; die übrigen Docstrings als Beispiele gekennzeichnet. |
| 4.1 | Docstring berichtigt. |
| 4.2 | Aus Befunden und Modultabelle genommen. |
| 4.3 | `mehrauslagen` und `krankTage` geben 0, wo 0 feststeht. |
| 4.4 | Docstring nennt die Fassung für `meldepflichtig` und `uebertragbar`. |
