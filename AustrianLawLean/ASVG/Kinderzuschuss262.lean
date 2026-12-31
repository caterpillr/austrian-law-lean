import AustrianLawLean.ASVG.Kindeseigenschaft
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kinderzuschuss und Frühstarterbonus (§§ 262, 262a, 286 und 286a ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 262 (`NOR40021985`), § 262a
(`NOR40264356`), § 286 (`NOR40276444`), § 286a (`NOR40264357`). Die Beträge 2027 stehen in BGBl. II Nr. 386/2026.

Zitate:
* **§ 262 ASVG:** „Zu den Leistungen aus den Versicherungsfällen des Alters und zur Invaliditätspension gebührt für jedes Kind (§ 252) ein
  Kinderzuschuß.“ „Für die Dauer des Anspruches auf Kinderzuschuß gebührt für ein und dasselbe Kind kein weiterer Kinderzuschuß.“ „Über das
  vollendete 18. Lebensjahr wird der Kinderzuschuß nur auf besonderen Antrag gewährt.“ „Der Kinderzuschuß beträgt 29,07 € monatlich.“
* **§ 262a Abs 1 ASVG:** „gebührt für jeden Beitragsmonat auf Grund einer Erwerbstätigkeit, der vor dem Monatsersten nach der Vollendung des
  20. Lebensjahres erworben wurde, ein Frühstarterbonus“ „mit dem 60-fachen des im ersten Satz genannten Betrages begrenzt.“
* **§ 262a Abs 2 ASVG:** „Der Frühstarterbonus gebührt nur dann, wenn der Pensionsleistung insgesamt mindestens 300 Beitragsmonate auf Grund
  einer Erwerbstätigkeit zugrunde liegen, von denen mindestens 12 vor dem Monatsersten nach der Vollendung des 20. Lebensjahres erworben
  wurden.“
* **§ 286 ASVG:** „Zu den Leistungen aus den Versicherungsfällen des Alters, ausgenommen den Knappschaftssold, und zur Knappschaftsvollpension
  werden Kinderzuschüsse gewährt. Für sie gilt § 262 entsprechend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §262‘: 13 Treffer, die ersten zehn gelesen; ‚§262a‘: 2). VwGH und VfGH nicht
abgefragt.
* **OGH RS0085408** (`ECLI:AT:OGH0002:1988:RS0085408`): »Bei den Kinderzuschüssen - ähnlich wie bei den Hilflosenzuschüssen - handelt es sich
  um Pensionsbestandteile im weiteren Sinne. Auch für sie gilt das Antragsprinzip (für Kinder unter achtzehn Jahren genügt eine formlose
  Anmeldung des Anspruches auf einen Kinderzuschuß).«
* **OGH RS0134910** (`ECLI:AT:OGH0002:2024:RS0134910`): Zur Höhe des Frühstarterbonus zählen bei zwischenstaatlicher Berechnung nur die
  Zeiten vor dem Monatsersten nach dem 20. Geburtstag (sinngemäß).
* **OGH RS0111128** (`ECLI:AT:OGH0002:1998:RS0111128`): »Die Kindeseigenschaft des Sohnes bleibt während des Zivildienstes nicht aufrecht«.

## Annahmen und Lesarten

* Der Frühstarterbonus gilt mit dem Betrag des Jahres, in dem die Pension zuerkannt wird (‚ab Zuerkennung … Bestandteil‘); für Jahre vor
  2025 und nach 2027 ist kein Betrag belegt (`none`).
* ‚Alter‘ und ‚Invalidität‘ (§ 262) sowie ‚Berufsunfähigkeitspension‘ (§ 274: § 262 gilt entsprechend) bekommen den Zuschuss; die
  Knappschaftspension nennt weder § 286 noch § 285 (`offen`), ebenso die Hinterbliebenenpensionen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): ‚Für jedes Kind (§ 252)‘ spricht nicht aus, ob der Zuschuss für
Enkel gilt, die nach § 252 Kinder sein können; das Modell folgt `Kindeseigenschaft.kindeseigenschaft`.

## Befunde

* **Höchstens 60 Monate Frühstarterbonus** (`asvg_fruehstarter_deckel`): Mehr als 60 solche Monate erhöhen ihn nicht.

## Nicht modelliert

* Die Kindeseigenschaft selbst (§ 252) steht in `ASVG.Kindeseigenschaft`.
* Höherversicherung, Zusammenrechnung mit ausländischen Zeiten (RS0134910).
* @nicht-modelliert 10008147/p262a/abs3/satz2: Anmerkung des RIS mit den Beträgen; sie stehen in `fruehstarterBetrag`.
* @nicht-modelliert 10008147/p286a/abs3/satz2: Anmerkung des RIS mit den Beträgen; sie stehen in `fruehstarterBetrag`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 262, 262a, 286, 286a ASVG (Kinderzuschuss, Frühstarterbonus), OGH RS0085408 | `asvg_fruehstarter_deckel`, `asvg_kinderzuschuss_je_kind`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Kinderzuschuss262

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Leistung, zu der ein Zuschuss gehören könnte. -/
inductive Leistung where
  | alterspension
  | invaliditaetspension
  | berufsunfaehigkeitspension
  | knappschaftsalterspension
  | knappschaftsvollpension
  | knappschaftssold
  | knappschaftspension
  | hinterbliebenenpension
  deriving DecidableEq, Repr

/-- § 262 Abs 1 Satz 1, § 274 und § 286: Gebührt zu dieser Leistung ein Kinderzuschuss?
    @key 10008147/p262/abs1/satz1
    @key 10008147/p286/t1/satz1 -/
def leistungMitZuschuss : Leistung → Wertung
  | .alterspension | .invaliditaetspension | .berufsunfaehigkeitspension | .knappschaftsalterspension | .knappschaftsvollpension => ja
  | .knappschaftssold => nein
  | .knappschaftspension | .hinterbliebenenpension => offen

theorem asvg_zuschuss_leistungen :
    leistungMitZuschuss .alterspension = ja ∧ leistungMitZuschuss .invaliditaetspension = ja ∧
    leistungMitZuschuss .berufsunfaehigkeitspension = ja ∧ leistungMitZuschuss .knappschaftsalterspension = ja ∧
    leistungMitZuschuss .knappschaftsvollpension = ja ∧ leistungMitZuschuss .knappschaftssold = nein ∧
    leistungMitZuschuss .knappschaftspension = offen ∧ leistungMitZuschuss .hinterbliebenenpension = offen := by decide

/-- § 262 Abs 1 Satz 1 und 3, § 286 Satz 2: Anspruch für ein Kind. Die Kindeseigenschaft nach § 252 (bis 18 ohne weiteren Grund, darüber
    mit Grund) und ab 18 ein besonderer Antrag.
    @key 10008147/p262/abs1/satz3
    @key 10008147/p286/t1/satz2 -/
def anspruch (leistung : Leistung) (k : Kindeseigenschaft.Kind) (antrag : Bool) (freiwilligendienst : Wertung) : Wertung :=
  und (leistungMitZuschuss leistung)
    (und (Kindeseigenschaft.kindeseigenschaft k freiwilligendienst) (ofBool (decide (k.alter < 18) || antrag)))

theorem asvg_zuschuss_alter_und_antrag :
    anspruch .alterspension (Kindeseigenschaft.ohneGrund 17) false nein = ja ∧
    anspruch .alterspension (Kindeseigenschaft.ohneGrund 18) true nein = nein ∧
    anspruch .invaliditaetspension (Kindeseigenschaft.lernend 18) true nein = ja ∧
    anspruch .invaliditaetspension (Kindeseigenschaft.lernend 18) false nein = nein ∧
    anspruch .knappschaftssold (Kindeseigenschaft.ohneGrund 5) true nein = nein ∧
    anspruch .hinterbliebenenpension (Kindeseigenschaft.ohneGrund 5) true nein = offen := by decide

/-- § 262 Abs 2: monatlicher Kinderzuschuss in Cent.
    @key 10008147/p262/abs2 -/
def betrag : Nat := 2907

/-- § 262 Abs 1 Satz 2: Je Kind nur ein Zuschuss. `kinder`: Zahl der anspruchsbegründenden Kinder; `beiAnderemBezogen`: davon die, für
    die schon ein Zuschuss läuft.
    @key 10008147/p262/abs1/satz2 -/
def monatlich (kinder beiAnderemBezogen : Nat) : Nat := betrag * (kinder - beiAnderemBezogen)

theorem asvg_kinderzuschuss_je_kind :
    monatlich 2 0 = 5814 ∧ monatlich 2 1 = 2907 ∧ monatlich 1 1 = 0 ∧ monatlich 3 0 = 8721 := by decide

/-! ## §§ 262a und 286a: Frühstarterbonus -/

/-- § 262a Abs 1 und 3, § 286a: Betrag je Beitragsmonat in Cent im Jahr der Zuerkennung (RIS-Anmerkung, 2027 BGBl. II Nr. 386/2026).
    @key 10008147/p262a/abs3/satz1
    @key 10008147/p286a/abs3/satz1 -/
def fruehstarterBetrag : Nat → Option Nat
  | 2025 => some 114
  | 2026 => some 122
  | 2027 => some 128
  | _ => none

theorem asvg_fruehstarter_betraege :
    fruehstarterBetrag 2024 = none ∧ fruehstarterBetrag 2025 = some 114 ∧ fruehstarterBetrag 2026 = some 122 ∧
    fruehstarterBetrag 2027 = some 128 ∧ fruehstarterBetrag 2028 = none := by decide

/-- § 262a Abs 1 und 2, § 286a Abs 1 und 2: Bonus je Monat in Cent. `beitragsmonate`: Beitragsmonate auf Grund Erwerbstätigkeit insgesamt;
    `vorZwanzig`: davon vor dem Monatsersten nach dem 20. Geburtstag; `genannteLeistung`: Die Leistung ist eine nach § 262a bzw. § 286a genannte.
    @key 10008147/p262a/abs1/satz1
    @key 10008147/p262a/abs1/satz2
    @key 10008147/p262a/abs2
    @key 10008147/p286a/abs1/satz1
    @key 10008147/p286a/abs1/satz2
    @key 10008147/p286a/abs2 -/
def fruehstarterbonus (jahr beitragsmonate vorZwanzig : Nat) (genannteLeistung : Bool) : Option Nat :=
  (fruehstarterBetrag jahr).map (fun b =>
    if genannteLeistung && decide (300 ≤ beitragsmonate) && decide (12 ≤ vorZwanzig) && decide (vorZwanzig ≤ beitragsmonate) then
      b * min 60 vorZwanzig
    else 0)

theorem asvg_fruehstarter_grenzen :
    fruehstarterbonus 2027 300 12 true = some 1536 ∧ fruehstarterbonus 2027 299 12 true = some 0 ∧
    fruehstarterbonus 2027 300 11 true = some 0 ∧ fruehstarterbonus 2027 300 12 false = some 0 ∧
    fruehstarterbonus 2027 400 401 true = some 0 ∧ fruehstarterbonus 2028 400 40 true = none ∧ fruehstarterbonus 2027 300 300 true = some 7680 := by decide

theorem asvg_fruehstarter_deckel :
    fruehstarterbonus 2027 400 60 true = some 7680 ∧ fruehstarterbonus 2027 400 61 true = some 7680 ∧
    fruehstarterbonus 2027 400 59 true = some 7552 ∧ fruehstarterbonus 2026 400 100 true = some 7320 := by decide

end AustrianLawLean.ASVG.Kinderzuschuss262
