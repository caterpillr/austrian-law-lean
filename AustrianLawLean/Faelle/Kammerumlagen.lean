import AustrianLawLean.WKG.Kammerumlage
import AustrianLawLean.WKG.Grundumlage
import AustrianLawLean.WKG.Neugruendung
import AustrianLawLean.AKG.Umlage
import AustrianLawLean.FLAG.Dienstgeberbeitrag

/-!
# Fall: Ein Gasthaus und seine Kammerumlagen

**Der Fall ist erfunden.** Alle Zahlen und die Beschreibung sind für den Fall angenommen, es sind keine Daten von Personen oder eines Betriebs. Die Hundertsätze der Kammern, die Schwellenwerte der Staffel und die Grundumlage der
Fachgruppe stehen nicht im RIS und sind hier angenommen (die Hundertsätze der Umlagen als gesetzliche Höchstsätze).

## Sachverhalt

Ein Gasthaus (Einzelunternehmen, Mitglied der Wirtschaftskammer in Salzburg) beschäftigt im Jahr 2026 vier Personen: einen Koch mit 3 200 Euro brutto im Monat, eine Servicekraft mit 2 400 Euro, einen Lehrling mit 950 Euro und eine Küchenhilfe mit
2 800 Euro, die älter als 60 Jahre ist. Alle sind kammerzugehörig und krankenversichert. Im Jahr 2026 hat das Gasthaus 480 000 Euro Umsatz; die Umsatzsteuer aus Eingangsrechnungen (Lieferungen und sonstige Leistungen) war 18 000 Euro, aus einem
innergemeinschaftlichen Erwerb 600 Euro, davon 4 000 Euro auf Investitionen ins Anlagevermögen. Die Fachgruppe hat die Grundumlage mit einem festen Normalsatz von 200 Euro im Jahr beschlossen (erfunden), die Umlage 2 der Landeskammer mit dem
Höchstsatz von 0,29 vH und die Umlage 1 mit den Höchstsätzen von 0,13 vH (Bundeskammer) und 0,19 vH (Landeskammer), Schwellenwerte 2 und 4 Millionen Euro (erfunden), die Arbeiterkammerumlage mit 0,5 Prozent.

Was zahlt das Gasthaus im Jahr an Umlage 1? Was kostet es im Monat an Umlage 2, und was behält es von den Löhnen als Arbeiterkammerumlage ein? Was wäre es bei einem neu gegründeten Betrieb? Und was zahlen Einzelunternehmen und GmbH an Grundumlage?

## Was der Fall zeigt

* **Umlage 1 im Jahr:** Die Bemessungsgrundlage ist 14 600 Euro (18 000 + 0 + 600 − 4 000, Umsatzsteuer auf Investitionen wird abgezogen). Da der Umsatz über 150 000 Euro liegt, wird die Umlage erhoben: 27,74 Euro an die Landeskammer und
  18,98 Euro an die Bundeskammer (`gasthaus_ku1`); die Staffel greift bei dieser Größe nicht.
* **Umlage 2 im Monat:** Die Küchenhilfe ist bis Ende 2027 ausgenommen (Beitragsgrundlage null). Koch, Servicekraft und Lehrling haben zusammen 6 550 Euro Beitragsgrundlage (das Modell kennt für den Lehrling keine Ausnahme von der Beitragsgrundlage); bei 0,29 vH sind das 18,99 Euro im
  Monat (`gasthaus_ku2`). Ab 2028 käme die Küchenhilfe dazu (ihr Anteil: 8,12 Euro).
* **Arbeiterkammerumlage im Monat:** 16,00 Euro für den Koch, 12,00 Euro für die Servicekraft, 14,00 Euro für die Küchenhilfe (kein Altersabschlag), nichts für den Lehrling: 42,00 Euro, die das Gasthaus einbehält, nicht selbst zahlt; die
  Krankenversicherungsträger behalten davon 0,63 Euro als Einhebungsvergütung und führen 41,37 Euro an die Kammer ab (`gasthaus_ak`).
* **Neu gegründet (Lesarten):** Beschäftigt das Gasthaus im Gründungsmonat die Servicekraft als Rang 1 und im Monat 20 nach der Gründung die zweite Person (Rang 2), ist die Umlage 2 für die zweite Person im Monat 25 nach Lesart A befreit, nach Lesart B nicht;
  siehe `WKG.Neugruendung` (`gasthaus_neu`). Die Umlage 1 bleibt in jeder Lesart.
* **Grundumlage:** Das Einzelunternehmen zahlt den Normalsatz von 200 Euro, eine GmbH mit derselben Fachgruppe 400 Euro, wenn der Beschluss die Verdopplung nicht ausschließt (`gasthaus_grund`).

## Verwendete Normen

RIS, geltende Fassung am 7./8. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: WKG §§ 122, 123, NeuFöG §§ 1, 4, FLAG § 41, AKG §§ 17, 61.

## Nicht modelliert

* Die Vierteljahresberechnung der Umlage 1 (hier das Jahr), die Zuordnung zu den Landeskammern, die Bemessungsgrundlagen von Banken und Versicherungen, Sonderzahlungen bei der Arbeiterkammerumlage, die Beiträge des Gasthauses zu Sozialversicherung und Kommunalsteuer
  (siehe die Module `KommStG.Kommunalsteuer`, `FLAG.Dienstgeberbeitrag`), die Umsatzsteuer selbst.
* Die Annahmen über Hundertsätze, Schwellenwerte und die Grundumlage sind erfunden; die tatsächlichen Beschlüsse sind nicht im RIS.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: erfundener Fall Gasthaus, erfundene Zahlen | `gasthaus_ku1`, `gasthaus_ku2`, `gasthaus_ak`, `gasthaus_neu`, `gasthaus_grund`

namespace AustrianLawLean.Faelle.Kammerumlagen

open WKG.Kammerumlage

/-- Teil 1: Umlage 1 im Jahr 2026: Grundlage 14 600 Euro, Umsatz 480 000 Euro, Höchstsätze: 27,74 Euro (Landeskammer), 18,98 Euro (Bundeskammer), zusammen 46,72 Euro. -/
theorem gasthaus_ku1 :
    grundlage ⟨1800000, 0, 60000, 400000⟩ = 1460000 ∧
    nichtErhoben 48000000 = false ∧
    ku1 ⟨200000000, 400000000⟩ hoechstLand 48000000 1460000 = 2774 ∧
    ku1 ⟨200000000, 400000000⟩ hoechstBund 48000000 1460000 = 1898 ∧
    ku1Gesamt ⟨200000000, 400000000⟩ hoechstSaetze 48000000 1460000 = 4672 := by
  decide

/-- Teil 2: Umlage 2 im Monat: Koch, Servicekraft und Lehrling zusammen 6 550 Euro: 18,99 Euro bei 0,29 vH; die Küchenhilfe ist 2026 und 2027 ausgenommen (nichts), ab 2028 wären es 8,12 Euro. -/
theorem gasthaus_ku2 :
    ku2 2026 655000 false hoechstKu2Land = 1899 ∧
    ku2 2026 280000 true hoechstKu2Land = 0 ∧ ku2 2027 280000 true hoechstKu2Land = 0 ∧
    ku2 2028 280000 true hoechstKu2Land = 812 ∧
    ku2Grundlage 2026 655000 false = FLAG.Dienstgeberbeitrag.grundlage 2026 655000 := by
  decide

/-- Teil 3: Arbeiterkammerumlage im Monat bei 0,5 Prozent: Koch 16,00, Servicekraft 12,00, Küchenhilfe 14,00 Euro, Lehrling nichts; zusammen 42,00 Euro; Vergütung der Träger 0,63 Euro, an die Kammer 41,37 Euro. -/
theorem gasthaus_ak :
    AKG.Umlage.umlageMonat ⟨true, false, false, true⟩ AKG.Umlage.hoechstBp ASVG.Beitragsgrundlage.hbgTag2026 ⟨320000, 0⟩ = 1600 ∧
    AKG.Umlage.umlageMonat ⟨true, false, false, true⟩ AKG.Umlage.hoechstBp ASVG.Beitragsgrundlage.hbgTag2026 ⟨240000, 0⟩ = 1200 ∧
    AKG.Umlage.umlageMonat ⟨true, false, false, true⟩ AKG.Umlage.hoechstBp ASVG.Beitragsgrundlage.hbgTag2026 ⟨280000, 0⟩ = 1400 ∧
    AKG.Umlage.umlageMonat ⟨true, true, false, true⟩ AKG.Umlage.hoechstBp ASVG.Beitragsgrundlage.hbgTag2026 ⟨95000, 0⟩ = 0 ∧
    1600 + 1200 + 1400 = 4200 ∧ AKG.Umlage.verguetung 4200 = 63 ∧ AKG.Umlage.anKammer 4200 = 4137 := by
  decide

/-- Teil 4: Neu gegründet (Monat 0): Die Servicekraft (Rang 1, eingestellt im Monat 0) ist im Monat 5 in beiden Lesarten befreit; die zweite Person (Rang 2, eingestellt im Monat 20) im Monat 25 nach Lesart A, nach Lesart B nicht; der vierte
    Arbeitnehmer (Rang 4) ab Monat 12 in keiner Lesart. -/
theorem gasthaus_neu :
    WKG.Neugruendung.lesartJeDienstnehmer 0 0 5 1 = true ∧ WKG.Neugruendung.lesartErsterDienstnehmer 0 0 0 5 1 = true ∧
    WKG.Neugruendung.lesartJeDienstnehmer 0 20 25 2 = true ∧ WKG.Neugruendung.lesartErsterDienstnehmer 0 0 20 25 2 = false ∧
    WKG.Neugruendung.lesartJeDienstnehmer 0 20 25 4 = false ∧ WKG.Neugruendung.lesartErsterDienstnehmer 0 0 20 25 4 = false := by
  decide

/-- Teil 5: Grundumlage mit festem Normalsatz von 200 Euro im Jahr 2026 (erworben 2018, ganzes Jahr Mitglied): Einzelunternehmen 200 Euro, GmbH 400 Euro; schließt der Beschluss die Verdopplung aus, auch die GmbH 200 Euro. -/
theorem gasthaus_grund :
    WKG.Grundumlage.hoechstbetragFest 20000 false .physischOderPersonengesellschaft 2018 2026 true 365 365 false = 20000 ∧
    WKG.Grundumlage.hoechstbetragFest 20000 false .juristischePerson 2018 2026 true 365 365 false = 40000 ∧
    WKG.Grundumlage.hoechstbetragFest 20000 true .juristischePerson 2018 2026 true 365 365 false = 20000 := by
  decide

end AustrianLawLean.Faelle.Kammerumlagen
