import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Dienstrechtsgesetz 1994: Pflegefreistellung der Beamten (§ 80)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung: RIS, Gesetzesnummer 20000360, geltende Fassung am 1. Jänner 2027: § 80 (`LKT40020607`, seit 1. Dezember 2025).
Die Fassung vom 28. Dezember 2022 bis 30. November 2025 (`LKT40017415`) unterscheidet sich nur in Abs 6, der auch § 80
Abs 1 lit a nannte. Bis 27. Dezember 2022 (`LKT40013468`) verlangte Abs 1 lit a den gemeinsamen Haushalt auch bei nahen
Angehörigen. Das Modell beurteilt Tage ab dem 28. Dezember 2022, davor `none`.

## Quellen

§ 80 Abs 1 lit a: „wegen der notwendigen Pflege oder Unterstützung eines erkrankten oder verunglückten nahen Angehörigen oder einer im gemeinsamen Haushalt lebenden erkrankten oder verunglückten Person, die kein naher Angehöriger ist, oder“
§ 80 Abs 1 lit c: „… sofern das Kind das zwölfte Lebensjahr noch nicht vollendet hat.“
§ 80 Abs 2: „Die Pflegefreistellung darf im Kalenderjahr das Ausmaß der auf eine Woche entfallenden dienstplanmäßigen Dienstzeit des Beamten nach § 48 Abs. 2 nicht übersteigen.“
§ 80 Abs 2a: „… das das zwölfte Lebensjahr noch nicht überschritten hat, an der Dienstleistung neuerlich verhindert ist.“
§ 80 Abs 3: „Ändert sich das Ausmaß der dienstplanmäßigen Wochendienstzeit des Beamten während des Kalenderjahres, so ist die in diesem Kalenderjahr bereits verbrauchte Zeit der Pflegefreistellung in dem Ausmaß umzurechnen, das der Änderung des Ausmaßes der dienstplanmäßigen Wochendienstzeit entspricht. Bruchteile von Stunden sind hiebei auf volle Stunden aufzurunden.“

## Lesarten

* **Nahe Angehörige** sind die im Schlussteil des Abs 1 genannten: Ehegatte, in gerader Linie Verwandte, Geschwister, Stief-,
  Wahl- und Pflegekinder, Partner. Ein Kind des Partners ist keines davon.
* **Teilzeit** (Abs 2 letzter Satz): `wochenstunden` ist die eigene dienstplanmäßige Wochendienstzeit; ein zweites Mal wird nicht
  gekürzt.
* **‚Nicht überschritten‘** (Abs 2a) und ‚nicht vollendet‘ (lit c) sind verschiedene Worte. Vor dem zwölften Geburtstag trifft beides
  zu, ab dem dreizehnten keines. Dazwischen ist Abs 2a offen.
* **Lebensjahr** wird mit dem Geburtstag erreicht: Am Tag des Geburtstags ist das Jahr vollendet.

## Befunde

* Je Kalenderjahr höchstens zwei Wochen, solange nicht schon mehr verbraucht ist (`anspruchStunden_hoechstens`).
* Die weitere Woche setzt voraus, dass die erste verbraucht ist (`zweite_woche_erst_nach_der_ersten`).

## Rechtsprechung

RIS-Suche am 1. Jänner 2027: VwGH, Rechtssätze zu § 80 K-DRG 1994: kein Treffer. OGH zu § 16 UrlG (sieben Rechtssätze,
auf das Alter von zwölf Jahren ohne Aussage).

## Nicht modelliert

@nicht-modelliert 20000360/p80/abs4: Anrechnung des im Vertragsdienstverhältnis Verbrauchten; in der Eingabe `verbraucht` enthalten, Umrechnung nach Abs 3.

* § 80 Abs 2 erster und zweiter Satz (tage- oder stundenweise; bei Schicht- oder unregelmäßigem Dienst nur volle Stunden).
* § 80 Abs 4 (Anrechnung aus dem Vertragsdienstverhältnis): in `verbraucht` einzurechnen.
* § 80 Abs 5 (Antritt von Urlaub ohne Festlegung): in `urlaubOhneFestlegung`.
* Der Ausfall der Betreuungsperson nach § 23 Abs 2 Z 1 bis 4 K-MEKG 2002 (lit b) ist eine Wertung.
* Die ‚notwendige‘ Pflege und die nachweisliche Verhinderung sind Wertungen (`notwendig`, `verhindert`).
-/
-- Modultabelle: § 80 K-DRG 1994: Pflegefreistellung | `anspruchStunden_hoechstens`

namespace AustrianLawLean.KtnDRG.Pflegefreistellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Wer gepflegt oder betreut wird. -/
inductive Person where
  | ehegatte
  | geradeLinie
  | geschwister
  /-- Leibliches Kind (gerade Linie) des Beamten. -/
  | eigenesKind
  /-- Wahl- oder Pflegekind. -/
  | wahlOderPflegekind
  | stiefkind
  | partner
  | kindDesPartners
  | sonstige
  deriving DecidableEq, Repr

/-- § 80 Abs 1 Schlussteil: nahe Angehörige. -/
def naherAngehoeriger : Person → Bool
  | .ehegatte | .geradeLinie | .geschwister | .eigenesKind | .wahlOderPflegekind | .stiefkind | .partner => true
  | .kindDesPartners | .sonstige => false

/-- § 80 Abs 1 lit a (`verhindert`: nachweislich an der Dienstleistung verhindert, Einleitung des Abs 1): wegen Pflege oder Unterstützung einer erkrankten oder verunglückten Person, wenn sie nahe angehörig
ist oder im gemeinsamen Haushalt lebt. Vor dem 28. Dezember 2022 `none`.
@key 20000360/p80/abs1 -/
def anspruchLitA (stichtag : Datum) (p : Person) (imHaushalt : Bool) (notwendig verhindert : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2022, 12, 28⟩ then none
  else if naherAngehoeriger p || imHaushalt then some (Wertung.und notwendig verhindert) else some .nein

/-- Ein Kind im Sinn von § 80 Abs 1 lit b und c: eigenes, Wahl-, Pflege-, Stiefkind oder Kind des Partners. -/
def istKind : Person → Bool
  | .eigenesKind | .wahlOderPflegekind | .stiefkind | .kindDesPartners => true
  | _ => false

/-- § 80 Abs 1 lit b: notwendige Betreuung eines Kindes, weil die ständig betreuende Person ausfällt
(`ausfall`: Gründe des § 23 Abs 2 Z 1 bis 4 K-MEKG 2002).
@key 20000360/p80/abs1/litb -/
def anspruchLitB (stichtag : Datum) (p : Person) (ausfall verhindert : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2022, 12, 28⟩ then none
  else if istKind p then some (Wertung.und ausfall verhindert) else some .nein

/-- § 80 Abs 1 lit c: Begleitung des erkrankten Kindes bei einem stationären Aufenthalt in einer Heil- und Pflegeanstalt,
sofern das Kind das zwölfte Lebensjahr noch nicht vollendet hat (am zwölften Geburtstag ist es vollendet).
@key 20000360/p80/abs1/litc -/
def anspruchLitC (stichtag geburt : Datum) (p : Person) (erkrankt stationaer : Bool) (verhindert : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2022, 12, 28⟩ then none
  else some (Wertung.und (Wertung.ofBool (istKind p && erkrankt && stationaer && Datum.lt stichtag (Datum.geburtstag geburt 12)))
    verhindert)

/-- § 80 Abs 2a lit b: das Alter für die weitere Woche. Vor dem zwölften Geburtstag `ja`, ab dem dreizehnten `nein`,
dazwischen `offen` (siehe Kopf).
@key 20000360/p80/abs2a -/
def alterFuerZweiteWoche (stichtag geburt : Datum) : Wertung :=
  if Datum.lt stichtag (Datum.geburtstag geburt 12) then .ja
  else if Datum.lt stichtag (Datum.geburtstag geburt 13) then .offen
  else .nein

/-- § 80 Abs 2a und 6: welche Kinder die weitere Woche tragen. Im gemeinsamen Haushalt eigenes, Wahl-, Pflege-, Stiefkind
oder Kind des Partners; ohne gemeinsamen Haushalt nur eigenes, Wahl- oder Pflegekind.
@key 20000360/p80/abs6 -/
def kindFuerZweiteWoche (p : Person) (imHaushalt : Bool) : Bool :=
  if imHaushalt then istKind p
  else match p with
    | .eigenesKind | .wahlOderPflegekind => true
    | _ => false

/-- § 80 Abs 2 und 2a: die noch offenen Stunden Pflegefreistellung im Kalenderjahr. `verbraucht` sind alle in diesem Jahr
verbrauchten Stunden; die weitere Woche setzt voraus, dass die erste Woche verbraucht ist und das Kind die Voraussetzungen
(`zweiteWoche`) erfüllt. Ist Letzteres offen und die erste Woche aufgebraucht, `none`. `none` auch bei negativen Eingaben.
@key 20000360/p80/abs2 -/
def anspruchStunden (wochenstunden verbraucht : Rat) (zweiteWoche : Wertung) : Option Rat :=
  if wochenstunden < 0 ∨ verbraucht < 0 then none
  else if verbraucht < wochenstunden then some (wochenstunden - verbraucht)
  else match zweiteWoche with
    | .ja => some (if 2 * wochenstunden - verbraucht < 0 then 0 else 2 * wochenstunden - verbraucht)
    | .nein => some 0
    | .offen => none

/-- § 80 Abs 3: die verbrauchten Stunden nach Änderung der Wochendienstzeit von `alt` auf `neu`, auf ganze Stunden
aufgerundet. `none`, wenn `alt` null ist.
@key 20000360/p80/abs3 -/
def umgerechnet (verbraucht alt neu : Nat) : Option Nat :=
  if alt = 0 then none else some ((verbraucht * neu + (alt - 1)) / alt)

/-- § 80 Abs 5: noch nicht verbrauchter Urlaub darf ohne vorherige Festlegung angetreten werden, wenn die Pflegefreistellung
erschöpft ist und der Zweck des Abs 2a vorliegt. @key 20000360/p80/abs5 -/
def urlaubOhneFestlegung (freistellungErschoepft : Bool) (zweckAbs2a : Wertung) : Wertung :=
  if freistellungErschoepft then zweckAbs2a else .nein

/-! ## Sätze -/

theorem anspruchStunden_hoechstens (w v r : Rat) (z : Wertung) (h : anspruchStunden w v z = some r)
    (hv : v ≤ 2 * w) : r ≤ 2 * w - v := by
  unfold anspruchStunden at h
  split at h
  · cases h
  · split at h
    · cases h; grind
    · split at h
      · cases h
        split <;> grind
      · cases h; grind
      · cases h

theorem zweite_woche_erst_nach_der_ersten (w v : Rat) (z : Wertung) (hw : ¬ (w < 0 ∨ v < 0)) (h : v < w) :
    anspruchStunden w v z = some (w - v) := by
  unfold anspruchStunden
  rw [ite_eq_right hw, ite_eq_left h]

/-- Wer die weitere Woche nicht bekommt, hat nach der ersten nichts mehr. -/
theorem ohne_kind_nichts_weiter (w v : Rat) (hw : ¬ (w < 0 ∨ v < 0)) (h : ¬ v < w) :
    anspruchStunden w v .nein = some 0 := by
  unfold anspruchStunden
  rw [ite_eq_right hw, ite_eq_right h]

/-! ## Beispiele an den Grenzen -/

example : anspruchLitA ⟨2027, 1, 4⟩ .geradeLinie false .ja .ja = some .ja := by decide +kernel
example : anspruchLitA ⟨2027, 1, 4⟩ .kindDesPartners false .ja .ja = some .nein := by decide +kernel
example : anspruchLitA ⟨2027, 1, 4⟩ .kindDesPartners true .ja .ja = some .ja := by decide +kernel
example : anspruchLitA ⟨2027, 1, 4⟩ .sonstige true .offen .ja = some .offen := by decide +kernel
example : anspruchLitA ⟨2022, 12, 27⟩ .geradeLinie false .ja .ja = none := by decide +kernel
example : anspruchLitA ⟨2022, 12, 28⟩ .geradeLinie false .ja .ja = some .ja := by decide +kernel
example : anspruchLitB ⟨2027, 1, 4⟩ .stiefkind .ja .ja = some .ja := by decide +kernel
example : anspruchLitB ⟨2027, 1, 4⟩ .geschwister .ja .ja = some .nein := by decide +kernel
example : anspruchLitC ⟨2027, 3, 9⟩ ⟨2015, 3, 10⟩ .eigenesKind true true .ja = some .ja := by decide +kernel
example : anspruchLitC ⟨2027, 3, 10⟩ ⟨2015, 3, 10⟩ .eigenesKind true true .ja = some .nein := by decide +kernel
example : anspruchLitC ⟨2027, 3, 9⟩ ⟨2015, 3, 10⟩ .eigenesKind true false .ja = some .nein := by decide +kernel
example : anspruchLitC ⟨2027, 3, 9⟩ ⟨2015, 3, 10⟩ .eigenesKind false true .ja = some .nein := by decide +kernel
example : anspruchLitC ⟨2027, 3, 9⟩ ⟨2015, 3, 10⟩ .eigenesKind true true .offen = some .offen := by decide +kernel
example : alterFuerZweiteWoche ⟨2027, 3, 9⟩ ⟨2015, 3, 10⟩ = .ja := by decide +kernel
example : alterFuerZweiteWoche ⟨2027, 3, 10⟩ ⟨2015, 3, 10⟩ = .offen := by decide +kernel
example : alterFuerZweiteWoche ⟨2028, 3, 9⟩ ⟨2015, 3, 10⟩ = .offen := by decide +kernel
example : alterFuerZweiteWoche ⟨2028, 3, 10⟩ ⟨2015, 3, 10⟩ = .nein := by decide +kernel
example : kindFuerZweiteWoche .stiefkind true = true := by decide
example : kindFuerZweiteWoche .stiefkind false = false := by decide
example : kindFuerZweiteWoche .eigenesKind false = true := by decide
example : kindFuerZweiteWoche .wahlOderPflegekind false = true := by decide
example : anspruchStunden 40 16 .nein = some 24 := by decide +kernel
example : anspruchStunden 40 40 .ja = some 40 := by decide +kernel
example : anspruchStunden 40 80 .ja = some 0 := by decide +kernel
example : anspruchStunden 40 90 .ja = some 0 := by decide +kernel
example : anspruchStunden 40 40 .offen = none := by decide +kernel
example : anspruchStunden 40 40 .nein = some 0 := by decide +kernel
example : anspruchStunden (-1) 0 .ja = none := by decide +kernel
example : umgerechnet 10 40 20 = some 5 := by decide
example : umgerechnet 9 40 20 = some 5 := by decide
example : umgerechnet 10 0 20 = none := by decide
example : urlaubOhneFestlegung true .ja = .ja := by decide
example : urlaubOhneFestlegung false .ja = .nein := by decide
example : anspruchStunden 40 16 .offen = some 24 :=
  (zweite_woche_erst_nach_der_ersten 40 16 .offen (by decide +kernel) (by decide +kernel)).trans (by decide +kernel)
example : anspruchStunden 40 50 .nein = some 0 :=
  ohne_kind_nichts_weiter 40 50 (by decide +kernel) (by decide +kernel)
example : (24 : Rat) ≤ 2 * 40 - 16 := anspruchStunden_hoechstens 40 16 24 .nein (by decide +kernel) (by decide +kernel)

end AustrianLawLean.KtnDRG.Pflegefreistellung
