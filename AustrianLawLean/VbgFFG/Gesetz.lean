import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Familienförderungsgesetz – Vlbg. FFG (Familienbegriff, Vorrang anderer Leistungen, Abgabenfreiheit)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000426, abgerufen am 28. Dezember 2026 (Stand 29. Dezember 2026).
Dokumentnummern (LVB…): § 2 LVB40006042 (seit 27. 9. 1989), § 3 LVB40006043 (seit 27. 9. 1989), § 4 (seit 1. 4. 2021; nicht modelliert), § 9 LVB40006049 (seit 27. 9. 1989). Für § 2, § 3 und § 9 führt das RIS keine frühere Fassung; für § 4 ist die
Fassung vor dem 1. 4. 2021 nicht verglichen.

Modelliert: § 2 Abs 1 (Familie) mit dem Schlussteil für beide Punkte, § 3 Abs 5 (Vorrang anderer Leistungen), § 9 (Abgabenfreiheit).

Nicht modelliert: § 1 (Ziele), § 2 Abs 2 und 3 (Verwandte im Haushalt, Adoptiveltern: Eingaben für § 2 Abs 1 nach dem Wortlaut),
§ 3 Abs 1 bis 4 (Förderungsgrundsätze, Förderungszusage, Abwicklung), § 4 (Familienzuschüsse: Abs 1 verpflichtet die Landesregierung, Abs 2 „können gewährt werden“ unter Bedingungen,
Höhe nach den Richtlinien; Abs 4 Pfändungsschutz mit der Ausnahme für die Sozialhilfebehörde), § 5 (Familienpass; Richtlinien), § 6
(sonstige Förderungen: Ermessen), § 7 und § 8 (Familienbeirat, Geschäftsführung), § 10 und § 11 (Inkrafttreten der Novellen
2020 und 2022).

## Geltungsbeginn

`familie`, `vorrangFrei` und `abgabenbefreiung` geben den Wortlaut der Fassung wieder, die das RIS am 28. Dezember 2026 ausweist;
`familieAm` und `abgabenbefreiungAm` geben vor dem Inkrafttreten am 27. 9. 1989 `offen`. Für § 2 Abs 1 führt das RIS keine frühere Fassung.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: `judikatur "Familienförderungsgesetz"` in Vwgh, Lvwg, Vfgh: kein Treffer zu einer Stelle,
die hier modelliert ist.

## Befunde

* Der Familienbegriff verlangt eine eheliche Gemeinschaft oder einen Elternteil, und in beiden Fällen ein unversorgtes Kind im
  gemeinsamen Haushalt. Der Wortlaut sagt „eheliche Gemeinschaften“; ob eine Lebensgemeinschaft darunter fällt, sagt das Gesetz nicht
  (Lesart: die Eingabe `eheGemeinschaft` ist dann nicht erfüllt). Lit b (ein Elternteil mit unversorgtem Kind im Haushalt)
  bleibt davon unberührt. Das Wort „unversorgt“ ist im Gesetz nicht bestimmt: Es bleibt eine Wertung, bis die Richtlinien es festlegen.
* § 3 Abs 5 schränkt die Förderung nur „insoweit“ ein. Wo eine gleichartige Leistung anderer Stellen erbracht wird, ist der Umfang
  der Förderung nicht gerechnet (`offen`); nur dort, wo keine gleichartige Leistung besteht, steht der Vorrang nicht entgegen.
* § 9 befreit nur Amtshandlungen „aufgrund dieses Gesetzes“ von Landes- und Gemeindeverwaltungsabgaben. Andere Gebühren
  (Bundesgebühren, Abgaben nach anderen Gesetzen) sind nicht berührt.

## Verweise

Keine Verweise auf andere Gesetzesmodule.
-/

-- Modultabelle: § 2 Abs 1, § 3 Abs 5, § 9 Vlbg. FFG | `vbg_familie_ohne_kind_nein`

namespace AustrianLawLean.VbgFFG.Gesetz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Eine Wertung im Sinn von `Grundlagen.Wertung.Wertung`. -/
abbrev W := Grundlagen.Wertung.Wertung

/-- § 2 Abs 1 (Familie): eheliche Gemeinschaft oder ein Elternteil (Buchstaben a und b), und der Schlussteil „mit mindestens einem
    unversorgten Kind, das im gemeinsamen Haushalt lebt“ für beide. Fehlt eine Gemeinschaft oder ein Kind im Haushalt, ist das
    Ergebnis `nein` (Tatsachen schließen aus); sonst entscheidet, ob das Kind unversorgt ist (Wertung `unversorgt`).

    @key 20000426/p2/abs1 -/
def familie (eheGemeinschaft einElternteil kindImHaushalt : Bool) (unversorgt : W) : W :=
  if !(eheGemeinschaft || einElternteil) || !kindImHaushalt then .nein else unversorgt

/-- § 3 Abs 5: Förderungen sind nur insoweit zu gewähren, als nicht eine andere Gebietskörperschaft, ein Sozialversicherungsträger
    oder eine sonstige Körperschaft öffentlichen Rechts Leistungen für gleichartige Zwecke erbringt (Eingabe: ob das der Fall
    ist). Keine gleichartige Leistung: der Vorrang
    steht nicht entgegen (`ja`). Eine gleichartige Leistung: der Umfang der Förderung ist nicht gerechnet (`offen`), denn „nur
    insoweit“ verlangt die Höhe der anderen Leistung.

    @key 20000426/p3/abs5 -/
def vorrangFrei (andereGleichartig : W) : W :=
  match andereGleichartig with
  | .nein => .ja
  | .ja => .offen
  | .offen => .offen

/-- Ergebnis der Abgabenbefreiung nach § 9. -/
inductive Befreiung where
  /-- Frei von Landes- und Gemeindeverwaltungsabgaben. -/
  | befreit
  /-- Nicht durch dieses Gesetz befreit (andere Gebühren können anfallen). -/
  | nichtNachDiesemGesetz
  /-- Vor dem Inkrafttreten am 27. 9. 1989 nicht geprüft. -/
  | offen
  deriving DecidableEq, Repr

/-- Das Gesetz gilt seit dem 27. 9. 1989 (§ 2, § 3 und § 9: RIS, ohne frühere Fassung). Vor diesem Stichtag ist keine Aussage
    gemacht. -/
def inKraft (stichtag : Grundlagen.Datum) : Bool :=
  !Grundlagen.Datum.lt stichtag ⟨1989, 9, 27⟩

/-- § 2 Abs 1 am Stichtag: vor dem 27. 9. 1989 `offen`, sonst die Familiendefinition. -/
def familieAm (stichtag : Grundlagen.Datum) (eheGemeinschaft einElternteil kindImHaushalt : Bool) (unversorgt : W) : W :=
  if inKraft stichtag then familie eheGemeinschaft einElternteil kindImHaushalt unversorgt else .offen

/-- § 9: Amtshandlungen aufgrund dieses Gesetzes sind frei von Landes- und Gemeindeverwaltungsabgaben. Die Eingabe
    `aufgrundDiesesGesetzes` sagt, ob die Amtshandlung auf diesem Gesetz beruht; ob sie darunter fällt, ist die Vorfrage.

    @key 20000426/p9 -/
def abgabenbefreiung (aufgrundDiesesGesetzes : Bool) : Befreiung :=
  if aufgrundDiesesGesetzes then .befreit else .nichtNachDiesemGesetz

/-- § 9 am Stichtag: vor dem 27. 9. 1989 `offen`, sonst die Befreiung. -/
def abgabenbefreiungAm (stichtag : Grundlagen.Datum) (aufgrundDiesesGesetzes : Bool) : Befreiung :=
  if inKraft stichtag then abgabenbefreiung aufgrundDiesesGesetzes else .offen

-- Beispiele und Sätze

/-- Beispiel: Vor dem Inkrafttreten (1. 9. 1989) ist die Familiendefinition nicht geprüft: `offen`. -/
example : familieAm ⟨1989, 9, 1⟩ true false true .ja = .offen := by decide

/-- Beispiel: Am 1. 1. 2026 gilt die Befreiung nach § 9 für Amtshandlungen aufgrund dieses Gesetzes. -/
example : abgabenbefreiungAm ⟨2026, 1, 1⟩ true = .befreit := by decide

/-- Beispiel: Ein Ehepaar mit einem unversorgten Kind im gemeinsamen Haushalt ist eine Familie im Sinn des § 2 Abs 1. -/
example : familie true false true .ja = .ja := by decide

/-- Beispiel: Ein allein erziehender Elternteil, dessen Kind im Haushalt lebt, ist eine Familie. -/
example : familie false true true .ja = .ja := by decide

/-- Grenzfall: Ohne Kind im gemeinsamen Haushalt ist keine Familie im Sinn des § 2 Abs 1, auch wenn es ein Elternteil gibt. -/
example : familie false true false .ja = .nein := by decide

/-- Grenzfall: Eine Person ohne Ehe und ohne Elternteil ist keine Familie, auch wenn Verwandte im Haushalt leben (Verwandte im Haushalt
    gehören nach § 2 Abs 2 nur zu einer Familie im Sinn des Abs 1.). -/
example : familie false false true .ja = .nein := by decide

/-!
@nicht-modelliert 20000426/p2/abs2: Verwandte im Haushalt einer Familie nach Abs 1 gehören dazu; keine eigene Rechnung.
@nicht-modelliert 20000426/p2/abs3: Adoptiveltern und Adoptivkinder zählen mit: Das steckt in den Eingaben von `familie`.
@nicht-modelliert 20000426/p3/abs1: Ziele der Förderung („sollen“).
@nicht-modelliert 20000426/p3/abs2: Empfänger bestimmen die Richtlinien der Landesregierung.
@nicht-modelliert 20000426/p3/abs3: Ansuchen und Förderungszusage, keine Rechnung.
@nicht-modelliert 20000426/p3/abs4: Übertragung der Abwicklung, Ermessen.
-/

/-- Satz: Ohne Kind im gemeinsamen Haushalt ist nie eine Familie gegeben, egal welche Wertung der Begriff „unversorgt“ bekommt. -/
theorem vbg_familie_ohne_kind_nein (eh ein : Bool) (u : W) :
    familie eh ein false u = .nein := by
  simp [familie]

/-- Beispiel: Eine gleichartige Leistung eines Sozialversicherungsträgers macht den Umfang offen, keine Leistung lässt den Vorrang
    nicht entgegenstehen. -/
example : vorrangFrei .ja = .offen := by decide

example : vorrangFrei .nein = .ja := by decide

/-- Ausgewiesen (entfaltet die Definition). Satz: Eine andere gleichartige Leistung führt nie zu einem ausdrücklichen ‚nein‘; die Förderung ist höchstens offen. -/
theorem vbg_vorrang_nie_nein (w : W) : vorrangFrei w ≠ .nein := by
  cases w <;> simp [vorrangFrei]

/-- Beispiel: Eine Amtshandlung nach diesem Gesetz ist frei von Landes- und Gemeindeverwaltungsabgaben. -/
example : abgabenbefreiung true = .befreit := by decide

/-- Beispiel: Eine Amtshandlung, die nicht auf diesem Gesetz beruht, ist nicht nach diesem Gesetz befreit. -/
example : abgabenbefreiung false = .nichtNachDiesemGesetz := by decide

end AustrianLawLean.VbgFFG.Gesetz
