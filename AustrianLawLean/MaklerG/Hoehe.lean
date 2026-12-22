import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Uebergang1980
import AustrianLawLean.MaklerG.Provision

/-!
# Höhe der Provision, Aufwandsersatz, Fälligkeit und Verjährung (§§ 8 bis 11 MaklerG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Maklergesetz (Gesetzesnummer `10003415`): § 8 (`NOR12038520`), § 9 (`NOR12038521`), § 10 (`NOR12038522`), § 11 (`NOR12038523`).

Zitate:
* **§ 8 MaklerG** (`NOR12038520`):
  * § 8 Abs 1 Satz 1: „Ist über die Provisionshöhe nichts Besonderes vereinbart, so gebührt dem Makler die für die erbrachten Vermittlungsleistungen ortsübliche Provision.“
  * § 8 Abs 1 Satz 2: „Läßt sich eine solche nicht oder nur mit unverhältnismäßigen Schwierigkeiten feststellen, steht eine angemessene Provision zu.“
  * § 8 Abs 2: „Nachlässe, die der Auftraggeber dem Dritten gewährt, vermindern nur dann die Berechnungsgrundlage der Provision, wenn sie schon beim Abschluß des Geschäfts vereinbart worden sind.“
  * § 8 Abs 3: „Der Berechnung der Provision dürfen keine unzulässigen Entgelte zugrundegelegt werden.“
* **§ 9 MaklerG** (`NOR12038521`):
  * § 9 Satz 1: „Für die durch den Geschäftsbetrieb entstandenen allgemeinen Kosten und Auslagen kann der Makler keinen Ersatz verlangen.“
  * § 9 Satz 2: „Aufwendungen des Maklers auf Grund von zusätzlichen Aufträgen sind nur dann zu ersetzen, wenn die Ersatzpflicht ausdrücklich vereinbart worden ist.“
  * § 9 Satz 3: „Dies gilt auch dann, wenn das angestrebte Rechtsgeschäft nicht zustande kommt.“
* **§ 10 MaklerG** (`NOR12038522`):
  * § 10: „Der Provisionsanspruch und der Anspruch auf den Ersatz zusätzlicher Aufwendungen werden mit ihrer Entstehung fällig.“
* **§ 11 MaklerG** (`NOR12038523`):
  * § 11 Satz 1: „Ansprüche aus dem Maklervertragsverhältnis verjähren in drei Jahren ab Fälligkeit.“
  * § 11 Satz 2: „Die Verjährung ist gehemmt, solange der Makler vom Zustandekommen des vermittelten Geschäfts keine Kenntnis erlangen konnte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 22. Dezember 2026 (RIS Justiz): § 8 (2), § 9 (0), § 10 (3), § 11 (5). VwGH und VfGH: keine zu §§ 9 bis 11; G168/2024 nennt § 8, Gegenstand ist § 17a.

* **OGH RS0127177** (`ECLI:AT:OGH0002:2011:RS0127177`): »Eine Abrechnung ist ‑ mangels abweichender Vereinbarung ‑ nicht Voraussetzung für die Fälligkeit des Provisionsanspruchs.« Das Modell kennt für die Fälligkeit nach § 10 keine Abrechnung.
* **OGH RS0134334** (`ECLI:AT:OGH0002:2023:RS0134334`): »Die besondere Verjährungsregel des § 11 MaklerG erfasst jedenfalls sämtliche Ansprüche, die im MaklerG normiert sind.« Die Frist gilt für beide Seiten; die Hemmung nur für den Makler (Wortlaut Satz 2).
* **OGH RS0127104** (`ECLI:AT:OGH0002:2011:RS0127104`): »Nach § 11 Satz 2 MaklerG ist die Verjährung so lange in ihrem Fortlauf gehemmt, bis der Makler vom Abschluss des vermittelten Geschäfts tatsächlich Kenntnis erlangt hat. Erkundigungs‑ oder Nachforschungspflichten treffen den Makler nicht.« Siehe Spannungen.
* **OGH RS0021878** (`ECLI:AT:OGH0002:1966:RS0021878`): »Für den Beginn der Verjährung des Anwaltshonorars ist die Beendigung des Auftragsverhältnisses in einer bestimmten Rechtssache maßgebend.« (zum Anwaltsvertrag; nicht einschlägig, nicht modelliert)
* **Gelesen, nicht modelliert:** RS0062684 (konkludenter Vertragsabschluss), RS0062688 (Doppelvertretung; `MaklerG.Allgemein`).

## Spannungen

### § 11 Satz 2: ‚Kenntnis erlangen konnte‘ oder ‚Kenntnis erlangt hat‘

Art: Wortlaut gegen Rechtsprechung. Der Wortlaut hemmt, „solange der Makler vom Zustandekommen des vermittelten Geschäfts keine Kenntnis erlangen konnte“; nach RS0127104 ist gehemmt, bis der Makler tatsächlich Kenntnis erlangt hat, und Erkundigungspflichten treffen ihn nicht. Beides wird gerechnet (`Lesart`); das Ergebnis ‚rechtzeitig‘ wird nur angegeben, wenn beide Lesarten übereinstimmen.

**Wortlautfragen** (nicht als Spannung geführt):
* § 8 Abs 2 sagt ‚nur dann … wenn‘: ohne Vereinbarung beim Abschluss vermindert ein Nachlass die Grundlage nicht; dass ein beim Abschluss vereinbarter Nachlass sie vermindert, sagt die Bestimmung nicht ausdrücklich, das Modell lässt es offen.
* § 9 Satz 2 sagt ‚nur dann … wenn die Ersatzpflicht ausdrücklich vereinbart‘: ohne Vereinbarung kein Ersatz; mit ihr folgt der Anspruch aus der Vereinbarung, nicht aus § 9.

## Befunde

* **Ortsübliche Provision vor angemessener (`hoehe_grenzfaelle`).**
* **Die Verjährung beginnt nie vor der Fälligkeit; die Hemmung schiebt sie nur für den Makler hinaus (`maklervertrag_verjaehrung_grenzfaelle`, `auftraggeber_keine_hemmung`).**

**Annahmen:** (1) Die drei Jahre enden am gleichnamigen Tag (§ 902 Abs 2 ABGB, nicht gelesen); fällt er auf einen freien Tag, gilt der nächste Werktag (`Grundlagen.Fristende`, `Regel.zivilrecht`), für Tage vor 2000 über den Kalender `GmbHG.Uebergang1980`. (2) Die Hemmung wirkt als Verschiebung des Fristbeginns auf den Tag der Kenntnis. (3) Beträge in Cent.

## Nicht modelliert

* Die Höchstbeträge der Immobilienmaklerverordnung 1996 (nicht gelesen) und die Ortsüblichkeit selbst (Tatsache).
* Die Unterbrechung der Verjährung nach § 1497 ABGB und ihre Einrede (§ 1501 ABGB); `ABGB.VerjaehrungHemmung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8–11 MaklerG, OGH RS0127177, RS0134334, RS0127104 | `hoehe_grenzfaelle`, `maklervertrag_verjaehrung_grenzfaelle`, `auftraggeber_keine_hemmung`

namespace AustrianLawLean.MaklerG.Hoehe

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MaklerG.Allgemein (ausTatsache)

/-! ## Höhe (§ 8) -/

/-- Was über die Provisionshöhe vereinbart ist. -/
inductive Vereinbarung where
  /-- Vereinbarte Provision (Cent). -/
  | provision (betrag : Nat)
  /-- Nichts Besonderes vereinbart. -/
  | nichts
  deriving DecidableEq, Repr

/-- Wonach sich die Höhe richtet. -/
inductive Massstab where
  | vereinbart (betrag : Nat)
  | ortsueblich
  | angemessen
  | offen
  deriving DecidableEq, Repr

/-- @key p8/abs1/satz1, p8/abs1/satz2

    § 8 Abs 1: Vereinbarung, sonst ortsübliche Provision, sonst (nicht oder nur unverhältnismäßig schwer feststellbar) angemessene. -/
def massstab (vereinbarung : Option Vereinbarung) (ortsueblicheUnschwerFeststellbar : Wertung) : Massstab :=
  match vereinbarung with
  | none => .offen
  | some (.provision b) => .vereinbart b
  | some .nichts =>
    match ortsueblicheUnschwerFeststellbar with
    | .ja => .ortsueblich
    | .nein => .angemessen
    | .offen => .offen

/-- @key p8/abs2

    § 8 Abs 2: Vermindert ein Nachlass an den Dritten die Berechnungsgrundlage? Ohne Vereinbarung beim Abschluss des Geschäfts nicht, sonst offen (‚nur dann‘). -/
def nachlassVermindert (beimAbschlussVereinbart : Option Bool) : Wertung :=
  match beimAbschlussVereinbart with
  | some false => .nein
  | _ => .offen

/-- @key p8/abs3

    § 8 Abs 3: Unzulässige Entgelte gehören nicht zur Berechnungsgrundlage. -/
def grundlageOhneUnzulaessige (entgelt unzulaessig : Nat) : Nat := entgelt - unzulaessig

/-! ## Aufwendungen (§ 9) -/

/-- Die Art der Aufwendungen. -/
inductive Aufwand where
  /-- Allgemeine Kosten und Auslagen des Geschäftsbetriebs (Satz 1). -/
  | allgemein
  /-- Aufwendungen auf Grund zusätzlicher Aufträge (Satz 2). -/
  | zusaetzlicherAuftrag
  deriving DecidableEq, Repr

/-- @key p9/t1/satz1, p9/t1/satz2, p9/t1/satz3

    § 9: Ersatz der Aufwendungen. Allgemeine Kosten: ohne Vereinbarung nein (abdingbar?, offen, falls vereinbart). Zusätzliche Aufträge: ohne ausdrückliche Vereinbarung nein, mit ihr aus der Vereinbarung (offen). `geschaeftZustande` ist nach Satz 3 unerheblich. -/
def aufwandsersatz (art : Aufwand) (ausdruecklichVereinbart : Option Bool) (_geschaeftZustande : Option Bool) : Wertung :=
  match art, ausdruecklichVereinbart with
  | _, some false => .nein
  | _, _ => .offen

/-! ## Fälligkeit und Verjährung (§§ 10 und 11) -/

/-- @key p10/t1

    § 10: Ist der Anspruch (Provision oder Ersatz zusätzlicher Aufwendungen) am Tag `tag` fällig? Er wird mit seiner Entstehung fällig, eine Abrechnung ist nicht nötig (RS0127177). -/
def faelligAm (entstanden : Option Datum) (tag : Datum) : Wertung := Provision.entstandenAm entstanden tag

/-- Lesart zu § 11 Satz 2. -/
inductive Lesart where
  /-- Wortlaut: gehemmt, solange der Makler keine Kenntnis erlangen konnte. -/
  | erlangenKonnte
  /-- Rechtsprechung (RS0127104): gehemmt, bis er Kenntnis erlangt hat. -/
  | erlangtHat
  deriving DecidableEq, Repr

/-- @key p11/t1/satz1, p11/t1/satz2

    Die Daten der Verjährung. -/
structure Verjaehrung where
  /-- Tag der Fälligkeit. -/
  faellig : Datum
  /-- Anspruch des Maklers (nur dafür gibt es die Hemmung). -/
  anspruchDesMaklers : Bool
  /-- Ab welchem Tag der Makler vom Zustandekommen Kenntnis erlangen konnte. -/
  kenntnisMoeglichSeit : Option Datum
  /-- An welchem Tag er tatsächlich Kenntnis erlangt hat. -/
  kenntnisErlangtAm : Option Datum
  deriving DecidableEq, Repr

/-- § 11 Satz 2: Der Tag, ab dem die drei Jahre laufen; `none`, wenn die Kenntnis unbekannt ist. -/
def fristbeginn (l : Lesart) (v : Verjaehrung) : Option Datum :=
  if !v.anspruchDesMaklers then some v.faellig
  else
    (match l with | .erlangenKonnte => v.kenntnisMoeglichSeit | .erlangtHat => v.kenntnisErlangtAm).map
      fun k => if Datum.lt v.faellig k then k else v.faellig

/-- Ist die Handlung am Tag `tag` bis zum rechnerischen Ende `rechnerisch` rechtzeitig? Ein Ende an einem freien Tag rückt nach dem Zivilrecht; offen nur wegen des Karfreitags. -/
def bisEnde (rechnerisch tag : Datum) : Wertung :=
  if rechnerisch.jahr < 2000 then
    (Fristende.Regel.zivilrecht.ende GmbHG.Uebergang1980.kalender1980 (GmbHG.Uebergang1980.tag1980 rechnerisch)).rechtzeitig (GmbHG.Uebergang1980.tag1980 tag)
  else (Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) rechnerisch.toTag).rechtzeitig tag.toTag

/-- § 11 bei einer Lesart: drei Jahre ab dem Beginn. -/
def rechtzeitigBei (l : Lesart) (v : Verjaehrung) (tag : Datum) : Wertung :=
  match fristbeginn l v with
  | none => .offen
  | some b => bisEnde (Datum.plusJahre b 3) tag

/-- § 11: Ist der Anspruch am Tag `tag` noch innerhalb der Frist geltend gemacht? Nur wenn beide Lesarten zustimmen. Gilt nur, wenn das Maklergesetz auf den Vertrag anwendbar ist. -/
def rechtzeitig (maklervertrag : Option Datum) (v : Verjaehrung) (tag : Datum) : Wertung :=
  if Uebergang.stammgesetzAnwendbar maklervertrag ≠ .ja then .offen
  else
    let a := rechtzeitigBei .erlangenKonnte v tag
    if a = rechtzeitigBei .erlangtHat v tag then a else .offen

/-! ## Sätze -/

/-- § 8 Abs 1: alle Wege. -/
theorem hoehe_grenzfaelle :
    massstab (some (.provision 500)) .nein = .vereinbart 500 ∧ massstab (some .nichts) .ja = .ortsueblich ∧
    massstab (some .nichts) .nein = .angemessen ∧ massstab (some .nichts) .offen = .offen ∧ massstab none .ja = .offen := by
  decide

/-- § 8 Abs 2 und 3. -/
theorem provisionsgrundlage_grenzfaelle :
    nachlassVermindert (some false) = .nein ∧ nachlassVermindert (some true) = .offen ∧ nachlassVermindert none = .offen ∧
    grundlageOhneUnzulaessige 1000 300 = 700 ∧ grundlageOhneUnzulaessige 100 300 = 0 := by
  decide

/-- § 9: Ohne Vereinbarung kein Ersatz, ob das Geschäft zustande kommt oder nicht (Satz 3). -/
theorem aufwand_unabhaengig_vom_geschaeft (art : Aufwand) (v : Option Bool) :
    aufwandsersatz art v (some true) = aufwandsersatz art v (some false) := rfl

/-- § 9 Satz 1 und 2. -/
theorem aufwand_grenzfaelle :
    aufwandsersatz .allgemein (some false) (some true) = .nein ∧ aufwandsersatz .zusaetzlicherAuftrag (some false) (some false) = .nein ∧
    aufwandsersatz .zusaetzlicherAuftrag (some true) none = .offen ∧ aufwandsersatz .allgemein none none = .offen := by
  decide

/-- § 10: fällig mit der Entstehung. -/
theorem faelligkeit_grenze :
    faelligAm (some ⟨2026, 5, 4⟩) ⟨2026, 5, 3⟩ = .nein ∧ faelligAm (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ = .ja ∧ faelligAm none ⟨2026, 5, 4⟩ = .offen := by
  decide

/-- Muster: Fälligkeit und Kenntnis am selben Tag. -/
def musterVerjaehrung : Verjaehrung :=
  { faellig := ⟨2023, 3, 13⟩, anspruchDesMaklers := true, kenntnisMoeglichSeit := some ⟨2023, 3, 13⟩, kenntnisErlangtAm := some ⟨2023, 3, 13⟩ }

/-- § 11: Fälligkeit 13. 3. 2023, drei Jahre enden am Freitag, 13. 3. 2026; bei Kenntnis erst 2025 zählt je nach Lesart. -/
theorem maklervertrag_verjaehrung_grenzfaelle :
    rechtzeitig (some ⟨2023, 1, 9⟩) musterVerjaehrung ⟨2026, 3, 13⟩ = .ja ∧
    rechtzeitig (some ⟨2023, 1, 9⟩) musterVerjaehrung ⟨2026, 3, 14⟩ = .nein ∧
    rechtzeitig (some ⟨2023, 1, 9⟩) { musterVerjaehrung with kenntnisErlangtAm := some ⟨2025, 3, 3⟩ } ⟨2026, 3, 14⟩ = .offen ∧
    rechtzeitig (some ⟨2023, 1, 9⟩) { musterVerjaehrung with kenntnisMoeglichSeit := some ⟨2025, 3, 3⟩, kenntnisErlangtAm := some ⟨2025, 3, 3⟩ } ⟨2028, 3, 3⟩ = .ja ∧
    rechtzeitig (some ⟨2023, 1, 9⟩) { musterVerjaehrung with kenntnisErlangtAm := none } ⟨2026, 3, 13⟩ = .offen ∧
    rechtzeitig (some ⟨1995, 1, 9⟩) musterVerjaehrung ⟨2026, 3, 13⟩ = .offen ∧ rechtzeitig none musterVerjaehrung ⟨2026, 3, 13⟩ = .offen := by
  decide +kernel

/-- Ein Fristende am Samstag rückt auf den Montag; vor 2000 über den Kalender von 1980. -/
theorem verjaehrung_freier_tag :
    bisEnde ⟨2026, 10, 10⟩ ⟨2026, 10, 12⟩ = .ja ∧ bisEnde ⟨2026, 10, 10⟩ ⟨2026, 10, 13⟩ = .nein ∧
    bisEnde ⟨1999, 10, 9⟩ ⟨1999, 10, 11⟩ = .ja ∧ bisEnde ⟨1999, 10, 9⟩ ⟨1999, 10, 12⟩ = .nein ∧
    bisEnde ⟨2000, 4, 21⟩ ⟨2000, 4, 25⟩ = .offen ∧ bisEnde ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ = .offen := by
  decide +kernel

/-- § 11 Satz 2: Für Ansprüche, die nicht dem Makler zustehen, hemmt die fehlende Kenntnis nicht. -/
theorem auftraggeber_keine_hemmung (l : Lesart) (v : Verjaehrung) (h : v.anspruchDesMaklers = false) :
    fristbeginn l v = some v.faellig := by
  simp [fristbeginn, h]

end AustrianLawLean.MaklerG.Hoehe
