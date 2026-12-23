import AustrianLawLean.BAO.Schenkungsmeldung
import AustrianLawLean.FinStrG.Tatbestand

/-!
# Finanzordnungswidrigkeit der unterlassenen Schenkungsmeldung (§ 49a Abs 1 und 2 FinStrG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, Finanzstrafgesetz (Gesetzesnummer 10003898).
§ 49a (`NOR40123234`). Eine künftige Fassung ist im RIS nicht kundgemacht (`ris.py … § 49a --datum
2028-01-01` liefert dieselbe Dokumentnummer). Die angezeigte Pflicht steht in § 121a BAO
(`BAO/Schenkungsmeldung`).

Zitate:
* **§ 49a Abs 1 FinStrG:** „Einer Finanzordnungswidrigkeit macht sich schuldig, wer es vorsätzlich
  unterlässt, die gemäß § 121a BAO anzeigepflichtigen Vorgänge anzuzeigen. Die Finanzordnungswidrigkeit
  wird mit einer Geldstrafe bis zu 10% des gemeinen Wertes des durch die nicht angezeigten Vorgänge
  übertragenen Vermögens geahndet.“
* **§ 49a Abs 2 FinStrG:** „Straffreiheit einer Selbstanzeige tritt unbeschadet der in § 29 Abs. 3
  genannten Gründe auch dann nicht mehr ein, wenn eine solche erst mehr als ein Jahr ab dem Ende der
  Anzeigefrist des § 121a Abs. 4 BAO erstattet wird.“

(Abs 3, die Mitteilung nach § 109b EStG 1988, ist nicht Gegenstand dieses Moduls.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "FinStrG §49a" --gericht Vwgh`: 0 Treffer (Stand 5. Dezember 2026). Zu § 121a
BAO siehe `BAO/Schenkungsmeldung`.

## Befunde

* **Nur Vorsatz (`fahrlaessig_straflos`):** Wer die Anzeige nur aus (auch grober) Fahrlässigkeit
  unterlässt, begeht die Finanzordnungswidrigkeit nicht; das Modell nennt das ausdrücklich „nicht
  vorsätzlich“, nicht „zulässig“.
* **Ein Zehntel des Vermögens (`hoechststrafe_zehntel`):** Die Geldstrafe ist höchstens 10 Prozent des
  gemeinen Wertes des nicht angezeigten Vermögens; für zwei nicht angezeigte Schenkungen von 40 000 und
  30 000 Euro also bis zu 7 000 Euro (`strafe_beispiel`). Die Summe der Zehntel ist nie mehr als das
  Zehntel der Summe (`hoechststrafe_summe`; Rundung auf Cent nach unten).
* **Anzeige in der Frist verhindert die Tat (`rechtzeitig_nie_strafbar`);** eine verspätete Anzeige ist
  keine „Anzeige“ in diesem Sinn, die Tat ist mit Ablauf der Frist vollendet, die verspätete Anzeige
  kann nur als Selbstanzeige wirken.
* **Selbstanzeige nur ein Jahr lang (`selbstanzeige_beispiele`):** Die Straffreiheit nach § 29 FinStrG
  ist für diese Finanzordnungswidrigkeit spätestens ein Jahr nach dem Ende der Anzeigefrist
  ausgeschlossen (ein Tag später gilt § 49a Abs 2); innerhalb des Jahres gilt zusätzlich alles, was
  § 29 verlangt.

**Annahmen:** Die Beurteilung `Ergebnis.anzeigepflichtig` nach § 121a BAO, die Schuldform und der Tag
des Einlangens sind Eingaben. „Ein Jahr ab dem Ende der Anzeigefrist“ wird nach § 108 Abs 2 BAO
gerechnet (gleicher Kalendertag ein Jahr später, mit Klemmung am Monatsende), ohne Verschiebung auf
einen Werktag.

## Nicht modelliert

* Die Mindestgeldstrafe und die Ersatzfreiheitsstrafe (§ 16, § 23 FinStrG), ob die Strafdrohung
  wertabhängig im Sinn des § 23 Abs 4 FinStrG ist (so `Strafrahmen`, als Lesart), die Zuständigkeit (Finanzstrafbehörde, `FinStrG/Zustaendigkeit`),
  die Verjährung (`FinStrG/Verjaehrung`), die weiteren Gründe des § 29 Abs 3 und die Abgabenerhöhung
  (`FinStrG/Selbstanzeige`), Verband (`FinStrG/Verband`; § 28a), mehrere Täter (Erwerber, Geber, Notar).
* Die Frage, welche Vermögensteile „durch die nicht angezeigten Vorgänge übertragen“ wurden, wenn die
  Anzeigepflicht erst durch Zusammenrechnung entstand: das Modell nimmt die Summe der nicht angezeigten
  Vorgänge als Eingabe.
* § 49a Abs 3 (Mitteilung nach § 109b EStG): `Ordnungswidrigkeiten`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 49a Abs 1 und 2 FinStrG | `fahrlaessig_straflos`, `rechtzeitig_nie_strafbar`, `hoechststrafe_zehntel`, `selbstanzeige_beispiele`

namespace AustrianLawLean.FinStrG.Schenkungsmeldung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.BAO.Schenkungsmeldung (Ergebnis)
open AustrianLawLean.FinStrG.Tatbestand (Schuldform)

/-- Warum § 49a Abs 1 nicht erfüllt ist (kein Freispruch im Übrigen: das Modell sagt nur „diese
    Finanzordnungswidrigkeit nicht“). -/
inductive Grund where
  /-- Keine Anzeigepflicht nach § 121a BAO (erfasst, aber befreit, oder nicht erfasst). -/
  | nichtAnzeigepflichtig
  /-- Die Anzeige erfolgte innerhalb der Frist. -/
  | rechtzeitigAngezeigt
  /-- Die Frist des § 121a Abs 4 BAO läuft noch, nichts unterlassen. -/
  | fristNochOffen
  /-- Nicht vorsätzlich (§ 49a Abs 1 verlangt Vorsatz). -/
  | nichtVorsaetzlich
  deriving DecidableEq, Repr

/-- Ergebnis nach § 49a Abs 1. -/
inductive Beurteilung where
  /-- Kein Tatbestand des § 49a Abs 1. -/
  | keinTatbestand (grund : Grund)
  /-- Finanzordnungswidrigkeit; Höchstmaß der Geldstrafe in Cent. -/
  | finanzordnungswidrigkeit (hoechstCent : Nat)
  deriving DecidableEq, Repr

/-- § 49a Abs 1 Satz 2: Höchstmaß der Geldstrafe in Cent, 10 Prozent des gemeinen Wertes des durch die
    nicht angezeigten Vorgänge übertragenen Vermögens (abgerundet auf ganze Cent). -/
def hoechstCent (wertCent : Nat) : Nat := wertCent / 10

/-- § 49a Abs 1: Die Eingaben. -/
structure Sachverhalt where
  /-- Beurteilung nach § 121a Abs 1 und 2 BAO. -/
  ergebnis : Ergebnis
  /-- Schuldform bei der Unterlassung. -/
  schuld : Schuldform
  /-- Letzter Tag der Anzeigefrist (§ 121a Abs 4 BAO). -/
  fristEnde : Tag
  /-- Tag der Anzeige, falls sie erstattet wurde. -/
  angezeigtAm : Option Tag
  /-- Der Tag der Beurteilung. -/
  heute : Tag
  /-- Gemeiner Wert (Cent) des durch die nicht angezeigten Vorgänge übertragenen Vermögens. -/
  nichtAngezeigtCent : Nat
  deriving DecidableEq, Repr

/-- § 49a Abs 1: Beurteilung. Prüfreihenfolge: Anzeigepflicht, Anzeige in der Frist, Frist noch offen,
    Vorsatz; erst dann Finanzordnungswidrigkeit. -/
def beurteile (s : Sachverhalt) : Beurteilung :=
  if s.ergebnis ≠ .anzeigepflichtig then .keinTatbestand .nichtAnzeigepflichtig
  else match s.angezeigtAm with
    | some t =>
      if t ≤ s.fristEnde then .keinTatbestand .rechtzeitigAngezeigt
      else if s.schuld.istVorsatz then .finanzordnungswidrigkeit (hoechstCent s.nichtAngezeigtCent)
      else .keinTatbestand .nichtVorsaetzlich
    | none =>
      if s.heute ≤ s.fristEnde then .keinTatbestand .fristNochOffen
      else if s.schuld.istVorsatz then .finanzordnungswidrigkeit (hoechstCent s.nichtAngezeigtCent)
      else .keinTatbestand .nichtVorsaetzlich

/-- Befund: Ohne Vorsatz keine Finanzordnungswidrigkeit nach § 49a Abs 1, auch bei grober
    Fahrlässigkeit. -/
theorem fahrlaessig_straflos (s : Sachverhalt) (h : s.schuld.istVorsatz = false) :
    ∀ h, beurteile s ≠ .finanzordnungswidrigkeit h := by
  intro x
  unfold beurteile
  repeat' split
  all_goals simp_all

/-- Befund: Wer die Anzeige innerhalb der Frist erstattet, begeht die Finanzordnungswidrigkeit nicht. -/
theorem rechtzeitig_nie_strafbar (s : Sachverhalt) (t : Tag) (ha : s.angezeigtAm = some t)
    (ht : t ≤ s.fristEnde) : beurteile s = .keinTatbestand .rechtzeitigAngezeigt ∨
      beurteile s = .keinTatbestand .nichtAnzeigepflichtig := by
  unfold beurteile
  by_cases h : s.ergebnis ≠ .anzeigepflichtig
  · right; simp [h]
  · left; simp at h; simp [h, ha, ht]

/-- Befund: Das Höchstmaß ist höchstens ein Zehntel des Wertes, und mehr Vermögen bedeutet nie ein
    niedrigeres Höchstmaß. -/
theorem hoechststrafe_zehntel (w w' : Nat) :
    10 * hoechstCent w ≤ w ∧ (w ≤ w' → hoechstCent w ≤ hoechstCent w') := by
  unfold hoechstCent; omega

/-- Befund: Zwei nicht angezeigte Vorgänge getrennt oder zusammen gerechnet: Die Summe der
    Höchstmaße ist nie mehr als das Höchstmaß der Summe (die Rundung kann bis zu einen Cent kosten). -/
theorem hoechststrafe_summe (a b : Nat) :
    hoechstCent a + hoechstCent b ≤ hoechstCent (a + b) ∧
    hoechstCent (a + b) ≤ hoechstCent a + hoechstCent b + 1 := by
  unfold hoechstCent; omega

/-! ## Selbstanzeige (Abs 2) -/

/-- Ergebnis der Prüfung nach § 49a Abs 2. -/
inductive Selbstanzeige where
  /-- Die Selbstanzeige liegt innerhalb eines Jahres ab dem Ende der Anzeigefrist: § 49a Abs 2 steht
      nicht entgegen (die Voraussetzungen des § 29 FinStrG sind gesondert zu prüfen). -/
  | nichtDurchAbs2Ausgeschlossen
  /-- Mehr als ein Jahr ab dem Ende der Anzeigefrist: keine Straffreiheit mehr (§ 49a Abs 2). -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- § 49a Abs 2: Die Selbstanzeige langt am Tag `einlangen` ein; die Anzeigefrist endete am Tag
    `fristEnde`. Ein Jahr nach § 108 Abs 2 BAO. -/
def selbstanzeige (fristEnde einlangen : Tag) : Selbstanzeige :=
  if einlangen ≤ (plusJahre (Datum.ofTag fristEnde) 1).toTag then .nichtDurchAbs2Ausgeschlossen
  else .ausgeschlossen

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Herta hat ihrer Tochter 40 000 und 30 000 Euro geschenkt (siehe `BAO/Schenkungsmeldung`); die Frist
    ab dem Erwerb am 20. 10. 2026 endete am 20. 1. 2027. Anzeige erfolgte nicht. -/
def hertha : Sachverhalt :=
  { ergebnis := .anzeigepflichtig, schuld := .vorsatz, fristEnde := tagNr 2027 1 20,
    angezeigtAm := none, heute := tagNr 2027 6 1, nichtAngezeigtCent := 7000000 }

/-- Nicht-Leerheit: alle Ausgänge. Vorsätzliche Unterlassung: Geldstrafe bis 7 000 Euro; derselbe
    Sachverhalt grob fahrlässig, rechtzeitig angezeigt, bei offener Frist oder ohne Anzeigepflicht: keine
    Finanzordnungswidrigkeit. Eine verspätete Anzeige (21. 1. 2027) ändert bei Vorsatz nichts. -/
theorem strafe_beispiel :
    beurteile hertha = .finanzordnungswidrigkeit 700000 ∧
    beurteile { hertha with schuld := .grobFahrlaessig } = .keinTatbestand .nichtVorsaetzlich ∧
    beurteile { hertha with angezeigtAm := some (tagNr 2027 1 20) } = .keinTatbestand .rechtzeitigAngezeigt ∧
    beurteile { hertha with angezeigtAm := some (tagNr 2027 1 21) } = .finanzordnungswidrigkeit 700000 ∧
    beurteile { hertha with heute := tagNr 2027 1 20 } = .keinTatbestand .fristNochOffen ∧
    beurteile { hertha with ergebnis := .befreit .angehoerigeGrenze } = .keinTatbestand .nichtAnzeigepflichtig := by
  decide

/-- Befund: Endet die Anzeigefrist am 20. 1. 2027, ist die Selbstanzeige bis 20. 1. 2028 nicht durch
    § 49a Abs 2 ausgeschlossen, ab 21. 1. 2028 ausgeschlossen. Ein Fristende am 1. 3. 2027 gibt Zeit bis
    1. 3. 2028. -/
theorem selbstanzeige_beispiele :
    selbstanzeige (tagNr 2027 1 20) (tagNr 2028 1 20) = .nichtDurchAbs2Ausgeschlossen ∧
    selbstanzeige (tagNr 2027 1 20) (tagNr 2028 1 21) = .ausgeschlossen ∧
    selbstanzeige (tagNr 2027 3 1) (tagNr 2028 3 1) = .nichtDurchAbs2Ausgeschlossen := by
  decide

end AustrianLawLean.FinStrG.Schenkungsmeldung
