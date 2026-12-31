import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Unfallverhütung und vorbeugende Maßnahmen (§§ 185 bis 188b ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 185 (`NOR12093675`), § 186 (`NOR40203996`), § 187 (`NOR12093677`), § 188 (`NOR12093678`), § 188a (`NOR12093679`), § 188b (`NOR40196123`).

Zitate:
* **§ 185 ASVG:**
  * § 185: „Die Träger der Unfallversicherung treffen nach Maßgabe der folgenden Bestimmungen Vorsorge für die Verhütung von Arbeitsunfällen und Berufskrankheiten (Unfallverhütung) sowie für eine wirksame erste Hilfe.“
* **§ 186 ASVG:**
  * § 186 Abs 1 Satz 1: „Mittel der Unfallverhütung und der Vorsorge für eine erste Hilfeleistung sind insbesondere:“
  * § 186 Abs 1 Z 1: „die Werbung für den Gedanken der Unfallverhütung;“
  * § 186 Abs 1 Z 2: „die Beratung und Schulung der Dienstgeber und Dienstnehmer sowie sonstiger an der Unfallverhütung interessierter Personen und Einrichtungen;“
  * § 186 Abs 1 Z 3: „die Zusammenarbeit mit den Betrieben (Anstalten, Einrichtungen, Hochschulen, Schulen und dergleichen) zum Zwecke der Einhaltung der der Unfallverhütung dienenden Vorschriften und Anordnungen;“
  * § 186 Abs 1 Z 4: „die Forschung über die Ursachen der Arbeitsunfälle und Berufskrankheiten und ihre Auswertung für Zwecke der Verhütung;“
  * § 186 Abs 1 Z 5: „die vorbeugende Betreuung der von Berufskrankheiten bedrohten Versicherten;“
  * § 186 Abs 1 Z 6: „die Zusammenarbeit mit Einrichtungen und Organisationen, zu deren Aufgaben der Transport von Verletzten (Erkrankten) gehört.“
  * § 186 Abs 2: „Die Verarbeitung personenbezogener Daten nach § 53 Abs. 9 ASchG für Zwecke der Forschung und Auswertung nach Abs. 1 Z 4 darf nur mit Einwilligung der betroffenen Arbeitnehmer/innen erfolgen.“
* **§ 187 ASVG:**
  * § 187 Abs 1: „Die Träger der Unfallversicherung haben einen Unfallverhütungsdienst einzurichten und die erforderlichen fachkundigen Organe zu bestellen.“
  * § 187 Abs 2 Satz 1: „Die fachkundigen Organe des Trägers der Unfallversicherung sind berechtigt, die Betriebe (Anstalten, Einrichtungen, Hochschulen, Schulen und dergleichen) zu betreten und zu besichtigen, sowie alle erforderlichen Auskünfte einzuholen.“
  * § 187 Abs 2 Satz 2: „Das Organ hat sich vor Beginn der Betriebsbesichtigung beim Betriebsinhaber oder seinem Beauftragten unter Hinweis auf seinen Auftrag zu melden.“
  * § 187 Abs 2 Satz 3: „Der Betriebsinhaber oder sein Beauftragter ist berechtigt und auf Verlangen des fachkundigen Organes verpflichtet, an der Betriebsbesichtigung teilzunehmen.“
* **§ 188 ASVG:**
  * § 188 Abs 1 Satz 1: „Die Träger der Unfallversicherung haben in Fragen, die mit der Unfallverhütung zusammenhängen, mit den zuständigen Behörden und den öffentlich-rechtlichen Interessenvertretungen der Dienstnehmer und der Dienstgeber zusammenzuarbeiten.“
  * § 188 Abs 1 Satz 2: „Sie sind vor der Erlassung oder Abänderung von Vorschriften, die der Unfallverhütung dienen, zu hören.“
  * § 188 Abs 2: „Hinsichtlich der Zusammenarbeit mit den Arbeitsinspektoraten und den Bergbehörden in Fragen der Unfallverhütung gelten die in Betracht kommenden gesetzlichen Bestimmungen über die Arbeitsinspektion.“
* **§ 188a ASVG:**
  * § 188a: „Zur Abwendung der Gefahr des Entstehens oder Wiederentstehens einer Berufskrankheit bei einem Versicherten kann der Versicherungsträger Leistungen der im § 189 Abs. 2 angeführten Art gewähren.“
* **§ 188b ASVG:**
  * § 188b: „Den Mitgliedern von freiwilligen Feuerwehren (Feuerwehrverbänden), die vom Österreichischen Bundesfeuerwehrverband der Allgemeinen Unfallversicherungsanstalt als Personen benannt werden und die einem besonderen Infektionsrisiko ausgesetzt sind, ist als vorbeugende Maßnahme die Impfung gegen Hepatitis A und B zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026, OGH (Justiz): § 188a (1 Treffer), § 186 (1 Treffer, RS0050191 zur Gutachtertätigkeit, nicht verwendet), §§ 185, 187, 188, 188b (0 Treffer unter diesen Normen). VwGH und VfGH nicht abgefragt.
* OGH **RS0084234** (9ObS7/87 u. a.): »Die Erbringung von Leistungen im Rahmen von vorbeugenden Maßnahmen nach dieser Gesetzesstelle ist in das Ermessen des Versicherungsträgers gestellt.«

## Spannungen

Keine festgestellt.

## Befunde

* Vorbeugende Leistungen gegen Berufskrankheiten sind eine Kann-Leistung; die Impfung gegen Hepatitis A und B für benannte Feuerwehrmitglieder mit besonderem Infektionsrisiko ist dagegen zu gewähren.

## Nicht modelliert

* @nicht-modelliert 10008147/p185/t1: Aufgabe der Träger (Rahmen).
* @nicht-modelliert 10008147/p186/abs1/satz1: Aufzählung der Mittel der Unfallverhütung, Aufgaben der Träger.
* @nicht-modelliert 10008147/p186/abs1/z1: Werbung, Aufgabe der Träger.
* @nicht-modelliert 10008147/p186/abs1/z2: Beratung und Schulung, Aufgabe der Träger.
* @nicht-modelliert 10008147/p186/abs1/z3: Zusammenarbeit mit Betrieben, Aufgabe der Träger.
* @nicht-modelliert 10008147/p186/abs1/z4: Forschung, Aufgabe der Träger.
* @nicht-modelliert 10008147/p186/abs1/z5: Betreuung Bedrohter, Aufgabe der Träger.
* @nicht-modelliert 10008147/p186/abs1/z6: Zusammenarbeit mit Transporteinrichtungen, Aufgabe der Träger.
* @nicht-modelliert 10008147/p187/abs1: Organisation des Unfallverhütungsdienstes.
* @nicht-modelliert 10008147/p187/abs2/satz1: Betretungs- und Auskunftsrecht der fachkundigen Organe ohne Voraussetzung, die sich rechnen ließe.
* @nicht-modelliert 10008147/p187/abs2/satz2: Meldung des Organs vor der Besichtigung, Amtspflicht des Trägers.
* @nicht-modelliert 10008147/p187/abs2/satz4: Anmerkung zur Aufhebung eines Absatzes.
* @nicht-modelliert 10008147/p188/abs1/satz1: Zusammenarbeit mit Behörden und Interessenvertretungen.
* @nicht-modelliert 10008147/p188/abs1/satz2: Anhörungsrecht der Träger vor Verhütungsvorschriften.
* @nicht-modelliert 10008147/p188/abs2: Verweis auf die Arbeitsinspektion.

**Annahmen:** Die Fassungen der §§ 186 und 188b gelten ab 25. 5. 2018 bzw. 2. 8. 2017; davor keine Antwort. § 188a gilt ab 1. 1. 1973.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 185 bis 188b ASVG, OGH RS0084234 | `asvg_datenverarbeitung_ohne_einwilligung`, `asvg_vorbeugung_kann`, `asvg_impfung_pflicht`

namespace AustrianLawLean.ASVG.Unfallverhuetung185

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Ergebnis einer Befugnis oder Pflicht. -/
inductive Stand where
  | pflicht
  | kann
  | ausgeschlossen
  /-- Diese Vorschrift gibt keinen Anspruch. -/
  | keinAnspruch
  | offen
  deriving DecidableEq, Repr

/-- § 186 Abs 2: Forschungs- und Auswertungsverarbeitung der Daten nach § 53 Abs 9 ASchG darf nur
    mit Einwilligung erfolgen. Ohne Einwilligung ausgeschlossen, mit Einwilligung sagt der Satz
    allein nichts (notwendige Bedingung).
    @key 10008147/p186/abs2 -/
def forschungsdaten (stichtag : Datum) (einwilligung : Bool) : Stand :=
  if Datum.lt stichtag ⟨2018, 5, 25⟩ then .offen
  else if einwilligung then .offen else .ausgeschlossen

theorem asvg_datenverarbeitung_ohne_einwilligung :
    forschungsdaten ⟨2026, 1, 1⟩ false = .ausgeschlossen ∧
    forschungsdaten ⟨2026, 1, 1⟩ true = .offen ∧
    forschungsdaten ⟨2018, 5, 24⟩ false = .offen ∧
    forschungsdaten ⟨2018, 5, 25⟩ false = .ausgeschlossen := by decide

/-- § 187 Abs 2 Satz 3: Der Betriebsinhaber oder sein Beauftragter darf an der Besichtigung
    teilnehmen und muss es auf Verlangen des Organs.
    @key 10008147/p187/abs2/satz3 -/
def teilnahmeBetriebsinhaber (verlangt : Bool) : Stand :=
  if verlangt then .pflicht else .kann

theorem asvg_teilnahme_auf_verlangen :
    teilnahmeBetriebsinhaber true = .pflicht ∧ teilnahmeBetriebsinhaber false = .kann := by decide

/-- § 188a: Zur Abwendung der Gefahr des Entstehens oder Wiederentstehens einer Berufskrankheit
    (`gefahr`) bei einem Versicherten kann der Träger Leistungen der in § 189 Abs 2 genannten Art
    gewähren (Ermessen, RS0084234).
    @key 10008147/p188a/t1 -/
def vorbeugung (stichtag : Datum) (versichert artNach189 : Bool) (gefahr : Wertung := .offen) : Stand :=
  if Datum.lt stichtag ⟨1973, 1, 1⟩ then .offen
  else if versichert && artNach189 then
    match gefahr with
    | .ja => .kann
    | .nein => .keinAnspruch
    | .offen => .offen
  else .keinAnspruch

theorem asvg_vorbeugung_kann :
    vorbeugung ⟨2026, 1, 1⟩ true true .ja = .kann ∧
    vorbeugung ⟨2026, 1, 1⟩ true true .nein = .keinAnspruch ∧
    vorbeugung ⟨2026, 1, 1⟩ true true = .offen ∧
    vorbeugung ⟨2026, 1, 1⟩ false true .ja = .keinAnspruch ∧
    vorbeugung ⟨2026, 1, 1⟩ true false .ja = .keinAnspruch ∧
    vorbeugung ⟨1972, 12, 31⟩ true true .ja = .offen ∧
    vorbeugung ⟨1973, 1, 1⟩ true true .ja = .kann := by decide

/-- § 188b: Mitgliedern freiwilliger Feuerwehren (Feuerwehrverbände), die vom Österreichischen
    Bundesfeuerwehrverband der AUVA benannt werden und einem besonderen Infektionsrisiko ausgesetzt
    sind, ist die Impfung gegen Hepatitis A und B zu gewähren. Fehlt eine Voraussetzung, gibt § 188b
    keinen Anspruch.
    @key 10008147/p188b/t1 -/
def impfung (stichtag : Datum) (mitglied benannt : Bool) (risiko : Wertung := .offen) : Stand :=
  if Datum.lt stichtag ⟨2017, 8, 2⟩ then .offen
  else if mitglied && benannt then
    match risiko with
    | .ja => .pflicht
    | .nein => .keinAnspruch
    | .offen => .offen
  else .keinAnspruch

theorem asvg_impfung_pflicht :
    impfung ⟨2026, 1, 1⟩ true true .ja = .pflicht ∧
    impfung ⟨2026, 1, 1⟩ true true .nein = .keinAnspruch ∧
    impfung ⟨2026, 1, 1⟩ true true = .offen ∧
    impfung ⟨2026, 1, 1⟩ true false .ja = .keinAnspruch ∧
    impfung ⟨2026, 1, 1⟩ false true .ja = .keinAnspruch ∧
    impfung ⟨2017, 8, 1⟩ true true .ja = .offen ∧
    impfung ⟨2017, 8, 2⟩ true true .ja = .pflicht := by decide

end AustrianLawLean.ASVG.Unfallverhuetung185
