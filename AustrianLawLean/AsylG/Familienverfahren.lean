import AustrianLawLean.AsylG.Schutzstatus

/-!
# Familienverfahren im Inland (§ 34 AsylG 2005)

Fassung: RIS, geltende Fassung am 5. Dezember 2026. AsylG 2005 § 34 (`NOR40278124`).

Zitate:
* **§ 34 Abs 1 AsylG:** „Stellt ein Familienangehöriger von 1. einem Fremden, dem internationaler Schutz
  zuerkannt worden ist, oder 2. einem Antragsteller einen Antrag auf internationalen Schutz oder einen
  Antrag gemäß Art. 23 Abs. 1 der Statusverordnung, gilt dieser als Antrag auf Gewährung desselben
  Schutzes.“
* **§ 34 Abs 2 AsylG:** „Die Behörde hat dem Familienangehörigen eines Fremden, dem internationaler
  Schutz zuerkannt worden ist (Bezugsperson), auf seinen Antrag (Abs. 1) hin unter den Voraussetzungen
  des Art. 23 Abs. 3 bis 5 der Statusverordnung denselben Schutz zuzuerkennen, wenn gegen die
  Bezugsperson kein Entzugsverfahren gemäß Kapitel IV der Verfahrensverordnung anhängig ist. Wurde der
  Bezugsperson der Status subsidiären Schutzes zuerkannt und erfüllt der Familienangehörige die
  Voraussetzungen für die Anerkennung als Flüchtling, so ist ihm abweichend vom ersten Satz die
  Flüchtlingseigenschaft zuzuerkennen.“
* **§ 34 Abs 3 Satz 1 und 2 AsylG:** „Über Anträge von Familienangehörigen eines Antragstellers (Abs. 1)
  ist gesondert zu entscheiden; die Verfahren sind gemeinsam zu führen. Unbeschadet des Abs. 2 letzter
  Satz erhalten alle Familienangehörigen den gleichen Schutzumfang; Art. 23 Abs. 2 der Statusverordnung
  gilt sinngemäß.“
* **§ 34 Abs 4 AsylG:** „Die Abs. 1 bis 3 sind auf Familienangehörige einer Bezugsperson, der
  internationaler Schutz im Rahmen eines Verfahrens nach diesem Abschnitt zuerkannt wurde, nicht
  anzuwenden, es sei denn es handelt sich bei dem Familienangehörigen um ein minderjähriges lediges
  Kind. Dies gilt auch dann, wenn der Bezugsperson gemäß Abs. 2 letzter Satz die Flüchtlingseigenschaft
  zuerkannt worden ist.“
* **§ 34 Abs 5 AsylG:** „Familienangehörige im Sinne dieser Bestimmung sind Drittstaatsangehörige, die zu
  einem Fremden, dem internationaler Schutz zuerkannt worden ist, oder einem Antragsteller in einem
  Angehörigenverhältnis gemäß Art. 3 Z 9 der Statusverordnung stehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AsylG 2005 §8" --gericht Vwgh` (Treffer zu § 34 darunter).
* **VwGH Ra 2025/19/0354** (ECLI:AT:VWGH:2026:RA2025190354.L02, 5. Oktober 2026), im Wortlaut: „§ 34 AsylG
  2005 hat aber nicht zur Folge, dass eine einzelfallbezogene Prüfung des Vorbringens zu unterlassen
  wäre.“ Der Rechtssatz erging zur Rechtslage vor der Statusverordnung. Das Modell legt deshalb den
  Familienverfahrensweg nicht als einziges Ergebnis fest: scheitert er, bleibt der eigene Antrag zu
  prüfen (`Ergebnis.eigenerAntrag`, **Anwendung**).

## Befunde

* **Subsidiär schützt, Asyl überholt (`familienstatus_nie_schwaecher`):** Der Familienangehörige erhält
  nie einen schwächeren Status als die Bezugsperson; ist die Bezugsperson nur subsidiär geschützt und
  erfüllt er selbst die Flüchtlingsvoraussetzungen, bekommt er Asyl (`subsidiaer_bezugsperson_asyl`).
* **Entzugsverfahren sperrt (`entzugsverfahren_sperrt`):** Solange gegen die Bezugsperson ein
  Entzugsverfahren anhängig ist, führt das Familienverfahren zu keiner Zuerkennung.
* **Keine Kettenfamilie (`kette_nur_fuer_minderjaehrige_kinder`):** Wer Schutz aus einem
  Familienverfahren hat, vermittelt ihn weiter nur an minderjährige ledige Kinder.

**Annahmen:** Ob die Voraussetzungen des Art 23 Abs 3 bis 5 Statusverordnung erfüllt sind und ob ein
Angehörigenverhältnis nach Art 3 Z 9 besteht, sind Parameter (Text nicht im RIS-Bundesrecht).

## Nicht modelliert

* § 34 Abs 3 Satz 3 (Recht auf Verbleib), die Voraussetzungen der Statusverordnung im Einzelnen, das
  Familienverfahren im Ausland (§ 35 AsylG steht nicht mehr in der geltenden Fassung des RIS) und das
  Familienverfahren beim Entzug.
* Der Anschluss an die Familienzusammenführung nach dem NAG (§ 46 NAG, `NAG.DauerFamilie`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AsylG.Familienverfahren

open Schutzstatus

/-- Ergebnis des Antrags eines Familienangehörigen. -/
inductive Ergebnis where
  /-- Derselbe Schutz wie die Bezugsperson (§ 34 Abs 2 Satz 1). -/
  | gleicherSchutz
  /-- Flüchtlingseigenschaft trotz subsidiär geschützter Bezugsperson (§ 34 Abs 2 Satz 2). -/
  | asylStattSubsidiaer
  /-- Das Familienverfahren führt nicht zur Zuerkennung; der eigene Antrag ist zu prüfen
      (Abs 1: Antrag gilt als Antrag auf denselben Schutz; Abs 3, VwGH Ra 2025/19/0354). -/
  | eigenerAntrag
  deriving DecidableEq, Repr

/-- § 34 Abs 2: Zuerkennung des Schutzes an den Familienangehörigen. `art23` sind die Voraussetzungen
    des Art 23 Abs 3 bis 5 Statusverordnung samt Angehörigenverhältnis (§ 34 Abs 5), `entzugAnhaengig`
    ein Entzugsverfahren gegen die Bezugsperson, `selbstFluechtling` die Voraussetzungen für die
    Anerkennung des Familienangehörigen als Flüchtling. -/
def familienverfahren (bezug : Status) (art23 entzugAnhaengig selbstFluechtling : Bool) : Ergebnis :=
  if !art23 || entzugAnhaengig then .eigenerAntrag
  else match bezug with
    | .asyl => .gleicherSchutz
    | .subsidiaer => if selbstFluechtling then .asylStattSubsidiaer else .gleicherSchutz

/-- Der Status, den ein Ergebnis dem Familienangehörigen gibt (`none` beim eigenen Antrag). -/
def Ergebnis.status (bezug : Status) : Ergebnis → Option Status
  | .gleicherSchutz => some bezug
  | .asylStattSubsidiaer => some .asyl
  | .eigenerAntrag => none

/-- Rang eines Status: Asyl stärker als subsidiärer Schutz. -/
def rang : Status → Nat
  | .asyl => 1
  | .subsidiaer => 0

/-- Befund: Der Familienangehörige erhält nie einen schwächeren Status als die Bezugsperson. -/
theorem familienstatus_nie_schwaecher (b : Status) (a e f : Bool) (s : Status)
    (h : (familienverfahren b a e f).status b = some s) : rang b ≤ rang s := by
  cases b <;> cases a <;> cases e <;> cases f <;>
    simp_all [familienverfahren, Ergebnis.status, rang] <;> subst_vars <;> simp

/-- Befund: Bei subsidiär geschützter Bezugsperson bekommt ein Familienangehöriger, der selbst die
    Flüchtlingsvoraussetzungen erfüllt, Asyl. -/
theorem subsidiaer_bezugsperson_asyl :
    familienverfahren .subsidiaer true false true = .asylStattSubsidiaer := by
  decide

/-- Befund: Mit einem anhängigen Entzugsverfahren gegen die Bezugsperson gibt es keine Zuerkennung im
    Familienverfahren. -/
theorem entzugsverfahren_sperrt (b : Status) (a f : Bool) :
    familienverfahren b a true f = .eigenerAntrag := by
  cases b <;> cases a <;> cases f <;> rfl

/-- § 34 Abs 4: Die Abs 1 bis 3 gelten nicht für Familienangehörige einer Bezugsperson, die selbst im
    Familienverfahren Schutz erhielt, außer für minderjährige ledige Kinder. -/
def familienverfahrenAnwendbar (bezugspersonAusFamilienverfahren minderjaehrigesLedigesKind : Bool) :
    Bool :=
  !bezugspersonAusFamilienverfahren || minderjaehrigesLedigesKind

/-- Befund: Hat die Bezugsperson ihren Schutz aus einem Familienverfahren, gilt es nur für
    minderjährige ledige Kinder. -/
theorem kette_nur_fuer_minderjaehrige_kinder (k : Bool) :
    familienverfahrenAnwendbar true k = k := by
  cases k <;> rfl

/-- Beispiele: alle Ausgänge von `familienverfahren` und `familienverfahrenAnwendbar`. -/
example :
    familienverfahren .asyl true false false = .gleicherSchutz ∧
    familienverfahren .subsidiaer true false false = .gleicherSchutz ∧
    familienverfahren .subsidiaer true false true = .asylStattSubsidiaer ∧
    familienverfahren .asyl false false false = .eigenerAntrag ∧
    familienverfahren .asyl true true false = .eigenerAntrag ∧
    familienverfahrenAnwendbar false false = true ∧ familienverfahrenAnwendbar true false = false ∧
    familienverfahrenAnwendbar true true = true := by
  decide

end AustrianLawLean.AsylG.Familienverfahren
