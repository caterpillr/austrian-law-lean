import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Nachträgliche Selbstversicherung für die Pflege eines behinderten Kindes (§§ 669 Abs 3 und 688 ASVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 669 (`NOR40196122`), § 688
(`NOR40167705`).

Ergänzend gelesen sind § 18 Abs 2 (`NOR40060005`) und § 18a (`NOR40259096`); die Voraussetzungen des § 18a rechnet
`ASVG/FreiwilligeVersicherung16`, die Tragung der Beiträge `ASVG/Selbstversicherung77`.

Zitate:
* **§ 669 Abs 3 Satz 1 ASVG:** „nachträglich beansprucht werden, und zwar für alle oder einzelne Monate, längstens jedoch für 120
  Monate, in denen die genannten Voraussetzungen vorlagen.“
* **§ 669 Abs 3 Satz 2 ASVG:** „§ 18 Abs. 2 ist sinngemäß anzuwenden.“
* **§ 18 Abs 2 Satz 1 ASVG:** „Der Antrag auf Selbstversicherung kann bis zum Stichtag (§ 223 Abs. 2) gestellt werden.“
* **§ 688 Abs 3 ASVG:** „beträgt die monatliche Beitragsgrundlage für Selbstversicherte nach § 18a“ „im Kalenderjahr 2015 1 214 €;“
  (2016 1 323 €, 2017 1 432 €, 2018 1 541 €)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (RIS Justiz, Rechtssätze), abgefragt am 30. Dezember 2026: ‚ASVG §669‘ 2 Treffer (keiner zu Abs 3), ‚ASVG §688‘ 0 Treffer. Zu § 18
Abs 2 nicht gesondert abgefragt. VwGH und VfGH nicht abgefragt; die Volltextsuche wurde nicht durchgeführt.

## Spannungen

Keine belegte Abweichung der Rechtsprechung vom Wortlaut.

## Befunde

* **Nachholen bis zum Stichtag (`asvg_nachholen_bis_stichtag`):** Pflegezeiten seit 1988 lassen sich nachträglich für höchstens 120
  Monate beanspruchen; der Antrag ist nur bis zum Pensionsstichtag möglich.

## Annahmen und Lesarten

* ‚Zum Zeitpunkt der Antragstellung geltende Voraussetzungen‘: Ob sie im Monat vorlagen, ist Eingabe (nach heutigem § 18a).
* Ein Monat ist als sein erster Tag dargestellt; er darf nicht nach dem Antrag liegen.
* § 18 Abs 2 Satz 2 (Entrichtung nach dem Stichtag in einem vorher eingeleiteten Verfahren) ist nicht gerechnet.
* Wie bei Monaten vor 2015 die Beitragsgrundlage bestimmt wird, steht nicht in diesen Bestimmungen (`none`); ab 2019 gilt § 76b Abs 5a.

## Nicht modelliert

* @nicht-modelliert 10008147/p688/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten der 84. Novelle.
* @nicht-modelliert 10008147/p688/abs1/z1: Inkrafttreten mit 1. Jänner 2015.
* @nicht-modelliert 10008147/p688/abs1/z2: Rückwirkendes Inkrafttreten mit 1. Jänner 2014.
* @nicht-modelliert 10008147/p688/abs2: Außerkrafttreten von §§ 18a Abs 2 Z 1 und 76b Abs 4 mit Ablauf 2014.
* @nicht-modelliert 10008147/p688/abs4/satz1: Aufteilung der Beitragslast zwischen Ausgleichsfonds und Bund nur für 2015 bis 2018; Versicherte zahlen nach keiner Stufe etwas.
* @nicht-modelliert 10008147/p688/abs4/z1: Aufteilung 2015, abgerechnet.
* @nicht-modelliert 10008147/p688/abs4/z2: Aufteilung 2016, abgerechnet.
* @nicht-modelliert 10008147/p688/abs4/z3: Aufteilung 2017, abgerechnet.
* @nicht-modelliert 10008147/p688/abs4/z4: Aufteilung 2018, abgerechnet.
* @nicht-modelliert 10008147/p688/abs5/satz1: Evaluierung bis 31. März 2017.
* @nicht-modelliert 10008147/p688/abs5/satz2: Datenübermittlung für die Evaluierung.
* @nicht-modelliert 10008147/p688/abs5/satz3: Vorlage des Evaluierungsberichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 669 Abs 3, 688 ASVG (Pflege eines behinderten Kindes nachholen) | `asvg_nachholen_bis_stichtag`, `asvg_nachholen_beitragsgrundlage`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.PflegeKindNachtraeglich669

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 669 Abs 3 mit § 18 Abs 2: Ist der Antrag noch möglich? Bis zum Stichtag (`none`: noch kein Stichtag).
    @key 10008147/p669/abs3/satz2 -/
def antragOffen (antrag : Datum) (stichtag : Option Datum) : Bool :=
  match stichtag with
  | none => true
  | some s => antrag.le s

/-- § 669 Abs 3 Satz 1: Kann der Monat nachträglich beansprucht werden? Er liegt ab dem 1. Jänner 1988 und nicht nach dem Antrag,
    die Voraussetzungen nach heutigem Recht lagen vor, und es sind noch nicht 120 Monate nachgeholt.
    @key 10008147/p669/abs3/satz1 -/
def monatNachholbar (monat antrag : Datum) (stichtag : Option Datum) (voraussetzungen : Wertung)
    (bereitsNachgeholt : Nat) : Wertung :=
  und (ofBool (Datum.le ⟨1988, 1, 1⟩ monat && monat.le antrag && antragOffen antrag stichtag && decide (bereitsNachgeholt < 120)))
    voraussetzungen

/-- § 669 Abs 3 Satz 1: höchstens 120 Monate, ‚für alle oder einzelne‘: so viele der erfüllten Monate, wie beansprucht werden. -/
def nachholbareMonate (erfuellt gewaehlt : Nat) : Nat := min (min erfuellt gewaehlt) 120

theorem asvg_nachholen_bis_stichtag :
    monatNachholbar ⟨1988, 1, 1⟩ ⟨2026, 5, 4⟩ none ja 0 = ja ∧
    monatNachholbar ⟨1987, 12, 31⟩ ⟨2026, 5, 4⟩ none ja 0 = nein ∧
    monatNachholbar ⟨2026, 6, 1⟩ ⟨2026, 5, 4⟩ none ja 0 = nein ∧
    monatNachholbar ⟨2000, 1, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 6, 1⟩) ja 119 = ja ∧
    monatNachholbar ⟨2000, 1, 1⟩ ⟨2026, 6, 2⟩ (some ⟨2026, 6, 1⟩) ja 0 = nein ∧
    monatNachholbar ⟨2000, 1, 1⟩ ⟨2026, 5, 4⟩ none ja 120 = nein ∧
    monatNachholbar ⟨2000, 1, 1⟩ ⟨2026, 5, 4⟩ none offen 0 = offen ∧
    nachholbareMonate 200 200 = 120 ∧ nachholbareMonate 100 30 = 30 ∧ nachholbareMonate 40 80 = 40 := by decide

/-- § 688 Abs 3: Monatliche Beitragsgrundlage in Cent für die Selbstversicherten nach § 18a in den Jahren 2015 bis 2018.
    @key 10008147/p688/abs3 -/
def beitragsgrundlage : Nat → Option Nat
  | 2015 => some 121400
  | 2016 => some 132300
  | 2017 => some 143200
  | 2018 => some 154100
  | _ => none

theorem asvg_nachholen_beitragsgrundlage :
    beitragsgrundlage 2015 = some 121400 ∧ beitragsgrundlage 2018 = some 154100 ∧
    beitragsgrundlage 2014 = none ∧ beitragsgrundlage 2019 = none ∧
    beitragsgrundlage 2016 = some 132300 ∧ beitragsgrundlage 2017 = some 143200 := by decide

end AustrianLawLean.ASVG.PflegeKindNachtraeglich669
