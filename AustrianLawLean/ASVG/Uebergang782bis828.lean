import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsregeln §§ 782 und 817 ASVG und Zuordnung der §§ 774 bis 828 und Anlagen 2 bis 12

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 782 (`NOR40251094`), § 817 (`NOR40275011`).
Zur Zuordnung gelesen sind die §§ 774 bis 828 und die Anlagen 2 bis 12; § 826 liefert das RIS nicht. BGBl. I Nr. 145/2026 ist kundgemacht, im RIS aber
noch nicht eingearbeitet; keine hier gerechnete Stelle ist nach dem gelesenen Stand davon betroffen (nicht an der Kundmachung geprüft).

Zitate:
* **§ 782 Abs 2 Satz 1 ASVG:** „ist auch auf Pensionen aus eigener Pensionsversicherung mit einem Stichtag vor dem 1. Juli 2023 anzuwenden, wenn bei dieser Leistung eine Verminderung nach § 261 Abs. 4 dieses Bundesgesetzes bzw. nach den §§ 5 Abs. 2 und 25 Abs. 5 APG festgestellt wurde.“
* **§ 782 Abs 2 Satz 3 ASVG:** „Die Rechtskraft bereits ergangener Entscheidungen steht dem nicht entgegen.“
* **§ 817 Abs 2 ASVG:** „gebührt diese Leistung ab 1. Jänner 2025, wenn der Antrag bis zum 31. Dezember 2026 gestellt wird, sonst ab dem auf die Antragstellung folgenden Monatsersten.“
* **§ 817 Abs 3 Satz 2 ASVG:** „Eine sich daraus ergebende Erhöhung der Leistungsansprüche gebührt ab 1. Jänner 2025, wenn der Antrag bis 31. Dezember 2026 gestellt wird, sonst ab dem der Antragstellung folgenden Monatsersten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (RIS Justiz, Rechtssätze unter der Norm), abgefragt am 30. Dezember 2026: §§ 782 und 817 je 0 Treffer. Volltextsuche, VwGH und VfGH nicht abgefragt.

## Befunde

* **Antragsfrist mit Rückwirkung (`asvg_817_beginn`):** Ein Antrag bis 31. Dezember 2026 wirkt auf 1. Jänner 2025 zurück, ein späterer erst ab dem folgenden Monatsersten.

## Annahmen und Lesarten

* Der 31. Dezember 2026 ist ein Donnerstag; ob eine Frist über Feiertage rückt, stellt sich nicht.
* § 782 Abs 2 erfasst Pensionen aus eigener Versicherung mit Stichtag vor dem 1. Juli 2023 und festgestellter Verminderung, sowie die daraus abgeleiteten
  Hinterbliebenenpensionen. Sonst sagt der Satz nichts (`offen`).
* § 817 Abs 2 und 3: Ob die Person erst auf Grund der neuen Fassung des § 502 Abs 5 einen Anspruch hat oder einen bestehenden erhöht bekommt, ist Voraussetzung, die
  der Aufrufer prüft; die Fassung des § 502 rechnet `ASVG.NsVerfolgte500`.

## Nicht modelliert

* @nicht-modelliert 10008147/p774/t1/satz1: Inkrafttreten der §§ 108, 108i und 108k mit 1. Oktober 2022; die erste Anpassung steht in `ASVG.Zuschlaege113`.
* @nicht-modelliert 10008147/p777/t1: Inkrafttreten des § 293 Abs 1 und 2 mit 1. Jänner 2023; die Richtsätze folgen heute aus späteren Anpassungen.
* @nicht-modelliert 10008147/p778/t1: Befristete Sonderregeln zur Pandemie (§§ 742a, 742c), außer Kraft mit 30. Juni 2023.
* @nicht-modelliert 10008147/p779/abs1/satz1: Einleitung der Liste der Inkrafttretensdaten.
* @nicht-modelliert 10008147/p779/abs1/z1-2: Inkrafttreten der §§ 421, 423 (Verwaltungskörper) und rückwirkend § 772a Abs 4.
* @nicht-modelliert 10008147/p779/abs2: Außerkrafttreten des § 420 Abs 6 Z 5 (Organisation) mit Ende 2022.
* @nicht-modelliert 10008147/p779/abs3: Nachweis einer Informationsveranstaltung durch Versicherungsvertreter bis Ende 2023; Frist abgelaufen.
* @nicht-modelliert 10008147/p780/t1/satz1: Einleitung der Inkrafttretensliste.
* @nicht-modelliert 10008147/p780/z1-2: Inkrafttreten der §§ 18a Abs 2 und 18b Abs 1a (1. Jänner 2023) und rückwirkend der §§ 30c Abs 1a, 460e (Datenschutz).
* @nicht-modelliert 10008147/p781/t1: Inkrafttreten des § 49 Abs 3 Z 28 mit 1. Jänner 2023.
* @nicht-modelliert 10008147/p782/abs1: Inkrafttreten des § 617 Abs 11 und 13 mit 1. Juli 2023.
* @nicht-modelliert 10008147/p783/abs1: Rückwirkendes Inkrafttreten der Berechnung der Direktzahlung 2023 (`OFG.Einmalzahlungen`).
* @nicht-modelliert 10008147/p783/abs2: Nachzahlung zum 30. Juni 2023 durch die auszahlende Stelle; Termin abgelaufen.
* @nicht-modelliert 10008147/p784/t1: § 342 Abs 3 gilt für ab 1. August 2023 eingeleitete Auswahlverfahren der Vertragsärzte; Verfahren der Träger.
* @nicht-modelliert 10008147/p785/abs1-2: Außerkrafttreten des § 741 (Schutzausrüstung) und Kostenersatz bis Ende 2023.
* @nicht-modelliert 10008147/p785/abs3/satz1-2: Verfügung der Interessenvertretungen über überschüssige Schutzausrüstung und Meldung an die ÖGK.
* @nicht-modelliert 10008147/p786/abs1-3: Befristungen der Pandemieregeln, alle abgelaufen.
* @nicht-modelliert 10008147/p786/abs2a: Befristung des § 742c bis 31. Jänner 2024, abgelaufen.
* @nicht-modelliert 10008147/p786/abs4: Außerkrafttreten der §§ 735, 742a, 748, 750 und weiterer Pandemieregeln mit 30. Juni 2023.
* @nicht-modelliert 10008147/p786/abs5/satz1-2: Vorlagefristen der Träger für den Kostenersatz durch den Bund.
* @nicht-modelliert 10008147/p787/t1: Inkrafttreten des § 31a Abs 4 Z 6 und 7 (30. Juni 2023).
* @nicht-modelliert 10008147/p788/abs1: Inkrafttreten des § 350 Abs 1 und 1a mit 1. Jänner 2024.
* @nicht-modelliert 10008147/p789/t1: Inkrafttreten des § 49 Abs 3 Z 26b mit 1. Jänner 2024.
* @nicht-modelliert 10008147/p791/abs1: Inkrafttreten (klinisch-psychologische Behandlung) mit 1. Jänner 2024.
* @nicht-modelliert 10008147/p791/abs2/satz1-2: Evaluierungsauftrag an den Dachverband mit Bericht bis 30. September 2025.
* @nicht-modelliert 10008147/p793/t1: Inkrafttreten des 8. Unterabschnitts Abschnitt V.
* @nicht-modelliert 10008147/p794/abs1: Inkrafttreten der §§ 54b und 261c Abs 1 mit 1. Jänner 2024.
* @nicht-modelliert 10008147/p794/abs2: Rückwirkende Verrechnung der Beitragsübernahme zwischen Bund und Trägern.
* @nicht-modelliert 10008147/p794/abs3: § 54b (Beitragsübernahme durch den Bund) außer Kraft seit 1. Jänner 2026.
* @nicht-modelliert 10008147/p794/abs4/satz1-2: Evaluierung der Beitragsübernahme und Bericht an den Nationalrat.
* @nicht-modelliert 10008147/p795/abs1-2: Inkrafttreten der Gesamtvertragsregeln mit 1. Jänner 2024 und des § 31a Abs 7a mit 1. Jänner 2026.
* @nicht-modelliert 10008147/p795/abs4: Außerkrafttreten der §§ 339, 342 Abs 2b, 2c, 343 Abs 1b, 1c mit Ende 2023.
* @nicht-modelliert 10008147/p795/abs5: Abschlusspflicht der ÖGK für einen bundesweiten Gesamtvertrag (Organisation).
* @nicht-modelliert 10008147/p795/abs6/satz1-3: Weitergeltung der Stellenpläne bis längstens Ende 2025 (Vertragsärzteplanung der Träger).
* @nicht-modelliert 10008147/p796/abs1/satz1: Ermächtigung zur Verfügung über Impfstoffe und Bedarfsmaterial des Bundes bis 31. März 2027.
* @nicht-modelliert 10008147/p796/abs1/z1-2: Verteilung im Inland (Verfügung des Bundes).
* @nicht-modelliert 10008147/p796/abs1/z3/satz1: Verfügung an das Ausland, soweit der Inlandsbedarf gedeckt ist (Bund).
* @nicht-modelliert 10008147/p796/abs1/z3/lita: Übereignung von Impfstoffen an Organisationen und Staaten (Bund).
* @nicht-modelliert 10008147/p796/abs1/z3/litb: Übertragung von Bedarfsmaterialien (Bund).
* @nicht-modelliert 10008147/p796/abs2: Verfügung über COVID-19-Arzneimittel des Bundes bis Ende 2025.
* @nicht-modelliert 10008147/p797/abs1: Inkrafttreten der §§ 31a Abs 9, 9a, 12, 545 Abs 12 mit 1. April 2024.
* @nicht-modelliert 10008147/p797/abs2/satz1-2: Außerkrafttreten und Weitergeltung der Verträge des Dachverbandes mit Passbehörden (Organisation).
* @nicht-modelliert 10008147/p797/abs3: Inkrafttreten des § 113 Abs 1 und 2; siehe `ASVG.Zuschlaege113`.
* @nicht-modelliert 10008147/p799/abs1/satz1: Einleitung der Inkrafttretensliste.
* @nicht-modelliert 10008147/p799/abs1/z1-3: Inkrafttretensdaten (§§ 86, 99, 258; 49, 100; 444, 449, 538z).
* @nicht-modelliert 10008147/p799/abs2: Erstreckt § 86 Abs 3 Z 1 dritter Satz auf ältere Versicherungsfälle; `ASVG.Pensionsanfall86` schließt keinen Versicherungsfall nach dem Tag aus und nimmt den Fristbeginn als Eingabe.
* @nicht-modelliert 10008147/p800/abs2/satz1: Antragsfrist 30. Juni 2025 für Sonderwochengeld aus Zeiten vor der Kundmachung; abgelaufen.
* @nicht-modelliert 10008147/p800/abs2/satz2: Ruhen des rückwirkenden Sonderwochengeldes bei Entgeltfortzahlung; betrifft nur Anträge nach Satz 1, deren Frist abgelaufen ist.
* @nicht-modelliert 10008147/p800/abs3: Rückwirkendes Inkrafttreten des § 162 Abs 3 lit c mit 1. November 2023.
* @nicht-modelliert 10008147/p801/abs1: Inkrafttreten des § 31d Abs 3.
* @nicht-modelliert 10008147/p802/abs1-3: Inkrafttreten (§§ 786 Abs 3, 5; 747 Abs 2a; 158 Abs 6).
* @nicht-modelliert 10008147/p803/abs1/satz1: Einleitung der Inkrafttretensliste.
* @nicht-modelliert 10008147/p803/abs1/z1-2: Inkrafttretensdaten.
* @nicht-modelliert 10008147/p803/abs1/z4-8: Rückwirkende Inkrafttretensdaten (§§ 70a, 430, 27 und weitere).
* @nicht-modelliert 10008147/p803/abs2: Außerkrafttreten des § 19 Abs 1 Z 3 und 4.
* @nicht-modelliert 10008147/p804/t1: Inkrafttreten des § 111a Abs 1 am 1. September 2024.
* @nicht-modelliert 10008147/p805/t1: Inkrafttreten des § 292 Abs 4 lit o mit 1. Jänner 2025.
* @nicht-modelliert 10008147/p806/t1: Inkrafttreten der §§ 49 Abs 3 Z 31 und 175 Abs 1a, 1b.
* @nicht-modelliert 10008147/p808/abs1: Inkrafttreten des § 435 (Organisation) mit 1. November 2024.
* @nicht-modelliert 10008147/p808/abs2/satz1-2: Inkrafttreten der §§ 135 Abs 1 Z 3 und 349 Abs 2; der zweite Satz ist eine Aufhebungsanmerkung.
* @nicht-modelliert 10008147/p810/abs1/satz1: Einleitung der Inkrafttretensliste.
* @nicht-modelliert 10008147/p810/abs1/z1-2: Inkrafttretensdaten.
* @nicht-modelliert 10008147/p810/abs2/satz1: Einleitung der Außerkrafttretensliste.
* @nicht-modelliert 10008147/p810/abs2/z1-2: Außerkrafttretensdaten.
* @nicht-modelliert 10008147/p810/abs4: Kein e-card Service-Entgelt von Pensionsbeziehenden für 2026 (ein dennoch einbehaltenes ist zu Unrecht eingehoben); das Modell rechnet das Entgelt erst ab 2027 (`ASVG.Beitraege31c73`) und gibt für 2026 keine Auskunft.
* @nicht-modelliert 10008147/p811/t1: Inkrafttreten im Zuge des Informationsfreiheitsgesetzes.
* @nicht-modelliert 10008147/p812/abs1-2: Inkrafttreten (§ 79b und mehrere Pensions- und Wiedereingliederungsregeln mit 1. Jänner 2026).
* @nicht-modelliert 10008147/p813/abs1-2: Inkrafttreten der §§ 31a und 31d.
* @nicht-modelliert 10008147/p816/abs1: Inkrafttreten der §§ 42 Abs 3 und 44 Abs 3 mit 1. Jänner 2026.
* @nicht-modelliert 10008147/p817/abs1: Inkrafttreten des § 502 Abs 5 mit 1. Jänner 2026.
* @nicht-modelliert 10008147/p818/abs1-4: Kürzung und Zahlung der Überweisungen zwischen Pensionsversicherung und Bund bis 2030; kein Anspruch Versicherter.
* @nicht-modelliert 10008147/p819/abs1-2: Inkrafttreten (§§ 16, 51d, 92, 123, 254 und weitere) mit 1. Jänner 2026 und Außerkrafttreten des § 123 Abs 7a.
* @nicht-modelliert 10008147/p821/t1: Inkrafttreten der §§ 11, 35a, 42c, 65, 67a mit 1. Jänner 2026.
* @nicht-modelliert 10008147/p822/abs1: Inkrafttreten zahlreicher Änderungen nach der Kundmachung.
* @nicht-modelliert 10008147/p822/abs2: Außerkrafttreten der §§ 8 Abs 1 Z 1 lit b, 31c Abs 2 Z 2 und 718 Abs 16.
* @nicht-modelliert 10008147/p822/abs3: § 424 Abs 2 (Geldstrafen gegen Versicherungsvertreter, Organisation) für nach dem 1. Jänner 2026 verhängte Strafen.
* @nicht-modelliert 10008147/p810/abs3: Keine Aufwertung der Geringfügigkeitsgrenze 2026; gerechnet in `ASVG.Pflichtversicherung.grenze2026`.
* @nicht-modelliert 10008147/p824/abs2: Inkrafttreten mit 1. Jänner 2027; die Folgen stehen in den Modulen zu den geänderten Bestimmungen.
* @nicht-modelliert 10008147/p824/abs2a: Keine Aufwertung der Geringfügigkeitsgrenze 2027; gerechnet in `ASVG.Pflichtversicherung.grenze2027`.
* @nicht-modelliert 10008147/p824/abs1: Inkrafttreten der §§ 31c, 42c, 300.
* @nicht-modelliert 10008147/p825/t1: Inkrafttreten des § 307g Abs 3a mit 1. September 2026.
* @nicht-modelliert 10008147/p827/t1: Inkrafttreten des § 32b Abs 2 mit 1. Jänner 2027; die Datumsweiche steht in `ASVG.Ecard31a`.
* Der zweite § 828 (zu BGBl. I Nr. 96/2026) setzt nur § 89 Abs 7, eine Mitteilungspflicht zwischen Behörden (`ASVG.Ruhen89`), mit 1. November 2026 in Kraft.
  Er ist nicht als Stelle geführt, weil die Gesetzesseite zwei Paragrafen gleicher Nummer nicht getrennt zählt.
* @nicht-modelliert 10008147/anl2/t1: Tabelle der Beitragsgrundlagen alter Beitrags- und Gehaltsklassen (Zeiten bis 1951); Zahlenkatalog für die Träger.
* @nicht-modelliert 10008147/anl3/t1/satz1-4: Tabelle der Höherversicherungsbeiträge alter Klassen; Zahlenkatalog.
* @nicht-modelliert 10008147/anl4/t1: Tabelle alter Beitragsklassen mit Eurowerten; Zahlenkatalog.
* @nicht-modelliert 10008147/anl6/t1: Aufwertungsfaktoren alter Renten nach Anfallsjahr; Zahlenkatalog.
* @nicht-modelliert 10008147/anl7/t1: Höchstbeträge alter Renten nach Anfallsjahr; Zahlenkatalog.
* @nicht-modelliert 10008147/anl8/t1: Aufwertungsfaktoren nach Jahr des Versicherungsfalles bis 1959; Zahlenkatalog.
* @nicht-modelliert 10008147/anl9/t1/satz1: Katalog der wesentlich bergmännischen Arbeiten (Einleitung); die Einordnung ist Eingabe der Knappschaftsregeln.
* @nicht-modelliert 10008147/anl9/z1: Arbeitsarten des Katalogs.
* @nicht-modelliert 10008147/anl9/z2: Arbeitsarten des Katalogs.
* @nicht-modelliert 10008147/anl9/z4: Arbeitsarten des Katalogs.
* @nicht-modelliert 10008147/anl9/z5: Arbeitsarten des Katalogs.
* @nicht-modelliert 10008147/anl9/z6: Arbeitsarten des Katalogs.
* @nicht-modelliert 10008147/anl9/z7: Arbeitsarten des Katalogs.
* @nicht-modelliert 10008147/anl9/z8: Arbeitsarten des Katalogs.
* @nicht-modelliert 10008147/anl9/z3/satz1-2: Arbeitsarten des Katalogs.
* @nicht-modelliert 10008147/anl10/t1/satz1-3: Katalog der Tätigkeiten für das Bergmannstreuegeld; `ASVG.Knappschaft275` nimmt die Hauertätigkeit als Eingabe.
* @nicht-modelliert 10008147/anl10/z1: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z1/lita: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z1/litb: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z1/litc: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z1/litd: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z1/satz1: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z2: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z2/lita: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z2/litb: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z2/satz1: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z3: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z3/lita: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z3/litb: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z3/litc: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z3/litd/satz1: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z3/litd/satz2: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl10/z3/satz1: Tätigkeiten des Katalogs.
* @nicht-modelliert 10008147/anl11/t1/satz1: Katalog gleichgestellter Dienstverhältnisse (Einleitung).
* @nicht-modelliert 10008147/anl11/z1: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z2: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z3: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z4: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z5: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z6: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z7: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z8: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z9: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z10: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z12: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z13: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z14: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z15: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl11/z11/satz1-3: Personengruppen mit gleichgestelltem Dienstverhältnis.
* @nicht-modelliert 10008147/anl12/t1: Statistiktabelle der Referenzlebenserwartung; keine Folge für einzelne Personen.

## Mutationstest

`tools/mutiere.py`, 30. Dezember 2026: 36 Mutanten, 35 gültig, alle getötet. `asvg_782_auch_rechtskraeftig` hat keinen Mutanten, der ihn bricht:
Er hält nur fest, dass die Rechtskraft nicht gelesen wird.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 782 und 817 ASVG (Übergangsregeln zur Frauenpension und zu NS-Verfolgten) | `asvg_782_beispiele`, `asvg_817_beginn`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Uebergang782bis828

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Pension, auf die § 782 Abs 2 angewendet werden soll. -/
structure Pension782 where
  /-- Pension aus eigener Pensionsversicherung. -/
  eigene : Bool
  stichtag : Datum
  /-- Verminderung nach § 261 Abs 4 ASVG bzw §§ 5 Abs 2 und 25 Abs 5 APG festgestellt. -/
  verminderungFestgestellt : Wertung
  /-- Hinterbliebenenpension, die sich aus einer solchen Leistung ableitet. -/
  abgeleitetVonSolcher : Wertung
  /-- Über die Verminderung ist schon rechtskräftig entschieden. -/
  rechtskraeftigEntschieden : Bool

/-- § 782 Abs 2: Ist § 617 Abs 11 in der Fassung BGBl I Nr 11/2023 auch auf diese Pension anzuwenden? Eigene Pension mit Stichtag vor dem 1. Juli 2023
    und festgestellter Verminderung, oder die abgeleitete Hinterbliebenenpension; die Rechtskraft steht nicht entgegen. Sonst `offen` (der Satz sagt
    nichts, für Stichtage ab dem 1. Juli 2023 gilt die Neufassung nach Abs 1).

    @key 10008147/p782/abs2/satz1
    @key 10008147/p782/abs2/satz2
    @key 10008147/p782/abs2/satz3 -/
def abs11AufAltePension (p : Pension782) : Wertung :=
  if oder (und (ofBool (p.eigene && p.stichtag.lt ⟨2023, 7, 1⟩)) p.verminderungFestgestellt) p.abgeleitetVonSolcher = ja then ja else offen

/-- Erster Monatserster nach dem Tag `t`. -/
def monatsersterNach (t : Datum) : Datum :=
  if t.monat = 12 then ⟨t.jahr + 1, 1, 1⟩ else ⟨t.jahr, t.monat + 1, 1⟩

/-- § 817 Abs 2 (Leistung erst durch die neue Fassung des § 502 Abs 5) und Abs 3 Satz 1 und 2 (Erhöhung bestehender Ansprüche): ab wann gebührt die
    Leistung oder Erhöhung bei Antrag am Tag `antrag`?

    @key 10008147/p817/abs2
    @key 10008147/p817/abs3/satz1
    @key 10008147/p817/abs3/satz2 -/
def beginn817 (antrag : Datum) : Datum :=
  if antrag.le ⟨2026, 12, 31⟩ then ⟨2025, 1, 1⟩ else monatsersterNach antrag

/-- Ausgewiesen (gilt durch Entfalten, die Eingabe wird nicht gelesen): Ob rechtskräftig entschieden ist, ändert an der Antwort nichts. -/
theorem asvg_782_auch_rechtskraeftig (p : Pension782) :
    abs11AufAltePension { p with rechtskraeftigEntschieden := true } = abs11AufAltePension { p with rechtskraeftigEntschieden := false } := rfl

/-- Beispiele zu § 782 Abs 2: der 30. Juni 2023 zählt, der 1. Juli nicht; die abgeleitete Pension zählt; fehlt die Verminderung, ist die Antwort offen. -/
theorem asvg_782_beispiele :
    abs11AufAltePension ⟨true, ⟨2023, 6, 30⟩, ja, nein, true⟩ = ja ∧ abs11AufAltePension ⟨true, ⟨2023, 7, 1⟩, ja, nein, false⟩ = offen ∧
    abs11AufAltePension ⟨true, ⟨2022, 1, 1⟩, nein, nein, false⟩ = offen ∧ abs11AufAltePension ⟨false, ⟨2022, 1, 1⟩, ja, ja, false⟩ = ja ∧
    abs11AufAltePension ⟨false, ⟨2022, 1, 1⟩, ja, offen, false⟩ = offen := by decide

/-- **Satz (Rückwirkung):** Antrag bis 31. Dezember 2026 wirkt auf 1. Jänner 2025; ab 1. Jänner 2027 ab dem folgenden Monatsersten. -/
theorem asvg_817_beginn :
    beginn817 ⟨2026, 12, 31⟩ = ⟨2025, 1, 1⟩ ∧ beginn817 ⟨2027, 1, 1⟩ = ⟨2027, 2, 1⟩ ∧ beginn817 ⟨2027, 1, 31⟩ = ⟨2027, 2, 1⟩ ∧
    beginn817 ⟨2027, 12, 15⟩ = ⟨2028, 1, 1⟩ ∧ beginn817 ⟨2025, 6, 1⟩ = ⟨2025, 1, 1⟩ := by decide

end AustrianLawLean.ASVG.Uebergang782bis828
