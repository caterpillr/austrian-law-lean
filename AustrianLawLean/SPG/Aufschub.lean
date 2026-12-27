import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wann darf die Polizei mit dem Einschreiten warten? (§ 23 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 23 (`NOR40093228`) in Kraft ab 1. Jänner 2008.

* **Regel:** Die Polizei muss gefährliche Angriffe sofort beenden (siehe `SPG.Gefahrenabwehr`).
* **Ausnahme:** Sie darf warten, um eine kriminelle Verbindung zu bekämpfen oder ein geplantes Verbrechen noch in der Vorbereitung zu verhindern, wenn dieses Interesse überwiegt.
* **Grenzen:** Niemand darf dadurch an Leben oder Gesundheit gefährdet sein, und es muss vorgesorgt sein, dass der Schaden ganz ersetzt wird.
* **Danach:** Wer einen Schaden hat, muss von der Polizei erfahren, dass er vom Bund Ersatz verlangen kann.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach § 23 SPG.

* **OGH 1 Ob 47/14i** (`ECLI:AT:OGH0002:2014:RS0129444`): Der Bund haftet nach § 92 Z 1 SPG »von Rechtswidrigkeit und Verschulden der Organe unabhängig«, aber nur, wenn die Polizei bewusst gewartet hat, um die Ziele des § 23 Abs 1 zu erreichen.

## Befunde

* **Beide Grenzen gelten** (`spg_aufschub`): Ein noch so wichtiges Interesse erlaubt kein Warten, wenn Dritte an Leben oder Gesundheit gefährdet sind oder der Ersatz nicht gesichert ist.
* **Vergehen genügen nicht** (`spg_aufschub`): Für ein einzelnes geplantes Vergehen darf die Polizei nicht warten, nur für ein Verbrechen.
* **Ersatz auch bei erlaubtem Warten** (`spg_aufschub_ersatz`): Der Bund haftet nicht erst, wenn die Polizei einen Fehler macht. Hat sie bloß etwas übersehen, hilft § 92 Z 1 dagegen nicht.

## Auslegung

* **Amtshaftung:** Wer durch einen Fehler der Polizei geschädigt wird, kann einen Anspruch nach dem Amtshaftungsgesetz haben. Das Modell beantwortet nur § 92 Z 1.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p23/abs1/s1/satz2: siehe `StPO.Verfahrensgrundsaetze`; Verweis auf das Verbot, zu Straftaten zu verleiten.
* Verfahren und Verjährung des Ersatzanspruchs (§ 92 SPG); siehe `SPG.Kostenersatz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 SPG, OGH 1 Ob 47/14i | `spg_aufschub`, `spg_aufschub_ersatz`

namespace AustrianLawLean.SPG.Aufschub

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wofür die Polizei warten will. -/
inductive Zweck where
  | kriminelleVerbindung
  /-- Ein geplantes Verbrechen eines bestimmten Menschen gegen Leben, Gesundheit, Sittlichkeit, Freiheit oder Vermögen, noch in der Vorbereitung. -/
  | geplantesVerbrechen
  /-- Ein geplantes Vergehen oder ein anderer Zweck. -/
  | anderer
  deriving DecidableEq, Repr

structure Lage where
  zweck : Zweck
  /-- Das Interesse am Warten überwiegt. -/
  ueberwiegt : Wertung
  /-- Dritte sind an Leben oder Gesundheit gefährdet. -/
  gefahrFuerDritte : Wertung
  /-- Es ist vorgesorgt, dass ein Schaden zur Gänze gutgemacht wird. -/
  ersatzGesichert : Wertung
  deriving DecidableEq, Repr

/-- § 23 Abs 1 und 2: Darf die Polizei das Einschreiten aufschieben?
    * @key p23/abs1/satz1
    * @key p23/abs1/z1
    * @key p23/abs1/z2
    * @key p23/abs1/s1/satz1
    * @key p23/abs2/satz1
    * @key p23/abs2/z1
    * @key p23/abs2/z2 -/
def Lage.darfWarten (l : Lage) : Wertung :=
  und (ofBool (l.zweck != .anderer)) (und l.ueberwiegt (und (nicht l.gefahrFuerDritte) l.ersatzGesichert))

/-- § 23 Abs 3: Muss die Polizei den Geschädigten über den Aufschub und den Ersatzanspruch informieren?
    * @key p23/abs3 -/
def mussInformieren (aufgeschoben : Bool) (schadenDadurch : Wertung) : Wertung := und (ofBool aufgeschoben) schadenDadurch

/-- § 92 Z 1, OGH 1 Ob 47/14i: Haftet der Bund für den Schaden? `bewusstFuerZweck`: Die Polizei hat bewusst gewartet, um eines der Ziele des § 23 Abs 1 zu erreichen. `verhinderbar`: Sofortiges Einschreiten hätte den Schaden verhindert.
    Ob das Warten erlaubt war, ist egal und daher keine Eingabe. -/
def bundHaftet (bewusstFuerZweck verhinderbar : Wertung) : Wertung := und bewusstFuerZweck verhinderbar

/-- Befund: Warten ist erlaubt für eine kriminelle Verbindung oder ein Verbrechen, aber nicht bei Gefahr für Dritte und nicht ohne gesicherten Ersatz. -/
theorem spg_aufschub :
    let l : Lage := ⟨.kriminelleVerbindung, ja, nein, ja⟩
    l.darfWarten = ja ∧ { l with zweck := .geplantesVerbrechen }.darfWarten = ja ∧ { l with zweck := .anderer }.darfWarten = nein ∧
    { l with ueberwiegt := nein }.darfWarten = nein ∧ { l with gefahrFuerDritte := ja }.darfWarten = nein ∧ { l with gefahrFuerDritte := offen }.darfWarten = offen ∧
    { l with ersatzGesichert := nein }.darfWarten = nein := by
  decide

/-- Befund: Hat die Polizei bewusst gewartet, haftet der Bund für den vermeidbaren Schaden und der Geschädigte muss davon erfahren. Hat sie nur etwas übersehen, haftet er nicht nach dieser Bestimmung. -/
theorem spg_aufschub_ersatz :
    bundHaftet ja ja = ja ∧ bundHaftet nein ja = nein ∧ bundHaftet ja nein = nein ∧ mussInformieren true ja = ja ∧ mussInformieren true nein = nein ∧
    mussInformieren false ja = nein := by
  decide

end AustrianLawLean.SPG.Aufschub
