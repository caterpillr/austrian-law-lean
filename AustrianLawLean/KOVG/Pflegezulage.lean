import AustrianLawLean.KOVG.Leistungsbetrag
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Pflege-, Blinden- und Blindenführzulage, Kleider- und Wäschepauschale (§§ 18, 19, 20, 20a KOVG 1957)

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 18 (`NOR40019698`), § 19 (`NOR12094304`), § 20 (`NOR40019699`), § 20a
(`NOR40019700`), § 63 Abs 3 (`NOR40065053`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Beträge ab 1. 1. 2026 stehen in den Anmerkungen des RIS zu §§ 18, 20 und 20a (BGBl. II Nr. 247/2025), die für 2025
ebendort (BGBl. II Nr. 364/2024).
Die Werte 2027 stammen aus der Verordnung BGBl. II Nr. 409/2026 (kundgemacht am 30. Dezember 2026, in Kraft seit 1. Jänner
2027); in den am 1. Jänner 2027 abgerufenen konsolidierten Paragraphen des RIS
(Stichprobe §§ 11, 18, 35, 46 KOVG, § 11 OFG) fehlen sie noch, die Dokumentnummern bleiben. Das Modell gibt Beträge nur für 2025 bis 2027 und sonst `none`. Die Beträge gelten für
eine Zuerkennung oder Neubemessung (§ 113j Abs 1 Z 5, 6 und 8); wer die Zulage schon vor dem 1. 2. 2017 bezog, erhält sie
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

* **Art. I § 2 der Verordnung BGBl. II Nr. 409/2026:** ‚Die Beträge, die für das Kalenderjahr 2027 an die Stelle der im
  Kriegsopferversorgungsgesetz 1957 genannten Beträge treten, werden unter Zugrundelegung der im BGBl. II Nr. 247/2025
  angeführten Beträge wie folgt festgestellt‘

## Rechtsprechung

VwGH 95/09/0120 (ECLI:AT:VWGH:1997:1995090120.X01, ebenso 81/09/0133): § 18 Abs 3 ist eine Spezialnorm; »Bei Vorliegen der
dort genannten Gesundheitsschädigungen ist damit auch ohne Rücksicht auf die tatsächlichen Auswirkungen in bezug auf eine
Hilflosigkeit nach § 18 Abs 1 KOVG eine Pflegezulage zuzuerkennen«. Abfragen `KOVG §18` (360 Treffer), `KOVG §19` (14
Treffer), 25. 12. 2026; die übrigen betreffen die Einstufung im Einzelfall, keiner die Beträge.

## Befunde

* **Die Beträge 2026 sind die Beträge 2025 mal 1,027, auf 10 Cent gerundet (`angaben_2026_aus_2025`):** Alle zehn hier
  geführten Werte (Pflegezulage I bis V, Blindenführzulage, drei Pauschbeträge, Familienzulagenbetrag in
  `KOVG/Zusatzrente.lean`) sind mit § 63 Abs 3 nachrechenbar. Der Faktor 1,027 steht in der Anmerkung zu § 113q.
* **Die Beträge 2027 sind die Beträge 2026 mal 1,034, auf 10 Cent gerundet (`angaben_2027_aus_2026`):** Der Faktor steht
  in Art. I § 1 der Verordnung BGBl. II Nr. 409/2026.
* **Dauerndes Krankenlager hebt die Stufe mindestens auf III (`krankenlager_mindestens_III`).**
* **Die aufgezählten Gliedmaßenverluste brauchen keine geprüfte Hilflosigkeit (`gliedmassen_ohne_hilflosigkeit`,
  VwGH 95/09/0120).**
* **Erhöhte Stufe V: ein Drittel mehr (`erhoehte_stufe_V`).** Die Rundung regelt das Gesetz nicht; das Modell rechnet in
  Dritteln von Cent.
* **Blinde ohne beide Hände: zur zustehenden Blindenzulage kommt ein Drittel der Stufe V (`erhoehte_blindenzulage`),**
  auch bei Stufe III oder IV.

**Annahmen:** (1) Die Hilflosigkeit (Abs 1), die außergewöhnliche Pflege (Abs 2 Satz 2) und die der Stufe entsprechende
Schwere (`schwereDerStufe`) sind Wertungen; die
Einstufung nach Abs 3 ist eine Tatsache (Ziffer 1 bis 12, oder ihr in Funktion gleichgehalten). (2) Liegt eine
Stufe III wegen Krankenlager vor, ist außergewöhnliche Pflege nach dem Satzbau mitgeregelt: Abs 2 Satz 2 Halbsatz 2 gilt
ohne die weitere Voraussetzung (Lesart). (3) § 19 Abs 5 Satz 2 erhöht „die Blindenzulage“, also den Betrag
der zustehenden Stufe (III, IV oder V), „um ein Drittel des Betrages der Pflegezulage der Stufe V“.

## Nicht modelliert

* § 19 Abs 2 und 3: ob jemand blind oder praktisch blind ist (ärztliche Beurteilung, Eingabe).
* § 18 Abs 2 Satz 3 (Stufe V bei zwei Gebrechen, die je für sich Hilflosigkeit verursachen, oder bei besonders schwerem
  Gesamtleidenszustand).
* Das Ruhen während einer Heilbehandlung (§ 29) und während einer Freiheitsstrafe (§ 61), die Zahlung an Dritte.
* Die Beträge vor 2025.

@nicht-modelliert 10008166/p19/abs1: Die Blindenzulage tritt an die Stelle der Pflegezulage; wer blind ist, ist Eingabe.
@nicht-modelliert 10008166/p19/abs2: Begriff der Blindheit, ärztliche Beurteilung.
@nicht-modelliert 10008166/p19/abs3: Begriff der praktischen Blindheit, ärztliche Beurteilung.
@nicht-modelliert 10008166/p63/abs1: Verbindlicherklärung des Anpassungsfaktors durch den Bundesminister.
@nicht-modelliert 10008166/p63/abs2: Jährliche Vervielfachung; die Rechnung eines Schritts ist `anpassen`, die Ergebnisse stehen als Beträge.
@nicht-modelliert 10008166/p63/abs4: Verordnungsauftrag.
@nicht-modelliert 10008166/p63/abs5: Anpassung von Amts wegen.
@nicht-modelliert 10008166/p63/abs6: Wertausgleich nach § 299a ASVG (Kann-Bestimmung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 20a KOVG, VwGH 95/09/0120 | `gliedmassen_ohne_hilflosigkeit`, `krankenlager_mindestens_III`, `erhoehte_stufe_V`, `angaben_2026_aus_2025`, `angaben_2027_aus_2026`

namespace AustrianLawLean.KOVG.Pflegezulage

open AustrianLawLean.Grundlagen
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

/-- Ausgewiesen (folgt aus der Definition). § 18 Abs 2: Dauerndes Krankenlager gibt mindestens Stufe III und senkt keine Stufe. -/
theorem krankenlager_mindestens_III (s : Stufe) :
    3 ≤ (mitKrankenlager s true).nr ∧ s.nr ≤ (mitKrankenlager s true).nr ∧ mitKrankenlager s false = s := by
  cases s <;> decide

/-- § 18 Abs 3 mit Abs 2 KOVG (VwGH 95/09/0120): Stufe für einen aufgezählten Gliedmaßenverlust oder gleichgehaltenen
Zustand, ohne Prüfung der Hilflosigkeit; bei dauerndem Krankenlager mindestens III. `none`: keine dieser Ziffern, oder
Stichtag vor dem 1. 1. 2002 (frühere Fassung).
@key 10008166/p18/abs3 -/
def pflegeGliedmassen (stichtag : Datum) (ziffer : Nat) (dauerndesKrankenlager : Bool) : Option Stufe :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none
  else (stufeGliedmassen ziffer).map (mitKrankenlager · dauerndesKrankenlager)

/-- Ausgewiesen (Beispiele). § 18 Abs 3: beide Oberarme exartikuliert (Z 3) gibt Stufe IV ohne Hilflosigkeitsfrage; vor 2002 keine Auskunft. -/
theorem gliedmassen_ohne_hilflosigkeit :
    pflegeGliedmassen ⟨2026, 1, 1⟩ 3 false = some .IV ∧ pflegeGliedmassen ⟨2026, 1, 1⟩ 8 true = some .III ∧
    pflegeGliedmassen ⟨2001, 12, 31⟩ 3 false = none := by decide

/-- § 18 Abs 1 und 2 KOVG: Gebührt außerhalb der Aufzählung des Abs 3 eine Pflegezulage mindestens in der Höhe der Stufe `s`? Stufe I braucht
Hilflosigkeit. Für die Stufen II bis V ist außergewöhnliche Pflege und Wartung nur notwendig (Abs 2: ‚setzt voraus‘);
dazu muss die Schwere der Stufe entsprechen (`schwereDerStufe`, bei V auch Abs 2 letzter Satz; Einstufung im Einzelfall).
Bei dauerndem Krankenlager gibt es Stufe II und III ohne diese Wertungen (Annahme 2). `none` vor dem 1. 1. 2002.
@key 10008166/p18/abs1 -/
def stufeGebuehrt (stichtag : Datum) (s : Stufe) (hilflos ungewoehnlichePflege : Wertung)
    (dauerndesKrankenlager : Bool) (schwereDerStufe : Wertung := .offen) : Option Wertung :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none
  else some (if s = .I then hilflos
    else if dauerndesKrankenlager && decide (s.nr ≤ 3) then hilflos
    else hilflos.und (ungewoehnlichePflege.und schwereDerStufe))

/-- § 18 Abs 1 und 2: Ohne Hilflosigkeit keine Stufe; ohne außergewöhnliche Pflege keine Stufe über I, außer bis III bei
Krankenlager; offen bleibt offen. -/
theorem voraussetzungen :
    (∀ s k, stufeGebuehrt ⟨2026, 1, 1⟩ s .nein .ja k = some .nein) ∧
    stufeGebuehrt ⟨2026, 1, 1⟩ .I .ja .nein false = some .ja ∧
    stufeGebuehrt ⟨2026, 1, 1⟩ .II .ja .nein false = some .nein ∧
    stufeGebuehrt ⟨2026, 1, 1⟩ .III .ja .nein true = some .ja ∧
    stufeGebuehrt ⟨2026, 1, 1⟩ .IV .ja .nein true = some .nein ∧
    stufeGebuehrt ⟨2026, 1, 1⟩ .IV .ja .offen false = some .offen ∧
    stufeGebuehrt ⟨2026, 1, 1⟩ .V .ja .ja false = some .offen ∧
    stufeGebuehrt ⟨2026, 1, 1⟩ .V .ja .ja false .ja = some .ja ∧
    stufeGebuehrt ⟨2001, 12, 31⟩ .I .ja .ja false = none := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
  intro s k; cases s <;> cases k <;> decide

/-! ## Blindenzulage (§ 19) -/

/-- § 19 Abs 2 und 3: blind oder praktisch blind (Tatsachenfeststellung). -/
inductive Sehvermoegen where
  | blind
  | praktischBlind
  deriving DecidableEq, Repr

/-- § 19 Abs 4 und 5 Satz 1 KOVG: Stufe der Blindenzulage. `zusammenMitGebrechen`: erfordert der Verlust im Zusammenwirken
mit anderen Gebrechen erhöhte Pflege (Abs 4 Satz 2), `besonders`: besonders erhöhtes Ausmaß (Abs 5 Satz 1). Bei praktisch
Blinden nennt Abs 4 „Stufe III oder IV“: ohne nähere Angabe `none`. Abs 5 nennt nur den „Blinden“; bei praktisch
Blinden mit besonders erhöhtem Ausmaß gibt das Modell deshalb ebenfalls `none`.
@key 10008166/p19/abs4 -/
def blindenStufe (s : Sehvermoegen) (zusammenMitGebrechen besonders : Bool) : Option Stufe :=
  match s, besonders, zusammenMitGebrechen with
  | .blind, true, _ => some .V
  | .blind, false, true => some .IV
  | .blind, false, false => some .III
  | .praktischBlind, false, false => some .II
  | .praktischBlind, _, _ => none

/-- § 19 Abs 4 und 5: die Stufen. Abs 5 Satz 1 spricht vom „Blinden“; für praktisch Blinde legt sich das Modell dort nicht
fest (`none`). -/
theorem blinden_stufen :
    blindenStufe .blind false false = some .III ∧ blindenStufe .blind true false = some .IV ∧
    blindenStufe .blind true true = some .V ∧ blindenStufe .praktischBlind false false = some .II ∧
    blindenStufe .praktischBlind true false = none ∧ blindenStufe .praktischBlind false true = none ∧
    blindenStufe .praktischBlind true true = none := by decide

/-! ## Beträge -/

/-- § 18 Abs 4 KOVG mit den Anmerkungen des RIS: Pflegezulage je Stufe in Cent. Nur 2025 bis 2027 (2027: BGBl. II Nr. 409/2026,
Art. I § 2 Z 6).
@key 10008166/p18/abs4 -/
def pflegezulageCent (stichtag : Datum) (s : Stufe) : Option Nat :=
  if stichtag.jahr = 2025 then some (match s with | .I => 100310 | .II => 150370 | .III => 200560 | .IV => 250760 | .V => 300830)
  else if stichtag.jahr = 2026 then some (match s with | .I => 103020 | .II => 154430 | .III => 205980 | .IV => 257530 | .V => 308950)
  else if stichtag.jahr = 2027 then some (match s with | .I => 106520 | .II => 159680 | .III => 212980 | .IV => 266290 | .V => 319450)
  else none

/-- § 18 Abs 5 KOVG: erhöhte Stufe V der Pflegezulage in Dritteln von Cent (Betrag plus ein Drittel; das Gesetz sagt
nichts zur Rundung).
@key 10008166/p18/abs5 -/
def erhoehteStufeVDrittelcent (stichtag : Datum) : Option Nat := (pflegezulageCent stichtag .V).map (· * 4)

/-- § 19 Abs 5 Satz 2 KOVG: Blindenzulage für Blinde (Abs 2), die infolge einer Dienstbeschädigung beide Hände verloren
haben, in Dritteln von Cent: der Betrag der zustehenden Stufe `s` plus ein Drittel des Betrags der Stufe V. `none` für
praktisch Blinde, für die Stufen I und II (kein Blinder hat sie) und außerhalb von 2025 bis 2027.
@key 10008166/p19/abs5 -/
def erhoehteBlindenzulageDrittelcent (stichtag : Datum) (sehen : Sehvermoegen) (s : Stufe) : Option Nat :=
  match sehen with
  | .praktischBlind => none
  | .blind =>
    if s.nr < 3 then none
    else (pflegezulageCent stichtag s).bind fun a => (pflegezulageCent stichtag .V).map fun v => a * 3 + v

/-- Ausgewiesen (Rechenbeispiel). § 18 Abs 5 und 4: 2026 sind es 4 × 3 089,50 € in Dritteln, also 4 119,33… €; 2024 weiß das Modell nicht. -/
theorem erhoehte_stufe_V :
    erhoehteStufeVDrittelcent ⟨2026, 1, 1⟩ = some (3 * 308950 + 308950) ∧ erhoehteStufeVDrittelcent ⟨2024, 1, 1⟩ = none := by decide

/-- § 19 Abs 5 Satz 2: Bei Stufe IV 2026 sind es 2 575,30 € und ein Drittel von 3 089,50 €, bei Stufe III entsprechend; nur
bei Stufe V gleich viel wie nach § 18 Abs 5. -/
theorem erhoehte_blindenzulage :
    erhoehteBlindenzulageDrittelcent ⟨2026, 1, 1⟩ .blind .IV = some (3 * 257530 + 308950) ∧
    erhoehteBlindenzulageDrittelcent ⟨2026, 1, 1⟩ .blind .III = some (3 * 205980 + 308950) ∧
    erhoehteBlindenzulageDrittelcent ⟨2026, 1, 1⟩ .blind .V = erhoehteStufeVDrittelcent ⟨2026, 1, 1⟩ ∧
    erhoehteBlindenzulageDrittelcent ⟨2025, 1, 1⟩ .blind .III = some (3 * 200560 + 300830) ∧
    erhoehteBlindenzulageDrittelcent ⟨2026, 1, 1⟩ .blind .II = none ∧
    erhoehteBlindenzulageDrittelcent ⟨2026, 1, 1⟩ .praktischBlind .III = none ∧
    erhoehteBlindenzulageDrittelcent ⟨2024, 1, 1⟩ .blind .IV = none := by decide

/-- § 20 KOVG: Blindenführzulage in Cent (nur Blinde im Sinn des § 19 Abs 2). `none`: nicht 2025 bis 2027, oder
praktisch blind (kein Anspruch nach § 20, hier nicht als 0 geführt).
@key 10008166/p20 -/
def blindenfuehrzulageCent (stichtag : Datum) (s : Sehvermoegen) : Option Nat :=
  match s with
  | .praktischBlind => none
  | .blind => if stichtag.jahr = 2025 then some 22390 else if stichtag.jahr = 2026 then some 22990
    else if stichtag.jahr = 2027 then some 23770 else none

/-- § 20: nur Blinde. -/
theorem fuehrzulage_nur_blinde :
    blindenfuehrzulageCent ⟨2026, 1, 1⟩ .blind = some 22990 ∧ blindenfuehrzulageCent ⟨2026, 1, 1⟩ .praktischBlind = none := by decide

/-- § 20a Abs 1 KOVG: die drei Pauschbeträge (Z 1 bis 3) in Cent.
@key 10008166/p20a/abs1 -/
def pauschbetragCent (stichtag : Datum) (ziffer : Nat) : Option Nat :=
  if stichtag.jahr = 2025 then
    if ziffer = 1 then some 3380 else if ziffer = 2 then some 5380 else if ziffer = 3 then some 8990 else none
  else if stichtag.jahr = 2026 then
    if ziffer = 1 then some 3470 else if ziffer = 2 then some 5530 else if ziffer = 3 then some 9230 else none
  else if stichtag.jahr = 2027 then
    if ziffer = 1 then some 3590 else if ziffer = 2 then some 5720 else if ziffer = 3 then some 9540 else none
  else none

/-- § 20a Abs 2 KOVG: Treffen mehrere Ziffern zu, werden ihre Beträge nebeneinander gewährt (`z1`, `z2`, `z3`: die
Voraussetzungen, Tatsachen).
@key 10008166/p20a/abs2 -/
def pauschaleCent (stichtag : Datum) (z1 z2 z3 : Bool) : Option Nat :=
  match pauschbetragCent stichtag 1, pauschbetragCent stichtag 2, pauschbetragCent stichtag 3 with
  | some a, some b, some c => some ((if z1 then a else 0) + (if z2 then b else 0) + (if z3 then c else 0))
  | _, _, _ => none

/-- § 20a Abs 2: alle drei zusammen 182,30 € im Jahr 2026, einzeln die Ziffern. -/
theorem pauschale_nebeneinander :
    pauschaleCent ⟨2026, 1, 1⟩ true true true = some 18230 ∧ pauschaleCent ⟨2026, 1, 1⟩ true false false = some 3470 ∧
    pauschaleCent ⟨2026, 1, 1⟩ false true false = some 5530 ∧ pauschaleCent ⟨2026, 1, 1⟩ false false true = some 9230 ∧
    pauschaleCent ⟨2025, 1, 1⟩ true true false = some 8760 ∧ pauschaleCent ⟨2024, 1, 1⟩ true true true = none := by decide

/-! ## Die Anpassung (§ 63 Abs 3) -/

/-- § 63 Abs 3 KOVG: Ein Betrag in Cent, mit dem Faktor in Tausendsteln vervielfacht und auf volle 10 Cent gerundet
(unter 5 Cent ab, von 5 Cent an auf).
@key 10008166/p63/abs3 -/
def anpassen (cent faktorTausendstel : Nat) : Nat := (cent * faktorTausendstel + 5000) / 10000 * 10

/-- § 63 Abs 3: die Grenze bei 5 Cent. 1,00 € mit 1,045 sind 104,5 Cent, gerundet 1,00 €; 1,05 € mit 1,000 sind 105 Cent,
aufgerundet 1,10 €. -/
theorem anpassung_rundung_grenze : anpassen 100 1045 = 100 ∧ anpassen 105 1000 = 110 ∧ anpassen 104 1000 = 100 := by decide

/-- Die Beträge der Anmerkungen für 2026 entsprechen den Beträgen 2025 mit dem Faktor 1,027 (Anmerkung zu § 113q) und
der Rundung des § 63 Abs 3. -/
theorem angaben_2026_aus_2025 :
    (∀ s ∈ [Stufe.I, .II, .III, .IV, .V],
      pflegezulageCent ⟨2026, 1, 1⟩ s = (pflegezulageCent ⟨2025, 1, 1⟩ s).map (anpassen · 1027)) ∧
    anpassen 22390 1027 = 22990 ∧ anpassen 3380 1027 = 3470 ∧ anpassen 5380 1027 = 5530 ∧
    anpassen 8990 1027 = 9230 ∧ anpassen 6040 1027 = 6200 := by decide

/-- Die Beträge der Verordnung BGBl. II Nr. 409/2026 für 2027 entsprechen den Beträgen 2026 mit dem Faktor 1,034 und der
Rundung des § 63 Abs 3. -/
theorem angaben_2027_aus_2026 :
    (∀ s ∈ [Stufe.I, .II, .III, .IV, .V],
      pflegezulageCent ⟨2027, 1, 1⟩ s = (pflegezulageCent ⟨2026, 1, 1⟩ s).map (anpassen · 1034)) ∧
    (∀ z ∈ [1, 2, 3], pauschbetragCent ⟨2027, 1, 1⟩ z = (pauschbetragCent ⟨2026, 1, 1⟩ z).map (anpassen · 1034)) ∧
    blindenfuehrzulageCent ⟨2027, 1, 1⟩ .blind = some (anpassen 22990 1034) ∧ anpassen 6200 1034 = 6410 := by decide

/-- Der Jahreswechsel: am 31. Dezember 2026 gelten die Beträge 2026, am 1. Jänner 2027 die neuen; 2028 sind sie nicht
bekannt. -/
theorem kovg_zulagen_jahreswechsel_2027 :
    pflegezulageCent ⟨2026, 12, 31⟩ .I = some 103020 ∧ pflegezulageCent ⟨2027, 1, 1⟩ .I = some 106520 ∧
    pflegezulageCent ⟨2027, 12, 31⟩ .V = some 319450 ∧ pflegezulageCent ⟨2028, 1, 1⟩ .V = none ∧
    blindenfuehrzulageCent ⟨2026, 12, 31⟩ .blind = some 22990 ∧ blindenfuehrzulageCent ⟨2027, 1, 1⟩ .blind = some 23770 ∧
    blindenfuehrzulageCent ⟨2028, 1, 1⟩ .blind = none ∧
    pauschaleCent ⟨2026, 12, 31⟩ true true true = some 18230 ∧ pauschaleCent ⟨2027, 1, 1⟩ true true true = some 18850 ∧
    pauschaleCent ⟨2027, 1, 1⟩ true false false = some 3590 ∧ pauschaleCent ⟨2027, 1, 1⟩ false true false = some 5720 ∧
    pauschaleCent ⟨2027, 1, 1⟩ false false true = some 9540 ∧ pauschaleCent ⟨2028, 1, 1⟩ true true true = none ∧
    erhoehteStufeVDrittelcent ⟨2027, 1, 1⟩ = some (4 * 319450) ∧
    erhoehteBlindenzulageDrittelcent ⟨2027, 1, 1⟩ .blind .III = some (3 * 212980 + 319450) := by decide

/-- Die Beträge 2025 im Einzelnen (Anmerkungen des RIS, BGBl. II Nr. 364/2024). -/
theorem kovg_zulagen_2025 :
    [Stufe.I, .II, .III, .IV, .V].map (pflegezulageCent ⟨2025, 1, 1⟩) =
      [some 100310, some 150370, some 200560, some 250760, some 300830] ∧
    blindenfuehrzulageCent ⟨2025, 12, 31⟩ .blind = some 22390 ∧
    [1, 2, 3].map (pauschbetragCent ⟨2025, 12, 31⟩) = [some 3380, some 5380, some 8990] := by decide

end AustrianLawLean.KOVG.Pflegezulage
