import AustrianLawLean.VwGG.Eingabengebuehr

/-!
# Praxisfall 13: Eingabengebühr bei einem gemeinsamen Fristsetzungsantrag: nur einmal zu entrichten und nur einmal zu ersetzen

Der VwGH stellt ein Fristsetzungsverfahren ein, weil das Verwaltungsgericht die Entscheidung nachgeholt hat, und spricht den antragstellenden Parteien insgesamt 893,20 Euro zu. Das Modell der Eingabengebühr nach § 24a VwGG rechnet den Gebührenteil auf den Euro: 340 Euro, einmal, weil nur ein gemeinsamer Antrag vorlag. Der Betrag setzt sich aus dem halbierten Schriftsatzaufwand (553,20 Euro) und der Gebühr zusammen; die Aufteilung steht nicht im Spruch, sie ist abgeleitet.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VwGH Fr 2025/18/0011, 21. 10. 2025 (Beschluss im Fristsetzungsverfahren; miterledigt Fr 2025/18/0012)
* **ECLI:** ECLI:AT:VWGH:2025:FR2025180011.F00
* **RIS-Dokumentnummer:** JWT_2025180011_20251021F00
* **Angewandter Rechtssatz:** Fr 2025/18/0011, RS 1 (`ECLI:AT:VWGH:2025:FR2025180011.F01`). Wortlaut: „Liegt nur ein (gemeinsamer) Fristsetzungsantrag vor, war die Gebühr nach § 24a VwGG nur einmal zu entrichten und daher auch nur einmal zuzuerkennen (vgl. in diesem Sinn VwGH 21.11.2023, Fr 2023/18/0021 bis 0025).“
* **Gefestigtheit:** Die Aussage hat denselben Inhalt wie die in der Entscheidung genannten Erkenntnisse vom 21. 11. 2023 (Fr 2023/18/0021 bis 0025) und entspricht der Zählung, die der VwGH in Fr 2025/15/0001 (7. 10. 2025) auf die Eingabengebühr anwendet (Ersatz „im tatsächlich entrichteten Ausmaß (einfach)“). Eine abweichende Entscheidung ist im RIS nicht zu finden.
* **Tragende Stelle (RIS-Volltext, Randzahl 3):** „Zudem war – da nur ein (gemeinsamer) Fristsetzungsantrag vorliegt – die Gebühr nach § 24a VwGG nur einmal zu entrichten und daher auch nur einmal zuzuerkennen“. Spruch: „Der Bund hat den antragstellenden Parteien Aufwendungen in der Höhe von insgesamt € 893,20 binnen zwei Wochen bei sonstiger Exekution zu ersetzen.“

## Sachverhalt

Im Familienverfahren hatten mehrere Parteien gemeinsam einen Fristsetzungsantrag gestellt, weil das Bundesverwaltungsgericht nicht rechtzeitig entschieden hatte. Das Bundesverwaltungsgericht holte die Entscheidung am 8. Oktober 2025 innerhalb der vom Verwaltungsgerichtshof gesetzten dreimonatigen Frist nach (Randzahl 1). Der VwGH stellte das Verfahren nach § 38 Abs 4 letzter Satz VwGG ein (Randzahl 2) und sprach den Aufwandersatz zu (Randzahl 3). Der Tag der Überreichung des Antrags steht nicht in der Entscheidung.

## Wertungen des Gerichts

* Bei Nachholung der versäumten Entscheidung ist der Pauschalbetrag für den Schriftsatzaufwand um die Hälfte niedriger (Randzahl 3, mit Verweis auf Fr 2025/18/0007). Die VwGH-Aufwandersatzverordnung 2014 nennt für diesen Fall 553,20 Euro (§ 1 Z 1 lit a: „In Fällen eines Fristsetzungsantrages, sofern die Voraussetzungen nach § 56 Abs. 1 zweiter Satz VwGG zutreffen, jedoch nur 553,20 Euro“).
* Die Gebühr nach § 24a VwGG ist bei einem gemeinsamen Antrag einmal zu entrichten und einmal zuzuerkennen (Randzahl 3). Im Modell: `gesamtgebuehr 1`.

## Ergebnis

Spruch: Verfahren eingestellt; 893,20 Euro Aufwandersatz. Modell: Die Eingabengebühr für einen Antrag nach dem 30. Juni 2025 beträgt 340 Euro (`gesamtgebuehr 1 d = 340`); mit dem Schriftsatzaufwand von 553,20 Euro ergeben sich 893,20 Euro, genau die Summe im Spruch. Die Aufteilung ist aus dem Betrag abgeleitet, nicht in der Entscheidung ausgewiesen; sie passt, weil 893,20 − 553,20 = 340 und 340 Euro der Satz seit 1. Juli 2025 ist. Wäre die Gebühr je beteiligter Partei zugesprochen worden, ergäbe sich bei zwei Parteien ein höherer Betrag (Gegenstück, `gegenstueck_zweimal`).

Gegenprobe: In Fr 2025/15/0001 (7. 10. 2025) erhält ein Antragsteller mit acht Fristsetzungsanträgen 4.665,60 Euro. Das ist 8 × 553,20 Euro + 240 Euro; die 240 Euro sind abgeleitet (Satz bis 30. Juni 2025, einfach nach „(einfach)“ in Randzahl 3); die Entscheidung nennt sie nicht (`gegenprobe_acht_antraege`).

## Verwendete Module

* `AustrianLawLean.VwGG.Eingabengebuehr`: `gesamtgebuehr`, `satz`

## Nicht nachgerechnet

* Die Höhe des Schriftsatzaufwands nach der VwGH-Aufwandersatzverordnung 2014 (553,20 Euro ist hier eine Konstante aus dem RIS-Text), die Kostenentscheidung nach §§ 47 ff VwGG, die Halbierung nach § 56 Abs 1 zweiter Satz VwGG.
* Die Frage, ob die Gebühr tatsächlich entrichtet wurde (Voraussetzung des Ersatzes, Fr 2025/15/0001), und der Tag der Überreichung des Antrags (Annahme: nach dem 30. Juni 2025).
* Die Zählung bei trennbaren Absprüchen (Fr 2024/02/0009), die das Modell nur als Anzahl der Einheiten abbildet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.EingabengebuehrFristsetzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.VwGG.Eingabengebuehr

/-- Der halbierte Pauschalbetrag für den Schriftsatzaufwand bei Fristsetzungsanträgen nach der VwGH-Aufwandersatzverordnung 2014 in Cent: 553,20 Euro. -/
def schriftsatzaufwandCent : Nat := 55320

/-- Der Tag der Überreichung: Annahme, nach dem 30. Juni 2025 (nicht in der Entscheidung). -/
def tag : Datum := ⟨2025, 7, 15⟩

/-- **Frage:** Ein gemeinsamer Fristsetzungsantrag mehrerer Parteien, das Verfahren wird eingestellt. Setzt sich der zugesprochene Betrag von 893,20 Euro aus 553,20 Euro Schriftsatzaufwand und einer einmaligen Gebühr von 340 Euro zusammen? **Antwort:** Ja, das Modell kommt mit einer Gebühreneinheit auf 340 Euro und mit dem Schriftsatzaufwand auf 89.320 Cent (so der Spruch in Fr 2025/18/0011; die Aufteilung ist abgeleitet). -/
theorem betrag_wie_entschieden :
    gesamtgebuehr 1 tag = 340 ∧ schriftsatzaufwandCent + 100 * gesamtgebuehr 1 tag = 89320 := by
  decide

/-- **Frage:** Was käme heraus, wenn die Gebühr für zwei antragstellende Parteien je gesondert zuerkannt würde? **Antwort:** Nein, das wäre nicht die entschiedene Rechnung: Zwei Einheiten ergäben 680 Euro und 123.320 Cent, also mehr als im Spruch; der VwGH verneint das ausdrücklich (nur einmal zu entrichten und zuzuerkennen). -/
theorem gegenstueck_zweimal :
    gesamtgebuehr 2 tag = 680 ∧ schriftsatzaufwandCent + 100 * gesamtgebuehr 2 tag = 123320 := by
  decide

/-- **Frage:** Passt die Gegenprobe Fr 2025/15/0001 (acht Fristsetzungsanträge, 4.665,60 Euro)? **Antwort:** Ja, wenn die einfache Gebühr 240 Euro beträgt (Überreichung bis 30. Juni 2025): 8 × 553,20 Euro + 240 Euro = 4.665,60 Euro. Die 240 Euro sind abgeleitet. -/
theorem gegenprobe_acht_antraege :
    gesamtgebuehr 1 ⟨2025, 6, 1⟩ = 240 ∧ 8 * schriftsatzaufwandCent + 100 * gesamtgebuehr 1 ⟨2025, 6, 1⟩ = 466560 := by
  decide

end AustrianLawLean.Praxisfaelle.EingabengebuehrFristsetzung
