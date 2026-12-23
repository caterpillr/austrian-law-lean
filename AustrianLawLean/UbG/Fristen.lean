import AustrianLawLean.BAO.Fristen
import AustrianLawLean.AussStrG.Fristen

/-!
# Unterbringung und Heimaufenthalt: Fristrechnung im gerichtlichen Verfahren (§§ 125, 126 ZPO sinngemäß)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Zivilprozessordnung (ZPO) § 125
(`NOR12020258`) und § 126 (`NOR40138482`), Außerstreitgesetz (AußStrG) § 23 (`NOR40124990`), Unterbringungsgesetz § 12
(`NOR40245850`), Heimaufenthaltsgesetz § 11 (`NOR40192839`). Eine Abfrage mit `--datum 2030-01-01` liefert für die Paragraphen
dieses Pakets dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Das Unterbringungsgesetz und das Heimaufenthaltsgesetz nennen viele Fristen („binnen vier Tagen“, „14 Tagen ab
Zustellung“, „drei Monate ab Beginn“), aber keine Berechnung. Sie erklären das Außerstreitgesetz für anwendbar (§ 12 Abs 2
UbG, § 11 Abs 3 HeimAufG), und dieses ordnet für Fristen die Zivilprozessordnung an (§ 23 Abs 1 AußStrG). Dieses Hilfsmodul rechnet
mit der Fristberechnung des § 23 AußStrG (`AussStrG.Fristen`) und legt danach die Fristen fest, die alle Module von AP 135 (`UbG.Voraussetzungen`, `UbG.Aufnahme`, `UbG.Kontrolle`, `UbG.Fortdauer`,
`UbG.Entlassung`, `UbG.Beschraenkung`, `HeimAufG.Freiheitsbeschraenkung`, `HeimAufG.Gericht`) benutzen.

Zitate:
* **§ 12 Abs 2 UbG:** „Das Gericht entscheidet im Verfahren außer Streitsachen. Soweit im Folgenden nichts anderes bestimmt wird, sind auf das
  Verfahren die allgemeinen Bestimmungen des Außerstreitgesetzes, BGBl. I Nr. 111/2003, anzuwenden.“ Gleich **§ 11 Abs 3 Satz 1 HeimAufG:** „Soweit im
  Folgenden nichts anderes bestimmt wird, sind auf das Verfahren die allgemeinen Bestimmungen des Außerstreitgesetzes anzuwenden.“
* **§ 23 Abs 1 AußStrG:** „Die Bestimmungen der Zivilprozessordnung über die Fristen, ausgenommen § 222 ZPO , sind sinngemäß anzuwenden.“ **Abs 2:**
  „Die Fristen für die Einbringung und Beantwortung eines Rechtsmittels und die Anbringung eines Abänderungsantrags sind Notfristen.“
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
Fristrechnung nach dem Unterbringungsgesetz oder dem Heimaufenthaltsgesetz). Eine Rechtsprechungsstelle zur Frage, wie die
Fristregeln der ZPO im Außerstreitverfahren des UbG und des HeimAufG im Einzelnen angewendet werden („sinngemäß“), wurde nicht gefunden.

## Annahmen (Lesart)

* Dass die Fristen der ZPO gelten, ordnet das Gesetz an: Das UbG und das HeimAufG erklären das AußStrG für anwendbar, und § 23 Abs 1 AußStrG
  erklärt die Bestimmungen der ZPO über die Fristen (ausgenommen § 222 ZPO, die Hemmung der Notfristen im Rekursverfahren vom 15. Juli bis 17. August und vom 24. Dezember bis 6. Jänner) für sinngemäß anwendbar. Das Modell wendet
  die §§ 125 und 126 ZPO an: Der Tag des Ereignisses wird nicht mitgerechnet, und fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, ist der
  nächste andere Tag der letzte Tag. Lesart bleibt nur das „sinngemäß“ im Einzelnen (etwa für Fristen des Gerichts, siehe unten, und für Höchstdauern, die keine
  Fristen für eine Handlung sind). Anders als das AVG kennt die ZPO den 24. Dezember nicht als freien Tag (`AussStrG.Fristen`, `Regel.zpo126`). Eine Hemmung
  in diesen Zeiten gibt es nach § 23 Abs 1 AußStrG nicht (§ 222 ZPO ist ausgenommen), das Modell hemmt nichts.
* Die Verschiebung wird auch auf Fristen des Gerichts („binnen vier Tagen“) angewendet; der Wortlaut des § 126 ZPO spricht von „gesetzlichen und
  richterlichen Fristen“. Ohne Verschiebung ist der rechnerische Endtag das Ende (`rohEnde`); `fristende_nie_frueher` zeigt, dass die Verschiebung nie kürzt.
* Die Feiertage liefert `Grundlagen.Fristende.argKalender` (§ 7 Abs 2 ARG) für jedes Jahr.
* „Werktag“ in § 10 Abs 3 UbG: Der Wortlaut sagt, dass der Samstag nicht als Werktag gilt. Das Modell nimmt Montag bis Freitag ohne gesetzliche Feiertage
  (`keinWerktag`); Karfreitag gilt als Werktag, denn er ist kein gesetzlicher Feiertag.

## Nicht modelliert

* Stunden und Uhrzeiten, Postlauf (die Übergabe an einen Zustelldienst), Wiedereinsetzung, Verlängerung richterlicher Fristen. Die Feiertage kommen für jedes Jahr aus
  dem ARG; frühere Änderungen des Feiertagskatalogs sind nicht berücksichtigt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fristrechnung nach ZPO §§ 125, 126, sinngemäß angeordnet durch § 23 AußStrG, und nächster Werktag, für UbG und HeimAufG | `fristende_nie_frueher`, `fristende_tage_mono`, `naechsterWerktag_gt`, `fristende_beispiele`

namespace AustrianLawLean.UbG.Fristen

open AustrianLawLean.AVG.Fristen

/-- Ist der Tag kein „Werktag“ im Sinn des § 10 Abs 3 UbG? Samstag, Sonntag oder gesetzlicher Feiertag (§ 7 Abs 2 ARG, jedes Jahr). Der Karfreitag und der 24. Dezember
    sind keine gesetzlichen Feiertage und bleiben Werktage. -/
def keinWerktag (t : Tag) : Bool := decide (5 ≤ wtNr t) || ARG.Feiertage.istFeiertag (Grundlagen.Datum.ofTag t)

/-- § 125 Abs 1 ZPO: Der rechnerische Endtag einer nach `n` Tagen bestimmten Frist, wenn das Ereignis am Tag `ereignis` liegt (der Ereignistag zählt nicht
    mit): `ereignis + n`. Ohne Verschiebung nach § 126 Abs 2 ZPO. -/
def rohEnde (ereignis : Tag) (n : Nat) : Tag := ereignis + n

/-- Das Ende einer nach `n` Tagen bestimmten Frist: die Fristberechnung des § 23 AußStrG (`AussStrG.Fristen.tagesfrist23`) mit den Feiertagen jedes Jahres (`Grundlagen.Fristende.argKalender`). -/
def fristendeTage (ereignis : Tag) (n : Nat) : Tag :=
  AussStrG.Fristen.tagesfrist23 (Grundlagen.Fristende.argKalender) ereignis n

/-- Das Ende einer nach `n` Wochen bestimmten Frist (`AussStrG.Fristen.wochenfrist23`): derselbe Wochentag `n` Wochen später, bei einem freien Tag der nächste andere Tag. -/
def fristendeWochen (beginn : Tag) (n : Nat) : Tag :=
  AussStrG.Fristen.wochenfrist23 (Grundlagen.Fristende.argKalender) beginn n

/-- Das Ende einer nach `n` Monaten bestimmten Frist (`AussStrG.Fristen.monatsfrist23`): derselbe Tag im Zielmonat (fehlt er, der letzte Tag des Monats),
    bei einem freien Tag der nächste andere Tag. -/
def fristendeMonate (beginn : Datum) (n : Nat) : Tag :=
  AussStrG.Fristen.monatsfrist23 (Grundlagen.Fristende.argKalender) beginn n

/-- Der nächste Werktag (Montag bis Freitag, ohne gesetzliche Feiertage) nach dem Tag `t`: Hilfsrechnung für „den auf das Verlangen folgenden Werktag“
    (§ 10 Abs 3 UbG) und für Eingänge nach Ende der Amtsstunden (siehe `UbG.Kontrolle`). -/
def naechsterWerktag (t : Tag) : Tag :=
  Grundlagen.Fristende.verschiebeP keinWerktag maxVerschiebung (t + 1)

/-- Das Verschieben macht keine Frist kürzer: das Fristende liegt nie vor dem rechnerischen Endtag (Nichtverkürzung durch § 126 Abs 2 ZPO). -/
theorem fristende_nie_frueher (ereignis n : Nat) : rohEnde ereignis n ≤ fristendeTage ereignis n :=
  Grundlagen.Fristende.verschiebeP_nie_frueher _ maxVerschiebung _

/-- Eine längere Frist endet nie früher: Beginnen zwei Fristen am selben Tag, so endet die mit mehr Tagen nicht vor der mit weniger (das Verschieben ist
    monoton, `Grundlagen.Fristende.verschiebeP_mono`). -/
theorem fristende_tage_mono (ereignis : Nat) {m n : Nat} (h : m ≤ n) :
    fristendeTage ereignis m ≤ fristendeTage ereignis n :=
  Grundlagen.Fristende.verschiebeP_mono _ maxVerschiebung _ _ (by simpa [AussStrG.Fristen.tagesfrist23] using Nat.add_le_add_left h ereignis)

/-- Der nächste Werktag liegt nach dem Ausgangstag. -/
theorem naechsterWerktag_gt (t : Nat) : t < naechsterWerktag t :=
  Nat.lt_of_lt_of_le (Nat.lt_succ_self t) (Grundlagen.Fristende.verschiebeP_nie_frueher keinWerktag maxVerschiebung (t + 1))

set_option maxRecDepth 8000 in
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

set_option maxRecDepth 8000 in
/-- Auch außerhalb 2026 und 2027: 31. März 2028 plus 14 Tage ist Karfreitag, der 14. April; der 17. April ist Ostermontag, also endet die Frist am 18. April. Der
    nächste Werktag nach Freitag, 14. April 2028 ist Dienstag, 18. April. Ein gewöhnlicher Freitag (8. Jänner 2027) ist ein Werktag. -/
theorem fristende_2028 :
    fristendeTage (tagNr 2028 3 31) 14 = tagNr 2028 4 18 ∧ naechsterWerktag (tagNr 2028 4 14) = tagNr 2028 4 18 ∧
    naechsterWerktag (tagNr 2027 1 7) = tagNr 2027 1 8 := by decide

/-- Wochenfrist: Freitag 1. Jänner 2027 plus eine Woche ist Freitag 8. Jänner. -/
theorem fristende_wochen_beispiel : fristendeWochen (tagNr 2027 1 1) 1 = tagNr 2027 1 8 := by decide

end AustrianLawLean.UbG.Fristen
