import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MaklerG.Allgemein

/-!
# Immobilienmakler: Begriff, Aufklärung, zwingendes Recht (§§ 16 bis 18 MaklerG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Maklergesetz (Gesetzesnummer `10003415`): § 16 (`NOR12038528`), § 17 (`NOR12038529`), § 18 (`NOR40251272`).
Vorfassung: § 18 bis 30. 6. 2023 (`NOR12038530`): „Von § 4 Abs. 2, § 6, § 7 und § 13 kann nicht zum Nachteil des Auftraggebers abgegangen werden.“

Zitate:
* **§ 16 MaklerG** (`NOR12038528`):
  * § 16 Abs 1: „Immobilienmakler ist, wer als Makler gewerbsmäßig Geschäfte über unbewegliche Sachen vermittelt.“
  * § 16 Abs 2: „Die für Immobilienmakler geltenden Bestimmungen dieses Bundesgesetzes sind auch auf den anzuwenden, der von einem Auftraggeber ständig betraut ist oder der eine entgeltliche Vermittlungstätigkeit bloß gelegentlich ausübt.“
* **§ 17 MaklerG** (`NOR12038529`):
  * § 17: „Wird der Immobilienmakler auftragsgemäß nur für eine Partei des zu vermittelnden Geschäfts tätig, so hat er dies dem Dritten mitzuteilen.“
* **§ 18 MaklerG** (`NOR40251272`):
  * § 18: „Von § 4 Abs. 2, § 6, § 7 und § 13 kann nicht zum Nachteil des Auftraggebers und von § 17a nicht zum Nachteil des Wohnungssuchenden abgegangen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 17a steht in `MaklerG.Provision`; die Mitteilung nach § 17 in `MaklerG.Allgemein` (gleich wie § 20 Abs 2).

## Rechtsprechung

Abfragen am 22. Dezember 2026 (RIS Justiz): § 16 (2), § 17 (0), § 18 (0). VfGH: G168/2024 nennt §§ 16 bis 18. VwGH: keine.

* **OGH RS0121102** (`ECLI:AT:OGH0002:2006:RS0121102`): »Die Vermittlung von Hypothekarkrediten, also grundbücherlich sichergestellten Krediten, ist als die Vermittlung eines Geschäfts über unbewegliche Sachen zu beurteilen und fällt in den Regelungsbereich der Immobilienmakler (§§16ff MaklerG).« Deshalb gilt ein Hypothekarkredit als Geschäft über unbewegliche Sachen (`istUnbeweglichGeschaeft`).
* **OGH RS0062804** (`ECLI:AT:OGH0002:1993:RS0062804`): »Für den Gelegenheitsmakler gilt die ImmV grundsätzlich nicht; die Provisionssätze der ImmV orientieren sich aber offenbar an den branchenüblichen Sätzen reeller Makler.« Betrifft die Verordnung, nicht modelliert.

## Befunde

* **§ 16 Abs 2 zieht den ständig betrauten und den gelegentlichen Vermittler hinein (`auch_gelegenheit_und_betrauung`).**
* **§ 18 vor und nach dem 1. 7. 2023: § 17a kommt dazu (`paragraph17a_erst_ab_2023`).**

`vorschriftenAnwendbar` und `genannt` fragen den Tag des Maklervertrags ab. Die Begriffe `istUnbeweglichGeschaeft` und `istImmobilienmakler` prüfen ihn nicht und gelten nur für Verträge ab dem 1. 7. 1996.

## Nicht modelliert

* Die Immobilienmaklerverordnung 1996 (Höchstbeträge, Informationspflichten), nicht gelesen.

Keine Rechtsauskunft. Siehe README.

## Mutation

Stand 22. Dezember 2026, die bei der Review-Behebung geänderten Definitionen: 3 gültige Mutanten, 3 getötet.
-/

-- Modultabelle: §§ 16–18 MaklerG, OGH RS0121102, VfGH G168/2024 | `auch_gelegenheit_und_betrauung`, `paragraph17a_erst_ab_2023`, `zwingend_grenzfaelle`

namespace AustrianLawLean.MaklerG.Immobilienmakler

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MaklerG.Allgemein (ausTatsache)

/-- Ist es ein Geschäft über unbewegliche Sachen? Ein Hypothekarkredit zählt (RS0121102). -/
def istUnbeweglichGeschaeft (unbeweglicheSache hypothekarkredit : Option Bool) : Wertung :=
  oder (ausTatsache unbeweglicheSache) (ausTatsache hypothekarkredit)

/-- @key p16/abs1

    § 16 Abs 1: Immobilienmakler ist, wer als Makler gewerbsmäßig Geschäfte über unbewegliche Sachen vermittelt. -/
def istImmobilienmakler (makler : Wertung) (gewerbsmaessig : Option Bool) (unbeweglich : Wertung) : Wertung :=
  und makler (und (ausTatsache gewerbsmaessig) unbeweglich)

/-- @key p16/abs2

    § 16 Abs 2: Gelten die Bestimmungen für Immobilienmakler? Für Immobilienmakler, und ebenso für den ständig betrauten oder bloß gelegentlich entgeltlich vermittelnden Vermittler unbeweglicher Sachen. -/
def vorschriftenAnwendbar (vertrag : Option Datum) (immobilienmakler unbeweglich : Wertung) (staendigBetraut gelegentlichEntgeltlich : Option Bool) : Wertung :=
  Uebergang.nurAbStamm vertrag (oder immobilienmakler (und unbeweglich (oder (ausTatsache staendigBetraut) (ausTatsache gelegentlichEntgeltlich))))

/-- Die Bestimmungen, von denen nicht zum Nachteil abgegangen werden darf. -/
inductive Vorschrift18 where
  | paragraph4Abs2
  | paragraph6
  | paragraph7
  | paragraph13
  | paragraph17a
  | andere
  deriving DecidableEq, Repr

/-- @key p18/t1

    § 18: Ist die Vorschrift unabdingbar? Seit dem 1. 7. 2023 auch § 17a (zum Nachteil des Wohnungssuchenden); ohne Vertragstag offen. -/
def genannt (vertrag : Option Datum) (v : Vorschrift18) : Option Bool :=
  match v with
  | .andere => some false
  | .paragraph17a =>
    match Uebergang.regime17a vertrag with
    | .neu => some true
    | .alt => some false
    | .offen => none
  | _ =>
    match Uebergang.stammgesetzAnwendbar vertrag with
    | .ja => some true
    | _ => none

/-- § 18: Ist die nachteilige Abweichung von der Vorschrift wirksam? -/
def abweichung18 (vertrag : Option Datum) (v : Vorschrift18) (nachteil : Wertung) : Wertung :=
  match genannt vertrag v with
  | none => .offen
  | some g => Allgemein.abweichungWirksam g nachteil

/-! ## Sätze -/

/-- § 16 Abs 1: alle drei Merkmale sind nötig. -/
theorem immobilienmakler_grenzfaelle :
    istImmobilienmakler .ja (some true) .ja = .ja ∧ istImmobilienmakler .nein (some true) .ja = .nein ∧
    istImmobilienmakler .ja (some false) .ja = .nein ∧ istImmobilienmakler .ja (some true) .nein = .nein ∧
    istUnbeweglichGeschaeft (some false) (some true) = .ja ∧ istUnbeweglichGeschaeft (some false) (some false) = .nein ∧
    istUnbeweglichGeschaeft (some false) none = .offen := by
  decide

/-- § 16 Abs 2: Betrauung oder Gelegenheit genügt, ohne beides nicht. -/
theorem auch_gelegenheit_und_betrauung :
    vorschriftenAnwendbar (some ⟨2026, 3, 2⟩) .nein .ja (some true) (some false) = .ja ∧ vorschriftenAnwendbar (some ⟨2026, 3, 2⟩) .nein .ja (some false) (some true) = .ja ∧
    vorschriftenAnwendbar (some ⟨2026, 3, 2⟩) .nein .ja (some false) (some false) = .nein ∧ vorschriftenAnwendbar (some ⟨2026, 3, 2⟩) .nein .nein (some true) (some true) = .nein ∧
    vorschriftenAnwendbar (some ⟨2026, 3, 2⟩) .ja .nein (some false) (some false) = .ja ∧
    vorschriftenAnwendbar (some ⟨1996, 6, 30⟩) .ja .ja (some true) (some true) = .offen := by
  decide

/-- § 18 vor und nach dem 1. 7. 2023. -/
theorem paragraph17a_erst_ab_2023 :
    genannt (some ⟨2023, 6, 30⟩) .paragraph17a = some false ∧ genannt (some ⟨2023, 7, 1⟩) .paragraph17a = some true ∧
    genannt none .paragraph17a = none ∧ genannt none .paragraph6 = none ∧ genannt none .andere = some false := by
  decide

/-- § 18: nachteilig unwirksam bei den genannten Vorschriften. -/
theorem zwingend_grenzfaelle :
    abweichung18 (some ⟨2026, 3, 2⟩) .paragraph6 .ja = .nein ∧ abweichung18 (some ⟨2026, 3, 2⟩) .paragraph4Abs2 .ja = .nein ∧
    abweichung18 (some ⟨2026, 3, 2⟩) .paragraph7 .ja = .nein ∧ abweichung18 (some ⟨2026, 3, 2⟩) .paragraph13 .ja = .nein ∧
    abweichung18 (some ⟨2026, 3, 2⟩) .paragraph17a .ja = .nein ∧ abweichung18 (some ⟨2023, 6, 30⟩) .paragraph17a .ja = .offen ∧
    abweichung18 (some ⟨2026, 3, 2⟩) .andere .ja = .offen ∧ abweichung18 (some ⟨2026, 3, 2⟩) .paragraph6 .nein = .offen ∧
    abweichung18 none .paragraph6 .ja = .offen := by
  decide

end AustrianLawLean.MaklerG.Immobilienmakler
