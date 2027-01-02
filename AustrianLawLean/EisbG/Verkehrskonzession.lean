import AustrianLawLean.EisbG.Verkehrsgenehmigung

/-!
# Verkehrskonzession: Antrag, Voraussetzungen, Entzug und Erlöschen (§§ 16a bis 16f EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 16a (`NOR40228442`), § 16b (`NOR40228443`), § 16c (`NOR40078927`), § 16d (`NOR40176422`), § 16e (`NOR40228444`), § 16f (`NOR40176423`).

Für welche Dienste eine Verkehrskonzession genügt (§ 16), rechnet `EisbG/Genehmigung.lean`.

* **Voraussetzungen:** dieselben vier wie bei der Verkehrsgenehmigung (§ 16b).
* **Nur teilweise entsprechend:** Von den Regeln der Genehmigung gelten § 15h Abs 1 und 4 (§ 16d), § 15i Abs 1 und § 15j Abs 3 bis 5 (§ 16e). Insbesondere gilt die zwingende Entziehung bei Insolvenz nach § 15i Abs 3 hier nicht.
* **Erlöschen:** auch, wenn die Verkehrseröffnungsfrist versäumt wird (§ 16f).

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur "EisenbahnG 1957 §…" --gericht Vwgh` und `--gericht Vfgh` sowie `ris.py judikatur "EisbG §…" --gericht Justiz` (der OGH führt das Gesetz als „EisbG“; unter „EisenbahnG 1957“ gibt es dort keine Treffer). Gelesen sind die Rechtssätze, nicht die Entscheidungstexte.
Treffer VwGH/VfGH/OGH: § 16 10/0/0, § 16b 0/0/0. Alle Rechtssätze zu § 16 betreffen den früheren § 16 (Vorarbeiten; Fassungen bis BGBl I 125/2006), nicht die heutige Verkehrskonzession, und sind nicht abgebildet.

## Annahmen

* § 16e verweist nur auf § 15i Abs 1 und § 15j Abs 3 bis 5; die Absätze 2 und 3 des § 15i gelten nicht (Abs 2 ist durch § 16e Satz 2 eigenständig geregelt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16a bis 16f EisbG: Verkehrskonzession mit Verweisen auf §§ 15b, 15h, 15i, 15j | `eisbg_konkurs_bei_verkehrskonzession_waehlbar`, `eisbg_verweise_nur_teilweise`

namespace AustrianLawLean.EisbG.Verkehrskonzession

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.EisbG.Verkehrsgenehmigung

/-- Beilagen zum Antrag: die Unterlagen des § 15a und die Darstellung des örtlichen Bereichs. -/
inductive Beilage where
  | oertlicherBereich
  | nach15a (u : Unterlage)
  deriving DecidableEq, Repr

/-- § 16a: Was ist dem Antrag beizugeben?
    * @key 10011302/p16a/t1/satz1
    * @key 10011302/p16a/t1/satz2 -/
def beilagen (a : Antragsteller) : List Beilage := .oertlicherBereich :: (unterlagen a).map .nach15a

example :
    (beilagen ⟨false, false, false, true⟩).head? = some .oertlicherBereich ∧ (beilagen ⟨false, false, false, true⟩).length = 10 ∧
    .nach15a .firmenbuchauszug ∈ beilagen ⟨false, true, false, true⟩ ∧ .nach15a .firmenbuchauszug ∉ beilagen ⟨false, false, false, true⟩ := by decide

/-- § 16b Abs 1: Die Behörde hat die Verkehrskonzession zu erteilen, wenn die vier Voraussetzungen erfüllt sind (dieselben wie § 15b).
    * @key 10011302/p16b/abs1/satz1
    * @key 10011302/p16b/abs1/z1
    * @key 10011302/p16b/abs1/z2
    * @key 10011302/p16b/abs1/z3
    * @key 10011302/p16b/abs1/z4 -/
def konzessionZuErteilen (bedenkenZuverlaessigkeit finanziell fachlich versicherungOderBuergschaft : Wertung) : Wertung :=
  genehmigungZuErteilen bedenkenZuverlaessigkeit finanziell fachlich versicherungOderBuergschaft

/-- § 16b Abs 2: Die Voraussetzungen müssen während der ganzen Dauer vorliegen.
    * @key 10011302/p16b/abs2 -/
def voraussetzungFehlt (bedenkenZuverlaessigkeit finanziell fachlich versicherungOderBuergschaft : Wertung) : Wertung :=
  Verkehrsgenehmigung.voraussetzungFehlt bedenkenZuverlaessigkeit finanziell fachlich versicherungOderBuergschaft

example :
    konzessionZuErteilen .nein .ja .ja .ja = .ja ∧ konzessionZuErteilen .ja .ja .ja .ja = .nein ∧ konzessionZuErteilen .offen .ja .ja .ja = .offen ∧
    voraussetzungFehlt .ja .ja .ja .ja = .ja ∧ voraussetzungFehlt .nein .ja .ja .ja = .nein := by decide

/-- § 16c: In der Verkehrskonzession ist eine angemessene Verkehrseröffnungsfrist festzusetzen. Ein Bescheid ohne sie hat einen Mangel.
    * @key 10011302/p16c -/
def bescheidMangelhaft (eroeffnungsfristFestgesetzt : Bool) : Bool := !eroeffnungsfristFestgesetzt

/-- Eine Regel der Verkehrsgenehmigung, auf die §§ 16d und 16e verweisen (oder nicht). -/
inductive Verweisstelle where
  | p15h (absatz : Nat)
  | p15i (absatz : Nat)
  | p15j (absatz : Nat)
  deriving DecidableEq, Repr

/-- § 16d und § 16e: Welche Absätze gelten auch für die Verkehrskonzession?
    * @key 10011302/p16d
    * @key 10011302/p16e/t1/satz1
    * @key 10011302/p16e/t1/satz3 -/
def giltAuchHier : Verweisstelle → Bool
  | .p15h n => n == 1 || n == 4
  | .p15i n => n == 1
  | .p15j n => n == 3 || n == 4 || n == 5

/-- **Nur die genannten Absätze:** § 15h Abs 2 und 3, § 15i Abs 2 und 3 und § 15j Abs 1 und 2 gelten nicht. -/
theorem eisbg_verweise_nur_teilweise :
    giltAuchHier (.p15h 1) = true ∧ giltAuchHier (.p15h 4) = true ∧ giltAuchHier (.p15h 2) = false ∧ giltAuchHier (.p15h 3) = false ∧
    giltAuchHier (.p15i 1) = true ∧ giltAuchHier (.p15i 2) = false ∧ giltAuchHier (.p15i 3) = false ∧
    giltAuchHier (.p15j 3) = true ∧ giltAuchHier (.p15j 4) = true ∧ giltAuchHier (.p15j 5) = true ∧ giltAuchHier (.p15j 1) = false ∧ giltAuchHier (.p15j 2) = false := by decide

/-- § 16e Satz 1 mit § 15i Abs 1: Mit Konkurseröffnung fehlt die Zuverlässigkeit (§ 15c Z 2), also aussetzen oder entziehen; die zwingende Entziehung des § 15i Abs 3 gilt nicht. -/
def konkursfolge (konkursEroeffnet : Bool) : Massnahme :=
  if !konkursEroeffnet then .offen else massnahme .ja false false false

/-- **Konkurs:** Bei der Verkehrskonzession bleibt immer die Wahl, auch wenn die Insolvenzgründe des § 15i Abs 3 vorliegen. -/
theorem eisbg_konkurs_bei_verkehrskonzession_waehlbar :
    konkursfolge true = .aussetzenOderEntziehen ∧ konkursfolge false = .offen ∧
    Verkehrsgenehmigung.konkursfolge true [.schliessungAngeordnet] = .entziehen := by decide

/-- Wofür die Konzession nach einem Antrag eingeschränkt wird. -/
structure Einschraenkung where
  arten : List Dienstart
  oertlicherBereich : List Nat
  deriving DecidableEq, Repr

/-- § 16e Satz 2: Auf Antrag ist die Konzession auf bestimmte Arten von Leistungen oder auf einen bestimmten örtlichen Bereich einzuschränken.
    * @key 10011302/p16e/t1/satz2 -/
def eingeschraenkt (bisher : Einschraenkung) (artenAntrag : Option (List Dienstart)) (bereichAntrag : Option (List Nat)) : Einschraenkung :=
  { arten := eingeschraenkteDienste bisher.arten artenAntrag,
    oertlicherBereich := match bereichAntrag with
      | none => bisher.oertlicherBereich
      | some l => bisher.oertlicherBereich.filter (fun x => l.contains x) }

example :
    let k : Einschraenkung := ⟨[.gueterverkehr, .personenverkehr], [1, 2, 3]⟩
    eingeschraenkt k none none = k ∧ eingeschraenkt k (some [.gueterverkehr]) (some [2]) = ⟨[.gueterverkehr], [2]⟩ ∧
    eingeschraenkt k none (some [4]) = ⟨[.gueterverkehr, .personenverkehr], []⟩ := by decide

/-- Gründe des Erlöschens (§ 16f). -/
inductive Erloeschensgrund where
  /-- Z 1: Die festgesetzte Verkehrseröffnungsfrist wurde nicht eingehalten. -/
  | eroeffnungsfristVersaeumt
  | entziehung
  | tod
  deriving DecidableEq, Repr

/-- § 16f: Erlischt die Konzession? Jeder Grund genügt; die Aussetzung ist keiner.
    * @key 10011302/p16f/t1/satz1
    * @key 10011302/p16f/z1
    * @key 10011302/p16f/z2
    * @key 10011302/p16f/z3 -/
def erloschen (gruende : List Erloeschensgrund) : Bool := !gruende.isEmpty

example : erloschen [] = false ∧ erloschen [.eroeffnungsfristVersaeumt] = true ∧ erloschen [.entziehung] = true ∧ erloschen [.tod] = true ∧
    bescheidMangelhaft false = true ∧ bescheidMangelhaft true = false := by decide

end AustrianLawLean.EisbG.Verkehrskonzession
