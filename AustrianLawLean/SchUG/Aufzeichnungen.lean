import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Klassenbuch und Prüfungsprotokolle: Einsicht und Aufbewahrung (§§ 77, 77a SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 77 (`NOR40264634`), § 77a (`NOR40282003`), Übergang § 82 (`NOR40282004`) und § 82g (`NOR40282006`); alte Fassung des § 77 bis 31. August 2016 (`NOR40150928`).

* **Elektronisches Klassenbuch:** Eltern und Schüler dürfen Zugriff bekommen, aber nur auf Daten zum eigenen Kind oder zu sich selbst. Andere Personen außerhalb der Schule dürfen keinen bekommen.
* **Aufbewahrung:** Klassenbuch drei Jahre, Protokoll der Matura sechzig Jahre, Protokolle anderer Prüfungen drei Jahre, alle Beilagen drei Jahre.
* **Danach** muss die Schule die Unterlagen vernichten oder löschen. Klausurarbeiten der Matura aus der Zeit von September 2016 bis 2. Dezember 2026 darf sie vernichten, muss aber nicht (§ 82g Abs 2).
* **Ältere Unterlagen:** Die Jahre gelten erst für Protokolle und Aufzeichnungen ab 1. September 2016. Davor regelten es Verordnungen (§ 82g Abs 1).

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §77`, `§77a` und dieselben mit `SchUG 1986` beim VwGH, `SchulunterrichtsG` beim VfGH, `SchUG` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen): § 77 beim VwGH 1 Treffer, beim BVwG 4; § 77a beim BVwG 9; sonst keine. Gelesen sind die hier genannten.

* **VwGH 85/10/0149, 27. 1. 1986** (`ECLI:AT:VWGH:1986:1985100149.X02`): »Die Mitschrift des Beisitzers einer Wiederholungsprüfung ist kein Prüfungsprotokoll«. Das betraf die alte Fassung des § 77 (lit c).
* **BVwG W129 2328569-1, 22. 4. 2026** (`ECLI:AT:BVWG:2026:W129.2328569.1.00`): Fehlt im Protokoll die Beschreibung der Leistung, kann ein Mitglied der Kommission das nicht Tage später nachholen. Der Schüler war zu einer neuen kommissionellen Prüfung zuzulassen.
* **BVwG W128 2211065-1, 21. 12. 2018** (`ECLI:AT:BVWG:2018:W128.2211065.1.00`): Einen Schreibfehler im Maturazeugnis berichtigt die Schule, nicht die Behörde.

## Zweifel

* **Unterlagen vor dem 1. September 2016:** Das Ergebnis ist `offen`. Die alten Verordnungen sind nicht gelesen.
* **Drei und sechzig Jahre bei Protokollen (§ 77a Abs 2 und 3):** Sie laufen „ab dem Jahr“ der Prüfung oder Sitzung. Ob dieses Jahr mitzählt, sagt das Gesetz nicht. Im letzten Jahr dazwischen ist das Ergebnis `offen`.
* **Recht auf Einsicht:** § 77 sagt, wem die Schule Zugriff geben darf, nicht, wem sie ihn geben muss. Daneben kann man Auskunft über die eigenen Daten nach der Datenschutz-Grundverordnung verlangen, auch bei einem Klassenbuch aus Papier. Das ist nicht modelliert.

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
* @nicht-modelliert 10009600/p82: Inkrafttreten aller Novellen. Verwendet sind nur die Stichtage aus Abs 8 Z 3 (in `altesRecht`) und aus Abs 5w und 24 (in `SchUG.Entscheidungsfristen.giltSeit`).
* §§ 82b bis 83: sonstiges Inkrafttreten, Übergang und Vollziehung. § 82a rechnet `SchUG.Schuldauer`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 77, 77a SchUG: Zugriff auf das Klassenbuch, Aufbewahrung von Klassenbuch und Prüfungsprotokollen | `nur_das_eigene_kind`, `maturaprotokoll_sechzig_jahre`, `alte_protokolle_offen`, `protokolle_drei_jahre`, `beschluss_solange_er_gilt`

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

/-- § 77 Abs 3 Satz 1 bis 3: Darf die Schule dieser Person Zugriff geben? Auf ein Klassenbuch aus Papier hat nur das Personal Zugriff. Das Recht auf Auskunft über die eigenen Daten (Art 15 DSGVO) bleibt davon unberührt.
    * @key 10009600/p77/abs3/satz1
    * @key 10009600/p77/abs3/satz2
    * @key 10009600/p77/abs3/satz3 -/
def zugriffErlaubt (elektronisch : Bool) : Person → Daten → Bool
  | .personal, _ => true
  | .andere, _ => false
  | .schueler, d | .eltern, d => elektronisch && d != .fremde

/-! ### Aufbewahrung (§ 77 Abs 4 und 6, § 77a Abs 2 und 3, § 82 Abs 8 Z 3, § 82g) -/

/-- Die Prüfung, über die es ein Protokoll gibt. -/
inductive Pruefung where
  /-- Reife-, Diplom- oder Abschlussprüfung (§ 77a Abs 2 Z 12). -/
  | abschliessend
  /-- Externistenprüfung, die einer solchen Prüfung entspricht. -/
  | abschliessendExtern
  /-- Jede andere Externistenprüfung, etwa nach häuslichem Unterricht. -/
  | andereExtern
  /-- Jede andere, etwa eine Wiederholungs-, Semester- oder Aufnahmsprüfung. -/
  | andere
  deriving DecidableEq, Repr

/-- Was aufzubewahren ist. `tag`: Tag, an dem die Unterlage angefertigt wurde; bei Prüfungen ist es das Jahr der Prüfung. -/
inductive Unterlage where
  /-- Klassenbuch; `ende`: das Ende des letzten Schuljahres der Klasse an der Schule. -/
  | klassenbuch (tag ende : Datum)
  | protokoll (p : Pruefung) (tag : Datum)
  /-- Beilage zu einem Prüfungsprotokoll, etwa die schriftliche Arbeit. -/
  | beilage (p : Pruefung) (tag : Datum)
  /-- Protokoll einer Konferenz oder Sitzung. -/
  | sitzung (tag : Datum)
  /-- Protokoll über einen Beschluss, der in die Zukunft wirkt. `ende`: der Tag, an dem er zu wirken aufhört; `none`: Er gilt noch. -/
  | dauerbeschluss (tag : Datum) (ende : Option Datum)
  deriving DecidableEq, Repr

/-- Wann die Unterlage angefertigt wurde. -/
def Unterlage.angefertigt : Unterlage → Datum
  | .klassenbuch t _ | .protokoll _ t | .beilage _ t | .sitzung t | .dauerbeschluss t _ => t

/-- § 82 Abs 8 Z 3 und § 82g Abs 1: Die Jahre der §§ 77 und 77a gelten für Unterlagen ab 1. September 2016. Für ältere gilt die alte Fassung, die auf Verordnungen verweist.
    * @key 10009600/p82g/abs1 -/
def altesRecht (u : Unterlage) : Bool := Datum.lt u.angefertigt ⟨2016, 9, 1⟩

/-- § 82g Abs 2: Beilage zu einer Matura, Abschluss- oder Externistenprüfung, angefertigt vor der Kundmachung von BGBl. I Nr. 105/2026 am 2. Dezember 2026. Nach den drei Jahren darf die Schule sie vernichten, muss aber nicht.
    * @key 10009600/p82g/abs2 -/
def uebergangsbeilage : Unterlage → Bool
  | .beilage p t => p != .andere && Datum.le ⟨2016, 9, 1⟩ t && Datum.le t ⟨2026, 12, 2⟩
  | _ => false

/-- § 77a Abs 2: Wie viele Jahre das Protokoll aufzubewahren ist, wenn es ab 1. September 2016 angefertigt wurde.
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
  | .andereExtern | .andere => 3

/-- Letzter Tag der Aufbewahrung, wenn `n` Jahre ab dem Jahr `jahr` laufen: früheste Lesart (das Jahr zählt mit) und späteste (es zählt nicht mit). -/
def abJahr (n jahr : Nat) : Datum × Datum := (⟨jahr + n - 1, 12, 31⟩, ⟨jahr + n, 12, 31⟩)

/-- § 77 Abs 4, § 77a Abs 2 und 3: Der letzte Tag der Aufbewahrung, früheste und späteste Lesart, für Unterlagen ab 1. September 2016. `none`: Ein Ende steht noch nicht fest, oder es gilt altes Recht.
    * @key 10009600/p77/abs4
    * @key 10009600/p77a/abs2/s1/satz3
    * @key 10009600/p77a/abs3/s1/satz1
    * @key 10009600/p77a/abs3/s1/satz2 -/
def aufbewahrenBis (u : Unterlage) : Option (Datum × Datum) :=
  if altesRecht u then none else match u with
    | .klassenbuch _ e => some (e.plusJahre 3, e.plusJahre 3)
    | .protokoll p t => some (abJahr (protokollJahre p) t.jahr)
    | .beilage _ t | .sitzung t => some (abJahr 3 t.jahr)
    | .dauerbeschluss _ e => e.map fun d => (d.plusJahre 3, d.plusJahre 3)

/-- § 77 Abs 4, § 77a: Muss die Schule die Unterlage am Tag `heute` noch haben? Bei Unterlagen vor dem 1. September 2016 `offen`. -/
def nochAufzubewahren (u : Unterlage) (heute : Datum) : Wertung :=
  if altesRecht u then .offen else match aufbewahrenBis u with
    | none => .ja
    | some (frueh, spaet) => if Datum.le heute frueh then .ja else if Datum.lt spaet heute then .nein else .offen

/-- § 77 Abs 6: Muss die Schule die Unterlage am Tag `heute` vernichten oder löschen? Beilagen der Übergangszeit darf sie nach § 82g Abs 2 vernichten, sie muss es nicht.
    * @key 10009600/p77/abs6 -/
def zuVernichten (u : Unterlage) (heute : Datum) : Wertung :=
  if uebergangsbeilage u then .nein else (nochAufzubewahren u heute).nicht

/-! ### Sätze -/

/-- **Nur das eigene Kind:** Über andere Schüler darf niemand außerhalb des Personals etwas sehen, auch nicht im elektronischen Klassenbuch. -/
theorem nur_das_eigene_kind (e : Bool) (p : Person) : zugriffErlaubt e p .fremde = true ↔ p = .personal := by
  cases p <;> cases e <;> decide

/-- **Zugriff:** Eltern und Schüler im elektronischen Klassenbuch auf eigene Daten und den Lehrstoff, im Klassenbuch aus Papier gar nicht. -/
theorem klassenbuch_zugriff :
    zugriffErlaubt true .eltern .eigene = true ∧ zugriffErlaubt true .schueler .ohnePerson = true ∧ zugriffErlaubt false .eltern .eigene = false ∧ zugriffErlaubt false .schueler .eigene = false ∧
    zugriffErlaubt true .andere .ohnePerson = false ∧ zugriffErlaubt false .personal .fremde = true := by decide

/-- **Matura 2027:** Das Protokoll bleibt sicher bis Ende 2086, die Klausurarbeit nur bis Ende 2029. Ob es auch das nächste Jahr noch da sein muss, ist offen. Dasselbe gilt für die Matura als Externist. Danach ist zu löschen. -/
theorem maturaprotokoll_sechzig_jahre :
    nochAufzubewahren (.protokoll .abschliessend ⟨2027, 6, 1⟩) ⟨2086, 12, 31⟩ = .ja ∧ nochAufzubewahren (.protokoll .abschliessendExtern ⟨2027, 6, 1⟩) ⟨2087, 6, 1⟩ = .offen ∧
    nochAufzubewahren (.protokoll .abschliessend ⟨2027, 6, 1⟩) ⟨2088, 1, 1⟩ = .nein ∧ zuVernichten (.protokoll .abschliessend ⟨2027, 6, 1⟩) ⟨2088, 1, 1⟩ = .ja ∧
    nochAufzubewahren (.beilage .abschliessend ⟨2027, 6, 1⟩) ⟨2029, 12, 31⟩ = .ja ∧ nochAufzubewahren (.beilage .abschliessend ⟨2027, 6, 1⟩) ⟨2030, 12, 31⟩ = .offen ∧
    zuVernichten (.beilage .abschliessend ⟨2027, 6, 1⟩) ⟨2031, 1, 1⟩ = .ja := by decide +kernel

/-- **Matura vor September 2016:** Die sechzig Jahre gelten nicht. Was damals galt, ist offen. Für eine Prüfung am 1. September 2016 gelten sie schon. -/
theorem alte_protokolle_offen :
    nochAufzubewahren (.protokoll .abschliessend ⟨2016, 8, 31⟩) ⟨2027, 1, 1⟩ = .offen ∧ zuVernichten (.protokoll .abschliessend ⟨2016, 8, 31⟩) ⟨2027, 1, 1⟩ = .offen ∧ aufbewahrenBis (.protokoll .abschliessend ⟨2016, 8, 31⟩) = none ∧
    nochAufzubewahren (.protokoll .abschliessend ⟨2016, 9, 1⟩) ⟨2075, 12, 31⟩ = .ja ∧ nochAufzubewahren (.sitzung ⟨2010, 3, 1⟩) ⟨2027, 1, 1⟩ = .offen ∧
    nochAufzubewahren (.klassenbuch ⟨2015, 9, 7⟩ ⟨2017, 9, 3⟩) ⟨2027, 1, 1⟩ = .offen ∧ nochAufzubewahren (.dauerbeschluss ⟨2012, 3, 1⟩ none) ⟨2027, 1, 1⟩ = .offen := by decide +kernel

/-- **Klausurarbeiten von September 2016 bis 2. Dezember 2026:** Nach drei Jahren darf die Schule sie vernichten, muss aber nicht. Ab 3. Dezember 2026 muss sie es. Bei anderen Prüfungen musste sie es schon vorher. -/
theorem klausuren_der_uebergangszeit :
    nochAufzubewahren (.beilage .abschliessend ⟨2020, 6, 1⟩) ⟨2022, 12, 31⟩ = .ja ∧ nochAufzubewahren (.beilage .abschliessend ⟨2020, 6, 1⟩) ⟨2027, 1, 1⟩ = .nein ∧ zuVernichten (.beilage .abschliessend ⟨2020, 6, 1⟩) ⟨2027, 1, 1⟩ = .nein ∧
    zuVernichten (.beilage .andereExtern ⟨2026, 12, 2⟩) ⟨2030, 1, 1⟩ = .nein ∧ zuVernichten (.beilage .abschliessendExtern ⟨2026, 12, 3⟩) ⟨2030, 1, 1⟩ = .ja ∧ zuVernichten (.beilage .andere ⟨2020, 6, 1⟩) ⟨2027, 1, 1⟩ = .ja ∧
    zuVernichten (.beilage .abschliessend ⟨2016, 9, 1⟩) ⟨2027, 1, 1⟩ = .nein ∧ zuVernichten (.beilage .abschliessend ⟨2016, 8, 31⟩) ⟨2027, 1, 1⟩ = .offen := by decide +kernel

/-- **Drei Jahre:** Das Protokoll einer Wiederholungsprüfung vom September 2026 bleibt bis Ende 2028, vielleicht bis Ende 2029. Ein Klassenbuch, das am 5. September 2027 endet, ist bis 5. September 2030 da und danach zu löschen. -/
theorem protokolle_drei_jahre :
    nochAufzubewahren (.protokoll .andere ⟨2026, 9, 7⟩) ⟨2028, 12, 31⟩ = .ja ∧ nochAufzubewahren (.protokoll .andere ⟨2026, 9, 7⟩) ⟨2029, 1, 1⟩ = .offen ∧ nochAufzubewahren (.protokoll .andere ⟨2026, 9, 7⟩) ⟨2030, 1, 1⟩ = .nein ∧
    nochAufzubewahren (.protokoll .andereExtern ⟨2027, 6, 1⟩) ⟨2031, 1, 1⟩ = .nein ∧ nochAufzubewahren (.sitzung ⟨2026, 9, 7⟩) ⟨2028, 12, 31⟩ = .ja ∧ zuVernichten (.sitzung ⟨2026, 9, 7⟩) ⟨2028, 12, 31⟩ = .nein ∧
    nochAufzubewahren (.klassenbuch ⟨2026, 9, 7⟩ ⟨2027, 9, 5⟩) ⟨2030, 9, 5⟩ = .ja ∧ nochAufzubewahren (.klassenbuch ⟨2026, 9, 7⟩ ⟨2027, 9, 5⟩) ⟨2030, 9, 6⟩ = .nein := by decide +kernel

/-- **Die beiden Lesarten:** Bei Protokollen und Beilagen liegen sie ein Jahr auseinander, beim Klassenbuch und bei einem beendeten Beschluss steht der Tag fest. -/
theorem aufbewahrung_lesarten :
    aufbewahrenBis (.protokoll .andere ⟨2026, 9, 7⟩) = some (⟨2028, 12, 31⟩, ⟨2029, 12, 31⟩) ∧ aufbewahrenBis (.beilage .andere ⟨2026, 9, 7⟩) = some (⟨2028, 12, 31⟩, ⟨2029, 12, 31⟩) ∧
    aufbewahrenBis (.klassenbuch ⟨2026, 9, 7⟩ ⟨2027, 9, 5⟩) = some (⟨2030, 9, 5⟩, ⟨2030, 9, 5⟩) ∧ aufbewahrenBis (.dauerbeschluss ⟨2026, 10, 1⟩ (some ⟨2027, 6, 30⟩)) = some (⟨2030, 6, 30⟩, ⟨2030, 6, 30⟩) := by decide +kernel

/-- **Ein Beschluss ab September 2016, der noch gilt,** muss nachlesbar bleiben, egal wie alt er ist. Endet er am 30. Juni 2027, bleibt das Protokoll bis 30. Juni 2030. -/
theorem beschluss_solange_er_gilt (heute : Datum) :
    nochAufzubewahren (.dauerbeschluss ⟨2017, 3, 1⟩ none) heute = .ja ∧ nochAufzubewahren (.dauerbeschluss ⟨2017, 3, 1⟩ (some ⟨2027, 6, 30⟩)) ⟨2030, 6, 30⟩ = .ja ∧
    nochAufzubewahren (.dauerbeschluss ⟨2017, 3, 1⟩ (some ⟨2027, 6, 30⟩)) ⟨2030, 7, 1⟩ = .nein := ⟨rfl, by decide +kernel, by decide +kernel⟩

end AustrianLawLean.SchUG.Aufzeichnungen
