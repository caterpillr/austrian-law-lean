import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Kuraufenthalt und Zeitablauf (§§ 25, 34)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
28. Dezember 2026.

**§ 25 GVBG (LST40027512).** Abs 1: Dienstbefreiung für einen Kuraufenthalt, „sofern nicht zwingende dienstliche Gründe
entgegenstehen, auf Antrag“, wenn „ein Sozialversicherungsträger oder ein Landesinvalidenamt die Kosten der Kur trägt oder einen
Kurkostenbeitrag leistet“ (lit a) und die Kur „in der Benützung einer Mineralquelle oder eines Moorbades oder im Aufenthalt in
einem vorgeschriebenen Klima oder in der therapeutischen Anwendung von kaltem Wasser (sogenannte „Kneipp-Kur“) besteht und
ärztlich überwacht wird.“ (lit b). Abs 2: ebenso für ein Genesungsheim, in das „nach einem chirurgischen Eingriff oder nach
einer schweren Erkrankung“ eingewiesen wird, wenn die Kosten satzungsgemäß getragen werden. Abs 3: Die Dienstfreistellung „gilt
als eine durch Krankheit verursachte Abwesenheit vom Dienst.“

**§ 34 GVBG (LST40027537).** „Das Dienstverhältnis endet mit dem Ablauf der Zeit, für die es eingegangen wurde oder mit dem
Abschluss der Arbeit, auf die es abgestellt war, wenn es nicht schon früher durch einen anderen der im § 33 angeführten Gründe
sein Ende gefunden hat.“

## Geltungsbeginn

§ 25 steht in seiner Fassung seit dem 1. Jänner 1967 (§ 43 Abs 3 Z 1, LGBl. Nr. 118/1968, lit b), § 34 seit dem 20. August
2002 (§ 43 Abs 11). `kurBefreiung` und `heimBefreiung` geben vor 1967 `none`; `ende` nimmt kein Datum und gilt für die
geltende Fassung.

## Lesarten

* **lit a und lit b** gelten zusammen („und“).
* **Zwingende dienstliche Gründe** sind eine Wertung.
* **Abschluss der Arbeit:** Ein zweckbefristetes Verhältnis endet am Tag des Abschlusses.

## Rechtsprechung

Abfrage (RIS, 28. 12. 2026) nach Rechtssätzen mit der Norm ‚Stmk GVBG‘: Justiz 1 Treffer (RS0131949, zu § 8), VwGH und VfGH
keine. Wortsuchen und das Landesverwaltungsgericht wurden nicht abgefragt.

## Befunde

* **Ohne Kostenträger keine Kur (`ohne_kostentraeger_nein`):** Wer die Kur selbst zur Gänze bezahlt, hat keinen Anspruch auf
  Dienstbefreiung nach Abs 1 (die Kur selbst bleibt ihm unbenommen).

## Nicht modelliert

* Ob das ‚Landesinvalidenamt‘ heute eine andere Stelle meint: Der Text nennt es, das Modell nimmt ‚Träger zahlt‘ als Tatsache.
* Abs 2: Annahme, dass ein Sozialversicherungsträger oder ein Landesinvalidenamt zur völligen Herstellung der Gesundheit
  einweist.
* Ob andere Gesetze den Ablauf einer Befristung hemmen (§ 34).
* @nicht-modelliert 20001642/p25/abs3: Fiktion als Abwesenheit wegen Krankheit, ohne eigene Rechnung.
* Die Folge der Fiktion des Abs 3 für die Entgeltfortzahlung: siehe `StmkGVBG.Entgeltfortzahlung` (§ 24).
* § 33 (Endigungsarten): in `StmkGVBG.Aufloesung` und `StmkGVBG.Ende` nur teilweise.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 34 GVBG (Steiermark) | `ohne_kostentraeger_nein`

namespace AustrianLawLean.StmkGVBG.Befreiung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 25 Abs 1 lit b: Art der Kur. -/
inductive Kur where
  /-- Mineralquelle. -/
  | mineralquelle
  /-- Moorbad. -/
  | moorbad
  /-- Vorgeschriebenes Klima. -/
  | klima
  /-- Kneipp-Kur. -/
  | kneipp
  /-- Eine andere Anwendung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 25 Abs 1 lit a und b: die Tatsachen. -/
def kurTatsachen (traegerZahlt : Bool) (art : Kur) (ueberwacht antrag : Bool) : Bool :=
  antrag && traegerZahlt && art != .andere && ueberwacht

/-- § 25 Abs 1: Ist Dienstbefreiung zu gewähren? `zwingend`: zwingende dienstliche Gründe stehen entgegen. `none` vor 1967.

@key 20001642/p25/abs1 -/
def kurBefreiung (stichtag : Datum) (traegerZahlt : Bool) (art : Kur) (ueberwacht antrag : Bool) (zwingend : Wertung) :
    Option Wertung :=
  if stichtag.lt ⟨1967, 1, 1⟩ then none else
  some (Wertung.und (Wertung.ofBool (kurTatsachen traegerZahlt art ueberwacht antrag)) (Wertung.nicht zwingend))

/-- Ohne Kostenträger gibt es keine Befreiung, auch ohne entgegenstehende Gründe. -/
theorem ohne_kostentraeger_nein (stichtag : Datum) (art : Kur) (u a : Bool) (z : Wertung) (h : stichtag.lt ⟨1967, 1, 1⟩ = false) :
    kurBefreiung stichtag false art u a z = some .nein := by
  cases a <;> cases z <;> simp [kurBefreiung, h, kurTatsachen, Wertung.und, Wertung.ofBool, Wertung.nicht]

/-- § 25 Abs 2: Genesungsheim. `eingriffOderSchwereErkrankung`: Anlass der Einweisung; `kostenSatzungsgemaess`: getragen.

@key 20001642/p25/abs2 -/
def heimBefreiung (stichtag : Datum) (eingewiesen eingriffOderSchwereErkrankung kostenSatzungsgemaess antrag : Bool)
    (zwingend : Wertung) : Option Wertung :=
  if stichtag.lt ⟨1967, 1, 1⟩ then none else
  some (Wertung.und (Wertung.ofBool (antrag && eingewiesen && eingriffOderSchwereErkrankung && kostenSatzungsgemaess))
    (Wertung.nicht zwingend))

/-- § 34: Ende eines befristeten oder zweckbefristeten Dienstverhältnisses als Tageszahl. `ablauf`: letzter Tag der Zeit oder Tag
des Abschlusses der Arbeit; `frueher`: Ende durch einen anderen Grund des § 33.

@key 20001642/p34 -/
def ende (ablauf : Nat) (frueher : Option Nat) : Nat :=
  match frueher with
  | some f => min f ablauf
  | none => ablauf

/-- Ausgewiesen (folgt aus der Definition): Nach § 34 endet das Dienstverhältnis nie nach dem Ablauf der Zeit (andere
Bestimmungen, etwa § 8 bei Fortsetzung, sind nicht geprüft). -/
theorem zeitablauf_nie_spaeter (ablauf : Nat) (f : Option Nat) : ende ablauf f ≤ ablauf := by
  unfold ende; cases f <;> simp <;> omega

/-! ## Nicht-Leerheit -/

example : kurBefreiung ⟨2027, 1, 4⟩ true .kneipp true true .nein = some .ja := by decide
example : kurBefreiung ⟨2027, 1, 4⟩ true .moorbad true true .ja = some .nein := by decide
example : kurBefreiung ⟨2027, 1, 4⟩ true .klima true true .offen = some .offen := by decide
example : kurBefreiung ⟨2027, 1, 4⟩ true .andere true true .nein = some .nein := by decide
example : kurBefreiung ⟨2027, 1, 4⟩ true .mineralquelle false true .nein = some .nein := by decide
example : kurBefreiung ⟨1966, 12, 31⟩ true .kneipp true true .nein = none := by decide
example : kurBefreiung ⟨2027, 1, 4⟩ false .kneipp true true .nein = some .nein :=
  ohne_kostentraeger_nein _ _ _ _ _ (by decide)
example : heimBefreiung ⟨2027, 1, 4⟩ true true true true .nein = some .ja := by decide
example : heimBefreiung ⟨2027, 1, 4⟩ true false true true .nein = some .nein := by decide
example : ende 100 (some 40) = 40 ∧ ende 100 (some 140) = 100 ∧ ende 100 none = 100 := by decide
example : ende 100 (some 140) ≤ 100 := zeitablauf_nie_spaeter _ _

end AustrianLawLean.StmkGVBG.Befreiung
