import AustrianLawLean.VbgStrG.Umgebungslaerm
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Burgenländisches Straßengesetz 2005: Bestimmung des Straßenverlaufes (§ 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000352, § 6 `LBG40020483` (seit 22. 12. 2018, LGBl. Nr. 80/2018), Abruf
30. 12. 2026. Frühere Fassung: `LBG40005843` (1. 10. 2005 bis 21. 12. 2018), dieselben Absätze 1 bis 4 ohne Abs 3a.

Zitate (RIS):
* **§ 6 Abs 1 Satz 1:** „Vor dem Bau einer neuen Straße und vor der Umlegung von Teilen einer bestehenden Straße, wenn dabei die Straßenachse von ihrem früheren Verlauf um mehr als 25 m abweicht, hat die Straßenverwaltung den Straßenverlauf nach den Erfordernissen des Verkehrs durch Festlegung der Straßenachse in horizontaler Lage planlich darzustellen und schriftlich zu erläutern.“
* **§ 6 Abs 2:** „Die Planunterlagen und Erläuterungen sind bei der zuständigen Behörde und den berührten Gemeinden im Rahmen eines Anhörungsverfahrens sechs Wochen lang zur öffentlichen Einsicht aufzulegen, und bei Landesstraßen gleichzeitig der Burgenländischen Landesumweltanwaltschaft zu übermitteln. Zeit und Ort der Auflage sind gleichzeitig durch Anschlag an der jeweiligen Amtstafel kundzumachen. Bei Landesstraßen hat auch eine Kundmachung durch eine einmalige Veröffentlichung im Landesamtsblatt für das Burgenland zu erfolgen.“
* **§ 6 Abs 3:** „Innerhalb dieser Auflagefrist kann jeder, der berechtigte Interessen glaubhaft macht, schriftlich eine Äußerung bei jener Gemeinde einbringen, auf deren Gebiet sich die Äußerung bezieht. Bezüglich der Landesstraßen sind die berührten Gemeinden zu hören; diese haben eingelangte Äußerungen binnen acht Tagen nach Ablauf der Auflagefrist gesammelt der Landesregierung zu übermitteln.“
* **§ 6 Abs 3a:** „Das Anhörungsverfahren gemäß Abs. 2 kann entfallen, wenn die Verlegung der Straße im Zusammenhang mit einem Straßenbauvorhaben des Bundes erforderlich ist und in dem Genehmigungsverfahren für die Bundesstraße die Verlegung der Landes-, Gemeinde- oder Privatstraße dargestellt und die Öffentlichkeit eingebunden wurde.“
* **§ 6 Abs 4 Satz 2:** „Subjektive Rechte werden dadurch nicht begründet.“

## Rechtsprechung

RIS-Normsuche vom 30. 12. 2026 in den Rechtssätzen von VwGH, VfGH und LVwG (`LStG Bgld 2005 §6`): kein Treffer.

## Geltungsbeginn

Das Gesetz gilt seit 1. 10. 2005 (§ 43 Abs 1); für frühere Tage gibt das Modell `none`. Abs 3a gibt es seit 22. 12. 2018; davor
kannte § 6 diese Ausnahme nicht. Maßgeblich ist der Tag, an dem die Auflage beginnt (**Lesart**).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **„sechs Wochen lang“:** Ob der erste Tag der Auflage mitzählt, sagt der Text nicht: Bei genau 42 Kalendertagen ist die Antwort offen.
  Eine längere Auflage wird als ausreichend gelesen (**Lesart**).
* **Acht Tage der Gemeinde:** Ob das Ende an einem freien Tag rückt, sagt das Gesetz nicht.
* **Frühjahr 2020:** Ob §§ 1 und 6 COVID-19-VwBG die Auflagefrist und die acht Tage erfassen, ist nicht entschieden; nach dem
  rechnerischen Ende ist die Antwort bis zum spätesten verlängerten Ende `offen` (Nichteinrechnung nach § 2 oder Neubeginn am
  1. Mai 2020 nach § 1 Abs 1, je mit freiem Tag).

## Befunde

* **Mehr als 25 Meter (`umlegung_ueber_25m`):** Bei Straßen nach diesem Gesetz (keine Bundesstraßen, § 1 Abs 1) ist der Verlauf
  einer Umlegung erst darzustellen, wenn die Achse um mehr als 25 m abweicht; bei genau 25 m nicht. Bei einem Neubau ist er immer
  darzustellen. Die Anhörung dazu darf im Fall des Abs 3a entfallen. Daneben kann nach § 7 Abs 2a Satz 2 ein nochmaliges
  Anhörungsverfahren entfallen (nach Umweltprüfung); diesen zweiten Grund prüft dieses Modul nicht.

## Nicht modelliert

* @nicht-modelliert 20000352/p6/abs1/satz2: Bedachtnahme auf §§ 7 und 8, Wirtschaftlichkeit und andere Belange (Abwägung).
* @nicht-modelliert 20000352/p6/abs4/satz1: Bedachtnahme auf die Anhörung bei der Verordnung nach § 4 Abs 5 (ohne Maß).
* @nicht-modelliert 20000352/p6/abs4/satz2: Aus der Anhörung entstehen keine subjektiven Rechte; das Modell rechnet keinen Anspruch
  daraus.
* Ob Übermittlung und Kundmachung „gleichzeitig“ geschehen (§ 6 Abs 2), die Anhörung der Gemeinden selbst und ob alle eingelangten Äußerungen gesammelt
  übermittelt werden (Abs 3 Satz 2).
* § 7 Abs 2a Satz 2 (nochmaliges Anhörungsverfahren nach einer Umweltprüfung kann entfallen).
-/

-- Modultabelle: § 6 Burgenländisches Straßengesetz 2005 (Straßenverlauf, Auflage, Äußerungen) | `umlegung_ueber_25m`, `aeusserung_in_der_frist`

namespace AustrianLawLean.BgldStrG.Verlauf

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.GrundverkehrFrist
open AustrianLawLean.VbgStrG.Umgebungslaerm (bisSpaetestens)

/-- Beginn der Geltung (§ 43 Abs 1). -/
def inKraft : Datum := ⟨2005, 10, 1⟩

/-- Wert nur ab dem 1. 10. 2005. -/
def seit {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt inKraft then none else some x

/-- Art des Vorhabens. -/
inductive Vorhaben where
  /-- Bau einer neuen Straße. -/
  | neubau
  /-- Umlegung von Teilen einer bestehenden Straße; Abweichung der Achse in Zentimetern. -/
  | umlegung (abweichungCm : Nat)
  deriving DecidableEq, Repr

/-- **§ 6 Abs 1 Satz 1**: Ist der Verlauf vor dem Bau darzustellen und zu erläutern (und danach aufzulegen)?
    Vorausgesetzt ist eine Straße, die das Gesetz erfasst (keine Bundesstraße, § 1 Abs 1).
    @key 20000352/p6/abs1/satz1 -/
def darstellungNoetig (stichtag : Datum) (v : Vorhaben) : Option Bool :=
  seit stichtag (match v with
    | .neubau => true
    | .umlegung cm => decide (2500 < cm))

/-- **Umlegung erst ab mehr als 25 m**: Für jede Abweichung in Zentimetern ist die Darstellung genau dann nötig, wenn sie 2500
    übersteigt. -/
theorem umlegung_ueber_25m (tag : Datum) (h : tag.lt inKraft = false) (cm : Nat) :
    darstellungNoetig tag (.umlegung cm) = some true ↔ 2500 < cm := by
  simp [darstellungNoetig, seit, h]

/-- Fassungsbeginn des Abs 3a (LGBl. Nr. 80/2018). -/
def abs3aSeit : Datum := ⟨2018, 12, 22⟩

/-- **§ 6 Abs 3a**: Darf das Anhörungsverfahren nach Abs 3a entfallen („kann“, keine Pflicht; `nein` heißt nur: nicht nach Abs 3a,
    § 7 Abs 2a Satz 2 ist ein weiterer Grund)? Erforderlich wegen eines Bundesstraßenvorhabens, im
    Verfahren des Bundes dargestellt und die Öffentlichkeit eingebunden. Vor dem 22. 12. 2018 gab es die Ausnahme nicht (`nein`).
    @key 20000352/p6/abs3a -/
def anhoerungDarfEntfallen (beginn : Datum) (erforderlich dargestellt eingebunden : Wertung) : Option Wertung :=
  seit beginn (if beginn.lt abs3aSeit then .nein
    else Wertung.und erforderlich (Wertung.und dargestellt eingebunden))

/-- Dauer der Auflage: mindestens sechs Wochen. Bei genau 42 Kalendertagen ist offen, ob der erste Tag zählt. -/
def sechsWochen (beginn ende : Datum) : Wertung :=
  let ziel := beginn.plusTage 42
  if ziel.le ende then .ja else if ende.folgetag == ziel then .offen else .nein

/-- Die Schritte der Kundmachung nach § 6 Abs 2. -/
structure Auflage where
  landesstrasse : Bool
  /-- Bei der zuständigen Behörde und den berührten Gemeinden aufgelegt. -/
  beiBehoerdeUndGemeinden : Bool
  anschlagAmtstafel : Bool
  /-- Bei Landesstraßen: an die Landesumweltanwaltschaft übermittelt. -/
  anUmweltanwaltschaft : Bool
  /-- Bei Landesstraßen: einmal im Landesamtsblatt veröffentlicht. -/
  imAmtsblatt : Bool

/-- **§ 6 Abs 2**: Entspricht die Auflage den genannten Schritten und der Dauer? Gleichzeitigkeit prüft das Modell nicht.
    @key 20000352/p6/abs2 -/
def auflageEntspricht (a : Auflage) (beginn ende : Datum) : Option Wertung :=
  seit beginn (Wertung.und
    (Wertung.ofBool (a.beiBehoerdeUndGemeinden && a.anschlagAmtstafel &&
      (!a.landesstrasse || (a.anUmweltanwaltschaft && a.imAmtsblatt))))
    (sechsWochen beginn ende))

/-- Eine Äußerung zum Straßenverlauf. -/
structure Aeusserung where
  /-- Berechtigte Interessen glaubhaft gemacht. -/
  interesse : Wertung
  schriftlich : Bool
  /-- Bei der Gemeinde eingebracht, auf deren Gebiet sie sich bezieht. -/
  richtigeGemeinde : Bool

/-- Das späteste verlängerte Ende einer Auflage, die ins Frühjahr 2020 fällt: Nichteinrechnung (§ 2 COVID-19-VwBG) oder Neubeginn
    am 1. Mai 2020 (§ 1 Abs 1), je mit freiem Tag. -/
def spaetestes2020 (beginn ende : Datum) : Ende :=
  AustrianLawLean.Grundlagen.GrundverkehrFrist.endeAvgOderArt5 (spaeter (verlaengertAntrag beginn ende) (covidNeubeginn.plusTage (ende.toTag - beginn.toTag)))

/-- **§ 6 Abs 3 Satz 1**: Besteht für diese Äußerung am `tag` das Recht nach Abs 3? `nein` heißt nur, dass Abs 3 es nicht gibt; ob die
    Behörde sie trotzdem beachten darf, regelt die Stelle nicht. Endet die Auflage an einem freien Tag, ist der nächste Werktag
    `offen` (ob das Ende rückt, sagt das Gesetz nicht). Nach dem Ende bleibt es wegen Frühjahr 2020 bis zum
    verlängerten Ende `offen`, wenn die Auflage in diese Zeit fällt. `ende` ist das Ende einer ordnungsgemäßen Auflage (die Dauer
    prüft `auflageEntspricht`). `none` für eine Auflage vor dem 1. 10. 2005.
    @key 20000352/p6/abs3/satz1 -/
def aeusserungsrecht (k : Fristkalender) (a : Aeusserung) (beginn ende tag : Datum) : Option Wertung :=
  let form := Wertung.und a.interesse (Wertung.ofBool (a.schriftlich && a.richtigeGemeinde && beginn.le tag))
  seit beginn (Wertung.und form
    (offenBis (bisSpaetestens k ende tag) (beruehrt2020 beginn ende) (spaetestes2020 beginn ende) tag))

/-- **Innerhalb der Auflage** hängt das Recht einer schriftlichen Äußerung bei der richtigen Gemeinde nur noch am Interesse. -/
theorem aeusserung_in_der_frist (k : Fristkalender) (i : Wertung) (beginn ende tag : Datum) (hk : beginn.lt inKraft = false)
    (hb : beginn.le tag = true) (he : bisSpaetestens k ende tag = .ja) :
    aeusserungsrecht k ⟨i, true, true⟩ beginn ende tag = some i := by
  cases i <;> simp [aeusserungsrecht, seit, offenBis, hk, hb, he, Wertung.und, Wertung.ofBool]

/-- **§ 6 Abs 3 Satz 2**: Haben die Gemeinden die Äußerungen binnen acht Tagen nach Ablauf der Auflage an die Landesregierung
    übermittelt? Nur für Landesstraßen geregelt (`none` sonst). Solange die Auflage nach der Verschiebung noch laufen kann, ist die
    Antwort `offen` („nach Ablauf“). Rückt das Ende an einem freien Tag oder wegen Frühjahr 2020, beginnen auch die acht Tage
    später: bis dahin `offen`.
    @key 20000352/p6/abs3/satz2 -/
def weiterleitung (k : Fristkalender) (landesstrasse : Bool) (beginn ende tag : Datum) : Option Wertung :=
  if landesstrasse && !beginn.lt inKraft then
    let gerueckt := ende.plusTage ((Regel.zivilrecht.ende k ende.toTag).spaet - ende.toTag)
    let frist := match bisSpaetestens k (ende.plusTage 8) tag with
      | .nein => if bisSpaetestens k (gerueckt.plusTage 8) tag == .nein then .nein else .offen
      | x => if tag.le gerueckt then .offen else x
    let auflage := if beruehrt2020 beginn ende then Datum.ofTag (spaetestes2020 beginn ende).spaet else ende
    let acht := if beruehrt2020 ende (ende.plusTage 8) then
      spaeter (auflage.plusTage 8)
        (spaeter (verlaengertAntrag ende (ende.plusTage 8)) (covidNeubeginn.plusTage 8)) else auflage.plusTage 8
    some (offenBis frist (beruehrt2020 beginn ende || beruehrt2020 ende (ende.plusTage 8)) (AustrianLawLean.Grundlagen.GrundverkehrFrist.endeAvgOderArt5 acht) tag)
  else none

/-! ## Beispiele -/

def auflageBeginn : Datum := ⟨2025, 3, 3⟩
def auflageEnde : Datum := ⟨2025, 4, 14⟩

example : darstellungNoetig auflageBeginn .neubau = some true ∧ darstellungNoetig auflageBeginn (.umlegung 2500) = some false ∧
    darstellungNoetig auflageBeginn (.umlegung 2501) = some true ∧ darstellungNoetig ⟨2005, 9, 30⟩ .neubau = none := by decide
example : darstellungNoetig auflageBeginn (.umlegung 3000) = some true :=
  (umlegung_ueber_25m _ (by decide) 3000).2 (by decide)

example : anhoerungDarfEntfallen auflageBeginn .ja .ja .ja = some .ja ∧ anhoerungDarfEntfallen auflageBeginn .ja .ja .nein = some .nein ∧
    anhoerungDarfEntfallen auflageBeginn .ja .offen .ja = some .offen ∧
    anhoerungDarfEntfallen ⟨2018, 12, 21⟩ .ja .ja .ja = some .nein ∧ anhoerungDarfEntfallen ⟨2018, 12, 22⟩ .ja .ja .ja = some .ja ∧
    anhoerungDarfEntfallen ⟨2005, 9, 30⟩ .ja .ja .ja = none := by decide

/-- Eine vollständige Auflage für eine Landesstraße. -/
def musterAuflage : Auflage := ⟨true, true, true, true, true⟩

example : auflageEntspricht musterAuflage auflageBeginn auflageEnde = some .ja ∧
    auflageEntspricht musterAuflage auflageBeginn ⟨2025, 4, 13⟩ = some .offen ∧
    auflageEntspricht musterAuflage auflageBeginn ⟨2025, 4, 12⟩ = some .nein ∧
    auflageEntspricht { musterAuflage with imAmtsblatt := false } auflageBeginn auflageEnde = some .nein ∧
    auflageEntspricht { musterAuflage with anUmweltanwaltschaft := false } auflageBeginn auflageEnde = some .nein ∧
    auflageEntspricht { musterAuflage with landesstrasse := false, anUmweltanwaltschaft := false, imAmtsblatt := false }
      auflageBeginn auflageEnde = some .ja ∧
    auflageEntspricht { musterAuflage with anschlagAmtstafel := false } auflageBeginn auflageEnde = some .nein ∧
    auflageEntspricht { musterAuflage with beiBehoerdeUndGemeinden := false } auflageBeginn auflageEnde = some .nein ∧
    auflageEntspricht musterAuflage ⟨2005, 1, 1⟩ ⟨2005, 3, 1⟩ = none := by decide +kernel

/-- Schriftlich, bei der richtigen Gemeinde, mit Interesse. -/
def musterAeusserung : Aeusserung := ⟨.ja, true, true⟩

example : aeusserungsrecht (argKalender .offen) musterAeusserung auflageBeginn auflageEnde ⟨2025, 4, 14⟩ = some .ja ∧
    aeusserungsrecht (argKalender .offen) musterAeusserung auflageBeginn auflageEnde ⟨2025, 4, 15⟩ = some .nein ∧
    aeusserungsrecht (argKalender .offen) musterAeusserung auflageBeginn auflageEnde ⟨2025, 3, 2⟩ = some .nein ∧
    aeusserungsrecht (argKalender .offen) { musterAeusserung with interesse := .nein } auflageBeginn auflageEnde ⟨2025, 4, 1⟩ = some .nein ∧
    aeusserungsrecht (argKalender .offen) { musterAeusserung with schriftlich := false } auflageBeginn auflageEnde ⟨2025, 4, 1⟩ = some .nein ∧
    aeusserungsrecht (argKalender .offen) { musterAeusserung with richtigeGemeinde := false } auflageBeginn auflageEnde ⟨2025, 4, 1⟩ = some .nein ∧
    aeusserungsrecht (argKalender .offen) musterAeusserung ⟨2005, 1, 1⟩ ⟨2005, 3, 1⟩ ⟨2005, 2, 1⟩ = none := by decide +kernel
-- Auflage im Frühjahr 2020: nach dem Ende bleibt es eine Zeit lang offen.
example : aeusserungsrecht (argKalender .offen) musterAeusserung ⟨2020, 3, 2⟩ ⟨2020, 4, 13⟩ ⟨2020, 4, 14⟩ = some .offen ∧
    aeusserungsrecht (argKalender .offen) musterAeusserung ⟨2020, 3, 2⟩ ⟨2020, 4, 13⟩ ⟨2020, 9, 1⟩ = some .nein := by decide +kernel
example : aeusserungsrecht (argKalender .offen) musterAeusserung auflageBeginn auflageEnde ⟨2025, 4, 1⟩ = some .ja :=
  aeusserung_in_der_frist (argKalender .offen) .ja _ _ _ (by decide) (by decide) (by decide +kernel)

-- Auflage vom 10. Februar bis 23. März 2020: Bei Neubeginn am 1. Mai kann sie bis Mitte Juni laufen, die acht Tage noch länger.
example : aeusserungsrecht (argKalender .offen) musterAeusserung ⟨2020, 2, 10⟩ ⟨2020, 3, 23⟩ ⟨2020, 5, 15⟩ = some .offen ∧
    weiterleitung (argKalender .offen) true ⟨2020, 2, 10⟩ ⟨2020, 3, 23⟩ ⟨2020, 5, 9⟩ = some .offen ∧
    weiterleitung (argKalender .offen) true ⟨2020, 2, 10⟩ ⟨2020, 3, 23⟩ ⟨2020, 9, 1⟩ = some .nein := by decide +kernel

-- Endet die Auflage an einem Sonntag (13. April 2025), ist der Montag offen.
example : aeusserungsrecht (argKalender .offen) musterAeusserung auflageBeginn ⟨2025, 4, 13⟩ ⟨2025, 4, 14⟩ = some .offen ∧
    aeusserungsrecht (argKalender .offen) musterAeusserung auflageBeginn ⟨2025, 4, 13⟩ ⟨2025, 4, 15⟩ = some .nein := by decide +kernel

-- Acht Tage nach dem 14. April 2025 enden am 22. April.
example : weiterleitung (argKalender .offen) true auflageBeginn auflageEnde ⟨2025, 4, 22⟩ = some .ja ∧
    weiterleitung (argKalender .offen) true auflageBeginn auflageEnde ⟨2025, 4, 23⟩ = some .nein ∧
    weiterleitung (argKalender .offen) false auflageBeginn auflageEnde ⟨2025, 4, 22⟩ = none ∧
    weiterleitung (argKalender .offen) true auflageBeginn auflageEnde ⟨2025, 4, 14⟩ = some .offen := by decide +kernel
-- Die Auflage endet am Samstag, 1. März 2025: Acht Tage ab dem gerückten Ende (3. März) reichen bis zum 11. März.
example : weiterleitung (argKalender .offen) true ⟨2025, 1, 18⟩ ⟨2025, 3, 1⟩ ⟨2025, 3, 11⟩ = some .offen ∧
    weiterleitung (argKalender .offen) true ⟨2025, 1, 18⟩ ⟨2025, 3, 1⟩ ⟨2025, 3, 12⟩ = some .nein := by decide +kernel

end AustrianLawLean.BgldStrG.Verlauf
