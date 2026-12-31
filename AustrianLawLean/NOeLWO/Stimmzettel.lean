import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeLWO.Termine

/-!
# NÖ Landwirtschaftskammer-Wahlordnung 2018: Gültigkeit der Stimmzettel (§§ 58 bis 60 NÖ LWO 2018)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 31. Dezember 2026 (Gesamtfassung), CC BY 4.0.
NÖ Landwirtschaftskammer-Wahlordnung 2018 (Gesetzesnummer `20001219`): § 58 `LNO40037551`, § 59 `LNO40037552`, § 60 `LNO40037553`.
Alle drei Bestimmungen haben seit dem 24. Oktober 2019 je eine Fassung.

Zitate (wörtlich):
* **§ 58 Abs 2 Satz 1:** „Ein Stimmzettel ist gültig ausgefüllt, wenn aus ihm eindeutig zu erkennen ist, welche Parteiliste der Wähler oder die Wählerin wählen wollte.“
* **§ 59 Abs 2:** „Sonstige nicht amtliche Stimmzettel, die sich neben einem gültig ausgefüllten amtlichen Stimmzettel im Wahlkuvert befinden, beeinträchtigen die Gültigkeit des amtlichen Stimmzettels nicht.“
* **§ 60 Abs 1 Z 3:** „überhaupt keine Parteiliste angezeichnet wurde“
* **§ 60 Abs 2:** „Leere Wahlkuverts zählen für jede Landwirtschaftskammer als ungültige Stimmzettel. Enthält ein Wahlkuvert mehrere Stimmzettel für die gleiche Wahl, die auf verschiedene Parteien lauten, so zählen sie, wenn sich ihre Ungültigkeit nicht schon aus anderen Gründen ergibt, als ein ungültiger Stimmzettel. Enthält ein Wahlkuvert nur einen Stimmzettel, dann ist der fehlende Stimmzettel als ungültige Stimme zu werten.“

## Geltungsbeginn

Die §§ 57 bis 60 gelten seit dem 24. Oktober 2019; `stimme` gibt für einen Wahltag davor `none`. `gewaehlt` und `zaehlen` sind die
Regeln ohne Datum.

## Befunde

* **Verschiedene Parteien auf zwei Zetteln (`lwo_zwei_parteien_ungueltig`):** Im Beispiel ein ungültiger Stimmzettel, nicht zwei Stimmen.
* **Leerer Zettel neben dem gültigen (`lwo_leerer_zettel_schadet_nicht`):** Im Beispiel bleibt die Stimme gültig.
* **Die Stimme kommt von einem amtlichen Zettel (`lwo_hoechstens_eine_stimme`):** Eine gültig gezählte Liste stammt immer von einem amtlichen Zettel.

## Annahmen (Lesarten)

(1) Liegt neben einem gültigen Zettel ein amtlicher Zettel mit unklarem oder zerrissenem Zeichen, der keine andere Liste nennt, lässt
das Modell offen, ob sich daraus ein Zweifel über die gewählte Liste ergibt (§ 59 Abs 1 Z 2). Nennt er eine andere Liste, ist das Kuvert
ungültig (§ 60 Abs 2). (2) Ein Zettel für die andere Wahl wird hier
nicht mitgezählt: Die Funktion rechnet ein Kuvert für eine Wahl.

## Nicht modelliert

§ 57 (amtlicher Stimmzettel: Inhalt, Farbe, Größe, Reserven, Strafen für unbefugte Zettel) und § 58 Abs 1 (nur übergebene amtliche
Zettel; Eingabe `amtlich`), § 60 Abs 3 (Beilagen und Bemerkungen schaden nicht, wenn kein Ungültigkeitsgrund vorliegt: die Zettel
kommen ohne sie in die Eingabe), § 61 bis § 66 (Zählung, Niederschrift, Übermittlung).

@nicht-modelliert p58/abs1: Ausgabe der amtlichen Stimmzettel

@nicht-modelliert p60/abs3: Vermerke und Beilagen machen allein nicht ungültig; im Modell kein Ungültigkeitsgrund und daher ohne Eingabe

## Rechtsprechung

Im RIS (Website) gesucht am 31. Dezember 2026: Die Normsuche ‚LWKWO NÖ 2018‘ bei VfGH, VwGH und LVwG ergab keinen Treffer. Die Suche nach
Wörtern fand VfGH 23. 9. 2025, WI2/2025 (Wahlanfechtung mangels bestimmten Begehrens zurückgewiesen, keine Aussage zu den modellierten
Regeln) und LVwG NÖ 16. 1. 2015, LVwG-W-11/001-2015 (zur früheren Wahlordnung LGBl. 6050). WI-4/70 und WI-9/70 (1970) sind nicht gelesen.
Suchanfragen: `reviews/2026-12-31-noe-lwo-wahlrecht-wahlkarte.md`.
-/

-- Modultabelle: §§ 58 bis 60 NÖ LWO 2018: Gültigkeit der Stimmzettel im Wahlkuvert | `lwo_zwei_parteien_ungueltig`, `lwo_leerer_zettel_schadet_nicht`, `lwo_hoechstens_eine_stimme`

namespace AustrianLawLean.NOeLWO.Stimmzettel

open AustrianLawLean.Grundlagen AustrianLawLean.NOeLWO
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein Stimmzettel aus dem Kuvert. `markiert` sind die angezeichneten Listennummern. -/
structure Zettel where
  /-- Amtlicher Stimmzettel. -/
  amtlich : Bool
  /-- Durch Abreißen so beeinträchtigt, dass die Wahl nicht mehr erkennbar ist (§ 60 Abs 1 Z 2). -/
  unkenntlichZerrissen : Bool
  /-- Angezeichnete Listen (auch durch Unterstreichen oder Durchstreichen der übrigen, § 58 Abs 2), jede Liste höchstens einmal. -/
  markiert : List Nat
  /-- Die angezeichnete Liste hat nur eine Nummer, keine Parteibezeichnung (§ 60 Abs 1 Z 5). -/
  listeOhneBezeichnung : Bool
  /-- Aus dem Zeichen geht die gewählte Liste nicht unzweideutig hervor (§ 60 Abs 1 Z 6). -/
  zeichenUnklar : Bool

/-- Die gültig gewählte Liste eines Zettels (§§ 58 Abs 2, 60 Abs 1), sonst `none`.
    @key p58/abs2
    @key p60/abs1 -/
def gewaehlt (z : Zettel) : Option Nat :=
  if !z.amtlich ∨ z.unkenntlichZerrissen ∨ z.listeOhneBezeichnung ∨ z.zeichenUnklar then none
  else match z.markiert with
    | [l] => some l
    | _ => none

/-- Was ein Kuvert für eine Wahl zählt. -/
inductive Stimme where
  | gueltig (liste : Nat)
  | ungueltig
  /-- Der Text lässt offen, ob ein weiterer Zettel Zweifel am gewählten Zettel weckt. -/
  | offen
  deriving DecidableEq, Repr

/-- Zählung eines Kuverts für eine Wahl (§§ 59, 60 Abs 2): kein gültiger Zettel, ungültig. Sagen die amtlichen Zettel Verschiedenes,
    ungültig; ein nicht amtlicher Zettel daneben schadet nicht; leere amtliche Zettel schaden nicht; ein weiterer amtlicher Zettel
    mit unklarem oder zerrissenem Zeichen, der nichts Anderes nennt, lässt die Frage offen.
    @key p59/abs1
    @key p59/abs2
    @key p60/abs2 -/
def zaehlen (kuvert : List Zettel) : Stimme :=
  let amtliche := kuvert.filter (·.amtlich)
  match amtliche.filterMap gewaehlt with
  | [] => .ungueltig
  | l :: _ =>
    if amtliche.any (fun z => z.markiert.any (· ≠ l)) then .ungueltig
    else if amtliche.any (fun z => gewaehlt z == none && !z.markiert.isEmpty) then .offen
    else if amtliche.any (fun z => z.unkenntlichZerrissen || z.zeichenUnklar) then .offen
    else .gueltig l

/-- Die Zählung für eine Wahl am `wahltag`: vor dem Geltungsbeginn des Gesetzes `none`.
    @key p60/abs1 -/
def stimme (wahltag : Datum) (kuvert : List Zettel) : Option Stimme := abGeltungsbeginn wahltag (zaehlen kuvert)

/-- Ein gültig angekreuzter Zettel für die Liste `l`. -/
def musterZettel (l : Nat) : Zettel where
  amtlich := true
  unkenntlichZerrissen := false
  markiert := [l]
  listeOhneBezeichnung := false
  zeichenUnklar := false

/-- Ein leerer amtlicher Zettel. -/
def musterLeer : Zettel := { musterZettel 1 with markiert := [] }

/-- Ein gültiger Zettel zählt; ein leeres Kuvert und ein leerer Zettel allein zählen als ungültig. -/
theorem lwo_stimmzettel_grundfaelle :
    zaehlen [musterZettel 2] = .gueltig 2 ∧ zaehlen [] = .ungueltig ∧ zaehlen [musterLeer] = .ungueltig := by
  decide

/-- Zwei Zettel für verschiedene Listen sind ein ungültiger Stimmzettel, zwei für dieselbe ein gültiger. -/
theorem lwo_zwei_parteien_ungueltig :
    zaehlen [musterZettel 1, musterZettel 2] = .ungueltig ∧ zaehlen [musterZettel 1, musterZettel 1] = .gueltig 1 ∧
      zaehlen [{ musterZettel 1 with markiert := [1, 2] }] = .ungueltig ∧
      zaehlen [musterZettel 1, { musterZettel 1 with markiert := [1, 2] }] = .ungueltig := by
  decide

/-- Ein leerer amtlicher und ein nicht amtlicher Zettel neben dem gültigen schaden nicht. -/
theorem lwo_leerer_zettel_schadet_nicht :
    zaehlen [musterZettel 3, musterLeer] = .gueltig 3 ∧
      zaehlen [musterZettel 3, { musterZettel 4 with amtlich := false }] = .gueltig 3 ∧
      zaehlen [{ musterZettel 4 with amtlich := false }] = .ungueltig := by
  decide

/-- Zerrissen, ohne Parteibezeichnung oder unklar: allein ungültig; neben einem gültigen Zettel bleibt unklar oder zerrissen `offen`. -/
theorem lwo_ungueltigkeitsgruende :
    zaehlen [{ musterZettel 1 with unkenntlichZerrissen := true }] = .ungueltig ∧
      zaehlen [{ musterZettel 1 with listeOhneBezeichnung := true }] = .ungueltig ∧
      zaehlen [{ musterZettel 1 with zeichenUnklar := true }] = .ungueltig ∧
      zaehlen [musterZettel 1, { musterZettel 1 with zeichenUnklar := true }] = .offen ∧
      zaehlen [musterZettel 1, { musterZettel 1 with unkenntlichZerrissen := true, markiert := [] }] = .offen := by
  decide

/-- Vor dem 24. Oktober 2019 sagt das Modell nichts, danach zählt `zaehlen`. -/
theorem lwo_stimme_datum :
    stimme ⟨2019, 10, 23⟩ [musterZettel 2] = none ∧ stimme ⟨2019, 10, 24⟩ [musterZettel 2] = some (.gueltig 2) := by
  decide +kernel

/-- Ist die Stimme eines Kuverts gültig, so kommt ihre Liste von einem amtlichen Zettel. -/
theorem lwo_hoechstens_eine_stimme (k : List Zettel) (l : Nat) (h : zaehlen k = .gueltig l) :
    ∃ z ∈ k, z.amtlich = true ∧ gewaehlt z = some l := by
  unfold zaehlen at h
  simp only at h
  split at h
  · cases h
  · rename_i a rest heq
    split at h
    · cases h
    split at h
    · cases h
    split at h
    · cases h
    · injection h with hl
      subst hl
      have hm : a ∈ (k.filter (·.amtlich)).filterMap gewaehlt := by rw [heq]; exact List.mem_cons_self ..
      rw [List.mem_filterMap] at hm
      obtain ⟨z, hz, hg⟩ := hm
      rw [List.mem_filter] at hz
      exact ⟨z, hz.1, hz.2, hg⟩

/-- Anwendung des Satzes auf ein konkretes Kuvert. -/
example : ∃ z ∈ [musterZettel 2, musterLeer], z.amtlich = true ∧ gewaehlt z = some 2 :=
  lwo_hoechstens_eine_stimme _ 2 (by decide)

end AustrianLawLean.NOeLWO.Stimmzettel
