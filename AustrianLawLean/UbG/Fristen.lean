import AustrianLawLean.BAO.Fristen

/-!
# Unterbringung und Heimaufenthalt: Fristrechnung im gerichtlichen Verfahren (§§ 125, 126 ZPO sinngemäß)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Zivilprozessordnung (ZPO) § 125
(`NOR12020258`) und § 126 (`NOR40138482`). Eine Abfrage mit `--datum 2030-01-01` liefert für die Paragraphen
dieses Pakets dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Das Unterbringungsgesetz und das Heimaufenthaltsgesetz nennen viele Fristen („binnen vier Tagen“, „14 Tagen ab
Zustellung“, „drei Monate ab Beginn“), aber keine Berechnung. Dieses Hilfsmodul legt die Berechnung fest, die alle
Module von AP 135 (`UbG.Voraussetzungen`, `UbG.Aufnahme`, `UbG.Kontrolle`, `UbG.Fortdauer`, `UbG.Entlassung`,
`UbG.Beschraenkung`, `HeimAufG.Freiheitsbeschraenkung`, `HeimAufG.Gericht`) benutzen.

Zitate:
* **§ 125 Abs 1 ZPO:** „Bei Berechnung einer Frist, welche nach Tagen bestimmt ist, wird der Tag nicht
  mitgerechnet, in welchen der Zeitpunkt oder die Ereignung fällt, nach der sich der Anfang der Frist richten
  soll.“
* **§ 125 Abs 2 ZPO:** „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit dem Ablaufe desjenigen
  Tages der letzten Woche oder des letzten Monates, welcher durch seine Benennung oder Zahl dem Tage
  entspricht, an welchem die Frist begonnen hat. Fehlt dieser Tag in dem letzten Monate, so endet die Frist
  mit Ablauf des letzten Tages dieses Monates.“
* **§ 126 Abs 1 ZPO:** „Der Beginn und Lauf von gesetzlichen und richterlichen Fristen werden durch Samstage,
  Sonntage, Feiertage oder den Karfreitag nicht behindert.“
* **§ 126 Abs 2 ZPO:** „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist
  der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ZPO §125" --gericht Justiz --text` (die ersten zehn Rechtssätze; keiner davon betrifft die
Fristrechnung nach dem Unterbringungsgesetz oder dem Heimaufenthaltsgesetz). Eine Rechtsprechungsstelle zur Frage, ob
die Fristregeln der ZPO im Außerstreitverfahren des UbG und des HeimAufG gelten, wurde nicht gefunden.

## Annahmen (Lesart)

* Das Außerstreitgesetz regelt die Fristberechnung nicht ausdrücklich (§ 21 AußStrG verweist nur für die Wiedereinsetzung
  auf die ZPO). Das Modell wendet die §§ 125 und 126 ZPO sinngemäß an: Der Tag des Ereignisses wird nicht mitgerechnet, und fällt
  das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, ist der nächste andere Tag der letzte Tag. Das ist eine Lesart,
  keine entschiedene Rechtsfrage (Issue-Kandidat). Anders als das AVG kennt die ZPO den 24. Dezember nicht als freien Tag;
  `kalenderFrist` führt ihn deshalb nicht.
* Die Verschiebung wird auch auf Fristen des Gerichts („binnen vier Tagen“) angewendet; der Wortlaut des § 126 ZPO spricht von „gesetzlichen und
  richterlichen Fristen“. Ohne Verschiebung ist der rechnerische Endtag das Ende (`rohEnde`); `fristende_nie_frueher` zeigt, dass die Verschiebung nie kürzt.
* Welche Tage Feiertage sind, liefert der Kalender (Beispielkalender für 2026 und 2027, aus dem Beispielkalender des AVG gebildet, nicht aus dem
  Feiertagsruhegesetz geprüft).
* „Werktag“ in § 10 Abs 3 UbG: Der Wortlaut sagt, dass der Samstag nicht als Werktag gilt. Das Modell nimmt Montag bis Freitag ohne gesetzliche Feiertage
  (`kalenderWerktag`); Karfreitag gilt als Werktag, denn er ist kein gesetzlicher Feiertag.

## Nicht modelliert

* Stunden und Uhrzeiten, Postlauf (die Übergabe an einen Zustelldienst), Wiedereinsetzung, Verlängerung richterlicher Fristen, Feiertage außerhalb der Jahre 2026
  und 2027.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UbG.Fristen

open AustrianLawLean.AVG.Fristen

/-- Beispielkalender nach § 126 ZPO für die Jahre 2026 und 2027: Samstag und Sonntag sowie die gesetzlichen Feiertage und der
    Karfreitag, aber ohne den 24. Dezember (den kennt das AVG, nicht die ZPO). Gebildet aus `AVG.Fristen.kalender2026` durch Streichen der
    beiden 24. Dezember. -/
def kalenderFrist : Kalender where
  freieTage := kalender2026.freieTage.filter fun t => t != tagNr 2026 12 24 && t != tagNr 2027 12 24
  keineFeiertage := [tagNr 2026 4 3, tagNr 2027 3 26]

/-- Kalender für „Werktag“ im Sinn des § 10 Abs 3 UbG: Montag bis Freitag ohne gesetzliche Feiertage. Der Karfreitag und der 24. Dezember sind
    keine gesetzlichen Feiertage und bleiben Werktage. -/
def kalenderWerktag : Kalender where
  freieTage := kalender2026.freieTage.filter fun t => !kalender2026.keineFeiertage.contains t
  keineFeiertage := []

/-- § 125 Abs 1 ZPO: Der rechnerische Endtag einer nach `n` Tagen bestimmten Frist, wenn das Ereignis am Tag `ereignis` liegt (der Ereignistag zählt nicht
    mit): `ereignis + n`. Ohne Verschiebung nach § 126 Abs 2 ZPO. -/
def rohEnde (ereignis : Tag) (n : Nat) : Tag := ereignis + n

/-- Das Ende einer nach `n` Tagen bestimmten Frist (§ 125 Abs 1, § 126 Abs 2 ZPO): der rechnerische Endtag, bei einem freien Tag der nächste andere Tag. -/
def fristendeTage (ereignis : Tag) (n : Nat) : Tag :=
  fristEndeTage kalenderFrist ereignis n

/-- Das Ende einer nach `n` Wochen bestimmten Frist (§ 125 Abs 2, § 126 Abs 2 ZPO): derselbe Wochentag `n` Wochen später, bei einem freien Tag der nächste andere Tag. -/
def fristendeWochen (beginn : Tag) (n : Nat) : Tag :=
  fristEndeWochen kalenderFrist beginn n

/-- Das Ende einer nach `n` Monaten bestimmten Frist (§ 125 Abs 2, § 126 Abs 2 ZPO): derselbe Tag im Zielmonat (fehlt er, der letzte Tag des Monats),
    bei einem freien Tag der nächste andere Tag. -/
def fristendeMonate (beginn : Datum) (n : Nat) : Tag :=
  fristEndeMonate kalenderFrist beginn n

/-- Der nächste Werktag (Montag bis Freitag, ohne gesetzliche Feiertage) nach dem Tag `t`: Hilfsrechnung für „den auf das Verlangen folgenden Werktag“
    (§ 10 Abs 3 UbG) und für Eingänge nach Ende der Amtsstunden (siehe `UbG.Kontrolle`). -/
def naechsterWerktag (t : Tag) : Tag :=
  verschiebe kalenderWerktag maxVerschiebung (t + 1)

/-- Das Verschieben macht keine Frist kürzer: das Fristende liegt nie vor dem rechnerischen Endtag (Nichtverkürzung durch § 126 Abs 2 ZPO). -/
theorem fristende_nie_frueher (ereignis n : Nat) : rohEnde ereignis n ≤ fristendeTage ereignis n :=
  verschiebe_nie_frueher kalenderFrist maxVerschiebung _

/-- Eine längere Frist endet nie früher: Beginnen zwei Fristen am selben Tag, so endet die mit mehr Tagen nicht vor der mit weniger (das Verschieben ist
    monoton, `BAO.Fristen.verschiebe_mono`). -/
theorem fristende_tage_mono (ereignis : Nat) {m n : Nat} (h : m ≤ n) :
    fristendeTage ereignis m ≤ fristendeTage ereignis n :=
  BAO.Fristen.verschiebe_mono kalenderFrist maxVerschiebung _ _ (by omega)

/-- Der nächste Werktag liegt nach dem Ausgangstag. -/
theorem naechsterWerktag_gt (t : Nat) : t < naechsterWerktag t :=
  Nat.lt_of_lt_of_le (Nat.lt_succ_self t) (verschiebe_nie_frueher kalenderWerktag maxVerschiebung (t + 1))

/-- Beispiele (Kalender 2026 und 2027): 1. 1. 2027 ist ein Freitag und Feiertag. Ereignis Dienstag 12. Jänner 2027, vier Tage: Samstag 16. Jänner, also
    Montag 18. Jänner (Montag 11. Jänner: Freitag 15. Jänner). Ereignis Donnerstag 14. Jänner, 14 Tage: Donnerstag 28. Jänner. Der nächste Werktag nach Freitag 1. Jänner 2027 ist Montag 4. Jänner,
    nach Mittwoch 6. Jänner (Heilige Drei Könige) Donnerstag 7. Jänner. Der 24. Dezember 2026 (Donnerstag) ist kein Feiertag nach der ZPO. -/
theorem fristende_beispiele :
    fristendeTage (tagNr 2027 1 12) 4 = tagNr 2027 1 18 ∧
    rohEnde (tagNr 2027 1 12) 4 = tagNr 2027 1 16 ∧
    fristendeTage (tagNr 2027 1 11) 4 = tagNr 2027 1 15 ∧
    fristendeTage (tagNr 2027 1 14) 14 = tagNr 2027 1 28 ∧
    naechsterWerktag (tagNr 2027 1 1) = tagNr 2027 1 4 ∧
    naechsterWerktag (tagNr 2027 1 5) = tagNr 2027 1 7 ∧
    fristendeTage (tagNr 2026 12 21) 3 = tagNr 2026 12 24 := by
  decide

end AustrianLawLean.UbG.Fristen
