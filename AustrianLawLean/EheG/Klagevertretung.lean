import AustrianLawLean.EheG.Geltung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EPG.Aufloesung

/-!
# Wer kann klagen? Entscheidungsfähigkeit und gesetzlicher Vertreter (§§ 29, 39a, 47 EheG)

Nichtigerklärung (§ 29), Aufhebung (§ 39a) und Scheidung (§ 47) kann ein Ehegatte nur selbst begehren, wenn er entscheidungsfähig
ist. Die drei Paragraphen lauten gleich; dafür steht **eine** Funktion.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 29 (`NOR40192562`), § 39a
(`NOR40192574`), § 47 (`NOR40192575`).

Zitate:
* **§ 29 Abs 1 EheG:** „Die Nichtigerklärung kann ein Ehegatte nur selbst begehren, wenn er dafür entscheidungsfähig ist.“
* **§ 39a Abs 1 EheG:** „Die Aufhebung der Ehe kann ein Ehegatte nur selbst begehren, wenn er dafür entscheidungsfähig ist.“
* **§ 47 Abs 1 EheG:** „Die Scheidung kann ein Ehegatte nur selbst begehren, wenn er dafür entscheidungsfähig ist.“
* **§§ 29, 39a, 47 jeweils Abs 2:** „Fehlt ihm diese Fähigkeit, so kann ihn ein gesetzlicher Vertreter dabei nur vertreten, wenn die
  Vertretungshandlung zur Wahrung seines Wohles erforderlich ist. Gibt der Ehegatte aber zu erkennen, dass er die vom gesetzlichen
  Vertreter geplante Vertretungshandlung ablehnt, so hat diese zu unterbleiben, es sei denn, sein Wohl wäre sonst erheblich
  gefährdet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 29 und § 39a je 0 Treffer; § 47: 47 Treffer, 30 gelesen. Die gelesenen betreffen den
früheren § 47 (Scheidung wegen Ehebruchs, 1999 aufgehoben), nicht die Vertretung: RS0056431, RS0110171, RS0056386, RS0056390, RS0056443, RS0056445, RS0056476, RS0046632, RS0056403, RS0014218, RS0046995, RS0056429, RS0056436, RS0043445, RS0056453: nicht einschlägig. Die übrigen 17 Treffer
sind nicht gelesen.

## Spannungen

Keine zwischen Wortlaut und Rechtsprechung gefunden (nur die oben genannten Treffer gelesen).

## Annahmen

* Die Fassung des 2. ErwSchG gilt für Verfahren, deren verfahrenseinleitender Schriftsatz nach dem 30. Juni 2018 eingebracht
  wurde (§ 131 Abs 1 Z 2); für frühere Verfahren ist das Ergebnis hier `offen`.
* „Zur Wahrung seines Wohles erforderlich“ und „erheblich gefährdet“ sind Wertungen (Eingaben).

## Nicht modelliert

* Gerichtliche Genehmigung der Klage des Vertreters (ABGB, AußStrG).
* Wer der gesetzliche Vertreter ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 39a, 47 EheG (selbst oder durch den Vertreter) | `ehegVertretungWieEPG`, `ehegAblehnungSperrtDenVertreter`

namespace AustrianLawLean.EheG.Klagevertretung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open scoped AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.EheG.Geltung (verfahren2018)
open AustrianLawLean.EPG.Aufloesung (Begehren)

/-- Wer die Klage erheben kann. -/
inductive Wer where
  /-- Nur der Ehegatte selbst. -/
  | selbst
  /-- Der gesetzliche Vertreter. -/
  | vertreter
  /-- Derzeit niemand für diesen Ehegatten. -/
  | niemand
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 29, 39a, 47. `entscheidungsfaehig`: der Ehegatte ist es; `erforderlich`: die Vertretungshandlung ist zur Wahrung seines
    Wohles erforderlich; `lehntAb`: er gibt zu erkennen, dass er sie ablehnt; `erheblichGefaehrdet`: sein Wohl wäre sonst
    erheblich gefährdet. `schriftsatz`: Tag des verfahrenseinleitenden Schriftsatzes.
    * @key 10001871/p29/abs1
    * @key 10001871/p29/abs2/satz1
    * @key 10001871/p29/abs2/satz2
    * @key 10001871/p39a/abs1
    * @key 10001871/p39a/abs2/satz1
    * @key 10001871/p39a/abs2/satz2
    * @key 10001871/p47/abs1
    * @key 10001871/p47/abs2/satz1
    * @key 10001871/p47/abs2/satz2 -/
def wer (schriftsatz : Datum) (entscheidungsfaehig : Bool) (erforderlich : Wertung) (lehntAb : Bool)
    (erheblichGefaehrdet : Wertung) : Wer :=
  if !verfahren2018 schriftsatz then .offen
  else if entscheidungsfaehig then .selbst
  else match erforderlich with
    | .nein => .niemand
    | .offen =>
      -- Lehnt er ab und ist sein Wohl nicht erheblich gefährdet, vertritt ihn niemand, wie immer die Erforderlichkeit ausfällt.
      if lehntAb && erheblichGefaehrdet = .nein then .niemand else .offen
    | .ja =>
      if lehntAb then
        match erheblichGefaehrdet with
        | .ja => .vertreter
        | .nein => .niemand
        | .offen => .offen
      else .vertreter

/-- Übersetzung der Antwort des EPG in die Sprache dieses Moduls. -/
def ausEPG : Begehren → Wer
  | .selbst => .selbst
  | .durchVertreter => .vertreter
  | .unzulaessig => .niemand

/-- Bei entschiedenen Wertungen antwortet das EheG wie die Auflösung nach § 13 Abs 2 EPG. -/
theorem ehegVertretungWieEPG (e f l g : Bool) :
    wer ⟨2020, 1, 1⟩ e (.ofBool f) l (.ofBool g) = ausEPG (EPG.Aufloesung.begehren e f l g) := by
  cases e <;> cases f <;> cases l <;> cases g <;> decide

/-- Lehnt der entscheidungsunfähige Ehegatte erkennbar ab, vertritt ihn der Vertreter nur, wenn sein Wohl sonst erheblich
    gefährdet wäre; entscheidungsfähig handelt er immer selbst. -/
theorem ehegAblehnungSperrtDenVertreter :
    wer ⟨2020, 1, 1⟩ false .ja true .nein = .niemand ∧ wer ⟨2020, 1, 1⟩ false .ja true .ja = .vertreter ∧
    wer ⟨2020, 1, 1⟩ true .nein true .nein = .selbst ∧ wer ⟨2018, 6, 30⟩ true .ja false .nein = .offen := by decide

/-- `offen` steht nur, wo die offenen Wertungen die Antwort wirklich noch ändern können: Dann gibt es zwei Entscheidungen der
    Wertungen mit verschiedener Antwort, und umgekehrt. -/
theorem ehegVertretungOffenNurBeiStreitigerWertung (e l : Bool) (f g : Wertung) :
    wer ⟨2020, 1, 1⟩ e f l g = .offen ↔
      ∃ f1 g1 f2 g2 : Bool, f ⊑ .ofBool f1 ∧ g ⊑ .ofBool g1 ∧ f ⊑ .ofBool f2 ∧ g ⊑ .ofBool g2 ∧
        wer ⟨2020, 1, 1⟩ e (.ofBool f1) l (.ofBool g1) ≠ wer ⟨2020, 1, 1⟩ e (.ofBool f2) l (.ofBool g2) := by
  cases e <;> cases l <;> cases f <;> cases g <;> decide

/-- Ist die Erforderlichkeit offen, lehnt der Ehegatte aber ab und ist sein Wohl nicht gefährdet, steht „niemand“ fest. -/
theorem ehegAblehnungSchlaegtOffeneErforderlichkeit :
    wer ⟨2020, 1, 1⟩ false .offen true .nein = .niemand ∧ wer ⟨2020, 1, 1⟩ false .offen true .ja = .offen ∧
    wer ⟨2020, 1, 1⟩ false .offen false .nein = .offen := by decide

end AustrianLawLean.EheG.Klagevertretung
