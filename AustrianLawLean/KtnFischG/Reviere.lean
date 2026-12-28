import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Fischereigesetz (K-FG): Fischereireviere (§§ 5 bis 10)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, K-FG (Gesetzesnummer 20000023), geltende Fassung am 27. Dezember 2026: § 5
(`LKT40011422`, ab 14. April 2017), § 6 (`LKT40001733`), § 7 (`LKT40001734`), § 8 (`LKT40001735`), § 9 (`LKT40009249`,
ab 1. Jänner 2014), § 10 (`LKT40001737`).

Zitate (Wortlaut aus dem RIS-Text):
* **§ 5 Abs 2:** „Als Fischereireviere dürfen nur Fischgewässer festgelegt werden, die eine ununterbrochene Wasserstrecke
  oder eine zusammenhängende Wasserfläche mit ständiger Wasserführung umfassen und deren Angebot an Nahrung und
  Laichplätzen sowie deren Unterstands- und Wasserstandsverhältnisse die nachhaltige fischereiwirtschaftliche
  Bewirtschaftung eines der Beschaffenheit des jeweiligen Fischgewässers entsprechenden Bestandes an Wassertieren
  ermöglichen.“
* **§ 5 Abs 3 Satz 2:** „Künstliche Wasseransammlungen sind bei der Festlegung von Fischereirevieren nicht
  miteinzubeziehen.“
* **§ 6 Abs 1 lit a:** „ein Fischgewässer, das die Voraussetzungen nach § 5 Abs 2 erfüllt und an dem nur ein
  Fischereirecht besteht, unabhängig davon, ob das Fischereirecht einer Person oder einer Mehrheit von Personen zusteht“;
  lit b: „Fischgewässer, die unmittelbar aneinander grenzen und an denen das Fischereirecht jeweils derselben Person
  zusteht und die in ihrer Gesamtheit die Voraussetzungen nach § 5 Abs 2 erfüllen“.
* **§ 7 Abs 1:** „… sind Fischgewässer, an denen das Fischereirecht verschiedenen Personen zusteht und die jeweils für
  sich allein die Voraussetzungen nach § 5 Abs 2 nicht erfüllen, mit Bescheid als Gemeinschaftsrevier festzulegen, wenn
  sie in ihrer Gesamtheit die Voraussetzungen nach § 5 Abs 2 erfüllen.“
* **§ 9 Abs 4 Satz 2:** „Kommt zwischen den Beteiligten eine schriftliche Vereinbarung über die Vergütung innerhalb von
  drei Monaten nach rechtskräftiger Zuweisung nach Abs. 1 nicht zustande, ist die Höhe der Vergütung auf Antrag eines
  Beteiligten von der Bezirksverwaltungsbehörde … festzusetzen.“
* **§ 10:** „Der Erwerb von Fischereirechten ist vom neuen Fischereiberechtigten der Bezirksverwaltungsbehörde und dem
  Fischereirevierverband innerhalb eines Monats schriftlich anzuzeigen.“

## Geltungsbeginn

Die modellierten Fassungen der §§ 5 bis 9 gelten spätestens seit 14. April 2017 (`inkraft`, die jüngste davon); frühere
Fassungen sind nicht gelesen. Funktionen mit Datum geben davor `none`. Die Übergangsregel des § 65 Abs 1 bis 3 (Reviere
nach dem Fischereigesetz 1951 gelten als Eigen- oder Gemeinschaftsreviere) wird nicht gerechnet.

## Rechtsprechung

RIS-Abfragen am 27. Dezember 2026. Norm ‚FischereiG Krnt 2000‘ (VwGH, Rechtssätze; LVwG): kein Rechtssatz und keine Entscheidung zu den
§§ 5 bis 10. Suchworte ‚Fischereirevier‘ (VwGH): Rechtssätze zu Tirol und Oberösterreich, nicht zu diesem Gesetz.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 5 Abs 3 Satz 2 sagt, künstliche Wasseransammlungen seien bei der Festlegung nicht ‚miteinzubeziehen‘ (im Anschluss an
  die Gerinne und Altarme des Satzes 1); § 22 Abs 2 und 3 spricht von künstlichen Speicherseen als Fischereirevieren, und
  § 4 lit h kennt künstliche Fischgewässer. Ob Satz 2 nur das Miteinbeziehen oder jede Festlegung ausschließt, ist offen:
  `revierfaehig_kuenstlich`. Ob ein bestimmter Speichersee eine ‚künstliche Wasseransammlung‘ in diesem Sinn ist, ist die
  Eingabe `kuenstlicheWasseransammlung`.

## Befunde

* **Mehrere Personen an einem Gewässer schaden dem Eigenrevier nicht (`eigenrevierA_personenzahl`):** Lit a verlangt nur
  ein Fischereirecht.
* **Die Festlegung nach § 7 Abs 1 braucht Gewässer, die allein nicht genügen (`gemeinschaftsrevier_einzelnGeeignet_nein`).**
  Die Einbeziehung nach § 7 Abs 2 ist nicht gerechnet.

## Nicht modelliert

* § 2 Abs 2 (ausgenommene künstliche Wasseransammlungen für Zucht oder in eingefriedeten Gärten und Anlagen): Alle
  Funktionen setzen ein Gewässer im Geltungsbereich voraus.
* § 5 Abs 1, Abs 3 Satz 1 (Gerinne und Altarme), Abs 4 Beilagen nur gezählt (`beilagenVollstaendig`), Abs 5
  (Stellungnahmen), Abs 7 (Bescheid). § 6 Abs 1a (Festlegung von Amts wegen), Abs 2 (Teilung und Zusammenlegung), § 7 Abs 2 bis 4 (Einbeziehung, Anteile,
  Grenzen), § 9 Abs 1 bis 3 (Zuweisung: Ermessen).
* Ob das Angebot an Nahrung und Laichplätzen die Bewirtschaftung ermöglicht: Wertung `angebot`.
-/

-- Modultabelle: K-FG §§ 5 bis 10 (Fischereireviere) | `eigenrevierA_personenzahl`, `gemeinschaftsrevier_einzelnGeeignet_nein`

namespace AustrianLawLean.KtnFischG.Reviere

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-- Die jüngste der gelesenen Fassungen (§ 5). -/
def inkraft : Datum := ⟨2017, 4, 14⟩

/-- `none` vor dem Geltungsbeginn. -/
def abGeltung {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.lt stichtag inkraft then none else some x

/-- Die Merkmale eines Fischgewässers nach § 5 Abs 2 und 3. -/
structure Gewaesser where
  ununterbrochenOderZusammenhaengend : Bool
  staendigeWasserfuehrung : Bool
  kuenstlicheWasseransammlung : Bool
  /-- Angebot an Nahrung, Laichplätzen, Unterstands- und Wasserstandsverhältnisse (Wertung). -/
  angebot : Wertung
  deriving DecidableEq, Repr

/-- § 5 Abs 2 und 3 Satz 2: Darf das Gewässer als Revier festgelegt werden? Feststehende Mängel gehen vor der Wertung. Bei
einer künstlichen Wasseransammlung ist es `offen` (Satz 2 regelt das ‚Miteinbeziehen‘), außer das Angebot genügt nicht. -/
def revierfaehig (g : Gewaesser) : Wertung :=
  if !g.ununterbrochenOderZusammenhaengend || !g.staendigeWasserfuehrung then nein
  else if g.kuenstlicheWasseransammlung then Wertung.und offen g.angebot
  else g.angebot

/-- Ein musterhaftes Gewässer: durchgehend, ständig wasserführend, nicht künstlich, Angebot ausreichend. -/
def musterGewaesser : Gewaesser := ⟨true, true, false, ja⟩

theorem revierfaehig_muster : revierfaehig musterGewaesser = ja := by decide

/-- Ein künstliches Gewässer wird auch bei gutem Angebot nicht bejaht. -/
theorem revierfaehig_kuenstlich (g : Gewaesser) (h : g.kuenstlicheWasseransammlung = true) : revierfaehig g ≠ ja := by
  unfold revierfaehig
  rw [h]
  split
  · decide
  · simp only [ite_true]
    cases g.angebot <;> decide

theorem revierfaehig_maengel :
    revierfaehig { musterGewaesser with staendigeWasserfuehrung := false } = nein ∧
    revierfaehig { musterGewaesser with ununterbrochenOderZusammenhaengend := false } = nein ∧
    revierfaehig { musterGewaesser with kuenstlicheWasseransammlung := true } = offen ∧
    revierfaehig { musterGewaesser with kuenstlicheWasseransammlung := true, angebot := nein } = nein ∧
    revierfaehig { musterGewaesser with angebot := offen } = offen := by decide

/-- § 5 Abs 4: Sind die Beilagen des Antrags vollzählig (lit a bis e)? -/
def beilagenVollstaendig (rechtsnachweis grenzbeschreibung lageplan anrainerverzeichnis voraussetzungen : Bool) : Bool :=
  rechtsnachweis && grenzbeschreibung && lageplan && anrainerverzeichnis && voraussetzungen

theorem beilagen_gdw (a b c d e : Bool) :
    beilagenVollstaendig a b c d e = true ↔ a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- § 6 Abs 1 lit a: Eigenrevier an einem Gewässer. `rechte` ist die Zahl der Fischereirechte; `personen` die Zahl der
Inhaber, von der nur zählt, dass es jemanden gibt (`eigenrevierA_personenzahl`). -/
def eigenrevierA (g : Gewaesser) (rechte personen : Nat) : Wertung :=
  if rechte = 1 ∧ 0 < personen then revierfaehig g else nein

/-- Wie viele Personen das eine Recht halten, macht keinen Unterschied. -/
theorem eigenrevierA_personenzahl (g : Gewaesser) (r p q : Nat) (hp : 0 < p) (hq : 0 < q) :
    eigenrevierA g r p = eigenrevierA g r q := by
  simp [eigenrevierA, hp, hq]

theorem eigenrevierA_faelle :
    eigenrevierA musterGewaesser 1 3 = ja ∧ eigenrevierA musterGewaesser 2 1 = nein ∧
    eigenrevierA musterGewaesser 0 1 = nein := by decide

/-- § 6 Abs 1 lit b: Eigenrevier aus mehreren unmittelbar aneinandergrenzenden Gewässern derselben Person. `gesamt` sind
die Merkmale der Gewässer zusammen. -/
def eigenrevierB (unmittelbarAngrenzend selbePerson : Bool) (gesamt : Gewaesser) : Wertung :=
  if unmittelbarAngrenzend && selbePerson then revierfaehig gesamt else nein

theorem eigenrevierB_faelle :
    eigenrevierB true true musterGewaesser = ja ∧ eigenrevierB false true musterGewaesser = nein ∧
    eigenrevierB true false musterGewaesser = nein := by decide

/-- § 7 Abs 1: Gemeinschaftsrevier. Die Rechte stehen verschiedenen Personen zu, kein Gewässer genügt allein, alle zusammen
genügen. `einzelnGeeignet` sagt, ob eines der Gewässer für sich allein § 5 Abs 2 erfüllt. -/
def gemeinschaftsrevier (verschiedenePersonen einzelnGeeignet : Bool) (gesamt : Gewaesser) : Wertung :=
  if verschiedenePersonen && !einzelnGeeignet then revierfaehig gesamt else nein

theorem gemeinschaftsrevier_einzelnGeeignet_nein (v : Bool) (g : Gewaesser) : gemeinschaftsrevier v true g = nein := by
  cases v <;> rfl

theorem gemeinschaftsrevier_faelle :
    gemeinschaftsrevier true false musterGewaesser = ja ∧ gemeinschaftsrevier false false musterGewaesser = nein := by decide

/-- § 8: Ist die Festlegung aufzuheben? Wenn die Voraussetzungen nach § 5 Abs 2 oder § 6 Abs 1 nicht mehr erfüllt sind
(`nochErfuellt`, Wertung). -/
def aufzuheben (nochErfuellt : Wertung) : Wertung := Wertung.nicht nochErfuellt

theorem aufzuheben_faelle : aufzuheben ja = nein ∧ aufzuheben nein = ja ∧ aufzuheben offen = offen := by decide

/-- § 9 Abs 4 Satz 2: Setzt die Behörde die Vergütung fest? Erst wenn drei Monate nach rechtskräftiger Zuweisung ohne
schriftliche Vereinbarung verstrichen sind und ein Beteiligter den Antrag stellt. -/
def behoerdeSetztVerguetung (zuweisungRechtskraft heute : Datum) (schriftlichVereinbart antrag : Bool) : Option Wertung :=
  abGeltung zuweisungRechtskraft
    (if schriftlichVereinbart || !antrag then nein
     else Wertung.nicht (rechtzeitigAvgOderArt5 (zuweisungRechtskraft.plusMonate 3) heute))

theorem ktn_verguetung_grenze :
    behoerdeSetztVerguetung ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ false true = some nein ∧
    behoerdeSetztVerguetung ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ false true = some ja ∧
    behoerdeSetztVerguetung ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ true true = some nein := by decide +kernel

/-- § 10: Anzeige des Erwerbs eines Fischereirechts „innerhalb eines Monats“. -/
def erwerbsanzeigeRechtzeitig (erwerb eingang : Datum) : Option Wertung :=
  abGeltung erwerb (rechtzeitigAvgOderArt5 (erwerb.plusMonate 1) eingang)

theorem erwerbsanzeige_grenze :
    erwerbsanzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some ja ∧
    erwerbsanzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some nein := by decide +kernel

/-- Vor dem Geltungsbeginn keine Aussage. -/
theorem erwerbsanzeige_alt : erwerbsanzeigeRechtzeitig ⟨2016, 3, 2⟩ ⟨2016, 4, 2⟩ = none := by decide

end AustrianLawLean.KtnFischG.Reviere
