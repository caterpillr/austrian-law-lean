import AustrianLawLean.NAG.Titel
import AustrianLawLean.NAG.Voraussetzungen

/-!
# Rot-Weiß-Rot – Karte und Karte plus (§§ 41, 41a NAG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. NAG § 41 (`NOR40277992`), § 41a
(`NOR40277993`); zur Zuordnung der Mitteilungen AuslBG § 20d (`NOR40278051`).

Zitate:
* **§ 41 Abs 1 NAG:** „Drittstaatsangehörigen kann ein Aufenthaltstitel „Rot-Weiß-Rot – Karte“ erteilt
  werden, wenn sie die Voraussetzungen des 1. Teiles mit Ausnahme des § 11 Abs. 2 Z 2 und 4 erfüllen und
  eine schriftliche Mitteilung der regionalen Geschäftsstelle des Arbeitsmarktservice gemäß § 20d Abs. 1
  Z 1 AuslBG vorliegt.“
* **§ 41 Abs 2 NAG:** „Drittstaatsangehörigen kann ein Aufenthaltstitel „Rot-Weiß-Rot – Karte“ erteilt
  werden, wenn sie die Voraussetzungen des 1. Teiles mit Ausnahme des § 11 Abs. 2 Z 2 und 4 erfüllen und
  1. eine schriftliche Mitteilung der regionalen Geschäftsstelle des Arbeitsmarktservice gemäß § 20d
  Abs. 1 Z 2 AuslBG, 2. eine schriftliche Mitteilung der regionalen Geschäftsstelle des
  Arbeitsmarktservice gemäß § 20d Abs. 1 Z 3 AuslBG, 3. eine schriftliche Mitteilung der regionalen
  Geschäftsstelle des Arbeitsmarktservice gemäß § 20d Abs. 1 Z 4 AuslBG, 3a. eine schriftliche Mitteilung
  der regionalen Geschäftsstelle des Arbeitsmarktservice gemäß § 20d Abs. 1 Z 6 AuslBG, 4. ein Gutachten
  der Landesgeschäftsstelle des Arbeitsmarktservice gemäß § 24 Abs. 1 iVm Abs. 3 AuslBG, oder 5. ein
  Gutachten der Landesgeschäftsstelle des Arbeitsmarktservice gemäß § 24 Abs. 2 iVm Abs. 3 AuslBG
  vorliegt.“
* **§ 41 Abs 5 NAG:** „Der Aufenthaltstitel „Rot-Weiß-Rot – Karte“ ist für die Dauer von zwei Jahren
  auszustellen. Weist der Arbeitsvertrag im Falle des Abs. 1 oder Abs. 2 Z 1 bis 3a eine kürzere Dauer
  auf, ist der Aufenthaltstitel für einen um drei Monate über die Dauer des Arbeitsvertrags
  hinausgehenden Zeitraum, längstens jedoch für zwei Jahre auszustellen.“
* **§ 20d Abs 1 Satz 4 AuslBG** (Auszug, zur Zuordnung der Ziffern): „[…] schriftlich zu bestätigen, dass
  die Voraussetzungen für die Zulassung 1. als besonders Hochqualifizierter gemäß § 12, 2. als Fachkraft
  gemäß § 12a, 3. als Schlüsselkraft gemäß § 12b Z 1, 4. als Schlüsselkraft gemäß § 12b Z 2
  (Studienabsolvent), 5. als Schlüsselkraft gemäß § 12c (Anwärter auf eine „Blaue Karte EU“), 6. als
  Stammmitarbeiter gemäß § 12d, 7. als Grenzgänger gemäß § 12e oder 8. als Künstler gemäß § 14 erfüllt
  sind.“
* **§ 41a Abs 1 NAG:** „Drittstaatsangehörigen kann in einem Verfahren gemäß § 24 Abs. 4 oder § 26 ein
  Aufenthaltstitel „Rot-Weiß-Rot – Karte plus“ erteilt werden, wenn 1. sie bereits zwei Jahre einen
  Aufenthaltstitel gemäß § 41 Abs. 1 oder 2 Z 1 bis 3a besitzen, 2. sie die Voraussetzungen des 1.
  Teiles erfüllen und 3. eine Mitteilung gemäß § 20e Abs. 1 Z 2 AuslBG vorliegt.“
* **§ 41a Abs 4 NAG:** „Drittstaatsangehörigen kann in einem Verfahren gemäß § 24 Abs. 4 oder § 26 ein
  Aufenthaltstitel „Rot-Weiß-Rot – Karte plus“ erteilt werden, wenn sie 1. die Voraussetzungen des 1.
  Teiles erfüllen und 2. mindestens zwei Jahre über eine Niederlassungsbewilligung gemäß § 43c verfügt
  haben.“
* **§ 41a Abs 6 NAG:** „Drittstaatsangehörigen kann ein Aufenthaltstitel „Rot-Weiß-Rot – Karte plus“
  erteilt werden, wenn sie 1. die Voraussetzungen des 1. Teiles erfüllen und 2. über einen
  Aufenthaltstitel gemäß § 45 verfügt haben und dieser gemäß § 20 Abs. 4 oder 4a erloschen ist oder
  gemäß § 10 Abs. 3 Z 3 oder Z 4 gegenstandslos wurde.“
* **§ 41a Abs 7a NAG:** „Drittstaatsangehörigen kann in einem Verfahren gemäß § 24 Abs. 4 oder § 26 ein
  Aufenthaltstitel „Rot-Weiß-Rot – Karte plus“ erteilt werden, wenn 1. sie bereits zwei Jahre einen
  Aufenthaltstitel „Rot-Weiß-Rot – Karte“ gemäß § 41 Abs. 2 Z 5 besitzen, 2. sie die Voraussetzungen des
  1. Teiles erfüllen und 3. eine schriftliche Mitteilung der Landesgeschäftsstelle des
  Arbeitsmarktservice gemäß § 24 Abs. 4 AuslBG vorliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 41 und 41a keine eigene Abfrage (die Kernbestimmung des Pakets ist § 11, siehe
`NAG/Voraussetzungen.lean`); keine Rechtsprechung zitiert.

## Befunde

* **Karte ohne Unterkunft und Unterhalt (`karte_ohne_unterkunft_und_unterhalt`):** Für die „Rot-Weiß-Rot –
  Karte“ sind § 11 Abs 2 Z 2 (Unterkunft) und Z 4 (keine finanzielle Belastung) ausgenommen; fehlen sie,
  steht das der Karte nicht entgegen, wohl aber ein zwingendes Hindernis oder eine fehlende
  Mitteilung des AMS.
* **Höchstens zwei Jahre, bei kurzem Vertrag Vertrag plus drei Monate (`dauer_hoechstens_zwei_jahre`,
  `kurzer_vertrag_plus_drei_monate`):** Ein Arbeitsvertrag über 12 Monate ergibt eine Karte über 15
  Monate; ab 21 Monaten Vertragsdauer ist es die volle Dauer von 24 Monaten. Bei einem Gutachten nach § 24
  AuslBG (Abs 2 Z 4 und 5) gibt es keine Verkürzung nach dem Vertrag.
* **Karte plus frühestens nach zwei Jahren (`karte_plus_braucht_zwei_jahre`):** In den Fällen des § 41a
  Abs 1, 4 und 7a muss der Vorbesitz 24 Monate betragen, in Abs 6 (erloschener Daueraufenthalt) gibt es
  keine Mindestzeit; mehr Vorbesitz hilft nie schaden (`mehr_vorbesitz_nie_schlechter`).

**Annahmen:** (1) Die Mitteilung oder das Gutachten des AMS (Inhalt: § 20d, § 24 AuslBG) ist ein
Parameter; ob sie im Einzelfall positiv ausfällt, regelt `AuslBG/Punkte.lean` nur für die Punkte. (2)
„Voraussetzungen des 1. Teiles“ sind `Voraussetzungen.pruefen`, bei der Karte ohne § 11 Abs 2 Z 2 und 4. (3)
Vorbesitz in ganzen Monaten.

## Nicht modelliert

* Die Entscheidungsfrist von acht Wochen (§ 41 Abs 3), die Einstellung bei negativer Entscheidung des AMS
  (Abs 4), die Verfahrensart („Verfahren gemäß § 24 Abs 4 oder § 26“).
* Von § 41a: Abs 2 (Titel nach §§ 42, 50a), Abs 3 (Amtswegigkeit nach AsylG), Abs 5 (Rückstufung), Abs 7
  und 7b (Mitteilung nach § 20e Abs 1 Z 1 und 4 AuslBG), Abs 8 bis 12.
* Die „Blaue Karte EU“ (§ 42) und die Niederlassungsbewilligungen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NAG.RWRKarte

open Voraussetzungen

/-- Die Grundlage der „Rot-Weiß-Rot – Karte“ nach § 41 Abs 1 und 2: Mitteilung oder Gutachten des
    Arbeitsmarktservice. -/
inductive Grundlage where
  /-- § 41 Abs 1: Mitteilung nach § 20d Abs 1 Z 1 AuslBG (besonders Hochqualifizierter, § 12 AuslBG). -/
  | mitteilungAbs1
  /-- § 41 Abs 2 Z 1: Mitteilung nach § 20d Abs 1 Z 2 AuslBG (Fachkraft, § 12a AuslBG). -/
  | mitteilungZ1
  /-- § 41 Abs 2 Z 2: Mitteilung nach § 20d Abs 1 Z 3 AuslBG (sonstige Schlüsselkraft, § 12b Z 1). -/
  | mitteilungZ2
  /-- § 41 Abs 2 Z 3: Mitteilung nach § 20d Abs 1 Z 4 AuslBG (Studienabsolvent, § 12b Z 2). -/
  | mitteilungZ3
  /-- § 41 Abs 2 Z 3a: Mitteilung nach § 20d Abs 1 Z 6 AuslBG (Stammmitarbeiter, § 12d). -/
  | mitteilungZ3a
  /-- § 41 Abs 2 Z 4: Gutachten nach § 24 Abs 1 mit Abs 3 AuslBG. -/
  | gutachtenZ4
  /-- § 41 Abs 2 Z 5: Gutachten nach § 24 Abs 2 mit Abs 3 AuslBG. -/
  | gutachtenZ5
  deriving DecidableEq, Repr

/-- Gilt § 41 Abs 5 Satz 2 (Verkürzung nach dem Arbeitsvertrag)? Nur „im Falle des Abs. 1 oder Abs. 2
    Z 1 bis 3a“, also nicht bei den Gutachten (Z 4 und 5). -/
def Grundlage.mitVertragsdauer : Grundlage → Bool
  | .gutachtenZ4 | .gutachtenZ5 => false
  | _ => true

/-- § 41 Abs 5: Gültigkeitsdauer der „Rot-Weiß-Rot – Karte“ in Monaten. Zwei Jahre; bei kürzerem
    Arbeitsvertrag (Abs 1, Abs 2 Z 1 bis 3a) Vertragsdauer plus drei Monate, höchstens 24. -/
def dauerMonate (g : Grundlage) (vertragMonate : Option Nat) : Nat :=
  match vertragMonate with
  | some m => if g.mitVertragsdauer && m < 24 then min 24 (m + 3) else 24
  | none => 24

/-- Befund: Die Karte gilt nie länger als zwei Jahre. -/
theorem dauer_hoechstens_zwei_jahre (g : Grundlage) (v : Option Nat) : dauerMonate g v ≤ 24 := by
  cases v with
  | none => simp [dauerMonate]
  | some m => simp only [dauerMonate]; split <;> omega

/-- Befund: Bei einem Arbeitsvertrag unter 21 Monaten (Abs 1, Abs 2 Z 1 bis 3a) gilt die Karte
    Vertragsdauer plus drei Monate. -/
theorem kurzer_vertrag_plus_drei_monate (g : Grundlage) (m : Nat) (hg : g.mitVertragsdauer = true)
    (hm : m < 21) : dauerMonate g (some m) = m + 3 := by
  simp [dauerMonate, hg, show m < 24 by omega]
  omega

/-- Beispiele: Vertrag zwölf Monate gibt 15; 22 Monate gibt (gekappt) 24; Gutachten ohne Verkürzung. -/
example :
    dauerMonate .mitteilungZ1 (some 12) = 15 ∧
    dauerMonate .mitteilungZ1 (some 22) = 24 ∧
    dauerMonate .mitteilungZ1 (some 30) = 24 ∧
    dauerMonate .gutachtenZ4 (some 12) = 24 ∧
    dauerMonate .mitteilungAbs1 none = 24 := by
  decide

/-- Entscheidung über den Antrag auf die „Rot-Weiß-Rot – Karte“. -/
inductive Entscheidung where
  /-- Es liegt keine Mitteilung oder kein Gutachten des AMS vor (§ 41 Abs 1 und 2). -/
  | fehltMitteilung
  /-- Die allgemeinen Voraussetzungen sind nicht erfüllt (Ergebnis nach § 11). -/
  | allgemeinNein (grund : Ergebnis)
  /-- Die Karte kann erteilt werden, mit Gültigkeitsdauer in Monaten (§ 41 Abs 5). -/
  | kannErteilt (monate : Nat)
  deriving DecidableEq, Repr

/-- § 41 Abs 1 und 2: Die Voraussetzungen des 1. Teiles gelten mit Ausnahme des § 11 Abs 2 Z 2
    (Unterkunft) und Z 4 (Unterhalt). -/
def kartePruefen (grundlage : Option Grundlage) (h : Hindernisse) (v : Voraussetzungen)
    (art8 : Bool) (vertragMonate : Option Nat) : Entscheidung :=
  match pruefen h { v with z2 := true, z4 := true } art8 with
  | .erteilbar | .erteilbarWegenArt8 =>
      match grundlage with
      | none => .fehltMitteilung
      | some g => .kannErteilt (dauerMonate g vertragMonate)
  | e => .allgemeinNein e

/-- Befund: Fehlen Unterkunft (§ 11 Abs 2 Z 2) und Unterhalt (Z 4), steht das der „Rot-Weiß-Rot –
    Karte“ nicht entgegen. -/
theorem karte_ohne_unterkunft_und_unterhalt (g : Grundlage) (h : Hindernisse) (v : Voraussetzungen)
    (a : Bool) (m : Option Nat) :
    kartePruefen (some g) h { v with z2 := false, z4 := false } a m
      = kartePruefen (some g) h { v with z2 := true, z4 := true } a m := by
  simp [kartePruefen]

/-- Beispiele für alle drei Ausgänge von `kartePruefen`: Karte ohne Unterkunft und Unterhalt (Dauer
    15 Monate bei zwölfmonatigem Vertrag), ohne Mitteilung, bei fehlender Krankenversicherung. -/
example :
    kartePruefen (some .mitteilungZ1) {} ⟨true, false, true, false, true, true, true⟩ false (some 12)
      = .kannErteilt 15 ∧
    kartePruefen none {} ⟨true, true, true, true, true, true, true⟩ false none = .fehltMitteilung ∧
    kartePruefen (some .mitteilungZ1) {} ⟨true, true, false, true, true, true, true⟩ false none
      = .allgemeinNein .voraussetzungFehlt := by
  decide

/-- Der Weg zur „Rot-Weiß-Rot – Karte plus“ (§ 41a), soweit modelliert. -/
inductive PlusWeg where
  /-- § 41a Abs 1: zwei Jahre „Rot-Weiß-Rot – Karte“ nach § 41 Abs 1 oder 2 Z 1 bis 3a, Mitteilung
      nach § 20e Abs 1 Z 2 AuslBG. -/
  | nachKarte
  /-- § 41a Abs 7a: zwei Jahre „Rot-Weiß-Rot – Karte“ nach § 41 Abs 2 Z 5, Mitteilung der
      Landesgeschäftsstelle nach § 24 Abs 4 AuslBG. -/
  | nachKarteGutachten
  /-- § 41a Abs 4: mindestens zwei Jahre Niederlassungsbewilligung nach § 43c (Forscher). -/
  | nachForscher
  /-- § 41a Abs 6: ein Titel „Daueraufenthalt – EU“ ist nach § 20 Abs 4 oder 4a erloschen. -/
  | nachErloschenemDaueraufenthalt
  deriving DecidableEq, Repr

/-- Erforderlicher Vorbesitz in Monaten: zwei Jahre in Abs 1, 4 und 7a; keiner in Abs 6. -/
def PlusWeg.vorbesitz : PlusWeg → Nat
  | .nachErloschenemDaueraufenthalt => 0
  | _ => 24

/-- Ist eine Mitteilung des AMS erforderlich? Abs 1 und 7a ja; Abs 4 und 6 sagen nichts davon. -/
def PlusWeg.braucheMitteilung : PlusWeg → Bool
  | .nachKarte | .nachKarteGutachten => true
  | _ => false

/-- Ergebnis eines Antrags auf die „Rot-Weiß-Rot – Karte plus“. -/
inductive PlusErgebnis where
  /-- Die Voraussetzungen des 1. Teiles sind nicht erfüllt. -/
  | allgemeinNein
  /-- Die erforderliche Besitzzeit fehlt. -/
  | fehltBesitzzeit
  /-- Die erforderliche Mitteilung des AMS fehlt. -/
  | fehltMitteilung
  /-- Die Karte plus kann erteilt werden. -/
  | kannErteilt
  deriving DecidableEq, Repr

/-- § 41a: Prüfung in der Reihenfolge Voraussetzungen des 1. Teiles, Besitzzeit, Mitteilung. -/
def plusPruefen (weg : PlusWeg) (vorbesitzMonate : Nat) (mitteilung : Bool) (teil1 : Ergebnis) :
    PlusErgebnis :=
  if !(teil1 == .erteilbar || teil1 == .erteilbarWegenArt8) then .allgemeinNein
  else if vorbesitzMonate < weg.vorbesitz then .fehltBesitzzeit
  else if weg.braucheMitteilung && !mitteilung then .fehltMitteilung
  else .kannErteilt

/-- Befund: In den Fällen des § 41a Abs 1, 4 und 7a gibt es die Karte plus erst nach zwei Jahren. -/
theorem karte_plus_braucht_zwei_jahre (w : PlusWeg) (m : Nat) (b : Bool) (e : Ergebnis)
    (hw : w ≠ .nachErloschenemDaueraufenthalt) (h : plusPruefen w m b e = .kannErteilt) :
    24 ≤ m := by
  cases w <;> cases b <;> cases e <;>
    (by_cases h1 : m < 24 <;>
      simp [plusPruefen, PlusWeg.vorbesitz, PlusWeg.braucheMitteilung, h1] at h hw ⊢ <;> omega)

/-- Befund: Mehr Vorbesitz macht die Erteilung nie unmöglich. -/
theorem mehr_vorbesitz_nie_schlechter (w : PlusWeg) (m m' : Nat) (b : Bool) (e : Ergebnis)
    (hm : m ≤ m') (h : plusPruefen w m b e = .kannErteilt) : plusPruefen w m' b e = .kannErteilt := by
  cases w <;> cases b <;> cases e <;>
    (by_cases h1 : m < 24 <;> by_cases h2 : m' < 24 <;>
      simp [plusPruefen, PlusWeg.vorbesitz, PlusWeg.braucheMitteilung, h1, h2] at h ⊢ <;> omega)

/-- Beispiele für alle vier Ausgänge von `plusPruefen`. -/
example :
    plusPruefen .nachKarte 24 true .erteilbar = .kannErteilt ∧
    plusPruefen .nachKarte 23 true .erteilbar = .fehltBesitzzeit ∧
    plusPruefen .nachKarte 30 false .erteilbar = .fehltMitteilung ∧
    plusPruefen .nachKarte 30 true .voraussetzungFehlt = .allgemeinNein ∧
    plusPruefen .nachForscher 24 false .erteilbar = .kannErteilt ∧
    plusPruefen .nachErloschenemDaueraufenthalt 0 false .erteilbarWegenArt8 = .kannErteilt := by
  decide

end AustrianLawLean.NAG.RWRKarte
