import AustrianLawLean.Grundlagen.Bienenfrist

/-!
# Oö. Bienenzuchtgesetz (OoeBZG): Anzeige und Untersagung der Zuwanderung, Wanderbescheinigung (§ 7, § 10, § 11)

Fassung: RIS, Landesrecht Oberösterreich, Fassung vom 25. Dezember 2026, CC BY 4.0. Oö. Bienenzuchtgesetz (Gesetzesnummer
`10000194`, LGBl.Nr. 45/1983). Dokumentnummern: § 7 `LOO12002429`, § 10 `LOO12002432`, § 11 `LOO12002433`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 10 Abs 1:** „Die beabsichtigte Aufstellung von Wanderbienenständen ist jener Gemeinde, in deren Gebiet der vorgesehene
  Aufstellungsplatz gelegen ist, unter Angabe des Aufstellungsplatzes mindestens acht Tage vor der Zuwanderung schriftlich
  anzuzeigen.“
* **§ 10 Abs 3 lit. a:** „das Gutachten darf frühestens 40 Tage vor dem voraussichtlichen Beginn der ersten Wanderung im
  laufenden Kalenderjahr ausgestellt worden sein“
* **§ 11 Abs 1:** „Die Aufstellung von Wanderbienenständen ist nur zulässig, wenn sie nicht innerhalb einer Frist von acht
  Tagen nach Einlangen einer dem § 10 Abs. 1 und 2 entsprechenden Anzeige bei der Gemeinde untersagt wird.“
* **§ 11 Abs 2 lit. c:** „im Umkreis von drei Kilometern vom beabsichtigten Aufstellungsplatz eine anzeigepflichtige
  Bienenseuche amtlich festgestellt wurde oder sonst durch die Aufstellung des Bienenstandes die Sicherheit von Personen oder
  Sachen gefährdet wird.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Bienenwanderung‘ und ‚Wanderbienenstand‘; Vwgh, Lvwg, Justiz, Vfgh): zu
Oberösterreich nichts gefunden. Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘: keine Entscheidung zum
Oö. Bienenzuchtgesetz gefunden.

**Annahmen (Lesarten):** (1) ‚Mindestens acht Tage vor der Zuwanderung‘: zwischen Anzeige und Zuwanderung liegen wenigstens
acht Tage (`Bienenfrist.vorlaufW`). (2) Die Frist von acht Tagen nach § 11 Abs 1 beginnt mit dem Einlangen der vollständigen
Anzeige; ob ihr Ende auf einem freien Tag rückt, ist offen. (3) Ob eine Gefährdung von Personen oder Sachen vorliegt, stellt
der Aufrufer fest. (4) Die Wanderbescheinigung gilt für das Kalenderjahr, in dem sie ausgestellt ist. (5) Die
Haftpflichtversicherung muss ausreichen (‚ausreichende‘): Das stellt der Aufrufer fest.

## Geltungsbeginn

§§ 7, 10 und 11 gelten seit 1. September 1983. Für frühere Tage liefern die Rechnungen `none`. Fristrechnungen antworten erst für Tage ab 2000 (`Grundlagen.Bienenfrist`),
auch wenn die Bestimmung länger gilt.

## Nicht modelliert

Die Form der Anzeige und das Verfahren der Landwirtschaftskammer (§ 15), die Nachforderung der Unterlagen im Einzelnen (§ 11
Abs 2 lit. a: als Eingabe `unterlagenTrotzAufforderungNicht`), § 8 und § 9 (Abstände, in `OoeBZG.Bienenstand`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 7, 10, 11 Oö. Bienenzuchtgesetz | `ooe_anzeige_acht_tage`, `ooe_untersagung_gruende`

namespace AustrianLawLean.OoeBZG.Wanderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Bienenfrist
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn. -/
def geltungsbeginn : Datum := ⟨1983, 9, 1⟩

/-- § 10 Abs 1: Ist die Anzeige am Tag `anzeige` für eine Zuwanderung am Tag `zuwanderung` rechtzeitig? -/
def anzeigeRechtzeitig (anzeige zuwanderung : Datum) : Option Wertung :=
  if le geltungsbeginn anzeige then vorlaufW 8 anzeige zuwanderung else none

/-- § 10 Abs 3 lit. a: Darf ein am Tag `gutachten` ausgestelltes Gutachten für die erste Wanderung am Tag `ersteWanderung`
dienen (frühestens 40 Tage davor ausgestellt; eine spätere Ausstellung schließt lit. a nicht aus)? -/
def gutachtenTaugt (gutachten ersteWanderung : Datum) : Bool :=
  le ersteWanderung (plusTage gutachten 40)

/-- § 10 Abs 3: Die Voraussetzungen der Wanderbescheinigung. `gutachtenDatum`: `none`, wenn kein Gutachten über die
Seuchenfreiheit vorliegt. -/
structure Antrag where
  gutachtenDatum : Option Datum
  ersteWanderung : Datum
  versichert : Bool
  krankheitenErklaert : Bool

/-- § 10 Abs 3: Ist die Wanderbescheinigung auszustellen? -/
def bescheinigungAuszustellen (a : Antrag) : Option Bool :=
  if le geltungsbeginn a.ersteWanderung then
    some (match a.gutachtenDatum with
      | some g => gutachtenTaugt g a.ersteWanderung && a.versichert && a.krankheitenErklaert
      | none => false)
  else none

/-- Die Gründe des § 11 Abs 2. -/
inductive Grund where
  /-- lit. a: Unterlagen trotz Aufforderung nicht vorgelegt. -/
  | unterlagen
  /-- lit. b: Platz im Schutzgebiet einer anerkannten Belegstelle. -/
  | schutzgebiet
  /-- lit. c erster Fall: Seuche im Umkreis von 3 km amtlich festgestellt. -/
  | seuche
  /-- lit. c zweiter Fall: Gefährdung von Personen oder Sachen. -/
  | gefaehrdung
  deriving DecidableEq, Repr

/-- Die Lage zur Anzeige. `seucheMeter`: Entfernung des nächsten amtlich festgestellten Seuchenherdes in Metern, `none`, wenn
keiner festgestellt ist. -/
structure Lage where
  unterlagenTrotzAufforderungNicht : Bool
  imSchutzgebiet : Bool
  seucheMeter : Option Nat
  gefaehrdet : Bool

/-- § 11 Abs 2: die Gründe, die zur Untersagung verpflichten („hat … zu untersagen“). -/
def gruende (l : Lage) : List Grund :=
  (if l.unterlagenTrotzAufforderungNicht then [.unterlagen] else [])
    ++ (if l.imSchutzgebiet then [.schutzgebiet] else [])
    ++ (match l.seucheMeter with
        | some m => if m ≤ 3000 then [.seuche] else []
        | none => [])
    ++ (if l.gefaehrdet then [.gefaehrdung] else [])

/-- § 11 Abs 1: Ist die Untersagung am Tag `zustellung` noch innerhalb der acht Tage nach Einlangen der Anzeige? -/
def untersagungRechtzeitig (einlangen zustellung : Datum) : Option Wertung :=
  if le geltungsbeginn einlangen && le einlangen zustellung then bisW (plusTage einlangen 8) zustellung else none

/-- § 11 Abs 1: Ist die Aufstellung zulässig, was Anzeige und Fristverhalten angeht? Abs 1 verlangt eine „dem § 10 Abs. 1
und 2 entsprechenden Anzeige“; ohne sie (`anzeigeEntspricht = false`) ist sie es nicht. `untersagt`: Tag der Untersagung, `none`, wenn keine
erging; dann zählt, ob die acht Tage am Tag `heute` abgelaufen sind (vorher sagt Abs 1 nur, dass die Zulässigkeit von der
Untersagung abhängt: `offen`). Im Schutzgebiet einer anerkannten Belegstelle (`imSchutzgebiet`) ist die Neuaufstellung nach
§ 13 Abs 2 lit. b unzulässig, auch wenn keine Untersagung erging. -/
def aufstellungZulaessig (imSchutzgebiet anzeigeEntspricht : Bool) (einlangen heute : Datum) (untersagt : Option Datum) : Option Wertung :=
  if imSchutzgebiet || !anzeigeEntspricht then (if le geltungsbeginn einlangen then some .nein else none)
  else match untersagt with
  | some z => (untersagungRechtzeitig einlangen z).map Wertung.nicht
  | none => (untersagungRechtzeitig einlangen heute).map fun w => if w = .nein then .ja else .offen

/-- Acht Tage Vorlauf: Anzeige am 3. Mai 2027 genügt für die Zuwanderung am 11. Mai, nicht für den 10. Mai. -/
theorem ooe_anzeige_acht_tage :
    anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨1980, 5, 3⟩ ⟨1980, 6, 11⟩ = none := by decide +kernel

/-- § 10 Abs 3: 40 Tage zählen, 41 nicht; ohne Gutachten, Versicherung oder Erklärung keine Bescheinigung. -/
theorem ooe_wanderbescheinigung :
    gutachtenTaugt ⟨2027, 4, 1⟩ ⟨2027, 5, 11⟩ = true ∧ gutachtenTaugt ⟨2027, 4, 1⟩ ⟨2027, 5, 12⟩ = false ∧
    bescheinigungAuszustellen ⟨some ⟨2027, 4, 1⟩, ⟨2027, 5, 1⟩, true, true⟩ = some true ∧
    bescheinigungAuszustellen ⟨none, ⟨2027, 5, 1⟩, true, true⟩ = some false ∧
    bescheinigungAuszustellen ⟨some ⟨2027, 4, 1⟩, ⟨2027, 5, 1⟩, false, true⟩ = some false ∧
    bescheinigungAuszustellen ⟨some ⟨2027, 4, 1⟩, ⟨2027, 5, 1⟩, true, false⟩ = some false := by decide +kernel

/-- § 11 Abs 2: Die Seuche zählt bis 3 000 m, weiter weg nicht. -/
theorem ooe_untersagung_gruende :
    gruende ⟨false, false, none, false⟩ = [] ∧ gruende ⟨false, false, some 3000, false⟩ = [.seuche] ∧
    gruende ⟨false, false, some 3001, false⟩ = [] ∧ gruende ⟨true, true, none, true⟩ = [.unterlagen, .schutzgebiet, .gefaehrdung] := by
  decide

/-- § 11 Abs 1: Nach Ablauf der acht Tage ohne Untersagung ist die Aufstellung zulässig, davor offen; eine rechtzeitige
Untersagung schließt sie aus, ebenso die Lage im Schutzgebiet (§ 13 Abs 2 lit. b). -/
theorem ooe_aufstellung_frist :
    aufstellungZulaessig false true ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ none = some .offen ∧
    aufstellungZulaessig false true ⟨2027, 5, 3⟩ ⟨2027, 5, 12⟩ none = some .ja ∧
    aufstellungZulaessig false true ⟨2027, 5, 3⟩ ⟨2027, 5, 12⟩ (some ⟨2027, 5, 11⟩) = some .nein ∧
    aufstellungZulaessig false true ⟨2027, 5, 3⟩ ⟨2027, 5, 20⟩ (some ⟨2027, 5, 14⟩) = some .ja ∧
    aufstellungZulaessig false false ⟨2027, 5, 3⟩ ⟨2027, 5, 20⟩ none = some .nein ∧
    aufstellungZulaessig true true ⟨2027, 5, 3⟩ ⟨2027, 5, 20⟩ none = some .nein := by decide +kernel

end AustrianLawLean.OoeBZG.Wanderung
