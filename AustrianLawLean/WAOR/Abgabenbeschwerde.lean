import AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Abgaben: Wer über Beschwerden entscheidet (§ 5 WAOR)

**Befund** (`abgabenstrafe_geht_an_bfg`): In Wien geht die Beschwerde in einer städtischen Abgabensache und gegen eine Strafe wegen der Abgabe (etwa Parken ohne Parkschein) an das Bundesfinanzgericht, nicht an das Verwaltungsgericht Wien.

**Befund** (`verwaltungsabgabe_nicht_erfasst`): Verwaltungsabgaben der Wiener Landes- und Gemeindeverwaltung sind davon ausgenommen; für sie sagt § 5 nichts.

Fassung: RIS, Wiener Abgabenorganisationsrecht (Gesetzesnummer `20000129`, Land Wien): § 1 (`LWI40002470`), § 2 (`LWI40014884`), § 5 (`LWI40015641`, in Kraft seit 5. November 2022), gelesen am 26. Dezember 2026, CC BY 4.0. Frühere Fassungen des § 5 sind nicht gelesen.

Zitate:
* § 1 WAOR (Auszug): „Die Bestimmungen dieses Gesetzes gelten in Angelegenheiten a) der nicht bundesrechtlich geregelten öffentlichen Abgaben (mit Ausnahme der im Wiener Landesgesetz über die Festsetzung des Ausmaßes von Verwaltungsabgaben im Bereich des Landes und der Gemeinde Wien vorgesehenen Verwaltungsabgaben in den Angelegenheiten der Wiener Landes- und Gemeindeverwaltung) der Stadt Wien, b) der Grundsteuer, der Lohnsummensteuer und der Kommunalsteuer, soweit nicht bundesgesetzliche Vorschriften anzuwenden sind, soweit diese Abgaben von Organen der Stadt Wien verwaltet werden und nicht Abgabenbehörden des Bundes einzuschreiten haben.“
* § 2 Abs 1 WAOR: „Abgaben im Sinn dieses Gesetzes sind, wenn nicht anderes angeordnet ist, neben den im § 1 bezeichneten Abgaben auch die Nebenansprüche zu diesen Abgaben.“
* § 5 WAOR: „Über Beschwerden in Angelegenheiten der in den §§ 1 und 2 genannten Landes- und Gemeindeabgaben und der abgabenrechtlichen Verwaltungsübertretungen zu diesen Abgaben entscheidet das Bundesfinanzgericht. In Angelegenheiten der in §§ 1 und 2 genannten Landes- und Gemeindeabgaben findet ein Instanzenzug nicht statt.“

Die Grundlage im Verfassungsrecht ist Art 131 Abs 5 B-VG (`NOR40260257`): „Durch Landesgesetz kann in Rechtssachen in den Angelegenheiten des selbständigen Wirkungsbereiches der Länder eine Zuständigkeit der Verwaltungsgerichte des Bundes vorgesehen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach der Norm § 5 WAOR: VfGH zwei Rechtssätze, VwGH, Justiz und Landesverwaltungsgerichte keiner.

* **VfGH G 139/2014** (ECLI:AT:VFGH:2015:G139.2014, VfSlg 19.945, 27. Februar 2015): Das Land durfte dem Bundesfinanzgericht auch die Strafen zur Parkometerabgabe übertragen (Art 131 Abs 5 B-VG). Der Antrag des Bundesfinanzgerichts, § 5 insoweit aufzuheben, wurde abgewiesen.
* **VfGH G 182/2017 ua** (ECLI:AT:VFGH:2017:G182.2017, VfSlg 20.212, 27. November 2017): Das Bundesfinanzgericht hatte für diese Strafen 24 statt 15 Monate Zeit (§ 24 Abs 1 BFGG). Diese längere Frist war gleichheitswidrig und wurde aufgehoben. An der Zuständigkeit änderte das nichts.

## Nicht modelliert

Die Frist der Beschwerde, das Verfahren vor dem Bundesfinanzgericht und die Übergangsregeln früherer Fassungen.

* @nicht-modelliert p2/abs2: Begriff der Abgabenvorschriften, keine Rechtsfolge für die Zuständigkeit.
* @nicht-modelliert p2/abs3: Inkrafttreten von Wertanpassungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 WAOR: Beschwerden in Wiener Abgabensachen und Abgabenstrafen an das Bundesfinanzgericht | `abgabenstrafe_geht_an_bfg`, `verwaltungsabgabe_nicht_erfasst`

namespace AustrianLawLean.WAOR.Abgabenbeschwerde

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz (Gericht)

/-- Die Abgabe, soweit § 1 WAOR nach ihr fragt. -/
inductive Abgabe where
  /-- Lit a: öffentliche Abgabe der Stadt Wien; `bundesrechtlichGeregelt` oder `verwaltungsabgabe` (Landes- und Gemeindeverwaltung) schließen sie aus. -/
  | staedtisch (bundesrechtlichGeregelt verwaltungsabgabe : Bool)
  /-- Lit b: Grundsteuer, Lohnsummensteuer oder Kommunalsteuer. -/
  | grundLohnKommunal (bundesgesetzAnzuwenden vonStadtVerwaltet bundesbehoerdenSchreitenEin : Bool)

/-- Gehört die Abgabe zu denen der §§ 1 und 2? Nebenansprüche zählen mit (§ 2 Abs 1).
    @key 20000129/p1
    @key 20000129/p2/abs1 -/
def erfasst : Abgabe → Bool
  | .staedtisch bundesrechtlich verwaltungsabgabe => !bundesrechtlich && !verwaltungsabgabe
  | .grundLohnKommunal bundesgesetz stadt bund => !bundesgesetz && stadt && !bund

/-- Was beschwert: ein Bescheid über die Abgabe oder eine Strafe wegen einer abgabenrechtlichen Verwaltungsübertretung. -/
inductive Sache where
  | abgabenbescheid (a : Abgabe)
  | strafe (a : Abgabe) (abgabenrechtlicheUebertretung : Bool)

/-- § 5 Satz 1: das Bundesfinanzgericht. `none`: aus § 5 folgt nichts (andere Sache) oder der Tag liegt vor der gelesenen Fassung.
    @key 20000129/p5 -/
def beschwerdegericht (am : Datum) (s : Sache) : Option Gericht :=
  if Datum.lt am ⟨2022, 11, 5⟩ then none
  else match s with
    | .abgabenbescheid a => if erfasst a then some .bundesfinanzgericht else none
    | .strafe a u => if u && erfasst a then some .bundesfinanzgericht else none

/-- Parkometerabgabe (Parken ohne Parkschein) und der Bescheid darüber: Bundesfinanzgericht; eine Strafe, die keine abgabenrechtliche Übertretung ist, nicht nach § 5. -/
theorem abgabenstrafe_geht_an_bfg :
    beschwerdegericht ⟨2026, 12, 26⟩ (.strafe (.staedtisch false false) true) = some .bundesfinanzgericht ∧
    beschwerdegericht ⟨2026, 12, 26⟩ (.abgabenbescheid (.staedtisch false false)) = some .bundesfinanzgericht ∧
    beschwerdegericht ⟨2026, 12, 26⟩ (.abgabenbescheid (.grundLohnKommunal false true false)) = some .bundesfinanzgericht ∧
    beschwerdegericht ⟨2026, 12, 26⟩ (.strafe (.staedtisch false false) false) = none := by
  decide

/-- Verwaltungsabgaben, bundesrechtlich geregelte Abgaben, Abgaben, die nicht die Stadt verwaltet, und Zeiten vor der Fassung: `none`. -/
theorem verwaltungsabgabe_nicht_erfasst :
    beschwerdegericht ⟨2026, 12, 26⟩ (.abgabenbescheid (.staedtisch false true)) = none ∧
    beschwerdegericht ⟨2026, 12, 26⟩ (.abgabenbescheid (.staedtisch true false)) = none ∧
    beschwerdegericht ⟨2026, 12, 26⟩ (.abgabenbescheid (.grundLohnKommunal true true false)) = none ∧
    beschwerdegericht ⟨2026, 12, 26⟩ (.abgabenbescheid (.grundLohnKommunal false false false)) = none ∧
    beschwerdegericht ⟨2026, 12, 26⟩ (.abgabenbescheid (.grundLohnKommunal false true true)) = none ∧
    beschwerdegericht ⟨2022, 11, 4⟩ (.abgabenbescheid (.staedtisch false false)) = none ∧
    beschwerdegericht ⟨2022, 11, 5⟩ (.abgabenbescheid (.staedtisch false false)) = some .bundesfinanzgericht := by
  decide

end AustrianLawLean.WAOR.Abgabenbeschwerde
