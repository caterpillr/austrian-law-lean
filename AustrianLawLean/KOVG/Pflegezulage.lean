import AustrianLawLean.KOVG.Leistungsbetrag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflege-, Blinden- und Blindenführzulage, Kleider- und Wäschepauschale (§§ 18, 19, 20, 20a KOVG 1957)

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 18 (`NOR40019698`), § 19 (`NOR12094304`), § 20 (`NOR40019699`), § 20a
(`NOR40019700`), § 63 Abs 3 (`NOR40065053`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Beträge ab 1. 1. 2026 stehen in den Anmerkungen des RIS zu §§ 18, 20 und 20a (BGBl. II Nr. 247/2025), die für 2025
ebendort (BGBl. II Nr. 364/2024). Das Modell gibt Beträge nur für 2025 und 2026 und sonst `none`. Die Beträge gelten für
eine Zuerkennung oder Neubemessung nach § 113j Abs 1 Z 5 und 8; wer die Zulage schon vor dem 1. 2. 2017 bezog, erhält sie
als Teil des Leistungsbetrags (`KOVG/Leistungsbetrag.lean`).

Zitate:
* **§ 18 Abs 1 KOVG:** „Zur Beschädigtenrente wird eine Pflegezulage gewährt, wenn der Beschädigte infolge der
  Dienstbeschädigung so hilflos ist, daß er für lebenswichtige Verrichtungen der Hilfe einer anderen Person bedarf.“
* **§ 18 Abs 2 KOVG:** „Die Gewährung der Pflegezulagen der Stufen II bis V setzt voraus, daß die Dienstbeschädigung
  außergewöhnliche Pflege und Wartung erfordert; verursacht die Dienstbeschädigung dauerndes Krankenlager, ist die
  Pflegezulage zumindest in der Höhe der Stufe III zu leisten.“
* **§ 18 Abs 5 KOVG:** „Für Beschädigte, die infolge einer Dienstbeschädigung vier Gliedmaßen verloren haben, sowie für
  Beschädigte mit gleichzuachtenden schweren Leidenszuständen ist die Pflegezulage der Stufe V um ein Drittel ihres
  Betrages zu erhöhen.“
* **§ 19 Abs 1 KOVG:** „Blinden im Sinne der Abs. 2 und 3 ist zur Beschädigtenrente an Stelle der Pflegezulage eine
  Blindenzulage zu leisten.“
* **§ 19 Abs 4 KOVG:** „Blinde erhalten die Blindenzulage in der Höhe der Stufe III, praktisch Blinde in der Höhe der
  Stufe II der Pflegezulage (§ 18 Abs. 4).“
* **§ 20 KOVG:** „Blinde (§ 19 Abs. 2) erhalten zur Beschädigtenrente auf Antrag eine Blindenführzulage.“
* **§ 20a Abs 2 KOVG:** „Treffen mehrere der unter Abs. 1 Z 1 bis 3 angeführten Voraussetzungen zu, sind die
  entsprechenden Pauschbeträge für außergewöhnlichen Kleider- und Wäscheverbrauch nebeneinander zu gewähren.“
* **§ 63 Abs 3 KOVG:** „Die vervielfachten Beträge sind auf Beträge von vollen 10 Cent zu runden; hiebei sind Beträge
  unter 5 Cent zu vernachlässigen und Beträge von 5 Cent an auf 10 Cent zu ergänzen.“

## Rechtsprechung

VwGH, Abfragen `KOVG §18` (360 Treffer), `KOVG §19` (14 Treffer), 25. 12. 2026: Die Rechtssätze betreffen die
Hilflosigkeit und die Einstufung im Einzelfall. Kein Rechtssatz zu den Beträgen.

## Befunde

* **Die Beträge 2026 sind die Beträge 2025 mal 1,027, auf 10 Cent gerundet (`angaben_2026_aus_2025`):** Alle zehn hier
  geführten Werte (Pflegezulage I bis V, Blindenführzulage, drei Pauschbeträge, Familienzulagenbetrag in
  `KOVG/Zusatzrente.lean`) sind mit § 63 Abs 3 nachrechenbar. Der Faktor 1,027 steht in der Anmerkung zu § 113q.
* **Dauerndes Krankenlager hebt die Stufe mindestens auf III (`krankenlager_mindestens_III`).**
* **Erhöhte Stufe V: ein Drittel mehr (`erhoehte_stufe_V`); die Rundung dieses Betrags regelt das Gesetz nicht, das
  Modell rechnet in Dritteln von Cent.

**Annahmen:** (1) Die Hilflosigkeit (Abs 1) und die außergewöhnliche Pflege (Abs 2 Satz 2) sind Wertungen; die
Einstufung nach Abs 3 ist eine Tatsache (Ziffer 1 bis 12, oder ihr in Funktion gleichgehalten). (2) Liegt eine
Stufe III wegen Krankenlager vor, ist außergewöhnliche Pflege nach dem Satzbau mitgeregelt: Abs 2 Satz 2 Halbsatz 2 gilt
ohne die weitere Voraussetzung (Lesart).

## Nicht modelliert

* § 19 Abs 2 und 3: ob jemand blind oder praktisch blind ist (ärztliche Beurteilung, Eingabe).
* Die Ruhensbestimmungen bei Anstaltspflege (§ 25 und folgende) und die Zahlung an Dritte.
* Die Beträge vor 2025.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 20a KOVG | `krankenlager_mindestens_III`, `erhoehte_stufe_V`, `angaben_2026_aus_2025`

namespace AustrianLawLean.KOVG.Pflegezulage

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 18 Abs 4 KOVG: die fünf Stufen der Pflegezulage. -/
inductive Stufe where
  | I | II | III | IV | V
  deriving DecidableEq, Repr

/-- Die Stufen geordnet. -/
def Stufe.nr : Stufe → Nat
  | .I => 1 | .II => 2 | .III => 3 | .IV => 4 | .V => 5

/-- § 18 Abs 3 KOVG: Stufe nach der Ziffer der Aufzählung der Gliedmaßenverluste (1 bis 12); sonst `none`. Schädigungen,
die den Verlusten funktionell gleichzuhalten sind, führt der Aufrufer unter derselben Ziffer.
@key 10008166/p18/abs3 -/
def stufeGliedmassen (ziffer : Nat) : Option Stufe :=
  if ziffer = 1 then some .V
  else if ziffer = 2 ∨ ziffer = 3 then some .IV
  else if ziffer = 4 ∨ ziffer = 5 then some .III
  else if ziffer = 6 ∨ ziffer = 7 then some .II
  else if 8 ≤ ziffer ∧ ziffer ≤ 12 then some .I
  else none

/-- § 18 Abs 3 KOVG: alle Ziffern und die Ränder. -/
theorem stufen_nach_ziffer :
    (List.range 14).map stufeGliedmassen =
      [none, some .V, some .IV, some .IV, some .III, some .III, some .II, some .II, some .I, some .I, some .I,
        some .I, some .I, none] := by decide

/-- § 18 Abs 2 Satz 2 Halbsatz 2 KOVG: Bei dauerndem Krankenlager mindestens Stufe III.
@key 10008166/p18/abs2 -/
def mitKrankenlager (s : Stufe) (dauerndesKrankenlager : Bool) : Stufe :=
  if dauerndesKrankenlager && decide (s.nr < 3) then .III else s

/-- § 18 Abs 2: Dauerndes Krankenlager gibt mindestens Stufe III und senkt keine Stufe. -/
theorem krankenlager_mindestens_III (s : Stufe) :
    3 ≤ (mitKrankenlager s true).nr ∧ s.nr ≤ (mitKrankenlager s true).nr ∧ mitKrankenlager s false = s := by
  cases s <;> decide

/-- § 18 Abs 1 und 2 KOVG: Gebührt eine Pflegezulage der Stufe `s`? Stufe I braucht Hilflosigkeit, die Stufen II bis V
zusätzlich außergewöhnliche Pflege und Wartung; bei dauerndem Krankenlager gibt es Stufe III auch ohne diese Wertung
(Annahme 2).
@key 10008166/p18/abs1 -/
def stufeGebuehrt (s : Stufe) (hilflos ungewoehnlichePflege : Wertung) (dauerndesKrankenlager : Bool) : Wertung :=
  if s = .I then hilflos
  else if dauerndesKrankenlager && decide (s.nr ≤ 3) then hilflos
  else hilflos.und ungewoehnlichePflege

/-- § 18 Abs 1 und 2: Ohne Hilflosigkeit keine Stufe; ohne außergewöhnliche Pflege keine Stufe über I, außer bis III bei
Krankenlager; offen bleibt offen. -/
theorem voraussetzungen :
    (∀ s k, stufeGebuehrt s .nein .ja k = .nein) ∧
    stufeGebuehrt .I .ja .nein false = .ja ∧ stufeGebuehrt .II .ja .nein false = .nein ∧
    stufeGebuehrt .III .ja .nein true = .ja ∧ stufeGebuehrt .IV .ja .nein true = .nein ∧
    stufeGebuehrt .IV .ja .offen false = .offen := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide⟩
  intro s k; cases s <;> cases k <;> decide

/-! ## Blindenzulage (§ 19) -/

/-- § 19 Abs 2 und 3: blind oder praktisch blind (Tatsachenfeststellung). -/
inductive Sehvermoegen where
  | blind
  | praktischBlind
  deriving DecidableEq, Repr

/-- § 19 Abs 4 und 5 Satz 1 KOVG: Stufe der Blindenzulage. `zusammenMitGebrechen`: erfordert der Verlust im Zusammenwirken
mit anderen Gebrechen erhöhte Pflege (Abs 4 Satz 2), `besonders`: besonders erhöhtes Ausmaß (Abs 5 Satz 1). Bei praktisch
Blinden nennt Abs 4 „Stufe III oder IV“: ohne nähere Angabe `none`.
@key 10008166/p19/abs4 -/
def blindenStufe (s : Sehvermoegen) (zusammenMitGebrechen besonders : Bool) : Option Stufe :=
  match s, besonders, zusammenMitGebrechen with
  | .blind, true, _ => some .V
  | .blind, false, true => some .IV
  | .blind, false, false => some .III
  | .praktischBlind, _, true => none
  | .praktischBlind, _, false => some .II

/-- § 19 Abs 4 und 5: die Stufen. Abs 5 Satz 1 spricht vom „Blinden“; für praktisch Blinde gibt das Modell dort nichts
Zusätzliches. -/
theorem blinden_stufen :
    blindenStufe .blind false false = some .III ∧ blindenStufe .blind true false = some .IV ∧
    blindenStufe .blind true true = some .V ∧ blindenStufe .praktischBlind false false = some .II ∧
    blindenStufe .praktischBlind true false = none := by decide

/-! ## Beträge -/

/-- § 18 Abs 4 KOVG mit den Anmerkungen des RIS: Pflegezulage je Stufe in Cent. Nur 2025 und 2026.
@key 10008166/p18/abs4 -/
def pflegezulageCent (jahr : Nat) (s : Stufe) : Option Nat :=
  if jahr = 2025 then some (match s with | .I => 100310 | .II => 150370 | .III => 200560 | .IV => 250760 | .V => 300830)
  else if jahr = 2026 then some (match s with | .I => 103020 | .II => 154430 | .III => 205980 | .IV => 257530 | .V => 308950)
  else none

/-- § 18 Abs 5 und § 19 Abs 5 Satz 2 KOVG: erhöhte Stufe V in Dritteln von Cent (Betrag plus ein Drittel; das Gesetz sagt
nichts zur Rundung).
@key 10008166/p18/abs5 -/
def erhoehteStufeVDrittelcent (jahr : Nat) : Option Nat := (pflegezulageCent jahr .V).map (· * 4)

/-- § 18 Abs 5 und 4: 2026 sind es 4 × 3 089,50 € in Dritteln, also 4 119,33… €; 2024 weiß das Modell nicht. -/
theorem erhoehte_stufe_V :
    erhoehteStufeVDrittelcent 2026 = some (3 * 308950 + 308950) ∧ erhoehteStufeVDrittelcent 2024 = none := by decide

/-- § 20 KOVG: Blindenführzulage in Cent (nur Blinde im Sinn des § 19 Abs 2). `none`: nicht 2025 oder 2026, oder
praktisch blind (kein Anspruch nach § 20, hier nicht als 0 geführt).
@key 10008166/p20 -/
def blindenfuehrzulageCent (jahr : Nat) (s : Sehvermoegen) : Option Nat :=
  match s with
  | .praktischBlind => none
  | .blind => if jahr = 2025 then some 22390 else if jahr = 2026 then some 22990 else none

/-- § 20: nur Blinde. -/
theorem fuehrzulage_nur_blinde :
    blindenfuehrzulageCent 2026 .blind = some 22990 ∧ blindenfuehrzulageCent 2026 .praktischBlind = none := by decide

/-- § 20a Abs 1 KOVG: die drei Pauschbeträge (Z 1 bis 3) in Cent. -/
def pauschbetragCent (jahr ziffer : Nat) : Option Nat :=
  if jahr = 2025 then
    if ziffer = 1 then some 3380 else if ziffer = 2 then some 5380 else if ziffer = 3 then some 8990 else none
  else if jahr = 2026 then
    if ziffer = 1 then some 3470 else if ziffer = 2 then some 5530 else if ziffer = 3 then some 9230 else none
  else none

/-- § 20a Abs 2 KOVG: Treffen mehrere Ziffern zu, werden ihre Beträge nebeneinander gewährt (`z1`, `z2`, `z3`: die
Voraussetzungen, Tatsachen).
@key 10008166/p20a/abs2 -/
def pauschaleCent (jahr : Nat) (z1 z2 z3 : Bool) : Option Nat :=
  match pauschbetragCent jahr 1, pauschbetragCent jahr 2, pauschbetragCent jahr 3 with
  | some a, some b, some c => some ((if z1 then a else 0) + (if z2 then b else 0) + (if z3 then c else 0))
  | _, _, _ => none

/-- § 20a Abs 2: alle drei zusammen 182,30 € im Jahr 2026, einzeln die Ziffern. -/
theorem pauschale_nebeneinander :
    pauschaleCent 2026 true true true = some 18230 ∧ pauschaleCent 2026 true false false = some 3470 ∧
    pauschaleCent 2026 false true false = some 5530 ∧ pauschaleCent 2026 false false true = some 9230 ∧
    pauschaleCent 2025 true true false = some 8760 ∧ pauschaleCent 2024 true true true = none := by decide

/-! ## Die Anpassung (§ 63 Abs 3) -/

/-- § 63 Abs 3 KOVG: Ein Betrag in Cent, mit dem Faktor in Tausendsteln vervielfacht und auf volle 10 Cent gerundet
(unter 5 Cent ab, von 5 Cent an auf).
@key 10008166/p63/abs3 -/
def anpassen (cent faktorTausendstel : Nat) : Nat := (cent * faktorTausendstel + 5000) / 10000 * 10

/-- § 63 Abs 3: die Grenze bei 5 Cent. 1,00 € mit 1,045 sind 104,5 Cent, gerundet 1,00 €; 1,05 € mit 1,000 sind 105 Cent,
aufgerundet 1,10 €. -/
theorem rundung_grenze : anpassen 100 1045 = 100 ∧ anpassen 105 1000 = 110 ∧ anpassen 104 1000 = 100 := by decide

/-- Die Beträge der Anmerkungen für 2026 entsprechen den Beträgen 2025 mit dem Faktor 1,027 (Anmerkung zu § 113q) und
der Rundung des § 63 Abs 3. -/
theorem angaben_2026_aus_2025 :
    (∀ s ∈ [Stufe.I, .II, .III, .IV, .V],
      pflegezulageCent 2026 s = (pflegezulageCent 2025 s).map (anpassen · 1027)) ∧
    anpassen 22390 1027 = 22990 ∧ anpassen 3380 1027 = 3470 ∧ anpassen 5380 1027 = 5530 ∧
    anpassen 8990 1027 = 9230 ∧ anpassen 6040 1027 = 6200 := by decide

end AustrianLawLean.KOVG.Pflegezulage
