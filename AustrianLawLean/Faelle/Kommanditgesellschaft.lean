import AustrianLawLean.UGB.Personengesellschaften
import AustrianLawLean.GmbHG.Gruendung
import AustrianLawLean.Faelle.FlexCo

/-!
# Fall 5.3: Die KG der Geschwister

## Sachverhalt

Jonas und seine Schwester Mara gründen eine Kommanditgesellschaft für eine Tischlerei. Jonas ist
Komplementär, Mara Kommanditistin mit einer im Firmenbuch einzutragenden Haftsumme von 50 000 Euro; sie
hat 20 000 Euro auf ihre Einlage eingezahlt. Noch vor der Eintragung bestellt Jonas im Namen der KG
Maschinen um 80 000 Euro. Nach der Eintragung bestellt die KG Holz um 120 000 Euro. Später zahlt die KG Mara
10 000 Euro ihrer Einlage zurück.

Fragen: Wer haftet dem Maschinenlieferanten, wer dem Holzlieferanten, mit welchem Betrag? Was ändert sich,
wenn Mara die Einlage ganz oder gar nicht geleistet hätte? Wie wäre es bei einer GmbH wie in Fall 5.2
(`Faelle.FlexCo`: Stammkapital 10 000 Euro, je 5 000 Euro Stammeinlage, je 2 500 Euro eingezahlt)?

## Was der Fall zeigt

* **Form (`form_kg`):** Ein Komplementär und eine Kommanditistin ergeben eine KG; zwei Kommanditisten allein
  wären keine.
* **Haftung vor der Eintragung (`vor_eintragung`):** Die Gesellschaft entsteht erst mit der Eintragung
  (§ 123 Abs 1 UGB). Handelt Jonas vorher im Namen der KG, werden alle Gesellschafter berechtigt und
  verpflichtet. Jonas haftet für die 80 000 Euro unbeschränkt, Mara bis zur Haftsumme von 50 000 Euro
  (§ 176 Abs 1). Wie viel die Lieferantin tatsächlich von Mara erhält, ist höchstens dieser Betrag; ob die
  geleistete Einlage dabei angerechnet wird, sagt § 176 Abs 1 nicht ausdrücklich (Modell: Obergrenze).
* **Haftung nach der Eintragung (`nach_eintragung`):** Für die 120 000 Euro haftet Jonas voll. Mara haftet
  unmittelbar bis zur Haftsumme, soweit die Einlage nicht geleistet ist: 50 000 minus 20 000, also
  30 000 Euro. Mit voll geleisteter Einlage haftet sie persönlich nicht mehr, ohne Einzahlung mit den vollen
  50 000 Euro.
* **Rückzahlung (`rueckzahlung`):** Nach der Rückzahlung von 10 000 Euro gilt die Einlage insoweit als nicht
  geleistet; Maras Haftung steigt auf 40 000 Euro.
* **Vergleich mit der GmbH (`vergleich_gmbh`):** Die Gesellschafter der GmbH von Fall 5.2 haften den Gläubigern
  persönlich gar nicht (§ 61 Abs 2 GmbHG: nur das Gesellschaftsvermögen); sie schulden der Gesellschaft nur
  die noch offene Einlage von je 2 500 Euro (§ 63 GmbHG). Der Komplementär der KG haftet dagegen
  unbeschränkt, die Kommanditistin bis zur Haftsumme abzüglich der geleisteten Einlage, und jeder von ihnen
  unmittelbar den Gläubigern.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Wortlaut in `UGB.Personengesellschaften`: UGB § 105
(`NOR40069821`), § 123 (`NOR40069839`), § 128 (`NOR40069844`), § 161 (`NOR40069901`), § 171
(`NOR40120183`), § 172 (`NOR40069912`), § 176 (`NOR40069916`). GmbHG § 61 (`NOR40070217`): „(2) Für die
Verbindlichkeiten der Gesellschaft haftet ihren Gläubigern nur das Gesellschaftsvermögen.“ GmbHG § 63
Abs 1 (`NOR12023062`): „Jeder Gesellschafter ist verpflichtet, die von ihm übernommene Stammeinlage in
voller Höhe nach Maßgabe des Gesellschaftsvertrages und der von den Gesellschaftern gültig gefaßten
Beschlüsse einzuzahlen.“

## Nicht modelliert

* Ob Mara dem Geschäftsbeginn vor der Eintragung zugestimmt hat (nach geltender Fassung nicht Voraussetzung),
  Vertretungsmacht Jonas' im Einzelnen, Anmeldung zum Firmenbuch, Gewinnverteilung, Sozialversicherung der
  Geschwister, Steuern.
* Insolvenz der KG (der Masseverwalter macht die Kommanditistenhaftung geltend, § 171 Abs 2), Ausfallshaftung
  nach GmbHG, Haftung von Geschäftsführern der GmbH.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Kommanditgesellschaft

open UGB.Personengesellschaften

/-- Jonas, Komplementär. -/
def jonas : Gesellschafter := { art := .unbeschraenkt }

/-- Mara, Kommanditistin: Haftsumme 50 000 Euro, 20 000 Euro eingezahlt (Beträge in Cent). -/
def mara : Gesellschafter := { art := .kommanditist, haftsumme := 5000000, eingezahlt := 2000000 }

/-- Teil 1: Jonas und Mara bilden eine KG; zwei Kommanditisten allein bilden keine. -/
theorem form_kg : form [jonas, mara] = .kg ∧ form [mara, mara] = .keineOgKg := by decide

/-- Teil 2: Schuld von 80 000 Euro aus der Zeit vor der Eintragung: Jonas haftet voll, Mara höchstens bis
    zur Haftsumme von 50 000 Euro. Die Gesellschaft besteht noch nicht. -/
theorem vor_eintragung :
    gesellschaftBesteht false = false ∧
    inanspruchnahme (haftung jonas .vorEintragung) 8000000 = 8000000 ∧
    inanspruchnahme (haftung mara .vorEintragung) 8000000 = 5000000 := by decide

/-- Teil 3: Schuld von 120 000 Euro nach der Eintragung: Jonas voll, Mara 30 000 Euro. Voll geleistete Einlage:
    nichts; nichts eingezahlt: 50 000 Euro. -/
theorem nach_eintragung :
    inanspruchnahme (haftung jonas .nachEintragung) 12000000 = 12000000 ∧
    inanspruchnahme (haftung mara .nachEintragung) 12000000 = 3000000 ∧
    inanspruchnahme (haftung { mara with eingezahlt := 5000000 } .nachEintragung) 12000000 = 0 ∧
    inanspruchnahme (haftung { mara with eingezahlt := 0 } .nachEintragung) 12000000 = 5000000 := by decide

/-- Teil 4: Nach der Rückzahlung von 10 000 Euro haftet Mara mit 40 000 Euro, mehr als vorher. -/
theorem rueckzahlung :
    inanspruchnahme (haftung { mara with zurueckgezahlt := 1000000 } .nachEintragung) 12000000 = 4000000 ∧
    inanspruchnahme (haftung mara .nachEintragung) 12000000 ≤
      inanspruchnahme (haftung { mara with zurueckgezahlt := 1000000 } .nachEintragung) 12000000 :=
  ⟨by decide, rueckzahlung_laesst_haftung_wiederaufleben mara rfl 0 1000000 (by decide) 12000000⟩

/-- Teil 5 (Vergleich mit Fall 5.2): Die Gesellschafter der GmbH haften den Gläubigern persönlich nicht
    (§ 61 Abs 2 GmbHG); sie schulden der GmbH nur die offene Einlage. Hier: Stammkapital 10 000 Euro, offen
    je 2 500 Euro. -/
def gmbhGlaeubigerzugriff (_ : GmbHG.Gruendung.Einlage) : Nat := 0

/-- Offene Einlage eines GmbH-Gesellschafters gegenüber der Gesellschaft (§ 63 Abs 1 GmbHG), in Cent. -/
def offeneEinlage (e : GmbHG.Gruendung.Einlage) : Nat := e.stammeinlage - e.eingezahlt

theorem vergleich_gmbh :
    GmbHG.Gruendung.stammkapital Faelle.FlexCo.vertrag.einlagen = 1000000 ∧
    Faelle.FlexCo.vertrag.einlagen.map offeneEinlage = [250000, 250000] ∧
    Faelle.FlexCo.vertrag.einlagen.map gmbhGlaeubigerzugriff = [0, 0] ∧
    0 < inanspruchnahme (haftung mara .nachEintragung) 12000000 ∧
    inanspruchnahme (haftung jonas .nachEintragung) 12000000 = 12000000 := by decide

end AustrianLawLean.Faelle.Kommanditgesellschaft
