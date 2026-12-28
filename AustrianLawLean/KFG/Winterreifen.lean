import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KFG.Zulassungsbesitzer

/-!
# Winterreifen und Schneeketten (§ 102 Abs 8a und 9 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 102 (`NOR40279609`).

* **Pkw und Lieferwagen bis 3,5 t:** Von 1. November bis 15. April braucht man Winterreifen auf allen Rädern, aber nur, wenn die Straße winterlich ist, etwa bei Schnee, Matsch oder Eis. Liegt eine geschlossene Schneedecke, genügen auch Schneeketten auf zwei Antriebsrädern.
* **Lastwagen:** Von 1. November bis 15. April immer Winterreifen auf mindestens einer Antriebsachse, bei jedem Wetter.
* **Busse:** ebenso, aber nur bis 15. März.
* **Schneeketten mitführen** müssen Lastwagen und Busse bis 15. April.
* **Seit wann:** Die Fassung gilt seit 1. Oktober 2026. Für frühere Winter ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §102 Abs8a` 1 Treffer. Er (Ra 2025/11/0156, 30. 6. 2026) erwähnt die Winterreifenpflicht nur nebenbei.

## Zweifel

* **Außerhalb des Zeitraums:** Bei Schnee Ende April nennt Abs 8a keine Pflicht. Ob man mit Sommerreifen trotzdem gegen andere Regeln verstößt (angepasstes Fahren, § 20 StVO), ist nicht geprüft.
* **Halter und Lenker bei Bussen:** Der Halter muss Winterreifen bis 15. April bereitstellen (§ 103 Abs 1 Z 2 lit e), der Lenker braucht sie nur bis 15. März. Ob der Halter sie nach dem 15. März noch bereithalten muss, ist nach dem Wortlaut unklar.
* **Profiltiefe:** Das Gesetz verlangt nur eine »entsprechende« Profiltiefe. Die Zahlen stehen in der KDV und sind nicht geprüft.

## Nicht modelliert

* Strafen. Was die Polizei darf, wenn Winterreifen fehlen: § 102 Abs 12 lit f, `KFG.Lenkerkontrolle`.
* Welche Reifen als Winterreifen gelten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 102 Abs 8a und 9 KFG: Winterreifenpflicht für Pkw, Lastwagen und Busse, Schneeketten verwenden und mitführen | `winterreifen_pkw_nur_bei_schnee`, `winterreifen_lkw_immer`, `bus_halter_lenker_verschieden`

namespace AustrianLawLean.KFG.Winterreifen

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

inductive Klasse where
  /-- Pkw, Lieferwagen bis 3,5 t (Klassen M1 und N1) und vierrädrige Leichtkraftfahrzeuge mit geschlossenem Aufbau. -/
  | pkw
  /-- Lastwagen über 3,5 t (N2, N3). -/
  | lastwagen
  /-- Omnibus (M2, M3). -/
  | bus
  /-- Alles andere, etwa Motorrad oder Traktor. -/
  | anderes
  deriving DecidableEq, Repr

/-- Zustand der Straße. -/
inductive Strasse where
  | frei
  /-- Matsch, einzelne Schneeflecken, stellenweise Eis. -/
  | winterlich
  /-- Zusammenhängende oder kaum unterbrochene Schnee- oder Eisdecke. -/
  | geschlosseneDecke
  deriving DecidableEq, Repr

/-- Was montiert ist. -/
structure Reifen where
  winterreifenRundum : Bool
  /-- Winterreifen zumindest an den Rädern einer Antriebsachse. -/
  winterreifenAntriebsachse : Bool
  /-- Zahl der Antriebsräder mit Schneeketten. -/
  ketten : Nat
  deriving DecidableEq, Repr

/-- Ausgenommene Lastwagen und Busse (Abs 8a Satz 2 und 3). -/
inductive Ausnahme where
  /-- Bauart oder Zweck verlangen Reifen mit der Bezeichnung »spezial«. -/
  | spezialreifen
  /-- Polizei, Heer, Feuerwehr, wenn Winterreifen dort nicht möglich oder nicht zweckmäßig sind. -/
  | einsatzdienst
  | probeOderUeberstellungsfahrt
  /-- Nach der Bauweise nur für schneefreie Straßen bestimmt. -/
  | nurSchneefrei
  deriving DecidableEq, Repr

/-- § 102 Abs 8a: Letzter Tag der Winterzeit (Monat, Tag). Sie beginnt immer am 1. November.
    * @key 10011384/p102/abs8a/satz1
    * @key 10011384/p102/abs8a/z1
    * @key 10011384/p102/abs8a/z2 -/
def winterzeit (k : Klasse) (t : Datum) : Bool :=
  match k with
  | .bus => decide (11 ≤ t.monat) || decide (t.monat ≤ 2) || (t.monat == 3 && decide (t.tag ≤ 15))
  | _ => Zulassungsbesitzer.imWinterzeitraum t.monat t.tag

/-- § 102 Abs 8a: Darf man an diesem Tag mit dieser Bereifung fahren?
    * @key 10011384/p102/abs8a/s1/satz1
    * @key 10011384/p102/abs8a/s1/satz2
    * @key 10011384/p102/abs8a/s1/satz3
    * @key 10011384/p102/abs8a/s1/satz4 -/
def reifenErlaubt (k : Klasse) (a : Option Ausnahme) (t : Datum) (s : Strasse) (r : Reifen) : Bool :=
  !winterzeit k t || match k with
    | .pkw => s == .frei || r.winterreifenRundum || (s == .geschlosseneDecke && decide (2 ≤ r.ketten))
    | .lastwagen | .bus => a.isSome || r.winterreifenAntriebsachse || r.winterreifenRundum
    | .anderes => true

/-- § 102 Abs 9 Satz 1: Darf man Schneeketten verwenden? `noetig`: Sie sind erforderlich. `schonend`: Sie sind so befestigt, dass sie die Fahrbahn nicht beschädigen können.
    * @key 10011384/p102/abs9/satz1 -/
def kettenVerwenden (noetig schonend : Wertung) : Wertung := Wertung.und noetig schonend

/-- Ausnahmen von der Pflicht, Schneeketten mitzuführen (Abs 9 Z 1 bis 4). -/
inductive Kettenausnahme where
  | montageUnmoeglich
  | nurSchneefrei
  /-- Bus im Kraftfahrlinienverkehr. -/
  | linienbus
  /-- Überstellung zum Aufbauhersteller oder Kunden auf schneefreien Straßen. -/
  | ueberstellungSchneefrei
  deriving DecidableEq, Repr

/-- § 102 Abs 9 Satz 2 und 3: Muss man Schneeketten für zwei Antriebsräder mitführen?
    * @key 10011384/p102/abs9/satz2
    * @key 10011384/p102/abs9/satz3
    * @key 10011384/p102/abs9/z1
    * @key 10011384/p102/abs9/z2
    * @key 10011384/p102/abs9/z3
    * @key 10011384/p102/abs9/z4 -/
def kettenMitfuehren (k : Klasse) (a : Option Kettenausnahme) (t : Datum) : Bool :=
  Zulassungsbesitzer.imWinterzeitraum t.monat t.tag && match k, a with
    | .lastwagen, none | .bus, none => true
    | .lastwagen, some .linienbus => true
    | _, _ => false

/-! ### Sätze -/

/-- Sommerreifen ohne Schneeketten. -/
def sommerreifen : Reifen := ⟨false, false, 0⟩

/-- **Pkw:** Sommerreifen sind im Jänner auf freier Straße erlaubt, bei Schnee oder Matsch nicht. Schneeketten helfen nur auf einer geschlossenen Schneedecke. -/
theorem winterreifen_pkw_nur_bei_schnee :
    reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .frei sommerreifen = true ∧ reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .winterlich sommerreifen = false ∧ reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .winterlich ⟨true, true, 0⟩ = true ∧
    reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .winterlich ⟨false, true, 0⟩ = false ∧ reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .winterlich ⟨false, false, 2⟩ = false ∧
    reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .geschlosseneDecke ⟨false, false, 2⟩ = true ∧ reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .geschlosseneDecke ⟨false, false, 1⟩ = false := by decide

/-- **Stichtage für Pkw:** 1. November bis 15. April. -/
theorem winterreifen_stichtage_pkw :
    reifenErlaubt .pkw none ⟨2026, 10, 31⟩ .winterlich sommerreifen = true ∧ reifenErlaubt .pkw none ⟨2026, 11, 1⟩ .winterlich sommerreifen = false ∧ reifenErlaubt .pkw none ⟨2027, 4, 15⟩ .winterlich sommerreifen = false ∧ reifenErlaubt .pkw none ⟨2027, 4, 16⟩ .winterlich sommerreifen = true := by decide

/-- **Lastwagen und Busse:** Winterreifen auch auf freier Straße, zumindest auf einer Antriebsachse. Bei Bussen endet die Pflicht am 15. März. -/
theorem winterreifen_lkw_immer :
    reifenErlaubt .lastwagen none ⟨2027, 1, 10⟩ .frei sommerreifen = false ∧ reifenErlaubt .lastwagen none ⟨2027, 1, 10⟩ .frei ⟨false, true, 0⟩ = true ∧ reifenErlaubt .lastwagen none ⟨2027, 4, 15⟩ .frei sommerreifen = false ∧ reifenErlaubt .lastwagen (some .spezialreifen) ⟨2027, 1, 10⟩ .winterlich sommerreifen = true ∧
    reifenErlaubt .bus none ⟨2026, 11, 1⟩ .frei sommerreifen = false ∧ reifenErlaubt .bus none ⟨2027, 2, 28⟩ .frei sommerreifen = false ∧ reifenErlaubt .bus none ⟨2027, 3, 15⟩ .frei sommerreifen = false ∧ reifenErlaubt .bus none ⟨2027, 3, 16⟩ .frei sommerreifen = true ∧ reifenErlaubt .bus none ⟨2026, 10, 31⟩ .frei sommerreifen = true ∧
    reifenErlaubt .bus none ⟨2027, 1, 10⟩ .frei ⟨true, false, 0⟩ = true ∧ reifenErlaubt .anderes none ⟨2027, 1, 10⟩ .winterlich sommerreifen = true := by decide

/-- **Befund:** Von 16. März bis 15. April muss der Halter eines Busses Winterreifen bereitstellen, der Lenker darf aber mit Sommerreifen fahren. -/
theorem bus_halter_lenker_verschieden :
    Zulassungsbesitzer.winterausruestungPflicht true 3 16 = true ∧ reifenErlaubt .bus none ⟨2027, 3, 16⟩ .winterlich sommerreifen = true ∧ Zulassungsbesitzer.winterausruestungPflicht true 4 15 = true ∧ reifenErlaubt .bus none ⟨2027, 4, 15⟩ .winterlich sommerreifen = true := by decide

/-- **Schneeketten mitführen:** Lastwagen und Busse bis 15. April, Linienbusse nicht. Mit dem Pkw muss man keine mitführen. -/
theorem schneeketten_mitfuehren :
    kettenMitfuehren .lastwagen none ⟨2027, 4, 15⟩ = true ∧ kettenMitfuehren .bus none ⟨2027, 4, 15⟩ = true ∧ kettenMitfuehren .bus none ⟨2027, 4, 16⟩ = false ∧ kettenMitfuehren .bus (some .linienbus) ⟨2027, 1, 10⟩ = false ∧ kettenMitfuehren .lastwagen (some .linienbus) ⟨2027, 1, 10⟩ = true ∧
    kettenMitfuehren .lastwagen (some .montageUnmoeglich) ⟨2027, 1, 10⟩ = false ∧ kettenMitfuehren .pkw none ⟨2027, 1, 10⟩ = false ∧ kettenVerwenden .ja .nein = .nein ∧ kettenVerwenden .nein .ja = .nein ∧ kettenVerwenden .ja .ja = .ja := by decide

end AustrianLawLean.KFG.Winterreifen
