import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Bienenwirtschaftsgesetz 2019: Reinzuchtbelegstellen, Schutzgebiete und Erhaltungszuchtgebiete (§ 8, § 9a, § 14 Abs 5)

Fassung: RIS, Landesrecht Tirol, Fassung vom 25. Dezember 2026, CC BY 4.0. Tiroler Bienenwirtschaftsgesetz 2019
(Gesetzesnummer `20000801`, LGBl. Nr. 1/2020, zuletzt geändert durch LGBl. Nr. 79/2025). Dokumentnummern: § 8 `LTI40053554`,
§ 9a `LTI40053558`, § 14 `LTI40053557`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 8 Abs 2 lit. a:** „im Radius von neun Kilometern um die Belegstelle kein Bienenstand gehalten wird“
* **§ 8 Abs 3:** „Mit der Erklärung zur Reinzuchtbelegstelle ist ein Schutzgebiet von neun Kilometer Radius um die Belegstelle
  festgelegt. Im Schutzgebiet sind das Aufstellen und das Halten von Bienenständen, mit Ausnahme der zur Zucht verwendeten,
  verboten.“
* **§ 9a Abs 3 Satz 1:** „Die Landesregierung hat Verordnungen nach Abs. 1 periodisch im Abstand von höchstens zehn Jahren zu
  evaluieren.“
* **§ 14 Abs 5:** „gelten die Bestimmungen des § 9 nach einer Frist von zwei Jahren ab dem Inkrafttreten dieses Gesetzes“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Belegstelle‘ und ‚Bienenzucht‘; Vwgh, Lvwg, Justiz, Vfgh): zum TBWG 2019
nichts gefunden. Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘.
Die LVwG-Suche findet LVwG Tirol 9. 12. 2019, 2019/41/2276-4; sie betrifft § 3 Abs 1 des Tiroler Bienenzuchtgesetzes 1980, also altes Recht.

**Annahmen (Lesarten):** (1) Ein Stand genau am Radius liegt im Schutzgebiet. (2) Die Bestandsausnahme des § 8 Abs 3 letzter
Satz betrifft nach dem Wortlaut nur das Verbot des Haltens, nicht das Aufstellen; das Modell führt beides getrennt. (3) Ob der
Zuflug fremder Drohnen topographisch oder klimatisch ausgeschlossen ist, ist eine Wertung der Behörde. (4) Die Ausnahmebewilligung
des § 8 Abs 4 befreit vom Verbot nach Abs 3 zweiter Satz, also vom Aufstellen und vom Halten; sie gilt für den beantragten
Bienenstand.

## Geltungsbeginn

§ 8 gilt in der geltenden Fassung seit 22. November 2025 (LGBl. Nr. 79/2025); die Fassung davor (`LTI40043522`) ordnet das
Schutzgebiet von neun Kilometern ebenso an (nur die Voraussetzung der Erklärung ist ergänzt), darum rechnet die
Schutzgebietsregel ab 1. Februar 2020. § 9a gilt seit 22. November 2025; für frühere Tage ist das Ergebnis `none`. § 9 gilt für
die Belegstellen der Verordnung LGBl. Nr. 65/1981 ab dem 1. Februar 2022.

## Nicht modelliert

§ 8 Abs 1 (Voraussetzungen der Erklärung als solche) und Abs 5 (Betreiberwechsel), § 9 (Zuchtarbeit, Zugang, Verordnungen),
§ 9a Abs 1 und 4 und die Ausnahmen, die eine Verordnung nach § 9a Abs 1 festlegt (als Eingabe `ausnahme`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 8, 9a, 14 Tir. Bienenwirtschaftsgesetz 2019 | `tirol_schutzgebiet_neun_km`, `tirol_bestand_nur_halten`

namespace AustrianLawLean.TirBWG.Zucht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum

/-- Geltungsbeginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2020, 2, 1⟩

/-- Die Handlungen, die § 8 Abs 3 nennt. -/
inductive Handlung where
  | aufstellen
  | halten
  deriving DecidableEq, Repr

/-- Die Lage eines Bienenstandes zu einer Reinzuchtbelegstelle. `zuchtstand`: zur Zucht verwendet; `bestandBeiVerordnung`: stand
beim Inkrafttreten der Verordnung schon; `gesichertDurchGelaende`: die Voraussetzungen des § 8 Abs 2 lit. b liegen vor;
`ausnahmebewilligung`: nach § 8 Abs 4. -/
structure Lage where
  meter : Nat
  zuchtstand : Bool
  bestandBeiVerordnung : Bool
  gesichertDurchGelaende : Bool
  ausnahmebewilligung : Bool

/-- § 8 Abs 3: Ist die Handlung im Schutzgebiet verboten? `none` vor dem 1. Februar 2020. -/
def verboten (tag : Datum) (l : Lage) (h : Handlung) : Option Bool :=
  if le geltungsbeginn tag then
    some (decide (l.meter ≤ 9000) && !l.zuchtstand &&
      !l.ausnahmebewilligung && !(h == .halten && l.bestandBeiVerordnung && l.gesichertDurchGelaende))
  else none

/-- § 9a Abs 2: Im Erhaltungszuchtgebiet sind Stände und Wanderung mit anderen Rassen verboten, außer eine Verordnung nimmt aus.
`none` vor dem 22. November 2025. -/
def erhaltungVerboten (tag : Datum) (andereRasse ausnahme : Bool) : Option Bool :=
  if le ⟨2025, 11, 22⟩ tag then some (andereRasse && !ausnahme) else none

/-- § 9a Abs 3: Die nächste Evaluierung der Verordnung ist spätestens zehn Jahre nach der letzten. -/
def evaluierungBis (letzte : Datum) : Datum := plusJahre letzte 10

/-- § 14 Abs 5: Gilt § 9 für eine Belegstelle aus der Verordnung LGBl. Nr. 65/1981 am Tag `tag` schon? -/
def paragraf9GiltAltBelegstelle (tag : Datum) : Bool := le ⟨2022, 2, 1⟩ tag

/-- Musterfall: ein fremder Stand 1 km von der Belegstelle, ohne Ausnahme. -/
def musterLage : Lage := ⟨1000, false, false, false, false⟩

/-- § 8 Abs 3: neun Kilometer; Zuchtstände sind ausgenommen. -/
theorem tirol_schutzgebiet_neun_km :
    verboten ⟨2027, 1, 1⟩ { musterLage with meter := 9000 } .aufstellen = some true ∧
    verboten ⟨2027, 1, 1⟩ { musterLage with meter := 9001 } .halten = some false ∧
    verboten ⟨2027, 1, 1⟩ { musterLage with zuchtstand := true } .halten = some false ∧
    verboten ⟨2019, 1, 1⟩ musterLage .halten = none := by decide

/-- § 8 Abs 3 letzter Satz: Ein bei Erlassung bestehender Stand darf gehalten, aber nicht (neu) aufgestellt werden; die Lage
allein ohne Bestand hilft nicht. -/
theorem tirol_bestand_nur_halten :
    verboten ⟨2027, 1, 1⟩ { musterLage with bestandBeiVerordnung := true, gesichertDurchGelaende := true } .halten = some false ∧
    verboten ⟨2027, 1, 1⟩ { musterLage with bestandBeiVerordnung := true, gesichertDurchGelaende := true } .aufstellen = some true ∧
    verboten ⟨2027, 1, 1⟩ { musterLage with gesichertDurchGelaende := true } .halten = some true ∧
    verboten ⟨2027, 1, 1⟩ { musterLage with bestandBeiVerordnung := true } .halten = some true ∧
    verboten ⟨2027, 1, 1⟩ { musterLage with ausnahmebewilligung := true } .halten = some false ∧
    verboten ⟨2027, 1, 1⟩ { musterLage with ausnahmebewilligung := true } .aufstellen = some false := by decide

/-- § 9a Abs 2 und 3, § 14 Abs 5: andere Rassen verboten, zehn Jahre zwischen Evaluierungen, § 9 für alte Belegstellen ab
1. Februar 2022. -/
theorem tirol_erhaltungszucht :
    erhaltungVerboten ⟨2027, 1, 1⟩ true false = some true ∧ erhaltungVerboten ⟨2027, 1, 1⟩ true true = some false ∧
    erhaltungVerboten ⟨2027, 1, 1⟩ false false = some false ∧ erhaltungVerboten ⟨2025, 11, 21⟩ true false = none ∧
    evaluierungBis ⟨2027, 3, 1⟩ = ⟨2037, 3, 1⟩ ∧
    paragraf9GiltAltBelegstelle ⟨2022, 1, 31⟩ = false ∧ paragraf9GiltAltBelegstelle ⟨2022, 2, 1⟩ = true := by decide

end AustrianLawLean.TirBWG.Zucht
