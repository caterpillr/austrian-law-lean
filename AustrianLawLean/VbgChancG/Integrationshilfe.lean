import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.LandesChancengleichheit

/-!
# Vorarlberger Chancengesetz: Voraussetzungen der Integrationshilfe, Dauer, Verlegung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Abruf vom 29. Dezember 2026 (Gesetzesnummer 20000414). Quellen (RIS, Landesnormen, CC BY 4.0):
§ 2 (LVB40005872), § 5 (LVB40005875), § 6 (LVB40005876), § 18 (LVB40005886) — Wortlaut aus dem Volltext des RIS-Abrufs
(`state/topics/antidiskriminierung-1-rest/Vlbg-20000414.txt`), mit `zitate.py` geprüft.

## Geltungsbeginn

Das Gesetz tritt nach § 18 Abs 1 am 1. September 2006 in Kraft. Das RIS nennt für die Paragraphen den 14. Juli 2006 (Kundmachung).
Vor dem 1. 9. 2006 gibt `fassungAb` kein Ergebnis (`none`). Die Fassungen von § 14 und § 20 sind
nicht modelliert; § 6 hat keine spätere Fassung im RIS.

## Befunde

* **Voraussetzungen des § 5 Abs 1 sind kumulativ.** Die Staatsbürgerschaft (oder Gleichstellung nach Abs 2), der Hauptwohnsitz in
  Vorarlberg (oder die Voraussetzungen nach § 6) und die fehlende Finanzierbarkeit aus eigenen Mitteln müssen alle vorliegen.
  Fehlt eines, ist das Ergebnis `nein`, außer die Gleichstellung ist ungewiss (dann `offen`). `voraussetzung` rechnet das mit `und`.
* **Eigene Mittel: Die Verordnung entscheidet** (§ 5 Abs 1 lit c, § 13 Abs 1 lit a). Ohne Verordnung ist die Wertung eine Eingabe
  und bleibt sonst `offen`. Das Gesetz selbst sagt nicht, welches Einkommen zählt.
* **Dauer ‚nicht nur vorübergehend‘** (§ 2 Abs 1): mehr als voraussichtlich sechs Monate. Die Grenze ist der Tag `beginn + 6 Monate`:
  Wer am 1. 7. endet, fällt nicht darunter; erst der 2. 7. (Beispiel in `LandesChancengleichheit`).
* **Verlegung wie in Kärnten** (§ 6 Abs 1 bis 6). Die gemeinsamen Regeln stehen in `Grundlagen.LandesChancengleichheit`; hier nur
  die Fassung ab dem 1. 9. 2006.

## Rechtsprechung

Suche nach dem Titel ‚Chancengesetz‘ (Vwgh, Lvwg, Vfgh; Abruf vom 29. 12. 2026): kein Treffer (siehe Modulkopf der Arbeitsnotizen).

## Nicht modelliert

* § 3 Grundsätze, § 4 Öffentlichkeitsarbeit, § 7 Art (in der Regel finanzielle Abgeltung), § 8 Gegenstand: Zielbestimmungen ohne Rechenregel.
* § 5 Abs 2 lit a bis c (Gleichstellung nach EU-Recht, Angehörigen, Staatsverträgen): als Wertung `gleichgestellt` eine Eingabe,
  die Prüfung selbst nicht modelliert.
* § 9 (Antrag, persönliches Gehör, Mediation, Begründung von Erledigungen): Verfahrensregeln; keine Frist, kein Betrag.
* § 10 bis § 12 (Einrichtungen, Datenschutz), § 13 (Verordnung: Inhalt außerhalb des Gesetzes), § 14 (Sozialfonds, Verweis auf
  das Sozialleistungsgesetz), § 15 (Abgabenfreiheit), § 16 (Erledigung in der Wohnung bei erheblichen Schwierigkeiten),
  § 17 (eigener Wirkungsbereich der Gemeinde), § 19 und § 21 (Übergangsbestimmungen).
-/

namespace AustrianLawLean.VbgChancG

open AustrianLawLean.Grundlagen

/-- Inkrafttreten nach § 18 Abs 1: 1. September 2006. -/
def fassungAb : Datum := ⟨2006, 9, 1⟩

/-- Die Tatsachen und Wertungen zur Person nach § 5 Abs 1 und 2. Alle Felder sind Pflichtangaben. -/
structure Person where
  /-- § 5 Abs 1 lit a: österreichische Staatsbürgerschaft. -/
  staatsbuerger : Bool
  /-- § 5 Abs 2: Gleichstellung mit Staatsbürgern (Unionsrecht, Angehörige, Staatsverträge). Wertung. -/
  gleichgestellt : Wertung.Wertung
  /-- § 5 Abs 1 lit b: Hauptwohnsitz in einer Gemeinde Vorarlbergs (bei Minderjährigen ohne Inlandswohnsitz: Aufenthalt). -/
  wohnsitzVorarlberg : Bool
  /-- § 5 Abs 1 lit b (Ende): die Voraussetzungen nach § 6 sind gegeben (Verlegung aus einem anderen Bundesland). -/
  verlegungNach6 : Bool
  /-- § 5 Abs 1 lit c: nicht selbst in der Lage, die Leistung aus eigenem Einkommen oder Vermögen zu finanzieren. Die
      Verordnung (§ 13) bestimmt, was zählt. -/
  nichtSelbstFinanzierbar : Wertung.Wertung

/-- Voraussetzungen des § 5 Abs 1: lit a (Staatsbürgerschaft oder Gleichstellung nach Abs 2), lit b (Wohnsitz oder § 6),
    lit c (eigene Mittel) sind kumulativ (`und`). -/
def voraussetzung (p : Person) : Wertung.Wertung :=
  Wertung.Wertung.und (Wertung.Wertung.oder (Wertung.Wertung.ofBool p.staatsbuerger) p.gleichgestellt)
    (Wertung.Wertung.und (Wertung.Wertung.ofBool (p.wohnsitzVorarlberg || p.verlegungNach6)) p.nichtSelbstFinanzierbar)

/-- Verlegung aus einem anderen Bundesland nach § 6 (siehe `LandesChancengleichheit.wegzug`); nur für die Fassung ab
    1. 9. 2006. -/
def wegzug (stichtag : Datum) (v : LandesChancengleichheit.Wegzug) : Option LandesChancengleichheit.Ausgang :=
  LandesChancengleichheit.wegzug fassungAb stichtag v

/-! ## Sätze und Beispiele -/

/-- Ohne Hauptwohnsitz in Vorarlberg und ohne § 6-Fall ist die Voraussetzung nicht erfüllt: `nein`. -/
theorem voraussetzung_nein_ohne_wohnsitz (p : Person) (h1 : p.wohnsitzVorarlberg = false)
    (h2 : p.verlegungNach6 = false) : voraussetzung p = .nein := by
  cases p with
  | mk sb gl w v f =>
    dsimp only at h1 h2
    subst h1
    subst h2
    cases sb <;> cases gl <;> cases f <;> rfl

/-- Beispiel: Staatsbürgerin mit Hauptwohnsitz in Bregenz, kann sich nicht selbst finanzieren: `ja`. -/
example : voraussetzung ⟨true, .nein, true, false, .ja⟩ = .ja := by decide

/-- Beispiel: Staatsbürger mit Hauptwohnsitz in Wien (kein Fall des § 6): `nein`. -/
example : voraussetzung ⟨true, .nein, false, false, .ja⟩ = .nein := by decide

/-- Beispiel: Wohnsitz in Vorarlberg, aber die eigenen Mittel sind ungeklärt (Verordnung): `offen`. -/
example : voraussetzung ⟨true, .nein, true, false, .offen⟩ = .offen := by decide

/-- Beispiel Dauer: Beginn 1. 1. 2027. Endet die Beeinträchtigung am 1. 7. 2027, dann ist sie genau sechs Monate
    und nicht ‚nicht nur vorübergehend‘; am 2. 7. 2027 ist sie es. -/
example : LandesChancengleichheit.nichtNurVoruebergehend ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = false := by decide
example : LandesChancengleichheit.nichtNurVoruebergehend ⟨2027, 1, 1⟩ ⟨2027, 7, 2⟩ = true := by decide

/-- Beispiel Verlegung: aus einem anderen Bundesland nach Vorarlberg, mit Einzelarbeitsplatz, Gegenseitigkeit: erst nach sechs
    Monaten (`zuzugBeginn`). -/
example : LandesChancengleichheit.zuzugBeginn true ⟨2027, 3, 15⟩ = ⟨2027, 9, 15⟩ := by decide

/-- Beispiel Verlegung (Abs 2), Einzelarbeitsplatz, anderes Land ab 1. 12. 2027: Ende am 14. 9. 2027. -/
example : wegzug ⟨2027, 3, 15⟩
    ⟨⟨2027, 3, 15⟩, some ⟨2027, 12, 1⟩, true, .nein, .ja⟩ = some (.bisTag ⟨2027, 9, 14⟩) := by
  decide

/-- Beispiel vor dem Inkrafttreten: `none`. -/
example : wegzug ⟨2006, 8, 31⟩ ⟨⟨2006, 8, 31⟩, none, false, .nein, .ja⟩ = none := by decide

end AustrianLawLean.VbgChancG
