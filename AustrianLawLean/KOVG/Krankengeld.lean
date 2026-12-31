import AustrianLawLean.KOVG.Fassungen
import AustrianLawLean.KOVG.Heilfuersorge

/-!
# Krankengeld der Kriegsbeschädigten (§ 28 KOVG 1957)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 28 (`NOR40210395`).

## Geltungsbeginn

Die Regeln dieses Moduls sind die der heutigen Fassungen: § 28 seit 1. 1. 2020 (§ 26 seit 1. 1. 2020). Für einen Stichtag davor antworten
die Funktionen auf `…Am` mit `none` (`KOVG.Fassungen.gilt`); die übrigen Funktionen prüfen keinen Tag.

Zitate:
* **§ 28 Abs 1 KOVG:** „Wenn der Beschädigte infolge einer Erkrankung in dem vor dem einzelnen Krankheitsfall zuletzt
  ausgeübten Beruf arbeitsunfähig ist, gebührt ihm Krankengeld.“
* **§ 28 Abs 1 letzter Satz KOVG:** „Der Anspruch auf Krankengeld entfällt, solange der Beschädigte, abgesehen von der
  Beschädigtenrente nach diesem Bundesgesetze, während der Erkrankung ein monatliches Einkommen hat, das die Höhe der
  Grundrente und Zusatzrente eines Erwerbsunfähigen einschließlich Familienzulagen (§§ 16, 17) übersteigt.“
* **§ 28 Abs 2 Satz 2 KOVG:** „Es beträgt aber im Höchstfalle täglich ein Dreißigstel der Beschädigtenrente einschließlich
  Familienzulagen, die dem Beschädigten nach diesem Bundesgesetze bei Erwerbsunfähigkeit zustehen würde, abzüglich eines
  Dreißigstels der ihm einschließlich Familienzulagen geleisteten Beschädigtenrente.“

## Lesarten

* **Beträge in Dreißigstel:** Der Höchstbetrag je Tag ist in Dreißigstel Cent gerechnet (keine Rundung; das Gesetz nennt
  keine).
* **§ 28 Abs 1 Satz 2** („nur insoweit und so lange“): Das Modell prüft, ob eine Einkommensminderung besteht, nicht ihre Höhe.
* **§ 28 Abs 2 Satz 3** („in dieser Höchstgrenze“): Bei Zugeteilten ohne Arbeitseinkommen seit dem Dienst ist das Krankengeld
  der Höchstbetrag.

## Rechtsprechung

Abfrage Justiz, VwGH (je Paragraph) und VfGH (§§ 26, 28, 29) nach der Norm ‚KOVG‘, 28. 12. 2026, RIS-Webseite. Zu § 28 keine Treffer beim VwGH und VfGH; die 25 Treffer der Justiz zur Norm ‚KOVG‘ sind
nicht je Paragraph gelesen.

## Nicht modelliert

* § 28 Abs 2 Satz 1: Das Krankengeld, das einem bei der Österreichischen Gesundheitskasse Pflichtversicherten zustünde
  (ASVG, Satzung), ist Eingabe `asvgTagCent`.
* Die Höhe der Grund-, Zusatz- und Familienzulagen (Eingaben; siehe `KOVG.Rente`, `KOVG.Zusatzrente`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28 KOVG, Krankengeld | `kovg_krankengeld_deckel`, `kovg_krankengeld_einkommensgrenze`
namespace AustrianLawLean.KOVG.Krankengeld

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Die Tatsachen eines Krankheitsfalls (§ 28 Abs 1). Beträge je Monat in Cent. -/
structure Fall where
  /-- Arbeitsunfähig im zuletzt ausgeübten Beruf infolge der Erkrankung (Satz 1). -/
  arbeitsunfaehig : Wertung
  /-- Das Einkommen unmittelbar vor der Erkrankung ist durch sie gemindert (Satz 2). -/
  einkommenGemindert : Bool
  /-- Zugeteilter ohne Arbeitseinkommen seit dem Dienst (Abs 2 Satz 3); dann gibt es kein Einkommen, das gemindert sein
  könnte. -/
  ohneArbeitseinkommenSeitDienst : Bool
  /-- Monatliches Einkommen während der Erkrankung, ohne die Beschädigtenrente. -/
  einkommenWaehrendCent : Nat
  /-- Grundrente und Zusatzrente eines Erwerbsunfähigen samt Familienzulagen. -/
  euRenteCent : Nat

/-- § 28 Abs 1 KOVG: Besteht Anspruch auf Krankengeld? Die Einkommensgrenze des Satzes 3 schließt erst aus, wenn das
Einkommen sie „übersteigt“. Vorausgesetzt ist, dass ein Anspruch auf Heilfürsorge nach dem KOVG besteht und dass er nicht nach
§ 26 Abs 1 letzter Satz ruht, weil die gesetzliche Krankenversicherung leistet; beides prüft die Funktion nicht.
@key 10008166/p28/abs1 -/
def anspruch (f : Fall) : Wertung :=
  if decide (f.euRenteCent < f.einkommenWaehrendCent) then .nein
  else if f.einkommenGemindert then f.arbeitsunfaehig
  else if f.ohneArbeitseinkommenSeitDienst then f.arbeitsunfaehig.und .offen
  else .nein

/-- § 28 Abs 1 Satz 3: Am Grenzbetrag bleibt der Anspruch, einen Cent darüber entfällt er. -/
theorem kovg_krankengeld_einkommensgrenze (w : Wertung) (eu : Nat) :
    anspruch ⟨w, true, false, eu, eu⟩ = w ∧ anspruch ⟨w, true, false, eu + 1, eu⟩ = .nein := by
  simp [anspruch]

example : anspruch ⟨.ja, true, false, 150001, 150000⟩ = .nein := (kovg_krankengeld_einkommensgrenze .ja 150000).2

/-- § 28 Abs 1: ohne Minderung nichts; beim Zugeteilten ohne früheres Arbeitseinkommen lässt das Modell offen, ob Abs 2 Satz 3
ihm trotzdem Krankengeld gibt. -/
theorem kovg_krankengeld_faelle :
    anspruch ⟨.ja, true, false, 0, 150000⟩ = .ja ∧ anspruch ⟨.ja, false, false, 0, 150000⟩ = .nein ∧
    anspruch ⟨.ja, false, true, 0, 150000⟩ = .offen ∧ anspruch ⟨.offen, true, false, 0, 150000⟩ = .offen ∧
    anspruch ⟨.nein, true, false, 0, 150000⟩ = .nein := by decide

/-- § 28 Abs 2 Satz 2 KOVG: Der Höchstbetrag je Tag für Zugeteilte, in Dreißigstel Cent: Erwerbsunfähigenrente samt
Familienzulagen abzüglich der geleisteten Rente samt Familienzulagen (Monatsbeträge).
@key 10008166/p28/abs2/satz2 -/
def hoechstTagDreissigstel (euRenteCent geleisteteCent : Nat) : Nat := euRenteCent - geleisteteCent

/-- § 28 Abs 2 KOVG: Das tägliche Krankengeld eines Zugeteilten in Dreißigstel Cent. `asvgTagCent`: was ihm als bei der
Gesundheitskasse Pflichtversichertem zustünde; `ohneArbeitseinkommenSeitDienst`: Satz 3.
@key 10008166/p28/abs2/satz1
@key 10008166/p28/abs2/satz3 -/
def tagDreissigstel (ohneArbeitseinkommenSeitDienst : Bool) (asvgTagCent euRenteCent geleisteteCent : Nat) : Nat :=
  let h := hoechstTagDreissigstel euRenteCent geleisteteCent
  if ohneArbeitseinkommenSeitDienst then h else min (30 * asvgTagCent) h

/-- § 28 Abs 2 Satz 2: Nie mehr als der Höchstbetrag. -/
theorem kovg_krankengeld_deckel (o : Bool) (a e g : Nat) : tagDreissigstel o a e g ≤ hoechstTagDreissigstel e g := by
  unfold tagDreissigstel
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_right _ _

example : tagDreissigstel false 9999 150000 90000 ≤ hoechstTagDreissigstel 150000 90000 := kovg_krankengeld_deckel _ _ _ _

/-- § 28 Abs 2: Wer schon die volle Erwerbsunfähigenrente bezieht, bekommt als Zugeteilter kein Krankengeld; sonst zählt das
kleinere von ASVG-Betrag und Höchstbetrag, ohne Arbeitseinkommen der Höchstbetrag. -/
theorem kovg_krankengeld_hoehe :
    tagDreissigstel false 5000 150000 150000 = 0 ∧ tagDreissigstel false 1000 150000 90000 = 30000 ∧
    tagDreissigstel false 5000 150000 90000 = 60000 ∧ tagDreissigstel true 1 150000 90000 = 60000 := by decide

/-! ## Zum Stichtag -/

/-- § 28: `anspruch` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung. -/
def anspruchAm (stichtag : Grundlagen.Datum) (f : Fall) : Option Wertung :=
  Fassungen.gilt .p28 stichtag (anspruch f)

example : anspruchAm ⟨2019, 12, 31⟩ ⟨.ja, true, false, 0, 150000⟩ = none := by decide

end AustrianLawLean.KOVG.Krankengeld
