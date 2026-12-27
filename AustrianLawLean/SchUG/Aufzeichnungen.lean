import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Klassenbuch und Prüfungsprotokolle: Einsicht und Aufbewahrung (§§ 77, 77a SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 77 (`NOR40264634`), § 77a (`NOR40282003`).

* **Elektronisches Klassenbuch:** Eltern und Schüler dürfen Zugriff bekommen, aber nur auf Daten zum eigenen Kind oder zu sich selbst. Andere Personen außerhalb der Schule dürfen keinen bekommen.
* **Aufbewahrung:** Klassenbuch drei Jahre, Protokoll der Matura sechzig Jahre, Protokolle anderer Prüfungen drei Jahre, alle Beilagen drei Jahre.
* **Danach** muss die Schule die Unterlagen vernichten oder löschen.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §77`, `§77a` und dieselben mit `SchUG 1986` beim VwGH, `SchulunterrichtsG` beim VfGH, `SchUG` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen): § 77 beim VwGH 1 Treffer, beim BVwG 4; § 77a beim BVwG 9; sonst keine. Gelesen sind die hier genannten.

* **VwGH 85/10/0149, 27. 1. 1986** (`ECLI:AT:VWGH:1986:1985100149.X02`): »Die Mitschrift des Beisitzers einer Wiederholungsprüfung ist kein Prüfungsprotokoll«.
* **BVwG W129 2328569-1, 22. 4. 2026** (`ECLI:AT:BVWG:2026:W129.2328569.1.00`): Fehlt im Protokoll die Beschreibung der Leistung, kann ein Mitglied der Kommission das nicht Tage später nachholen. Der Schüler war zu einer neuen kommissionellen Prüfung zuzulassen.
* **BVwG W128 2211065-1, 21. 12. 2018** (`ECLI:AT:BVWG:2018:W128.2211065.1.00`): Einen Schreibfehler im Maturazeugnis berichtigt die Schule, nicht die Behörde.

## Zweifel

* **Drei und sechzig Jahre bei Protokollen (§ 77a Abs 2 und 3):** Sie laufen „ab dem Jahr“ der Prüfung oder Sitzung. Ob dieses Jahr mitzählt, sagt das Gesetz nicht. Im letzten Jahr dazwischen ist das Ergebnis `offen`.
* **Recht auf Einsicht:** § 77 sagt, wem die Schule Zugriff geben darf, nicht, wem sie ihn geben muss. Das Auskunftsrecht nach der Datenschutz-Grundverordnung ist nicht modelliert.

## Nicht modelliert

* @nicht-modelliert 10009600/p77/abs1: Pflicht, ein Klassenbuch zu führen, und sein Zweck.
* @nicht-modelliert 10009600/p77/abs2: Inhalt des Klassenbuchs; Gesundheitsdaten und Ähnliches nur bei erheblichem öffentlichem Interesse.
* @nicht-modelliert 10009600/p77/abs3/satz4: Datensicherheit und Datengeheimnis.
* @nicht-modelliert 10009600/p77/abs5: Aufbewahrung, wenn die Schule geschlossen wird.
* @nicht-modelliert 10009600/p77a/abs1: Formulare und Muster, durch Verordnung.
* @nicht-modelliert 10009600/p77a/abs2/satz1: Pflicht, Protokolle aufzubewahren.
* @nicht-modelliert 10009600/p77a/abs2/satz2: Inhalt der Protokolle.
* @nicht-modelliert 10009600/p77a/abs2/s1/satz1: Zugriff und Datensicherheit wie beim Klassenbuch.
* @nicht-modelliert 10009600/p77a/abs3/satz1: Pflicht zu Protokollen von Konferenzen und Sitzungen.
* @nicht-modelliert 10009600/p77a/abs3/satz2: Inhalt dieser Protokolle.
* @nicht-modelliert 10009600/p77a/abs3/z1: Datum, Zeit, Ort und Anwesende.
* @nicht-modelliert 10009600/p77a/abs3/z2: Tagesordnung.
* @nicht-modelliert 10009600/p77a/abs3/z3: Anträge.
* @nicht-modelliert 10009600/p77a/abs3/z4: Verlauf der Sitzung.
* @nicht-modelliert 10009600/p77a/abs3/z5: Beschlüsse und Abstimmungen.
* @nicht-modelliert 10009600/p77a/abs3/z6: Name und Unterschrift des Protokollführers.
* @nicht-modelliert 10009600/p77a/abs4: Verweis auf die Regeln für das Klassenbuch.
* §§ 78, 79, 80a und 81: Schulversuche, Kundmachung durch Anschlag in der Schule, Verweise und alte Vorschriften.
* §§ 82 bis 83: Inkrafttreten, Übergang und Vollziehung. § 82a rechnet `SchUG.Schuldauer`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 77, 77a SchUG: Zugriff auf das Klassenbuch, Aufbewahrung von Klassenbuch und Prüfungsprotokollen | `nur_das_eigene_kind`, `maturaprotokoll_sechzig_jahre`, `protokolle_drei_jahre`, `beschluss_solange_er_gilt`

namespace AustrianLawLean.SchUG.Aufzeichnungen

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ### Zugriff auf das Klassenbuch (§ 77 Abs 3) -/

/-- Wer in das Klassenbuch sehen will. -/
inductive Person where
  /-- Lehr- und Verwaltungspersonal der Schule. -/
  | personal
  | schueler
  | eltern
  | andere
  deriving DecidableEq, Repr

/-- Um welche Daten es geht. -/
inductive Daten where
  /-- Ohne Bezug auf eine Person, etwa Lehrstoff und Termine. -/
  | ohnePerson
  /-- Über den Schüler selbst oder das eigene Kind. -/
  | eigene
  /-- Über andere Schüler. -/
  | fremde
  deriving DecidableEq, Repr

/-- § 77 Abs 3 Satz 1 bis 3: Darf die Schule dieser Person Zugriff geben? Auf ein Klassenbuch aus Papier hat nur das Personal Zugriff.
    * @key 10009600/p77/abs3/satz1
    * @key 10009600/p77/abs3/satz2
    * @key 10009600/p77/abs3/satz3 -/
def zugriffErlaubt (elektronisch : Bool) : Person → Daten → Bool
  | .personal, _ => true
  | .andere, _ => false
  | .schueler, d | .eltern, d => elektronisch && d != .fremde

/-! ### Aufbewahrung (§ 77 Abs 4 und 6, § 77a Abs 2 und 3) -/

/-- Die Prüfung, über die es ein Protokoll gibt. -/
inductive Pruefung where
  /-- Reife-, Diplom- oder Abschlussprüfung (§ 77a Abs 2 Z 12). -/
  | abschliessend
  /-- Externistenprüfung, die einer solchen Prüfung entspricht. -/
  | abschliessendExtern
  /-- Jede andere, etwa eine Wiederholungs-, Semester- oder Aufnahmsprüfung. -/
  | andere
  deriving DecidableEq, Repr

/-- Was aufzubewahren ist. -/
inductive Unterlage where
  /-- Klassenbuch; `ende`: das Ende des letzten Schuljahres der Klasse an der Schule. -/
  | klassenbuch (ende : Datum)
  /-- Prüfungsprotokoll; `jahr`: das Jahr der Prüfung. -/
  | protokoll (p : Pruefung) (jahr : Nat)
  /-- Beilage zu einem Protokoll, etwa die schriftliche Arbeit. -/
  | beilage (jahr : Nat)
  /-- Protokoll einer Konferenz oder Sitzung. -/
  | sitzung (jahr : Nat)
  /-- Protokoll über einen Beschluss, der in die Zukunft wirkt. `ende`: der Tag, an dem er zu wirken aufhört; `none`: Er gilt noch. -/
  | dauerbeschluss (ende : Option Datum)
  deriving DecidableEq, Repr

/-- § 77a Abs 2: Wie viele Jahre das Protokoll aufzubewahren ist.
    * @key 10009600/p77a/abs2/z1
    * @key 10009600/p77a/abs2/z2
    * @key 10009600/p77a/abs2/z3
    * @key 10009600/p77a/abs2/z4
    * @key 10009600/p77a/abs2/z5
    * @key 10009600/p77a/abs2/z6
    * @key 10009600/p77a/abs2/z7
    * @key 10009600/p77a/abs2/z8
    * @key 10009600/p77a/abs2/z9
    * @key 10009600/p77a/abs2/z10
    * @key 10009600/p77a/abs2/z11
    * @key 10009600/p77a/abs2/z12
    * @key 10009600/p77a/abs2/z13
    * @key 10009600/p77a/abs2/z14
    * @key 10009600/p77a/abs2/s1/satz2 -/
def protokollJahre : Pruefung → Nat
  | .abschliessend | .abschliessendExtern => 60
  | .andere => 3

/-- Letzter Tag der Aufbewahrung, wenn `n` Jahre ab dem Jahr `jahr` laufen: früheste Lesart (das Jahr zählt mit) und späteste (es zählt nicht mit). -/
def abJahr (n jahr : Nat) : Datum × Datum := (⟨jahr + n - 1, 12, 31⟩, ⟨jahr + n, 12, 31⟩)

/-- § 77 Abs 4, § 77a Abs 2 und 3: Der letzte Tag der Aufbewahrung, früheste und späteste Lesart. `none`: Ein Ende steht noch nicht fest.
    * @key 10009600/p77/abs4
    * @key 10009600/p77a/abs2/s1/satz3
    * @key 10009600/p77a/abs3/s1/satz1
    * @key 10009600/p77a/abs3/s1/satz2 -/
def aufbewahrenBis : Unterlage → Option (Datum × Datum)
  | .klassenbuch e => some (e.plusJahre 3, e.plusJahre 3)
  | .protokoll p j => some (abJahr (protokollJahre p) j)
  | .beilage j | .sitzung j => some (abJahr 3 j)
  | .dauerbeschluss e => e.map fun d => (d.plusJahre 3, d.plusJahre 3)

/-- § 77 Abs 4 und 6: Muss die Schule die Unterlage am Tag `heute` noch haben? Bei `nein` muss sie sie vernichten oder löschen.
    * @key 10009600/p77/abs6 -/
def nochAufzubewahren (u : Unterlage) (heute : Datum) : Wertung :=
  match aufbewahrenBis u with
  | none => .ja
  | some (frueh, spaet) => if Datum.le heute frueh then .ja else if Datum.lt spaet heute then .nein else .offen

/-! ### Sätze -/

/-- **Nur das eigene Kind:** Über andere Schüler darf niemand außerhalb des Personals etwas sehen, auch nicht im elektronischen Klassenbuch. -/
theorem nur_das_eigene_kind (e : Bool) (p : Person) : zugriffErlaubt e p .fremde = true ↔ p = .personal := by
  cases p <;> cases e <;> decide

/-- **Zugriff:** Eltern und Schüler im elektronischen Klassenbuch auf eigene Daten und den Lehrstoff, im Klassenbuch aus Papier gar nicht. -/
theorem klassenbuch_zugriff :
    zugriffErlaubt true .eltern .eigene = true ∧ zugriffErlaubt true .schueler .ohnePerson = true ∧ zugriffErlaubt false .eltern .eigene = false ∧ zugriffErlaubt false .schueler .eigene = false ∧
    zugriffErlaubt true .andere .ohnePerson = false ∧ zugriffErlaubt false .personal .fremde = true := by decide

/-- **Matura 2027:** Das Protokoll bleibt sicher bis Ende 2086, die Klausurarbeit nur bis Ende 2029. Ob es auch das nächste Jahr noch da sein muss, ist offen. Dasselbe gilt für die Matura als Externist. -/
theorem maturaprotokoll_sechzig_jahre :
    nochAufzubewahren (.protokoll .abschliessend 2027) ⟨2086, 12, 31⟩ = .ja ∧ nochAufzubewahren (.protokoll .abschliessendExtern 2027) ⟨2087, 6, 1⟩ = .offen ∧
    nochAufzubewahren (.protokoll .abschliessend 2027) ⟨2088, 1, 1⟩ = .nein ∧ nochAufzubewahren (.beilage 2027) ⟨2029, 12, 31⟩ = .ja ∧ nochAufzubewahren (.beilage 2027) ⟨2030, 12, 31⟩ = .offen ∧
    nochAufzubewahren (.beilage 2027) ⟨2031, 1, 1⟩ = .nein := by decide +kernel

/-- **Drei Jahre:** Das Protokoll einer Wiederholungsprüfung vom September 2026 bleibt bis Ende 2028, vielleicht bis Ende 2029. Ein Klassenbuch, das am 5. September 2027 endet, ist bis 5. September 2030 da und danach zu löschen. -/
theorem protokolle_drei_jahre :
    nochAufzubewahren (.protokoll .andere 2026) ⟨2028, 12, 31⟩ = .ja ∧ nochAufzubewahren (.protokoll .andere 2026) ⟨2029, 1, 1⟩ = .offen ∧ nochAufzubewahren (.protokoll .andere 2026) ⟨2030, 1, 1⟩ = .nein ∧
    nochAufzubewahren (.sitzung 2026) ⟨2028, 12, 31⟩ = .ja ∧ nochAufzubewahren (.klassenbuch ⟨2027, 9, 5⟩) ⟨2030, 9, 5⟩ = .ja ∧ nochAufzubewahren (.klassenbuch ⟨2027, 9, 5⟩) ⟨2030, 9, 6⟩ = .nein := by decide +kernel

/-- **Die beiden Lesarten:** Bei Protokollen und Beilagen liegen sie ein Jahr auseinander, beim Klassenbuch und bei einem beendeten Beschluss steht der Tag fest. -/
theorem aufbewahrung_lesarten :
    aufbewahrenBis (.protokoll .andere 2026) = some (⟨2028, 12, 31⟩, ⟨2029, 12, 31⟩) ∧ aufbewahrenBis (.beilage 2026) = some (⟨2028, 12, 31⟩, ⟨2029, 12, 31⟩) ∧
    aufbewahrenBis (.klassenbuch ⟨2027, 9, 5⟩) = some (⟨2030, 9, 5⟩, ⟨2030, 9, 5⟩) ∧ aufbewahrenBis (.dauerbeschluss (some ⟨2027, 6, 30⟩)) = some (⟨2030, 6, 30⟩, ⟨2030, 6, 30⟩) := by decide +kernel

/-- **Ein Beschluss, der noch gilt,** muss nachlesbar bleiben, egal wie alt er ist. Endet er am 30. Juni 2027, bleibt das Protokoll bis 30. Juni 2030. -/
theorem beschluss_solange_er_gilt (heute : Datum) :
    nochAufzubewahren (.dauerbeschluss none) heute = .ja ∧ nochAufzubewahren (.dauerbeschluss (some ⟨2027, 6, 30⟩)) ⟨2030, 6, 30⟩ = .ja ∧
    nochAufzubewahren (.dauerbeschluss (some ⟨2027, 6, 30⟩)) ⟨2030, 7, 1⟩ = .nein := ⟨rfl, by decide +kernel, by decide +kernel⟩

end AustrianLawLean.SchUG.Aufzeichnungen
