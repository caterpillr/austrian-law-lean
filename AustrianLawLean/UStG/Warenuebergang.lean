import AustrianLawLean.UStG.Vorsteuer
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steuerschuld bei inländischen Lieferungen und bestimmten Leistungen
UStG § 19 Abs 1d und 1e, § 11 Abs 1a, UStBBKV §§ 1–2 und Schrott-UStV §§ 1–3.
Steuerpflichtige Inlandsvorgänge ab 2026 ohne andere Übergangstatbestände.
Die Einreihung nach KN, die Anlage zur Schrott-UStV und das Entgelt einer
einheitlichen Rechnung sind vorab zu prüfen. Gemischte Warenkörbe bleiben offen.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 19 (NOR40273700).

§ 19 Abs 1e Satz 2 (Haftung): „Der leistende Unternehmer haftet für diese Steuer.“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 11 (NOR40273699)
* UStBBKV § 1 (NOR40158518)
* UStBBKV § 2 (NOR40162522)
* Schrott-UStV § 1 (NOR40087858)
* Schrott-UStV § 2 (NOR40142548)
* Schrott-UStV § 3 (NOR40087860)

## Geprüfte Werte

Am 20.12.2026 gegen den RIS-Text gelesen: Schwelle „mindestens 5 000 Euro“ für Konsolen, Laptops und Tablets (UStBBKV § 2 Z 1) und für Mobilfunkgeräte und integrierte Schaltkreise (§ 19 Abs 1e lit b), „weniger als 5 000 Euro“ als Grenze des Verzichts bei Metallen (§ 2 Z 4 lit b), beide Voraussetzungen der Gaslieferung (§ 2 Z 2: Haupttätigkeit Weiterlieferung und untergeordneter Eigenverbrauch), „überwiegend“ für Zusammensetzungen (Schrott-UStV § 3 Satz 1). Der Verzicht des liefernden Unternehmers bei Metallen unter 5 000 Euro macht ihn zum Steuerschuldner (§ 2 Z 4 lit b Satz 2).

## Befristung der EU-Ermächtigung

Art 199a Abs 1 der Richtlinie 2006/112/EG gestattet die Umkehrung der Steuerschuldnerschaft befristet. Nach der Richtlinie (EU) 2026/2653 des Rates vom 30. November 2026 (Art 1 Z 1; im Amtsblatt vom 1.12.2026, in Kraft am zwanzigsten Tag danach, also am 21.12.2026; abgerufen bei CELLAR am 20.12.2026) bis 31. Dezember 2030, davor bis 31. Dezember 2026. Die UStBBKV enthält selbst keine Befristung (§ 3 regelt nur das Inkrafttreten). Das Modell nimmt den Tag des Umsatzes und das Ende der Ermächtigung als Eingabe: Liegt der Umsatz nach dem Ende, bleibt die Steuerschuld offen, ohne dass das Modell entscheidet. Ob die Schrott-Umsatzsteuerverordnung auf Art 199a beruht, ist nicht geprüft; sie ist hier vorsorglich gleich behandelt.

## Verwaltungslesart

Die BMF-FAQ zur UStBBKV (nicht gelesen, nicht im Richtlinienregister) wird für die Zusammenzählung der Entgelte mehrerer Warenarten einer Rechnung genannt: Mobiltelefone getrennt, Konsolen, Laptops und Tablets zusammen. Das ist eine Verwaltungsmeinung, nicht der Wortlaut des § 2 Z 1 („in der Rechnung ausgewiesene Entgelt“). Das Modell führt beide Lesarten (Gruppierung) und lässt das Ergebnis offen, wo sie verschieden ausgehen.

## Rechtsprechung
VwGH 22.3.2023, Ra 2022/13/0088 (ECLI:AT:VWGH:2023:RA2022130088.L00) trennt Steuerpflicht und Schuldnerzuordnung. Die Steuerpflicht ist Vorbedingung, die Warenaufteilung eine eigene Prüfung.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`, 20.12.2026): 80 Mutanten, 75 gültig, 71 getötet, 4 überlebt, 5 ungültig. Die Überlebenden sind gleichwertig: Tausch der Warenarten Laptops und Tablets und der beiden Lesarten in den Gruppen (Summe, Oder der Wertungen und der Vergleich sind symmetrisch).

## Nicht modelliert
Die Einreihung nach KN ist von der hier geprüften Steuerschuld getrennt. Die Haftung des Leistenden ist nur dem Grunde nach gerechnet (Funktion haftung), nicht Umfang und Inanspruchnahme.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p19/abs1, 10004873/p19/abs1a, 10004873/p19/abs1b, 10004873/p19/abs1c, 10004873/p19/abs1d: Andere Fälle der Steuerschuld des Empfängers und die Ermächtigung der Verordnung sind nicht gerechnet.
@nicht-modelliert 10004873/p19/abs2-5, 20008656/p2/t1/satz1: Andere Absätze des § 19 und der Einleitungssatz des § 2 sind nicht Gegenstand der Teilprüfung.
@nicht-modelliert 20008656/p2/z4/lita/satz2, 20008656/p2/z4/lita/strich1, 20008656/p2/z4/lita/strich2, 20008656/p2/z4/lita/strich3: Die Ausnahmen bei Metallen (Positionen, Schrott-Umsatzsteuerverordnung, Differenzbesteuerung) sind vorab zu prüfen und stehen im Konstruktor metallNachAusnahmen.
@nicht-modelliert 20005349/p2/t1/satz1, 20005349/p2/z3/satz3, 20005349/p3/t1/satz2: Die Einreihung der Gegenstände (Anlage, Bruchgold, gereinigte oder gepresste Gegenstände) ist bei der Einreihung vorab zu würdigen.
## Befunde
KN-Zuordnung, Steuerpflicht und Sonderfälle sind vorzuprüfen. Gemischte Bündel verschiedener Warengruppen bleiben offen. Stand 20.12.2026 gilt Art 199a MwStSystRL bis Ende 2026, nach RL (EU) 2026/2653 (in Kraft ab 21.12.2026) bis Ende 2030; die UStBBKV selbst trägt keine Befristung. Die Zusammenzählung mehrerer Warenarten ist eine Verwaltungslesart (BMF-FAQ, nicht gelesen).

## Spannungen

* **Wortlaut gegen Verwaltungslesart** (gruppen) — UStBBKV § 2 Z 1 („in der Rechnung ausgewiesene Entgelt“) gegen die BMF-FAQ zur UStBBKV (nicht gelesen): Die Verwaltung zählt Konsolen, Laptops und Tablets einer Rechnung zusammen; je Warenart für sich bleibt dieselbe Rechnung vielleicht unter der Schwelle. Die Spannung bleibt offen; das Modell führt beide Lesarten und das Ergebnis ist dazwischen offen.
-/
-- Modultabelle: Steuerschuld bei inländischen Lieferungen und bestimmten Leistungen | `warenuebergang_privat`, `metall_verzicht_grenze`, `metall_unter_grenze_verzicht`, `gas_ohne_weiterverkauf`, `schuld_nach_ende_der_ermaechtigung_offen`, `haftung_gdw_uebergang`, `gruppen_summe_schwelle`
namespace AustrianLawLean.UStG.Warenuebergang
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.UStG.Rechnung (Umstaende Rechnung Mangel mangelReverseCharge)

/-- Waren und Leistungen, für die die Steuerschuld auf den Unternehmer als Empfänger übergehen kann. Die Wertungen
    zu Gas und Strom (Haupttätigkeit Weiterlieferung, untergeordneter Eigenverbrauch) und der Verzicht bei Metallen sind
    Eingaben, keine Voreinstellung. -/
inductive Ware where
  | mobilOderChip | konsoleLaptopTablet | emissionsrecht
  /-- UStBBKV § 2 Z 2: Die Haupttätigkeit des Empfängers besteht in der Weiterlieferung, sein eigener Verbrauch ist
      von untergeordneter Bedeutung (beide unbestimmte Rechtsbegriffe). -/
  | gasStrom (weiterverkaufHaupttaetigkeit eigenverbrauchUntergeordnet : Wertung)
  | energieZertifikat | steuerpflichtigesAnlagegold
  /-- UStBBKV § 2 Z 4: Metalle, die nach den Ausnahmen der lit a unter die Regelung fallen. Der Verzicht des
      liefernden Unternehmers nach lit b ist ausgeübt (ja), nicht ausgeübt (nein) oder noch offen. -/
  | metallNachAusnahmen (verzichtAusgeuebt : Wertung)
  | schrottAnlage | schrottBearbeitungZ2 | bruchgoldZ3
  /-- Schrott-UStV § 3 Satz 1: Zusammensetzung aus Gegenständen der Anlage und anderen Gegenständen; der Anteil der
      Anlagengegenstände am Gesamtentgelt (das Entgelt der Lieferung) in Cent. -/
  | schrottMischung (anlageCent : Nat)
  | unklar
  deriving Repr, DecidableEq

/-- Das Ende der Ermächtigung nach Art 199a Abs 1 der Richtlinie 2006/112/EG in der Fassung der Richtlinie (EU) 2026/2653
    (Art 1 Z 1), als Eingabe in die Prüfung (31. Dezember 2030). -/
def art199aEnde : Datum := ⟨2030,12,31⟩

/-- Ob der Empfänger die Steuer schuldet, wenn er Unternehmer ist, nur nach der Ware und dem Entgelt in Cent des
    Rechnungsausweises: ja (Empfänger schuldet), nein (der Leistende bleibt Schuldner), offen. -/
def uebergang (w : Ware) (cent : Nat) : Wertung :=
  match w with
  | .unklar => .offen
  | .mobilOderChip | .konsoleLaptopTablet => Wertung.ofBool (decide (500000 ≤ cent))
  | .gasStrom h e => h.und e
  | .metallNachAusnahmen v => if cent < 500000 then v.nicht else .ja
  | .schrottMischung a => Wertung.ofBool (decide (cent < 2 * a))
  | _ => .ja

/-- Steuerschuld des Empfängers nach UStG § 19 Abs 1e, UStBBKV § 1 Satz 1 und Schrott-UStV § 1 Satz 1. Der Umsatztag und
    das Ende der EU-Ermächtigung sind Eingaben; nach dem Ende bleibt die Schuld offen. Ist der Empfänger kein
    Unternehmer, geht die Steuerschuld nicht über (nein), nur wenn er Unternehmer ist. Ergebnis ja: Empfänger schuldet;
    nein: Leistender bleibt Schuldner; offen: nicht entschieden. none heißt immer eine unmögliche Eingabe (Datum ungültig,
    vor 2026, Entgelt null, Anlagenanteil über dem Gesamtentgelt); ein Umsatz vor 2026 ist nicht modelliert.
    @key 20008656/p1/t1/satz1, 20008656/p2/z1, 20008656/p2/z2, 20008656/p2/z3, 20008656/p2/z4/lita/satz1, 20008656/p2/z4/litb, 20008656/p2/z5
    @key 20005349/p1/t1/satz1, 20005349/p2/z1, 20005349/p2/z2, 20005349/p2/z3/satz1, 20005349/p2/z3/satz2, 20005349/p3/t1/satz1
    @key 10004873/p19/abs1e/satz1, 10004873/p19/abs1e/lita, 10004873/p19/abs1e/litb
    -/
def schuld (ende tag : Datum) (w : Ware) (unternehmer : Bool) (cent : Nat) : Option Wertung := do
  guard (tag.gueltig && ende.gueltig && decide (2026 ≤ tag.jahr) && decide (0 < cent))
  match w with
  | .schrottMischung a => guard (a ≤ cent)
  | _ => pure ()
  if !unternehmer then return .nein
  if !tag.le ende then return .offen
  return uebergang w cent

/-- Haftung des leistenden Unternehmers für die Steuer, die der Empfänger schuldet (UStG § 19 Abs 1e Satz 2, UStBBKV § 1 Satz 2,
    Schrott-UStV § 1 Satz 2): ja heißt, der Leistende haftet, er bleibt aber nicht Schuldner. Es ist eine eigene
    Rechtsfolge neben dem Übergang der Steuerschuld; Umfang und Inanspruchnahme sind nicht gerechnet.
    @key 20008656/p1/t1/satz2, 20005349/p1/t1/satz2
    -/
def haftung (ende tag : Datum) (w : Ware) (unternehmer : Bool) (cent : Nat) : Option Wertung :=
  schuld ende tag w unternehmer cent

/-- Er haftet genau dann, wenn der Empfänger die Steuer schuldet. -/
theorem haftung_gdw_uebergang (ende tag : Datum) (w : Ware) (u : Bool) (c : Nat) :
    haftung ende tag w u c = some .ja ↔ schuld ende tag w u c = some .ja := Iff.rfl

/-- Nur die zusätzlichen RC-Merkmale der Rechnung nach der bestehenden Lesart. -/
inductive Zusatz where
  /-- Die Eingaben widersprechen sich (Umsatz an Unternehmer, aber der Empfänger ist keiner; Übergang behauptet, aber
      keiner festgestellt) oder sind unmöglich. -/
  | unmoeglicheEingabe
  /-- Der Übergang der Steuerschuld ist offen; damit steht auch nicht fest, welche Rechnungsmerkmale nötig sind. -/
  | schuldOffen
  | maengel (liste : List Mangel)
  deriving Repr, DecidableEq

def zusatz (ende tag : Datum) (w : Ware) (unternehmer : Bool) (u : Umstaende) (cent : Nat) (r : Rechnung) : Zusatz :=
  if u.anUnternehmer && !unternehmer then .unmoeglicheEingabe
  else match schuld ende tag w unternehmer cent with
    | none => .unmoeglicheEingabe
    | some .offen => .schuldOffen
    | some s =>
      if u.reverseCharge && s != .ja then .unmoeglicheEingabe
      else .maengel (mangelReverseCharge {u with reverseCharge := decide (s = .ja)} r)

/-- Schrott-UStV § 3 Satz 1, überwiegender Entgeltanteil, nicht Gewicht: überwiegend heißt mehr als die Hälfte (Annahme, bei
    genau der Hälfte nicht überwiegend). Satz 2 setzt die Einordnung voraus. Unmögliche Eingaben (Gesamtentgelt null oder
    Anteil über dem Gesamtentgelt) ergeben none.
    @key 20005349/p3/t1/satz1
    -/
def mischung (anlage gesamt : Nat) : Option Bool :=
  if 0 < gesamt ∧ anlage ≤ gesamt then some (decide (gesamt < 2 * anlage)) else none

/-- Die Mischung als Ware stimmt mit der eigenständigen Prüfung überein: Ist das Entgelt der Lieferung das Gesamtentgelt, so
    geht die Steuerschuld bei überwiegendem Anlagenanteil über (bei möglichen Eingaben und einem Empfänger, der
    Unternehmer ist). -/
theorem mischung_verbunden (ende tag : Datum) (a g : Nat) (b : Bool) (hm : mischung a g = some b)
    (ht : tag.gueltig = true) (he : ende.gueltig = true) (hj : 2026 ≤ tag.jahr) (hle : tag.le ende = true) :
    schuld ende tag (.schrottMischung a) true g = some (Wertung.ofBool b) := by
  unfold mischung at hm
  by_cases h : 0 < g ∧ a ≤ g
  · simp only [h] at hm
    have hb : decide (g < 2 * a) = b := Option.some.inj hm
    subst hb
    simp [schuld, uebergang, ht, he, hj, h.1, h.2, hle, guard]
  · simp only [h] at hm
    exact absurd hm (by simp)

example : mischung 50 100 = some false ∧ mischung 51 100 = some true := by decide

theorem warenuebergang_privat (ende tag : Datum) (w : Ware) (n : Nat) (ht : tag.gueltig = true) (he : ende.gueltig = true)
    (hj : 2026 ≤ tag.jahr) (hn : 0 < n) (hs : ∀ a, w ≠ .schrottMischung a) :
    schuld ende tag w false n = some .nein := by
  cases w <;> simp_all [schuld, guard]

/-- Ab 5 000 Euro Entgelt geht die Steuerschuld bei Metallen über, ob der Verzicht ausgeübt wird, offen ist oder nicht. -/
theorem metall_verzicht_grenze (ende tag : Datum) (v : Wertung) (n : Nat) (h : 500000 ≤ n) (ht : tag.gueltig = true)
    (he : ende.gueltig = true) (hj : 2026 ≤ tag.jahr) (hle : tag.le ende = true) :
    schuld ende tag (.metallNachAusnahmen v) true n = some .ja := by
  simp [schuld, uebergang, Nat.not_lt.mpr h, ht, he, hj, show 0 < n by omega, hle, guard]

/-- Unter 5 000 Euro Entgelt hängt es am Verzicht (UStBBKV § 2 Z 4 lit b): Wird er ausgeübt, bleibt der Leistende Schuldner; wird er
    nicht ausgeübt, geht die Steuerschuld über; ist er offen, ist es auch die Steuerschuld. -/
theorem metall_unter_grenze_verzicht (ende tag : Datum) (n : Nat) (h : n < 500000) (hn : 0 < n) (ht : tag.gueltig = true)
    (he : ende.gueltig = true) (hj : 2026 ≤ tag.jahr) (hle : tag.le ende = true) :
    schuld ende tag (.metallNachAusnahmen .ja) true n = some .nein ∧
    schuld ende tag (.metallNachAusnahmen .nein) true n = some .ja ∧
    schuld ende tag (.metallNachAusnahmen .offen) true n = some .offen := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [schuld, uebergang, h, ht, he, hj, hn, hle, Wertung.nicht, guard]

/-- Gas oder Strom: Ist die Haupttätigkeit nicht die Weiterlieferung, geht die Steuerschuld nicht über, auch wenn der
    untergeordnete Eigenverbrauch offen ist (feststehend schlägt offen). -/
theorem gas_ohne_weiterverkauf (ende tag : Datum) (e : Wertung) (n : Nat) (ht : tag.gueltig = true)
    (he : ende.gueltig = true) (hj : 2026 ≤ tag.jahr) (hn : 0 < n) (hle : tag.le ende = true) :
    schuld ende tag (.gasStrom .nein e) true n = some .nein := by
  simp [schuld, uebergang, ht, he, hj, hn, hle, Wertung.und, guard]

/-- Nach dem Ende der EU-Ermächtigung bleibt die Steuerschuld offen, auch bei einer Ware ab jeder Grenze. -/
theorem schuld_nach_ende_der_ermaechtigung_offen (ende tag : Datum) (w : Ware) (n : Nat) (ht : tag.gueltig = true)
    (he : ende.gueltig = true) (hj : 2026 ≤ tag.jahr) (hn : 0 < n) (hle : tag.le ende = false)
    (hs : ∀ a, w ≠ .schrottMischung a) :
    schuld ende tag w true n = some .offen := by
  cases w <;> simp_all [schuld, guard]

example : schuld art199aEnde ⟨2026,12,20⟩ .konsoleLaptopTablet true 499999 = some .nein ∧
    schuld art199aEnde ⟨2026,12,20⟩ .konsoleLaptopTablet true 500000 = some .ja ∧
    schuld art199aEnde ⟨2026,12,20⟩ .schrottAnlage true 1 = some .ja ∧
    schuld art199aEnde ⟨2026,12,20⟩ (.metallNachAusnahmen .offen) true 499999 = some .offen ∧
    schuld art199aEnde ⟨2026,12,20⟩ (.metallNachAusnahmen .ja) true 499999 = some .nein ∧
    schuld art199aEnde ⟨2026,12,20⟩ .unklar true 1 = some .offen ∧
    schuld art199aEnde ⟨2030,12,31⟩ .emissionsrecht true 1 = some .ja ∧
    schuld art199aEnde ⟨2031,1,1⟩ .emissionsrecht true 1 = some .offen ∧
    schuld art199aEnde ⟨2025,12,31⟩ .emissionsrecht true 1 = none ∧
    schuld art199aEnde ⟨2026,12,20⟩ .emissionsrecht true 0 = none ∧
    schuld art199aEnde ⟨2026,12,20⟩ (.schrottMischung 101) true 100 = none ∧
    schuld art199aEnde ⟨2026,12,20⟩ (.schrottMischung 51) true 100 = some .ja ∧
    schuld art199aEnde ⟨2026,12,20⟩ (.schrottMischung 50) true 100 = some .nein := by decide

/-- Wie die Entgelte mehrerer Warenarten einer Rechnung für die Schwelle von 5 000 Euro gezählt werden. -/
inductive Gruppierung where
  /-- Verwaltungslesart (BMF-FAQ, nicht gelesen): Mobiltelefone getrennt, Konsolen, Laptops und Tablets zusammen. -/
  | zusammengezaehlt
  /-- Jede Warenart für sich nach dem Entgelt dieser Warenart. -/
  | jeWarenart
  deriving Repr, DecidableEq

/-- Die Steuerschuld je Entgeltgruppe einer Rechnung nach einer Lesart der Zusammenzählung: zuerst Mobiltelefone, dann
    Konsolen, Laptops und Tablets. Nur Waren der einen Rechnung; Nebenleistungen vorab zuordnen, bei Anzahlungen das
    Gesamtentgelt zugrunde legen. Null heißt keine Ware dieser Art (none, unmögliche Eingabe für die Gruppe).
    @key 20008656/p2/z1 -/
def gruppenLesart (g : Gruppierung) (ende tag : Datum) (mobil konsolen laptops tablets : Nat) :
    Option Wertung × Option Wertung :=
  let m := schuld ende tag .mobilOderChip true mobil
  match g with
  | .zusammengezaehlt => (m, schuld ende tag .konsoleLaptopTablet true (konsolen + laptops + tablets))
  | .jeWarenart =>
    let a := schuld ende tag .konsoleLaptopTablet true konsolen
    let b := schuld ende tag .konsoleLaptopTablet true laptops
    let c := schuld ende tag .konsoleLaptopTablet true tablets
    (m, [a, b, c].foldl (fun acc x => match acc, x with
      | none, y => y
      | y, none => y
      | some p, some q => some (p.oder q)) none)

/-- Beide Lesarten der Zusammenzählung, abgeglichen: Gehen sie verschieden aus, ist die Gruppe offen. -/
def gruppen (ende tag : Datum) (mobil konsolen laptops tablets : Nat) : Option Wertung × Option Wertung :=
  let a := gruppenLesart .zusammengezaehlt ende tag mobil konsolen laptops tablets
  let b := gruppenLesart .jeWarenart ende tag mobil konsolen laptops tablets
  let gl := fun (x y : Option Wertung) => if x = y then x else some .offen
  (gl a.1 b.1, gl a.2 b.2)

/-- Die Summe der Entgelte von Konsolen, Laptops und Tablets einer Rechnung erreicht zusammen die Schwelle, jede Warenart
    für sich nicht: Die Lesarten gehen verschieden aus, die Gruppe ist offen. -/
theorem gruppen_summe_schwelle :
    (gruppen art199aEnde ⟨2026,12,20⟩ 0 200000 200000 100000).2 = some .offen := by decide

example : gruppen art199aEnde ⟨2026,12,20⟩ 300000 0 300000 200000 = (some .nein, some .offen) ∧
    gruppen art199aEnde ⟨2026,12,20⟩ 300000 0 300000 0 = (some .nein, some .nein) ∧
    gruppen art199aEnde ⟨2026,12,20⟩ 499999 0 1 0 = (some .nein, some .nein) ∧
    gruppen art199aEnde ⟨2026,12,20⟩ 500000 0 500000 0 = (some .ja, some .ja) := by decide

-- Zusatzprüfung der Rechnung: Eingaben, die sich widersprechen, offene Steuerschuld und Mängel bei Übergang.
example : zusatz art199aEnde ⟨2026,12,20⟩ .emissionsrecht false { sonderfall := .keiner, anUnternehmer := true } 1 { gesamtbetrag := 100 } =
      .unmoeglicheEingabe ∧
    zusatz art199aEnde ⟨2026,12,20⟩ .emissionsrecht true { sonderfall := .keiner, anUnternehmer := true } 1 { gesamtbetrag := 100 } =
      .maengel (mangelReverseCharge { sonderfall := .keiner, anUnternehmer := true, reverseCharge := true } { gesamtbetrag := 100 }) ∧
    zusatz art199aEnde ⟨2026,12,20⟩ .emissionsrecht true { sonderfall := .keiner, anUnternehmer := true } 1 { gesamtbetrag := 100 } ≠
      .maengel [] ∧
    zusatz art199aEnde ⟨2026,12,20⟩ .emissionsrecht false { sonderfall := .keiner } 1 { gesamtbetrag := 100 } = .maengel [] ∧
    zusatz art199aEnde ⟨2026,12,20⟩ .emissionsrecht true { sonderfall := .keiner } 0 { gesamtbetrag := 100 } = .unmoeglicheEingabe ∧
    zusatz art199aEnde ⟨2026,12,20⟩ .unklar true { sonderfall := .keiner } 1 { gesamtbetrag := 100 } = .schuldOffen ∧
    zusatz art199aEnde ⟨2026,12,20⟩ .emissionsrecht false { sonderfall := .keiner, reverseCharge := true } 1 { gesamtbetrag := 100 } =
      .unmoeglicheEingabe := by decide

-- Gruppen: Jede Warenart für sich oder zusammengezählt; die Lesarten gehen bei einer einzelnen großen Warenart gleich aus.
example : gruppen art199aEnde ⟨2026,12,20⟩ 0 500000 0 0 = (none, some .ja) ∧
    gruppen art199aEnde ⟨2026,12,20⟩ 0 0 0 500000 = (none, some .ja) ∧
    gruppen art199aEnde ⟨2026,12,20⟩ 0 0 500000 0 = (none, some .ja) ∧
    gruppen art199aEnde ⟨2026,12,20⟩ 0 500000 300000 0 = (none, some .ja) ∧
    gruppenLesart .jeWarenart art199aEnde ⟨2026,12,20⟩ 0 500000 300000 0 = (none, some .ja) ∧
    gruppenLesart .jeWarenart art199aEnde ⟨2026,12,20⟩ 0 0 0 500000 = (none, some .ja) ∧
    gruppenLesart .jeWarenart art199aEnde ⟨2026,12,20⟩ 0 300000 300000 0 = (none, some .nein) ∧
    gruppenLesart .zusammengezaehlt art199aEnde ⟨2026,12,20⟩ 0 300000 300000 0 = (none, some .ja) := by decide

end AustrianLawLean.UStG.Warenuebergang
