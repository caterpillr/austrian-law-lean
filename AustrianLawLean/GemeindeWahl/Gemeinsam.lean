import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeindewahlordnungen: gemeinsame Bausteine (Burgenland, Salzburg, Steiermark)

Drei Regeln stehen in den drei Gemeindewahlordnungen wortgleich oder fast wortgleich: der Kreis der Staatsangehörigen, das
Alter „am Wahltag“ und der Ausschluss von der Wählbarkeit durch eine Verurteilung. Fassung: RIS, 18. Dezember 2026, CC BY 4.0.
Dokumentnummern (NOR): § 19a GWO Bgld `LBG40027743`, § 36 SGWO `LSB40027475`, § 41 GWO Stmk `LST40031842`.

* **§ 19a Abs 1 GWO Bgld (Eingang und Z 1 bis 3):** „Von der Wählbarkeit ausgeschlossen ist, wer durch ein inländisches Gericht wegen einer oder
  mehrerer mit Vorsatz begangener und von Amts wegen zu verfolgender gerichtlich strafbarer Handlungen rechtskräftig 1. zu einer
  nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe verurteilt wurde, 2. zu einer bedingt nachgesehenen ein
  Jahr übersteigenden Freiheitsstrafe verurteilt wurde oder 3. zu einer sechs Monate übersteigenden Freiheitsstrafe verurteilt
  wurde, sofern diese Verurteilung auch oder ausschließlich wegen §§ 304 bis 307b StGB erfolgt ist.“
  § 36 Abs 1 SGWO und § 41 Abs 2 GWO Stmk haben dieselben drei Ziffern.
* **Dauer und Ausnahmen (§ 19a Abs 1 letzte Sätze und Abs 2 GWO Bgld; § 36 Abs 3 und 4 SGWO; § 41 Abs 3 und 4 GWO Stmk):**
  „Der Ausschluss von der Wählbarkeit endet nach sechs Monaten.“ „Ist nach anderen gesetzlichen Bestimmungen der Eintritt von
  Rechtsfolgen ausgeschlossen, sind die Rechtsfolgen erloschen oder sind dem Verurteilten alle Rechtsfolgen nachgesehen worden, so
  ist er auch von der Wählbarkeit nicht ausgeschlossen.“ (Wortlaut Bgld; Salzburg und Steiermark gleichen Inhalts, die Steiermark mit anderen Formulierungen, etwa „der/dem Verurteilten“.)

## Befunde

* **Ein Tag über sechs Monaten genügt (`sechs_monate_und_ein_tag`):** Die Wendung ‚sechs Monate übersteigend‘ erfasst sechs Monate und
  einen Tag; genau sechs Monate erfasst es nicht.
* **Die teilbedingte Strafe lässt der Text offen (`gemeindewahl_teilbedingt_offen`):** Z 1 und 2 unterscheiden „nicht bedingt
  nachgesehen“ und „bedingt nachgesehen“; für eine zum Teil nachgesehene Strafe über sechs Monaten sagt das Modell `offen`,
  außer Z 3 greift (dort kommt es auf die Nachsicht nicht an) oder die ganze Strafe höchstens sechs Monate beträgt.

## Annahmen (Lesarten)

(1) Die Dauer steht so im Urteil: volle Monate und Resttage (weniger als 30). (2) Ob der Ausschluss schon beendet ist (sechs
Monate ab Vollstreckung oder Rechtskraft), ist eine festgestellte Tatsache; das Modell rechnet die Frist nicht. (3) Mehrere
Verurteilungen werden nicht zusammengerechnet; der Aufrufer prüft jede. (4) Zum Geburtstag am Tag nach der Wahl
stützen sich die Module auf Entscheidungen außerhalb des Wahlrechts. Am 22. Dezember 2026 beim VfGH und beim VwGH gesucht
(Rechtssätze: ‚Wahlalter UND Geburtstag‘, ‚Lebensjahr UND vollendet UND Wahltag‘; Entscheidungstexte: ‚Wahlalter UND Geburtstag
UND Wahltag‘): keine Treffer.

## Nicht modelliert

Der Widerruf einer bedingten Nachsicht (letzter Satz der Ausnahme), ausländische Verurteilungen, die Berechnung des Endes der
sechs Monate.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19a GWO Bgld, § 36 SGWO, § 41 GWO Stmk (Alter am Wahltag, Ausschluss von der Wählbarkeit durch Verurteilung) | `unbedingt_gdw`, `sechs_monate_und_ein_tag`, `kein_ausschluss`

namespace AustrianLawLean.GemeindeWahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Staatsangehörigkeit, soweit die Wahlordnungen sie unterscheiden. -/
inductive Staatsangehoerigkeit where
  | oesterreich
  | euMitgliedstaat
  | andere
  deriving DecidableEq, Repr

/-- Österreichische Staatsbürgerschaft oder Staatsangehörigkeit eines anderen EU-Mitgliedstaats. -/
def staatsbuergerOderEu : Staatsangehoerigkeit → Bool
  | .oesterreich => true
  | .euMitgliedstaat => true
  | .andere => false

/-- **Das Lebensjahr „am Wahltag“ vollendet** (§ 16 Abs 1 und § 19 Abs 1 GWO Bgld, § 36 Abs 1 SGWO, § 22 Abs 1 und § 41 Abs 1 GWO
    Stmk). Wer spätestens am Wahltag Geburtstag hat: `ja`. Wer am Tag danach Geburtstag hat: `offen`, weil das Lebensjahr nach
    VwGH 95/08/0240 mit Ablauf des Wahltags, nach VwGH 84/03/0354 erst am Geburtstag vollendet ist (`Grundlagen/Lebensalter`).
    Später: `nein`. -/
def vollendetAmWahltag (geburtstag wahltag : Datum) (jahre : Nat) : Wertung :=
  if Datum.vollendetAmAnfang geburtstag wahltag jahre then .ja
  else if Datum.vollendetBisAblauf geburtstag wahltag jahre then .offen
  else .nein

/-- Vor dem Inkrafttreten der verwendeten Fassungen (`giltAb`) rechnet kein Ergebnis nach heutigem Recht: Ein Wahltag davor ist
    nicht erfasst, das Ergebnis ist `offen`. -/
def abInkrafttreten (giltAb wahltag : Datum) (w : Wertung) : Wertung :=
  if Datum.lt wahltag giltAb then .offen else w

/-- Dauer einer Freiheitsstrafe: volle Monate und Resttage (Annahme 1). -/
structure Dauer where
  monate : Nat
  tage : Fin 30
  deriving DecidableEq, Repr

/-- Die Strafe übersteigt `m` Monate. -/
def Dauer.uebersteigt (d : Dauer) (m : Nat) : Bool :=
  decide (m < d.monate) || (decide (d.monate = m) && decide (0 < d.tage.val))

/-- Ausschluss vom Wahlrecht am Stichtag (§ 18 Abs 2 GWO Bgld, § 21 Abs 2 SGWO, § 23 Abs 2 GWO Stmk, jeweils letzter Satz):
    nicht ausgeschlossen: `ja`; ausgeschlossen: `nein`; der Ausschluss endet nach dem Stichtag,
    aber bis zum Ende der Einsichtsfrist: `offen`, weil so lange die Aufnahme in das Wählerverzeichnis begehrt werden kann und
    nicht erfasst ist, ob das geschehen ist. Endet er erst später, bleibt es bei `nein` (Lesart). -/
def nichtAusgeschlossen (ausgeschlossenAmStichtag endetInEinsichtsfrist : Bool) : Wertung :=
  if !ausgeschlossenAmStichtag then .ja else if endetInEinsichtsfrist then .offen else .nein

/-- Die bedingte Nachsicht der Freiheitsstrafe. -/
inductive Nachsicht where
  /-- Nicht bedingt nachgesehen. -/
  | keine
  /-- Zur Gänze bedingt nachgesehen. -/
  | ganz
  /-- Zum Teil bedingt nachgesehen. -/
  | teilweise
  deriving DecidableEq, Repr

/-- Eine Verurteilung durch ein inländisches Gericht. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Verurteilung where
  /-- Mit Vorsatz begangen und von Amts wegen zu verfolgen. -/
  vorsatzOffizialdelikt : Bool
  rechtskraeftig : Bool
  dauer : Dauer
  nachsicht : Nachsicht
  /-- Die Verurteilung erfolgte auch oder ausschließlich wegen §§ 304 bis 307b StGB. -/
  stgb304bis307b : Bool
  /-- Der Ausschluss ist nach sechs Monaten schon beendet (Annahme 2). -/
  ausschlussBeendet : Bool
  /-- Rechtsfolgen ausgeschlossen, erloschen oder zur Gänze nachgesehen. -/
  rechtsfolgenEntfallen : Bool
  deriving DecidableEq, Repr

/-- § 19a Abs 1 GWO Bgld, § 36 Abs 1, 3, 4 SGWO, § 41 Abs 2 bis 4 GWO Stmk: Schließt die Verurteilung die Wählbarkeit aus?
    Der Widerruf einer bedingten Nachsicht ist nicht erfasst: Tritt danach der Ausschluss ein, gilt das Ergebnis dieser Funktion nicht. -/
def Verurteilung.schliesstAus (v : Verurteilung) : Wertung :=
  if !v.vorsatzOffizialdelikt || !v.rechtskraeftig || v.ausschlussBeendet || v.rechtsfolgenEntfallen then .nein
  else if v.stgb304bis307b && v.dauer.uebersteigt 6 then .ja
  else match v.nachsicht with
    | .keine => ofBool (v.dauer.uebersteigt 6)
    | .ganz => ofBool (v.dauer.uebersteigt 12)
    | .teilweise => if v.dauer.uebersteigt 6 then .offen else .nein

/-- Schließt eine allfällige Verurteilung aus? `none` heißt: keine Verurteilung. -/
def verurteilungSchliesstAus : Option Verurteilung → Wertung
  | none => .nein
  | some v => v.schliesstAus

/-- Eine rechtskräftige, noch wirksame Verurteilung wegen eines vorsätzlichen Offizialdelikts (für Beispiele und Sätze). -/
def musterVerurteilung (monate : Nat) (tage : Fin 30) (n : Nachsicht) (amtsdelikt : Bool) : Verurteilung :=
  ⟨true, true, ⟨monate, tage⟩, n, amtsdelikt, false, false⟩

/-! ## Sätze -/

/-- **Satz (Z 1):** Bei rechtskräftiger, noch wirksamer, nicht bedingt nachgesehener Strafe wegen eines vorsätzlichen Offizialdelikts entscheidet genau das Übersteigen der sechs Monate, für jede Dauer. -/
theorem unbedingt_gdw (m : Nat) (t : Fin 30) :
    (musterVerurteilung m t .keine false).schliesstAus = .ja ↔ 6 < m ∨ (m = 6 ∧ 0 < t.val) := by
  have h : ∀ b, ofBool b = .ja ↔ b = true := fun b => by cases b <;> decide
  simp [musterVerurteilung, Verurteilung.schliesstAus, Dauer.uebersteigt, h]
  exact or_congr decide_eq_true_iff (and_congr decide_eq_true_iff decide_eq_true_iff)

/-- **Satz (Grenze):** Sechs Monate genügen nicht, sechs Monate und ein Tag schon. -/
theorem sechs_monate_und_ein_tag :
    (musterVerurteilung 6 0 .keine false).schliesstAus = .nein ∧
    (musterVerurteilung 6 1 .keine false).schliesstAus = .ja := by decide

/-- **Satz (Z 2 und Z 3):** Zur Gänze bedingt schadet erst mehr als ein Jahr, bei §§ 304 bis 307b StGB schon mehr als sechs Monate. -/
theorem bedingt_grenzen :
    (musterVerurteilung 12 0 .ganz false).schliesstAus = .nein ∧ (musterVerurteilung 12 1 .ganz false).schliesstAus = .ja ∧
    (musterVerurteilung 6 0 .ganz true).schliesstAus = .nein ∧ (musterVerurteilung 6 1 .ganz true).schliesstAus = .ja := by decide

/-- **Satz (teilbedingt):** Über sechs Monaten offen, bis sechs Monate kein Ausschluss. -/
theorem gemeindewahl_teilbedingt_offen :
    (musterVerurteilung 9 0 .teilweise false).schliesstAus = .offen ∧
    (musterVerurteilung 6 0 .teilweise false).schliesstAus = .nein := by decide

/-- **Satz (Ausnahmen):** Ohne Vorsatz und Offizialverfolgung, ohne Rechtskraft, nach Ende des Ausschlusses oder bei entfallenen
    Rechtsfolgen schließt keine noch so lange Strafe aus. -/
theorem kein_ausschluss (v : Verurteilung)
    (h : v.vorsatzOffizialdelikt = false ∨ v.rechtskraeftig = false ∨ v.ausschlussBeendet = true ∨ v.rechtsfolgenEntfallen = true) :
    v.schliesstAus = .nein := by
  rcases h with h | h | h | h <;> simp [Verurteilung.schliesstAus, h]

/-- **Satz (Alter am Wahltag):** Die drei Ausgänge am Beispiel des 16. Geburtstags um den 14. März 2027. -/
theorem wahltag_alter_grenze :
    vollendetAmWahltag ⟨2011, 3, 14⟩ ⟨2027, 3, 14⟩ 16 = .ja ∧
    vollendetAmWahltag ⟨2011, 3, 15⟩ ⟨2027, 3, 14⟩ 16 = .offen ∧
    vollendetAmWahltag ⟨2011, 3, 16⟩ ⟨2027, 3, 14⟩ 16 = .nein := by decide

/-! ## Beispiele (Nicht-Leerheit) -/

example : (musterVerurteilung 24 0 .keine false).schliesstAus = .ja :=
  (unbedingt_gdw 24 0).mpr (Or.inl (by decide))
example : ({ musterVerurteilung 24 0 .keine false with ausschlussBeendet := true } : Verurteilung).schliesstAus = .nein :=
  kein_ausschluss _ (Or.inr (Or.inr (Or.inl rfl)))
example : verurteilungSchliesstAus none = .nein := rfl

end AustrianLawLean.GemeindeWahl
