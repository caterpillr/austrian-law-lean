import AustrianLawLean.UStG.Vorsteuer

/-!
# Fahrzeugabgrenzung und Aktivposten
BGBl II 193/2002 §§ 1–5, UStG § 12 Abs 2 Z 2 lit b, EStG § 8 Abs 6 Z 2.
Technische Wertungen sind belegpflichtige Eingaben. Ein verfehlter Einzeltest
beweist keine Pkw-Einstufung. Die Zuordnung ersetzt keine Prüfung des Vorsteuerrechts.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, EStG 1988 § 8 (NOR40225594).

§ 8 Abs 6 Z 2 Satz 1 (Auszug): „Wird dem Steuerpflichtigen ein Personenkraftwagen oder Kombinationskraftwagen im Sinne der Z 1 entgeltlich überlassen, gilt folgendes:“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 12 (NOR40263528)
* Kfz-VO § 1 (NOR40030727)
* Kfz-VO § 2 (NOR40030728)
* Kfz-VO § 3 (NOR40030729)
* Kfz-VO § 4 (NOR40030730)
* Kfz-VO § 5 (NOR40030731)

## Rechtsprechung
VwGH 17.10.2017, Ra 2017/15/0069 Rn 12–13 zur Bauform. EuGH C-409/99 zur Beibehaltung von Ausschlüssen ersetzt keine technische Begutachtung.

## Nicht modelliert
@nicht-modelliert 20001969/p1, 20001969/p4: Fahrzeugbereich und Sonderbau werden vorab technisch qualifiziert.
Nur die technische Teilprüfung und der periodische Leasingvergleich. Fahrzeugmerkmale und steuerliche Bemessungsgrundlage sind extern festzustellen.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004570/p8/abs1, 10004570/p8/abs1a, 10004570/p8/abs2-5, 10004570/p8/abs6/z1, 20001969/p3/abs1: Nur die technische Teilprüfung und der periodische Leasingvergleich. Fahrzeugmerkmale und steuerliche Bemessungsgrundlage sind extern festzustellen.
## Befunde
Die technische Begutachtung ist Eingabe. Die Kostenquote ist eine andere Frage als die zeitliche Verteilung. Kein vorzeitiges Ausscheiden. Der Sitzplatzzahl allein kommt keine abschließende Wirkung für die Fahrzeugform zu. Die angemessene Kostenbasis einschließlich der Behandlung der Vorsteuer ist vorzugeben. § 1 und § 4 der Kfz-VO sind Vorbedingungen. Beim Leasing ist die Behandlung des Restbestands am Vertragsende gesondert zu prüfen.
-/
-- Modultabelle: Kleinbus, Kleinlastwagen und Leasing-Aktivposten | `aktivposten_bestand`
namespace AustrianLawLean.EStG.Fahrzeugabgrenzung
open AustrianLawLean.UStG.Vorsteuer (Fahrzeug)

/-- § 5. Maximal zulässige Kapazität samt Lenker nach Bauart und Größe.
    @key 20001969/p5
    -/
def bus (kasten : Bool) (kapazitaet : Nat) : Option Fahrzeug :=
  if kasten && decide (6 < kapazitaet) then some .keines else none

/-- § 2 und § 3 für auch als Pkw gefertigte Karosserien. Z 3–6 verlangen
    die vollständige technische Ausführung, Z 7 und 9 auch die Sonderbedingungen
    bei Seitentüren bzw. Geländefahrzeugen. Bei fehlendem Auslöser ist die bedingte Ziffer erfüllt. § 4 wird separat vorqualifiziert. -/
structure Bauart where
  erscheinung : Bool
  ausstattung : Bool
  umbauWirtschaftlichSinnlos : Bool
  deriving Repr, DecidableEq

inductive Aufbau where
  | auchPkw (werkseitig : Bool) (zifferErfuellt : Fin 9 → Bool)
  | leichenwagen (zweckErfuellt : Bool)
  | sonderbauNachParagraph4 (bauformErfuellt werkseitigSoweitGeboten : Bool)
  | ungeprueft

/-- Gesetzesbezug.
    @key 20001969/p2, 20001969/p3/abs2
    -/
def lastwagen (b : Bauart) (a : Aufbau) : Option Fahrzeug := do
  guard (b.erscheinung && b.ausstattung && b.umbauWirtschaftlichSinnlos)
  match a with
  | .auchPkw w z => if w && decide (∀ i, z i = true) then some .keines else none
  | .leichenwagen z => if z then some .keines else none
  | .sonderbauNachParagraph4 b w => if b && w then some .keines else none
  | .ungeprueft => none

inductive Pruefung where
  | unbekannt | verfehlt | erfuellt
  deriving DecidableEq, Repr

def befund (b : Bauart) (a : Aufbau) : Pruefung :=
  if !(b.erscheinung && b.ausstattung && b.umbauWirtschaftlichSinnlos) then .verfehlt else
  match a with
  | .ungeprueft => .unbekannt
  | _ => if (lastwagen b a).isSome then .erfuellt else .verfehlt

/-- Lesart bei periodischem Vergleich, nur der AK/HK-Anteil, keine Zinsen.
    Eingabe ist die nach den Verhältnissen des Mieters bestimmte Vergleichs-AfA.
    Kein vorzeitiges Ausscheiden. Ausgabe sind neuer Bestand und Periodenaufwand.
    @key 10004570/p8/abs6/z2
    -/
private def fortschreibung (alt : Nat) (kostenanteil : Option Nat) (afa : Nat) : Option (Nat × Nat) := do
  let k ← kostenanteil
  return (alt + k - afa, min (alt + k) afa)

/-- § 8 Abs 6 Z 1 als Vorprüfung. Die Klasse setzt die technische Prüfung voraus. -/
def leasing (pkwOderKombi fahrschule : Bool) (befoerderungBp alt : Nat)
    (kostenanteil : Option Nat) (afa : Nat) : Option (Nat × Nat) := do
  guard (pkwOderKombi && !fahrschule && decide (befoerderungBp < 8000))
  fortschreibung alt kostenanteil afa

inductive Leasingfall where
  | ungueltig | ausserhalb | aufteilungFehlt | berechnet (bestand aufwand : Nat)
  deriving DecidableEq, Repr

def pruefeLeasing (pkw fahrschule : Bool) (bp alt : Nat) (k : Option Nat) (afa : Nat) : Leasingfall :=
  if bp > 10000 then .ungueltig
  else if !pkw || fahrschule || bp ≥ 8000 then .ausserhalb
  else match leasing pkw fahrschule bp alt k afa with
    | none => .aufteilungFehlt
    | some (a,b) => .berechnet a b

example : befund ⟨false,false,false⟩ .ungeprueft = .verfehlt ∧
    befund ⟨true,true,true⟩ .ungeprueft = .unbekannt ∧
    befund ⟨true,true,true⟩ (.auchPkw true (fun _ => true)) = .erfuellt ∧
    pruefeLeasing true false 0 0 (some 9000) 10000 = .berechnet 0 9000 ∧
    pruefeLeasing true false 0 0 none 10000 = .aufteilungFehlt := by decide

example : leasing true false 8000 0 (some 12000) 10000 = none ∧
    leasing true false 7999 0 (some 12000) 10000 = some (2000,10000) ∧
    befund ⟨true,true,true⟩ (.sonderbauNachParagraph4 true false) = .verfehlt := by decide

theorem aktivposten_bestand (a k d : Nat) :
    (leasing true false 0 a (some k) d).map (fun p => p.1 + p.2) = some (a+k) := by
  simp [leasing, fortschreibung, guard]

example : bus true 6 = none ∧ bus true 7 = some .keines ∧
    lastwagen ⟨true,true,true⟩ (.auchPkw false (fun _ => true)) = none ∧
    fortschreibung 0 (some 12000) 10000 = some (2000,10000) ∧
    fortschreibung 2000 (some 9000) 10000 = some (1000,10000) ∧
    fortschreibung 0 (some 10000) 10000 = some (0,10000) ∧ fortschreibung 0 none 100 = none := by decide
end AustrianLawLean.EStG.Fahrzeugabgrenzung
