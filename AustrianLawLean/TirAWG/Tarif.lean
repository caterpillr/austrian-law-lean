import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TirAWG.Strafen
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Tiroler Abfallwirtschaftsgesetz: Tarife der öffentlichen Behandlungsanlagen (§ 17)

Fassung: RIS, Landesrecht Tirol, abgefragt am 25. Dezember 2026, CC BY 4.0. Tiroler Abfallwirtschaftsgesetz (`LTI`, Gesetzesnummer `20000390`).
§ 17: `LTI40046725`, ab 1. Dezember 2021. Frühere Fassung: `LTI40025362` (ab 1. Jänner 2009).

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 17 Abs 2 Satz 3 und 4 Tiroler AWG:** „Die Genehmigung ist mit schriftlichem Bescheid zu erteilen, wenn die im Tarif festgelegten Entgelte betriebswirtschaftlich angemessen sind und in einem angemessenen Verhältnis zu den Tarifen anderer öffentlicher Behandlungsanlagen in Tirol stehen.“ „Die Genehmigung ist befristet auf höchstens zehn Jahre zu erteilen und kann unter Auflagen und Bedingungen erteilt werden.“
* **§ 17 Abs 2 Satz 5 Tiroler AWG:** „Der Inhaber der öffentlichen Behandlungsanlage hat der Landesregierung drei, sechs und acht Jahre nach rechtskräftiger Genehmigung des Tarifs unaufgefordert einen Bericht darüber vorzulegen“
* **§ 17 Abs 6 Tiroler AWG (Satz 1):** „so hat die Behörde ihn aufzufordern, binnen acht Wochen einen solchen Antrag samt den erforderlichen Unterlagen einzubringen.“

## Rechtsprechung

* **VwGH Ro 2018/05/0005 (24. April 2018), ECLI:AT:VWGH:2018:RO2018050005.J01:** »Ein bloßes Anhörungsrecht vermittelt keinen Anspruch auf Berücksichtigung bestimmter (materieller) Interessen und damit keine Parteistellung«. Die Gemeinden im Einzugsbereich (§ 17 Abs 3) haben im Genehmigungsverfahren keine Parteistellung.

Abgefragt am 25. Dezember 2026: Norm ‚AWG Tir 2008 §17‘ beim VwGH 1 Treffer, sonst 0.

## Geltungsbeginn

§ 17 Abs 2 in der Fassung mit höchstens zehn Jahren und den Berichten gilt für Genehmigungsbescheide ab dem 1. Dezember 2021; für Bescheide ab dem
1. Jänner 2009 davor galten höchstens fünf Jahre ohne Berichtspflicht. Davor `none`. Das Modell nimmt an, dass das am Bescheidtag geltende Recht
die zulässige Befristung bestimmt.

## Befunde

* **Vor dem 1. Dezember 2021 höchstens fünf, seither zehn Jahre (`tirawg_befristung_grenze`).**
* **Die Berichte nach sechs und acht Jahren sind bei kürzerer Befristung offen (`bericht_kurze_befristung`):** Der Text verknüpft sie mit keiner Laufzeit.
* **Die acht Wochen sind eine Frist mit Folge (`aufforderung_ende`):** Verstreicht sie, setzt die Behörde den Tarif von Amts wegen fest; der Verstoß ist zudem strafbar (§ 20 Abs 2 lit f, bis 3 600 Euro, `TirAWG.Strafen`).

**Annahmen (Lesarten):** (1) Die acht Wochen folgen §§ 32 und 33 AVG. (2) Die Befristung wird in Monaten eingegeben. (3) Ein nach Fristende eingebrachter Antrag hindert die Festsetzung von Amts wegen nicht.

## Nicht modelliert

Das Verfahren der Genehmigung (§ 17 Abs 2 Satz 2 und Abs 4), die Anhörung der Gemeinden (§ 17 Abs 3) als eigener Schritt, die amtswegige Überprüfung und Neufestsetzung (§ 17 Abs 5) und die Tariffestsetzung nach vergleichbaren Anlagen (§ 17 Abs 6 letzter Satz).
-/

-- Modultabelle: § 17 Abs 1, 2 und 6 Tiroler AWG | `genehmigung`, `befristungZulaessig`, `berichtFaellig`, `aufforderungEnde`

namespace AustrianLawLean.TirAWG.Tarif

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender Regel)

/-- § 17 Abs 2 Satz 3: Die Genehmigung ist zu erteilen, wenn die Entgelte angemessen sind und im angemessenen Verhältnis stehen (gebundene Entscheidung). -/
def genehmigung (angemessen verhaeltnis : Wertung) : Wertung :=
  angemessen.und verhaeltnis

/-- § 17 Abs 2 Satz 4: Höchstdauer in Monaten nach dem Tag des Genehmigungsbescheids. `none` vor 2009. -/
def hoechstMonate (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2021, 12, 1⟩ stichtag then some 120
  else if Datum.le ⟨2009, 1, 1⟩ stichtag then some 60
  else none

/-- Ob eine Befristung auf `monate` zulässig ist; eine Genehmigung ohne Befristung ist es nicht. -/
def befristungZulaessig (stichtag : Datum) (monate : Option Nat) : Option Bool :=
  (hoechstMonate stichtag).map fun h => match monate with
    | some m => decide (0 < m && m ≤ h)
    | none => false

/-- § 17 Abs 2 Satz 5: Ist nach `jahre` Jahren ein Bericht vorzulegen? Nur bei drei, sechs und acht Jahren und Genehmigung ab 1. Dezember 2021; endet
    die befristete Genehmigung vorher, ist es offen. -/
def berichtFaellig (stichtag : Datum) (befristungMonate jahre : Nat) : Option Wertung :=
  if !Datum.le ⟨2021, 12, 1⟩ stichtag then none
  else some (if jahre = 3 || jahre = 6 || jahre = 8 then (if 12 * jahre ≤ befristungMonate then .ja else .offen) else .nein)

/-- § 17 Abs 6: Ende der Frist von acht Wochen nach der Aufforderung (§§ 32, 33 AVG); `stichtag`: Tag der Aufforderung. `none` vor 2009. Ohne die Unterbrechung vom Frühjahr 2020; maßgeblich ist dort `amtswegigeFestsetzung`. -/
def aufforderungEnde (k : Fristkalender) (stichtag : Datum) : Option Ende :=
  if Datum.le ⟨2009, 1, 1⟩ stichtag then some (Regel.avg33.ende k (stichtag.toTag + 56)) else none

/-- § 17 Abs 6: Muss die Behörde den Tarif von Amts wegen festsetzen? Wenn am `tag` die Frist ungenützt verstrichen ist; `antrag`: Tag, an dem der
    Antrag samt Unterlagen eingebracht wurde. Ein erst nach Fristende eingebrachter Antrag ändert nichts (die Frist ist ungenützt verstrichen).
    `none` vor 2009 und für einen Tag vor der Aufforderung. Berührt die Frist die Zeit vom 22. März bis 30. April 2020 (§ 1 Abs 1
    COVID-19-VwBG, BGBl. I Nr. 16/2020: unterbrochen, Neubeginn am 1. Mai), ist ein sonstiges `ja` offen, solange der Tag oder der Antrag
    nicht nach den acht Wochen ab dem 1. Mai liegt. -/
def amtswegigeFestsetzung (k : Fristkalender) (stichtag tag : Datum) (antrag : Option Datum) : Option Wertung :=
  if Datum.lt tag stichtag then none
  else (aufforderungEnde k stichtag).map fun e =>
    let w := (e.rechtzeitig tag.toTag).nicht.und (match antrag with
      | none => .ja
      | some a => (e.rechtzeitig a.toTag).nicht)
    let grenze := Regel.avg33.ende k (Grundlagen.GrundverkehrFrist.covidNeubeginn.toTag + 56)
    if w = .ja ∧ Grundlagen.GrundverkehrFrist.beruehrt2020 stichtag (stichtag.plusTage 56) = true ∧
        (grenze.rechtzeitig tag.toTag ≠ .nein ∨ antrag.any (fun a => decide (grenze.rechtzeitig a.toTag ≠ .nein)) = true) then .offen
    else w

/-! ## Sätze -/

theorem tirawg_befristung_grenze :
    befristungZulaessig ⟨2021, 11, 30⟩ (some 60) = some true ∧ befristungZulaessig ⟨2021, 11, 30⟩ (some 61) = some false ∧
      befristungZulaessig ⟨2021, 12, 1⟩ (some 120) = some true ∧ befristungZulaessig ⟨2021, 12, 1⟩ (some 121) = some false ∧
      befristungZulaessig ⟨2026, 1, 1⟩ none = some false ∧ befristungZulaessig ⟨2008, 12, 31⟩ (some 12) = none := by
  decide

theorem tir_genehmigung_beispiele :
    genehmigung .ja .ja = .ja ∧ genehmigung .nein .offen = .nein ∧ genehmigung .ja .offen = .offen := by
  decide

theorem bericht_kurze_befristung :
    berichtFaellig ⟨2022, 1, 1⟩ 60 3 = some .ja ∧ berichtFaellig ⟨2022, 1, 1⟩ 60 6 = some .offen ∧
      berichtFaellig ⟨2022, 1, 1⟩ 120 8 = some .ja ∧ berichtFaellig ⟨2022, 1, 1⟩ 120 5 = some .nein ∧
      berichtFaellig ⟨2020, 1, 1⟩ 60 3 = none := by
  decide

/-- Aufforderung am 2. März 2026: acht Wochen später ist der 27. April. -/
theorem aufforderung_ende :
    amtswegigeFestsetzung Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ none = some .nein ∧
      amtswegigeFestsetzung Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ none = some .ja ∧
      amtswegigeFestsetzung Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ (some ⟨2026, 4, 27⟩) = some .nein ∧
      amtswegigeFestsetzung Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ (some ⟨2026, 4, 28⟩) = some .ja ∧
      amtswegigeFestsetzung Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ none = none ∧
      amtswegigeFestsetzung Grundlagen.Fristende.kalender2026 ⟨2008, 3, 2⟩ ⟨2008, 6, 1⟩ none = none := by
  decide +kernel

/-- Aufforderung am 10. März 2020: Am 11. Mai ist offen, ob von Amts wegen festzusetzen ist; nach den acht Wochen ab dem 1. Mai ja.
Aufforderung am 13. Jänner 2020 (Fristende vor dem 22. März) ist nicht berührt. -/
theorem festsetzung_2020 :
    amtswegigeFestsetzung Grundlagen.Fristende.kalender2026 ⟨2020, 3, 10⟩ ⟨2020, 5, 11⟩ none = some .offen ∧
      amtswegigeFestsetzung Grundlagen.Fristende.kalender2026 ⟨2020, 3, 10⟩ ⟨2020, 7, 1⟩ none = some .ja ∧
      amtswegigeFestsetzung Grundlagen.Fristende.kalender2026 ⟨2020, 3, 10⟩ ⟨2020, 7, 1⟩ (some ⟨2020, 6, 1⟩) = some .offen ∧
      amtswegigeFestsetzung Grundlagen.Fristende.kalender2026 ⟨2020, 1, 13⟩ ⟨2020, 3, 20⟩ none = some .ja := by
  decide +kernel

end AustrianLawLean.TirAWG.Tarif
