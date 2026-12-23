import AustrianLawLean.Grundlagen.Datum

/-!
# Gerichtsstand bei Verlassenschaften, Fideikommissen und Lehen (§§ 77 und 78 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 77 (`NOR40173203`), § 78 (`NOR12020860`).

Zitate:
* **§ 77 JN:**
  * § 77 Abs 1: „Der Gerichtsstand für Klagen, durch die Ansprüche aus Vermächtnissen oder sonstigen Verfügungen auf den Todesfall geltend gemacht werden, sowie für Klagen der Verlassenschaftsgläubiger aus Ansprüchen gegen den Verstorbenen oder die Erben als solche bestimmt sich, solange das Verlassenschaftsverfahren nicht rechtskräftig beendet wurde, nach dem Sitz des Gerichtes, bei dem das Verlassenschaftsverfahren anhängig ist.“
  * § 77 Abs 2: „Klagen auf Teilung der Erbschaft gehören vor das Gericht, bei dem die Verlassenschaftsabhandlung anhängig ist; dies gilt auch nach rechtskräftiger Beendigung des Verlassenschaftsverfahrens.“
* **§ 78 JN:**
  * § 78 Abs 1: „Die den Gerichtshöfen erster Instanz zugewiesenen Klagen in Fideicommissangelegenheiten gehören vor den Gerichtshof, von welchem die Gerichtsbarkeit in den nicht streitigen Angelegenheiten des Fideicommisses in erster Instanz ausgeübt wird.“
  * § 78 Abs 2 Satz 1: „Klagen in Lehenangelegenheiten, für welche nicht der im §.“
  * § 78 Abs 2 Satz 2: „77 bezeichnete Gerichtsstand eintritt, sind, wenn das Lehen ein landesfürstliches ist und der Lehensherr an dem Streite theilnimmt, bei dem Gerichtshofe erster Instanz, in dessen Sprengel die Lehenstube ihren Sitz hat, außer diesem Falle aber bei demjenigen Gerichtshofe erster Instanz anzubringen, in dessen Sprengel das Lehen gelegen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann und für wen.** § 77 Abs 1 und 2 in der heutigen Fassung gelten, wenn der Verstorbene am oder nach dem 17. August 2015
gestorben ist (BGBl I Nr. 87/2015 Art 16). Für frühere Todesfälle gilt die Fassung vom 1. Jänner 2005 bis 16. August 2015
(`NOR40046890`): Abs 1 ‚solange die Verlassenschaft nicht rechtskräftig eingeantwortet wurde‘, Abs 2 ‚auch nach Rechtskraft der
Einantwortung‘. Diese Fassung gilt für Verlassenschaftsverfahren, die nach dem 31. Dezember 2004 erstmals bei Gericht oder beim
Gerichtskommissär anhängig gemacht wurden, sofern sie nicht früher hätten eingeleitet werden können (Art. XXXII § 3 Abs 2
BGBl I Nr. 112/2003, `NOR40047042`). Für die anderen Verfahren antwortet das Modell `offen`: die noch ältere Fassung
(`NOR12020859`, dort auch Erbrechtsklagen) ist nicht modelliert. § 78 steht seit 1898.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: § 77 (15 Treffer, gesichtet), § 78 (0). Nicht abgefragt: VwGH und VfGH.
* § 77: OGH RS0046596 (endet das Verfahren durch Überlassung an Zahlungs statt, besteht der Gerichtsstand des Abs 1 nicht mehr),
  RS0130006 (ein zulässig anhängig gemachter Rechtsstreit bleibt bei diesem Gericht, auch wenn währenddessen eingeantwortet wird),
  RS0129347 (Annexzuständigkeit; die internationale Zuständigkeit reicht nicht weiter als die für die Abhandlung), RS0046578 (Abs 2:
  Bezirksgericht des allgemeinen Gerichtsstands des Erblassers).

## Befunde

* § 78 spricht von Fideikommissen und Lehen. Ob es sie heute noch gibt, hat das Modell nicht geprüft.

**Annahmen:**
* Der Sitz des Verlassenschaftsgerichts, des Ausstreitgerichtshofes, der Lehenstube und die Lage des Lehens sind Eingaben (Sprengel als
  Nummern).

## Nicht modelliert

* Die Perpetuatio bei Einantwortung während des Rechtsstreits (RS0130006) als eigene Regel; sie folgt aus § 29 (Paket 2).
* Die internationale Zuständigkeit (RS0129347).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 77 und 78 JN, OGH RS0046596, RS0130006, RS0046578 | `jnEinantwortungNachNeuemRecht`, `jnUeberlassungBeendet`, `jnAltverfahrenOffen`

namespace AustrianLawLean.JN.Verlassenschaftsgerichtsstand

open AustrianLawLean.Grundlagen (Datum)

/-- Die Klagen des § 77. -/
inductive Anspruch where
  /-- Vermächtnisse oder sonstige Verfügungen auf den Todesfall. -/
  | vermaechtnisOderVerfuegung
  /-- Verlassenschaftsgläubiger gegen den Verstorbenen oder die Erben als solche. -/
  | glaeubiger
  | erbteilung
  | sonstige
  deriving DecidableEq, Repr

structure Lage where
  tod : Datum
  anspruch : Anspruch
  /-- Das Verlassenschaftsverfahren wurde rechtskräftig beendet (Fassung ab 17. August 2015). -/
  beendet : Bool
  /-- Die Verlassenschaft wurde rechtskräftig eingeantwortet (Fassung bis 16. August 2015). -/
  eingeantwortet : Bool
  /-- Das Verfahren wurde durch Überlassung an Zahlungs statt rechtskräftig beendet (RS0046596). -/
  ueberlassenAnZahlungsStatt : Bool
  /-- Tag, an dem das Verlassenschaftsverfahren erstmals bei Gericht oder beim Gerichtskommissär anhängig gemacht wurde. -/
  anhaengigSeit : Datum
  /-- Es hätte schon vor 2005 eingeleitet werden können. -/
  vor2005Einleitbar : Bool
  /-- Sprengel des Gerichts, bei dem die Verlassenschaftsabhandlung anhängig ist oder war. -/
  verlassenschaftsgericht : Nat

/-- Ergebnis des § 77. -/
inductive Gericht77 where
  | verlassenschaftsgericht (sprengel : Nat)
  /-- § 77 begründet hier keinen Gerichtsstand. -/
  | keiner
  /-- Für das Verfahren gilt eine nicht modellierte ältere Fassung. -/
  | offen
  deriving DecidableEq, Repr

/-- Gilt die Fassung seit 2005 (Art. XXXII § 3 Abs 2 BGBl I Nr. 112/2003)?
@key 10001697/art32p3/abs2 -/
def fassungSeit2005 (l : Lage) : Bool := Datum.lt ⟨2004, 12, 31⟩ l.anhaengigSeit && !l.vor2005Einleitbar

/-- § 77 Abs 1 und 2: Welches Gericht? Der Todestag wählt zwischen Einantwortung und Beendigung; eine Überlassung an Zahlungs statt
beendet das Verfahren ebenso (RS0046596). `offen`: für das Verfahren gilt die nicht modellierte Fassung vor 2005.
@key p77/abs1
@key p77/abs2 -/
def gerichtsstand77 (l : Lage) : Gericht77 :=
  let abgeschlossen := l.ueberlassenAnZahlungsStatt || (if Datum.lt l.tod ⟨2015, 8, 17⟩ then l.eingeantwortet else l.beendet)
  match l.anspruch with
  | .sonstige => .keiner
  | .vermaechtnisOderVerfuegung | .glaeubiger =>
    if !fassungSeit2005 l then .offen
    else if abgeschlossen then .keiner else .verlassenschaftsgericht l.verlassenschaftsgericht
  | .erbteilung => if fassungSeit2005 l then .verlassenschaftsgericht l.verlassenschaftsgericht else .offen

theorem jnErbteilungNachBeendigung (tod seit : Datum) (b e u : Bool) (g : Nat) (h : Datum.lt ⟨2004, 12, 31⟩ seit = true) :
    gerichtsstand77 ⟨tod, .erbteilung, b, e, u, seit, false, g⟩ = .verlassenschaftsgericht g := by
  simp [gerichtsstand77, fassungSeit2005, h]

theorem jnEinantwortungNachNeuemRecht (g : Nat) :
    gerichtsstand77 ⟨⟨2015, 8, 17⟩, .glaeubiger, false, true, false, ⟨2015, 9, 1⟩, false, g⟩ = .verlassenschaftsgericht g ∧
      gerichtsstand77 ⟨⟨2015, 8, 16⟩, .glaeubiger, false, true, false, ⟨2015, 9, 1⟩, false, g⟩ = .keiner := by
  constructor <;> simp [gerichtsstand77, fassungSeit2005, Datum.lt]

/-- Die Überlassung an Zahlungs statt beendet den Gerichtsstand des Abs 1, auch ohne Einantwortung (RS0046596). -/
theorem jnUeberlassungBeendet (g : Nat) :
    gerichtsstand77 ⟨⟨2010, 1, 1⟩, .glaeubiger, false, false, true, ⟨2010, 2, 1⟩, false, g⟩ = .keiner ∧
      gerichtsstand77 ⟨⟨2010, 1, 1⟩, .glaeubiger, false, false, false, ⟨2010, 2, 1⟩, false, g⟩ = .verlassenschaftsgericht g := by
  constructor <;> simp [gerichtsstand77, fassungSeit2005, Datum.lt]

/-- Ein bis 31. Dezember 2004 anhängiges Verfahren beantwortet das Modell nicht, eines ab 1. Jänner 2005 schon. -/
theorem jnAltverfahrenOffen (g : Nat) :
    gerichtsstand77 ⟨⟨2004, 6, 1⟩, .glaeubiger, false, false, false, ⟨2004, 12, 31⟩, false, g⟩ = .offen ∧
      gerichtsstand77 ⟨⟨2004, 6, 1⟩, .glaeubiger, false, false, false, ⟨2005, 1, 1⟩, false, g⟩ = .verlassenschaftsgericht g ∧
      gerichtsstand77 ⟨⟨2004, 6, 1⟩, .glaeubiger, false, false, false, ⟨2005, 1, 1⟩, true, g⟩ = .offen := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [gerichtsstand77, fassungSeit2005, Datum.lt]

/-- § 78 Abs 1: Die dem Gerichtshof zugewiesenen Klagen in Fideikommissangelegenheiten gehören vor den Gerichtshof, der die
nichtstreitige Gerichtsbarkeit über das Fideikommiss in erster Instanz ausübt.
@key p78/abs1 -/
def gerichtsstandFideikommiss (ausserstreitGerichtshof : Nat) : Nat := ausserstreitGerichtshof

/-- § 78 Abs 2: Klagen in Lehenangelegenheiten, soweit nicht § 77 eintritt: bei landesfürstlichem Lehen und Teilnahme des Lehensherrn
beim Sitz der Lehenstube, sonst bei der Lage des Lehens.
@key p78/abs2/satz1
@key p78/abs2/satz2 -/
def gerichtsstandLehen (nachParagraph77 : Option Nat) (landesfuerstlich lehensherrNimmtTeil : Bool)
    (sitzLehenstube lageDesLehens : Nat) : Nat :=
  match nachParagraph77 with
  | some g => g
  | none => if landesfuerstlich && lehensherrNimmtTeil then sitzLehenstube else lageDesLehens

theorem jnVerlassenschaftBeispiele :
    gerichtsstand77 ⟨⟨2020, 1, 1⟩, .vermaechtnisOderVerfuegung, true, false, false, ⟨2020, 2, 1⟩, false, 1⟩ = .keiner ∧
      gerichtsstand77 ⟨⟨2020, 1, 1⟩, .vermaechtnisOderVerfuegung, false, false, false, ⟨2020, 2, 1⟩, false, 1⟩
        = .verlassenschaftsgericht 1 ∧
      gerichtsstand77 ⟨⟨2020, 1, 1⟩, .glaeubiger, false, false, true, ⟨2020, 2, 1⟩, false, 1⟩ = .keiner ∧
      gerichtsstand77 ⟨⟨2010, 1, 1⟩, .vermaechtnisOderVerfuegung, true, false, false, ⟨2010, 2, 1⟩, false, 1⟩
        = .verlassenschaftsgericht 1 ∧
      gerichtsstand77 ⟨⟨2020, 1, 1⟩, .sonstige, false, false, false, ⟨2020, 2, 1⟩, false, 1⟩ = .keiner ∧
      gerichtsstand77 ⟨⟨2000, 1, 1⟩, .erbteilung, false, false, false, ⟨2000, 2, 1⟩, false, 1⟩ = .offen ∧
      gerichtsstandFideikommiss 3 = 3 ∧ gerichtsstandLehen (some 1) true true 2 3 = 1 ∧
      gerichtsstandLehen none true true 2 3 = 2 ∧ gerichtsstandLehen none true false 2 3 = 3 ∧
      gerichtsstandLehen none false true 2 3 = 3 := by decide

end AustrianLawLean.JN.Verlassenschaftsgerichtsstand
