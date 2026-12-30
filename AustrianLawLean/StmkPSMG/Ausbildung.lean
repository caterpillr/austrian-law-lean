import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Pflanzenschutzmittelgesetz 2012: Wer darf Pflanzenschutzmittel verwenden (§ 2 Z 15 und 16, § 3 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Pflanzenschutzmittelgesetz 2012 (Gesetzesnummer `20000061`).
Dokumentnummern: § 3 in der geltenden Fassung `LST40036114` (LGBl. Nr. 48/2026, in Kraft seit 10. Juni 2026; die Novelle
ändert § 3 Abs 8, nicht Abs 1 und 2); § 2 `LST40000809`. § 3 Abs 1 in der Fassung LGBl. Nr. 154/2014 (in Kraft seit 31. Dezember
2014, § 23a Abs 2); § 3 Abs 2 in Kraft seit 26. November 2015 (§ 23 Abs 3). Vorgängerrecht vor diesen Tagen: nicht modelliert.

Zitate (wörtlich, geltende Fassung):
* **§ 3 Abs 1:** „Pflanzenschutzmittel dürfen nur von beruflichen Verwenderinnen/beruflichen Verwendern verwendet werden. Dies gilt
  nicht für die Verwendung von Pflanzenschutzmitteln, die 1. für nicht berufliche Verwenderinnen/nicht berufliche Verwender im
  Haus- und Kleingartenbereich zugelassen sind; 2. im Rahmen einer beruflichen, schulischen oder universitären Ausbildung unter der
  Anleitung und Aufsicht einer beruflichen Verwenderin/eines beruflichen Verwenders, die/der über eine Ausbildungsbescheinigung
  verfügt, sofern dies nach den Ausbildungsvorschriften notwendig ist, erfolgt; 3. bei nachstehenden einfachen Hilfstätigkeiten
  unter der Anleitung einer beruflichen Verwenderin/eines beruflichen Verwenders, die/der über eine Ausbildungsbescheinigung verfügt,
  erfolgt: a) …“
* **§ 3 Abs 2:** „Berufliche Verwenderinnen/berufliche Verwender von Pflanzenschutzmitteln und Beraterinnen/Berater müssen über eine
  Ausbildungsbescheinigung (§ 6) verfügen.“
* **§ 2 Z 15:** „Verwenderin/Verwender: jede Person, die nur für die Verwendung im Haus- und Kleingartenbereich zugelassene
  Pflanzenschutzmittel außerhalb der beruflichen Tätigkeit verwendet;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Regel des Abs 2 gilt seit 26. November 2015. Für einen Stichtag davor gibt `erlaubtAm` `none` aus: weder die
Bescheinigungspflicht noch die Fassung von Abs 1 vor 2014 sind modelliert.

## Rechtsprechung

Abgefragt im RIS (Titel „Steiermärkisches Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh): keine Entscheidung mit diesem
Gesetz als Fundstelle. Die Begriffe „berufliche Verwenderin“ und „Ausbildungsvorschriften“ sind nicht durch Entscheidungen
ausgefüllt; sie sind Eingaben des Modells.

## Lesarten

* **„sofern dies nach den Ausbildungsvorschriften notwendig ist“ (§ 3 Abs 1 Z 2):** Der Satz sagt nicht, was gilt, wenn die
  Anleitung nicht notwendig ist. Das Modell führt die Frage als Wertung (`ausbildungsNotwendig`). Ist sie `offen`, ist die
  Ausnahme `offen`; sie ist nur `ja`, wenn der Eingabe ausdrücklich `ja` steht.
* **Auszubildende und die Bescheinigungspflicht (§ 3 Abs 1 Z 2 und Abs 2):** Abs 2 verlangt die Bescheinigung von beruflichen
  Verwendern; Z 2 erlaubt die Verwendung im Rahmen einer Ausbildung ohne eigene Bescheinigung. Wie beides zusammen gilt, sagt das
  Gesetz nicht. Ein beruflich Tätiger ohne Bescheinigung, der nur die Ausnahme erfüllt, ergibt daher `offen`, nicht `nein`.
* **Die Hilfstätigkeiten (§ 3 Abs 1 Z 3):** Die Liste lit a bis d ist abschließend im Wortlaut („nachstehenden“). Das Modell
  kennt genau diese vier.

## Befunde

* **Die Verwendung ist nicht auf Berufliche beschränkt, wenn das Mittel für den Haus- und Kleingarten zugelassen ist
  (`hk_ja`):** Dann steht Abs 1 nicht entgegen. Das Gesetz verlangt dafür keine Bescheinigung, weil die Person nach § 2 Z 15
  nicht beruflich tätig ist.
* **Beruflich ohne Bescheinigung ist kein „ja“ (`berufliche_ohne_bescheinigung_kein_ja`):** Abs 2 nennt die Bescheinigung als
  notwendige Bedingung. Fehlt sie, und trifft keine Ausnahme zu, ist das Ergebnis `nein`.
* **Nicht beruflich und ohne Ausnahme: nein.** Wer nicht beruflich verwendet, nicht nur Haus- und Kleingartenmittel verwendet
  und keine Ausnahme nach Z 2 oder Z 3 hat, verstößt gegen Abs 1 (§ 20 Abs 1 Z 1).

## Nicht modelliert

* **§ 3 Abs 3 bis 17** (Register, Kennzeichnung, Aufbrauchsfrist, Aufzeichnungen, Luftfahrzeuge): eigene Pflichten; sie stehen
  in den Strafen als Punkte und sind hier nicht gerechnet. Die Aufzeichnungspflicht des Abs 8 wurde mit Wirkung vom 10. 6. 2026
  geändert (§ 22b: Aufzeichnungen 2026 brauchen kein elektronisches Format).
* **Die Ausbildungsbescheinigung selbst** (§ 6: Ausstellung, Gültigkeit, Verlängerung, Verlässlichkeit): nicht modelliert; das
  Modell nimmt den Besitz als Tatsache (`bescheinigung`).
* **Der Begriff „berufliche Verwenderin“** (§ 2 Z 16) und „Beraterin“ (§ 2 Z 11): Das Modell nimmt die Eigenschaft als Tatsache
  des Aufrufers (`beruflich`), die Definitionen selbst sind nicht übernommen.
* **Die Strafe** für jeden Verstoß: siehe `StmkPSMG.Strafen`.

-/

-- Modultabelle: § 3 Abs 1 und 2 Stmk. PflSchMG 2012 (Ausnahmen, Ausbildungsbescheinigung) | `hk_ja`, `berufliche_ohne_bescheinigung_kein_ja`

namespace AustrianLawLean.StmkPSMG.Ausbildung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die einfachen Hilfstätigkeiten des § 3 Abs 1 Z 3 lit a bis d. -/
inductive Hilfstaetigkeit where
  | einzelpflanzenGruenland
  | pheromone
  | nuetzlinge
  | rodentizide
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Falls. Jedes Feld ist Pflicht; die Rechtsfrage „notwendig“ ist eine Wertung ohne Voreinstellung. -/
structure Verwendung where
  /-- Tatsache: das Mittel ist für nicht berufliche Verwendung im Haus- und Kleingartenbereich zugelassen (§ 3 Abs 1 Z 1). -/
  hausUndKleingarten : Bool
  /-- Tatsache: Verwendung im Rahmen einer beruflichen, schulischen oder universitären Ausbildung (§ 3 Abs 1 Z 2). -/
  imAusbildungsrahmen : Bool
  /-- Tatsache: eine einfache Hilfstätigkeit nach § 3 Abs 1 Z 3 lit a bis d, sonst `none`. -/
  hilfstaetigkeit : Option Hilfstaetigkeit
  /-- Tatsache: die anleitende Person ist berufliche Verwenderin mit Ausbildungsbescheinigung (§ 3 Abs 1 Z 2 und Z 3). -/
  anleiterMitBescheinigung : Bool
  /-- Wertung: „sofern dies nach den Ausbildungsvorschriften notwendig ist“ (§ 3 Abs 1 Z 2, Lesart). -/
  ausbildungsNotwendig : Wertung
  /-- Tatsache: berufliche Verwenderin oder beruflicher Verwender bzw. Beraterin oder Berater (§ 3 Abs 2). -/
  beruflich : Bool
  /-- Tatsache: gültige Ausbildungsbescheinigung der Person selbst (§ 3 Abs 2, § 6). -/
  bescheinigung : Bool

/-- Ausnahme Z 2: Ausbildungsrahmen, Anleitung durch Bescheinigte, und die Ausbildungsvorschriften verlangen die Anleitung. -/
def ausnahmeZ2 (v : Verwendung) : Wertung :=
  Wertung.und (Wertung.ofBool v.imAusbildungsrahmen) (Wertung.und (Wertung.ofBool v.anleiterMitBescheinigung) v.ausbildungsNotwendig)

/-- Ausnahme Z 3: eine einfache Hilfstätigkeit unter Anleitung durch Bescheinigte. -/
def ausnahmeZ3 (v : Verwendung) : Wertung :=
  Wertung.und (Wertung.ofBool v.hilfstaetigkeit.isSome) (Wertung.ofBool v.anleiterMitBescheinigung)

/-- Ergebnis für Personen, die nicht beruflich verwenden und deren Mittel nicht nur für den Haus- und Kleingarten zugelassen
    ist: nur eine der Ausnahmen Z 2 oder Z 3 macht die Verwendung zulässig. -/
def nichtBeruflich (v : Verwendung) : Wertung :=
  Wertung.oder (ausnahmeZ2 v) (ausnahmeZ3 v)

/-- Beruflich ohne Bescheinigung: Abs 2 verlangt sie. Trifft eine Ausnahme zu, bleibt es offen (Lesart, siehe Kopf);
    sonst ist es `nein`. -/
def beruflichOhneBescheinigung : Wertung → Wertung
  | .ja => .offen
  | .offen => .offen
  | .nein => .nein

/-- Ob § 3 Abs 1 und 2 der Verwendung nicht entgegenstehen (Wertung: `ja` steht nicht entgegen, `nein` verboten,
    `offen` Lesart). -/
def erlaubt (v : Verwendung) : Wertung :=
  if v.beruflich then
    (if v.bescheinigung then .ja else beruflichOhneBescheinigung (nichtBeruflich v))
  else if v.hausUndKleingarten then .ja
  else nichtBeruflich v

/-- Geltungsbeginn der Bescheinigungspflicht des Abs 2 (§ 23 Abs 3: 26. November 2015). -/
def geltungsbeginn : Datum := ⟨2015, 11, 26⟩

/-- Die Regel am Tag `stichtag`. Vor dem Geltungsbeginn ist nichts modelliert (`none`). -/
def erlaubtAm (stichtag : Datum) (v : Verwendung) : Option Wertung :=
  if Datum.le geltungsbeginn stichtag then some (erlaubt v) else none

/-- Haus- und Kleingarten-Mittel: für nicht beruflich Verwendende steht Abs 1 nicht entgegen. -/
theorem hk_ja (v : Verwendung) (hb : v.beruflich = false) (hk : v.hausUndKleingarten = true) :
    erlaubt v = .ja := by
  simp [erlaubt, hb, hk]

/-- Beruflich ohne Bescheinigung ist nie `ja`. -/
theorem berufliche_ohne_bescheinigung_kein_ja (v : Verwendung) (hb : v.beruflich = true) (hs : v.bescheinigung = false) :
    erlaubt v ≠ .ja := by
  have h : erlaubt v = beruflichOhneBescheinigung (nichtBeruflich v) := by simp [erlaubt, hb, hs]
  rw [h]
  generalize nichtBeruflich v = w
  cases w <;> decide

/-- Vor dem 26. 11. 2015 gibt das Modell keine Antwort. -/
theorem vor_geltungsbeginn_keine_antwort (v : Verwendung) :
    erlaubtAm ⟨2015, 11, 25⟩ v = none := by
  have h : Datum.le geltungsbeginn ⟨2015, 11, 25⟩ = false := by decide
  simp [erlaubtAm, h]

/-- Beispiel: Haus- und Kleingarten-Mittel, nicht beruflich: ja. -/
example : erlaubt ⟨true, false, none, false, .offen, false, false⟩ = .ja := rfl

/-- Beispiel: Gewerblich Spritzender mit Bescheinigung: ja. -/
example : erlaubt ⟨false, false, none, false, .offen, true, true⟩ = .ja := rfl

/-- Beispiel: Gewerblich Spritzender ohne Bescheinigung und ohne Ausnahme: nein. -/
example : erlaubt ⟨false, false, none, false, .offen, true, false⟩ = .nein := rfl

/-- Beispiel: Auszubildende unter Anleitung, Notwendigkeit noch nicht entschieden: offen. -/
example : erlaubt ⟨false, true, none, true, .offen, false, false⟩ = .offen := rfl

/-- Beispiel: Hilfstätigkeit Pheromonfallen unter Anleitung: ja. -/
example : erlaubt ⟨false, false, some .pheromone, true, .offen, false, false⟩ = .ja := rfl

/-- Beispiel: private Person ohne Haus- und Kleingarten-Zulassung und ohne Ausnahme: nein. -/
example : erlaubt ⟨false, false, none, false, .offen, false, false⟩ = .nein := rfl

/-- Beispiel: am 30. 12. 2026 gilt die Regel; am 1. 1. 2015 noch nicht modelliert. -/
example : erlaubtAm ⟨2026, 12, 30⟩ ⟨false, false, none, false, .offen, false, false⟩ = some .nein := by decide

end AustrianLawLean.StmkPSMG.Ausbildung
