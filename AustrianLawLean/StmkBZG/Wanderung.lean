import AustrianLawLean.Grundlagen.Bienenfrist

/-!
# Steiermärkisches Bienenzuchtgesetz (StmkBZG): Wanderung, Meldung, Untersagung, Trachtschutz (§ 11, § 14 bis § 16, § 19)

Fassung: RIS, Landesrecht Steiermark, Fassung vom 25. Dezember 2026, CC BY 4.0. Steiermärkisches Bienenzuchtgesetz
(Gesetzesnummer `20000846`, LGBl. Nr. 18/1998). Dokumentnummern: § 11 `LST40012018`, § 14 `LST40012021`, § 15
`LST40012022`, § 16 `LST40012023`, § 19 `LST40012026`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 14 Abs 3:** „Die Gemeinde hat die Zuwanderung zu untersagen, wenn a) die nach Abs. 2 vorgeschriebene Bescheinigung der
  Seuchenfreiheit nicht vorliegt oder den angeführten Bedingungen nicht entspricht, b) seit Ausstellung der Bescheinigung über
  die Seuchenfreiheit anzeigepflichtige Bienenseuchen im Herkunftsbestande oder in einem Umkreis von 3 km von diesem
  festgestellt worden sind, c) der Grundbesitzer der Aufstellung nicht zustimmt, d) die gemäß § 15 geforderte
  Haftpflichtversicherung vom Wanderimker nicht abgeschlossen wurde.“
* **§ 16 Abs 3:** „Die Zuwanderung zu Trachtgelegenheiten, die als solche durch den Anbau oder die Anpflanzung honigender
  Gewächse im Ausmaß von mindestens 1 ha bewußt geschaffen wurden, ist im Umkreis von 3 km nur mit Zustimmung der über sie
  Verfügungsberechtigten gestattet.“
* **§ 16 Abs 4:** „Die Bestimmungen des Abs. 3 gelten nicht in Waldtrachtgebieten während der direkten Waldtracht, in
  Buchweizen-, Raps-, Rübsen- und Obsttrachtgebieten während der Blüte.“
* **§ 19 Abs 1 Satz 1:** „Wanderimker, welche unter Umgehung der Bestimmungen dieses Gesetzes Bienenstände aufgestellt haben,
  sind, unbeschadet ihrer allfälligen Bestrafung gemäß § 24, auf Antrag eines Ortsimkers oder des örtlichen
  Bienenzuchtvereines sogleich von der Gemeinde aufzufordern, den Stand binnen einer Woche nach Zustellung der Aufforderung zu
  entfernen.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Bienenwanderung‘ und ‚Wanderbienenstand‘, dazu die Norm ‚Stmk
BienenzuchtG‘ beim Vwgh): zu §§ 14 bis 16 und 19 nichts gefunden. Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘:
die Treffer zum Stmk. Bienenzuchtgesetz betreffen §§ 22 und 24 (siehe `StmkBZG/Strafen.lean`).

**Annahmen (Lesarten):** (1) Ob die Bescheinigung nach Abs 2 den Bedingungen entspricht und ob eine Seuche seit ihrer
Ausstellung festgestellt wurde, sind Tatsachen; die 3 km messen vom Herkunftsbestand. (2) ‚Mindestens 1 ha‘ ist inklusive; ‚im
Umkreis von 3 km‘ ebenso. (3) Die Ausnahme des Abs 4 ist eine Tatsache (`ausnahmeAbs4`). (4) Die Frist von einer Woche ist
eine Höchstfrist; ob sie auf einem freien Tag rückt, ist offen.

## Geltungsbeginn

§§ 11 und 14 gelten in der geltenden Fassung seit 30. Jänner 2010, §§ 15, 16 und 19 seit 17. März 1998. Die frühere Fassung des
§ 14 verlangte eine staatliche Untersuchungsanstalt und den Nachweis bei der Meldung: Für Meldungen davor ist das Ergebnis `none`.
Rechnungen ohne Tag als Eingabe beschreiben die Fassung vom 25. Dezember 2026. Fristrechnungen antworten erst für Tage ab 2000 (`Grundlagen.Bienenfrist`),
auch wenn die Bestimmung länger gilt.

## Nicht modelliert

§ 12 (Abstände, in `StmkBZG.Bienenstand`), § 13 Abs 1 (Zustimmung als Eingabe), § 14 Abs 2 Satz 2 (Untersuchung der
Winter-Fallbienen im Frühjahr und Mitführen des Nachweises), § 17 (Aufsicht), § 18 (Honigverkauf), § 19 Abs 2.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 11, 14, 15, 16, 19 Stmk. Bienenzuchtgesetz | `stmk_untersagung_gruende`, `stmk_trachtschutz_grenzen`

namespace AustrianLawLean.StmkBZG.Wanderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Bienenfrist
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn des § 14 in der geltenden Fassung. -/
def geltungsbeginn : Datum := ⟨2010, 1, 30⟩

/-- Die Gründe des § 14 Abs 3. -/
inductive Grund where
  | bescheinigung
  | seuche
  | zustimmung
  | versicherung
  deriving DecidableEq, Repr

/-- Die Meldung und die festgestellten Tatsachen. `seucheMeter`: Entfernung eines seit Ausstellung der Bescheinigung
festgestellten Seuchenherdes vom Herkunftsbestand (0: im Bestand selbst), `none`: keiner. -/
structure Meldung where
  tag : Datum
  bescheinigungTaugt : Bool
  seucheMeter : Option Nat
  zustimmung : Bool
  versichert : Bool

/-- § 14 Abs 3: die Gründe, bei denen die Gemeinde untersagen muss. -/
def gruende (m : Meldung) : List Grund :=
  (if m.bescheinigungTaugt then [] else [.bescheinigung])
    ++ (match m.seucheMeter with
        | some d => if d ≤ 3000 then [.seuche] else []
        | none => [])
    ++ (if m.zustimmung then [] else [.zustimmung])
    ++ (if m.versichert then [] else [.versicherung])

/-- § 14 Abs 3: Ist die Zuwanderung zu untersagen? `none` vor dem 30. Jänner 2010. -/
def untersagen (m : Meldung) : Option Bool :=
  if le geltungsbeginn m.tag then some (!(gruende m).isEmpty) else none

/-- § 16 Abs 3 und 4: Braucht die Zuwanderung die Zustimmung der über die Trachtfläche Verfügungsberechtigten?
`flaecheQm`: Fläche der bewusst geschaffenen Tracht, `meter`: Entfernung des Wanderstandes von ihr. -/
def trachtschutzZustimmungNoetig (bewusstGeschaffen : Bool) (flaecheQm meter : Nat) (ausnahmeAbs4 : Bool) : Bool :=
  bewusstGeschaffen && decide (10000 ≤ flaecheQm) && decide (meter ≤ 3000) && !ausnahmeAbs4

/-- § 19 Abs 1: Ist die Entfernung am Tag `entfernt` innerhalb einer Woche nach Zustellung der Aufforderung? -/
def entfernungRechtzeitig (zustellung entfernt : Datum) : Option Wertung :=
  if le ⟨1998, 3, 17⟩ zustellung then bisW (plusTage zustellung 7) entfernt else none

/-- Musterfall: Meldung am 3. Mai 2027, alles vorhanden, keine Seuche. -/
def musterMeldung : Meldung := ⟨⟨2027, 5, 3⟩, true, none, true, true⟩

/-- § 14 Abs 3: Jeder der vier Gründe genügt; eine Seuche zählt bis 3 km. -/
theorem stmk_untersagung_gruende :
    untersagen musterMeldung = some false ∧
    gruende { musterMeldung with bescheinigungTaugt := false } = [.bescheinigung] ∧
    gruende { musterMeldung with seucheMeter := some 3000 } = [.seuche] ∧
    gruende { musterMeldung with seucheMeter := some 3001 } = [] ∧
    gruende { musterMeldung with zustimmung := false, versichert := false } = [.zustimmung, .versicherung] ∧
    untersagen { musterMeldung with tag := ⟨2010, 1, 29⟩ } = none := by decide +kernel

/-- § 16 Abs 3 und 4: Ein Hektar und drei Kilometer sind die Grenzen; die Ausnahme hebt alles auf. -/
theorem stmk_trachtschutz_grenzen :
    trachtschutzZustimmungNoetig true 10000 3000 false = true ∧ trachtschutzZustimmungNoetig true 9999 3000 false = false ∧
    trachtschutzZustimmungNoetig true 10000 3001 false = false ∧ trachtschutzZustimmungNoetig false 50000 100 false = false ∧
    trachtschutzZustimmungNoetig true 50000 100 true = false := by decide

/-- § 19 Abs 1: eine Woche ab Zustellung. -/
theorem stmk_entfernung_woche :
    entfernungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 9⟩ = some .ja ∧
    entfernungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 10⟩ = some .nein := by decide +kernel

end AustrianLawLean.StmkBZG.Wanderung
