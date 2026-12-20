import AustrianLawLean.UStG.Veranlagung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Entfall der Voranmeldung und Meldezeitraum im Binnenmarkt

UStG § 21 Abs 1 und 2, BGBl II 206/1998 §§ 1, 2 und 4 Abs 4 idF II 401/2024,
Binnenmarkt Art 21 Abs 3, 7 bis 9 iVm BAO § 108 Abs 3. Rechtsstand 20.12.2026.
Die Pflicht zur Zahlung bleibt eigenständig. Eine Aufforderung ist eine Tatsache,
keine automatisch aus früheren Verstößen abgeleitete Ermessensentscheidung.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 Art 21 (NOR40278432).

Art 21 Abs 3 Satz 3 (Auszug): „Unternehmer, für die das Kalendervierteljahr der Voranmeldungszeitraum ist (§ 21 Abs. 2), haben diese Meldung bis“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 21 (NOR40265464)
* Voranmeldungs-VO § 1 (NOR40267483)
* Voranmeldungs-VO § 2 (NOR12056698)
* Voranmeldungs-VO § 4 (NOR40267484)
* BAO § 108 (NOR12043881)
* ARG § 7 (NOR40213419)

* BAO § 135 (NOR40043933) und § 204 (NOR40246305)

## Rechtsprechung
VwGH 16.12.2003, 2000/15/0155 betrifft die Verrechnung bei einer Vorauszahlung. Keine Aussage zur heutigen Umsatzgrenze. EuGH C-580/16 betrifft die Dreieckskonstellation, keine allgemeine Heilung verspäteter Meldungen.

## Nicht modelliert
Die Prüfung setzt qualifizierte Inlandsumsätze und gewöhnliche Lieferungen voraus. Andere Meldetatbestände und Zuständigkeit sind getrennt zu prüfen.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004929/art21/t1, 10004929/art21/abs1-2, 10004929/art21/abs3/satz1-2, 10004929/art21/abs3/satz4-5, 10004929/art21/abs4, 10004929/art21/abs6: Die Prüfung setzt qualifizierte Inlandsumsätze und gewöhnliche Lieferungen voraus. Andere Meldetatbestände und Zuständigkeit sind getrennt zu prüfen.
@nicht-modelliert 10004929/art21/abs7/satz2-3, 10004929/art21/abs9/satz1, 10004929/art21/abs10-11, 10005119/p1/t1/satz1, 10005119/p4/abs1-3: Die Prüfung setzt qualifizierte Inlandsumsätze und gewöhnliche Lieferungen voraus. Andere Meldetatbestände und Zuständigkeit sind getrennt zu prüfen.
## Befunde
Bei Zahllast oder Überschuss zieht die Verwaltungslesart die steuerfreien Umsätze anders als die Wortlautlesart der VO nicht ab. Der Entfall der Pflicht ersetzt keine UVA zur Geltendmachung eines Überschusses. Eine gemeldete Zahlung ist noch kein Nachweis der fristgerechten Gutschrift. Die ZM für Dreiecksgeschäfte folgt einer anderen Zeitregel. Art 263 Abs 1a MwStSystRL hat eine eigene Quartalsbedingung. Bei Überschreitung muss die Umstellung ab dem Überschreitungsmonat einschließlich der Vormonate des Quartals getrennt geprüft werden. Keine Fortschreibung in das Meldesystem ab Juli 2030. Ob die Respirofrist für die Befreiung genügt, ist gesondert zu prüfen. Die ZM-Obergrenze ersetzt keine Prüfung des Mindestbetrags.
-/
-- Modultabelle: UVA-Entfall und Quartals-ZM | `uva_ueberschuss_aufstellung`, `zm_quartal_umfasst`
namespace AustrianLawLean.UStG.Meldepflicht
open AustrianLawLean.Grundlagen
open AustrianLawLean.UStG.Veranlagung (Zeitraum aufstellungNoetig)

inductive Saldo where
  | zahlung (sollCent : Nat) (fristgerechtCent : Option Nat)
  | null
  | ueberschuss
  deriving Repr, DecidableEq

inductive UmsatzLesart where
  | verordnung | verwaltung
  deriving Repr, DecidableEq

/-- Nur die Ausnahme der VO. Vorjahresumsatz nach § 1 Abs 1 Z 1 und 2,
    davon befreite Umsätze nach § 6 Abs 1 Z 7 bis 28. Ab 2025.
    @key 10005119/p1/t1/satz2, 10005119/p1/t1/satz3, 10005119/p2, 10005119/p4/abs4
    -/
def entfallNach (lesart : UmsatzLesart) (jahr umsatz befreit : Nat) (aufgefordert : Bool) (s : Saldo) : Option Bool :=
  if jahr < 2025 ∨ befreit > umsatz then none
  else if (match s with | .zahlung 0 _ => true | _ => false) then none
  else if aufgefordert || decide (umsatz - (if lesart == .verordnung || s == .null then befreit else 0) > 5500000) then some false
  else match s with
    | .zahlung n bezahlt => bezahlt.map (fun p => decide (n ≤ p))
    | _ => some true

/-- Ohne Vorgabe bleibt der Entfall bei abweichenden Ergebnissen offen. -/
def entfall (jahr umsatz befreit : Nat) (aufgefordert : Bool) (s : Saldo) : Option Bool := do
  let a ← entfallNach .verordnung jahr umsatz befreit aufgefordert s
  let b ← entfallNach .verwaltung jahr umsatz befreit aufgefordert s
  guard (a == b)
  return a

def aufstellung (s : Saldo) (entfaellt : Bool) : Bool :=
  aufstellungNoetig entfaellt (match s with | .null | .zahlung 0 _ => false | _ => true)

theorem uva_ueberschuss_aufstellung : aufstellung .ueberschuss true = true := by decide

/-- Art 21 Abs 9. Nur Obergrenze des Ermessens in Hundertstelcent.
    @key 10004929/art21/abs9/satz2
    -/
def zmGrenze (summeCent : Nat) : Nat := min summeCent 22000000

/-- Mögliche Festsetzung nach der Betragsprüfung, ohne Ermessensentscheidung.
    Unklar, wenn erst Rundung des Höchstbetrags die 50-Euro-Grenze erreicht. -/
def zmFestsetzbar (summeCent : Nat) : Option Bool :=
  if zmGrenze summeCent < 499950 then some false
  else if zmGrenze summeCent < 500000 then none else some true

example : zmFestsetzbar 499949 = some false ∧ zmFestsetzbar 499950 = none ∧
    zmFestsetzbar 500000 = some true := by decide

example : aufstellung (.zahlung 0 none) true = false ∧ zmGrenze 22000001 = 22000000 := by decide

example : entfallNach .verordnung 2026 5500001 1 false (.zahlung 100 (some 100)) = some true ∧
    entfallNach .verwaltung 2026 5500001 1 false (.zahlung 100 (some 100)) = some false ∧
    entfall 2026 5500001 1 false (.zahlung 100 (some 100)) = none ∧
    entfall 2026 5500001 1 false .ueberschuss = none ∧
    entfall 2026 5500001 1 false .null = some true ∧
    entfall 2026 5500001 0 false .null = some false ∧
    entfall 2026 5500000 0 false (.zahlung 100 (some 99)) = some false ∧
    entfall 2026 5500000 0 false (.zahlung 100 none) = none ∧
    entfall 2026 0 0 true .ueberschuss = some false := by decide

/-- Letzter Monat des Meldezeitraums für einen bereits zugeordneten Umsatz. -/
def letzter (z : Zeitraum) (m : Nat) : Nat :=
  match z with | .monat => m | .quartal => ((m + 2) / 3) * 3

theorem zm_quartal_umfasst (m : Nat) : m ≤ letzter .quartal m ∧ letzter .quartal m ≤ m + 2 := by
  simp [letzter]; omega

/-- Gewöhnliche innergemeinschaftliche Lieferung, keine Vorabrechnung.
    Ausgabe sind Periodenende und Frist. Andere Tatbestände gesondert zuordnen.
    @key 10004929/art21/abs3/satz3, 10004929/art21/abs7/satz1
    -/
def meldung (z : Zeitraum) (lieferung : Datum) (rechnung : Option Datum) :
    Option (Datum × Datum) := do
  guard (lieferung.gueltig && decide (2020 ≤ lieferung.jahr))
  let grenze := lieferung.plusMonate 1
  let d ← match rechnung with
    | none => some grenze
    | some r => if r.gueltig && lieferung.le r then some (if r.le grenze then r else grenze) else none
  let m := letzter z d.monat
  let folge := Datum.plusMonate ⟨d.jahr,m,1⟩ 1
  return (⟨d.jahr,m,Datum.tageImMonat d.jahr m⟩,
    Fristende.fristendeAvg33 ⟨folge.jahr,folge.monat,Datum.tageImMonat folge.jahr folge.monat⟩)

/-- Berichtigung der ursprünglichen, bereits eingereichten ZM.
    @key 10004929/art21/abs8
    -/
def korrektur (z : Zeitraum) (ende abgabe kenntnis : Datum) : Option (Datum × Datum) := do
  guard (ende.gueltig && abgabe.gueltig && kenntnis.gueltig && decide (2020 ≤ ende.jahr))
  guard (ende.monat == letzter z ende.monat && ende.tag == Datum.tageImMonat ende.jahr ende.monat)
  guard (ende.le abgabe && abgabe.le kenntnis)
  return (ende, Fristende.fristendeAvg33 (kenntnis.plusMonate 1))

example : meldung .quartal ⟨2027,2,1⟩ (some ⟨2027,2,3⟩) =
    some (⟨2027,3,31⟩,⟨2027,4,30⟩) := by decide +kernel
example : meldung .quartal ⟨2026,12,30⟩ none =
    some (⟨2027,3,31⟩,⟨2027,4,30⟩) := by decide +kernel
example : korrektur .monat ⟨2026,1,31⟩ ⟨2026,1,31⟩ ⟨2026,2,1⟩ =
    some (⟨2026,1,31⟩,⟨2026,3,2⟩) := by decide +kernel
example : korrektur .quartal ⟨2026,9,30⟩ ⟨2026,10,5⟩ ⟨2026,12,6⟩ =
    some (⟨2026,9,30⟩,⟨2027,1,7⟩) := by decide +kernel
/-- Getrennte EU-Prüfung für Warenmeldungen nach Art 263 Abs 1a MwStSystRL.
    Laufendes Quartal kumuliert bis zum Prüfmonat und vier volle Vorquartale.
    Nur die Betragsbedingung, keine automatische Änderung der österreichischen Periode. -/
def quartalsbedingung (laufend : Nat) (vor : List Nat) : Option Bool := do
  guard (vor.length == 4)
  return (laufend :: vor).all (· ≤ 5000000)

example : quartalsbedingung 5000000 [0,0,0,0] = some true ∧
    quartalsbedingung 1 [0,5000001,0,0] = some false ∧
    quartalsbedingung 1 [0] = none := by decide

end AustrianLawLean.UStG.Meldepflicht
