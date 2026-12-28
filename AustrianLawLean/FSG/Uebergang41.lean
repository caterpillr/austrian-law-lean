import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsbestimmungen, die heute noch wirken (§§ 41, 41b, 43 FSG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. FSG (Gesetzesnummer `10012723`): § 41 (`NOR40277419`),
§ 41b (`NOR40222674`, außer Kraft), § 43 (`NOR40277420`).

Zitate:
* **§ 41 Abs 14 Sätze 3 und 4 FSG:** „Berechtigungen gemäß § 2 Abs. 1a, die vor dem 1. März 2022 erteilt
  worden sind, bleiben im ursprünglichen Berechtigungsumfang aufrecht. Dies gilt auch dann, wenn ein neuer
  Führerschein ohne Code 120 ausgestellt wird.“
* **§ 41 Abs 16 Sätze 1 und 2 FSG:** „Lenkberechtigungen für die Klassen C(C1), CE(C1E), D(D1) und DE(D1E),
  die gemäß § 17a Abs. 2 vor dem 1. September 2026 auf eine Dauer von weniger als fünf Jahre erteilt wurden,
  enden zum vorgesehenen Zeitpunkt. Für die Verlängerung dieser Lenkberechtigungsklassen ist ein ärztliches
  Gutachten gemäß § 8 erforderlich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Der alte Umfang einer vor dem 1. März 2022 erteilten Berechtigung nach § 2 Abs 1a bleibt, auch wenn auf
  dem neuen Führerschein der Code 120 fehlt (`fsg_code120_stichtag`).

## Nicht modelliert

* @nicht-modelliert 10012723/p41/abs1: Verfahren, die beim Inkrafttreten 1997 anhängig waren.
* @nicht-modelliert 10012723/p41/abs1a: Verfahren, die beim Verwaltungsreformgesetz 2001 anhängig waren.
* @nicht-modelliert 10012723/p41/abs2: Ermächtigte Einrichtungen beim Inkrafttreten, Frist 1999 abgelaufen.
* @nicht-modelliert 10012723/p41/abs4: Zentralnachweis bis zur Einrichtung des Führerscheinregisters.
* @nicht-modelliert 10012723/p41/abs7: Bestätigungen nach § 79 KFG 1967.
* @nicht-modelliert 10012723/p41/abs8: Verfahren, die 2006 anhängig waren.
* @nicht-modelliert 10012723/p41/abs9: Mopedausweise 2009, die Fristen bis 1. September 2011 sind abgelaufen.
* @nicht-modelliert 10012723/p41/abs11: Bewilligungen und Anträge für Ausbildungsfahrten von 2013.
* @nicht-modelliert 10012723/p41/abs13: Anträge für die Klasse AM vor dem 1. März 2017.
* @nicht-modelliert 10012723/p41/abs14/satz1: Altes Recht für Delikte vor dem 1. September 2021.
* @nicht-modelliert 10012723/p41/abs15: Anhängige Verlängerungsverfahren von 2022.
* @nicht-modelliert 10012723/p41/abs16/satz3: Anhängige Verfahren vom 1. September 2026, Verfahrensrecht.
* @nicht-modelliert 10012723/p41b/abs2: Verordnungsermächtigung; § 41b ist außer Kraft (§ 43 Abs 30).
* @nicht-modelliert 10012723/p43/abs1: Inkrafttreten des Gesetzes.
* @nicht-modelliert 10012723/p43/abs2: Inkrafttreten.
* @nicht-modelliert 10012723/p43/abs3: Außerkrafttreten von Bestimmungen des KFG 1967.
* @nicht-modelliert 10012723/p43/abs4: Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs5: Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs6: Verordnungen vor dem Inkrafttreten.
* @nicht-modelliert 10012723/p43/abs7: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs8: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs9: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs10: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs11: Inkrafttreten der §§ 35 Abs 1 und 36 Abs 1 (2002) und Übergangsregel,
  nach der damals anhängige Verfahren nach der vorher geltenden Rechtslage weiterzuführen waren.
* @nicht-modelliert 10012723/p43/abs12: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs13: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs15: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs16: Inkrafttreten.
* @nicht-modelliert 10012723/p43/abs17: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs18: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs19: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs20: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs21: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs22: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs23: Inkrafttreten.
* @nicht-modelliert 10012723/p43/abs24: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs25: Inkrafttreten.
* @nicht-modelliert 10012723/p43/abs26: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs27: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs28: Rückwirkendes Inkrafttreten des § 41b.
* @nicht-modelliert 10012723/p43/abs29: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs30: Außerkrafttreten des § 41b.
* @nicht-modelliert 10012723/p43/abs31: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs32: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs33: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs34: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs35: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs36: Inkrafttreten und Außerkrafttreten.
* @nicht-modelliert 10012723/p43/abs14/satz1: Inkrafttreten.
* § 43 Abs 14 steht in `FSG/Vormerksystem`, die Fristberechnung für Taten vor dem 1. September 2021 (§ 41
  Abs 14 Satz 2) in `FSG/Entziehungsdauer26`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 41 Abs 14 Sätze 3 und 4 und Abs 16 FSG (Code 120, befristete C- und D-Klassen) | `fsg_code120_stichtag`, `fsg_kurz_befristet_stichtag`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Uebergang41

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Bleibt eine Berechtigung nach § 2 Abs 1a im ursprünglichen Umfang? Ja, wenn sie vor dem 1. März 2022
    erteilt wurde; ein neuer Führerschein ohne Code 120 ändert daran nichts. Für spätere Erteilungen gibt
    dieser Satz nichts (`offen`).
@key 10012723/p41/abs14/satz3
@key 10012723/p41/abs14/satz4 -/
def urspruenglicherUmfangBleibt (erteilt : Datum) : Wertung :=
  if erteilt.lt ⟨2022, 3, 1⟩ then .ja else .offen

theorem fsg_code120_stichtag :
    urspruenglicherUmfangBleibt ⟨2022, 2, 28⟩ = .ja ∧ urspruenglicherUmfangBleibt ⟨2022, 3, 1⟩ = .offen := by
  decide

/-- Endet eine befristete Berechtigung der Klassen C oder D zum vorgesehenen Zeitpunkt? Ja, wenn sie
    gemäß § 17a Abs 2 (`befristetNach17aAbs2`) vor dem 1. September 2026 für weniger als fünf Jahre (hier:
    Monate) erteilt wurde; für die
    Verlängerung ist dann ein ärztliches Gutachten nach § 8 nötig. Sonst sagt der Absatz nichts (`offen`).
@key 10012723/p41/abs16/satz1
@key 10012723/p41/abs16/satz2 -/
def befristungEndetWieVorgesehen (klasseCoderD befristetNach17aAbs2 : Bool) (erteilt : Datum)
    (befristungMonate : Nat) : Wertung :=
  if klasseCoderD && befristetNach17aAbs2 && erteilt.lt ⟨2026, 9, 1⟩ && decide (befristungMonate < 60) then .ja else .offen

theorem fsg_kurz_befristet_stichtag :
    befristungEndetWieVorgesehen true true ⟨2026, 8, 31⟩ 24 = .ja ∧
    befristungEndetWieVorgesehen true true ⟨2026, 9, 1⟩ 24 = .offen ∧
    befristungEndetWieVorgesehen true true ⟨2026, 8, 31⟩ 60 = .offen ∧
    befristungEndetWieVorgesehen true true ⟨2026, 8, 31⟩ 59 = .ja ∧
    befristungEndetWieVorgesehen false true ⟨2026, 8, 31⟩ 24 = .offen ∧
    befristungEndetWieVorgesehen true false ⟨2026, 8, 31⟩ 24 = .offen := by decide

end AustrianLawLean.FSG.Uebergang41
