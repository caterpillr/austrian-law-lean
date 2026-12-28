import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SbgSHG.Richtsatz

/-!
# Salzburg: Unterbringung in Senioren- und Seniorenpflegeheimen (§ 17 Salzburger Sozialhilfegesetz) und Geld für persönliche Bedürfnisse

Fassung: RIS, Stand 27. Dezember 2026, CC BY 4.0. Salzburger Sozialhilfegesetz (S.SHG, LGBl. Nr. 19/1975, Gesetzesnummer `10000242`).
Dokumentnummer: § 17 `LSB40028717` (ab 1. Jänner 2025).

Zitate (wörtlich, Auszüge):
* **§ 17 Abs 4a:** „Für besuchs- oder urlaubsbedingte Abwesenheiten des oder der Hilfesuchenden vom Senioren- oder Seniorenpflegeheim,
  die in Summe 35 Nächte pro Kalenderjahr übersteigen, werden vom Sozialhilfeträger keine Entgelte gemäß Abs 4 geleistet.“
* **§ 17 Abs 7:** „Der im Rahmen des Grundtarifs vom Sozialhilfeträger zu leistende Finanzierungs- und Investitionsbetrag gemäß Abs 5
  dritter Satz darf höchstens 4,40 € täglich betragen.“
* **§ 17 Abs 8 Satz 5:** „Dabei sind Beträge unter 5 Cent zu vernachlässigen und Beträge von 5 Cent an auf den nächsten durch 10
  teilbaren Cent-Betrag aufzurunden.“
* **§ 17 Abs 9:** „Im Zusammenhang mit der Heimaufnahme vereinbarte Leistungen des Hilfe Suchenden oder Dritter an den
  Leistungserbringer sind bei den vom Sozialhilfeträger zu leistenden Entgelten in Anrechnung zu bringen, soweit es sich nicht um eine
  Kaution handelt.“

**Geld für persönliche Bedürfnisse** (§ 8 Abs 2 S.SHG): Verordnung ‚Einsatz der eigenen Mittel‘ (Gesetzesnummer `20001268`), § 2
(`LSB40024287`, ab 1. Jänner 2021): „Dieser Betrag gebührt in den Monaten März, Juni, September und Dezember in eineinhalbfacher
Höhe.“ Er beträgt 20 % des Richtsatzes nach § 10 Abs 1 Z 1 SUG, unter Anrechnung der Familienbeihilfe und soweit nicht ein solcher
Betrag des Einkommens verbleibt (§ 1 Abs 1 Z 1, `LSB40030066`). § 2 ordnet die sinngemäße Anwendung des vorletzten Satzes des
§ 12 Abs 6 S.SHG (`LSB40012693`) an: „Die Sonderzahlung wird erstmals fällig, wenn die Unterstützung vor dem Sonderzahlungsstichtag durch mindestens
drei Monate geleistet wurde.“ Die Landesregierung macht den Betrag für jedes Jahr kund: 2026 245,98 Euro (LGBl Nr. 124/2025, § 5),
2027 254,10 Euro (LGBl Nr. 124/2026, § 5).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gerechnet wird die Rechtslage ab 1. Jänner 2021. Der Höchstbetrag des Abs 7 war bis 31. Dezember 2024 3,65 Euro (`LSB40027685`,
`LSB40024115`), seit 1. Jänner 2025 4,40 Euro (LGBl. Nr. 93/2024, § 61 Abs 20). Abs 10b gilt seit 1. November 2022 (LGBl. Nr.
81/2022); davor kennt das Modell die Erleichterung nicht. Nach dem Datum fragen nur `investitionsHoechstbetrag` (vor dem 1. Jänner
2021 `none`) und `gleicheObergrenzen` (vor dem 1. November 2022 `none`); die übrigen Funktionen rechnen die geltende Fassung. Nach
§ 58 Abs 6 gilt Abs 7 nicht für private Heime, die am 1. Jänner 2002 in Betrieb standen. Für am 1. April 1995 bestehende private
Heime begrenzte Art II Abs 5 LGBl. Nr. 28/1995 die Pflegeentgelte bis zum Inkrafttreten der Verordnung nach § 58 Abs 9; das ist
nicht modelliert.

## Rechtsprechung

Abgefragt am 27. 12. 2026, `judikatur "SHG Slbg 1975 §17" --gericht Vwgh` (29 Treffer, gelesen):

* **VwGH 14. 6. 2012, 2008/10/0302** (ECLI:AT:VWGH:2012:2008100302.X01): Der Anspruch nach § 17 knüpft an die tatsächliche
  Unterbringung und Pflege in einem Heim an. Nicht modelliert (`aufnahme` prüft nur die Voraussetzungen der Unterbringung).
* **VwGH 4. 7. 2002, 2000/11/0248** (ECLI:AT:VWGH:2002:2000110248.X01): Ein vorübergehender Klinikaufenthalt auf Kosten der
  Sozialversicherung ist keine Unterbringung nach § 17. Nicht modelliert.

## Befunde

* **Geld im Heim (`heimgeld_beispiele_sbgshg`):** Ob die eineinhalbfache Höhe vor oder nach Abzug der Familienbeihilfe und des
  verbleibenden Einkommens gerechnet wird, sagt der Text nicht. Wo beide Rechnungen dasselbe ergeben, gibt es eine Zahl, sonst
  `none`.
* **35 Nächte (`abwesenheit_grenze_sbgshg`):** Bis zur 35. Nacht zahlt der Träger weiter, ab der 36. nicht. Gelesen wird, dass nur die
  Nächte über 35 ausfallen (Lesart; nach dem Satzbau wäre auch ‚die ganze Abwesenheit‘ vertretbar, `abwesenheit_lesarten`).
* **Rundung (`rundung_kaufmaennisch`, `rundung_zwei_lesarten`):** Bei der Valorisierung wird ab 5 Cent auf 10 Cent aufgerundet,
  darunter abgerundet. Ob das für den Gesamtbetrag oder für jeden der beiden Teile (70 und 30 vH) gilt, sagt der Text nicht; die
  Ergebnisse können um 10 Cent auseinanderliegen.
* **Erweiterung (`erweiterung_grenzen`):** Ein Vertrag ist erst bei mehr als 10 vH zusätzlichem Bettenbestand nötig; die
  Gleichbehandlung mit dem Bestand nach Abs 10b endet bei mehr als 35 vH.

## Nicht modelliert

* @nicht-modelliert 10000242/p17/abs2: entfallen (LGBl. Nr. 76/2020).
* @nicht-modelliert 10000242/p17/abs2a: entfallen (LGBl. Nr. 76/2020).
* @nicht-modelliert 10000242/p17/abs3: Arbeitstherapie ‚soll … vorgesorgt werden‘.
* @nicht-modelliert 10000242/p17/abs4: Tagsatz als angemessener Aufwand, Verordnung; kein rechenbarer Betrag.
* @nicht-modelliert 10000242/p17/abs5: Obergrenzen durch Verordnung.
* @nicht-modelliert 10000242/p17/abs6: Leistungskatalog und Vorrang des Pflegegeldes bei den Entgelten.
* @nicht-modelliert 10000242/p17/abs7a: zusätzliche Finanzierung für Sanierungen (‚kann‘, als Träger von Privatrechten).
* @nicht-modelliert 10000242/p17/abs8a: höchstens einmonatige Rückwirkung der Verordnung.
* @nicht-modelliert 10000242/p17/abs11: sinngemäße Anwendung bei Übertragung von Leistungen an private Träger.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17 S.SHG (Heimaufnahme, 35 Nächte Abwesenheit, Investitionsbetrag, Valorisierung, Vertragspflicht; Geld im Heim) | `abwesenheit_grenze_sbgshg`, `rundung_kaufmaennisch`, `erweiterung_grenzen`, `heimgeld_beispiele_sbgshg`

namespace AustrianLawLean.SbgSHG.Heim

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab hier rechnet das Modell. -/
def abJaenner2021 : Datum := ⟨2021, 1, 1⟩

/-- Ab hier gilt der Höchstbetrag 4,40 Euro. -/
def abJaenner2025 : Datum := ⟨2025, 1, 1⟩

/-- Ab hier gilt Abs 10b. -/
def abNovember2022 : Datum := ⟨2022, 11, 1⟩

/-- § 17 Abs 1: Voraussetzungen der Unterbringung. Die Zustimmung ist nötig; dazu muss die Person außerstande sein, selbständig zu
    leben (Zustand oder häusliche Verhältnisse), oder besondere Pflege brauchen; bei Senioren- und Seniorenpflegeheimen muss das Heim
    die Mindeststandards des Salzburger Pflegegesetzes erfüllen.
    @key 10000242/p17/abs1 -/
def aufnahme (zustimmung unfaehig besonderePflege seniorenheim mindeststandards : Bool) : Bool :=
  zustimmung && (unfaehig || besonderePflege) && (!seniorenheim || mindeststandards)

/-- Alle drei Voraussetzungen, je beide Seiten. -/
theorem aufnahme_grenzen_sbgshg :
    aufnahme true true false true true = true ∧ aufnahme true false true true true = true ∧
    aufnahme false true true true true = false ∧ aufnahme true false false true true = false ∧
    aufnahme true true false true false = false ∧ aufnahme true true false false false = true := by decide

/-- § 17 Abs 4a: Zahl der Abwesenheitsnächte, für die im Kalenderjahr Entgelt geleistet wird (Lesart: die ersten 35).
    @key 10000242/p17/abs4a -/
def bezahlteNaechte (naechte : Nat) : Nat := min naechte 35

/-- Gegenlesart: Übersteigen die Abwesenheiten 35 Nächte, entfällt das Entgelt für alle Abwesenheiten. -/
def bezahlteNaechteStreng (naechte : Nat) : Nat := if naechte ≤ 35 then naechte else 0

/-- Grenze: 35 Nächte ganz bezahlt, die 36. nicht. -/
theorem abwesenheit_grenze_sbgshg :
    bezahlteNaechte 35 = 35 ∧ bezahlteNaechte 36 = 35 ∧ bezahlteNaechte 0 = 0 ∧ bezahlteNaechte 100 = 35 := by decide

/-- Bis 35 Nächte stimmen die Lesarten überein, darüber nicht. -/
theorem abwesenheit_lesarten : bezahlteNaechte 35 = bezahlteNaechteStreng 35 ∧ bezahlteNaechte 36 ≠ bezahlteNaechteStreng 36 := by
  decide

/-- § 17 Abs 7: Höchstbetrag des Finanzierungs- und Investitionsbetrags je Tag in Cent. `privatSeit2002`: private Heime, die am
    1. Jänner 2002 in Betrieb standen; für sie gilt Abs 7 in der Fassung LGBl. Nr. 10/2002 nach § 58 Abs 6 nicht, ob das für spätere
    Fassungen fortwirkt, ist offen (`none`).
    @key 10000242/p17/abs7 -/
def investitionsHoechstbetrag (stichtag : Datum) (privatSeit2002 : Bool) : Option Nat :=
  if privatSeit2002 || stichtag.lt abJaenner2021 then none else if stichtag.lt abJaenner2025 then some 365 else some 440

/-- Grenztage. -/
theorem investition_grenzen :
    investitionsHoechstbetrag ⟨2020, 12, 31⟩ false = none ∧ investitionsHoechstbetrag ⟨2021, 1, 1⟩ false = some 365 ∧
    investitionsHoechstbetrag ⟨2024, 12, 31⟩ false = some 365 ∧ investitionsHoechstbetrag ⟨2025, 1, 1⟩ false = some 440 ∧
    investitionsHoechstbetrag ⟨2026, 1, 1⟩ true = none := by decide

/-- § 17 Abs 8 Satz 5: Rundung auf 10 Cent: Reste unter 5 Cent fallen weg, ab 5 Cent wird aufgerundet.
    @key 10000242/p17/abs8/satz5 -/
def runde10 (cent : Rat) : Int := ((cent + 5) / 10).floor * 10

/-- Die Schwelle liegt genau bei 5 Cent. -/
theorem rundung_kaufmaennisch :
    runde10 10004 = 10000 ∧ runde10 10005 = 10010 ∧ runde10 10014 = 10010 ∧ runde10 10015 = 10020 := by decide +kernel

/-- § 17 Abs 8 Sätze 1 bis 4 (jährliche Neufestsetzung): neuer Tarif aus altem Tarif (Cent), Lohnfaktor (für 70 vH) und VPI-Faktor (für 30 vH), Rundung des
    Gesamtbetrags (Lesart).
    @key 10000242/p17/abs8/satz1-4 -/
def valorisiert (tarif lohn vpi : Rat) : Int := runde10 (tarif * (7 / 10) * lohn + tarif * (3 / 10) * vpi)

/-- Gegenlesart: jeder Teil wird für sich gerundet. -/
def valorisiertTeile (tarif lohn vpi : Rat) : Int := runde10 (tarif * (7 / 10) * lohn) + runde10 (tarif * (3 / 10) * vpi)

/-- Ohne Änderung bleibt ein auf 10 Cent glatter Tarif gleich; bei 3 vH Lohn und 2 vH Preisen sind es 2,7 vH. -/
theorem valorisierung_beispiele_sbgshg :
    valorisiert 10000 1 1 = 10000 ∧ valorisiert 10000 (103 / 100) (102 / 100) = 10270 := by decide +kernel

/-- Die beiden Lesarten der Rundung können um 10 Cent abweichen: Tarif 10,16 Euro, Lohnfaktor 1,03. -/
theorem rundung_zwei_lesarten :
    valorisiert 1016 (103 / 100) 1 = 1040 ∧ valorisiertTeile 1016 (103 / 100) 1 = 1030 := by decide +kernel

/-- § 17 Abs 9: vom Träger zu leistendes Entgelt nach Anrechnung vereinbarter Leistungen an den Erbringer (Cent); eine Kaution wird
    nicht angerechnet.
    @key 10000242/p17/abs9 -/
def nachAnrechnung (entgelt vereinbart : Nat) (kaution : Bool) : Nat := if kaution then entgelt else entgelt - vereinbart

/-- Kaution bleibt außer Betracht, andere Zahlungen werden bis null angerechnet. -/
theorem anrechnung : nachAnrechnung 10000 3000 false = 7000 ∧ nachAnrechnung 10000 3000 true = 10000 ∧
    nachAnrechnung 1000 3000 false = 0 := by decide

/-- § 17 Abs 10 bis 10b (private Träger): Ist vor der Errichtung ein Vertrag nötig? Bei Neubau stets, bei Erweiterung erst bei mehr als
    10 vH des Bettenbestandes.
    @key 10000242/p17/abs10
    @key 10000242/p17/abs10a -/
def vertragNoetig (neubau : Bool) (bestand neueBetten : Nat) : Bool := neubau || decide (10 * neueBetten > bestand)

/-- § 17 Abs 10b: Gelten für die Erweiterung eines am 1. April 1995 bestehenden privaten Heimes dieselben Obergrenzen wie für den
    Bestand? Gleicher Standort, höchstens 35 vH mehr Betten und die Richtlinien für Heime erfüllt. Vor dem 1. November 2022 und bei
    Erweiterungen bis 10 vH, die Abs 10 nicht erfasst: `none`.
    @key 10000242/p17/abs10b -/
def gleicheObergrenzen (stichtag : Datum) (bestandSeit1995 gleicherStandort richtlinienErfuellt : Bool) (bestand neueBetten : Nat) :
    Option Bool :=
  if stichtag.lt abNovember2022 || !vertragNoetig false bestand neueBetten then none
  else some (bestandSeit1995 && gleicherStandort && richtlinienErfuellt && decide (100 * neueBetten ≤ 35 * bestand))

/-- Beide Schwellen bei 100 Betten: 10 sind noch vertragsfrei, 11 nicht; 35 behalten die Obergrenzen, 36 nicht. -/
theorem erweiterung_grenzen :
    vertragNoetig false 100 10 = false ∧ vertragNoetig false 100 11 = true ∧ vertragNoetig true 100 0 = true ∧
    gleicheObergrenzen ⟨2026, 1, 1⟩ true true true 100 35 = some true ∧
    gleicheObergrenzen ⟨2026, 1, 1⟩ true true true 100 36 = some false ∧
    gleicheObergrenzen ⟨2026, 1, 1⟩ false true true 100 35 = some false ∧
    gleicheObergrenzen ⟨2026, 1, 1⟩ true false true 100 35 = some false ∧
    gleicheObergrenzen ⟨2026, 1, 1⟩ true true false 100 35 = some false ∧
    gleicheObergrenzen ⟨2026, 1, 1⟩ true true true 100 10 = none ∧
    gleicheObergrenzen ⟨2022, 10, 31⟩ true true true 100 35 = none := by decide

/-- § 17 Abs 10a: Sonderpflegeeinrichtung: mit einer Krankenanstalt räumlich und funktionell eine Einheit, und vorwiegend für
    Pflegegeld ab Stufe 5, besondere neurologische oder geriatrische Bedürfnisse oder ständige Beatmung.
    @key 10000242/p17/abs10a -/
def sonderpflege (einheitMitKrankenanstalt vorwiegendStufe5OderBesonders : Bool) : Bool :=
  einheitMitKrankenanstalt && vorwiegendStufe5OderBesonders

/-- Beides ist nötig. -/
theorem sonderpflege_grenzen : sonderpflege true true = true ∧ sonderpflege true false = false ∧ sonderpflege false true = false := by
  decide

/-! ## Geld für persönliche Bedürfnisse (§ 8 Abs 2 S.SHG, § 2 der Verordnung) -/

/-- 20 % des monatlichen Richtsatzes nach § 10 Abs 1 Z 1 SUG in Cent, auf ganze Cent gerundet (die Kundmachung nennt für 2026 und
    2027 genau diese Beträge).
    @key 20001268/p2 -/
def heimgeldGrundbetrag (richtsatzCent : Nat) : Nat := (20 * richtsatzCent + 50) / 100

/-- § 2 der Verordnung: Geld im Heim am Tag `stichtag` (Cent): in März, Juni, September und Dezember eineinhalbfach, wenn davor
    mindestens drei Monate Unterstützung geleistet wurde (`monateVorher`); abgezogen werden die Familienbeihilfe und der Betrag,
    der aus dem Einkommen verbleibt. `none` vor 2021 oder wenn die Reihenfolge von Erhöhung und Abzug das Ergebnis ändert.
    @key 20001268/p2
    @key 10000242/p8/abs2 -/
def heimgeld (stichtag : Datum) (richtsatzCent monateVorher familienbeihilfe verbleibt : Nat) : Option Nat :=
  let grund := heimgeldGrundbetrag richtsatzCent
  let abzug := familienbeihilfe + verbleibt
  if Datum.lt stichtag abJaenner2021 then none
  else if Richtsatz.sonderzahlungsMonat stichtag.monat && decide (3 ≤ monateVorher) then
    if 3 * grund / 2 - abzug = 3 * (grund - abzug) / 2 then some (3 * grund / 2 - abzug) else none
  else some (grund - abzug)

/-- Richtsatz 2026: 245,98 Euro im Jänner, 368,97 Euro im März; mit weniger als drei Monaten Unterstützung auch im März der
    Grundbetrag; Familienbeihilfe im Jänner abgezogen, im März je nach Reihenfolge verschieden; bleibt genug Einkommen, nichts. -/
theorem heimgeld_beispiele_sbgshg :
    heimgeld ⟨2026, 1, 1⟩ 122989 5 0 0 = some 24598 ∧ heimgeld ⟨2026, 3, 1⟩ 122989 3 0 0 = some 36897 ∧
    heimgeld ⟨2026, 3, 1⟩ 122989 2 0 0 = some 24598 ∧ heimgeld ⟨2026, 4, 1⟩ 122989 12 0 0 = some 24598 ∧
    heimgeld ⟨2026, 1, 1⟩ 122989 5 10000 0 = some 14598 ∧ heimgeld ⟨2026, 3, 1⟩ 122989 5 10000 0 = none ∧
    heimgeld ⟨2026, 3, 1⟩ 122989 5 0 36897 = some 0 ∧ heimgeld ⟨2020, 12, 1⟩ 122989 5 0 0 = none ∧
    heimgeld ⟨2021, 1, 1⟩ 122989 5 0 0 = some 24598 ∧ heimgeld ⟨2024, 1, 1⟩ 122989 5 0 0 = some 24598 ∧
    heimgeldGrundbetrag 127048 = 25410 := by decide

end AustrianLawLean.SbgSHG.Heim
