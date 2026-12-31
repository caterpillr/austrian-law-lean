import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gutsangestelltengesetz: Entgelt nach ungerechtfertigter Entlassung, Rücktritt vor Dienstantritt und Ausschlussfrist
(§§ 29 Abs 2, 30 Abs 1 bis 3, 31 Abs 1, 34)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gutsangestelltengesetz (Gesetzesnummer `10008073`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummern: § 29 (`NOR12092533`) (seit 1. 8. 1971), § 30 (`NOR40119791`) und § 31 (`NOR40119792`) (beide seit 1. 8. 2010),
§ 34 (`NOR12092538`) (seit 1. 11. 1923). Geändert wurden 2010 nach § 42 Abs 11 nur § 30 Abs 4 und § 31 Abs 2; die hier
gerechneten Absätze nennt er nicht.

Zitate (Wortlaut der Fassung):

* **§ 29 Abs 2:** „Soweit der im Absatz 1 genannte Zeitraum drei Monate nicht übersteigt, kann der Dienstnehmer das ganze für diese
  Zeit gebührende Entgelt ohne Abzug sofort, den Rest zur vereinbarten oder gesetzlichen Zeit fordern.“
* **§ 30 Abs 2 (Auszug):** „wenn sich infolge eines unabwendbaren Hindernisses der Dienstantritt um mehr als vierzehn Tage
  verzögert.“
* **§ 30 Abs 3 (Auszug):** „Das gleiche gilt, wenn sich der Dienstantritt infolge Verschuldens des Dienstgebers oder infolge eines
  diesen treffenden Zufalles um mehr als vierzehn Tage verzögert.“
* **§ 31 Abs 1 (Auszug):** „falls die vereinbarte Dienstdauer drei Monate nicht übersteigt, das für die ganze Dauer entfallende
  Entgelt, falls die vereinbarte Dienstdauer dagegen drei Monate übersteigt, den für drei Monate entfallenden Teilbetrag des
  Entgeltes zu ersetzen.“
* **§ 34:** „müssen bei sonstigem Ausschlusse binnen sechs Monaten nach Ablauf des Tages, an dem sie erhoben werden konnten,
  gerichtlich geltend gemacht werden.“

## Lesarten

* Entgelt „je Monat“ ist eine Eingabe in Cent; ein Zeitraum oder eine Dauer ist eine Zahl ganzer Monate.
* Bei § 34 zählt das Ende nach § 902 ABGB (`Datum.plusMonate`), verschoben an freien Tagen (Art 5 EuFrÜb). Liegt die Frist im
  Frühjahr 2020, sind die Tage vom 22. März bis 30. April 2020 nach § 2 1. COVID-19-JuBG nicht einzurechnen
  (`Grundlagen.HemmungFruehjahr2020.endeMonate`).

## Rechtsprechung

Abfrage im RIS (28. 12. 2026): Rechtssätze zum Gutsangestelltengesetz.

* RS0029697 (§ 34): »Die Fristen des § 34 AngG, § 34 GutsAngG, § 44 SchSpG, § 1162 d ABGB sind gesetzlich Ausschlußfristen oder
  Präklusivfristen«.
* RS0029690 (§ 34): »Bei Ansprüchen, die erst nach der Auflösung des Dienstverhältnisses fällig werden, beginnt der Lauf der
  Ausschlussfrist, die im § 1162a ABGB, § 34 GutsAngG« … »erst mit dem Tage der Fälligkeit.«
* RS0028477 (§ 22): »Die Ausschlussfrist der §§ 34 AngG und 22 GutsAngG gilt nicht für Ansprüche auf die Abfertigung.« Die Liste
  nennt dort „22 GutsAngG“, wo die Frist in § 34 steht; das Modell folgt der Aussage für Abfertigungen (Eingabe `abfertigung`).
* RS0028184 (§ 30 Abs 1): »Ein Verzug des Dienstnehmers unter einem Tag berechtigt nicht zum fristlosen Rücktritt.«
* RS0061191 (§ 29 Abs 1, nicht gerechnet): »Anspruch auf Kündigungsentschädigung bei plötzlicher Einstellung der Gutsbewirtschaftung
  durch den Dienstgeber.«
* RS0028193 (§ 31): Die Sonderregel ist nach diesem Rechtssatz nicht analogiefähig; das Modell überträgt sie nicht.

## Geltungsbeginn

Die modellierten Absätze gelten seit 1. 11. 1923 (§§ 29, 34) bzw. in der Fassung vom 1. 8. 2010 (§§ 30, 31); für einen Rücktritt
oder ein Ende vor dem 1. 8. 2010 gibt `ruecktrittsErsatzCent` `none` (Vorfassung nicht gelesen). `klageRechtzeitig` gibt
vor 2000 `none`.

## Nicht modelliert

* § 29 Abs 1 (Entgelt bis zum Ende der Zeit oder der Kündigungsfrist, Anrechnung, Naturalbezüge): nur die Aufteilung nach Abs 2.
* § 30 Abs 4 und § 31 Abs 2 (Insolvenz), § 31 Abs 1 erster Satz (unbefristet: ordnungsmäßige Kündigung ab Dienstantritt) und Abs 3
  (Schadenersatz des Dienstgebers).
* § 28 (Schadenersatz bei Austritt ohne Grund) und § 32 (richterliches Ermessen bei beiderseitigem Verschulden).

## Stellen

@nicht-modelliert 10008073/p29/abs1: Entgelt bis zum Ende der Zeit oder Kündigungsfrist mit Anrechnung; hier nur die Aufteilung nach Abs 2.
@nicht-modelliert 10008073/p30/abs4: Insolvenz.
@nicht-modelliert 10008073/p31/abs2: Insolvenz.
@nicht-modelliert 10008073/p31/abs3: Schadenersatz des Dienstgebers, Höhe nach allgemeinem Recht.
@nicht-modelliert 10008073/p31/abs1/satz1: Ersatz bei unbefristetem Vertrag; der Zeitraum hängt an der Kündigungsfrist, die hier nicht berechnet wird.
@nicht-modelliert 10008073/p31/abs1/satz3: Naturalbezüge sind mit ihrem Geldwert in das eingegebene Monatsentgelt einzurechnen.
@nicht-modelliert 10008073/p31/abs1/satz4: Vorbehalt weiterer Schadenersatzansprüche nach allgemeinem Recht.

## Befunde

* **Die Dauer von drei Monaten ist die Grenze bei § 29 und § 31 (`sofort_hoechstens_drei`, `befristet_hoechstens_drei`):** Bis zu
  drei Monaten alles, darüber hinaus höchstens drei Monatsentgelte ohne Abzug bzw. als Ersatz.
-/

-- Modultabelle: §§ 29 Abs 2, 30, 31 Abs 1, 34 GutsAG (Ersatz und Ausschlussfrist) | `sofortOhneAbzugCent`, `ruecktrittDienstgeber`, `klageRechtzeitig`

namespace AustrianLawLean.GutsAG.Ersatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)
open AustrianLawLean.Grundlagen.HemmungFruehjahr2020 (endeMonate)

/-- **§ 29 Abs 2:** sofort und ohne Abzug: das Entgelt für höchstens drei Monate des Zeitraums. Vorausgesetzt ist der Anspruch nach Abs 1
    (vorzeitige Entlassung ohne wichtigen Grund oder verschuldeter Austritt); die Funktion prüft ihn nicht.
    * @key 10008073/p29/abs2 -/
def sofortOhneAbzugCent (zeitraumMonate monatsentgeltCent : Nat) : Nat :=
  min zeitraumMonate 3 * monatsentgeltCent

/-- **§ 29 Abs 2** („den Rest zur vereinbarten oder gesetzlichen Zeit“): der Rest des Zeitraums, gekürzt um die Anrechnung nach Abs 1. `anrechnungCent` ist nur, was aus der Zeit ab dem vierten Monat anzurechnen ist
    (zu § 29 AngG: RS0028296, RS0028317; Übertragung auf das Gutsangestelltengesetz ist Analogie). Vorausgesetzt ist wieder der Anspruch
    nach Abs 1.
    * @key 10008073/p29/abs2 -/
def restCent (zeitraumMonate monatsentgeltCent anrechnungCent : Nat) : Nat :=
  (zeitraumMonate - 3) * monatsentgeltCent - anrechnungCent

/-- **§ 30 Abs 1 und 2:** kann der Dienstgeber vor Dienstantritt zurücktreten? `bedingterTag`: Aufnahme unter der ausdrücklichen
    Bedingung des Antritts an einem bestimmten Tag (oder für einen vorübergehenden Bedarf), dieser Tag ist versäumt
    (`tagVersaeumt`, mindestens ein voller Tag, RS0028184). `nichtAngetreten` ohne unabwendbares Hindernis, oder Hindernis mit einer
    Verzögerung von mehr als 14 Tagen, oder ein Entlassungsgrund (`entlassungsgrund`, Wertung).
    * @key 10008073/p30/abs1
    * @key 10008073/p30/abs2 -/
def ruecktrittDienstgeber (bedingterTag tagVersaeumt nichtAngetreten hindernisUnabwendbar : Bool) (verzoegerungTage : Nat)
    (entlassungsgrund : Wertung) : Wertung :=
  if (bedingterTag && tagVersaeumt) || (nichtAngetreten && !hindernisUnabwendbar)
      || (hindernisUnabwendbar && decide (14 < verzoegerungTage)) then .ja
  else entlassungsgrund

/-- **§ 30 Abs 3:** kann der Dienstnehmer vor Dienstantritt zurücktreten? `austrittsgrund` (Wertung) oder eine Verzögerung durch
    Verschulden oder Zufall auf Seiten des Dienstgebers um mehr als 14 Tage.
    * @key 10008073/p30/abs3/satz1
    * @key 10008073/p30/abs3/satz2 -/
def ruecktrittDienstnehmer (austrittsgrund : Wertung) (verzoegerungBeimDienstgeber : Bool) (verzoegerungTage : Nat) : Wertung :=
  if verzoegerungBeimDienstgeber && decide (14 < verzoegerungTage) then .ja else austrittsgrund

/-- **§ 30 Abs 3 Satz 3:** Tritt der Dienstnehmer trotz einer Verzögerung um mehr als 14 Tage aus Verschulden oder Zufall auf Seiten des
    Dienstgebers den Dienst an, gebührt das Entgelt ab dem Tag, an dem er hätte angetreten werden sollen (`geplant`). `none`, wenn der
    Satz nicht eingreift.
    * @key 10008073/p30/abs3/satz3 -/
def entgeltAbGeplantemTag (verzoegerungBeimDienstgeber angetreten : Bool) (verzoegerungTage : Nat) (geplant : Datum) : Option Datum :=
  if verzoegerungBeimDienstgeber && angetreten && decide (14 < verzoegerungTage) then some geplant else none

/-- **§ 31 Abs 1 Satz 2:** Ersatz bei befristetem Dienstverhältnis nach dem Rücktritt durch den Dienstgeber ohne wichtigen Grund (ebenso, wenn
    der Dienstnehmer aus Verschulden des Dienstgebers zurücktritt; diesen Fall prüft die Funktion nicht gesondert):
    bis zu drei Monaten das ganze Entgelt, darüber der Teilbetrag für drei Monate. `none` vor dem 1. 8. 2010.
    * @key 10008073/p31/abs1/satz2 -/
def ruecktrittsErsatzCent (stichtag : Datum) (vereinbarteMonate monatsentgeltCent : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2010, 8, 1⟩ then none
  else some (min vereinbarteMonate 3 * monatsentgeltCent)

/-- **§ 34:** Ende der Frist von sechs Monaten ab dem Tag, an dem der Anspruch erhoben werden konnte (bei Fälligkeit nach der
    Auflösung: der Tag der Fälligkeit, RS0029690).
    * @key 10008073/p34 -/
def klagefristEnde (stichtag : Datum) : Option Ende :=
  if Datum.lt stichtag ⟨2000, 1, 1⟩ then none
  else some (endeMonate Regel.zivilrecht (argKalender .offen) stichtag (fun d => Datum.plusMonate d 6))

/-- **§ 34:** rechtzeitig gerichtlich geltend gemacht? `stichtag` ist der Tag, an dem der Anspruch erhoben werden konnte.
    `none` auch vor 2000 (Wochentage erst ab dann gerechnet). `none` für Abfertigungen (RS0028477: die Frist gilt für sie nicht). Vorausgesetzt ist ein Ersatzanspruch, der unter § 34
    fällt (§§ 28, 29, 31); für andere Ansprüche sagt die Funktion nichts.
    * @key 10008073/p34 -/
def klageRechtzeitig (stichtag klage : Datum) (abfertigung : Bool) : Option Wertung :=
  if abfertigung then none else (klagefristEnde stichtag).map fun e => e.rechtzeitig klage.toTag

/-! ## Sätze -/

/-- Sofort und ohne Abzug sind nie mehr als drei Monatsentgelte. -/
theorem sofort_hoechstens_drei (z m : Nat) : sofortOhneAbzugCent z m ≤ 3 * m :=
  Nat.mul_le_mul_right m (Nat.min_le_right z 3)

/-- Bei einem Zeitraum bis drei Monate gibt es keinen Rest. -/
theorem kein_rest_bis_drei (z m a : Nat) (h : z ≤ 3) : restCent z m a = 0 := by
  simp [restCent, Nat.sub_eq_zero_of_le h]

/-- Ab drei Monaten befristeter Dauer ist der Ersatz nach § 31 Abs 1 nicht höher als drei Monatsentgelte. -/
theorem befristet_hoechstens_drei (r : Datum) (d m b : Nat) (h : ruecktrittsErsatzCent r d m = some b) : b ≤ 3 * m := by
  unfold ruecktrittsErsatzCent at h
  split at h
  · cases h
  · injection h with h; subst h; exact Nat.mul_le_mul_right m (Nat.min_le_right d 3)

/-- Mehr als vierzehn Tage Verzögerung aus unabwendbarem Hindernis genügen dem Dienstgeber, ohne Entlassungsgrund. -/
theorem verzoegerung_ueber_14 (b v n : Bool) (t : Nat) (e : Wertung) (h : 14 < t) :
    ruecktrittDienstgeber b v n true t e = .ja := by
  cases b <;> cases v <;> cases n <;> simp [ruecktrittDienstgeber, h]

/-! ## Beispiele an den Grenzen -/

example : sofortOhneAbzugCent 2 300000 = 600000 := by decide
example : sofortOhneAbzugCent 3 300000 = 900000 := by decide
example : sofortOhneAbzugCent 5 300000 = 900000 := by decide
example : sofortOhneAbzugCent 5 300000 ≤ 3 * 300000 := sofort_hoechstens_drei 5 300000
example : restCent 5 300000 100000 = 500000 := by decide
example : restCent 3 300000 0 = 0 := kein_rest_bis_drei 3 300000 0 (by decide)

example : ruecktrittDienstgeber false false false true 14 .nein = .nein := by decide
example : ruecktrittDienstgeber false false false true 15 .nein = .ja := by decide
example : ruecktrittDienstgeber false false false true 15 .nein = .ja := verzoegerung_ueber_14 false false false 15 .nein (by decide)
example : ruecktrittDienstgeber false false true false 0 .nein = .ja := by decide
example : ruecktrittDienstgeber true true false false 0 .nein = .ja := by decide
example : ruecktrittDienstgeber true false false false 0 .offen = .offen := by decide
example : ruecktrittDienstnehmer .nein true 15 = .ja := by decide
example : ruecktrittDienstnehmer .nein true 14 = .nein := by decide
example : ruecktrittDienstnehmer .nein false 30 = .nein := by decide

example : entgeltAbGeplantemTag true true 15 ⟨2027, 1, 1⟩ = some ⟨2027, 1, 1⟩ := by decide
example : entgeltAbGeplantemTag true true 14 ⟨2027, 1, 1⟩ = none := by decide
example : entgeltAbGeplantemTag false true 30 ⟨2027, 1, 1⟩ = none := by decide
example : entgeltAbGeplantemTag true false 30 ⟨2027, 1, 1⟩ = none := by decide

example : ruecktrittsErsatzCent ⟨2027, 1, 1⟩ 2 300000 = some 600000 := by decide
example : ruecktrittsErsatzCent ⟨2027, 1, 1⟩ 3 300000 = some 900000 := by decide
example : ruecktrittsErsatzCent ⟨2027, 1, 1⟩ 12 300000 = some 900000 := by decide
example : ruecktrittsErsatzCent ⟨2010, 7, 31⟩ 2 300000 = none := by decide
example : (900000 : Nat) ≤ 3 * 300000 :=
  befristet_hoechstens_drei ⟨2027, 1, 1⟩ 12 300000 900000 (by decide)

/-- Fällig am Dienstag, 2. März 2027: sechs Monate bis Donnerstag, 2. September. -/
example : klageRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ false = some .ja := by decide +kernel
example : klageRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 9, 3⟩ false = some .nein := by decide +kernel
/-- Fällig am 6. März 2027: der 6. September ist Montag. -/
example : klageRechtzeitig ⟨2027, 3, 5⟩ ⟨2027, 9, 6⟩ false = some .ja := by decide +kernel
/-- Fällig am 2. März 2027: eine Abfertigung fällt nicht unter § 34. -/
example : klageRechtzeitig ⟨2027, 3, 2⟩ ⟨2028, 9, 2⟩ true = none := by decide +kernel
example : klageRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ false = none := by decide
/-- Frühjahr 2020: fällig am 1. Februar 2020, das rechnerische Ende 1. August 2020 verlängert sich um die nicht eingerechneten
    Tage; eine Klage am 10. September 2020 ist rechtzeitig, am 1. Oktober 2020 nicht. -/
example : klageRechtzeitig ⟨2020, 2, 1⟩ ⟨2020, 9, 10⟩ false = some .ja := by decide +kernel
example : klageRechtzeitig ⟨2020, 2, 1⟩ ⟨2020, 10, 1⟩ false = some .nein := by decide +kernel

end AustrianLawLean.GutsAG.Ersatz
