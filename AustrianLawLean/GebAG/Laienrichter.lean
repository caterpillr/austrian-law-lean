import AustrianLawLean.GebAG.Zeuge
import AustrianLawLean.GebAG.Frist
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Gebühren der Geschworenen und Schöffen (§§ 55 bis 58 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer 10002337), geltende Fassung am 29. Dezember 2026. § 55 (`NOR12037761`), § 56
(`NOR12037762`), § 57 (`NOR12037763`), § 58 (`NOR40162298`). § 18 Abs 1 Z 1 wie in `GebAG.Zeuge`.

Zitate:
* **§ 55 Abs 1 GebAG:** „Die Geschworenen und Schöffen haben Anspruch auf Ersatz der Reise- und Aufenthaltskosten sowie auf Entschädigung für
  Zeitversäumnis entsprechend den für Zeugen geltenden Bestimmungen, wobei sich der im § 18 Abs. 1 Z 1 genannte Betrag um die Hälfte erhöht.“
* **§ 55 Abs 2 GebAG:** „Einem Arbeitnehmer gebührt, falls ihm Lohn oder Gehalt entgeht, als Entschädigung für Zeitversäumnis auch der auf den
  Arbeitgeber und den Arbeitnehmer für diese Zeit entfallende Beitrag zur Sozialversicherung und Arbeitslosenversicherung. Der Arbeitgeber hat die
  Höhe dieser Beträge zu bescheinigen. Der Arbeitnehmer hat diese Beträge dem Arbeitgeber abzuführen.“
* **§ 56 GebAG:** „Wo dieses Bundesgesetz von der Vernehmung des Zeugen oder von der Beweisaufnahme spricht, tritt an die Stelle dieser Begriffe die
  Teilnahme der Geschworenen oder Schöffen an der Hauptverhandlung oder Sitzung.“
* **§ 57 GebAG:** „Kommen Geschworene oder Schöffen ihren Pflichten nicht nach, so haben sie keinen Anspruch auf eine Gebühr.“
* **§ 58 GebAG:** „Gegen die Bestimmung der Gebühr kann nur der Geschworene oder Schöffe die Beschwerde an das Bundesverwaltungsgericht erheben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gelesen: §§ 69 und 69a, Art 4 BGBl. Nr. 623/1994. §§ 55 bis 57 in dieser Fassung seit dem 1. 1. 1995, § 58 (Beschwerde an das
Bundesverwaltungsgericht) seit dem 1. 7. 2014; davor `none`. Die Beträge folgen `GebAG.Zeuge` (vor 2002 `none`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Frühjahr 2020:** Wie beim Gebührenantrag der Sachverständigen rechnet § 2 1. COVID-19-JuBG die Zeit vom 22. März bis 30. April 2020 nicht
  ein; ob der Antrag darunter fällt, ist nicht entschieden (`offen` bis zum verlängerten Ende).
* **Frist für den Antrag:** § 55 verweist auf die Bestimmungen für Zeugen „entsprechend“, § 56 ersetzt die Vernehmung durch die Teilnahme. Das
  Modell wendet die 14 Tage des § 19 Abs 1 an (**Lesart**).

## Befunde

* **Die Pauschale der Laienrichter ist um die Hälfte höher als die der Zeugen (`pauschale_um_die_haelfte`):** ab 2024 30,90 statt 20,60 Euro je
  begonnene Stunde.
* **Ohne bescheinigten Vermögensnachteil gibt es nichts für die Zeit** (§ 3 Abs 1 Z 2, § 18 Abs 2 über § 55 Abs 1).
* **Statt der Pauschale zählt der Verdienstentgang, wenn er konkret berechnet wird (`einkommen_statt_pauschale`).**
* **Wer seinen Pflichten nicht nachkommt, bekommt nichts (`pflichtverletzung_nichts`).**

## Nicht modelliert

* Die Beschwerdefrist zu § 58 und die Fristen des § 52 Abs 3 und 4.
* Reise- und Aufenthaltskosten (nach den Zeugenbestimmungen, `AustrianLawLean.GebAG.Zeuge`), bei Arbeitnehmern mit Lohnentgang der
  Verdienstersatz samt den Beiträgen nach § 55 Abs 2 (**Lesart**, dass die Beiträge den Verdienstersatz ergänzen, nicht die Pauschale),
  die Stellvertreter- und Haushaltshilfekosten (§ 18 Abs 1 Z 2 lit c und d, als Betrag einzugeben), die Zuständigkeit für die Bestimmung (§§ 20, 21) und § 64 (Verordnungsermächtigung).
* Beträge für Tätigkeiten vor dem 1. 1. 2002 (`none`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55 bis 58 GebAG (Geschworene und Schöffen) | `pauschale_um_die_haelfte`, `pflichtverletzung_nichts`

namespace AustrianLawLean.GebAG.Laienrichter

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)

/-! ## Geltungsbeginn -/

/-- **§ 55 Abs 1:** die um die Hälfte erhöhte Pauschale je Stunde in Cent, ungerundet; gerundet wird der Gebührenbetrag (§ 20 Abs 3). -/
def pauschaleJeStunde (beginn : Tag) : Option Nat :=
  (Zeuge.stufeAm beginn).map (fun s => Zeuge.betrag s .zeit * 3 / 2)

/-- **§ 55 Abs 1:** ab 2024 30,90 Euro je begonnene Stunde, ab 1. 7. 2007 21,30, gegenüber 20,60 und 14,20 Euro der Zeugen. -/
theorem pauschale_um_die_haelfte :
    pauschaleJeStunde (tagNr 2024 1 1) = some 3090 ∧ Zeuge.betrag .ab2024 .zeit = 2060 ∧
    pauschaleJeStunde (tagNr 2023 12 31) = some 2130 ∧ pauschaleJeStunde (tagNr 2001 12 31) = none := by decide

/-- Ergebnis der Entschädigung für Zeitversäumnis eines Laienrichters. -/
inductive Zeitergebnis where
  /-- Keine Entschädigung: Pflichtverletzung (§ 57) oder kein bescheinigter Vermögensnachteil. -/
  | nichts
  /-- Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Der bescheinigte Betrag liegt unter der Pauschale; ob er anstelle der Pauschale gebührt, ist offen (wie bei `Zeuge.zeit`). -/
  | offen (konkretCent pauschaleCent : Nat)
  /-- Nicht gerechnet: vor 2002, oder ein Arbeitnehmer mit Lohnentgang (Verdienstersatz samt Beiträgen nach § 55 Abs 2). -/
  | nichtGerechnet
  deriving DecidableEq, Repr

/-- **§§ 55 bis 57:** Entschädigung für Zeitversäumnis: die erhöhte Pauschale je begonnene Stunde (§ 55 Abs 1) oder, wenn verlangt und
    bescheinigt, der tatsächlich entgangene Verdienst bzw. das entgangene Einkommen (§ 18 Abs 1 Z 2 über § 55 Abs 1, etwa bei selbständig
    Erwerbstätigen), jeweils auf volle 10 Cent gerundet. `konkreterSchadenCent`: bescheinigter Betrag (§ 18 Abs 2), `none`: nicht bescheinigt,
    dann bleibt es bei der Pauschale. Nichts bei Pflichtverletzung (§ 57) und ohne bescheinigten Vermögensnachteil (§ 3 Abs 1 Z 2 und § 18
    Abs 2). Entgeht einem Arbeitnehmer Lohn oder Gehalt, ist nichts gerechnet: die Beiträge nach § 55 Abs 2 sind nicht modelliert.

@key 10002337/p55/abs1
@key 10002337/p57
@nicht-modelliert 10002337/p55/abs2: die Beiträge zur Sozial- und Arbeitslosenversicherung neben dem Lohnentgang rechnet das Modell nicht -/
def zeitentschaedigung (beginn : Tag) (pflichtenErfuellt nachteilBescheinigt arbeitnehmerMitLohnentgang : Bool) (wahl : Zeuge.Zeitwahl)
    (konkreterSchadenCent : Option Nat) (minuten : Nat) : Zeitergebnis :=
  if !pflichtenErfuellt || !nachteilBescheinigt then .nichts
  else if arbeitnehmerMitLohnentgang then .nichtGerechnet
  else match pauschaleJeStunde beginn with
    | none => .nichtGerechnet
    | some satz =>
      let p := Zeuge.runde10 (satz * Zeuge.begonneneStunden minuten)
      match wahl, konkreterSchadenCent with
      | .konkret, some c => if c < p then .offen (Zeuge.runde10 c) p else .betrag (Zeuge.runde10 c)
      | _, _ => .betrag p

/-- **§ 57:** Pflichtverletzung, keine Gebühr. -/
theorem pflichtverletzung_nichts (t : Tag) (b a : Bool) (w : Zeuge.Zeitwahl) (k : Option Nat) (m : Nat) :
    zeitentschaedigung t false b a w k m = .nichts := rfl

example : zeitentschaedigung (tagNr 2026 1 1) true true false .pauschale none 90 = .betrag 6180 ∧
    zeitentschaedigung (tagNr 2026 1 1) true true true .pauschale none 90 = .nichtGerechnet ∧
    zeitentschaedigung (tagNr 2026 1 1) true true false .pauschale none 0 = .betrag 0 ∧
    zeitentschaedigung (tagNr 2006 1 1) true true false .pauschale none 120 = .betrag 3630 ∧
    zeitentschaedigung (tagNr 2001 1 1) true true false .pauschale none 60 = .nichtGerechnet := by decide

/-- Selbständig Erwerbstätige können statt der Pauschale das entgangene Einkommen verlangen; liegt es darunter, ist es offen. -/
theorem einkommen_statt_pauschale :
    zeitentschaedigung (tagNr 2026 1 1) true true false .konkret (some 20000) 90 = .betrag 20000 ∧
    zeitentschaedigung (tagNr 2026 1 1) true true false .konkret (some 6180) 90 = .betrag 6180 ∧
    zeitentschaedigung (tagNr 2026 1 1) true true false .konkret (some 6170) 90 = .offen 6170 6180 ∧
    zeitentschaedigung (tagNr 2026 1 1) true true false .konkret none 90 = .betrag 6180 ∧
    zeitentschaedigung (tagNr 2026 1 1) true true false .pauschale (some 20000) 90 = .betrag 6180 := by decide

/-- Ohne bescheinigten Vermögensnachteil gibt es keine Entschädigung für Zeitversäumnis. -/
example : zeitentschaedigung (tagNr 2026 1 1) true false false .konkret (some 20000) 90 = .nichts := by decide

/-- §§ 55 bis 57 in dieser Fassung seit dem 1. 1. 1995, § 58 seit dem 1. 7. 2014. -/
def inkraftLaienrichter : Tag := tagNr 1995 1 1
def inkraftBeschwerde : Tag := tagNr 2014 7 1

/-- **§ 55 mit § 19 Abs 1 (Lesart):** Ist der Antrag rechtzeitig? 14 Tage ab der Teilnahme (§ 56); im Frühjahr 2020 bis zum verlängerten Ende
    `offen`. `none` vor 1995 oder bei unmöglicher Eingabe.

@key 10002337/p56/t1 -/
def rechtzeitig (k : Fristkalender) (teilnahme : Tag) (einbringung : Frist.Einbringung) : Option Wertung :=
  if teilnahme < inkraftLaienrichter then none
  else
    let hemmung := (Grundlagen.HemmungFruehjahr2020.ende Grundlagen.Fristende.Regel.avg33 k teilnahme
      (Frist.rechnerischesEnde teilnahme false)).spaet
    let neubeginn := Grundlagen.GerichtsfristFruehjahr2020.letzterTag
      (fun a => Grundlagen.Fristende.Regel.zpo126.verschiebe k false (Frist.rechnerischesEnde a false)) teilnahme
    let verlaengert := Nat.max hemmung neubeginn
    match Frist.rechtzeitig k teilnahme false einbringung, Frist.massgeblicherTag einbringung with
    | some .nein, some t => if t ≤ verlaengert ∧ teilnahme ≤ Grundlagen.HemmungFruehjahr2020.bis then some .offen else some .nein
    | r, _ => r

example : rechtzeitig Frist.kal (tagNr 2026 12 7) (.ueberreicht (tagNr 2026 12 21)) = some .ja ∧
    rechtzeitig Frist.kal (tagNr 2026 12 7) (.ueberreicht (tagNr 2026 12 22)) = some .nein ∧
    rechtzeitig Frist.kal (tagNr 2020 3 16) (.ueberreicht (tagNr 2020 4 20)) = some .offen ∧
    rechtzeitig Frist.kal (tagNr 1994 12 31) (.ueberreicht (tagNr 1995 1 1)) = none := by decide

/-- Wer die Bestimmung der Gebühr bekämpfen will (§ 58). -/
inductive Person where
  | laienrichter
  | revisor
  | verfahrenspartei
  deriving DecidableEq, Repr

/-- **§ 58:** Beschwerde an das Bundesverwaltungsgericht gegen die Bestimmung kann nur die oder der Geschworene oder Schöffe erheben.

@key 10002337/p58/t1 -/
def beschwerdeBefugt (bestimmung : Tag) (p : Person) : Option Bool :=
  if bestimmung < inkraftBeschwerde then none
  else some (match p with
    | .laienrichter => true
    | .revisor => false
    | .verfahrenspartei => false)

example : beschwerdeBefugt (tagNr 2026 1 1) .laienrichter = some true ∧ beschwerdeBefugt (tagNr 2026 1 1) .revisor = some false ∧
    beschwerdeBefugt (tagNr 2026 1 1) .verfahrenspartei = some false ∧ beschwerdeBefugt (tagNr 2014 6 30) .laienrichter = none := by decide

end AustrianLawLean.GebAG.Laienrichter
