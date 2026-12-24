import AustrianLawLean.SMG.Geltung
import AustrianLawLean.SMG.Suchtgift
import AustrianLawLean.Grundlagen.Wertung

/-!
# Drogenausgangsstoffe als Straftat (§ 32 SMG) und das Zusammentreffen mit Finanzvergehen (§ 33 SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 32 (`NOR40093191`),
§ 33 (`NOR40093192`). Beide lauten so seit dem 1. Jänner 2008 (§ 47 Abs 9); vorher keine Antwort (frühere Fassungen
`NOR12141041`, `NOR12141042`, nicht modelliert).

Zitate:
* **§ 32 SMG:**
  * § 32 Abs 1: „Wer einen Drogenausgangsstoff mit dem Vorsatz erzeugt, befördert oder einem anderen überlässt, dass dieser bei der vorschriftswidrigen Erzeugung von Suchtmitteln verwendet werde, ist mit Freiheitsstrafe bis zu einem Jahr zu bestrafen.“
  * § 32 Abs 2: „Mit Freiheitsstrafe bis zu zwei Jahren ist zu bestrafen, wer einen Drogenausgangsstoff mit dem Vorsatz erwirbt oder besitzt, dass dieser bei der vorschriftswidrigen Erzeugung von Suchtmitteln in einer die Grenzmenge (§§ 28b, 31b) übersteigenden Menge verwendet werde.“
  * § 32 Abs 3: „Mit Freiheitsstrafe bis zu fünf Jahren ist zu bestrafen, wer einen Drogenausgangsstoff mit dem Vorsatz erzeugt, einführt, ausführt oder einem anderen anbietet, überlässt oder verschafft, dass dieser bei der vorschriftswidrigen Erzeugung von Suchtmitteln in einer die Grenzmenge (§§ 28b, 31b) übersteigenden Menge verwendet werde.“
* **§ 33 SMG:**
  * § 33: „Hat der Täter durch dieselbe Tat eine Straftat nach den §§ 27, 28, 28a, 30, 31 oder 31a dieses Bundesgesetzes und ein Finanzvergehen begangen, so entfällt mit dem Schuldspruch oder mit dem vorläufigen Rücktritt von der Verfolgung oder mit der vorläufigen Verfahrenseinstellung nach den §§ 35 und 37 dieses Bundesgesetzes die Strafbarkeit wegen des Finanzvergehens.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze je Paragraph: § 32 (3 Treffer), § 33 (0). VwGH und VfGH nicht abgefragt.
* OGH **RS0135482** (15Os20/25t, 4. Juni 2025): »Das Vergehen des Besitzes von Drogenausgangsstoffen mit erweitertem Vorsatz nach § 32 Abs 2 zweiter Fall SMG wird als Vorbereitungsdelikt durch ein in Bezug auf dieselben Drogenausgangsstoffe begangenes Verbrechen nach § 28a Abs 1 erster Fall SMG als stillschweigend subsidiär verdrängt, wenn letzteres zumindest ins Stadium des Versuchs gelangt.«
* OGH **RS0135483** (15Os20/25t): »Beim Verbrechen des unerlaubten Umgangs mit Drogenausgangsstoffen nach § 32 Abs 3 zweiter Fall SMG, welches den deliktspezifischen Vorsatz auf vorschriftswidrige Erzeugung von Suchtmitteln in einer die Grenzmenge (§§ 28b, 31b SMG) übersteigenden Menge voraussetzt, handelt es sich im Verhältnis zum Verbrechen des Suchtgifthandels nach § 28a Abs 1 erster Fall SMG um ein Vorbereitungsdelikt im technischen Sinn. Dieses wird durch ein in Bezug auf dieselben Drogenausgangsstoffe begangenes Verbrechen nach § 28a Abs 1 erster Fall SMG als stillschweigend subsidiär verdrängt, wenn letzteres zumindest ins Stadium des Versuchs gelangt.«
* § 30, OGH **RS0110752** (`ECLI:AT:OGH0002:1998:RS0110752`, 14Os83/98; 13Os105/03; 14Os28/06h; 15Os45/25v; 2025-07-16): »Einfuhr und Ausfuhr von Suchtmitteln und Vorläuferstoffen bedeutet deren Verbringung über eine Staatsgrenze und ist daher auch von einem Mitgliedsstaat der Europäischen Union in einen anderen Mitgliedsstaat möglich.«

Beide Verdrängungssätze sind als eigene Funktion (`verdraengtDurch28a`) modelliert. Sie nennen nur den Besitz (Abs 2
zweiter Fall) und das Einführen (Abs 3 zweiter Fall), jeweils mit dem Vorsatz auf eine übersteigende Menge; für alle
anderen Handlungen bleibt die Verdrängung offen. RS0110752 (Einfuhr und Ausfuhr heißt: über eine
Staatsgrenze) betrifft auch Vorläuferstoffe und ist Teil der Wertung, welche Handlung vorliegt.

## Spannungen

Keine zwischen Gesetz und Rechtsprechung gefunden.

## Befunde

* **Die drei Absätze nennen verschiedene Handlungen (`smg32Tabelle`):** Wer mit dem Vorsatz befördert, dass eine große
  Menge erzeugt werde, fällt nur unter Abs 1 (ein Jahr); wer dafür einführt oder ausführt, unter Abs 3 (fünf Jahre); wer
  dafür nur erwirbt, unter Abs 2 (zwei Jahre). Ohne Vorsatz auf eine übersteigende Menge erfasst § 32 das Einführen,
  Ausführen, Erwerben, Besitzen, Anbieten und Verschaffen nicht.
* **§ 33 greift nur für die genannten Delikte (`smg33Nur27bis31a`):** § 32 steht nicht darin; dafür sagt § 33 nichts.
* **§ 33 kennt keine Rückkehr der Strafbarkeit:** Der Wortlaut lässt sie „mit dem vorläufigen Rücktritt“ entfallen und sagt
  nichts darüber, was gilt, wenn das Verfahren nach dem Rücktritt fortgesetzt wird; das bleibt offen (`smg33Fortsetzung`).

**Annahmen:** (1) Der Vorsatz ist ein Eingabewert mit drei Stufen. Vorsatz auf eine übersteigende Menge enthält den
allgemeinen Erzeugungsvorsatz, daher erfüllt er auch Abs 1; bei mehreren Absätzen gilt die höchste Drohung. (2) Ob dieselbe
Tat vorliegt und ob das Verbrechen nach § 28a ins Versuchsstadium gelangt ist, sind Wertungen.

## Nicht modelliert

* Die Einordnung eines Stoffes als Drogenausgangsstoff (EU-Verordnungen), Versuch, Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32, 33 SMG, OGH RS0135482, RS0135483 | `smg32Tabelle`, `smg32Verdraengung`, `smg33Nur27bis31a`

namespace AustrianLawLean.SMG.Drogenausgangsstraftat

open AustrianLawLean.Grundlagen StGB.AllgemeinerTeil
open AustrianLawLean.SMG.Suchtgift (Handlung)
open AustrianLawLean.Grundlagen.Wertung

/-- Vorsatz, wozu der Drogenausgangsstoff verwendet werden soll. -/
inductive Vorsatz where
  /-- Kein Vorsatz auf vorschriftswidrige Erzeugung von Suchtmitteln. -/
  | keiner
  /-- Vorschriftswidrige Erzeugung, nicht in einer die Grenzmenge übersteigenden Menge. -/
  | erzeugung
  /-- Vorschriftswidrige Erzeugung in einer die Grenzmenge (§§ 28b, 31b) übersteigenden Menge. -/
  | erzeugungUeberGrenzmenge
  deriving DecidableEq, Repr

/-- Die Handlungen der Abs 1 bis 3. -/
def nachAbs1 : Handlung → Bool
  | .erzeugen | .befoerdern | .ueberlassen => true
  | _ => false
def nachAbs2 : Handlung → Bool
  | .erwerben | .besitzen => true
  | _ => false
def nachAbs3 : Handlung → Bool
  | .erzeugen | .einfuehren | .ausfuehren | .anbieten | .ueberlassen | .verschaffen => true
  | _ => false

/-- Der strengste erfüllte Absatz des § 32 oder keiner.

    * @key p32/abs1
    * @key p32/abs2
    * @key p32/abs3 -/
def absatz (h : Handlung) : Vorsatz → Option Nat
  | .keiner => none
  | .erzeugung => if nachAbs1 h then some 1 else none
  | .erzeugungUeberGrenzmenge =>
    if nachAbs3 h then some 3 else if nachAbs2 h then some 2 else if nachAbs1 h then some 1 else none

/-- Höchstmaß je Absatz: ein, zwei, fünf Jahre (in Monaten). -/
def drohungAbs : Nat → Nat
  | 1 => 12
  | 2 => 24
  | _ => 60

/-- § 32 am Tag der Tat: `some none` heißt, § 32 ist nicht erfüllt (über andere Gesetze sagt das nichts). -/
def ergebnis (tag : Datum) (h : Handlung) (v : Vorsatz) : Option (Option Strafdrohung) :=
  Geltung.ab Geltung.abStraf2008 tag ((absatz h v).map fun n => .freiheitsstrafeMonate 0 (drohungAbs n))

/-- RS0135482, RS0135483: Ein zumindest versuchtes Verbrechen nach § 28a Abs 1 erster Fall (Erzeugen) mit denselben
    Stoffen verdrängt den Besitz nach Abs 2 und das Einführen nach Abs 3. Für die übrigen Handlungen sagen die
    Rechtssätze nichts (`offen`); ohne erfüllten Tatbestand des § 32 gibt es nichts zu verdrängen.

    * Rechtsprechung zu § 32. -/
def verdraengtDurch28a (h : Handlung) (v : Vorsatz) (erzeugung28aMindestensVersucht : Wertung) : Wertung :=
  if (absatz h v).isNone then .nein
  else erzeugung28aMindestensVersucht.und
    (if v == .erzeugungUeberGrenzmenge && (h == .einfuehren || h == .besitzen) then .ja else .offen)

/-! ## § 33 -/

/-- Die Strafnorm der Tat, die mit dem Finanzvergehen zusammentrifft. -/
inductive Straftat where
  | s27 | s28 | s28a | s30 | s31 | s31a
  /-- Jede andere Norm, etwa § 32. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Stand des Verfahrens. -/
inductive Schritt where
  | schuldspruch
  | vorlaeufigerRuecktritt
  | vorlaeufigeEinstellung
  /-- Vorher, Freispruch oder endgültige Beendigung auf anderem Weg. -/
  | sonst
  /-- Fortsetzung des Verfahrens nach Rücktritt oder Einstellung. -/
  | fortgesetzt
  deriving DecidableEq, Repr

/-- § 33: Entfällt die Strafbarkeit wegen des Finanzvergehens? `nein` heißt: nicht durch § 33.

    * @key p33/t1 -/
def finanzstrafbarkeitEntfaellt (straftat : Straftat) (dieselbeTat : Wertung) (schritt : Schritt) : Wertung :=
  if straftat == .andere then .nein
  else dieselbeTat.und (match schritt with
    | .schuldspruch | .vorlaeufigerRuecktritt | .vorlaeufigeEinstellung => .ja
    | .sonst => .nein
    | .fortgesetzt => .offen)

/-- § 33 am Tag der Tat. -/
def finanzfolge (tag : Datum) (straftat : Straftat) (dieselbeTat : Wertung) (schritt : Schritt) : Option Wertung :=
  Geltung.ab Geltung.abStraf2008 tag (finanzstrafbarkeitEntfaellt straftat dieselbeTat schritt)

/-! ## Sätze -/

/-- Alle Handlungen und Vorsätze: Welcher Absatz trägt? -/
theorem smg32Tabelle :
    [Handlung.erwerben, .besitzen, .erzeugen, .befoerdern, .einfuehren, .ausfuehren, .anbieten, .ueberlassen,
      .verschaffen].map (fun h => (absatz h .keiner, absatz h .erzeugung, absatz h .erzeugungUeberGrenzmenge))
    = [(none, none, some 2), (none, none, some 2), (none, some 1, some 3), (none, some 1, some 1),
       (none, none, some 3), (none, none, some 3), (none, none, some 3), (none, some 1, some 3),
       (none, none, some 3)] := by decide

/-- Die Drohungen der drei Absätze und die Grenze des Stichtags. -/
theorem smg32Beispiele :
    ergebnis ⟨2007, 12, 31⟩ .erzeugen .erzeugung = none ∧
    ergebnis ⟨2008, 1, 1⟩ .erzeugen .erzeugung = some (some (.freiheitsstrafeMonate 0 12)) ∧
    ergebnis ⟨2026, 1, 1⟩ .besitzen .erzeugungUeberGrenzmenge = some (some (.freiheitsstrafeMonate 0 24)) ∧
    ergebnis ⟨2026, 1, 1⟩ .einfuehren .erzeugungUeberGrenzmenge = some (some (.freiheitsstrafeMonate 0 60)) ∧
    ergebnis ⟨2026, 1, 1⟩ .einfuehren .erzeugung = some none := by decide

/-- Verdrängt nur, was die Rechtssätze nennen: Besitz und Einführen mit dem Vorsatz auf eine übersteigende Menge; bei
    anderen Handlungen offen. -/
theorem smg32Verdraengung :
    verdraengtDurch28a .besitzen .erzeugungUeberGrenzmenge .ja = .ja ∧
    verdraengtDurch28a .besitzen .erzeugungUeberGrenzmenge .nein = .nein ∧
    verdraengtDurch28a .besitzen .erzeugungUeberGrenzmenge .offen = .offen ∧
    verdraengtDurch28a .einfuehren .erzeugungUeberGrenzmenge .ja = .ja ∧
    verdraengtDurch28a .erwerben .erzeugungUeberGrenzmenge .ja = .offen ∧
    verdraengtDurch28a .ausfuehren .erzeugungUeberGrenzmenge .ja = .offen ∧
    verdraengtDurch28a .befoerdern .erzeugungUeberGrenzmenge .ja = .offen ∧
    verdraengtDurch28a .erzeugen .erzeugung .ja = .offen ∧
    verdraengtDurch28a .einfuehren .erzeugung .ja = .nein := by decide

/-- § 33 nennt §§ 27 bis 31a; für andere Normen entfällt nichts. -/
theorem smg33Nur27bis31a (s : Schritt) (d : Wertung) : finanzstrafbarkeitEntfaellt .andere d s = .nein := rfl

/-- Die drei Auslöser, sonst nicht; ohne Tatidentität nie. -/
theorem smg33Ausloeser :
    finanzstrafbarkeitEntfaellt .s27 .ja .schuldspruch = .ja ∧
    finanzstrafbarkeitEntfaellt .s28a .ja .vorlaeufigerRuecktritt = .ja ∧
    finanzstrafbarkeitEntfaellt .s31a .ja .vorlaeufigeEinstellung = .ja ∧
    finanzstrafbarkeitEntfaellt .s30 .ja .sonst = .nein ∧
    finanzstrafbarkeitEntfaellt .s28 .nein .schuldspruch = .nein ∧
    finanzstrafbarkeitEntfaellt .s28 .offen .schuldspruch = .offen ∧
    finanzstrafbarkeitEntfaellt .s28 .offen .sonst = .nein ∧
    finanzfolge ⟨2007, 12, 31⟩ .s27 .ja .schuldspruch = none ∧
    finanzfolge ⟨2008, 1, 1⟩ .s31 .ja .schuldspruch = some .ja := by decide

/-- Nach einer Fortsetzung bleibt es offen. -/
theorem smg33Fortsetzung : finanzstrafbarkeitEntfaellt .s27 .ja .fortgesetzt = .offen := by decide

end AustrianLawLean.SMG.Drogenausgangsstraftat
