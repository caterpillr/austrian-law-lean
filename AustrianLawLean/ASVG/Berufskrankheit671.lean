import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Altfälle neu anerkannter Berufskrankheiten (§ 671 Abs 3 ASVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 671 (`NOR40146962`).

Zitate:
* **§ 671 Abs 3 ASVG:** „Leidet der (die) Versicherte am 1. Jänner 2013 an einer Krankheit, die erst auf Grund des Bundesgesetzes BGBl. I
  Nr. 123/2012 als Berufskrankheit gilt, oder ist er (sie) vor dem 1. Jänner 2013 an einer solchen Krankheit gestorben, so sind an ihn
  (sie) oder an seine (ihre) Hinterbliebenen die Leistungen der Unfallversicherung zu erbringen, wenn der Versicherungsfall nach dem 31.
  Dezember 1955 eingetreten ist;“ „wird der Antrag nach dem 31. Dezember 2014 gestellt, so gebühren die Leistungen frühestens ab dem Tag
  der Antragstellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (RIS Justiz, Rechtssätze), abgefragt am 30. Dezember 2026: ‚ASVG §671‘ 0 Treffer. Volltextsuche, VwGH und VfGH nicht abgefragt.

## Spannungen

Keine belegte Abweichung der Rechtsprechung vom Wortlaut.

## Befunde

* **Kein Endtermin für den Antrag (`asvg_altfall_beginn`):** Auch ein Antrag nach 2014 ist möglich; die Leistungen gebühren dann
  frühestens ab dem Antragstag.

## Annahmen und Lesarten

* Ob die Krankheit erst durch die Novelle als Berufskrankheit gilt (Anlage 1), ist Eingabe; der Text nennt keine Liste.
* Liegen die Bedingungen der Altfallregel nicht vor, ist das Ergebnis `none`: über Leistungen nach den allgemeinen Regeln sagt das
  nichts.
* ‚Erfasst‘ heißt: die Unfallversicherung ist zuständig. Die Voraussetzungen der einzelnen Leistung (etwa die Minderung der
  Erwerbsfähigkeit) bleiben unberührt und werden nicht gerechnet.
* Der Zeitpunkt des Versicherungsfalls (§ 174) ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10008147/p671/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p671/abs1/z1: Inkrafttreten mit 1. Jänner 2013.
* @nicht-modelliert 10008147/p671/abs1/z2: Rückwirkendes Inkrafttreten von § 139 Abs 1 mit 1. Jänner 2011.
* @nicht-modelliert 10008147/p671/abs1/z3: Rückwirkendes Inkrafttreten von § 31 Abs 6 mit 1. Jänner 2004.
* @nicht-modelliert 10008147/p671/abs2: Außerkrafttreten von § 575 Abs 16a mit Ablauf des 30. Juni 2013.
* @nicht-modelliert 10008147/p671/abs4/satz1: Evaluierung der Unterstützungsleistungen bis 31. März 2016.
* @nicht-modelliert 10008147/p671/abs4/satz2: Vorlage des Evaluierungsberichts.
* @nicht-modelliert 10008147/p671/abs5: Rückwirkungsermächtigung für Verordnungen zum 1. Jänner 2013.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 671 Abs 3 ASVG (Berufskrankheiten-Altfälle) | `asvg_altfall_erfasst`, `asvg_altfall_beginn`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Berufskrankheit671

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 671 Abs 3: Erfasst die Altfallregel den Fall? `erstDurchNovelle`: die Krankheit gilt erst auf Grund der Novelle BGBl I
    Nr 123/2012 als Berufskrankheit; `leidetAm2013`: die versicherte Person litt am 1. Jänner 2013 daran; `davorGestorben`: sie ist
    vorher daran gestorben. `none`: Die Übergangsregel ist nicht einschlägig; ob Leistungen nach den allgemeinen Regeln gebühren, sagt
    das nicht.
    @key 10008147/p671/abs3 -/
def erfasst (erstDurchNovelle : Wertung) (leidetAm2013 davorGestorben : Bool) (versicherungsfall : Datum) : Option Wertung :=
  if (leidetAm2013 || davorGestorben) && Datum.lt ⟨1955, 12, 31⟩ versicherungsfall then
    match erstDurchNovelle with
    | ja => some ja
    | nein => none
    | .offen => some .offen
  else none

theorem asvg_altfall_erfasst :
    erfasst ja true false ⟨1956, 1, 1⟩ = some ja ∧ erfasst ja true false ⟨1955, 12, 31⟩ = none ∧
    erfasst ja false true ⟨1990, 1, 1⟩ = some ja ∧ erfasst ja false false ⟨1990, 1, 1⟩ = none ∧
    erfasst nein true false ⟨1990, 1, 1⟩ = none ∧ erfasst offen true false ⟨1990, 1, 1⟩ = some offen := by decide

/-- § 671 Abs 3: der früheste Tag, ab dem die Leistungen gebühren: bei Antrag bis Ende 2014 der 1. Jänner 2013, sonst der Tag der
    Antragstellung.
    @key 10008147/p671/abs3 -/
def fruehesterBeginn (antrag : Datum) : Datum :=
  if antrag.le ⟨2014, 12, 31⟩ then ⟨2013, 1, 1⟩ else antrag

theorem asvg_altfall_beginn :
    fruehesterBeginn ⟨2014, 12, 31⟩ = ⟨2013, 1, 1⟩ ∧ fruehesterBeginn ⟨2015, 1, 1⟩ = ⟨2015, 1, 1⟩ ∧
    fruehesterBeginn ⟨2027, 3, 8⟩ = ⟨2027, 3, 8⟩ := by decide

end AustrianLawLean.ASVG.Berufskrankheit671
