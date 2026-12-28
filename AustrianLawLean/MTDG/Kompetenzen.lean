import AustrianLawLean.MTDG.Berechtigung
import AustrianLawLean.HebG.Pflichten

/-!
# Kompetenzbereiche, Verordnung von Arzneimitteln und Spezialisierung (§§ 4, 6, 7, 9, 10, 12, 13, 15, 16, 18, 19, 21, 22, 24, 43, 59 Abs 6, 60 Abs 1 und 2 MTD-Gesetz 2024)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, verglichen mit den Fassungen vom 1. September 2024 und 1. September 2025.
Bundesgesetz über die gehobenen medizinisch-therapeutisch-diagnostischen Gesundheitsberufe (MTD-Gesetz 2024), BGBl. I Nr. 100/2024,
Gesetzesnummer `20012653`. Dokumentnummern: § 4 (`NOR40264121`), § 6 (`NOR40264011`), § 7 (`NOR40264072`), § 9 (`NOR40264014`),
§ 10 (`NOR40264073`), § 12 (`NOR40264017`), § 13 (`NOR40264074`), § 15 (`NOR40264020`), § 16 (`NOR40264075`), § 18 (`NOR40264023`),
§ 19 (`NOR40264076`), § 21 (`NOR40264026`), § 22 (`NOR40264077`), § 24 (`NOR40264029`), § 43 (`NOR40264048`), § 59 (`NOR40264064`),
§ 60 (`NOR40264065`).

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 4 Abs 2 Z 3 MTD-Gesetz 2024:** „die Verabreichung von Arzneimitteln und die Anwendung von Medizinprodukten im Bereich des funktionsdiagnostischen Prozesses;“
* **§ 10 Abs 2 Z 5 MTD-Gesetz 2024:** „die Entwicklung, Mitentwicklung, Herstellung und Adaptierung von Hilfsmitteln, einschließlich Schienen, Heilbehelfen und Medizinprodukten bzw. assistierenden Technologien für jene Personen, die von dem/der Berufsangehörigen behandelt werden.“
* **§ 19 Abs 2 Z 5 MTD-Gesetz 2024:** „die Mitentwicklung und Anpassung von Hilfsmitteln für jene Personen, die von dem/der Berufsangehörigen behandelt werden.“
* **§ 22 Abs 2 Z 3 MTD-Gesetz 2024:** „die Verabreichung von Arzneimitteln, einschließlich der Anwendung von Kontrastmitteln und Radiopharmaka, sowie die Anwendung von Medizinprodukten;“
* **§ 6 Z 2 MTD-Gesetz 2024:** „welche Arzneimittel (einschließlich Verabreichungsform) und Medizinprodukte ohne ärztliche oder zahnärztliche Anordnung verordnen und verabreichen dürfen.“
* **§ 43 Abs 1 MTD-Gesetz 2024:** „im Mindestumfang von 60 ECTS-Anrechnungspunkte angeboten werden.“
* **§ 59 Abs 6 MTD-Gesetz 2024:** „dürfen bis 31. Dezember 2029 nach den vor Inkrafttreten dieses Bundesgesetzes geltenden Regelungen weiterhin durchgeführt und abgeschlossen werden.“
* **§ 60 Abs 2 MTD-Gesetz 2024:** „treten mit 1. September 2025 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. September 2024 (§ 60 Abs 1). Die Ziffern 4 der Kompetenzbereiche (Verordnung von Arzneimitteln und
Medizinprodukten) und die Verordnungsermächtigungen der §§ 6, 9, 12, 15, 18, 21 und 24 gelten erst seit 1. September 2025
(§ 60 Abs 2). Funktionen mit einem Tag geben für frühere Tage als den 1. September 2024 `none`; das MTD-Gesetz 1992 ist nicht modelliert.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (RIS, Justiz, VwGH, VfGH; Norm ‚MTD-Gesetz §2‘, Suchworte ‚MTD-Gesetz‘ und ‚MTD-Gesetz Anordnung‘).
Zu den Kompetenzbereichen des MTD-Gesetzes 2024 wurde kein Rechtssatz gefunden. RW0000477 (OLG Wien 7Ra54/10b, zum MTD-Gesetz 1992)
sieht die Anwendung von Kontrastmitteln im radiologisch-technischen Dienst nur in Zusammenarbeit mit einem anwesenden Arzt vor. Er
erging zum alten Gesetz; § 22 Abs 2 Z 3 nennt keine Anwesenheit. Der Rechtssatz wird nicht in die Funktionen übernommen.

## Befunde

* **Hilfsmittel: Ergotherapie mehr als Physiotherapie (`hilfsmittel_herstellen_nur_ergotherapie_genannt`):** Herstellung und Entwicklung
  von Hilfsmitteln nennt das Gesetz nur für die Ergotherapie, für die Physiotherapie nur Mitentwicklung und Anpassung. Daraus folgt
  kein Verbot; das Modell lässt das Ungenannte offen.
* **Ein Verweis in § 60 geht ins Leere (`verweis_orthoptik_ohne_folge`):** § 60 Abs 1 und 2 nennen in ihrer Aufzählung ‚16 Abs. 4 Z 4‘. § 16 hat nur zwei
  Absätze; gemeint ist offenbar § 16 Abs 2 Z 4 (so auch die Anmerkung der RIS-Fassung vom 1. September 2024). Nach dem Wortlaut wäre
  § 16 Abs 2 Z 4 schon seit 1. September 2024 in Kraft. Für die Antwort des Modells ändert das nichts, weil die Verordnungsermächtigung
  des § 18, auf die Z 4 verweist, jedenfalls erst seit 1. September 2025 gilt.

## Annahmen

Ob eine Verordnung nach §§ 6, 9, 12, 15, 18, 21 oder 24 ein bestimmtes Arzneimittel oder Medizinprodukt erfasst, ist eine Wertung des
Aufrufers (Voreinstellung `.offen`); ob eine solche Verordnung erlassen ist, wurde nicht geprüft. ‚Hiezu gehören‘ und
‚insbesondere‘ werden nicht als abschließende Liste gelesen: eine nicht genannte Tätigkeit ist `.offen`, nie `.nein`.

## Nicht modelliert

* @nicht-modelliert 20012653/p4/abs1: Umschreibung des Berufs (Katalog).
* @nicht-modelliert 20012653/p4/abs2/satz1: Einleitungssatz; die Ziffern sind zugeordnet.
* @nicht-modelliert 20012653/p7/abs1: Umschreibung des Berufs (Katalog).
* @nicht-modelliert 20012653/p7/abs2/satz1: Einleitungssatz; die Ziffern sind zugeordnet.
* @nicht-modelliert 20012653/p10/abs1: Umschreibung des Berufs (Katalog).
* @nicht-modelliert 20012653/p10/abs2/satz1: Einleitungssatz; die Ziffern sind zugeordnet.
* @nicht-modelliert 20012653/p13/abs1: Umschreibung des Berufs (Katalog).
* @nicht-modelliert 20012653/p13/abs2/satz1: Einleitungssatz; die Ziffern sind zugeordnet.
* @nicht-modelliert 20012653/p16/abs1: Umschreibung des Berufs (Katalog).
* @nicht-modelliert 20012653/p16/abs2/satz1: Einleitungssatz; die Ziffern sind zugeordnet.
* @nicht-modelliert 20012653/p19/abs1: Umschreibung des Berufs (Katalog).
* @nicht-modelliert 20012653/p19/abs2/satz1: Einleitungssatz; die Ziffern sind zugeordnet.
* @nicht-modelliert 20012653/p22/abs1: Umschreibung des Berufs (Katalog).
* @nicht-modelliert 20012653/p22/abs2/satz1: Einleitungssatz; die Ziffern sind zugeordnet.
* @nicht-modelliert 20012653/p43/abs2: Verordnungsermächtigung für die Spezialisierungen (Inhalt der Ausbildung).
* §§ 4, 7, 10, 13, 16, 19 und 22 Abs 1 (allgemeine Umschreibung des Berufs) und die Schritte des Berufsprozesses im Einzelnen (Katalog).
* § 25 (allgemeine Kompetenzen; Katalog, ihre Ausnahme von der Strafe steht in `MTDG/Vorbehalt.lean`).
* § 42 (Ausbildungen).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4, 6, 7, 9, 10, 12, 13, 15, 16, 18, 19, 21, 22, 24, 43, 59 Abs 6, 60 Abs 1 und 2 MTD-Gesetz 2024 | `hilfsmittel_herstellen_nur_ergotherapie_genannt`, `verweis_orthoptik_ohne_folge`

namespace AustrianLawLean.MTDG.Kompetenzen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)
open AustrianLawLean.MTDG.Berechtigung (Beruf)

/-- Inkrafttreten (§ 60 Abs 1). -/
def inkrafttreten : Datum := ⟨2024, 9, 1⟩

/-- Inkrafttreten der Verordnungsbefugnisse (§ 60 Abs 2). -/
def verordnungAb : Datum := ⟨2025, 9, 1⟩

/-! ## Die Ziffern der Kompetenzbereiche -/

/-- Die Arten von Tätigkeiten, die die Kompetenzbereiche (Abs 2 der §§ 4, 7, 10, 13, 16, 19 und 22) ausdrücklich nennen. -/
inductive Leistung where
  /-- Z 1: die Schritte im berufsspezifischen Prozess. -/
  | berufsprozess
  /-- Z 2: Mitwirkung an sowie Durchführung und Evaluierung von Assessments und Screeningverfahren. -/
  | assessmentScreening
  /-- Z 3: Verabreichung von Arzneimitteln. `funktionsdiagnostisch`: im Bereich des funktionsdiagnostischen Prozesses. -/
  | arzneimittelVerabreichen (funktionsdiagnostisch : Bool)
  /-- Z 3: Anwendung von Medizinprodukten. -/
  | medizinprodukteAnwenden (funktionsdiagnostisch : Bool)
  /-- § 22 Abs 2 Z 3: Anwendung von Kontrastmitteln und Radiopharmaka. -/
  | kontrastmittelRadiopharmaka
  /-- Z 5: Entwicklung von Hilfsmitteln für Personen, die man selbst behandelt. -/
  | hilfsmittelEntwickeln (fuerEigeneBehandelte : Bool)
  /-- Z 5: Mitentwicklung von Hilfsmitteln. -/
  | hilfsmittelMitentwickeln (fuerEigeneBehandelte : Bool)
  /-- Z 5: Herstellung von Hilfsmitteln. -/
  | hilfsmittelHerstellen (fuerEigeneBehandelte : Bool)
  /-- Z 5: Adaptierung (Ergotherapie) oder Anpassung (Physiotherapie) von Hilfsmitteln. -/
  | hilfsmittelAnpassen (fuerEigeneBehandelte : Bool)
  deriving DecidableEq, Repr

/-- Nennt der Kompetenzbereich des Berufs die Tätigkeit ausdrücklich? `false` heißt nur „nicht genannt“, nicht „verboten“.
@key 20012653/p4/abs2/z1
@key 20012653/p4/abs2/z2
@key 20012653/p4/abs2/z3
@key 20012653/p7/abs2/z1
@key 20012653/p7/abs2/z2
@key 20012653/p7/abs2/z3
@key 20012653/p10/abs2/z1
@key 20012653/p10/abs2/z2
@key 20012653/p10/abs2/z3
@key 20012653/p10/abs2/z5
@key 20012653/p13/abs2/z1
@key 20012653/p13/abs2/z2
@key 20012653/p13/abs2/z3
@key 20012653/p16/abs2/z1
@key 20012653/p16/abs2/z2
@key 20012653/p16/abs2/z3
@key 20012653/p19/abs2/z1
@key 20012653/p19/abs2/z2
@key 20012653/p19/abs2/z3
@key 20012653/p19/abs2/z5
@key 20012653/p22/abs2/z1
@key 20012653/p22/abs2/z2
@key 20012653/p22/abs2/z3 -/
def genannt : Beruf → Leistung → Bool
  | _, .berufsprozess => true
  | _, .assessmentScreening => true
  | .biomedizinischeAnalytik, .arzneimittelVerabreichen f => f
  | .biomedizinischeAnalytik, .medizinprodukteAnwenden f => f
  | _, .arzneimittelVerabreichen _ => true
  | _, .medizinprodukteAnwenden _ => true
  | .radiologietechnologie, .kontrastmittelRadiopharmaka => true
  | .ergotherapie, .hilfsmittelEntwickeln e => e
  | .ergotherapie, .hilfsmittelMitentwickeln e => e
  | .ergotherapie, .hilfsmittelHerstellen e => e
  | .ergotherapie, .hilfsmittelAnpassen e => e
  | .physiotherapie, .hilfsmittelMitentwickeln e => e
  | .physiotherapie, .hilfsmittelAnpassen e => e
  | _, _ => false

/-- Gehört die Tätigkeit zum Kompetenzbereich des Berufs? Genannt: `ja`. Nicht genannt: `offen`, weil die Listen mit ‚Hiezu gehören‘
und ‚insbesondere‘ nicht abschließend formuliert sind. `none` vor dem 1. September 2024. -/
def imKompetenzbereich (stichtag : Datum) (b : Beruf) (l : Leistung) : Option Wertung :=
  abStichtag inkrafttreten stichtag (if genannt b l then .ja else .offen)

/-- Ausgewiesen (liest die Liste aus): Herstellung und Entwicklung von Hilfsmitteln nennt das Gesetz nur für die Ergotherapie; Mitentwicklung und Anpassung auch für die
Physiotherapie; für die anderen fünf Berufe keines davon. -/
theorem hilfsmittel_herstellen_nur_ergotherapie_genannt (b : Beruf) :
    (genannt b (.hilfsmittelHerstellen true) = true ↔ b = .ergotherapie) ∧
    (genannt b (.hilfsmittelEntwickeln true) = true ↔ b = .ergotherapie) ∧
    (genannt b (.hilfsmittelMitentwickeln true) = true ↔ b = .ergotherapie ∨ b = .physiotherapie) ∧
    (genannt b (.hilfsmittelAnpassen true) = true ↔ b = .ergotherapie ∨ b = .physiotherapie) := by
  cases b <;> decide

/-- Ausgewiesen: Hilfsmittel für Personen, die man nicht selbst behandelt, nennt für keinen Beruf eine Ziffer. -/
theorem hilfsmittel_nur_fuer_eigene (b : Beruf) :
    genannt b (.hilfsmittelEntwickeln false) = false ∧ genannt b (.hilfsmittelMitentwickeln false) = false ∧
    genannt b (.hilfsmittelHerstellen false) = false ∧ genannt b (.hilfsmittelAnpassen false) = false := by
  cases b <;> decide

/-- Ausgewiesen: Die Verabreichung von Arzneimitteln außerhalb des funktionsdiagnostischen Prozesses ist für alle Berufe außer der Biomedizinischen
Analytik genannt. -/
theorem verabreichen_ausserhalb_funktionsdiagnostik (b : Beruf) :
    genannt b (.arzneimittelVerabreichen false) = true ↔ b ≠ .biomedizinischeAnalytik := by
  cases b <;> decide

example : imKompetenzbereich ⟨2026, 12, 28⟩ .radiologietechnologie .kontrastmittelRadiopharmaka = some .ja ∧
    imKompetenzbereich ⟨2026, 12, 28⟩ .physiotherapie (.hilfsmittelHerstellen true) = some .offen ∧
    imKompetenzbereich ⟨2024, 8, 31⟩ .physiotherapie .berufsprozess = none ∧
    imKompetenzbereich ⟨2024, 9, 1⟩ .physiotherapie .berufsprozess = some .ja := by decide +kernel

/-! ## Verordnung von Arzneimitteln und Medizinprodukten (Z 4 und die Verordnungsermächtigungen) -/

/-- Darf die berufsangehörige Person ein Arzneimittel oder Medizinprodukt **verordnen**? `erfasst`: Die Verordnung der
Gesundheitsministerin oder des Gesundheitsministers nach §§ 6, 9, 12, 15, 18, 21 oder 24 erlaubt dieses Mittel in diesem Bereich.
Vor dem 1. September 2025 gilt Z 4 nicht: `nein` nach diesem Gesetz (andere Befugnisse sind damit nicht geprüft). Vor dem
1. September 2024 `none`.
@key 20012653/p6
@key 20012653/p9
@key 20012653/p12
@key 20012653/p15
@key 20012653/p18
@key 20012653/p21
@key 20012653/p24
@key 20012653/p4/abs2/z4
@key 20012653/p7/abs2/z4
@key 20012653/p10/abs2/z4
@key 20012653/p13/abs2/z4
@key 20012653/p16/abs2/z4
@key 20012653/p19/abs2/z4
@key 20012653/p22/abs2/z4
@key 20012653/p60/abs2 -/
def verordnenNachVerordnung (stichtag : Datum) (erfasst : Wertung := .offen) : Option Wertung :=
  abStichtag inkrafttreten stichtag (if Datum.lt stichtag verordnungAb then .nein else erfasst)

/-- Ausgewiesen: Vor dem 1. September 2025 gibt es nach diesem Gesetz keine Befugnis zu verordnen, was auch immer eine Verordnung vorsähe. -/
theorem vor_2025_nicht_verordnen (tag : Datum) (w : Wertung) (h1 : Datum.lt tag inkrafttreten = false)
    (h2 : Datum.lt tag verordnungAb = true) : verordnenNachVerordnung tag w = some .nein := by
  simp [verordnenNachVerordnung, abStichtag, h1, h2]

/-- Gegenlesart für die Orthoptik: § 60 Abs 1 und 2 nehmen nach ihrem Wortlaut ‚16 Abs. 4 Z 4‘ aus, das es nicht gibt; dann
wäre § 16 Abs 2 Z 4 schon seit 1. September 2024 in Kraft, und es käme nur auf die Verordnung an. -/
def verordnenOrthoptikNachWortlaut (stichtag : Datum) (erfasst : Wertung) : Option Wertung :=
  abStichtag inkrafttreten stichtag erfasst

/-- Ausgewiesen: Bis 31. August 2025 konnte keine Verordnung etwas erfassen (§ 18 gilt erst danach, also `erfasst = .nein`), und beide Lesarten
antworten `nein`; ab 1. September 2025 antworten sie ohnehin gleich. -/
theorem verweis_orthoptik_ohne_folge (tag : Datum) (w : Wertung) :
    (Datum.lt tag verordnungAb = true → verordnenOrthoptikNachWortlaut tag .nein = verordnenNachVerordnung tag w) ∧
    (Datum.lt tag verordnungAb = false → verordnenOrthoptikNachWortlaut tag w = verordnenNachVerordnung tag w) := by
  constructor <;> intro h <;> simp [verordnenOrthoptikNachWortlaut, verordnenNachVerordnung, h]

example : verordnenOrthoptikNachWortlaut ⟨2025, 1, 1⟩ .nein = verordnenNachVerordnung ⟨2025, 1, 1⟩ .ja ∧
    verordnenOrthoptikNachWortlaut ⟨2026, 1, 1⟩ .ja = some .ja := by decide +kernel

example : verordnenNachVerordnung ⟨2025, 8, 31⟩ .ja = some .nein ∧ verordnenNachVerordnung ⟨2025, 9, 1⟩ .ja = some .ja ∧
    verordnenNachVerordnung ⟨2025, 9, 1⟩ = some .offen ∧ verordnenNachVerordnung ⟨2024, 8, 31⟩ .ja = none ∧
    verordnenNachVerordnung ⟨2024, 9, 1⟩ .ja = some .nein := by decide +kernel

/-! ## § 43 und § 59 Abs 6: Spezialisierungen und alte Sonderausbildungen -/

/-- § 43 Abs 1: Eine Spezialisierung hat mindestens 60 ECTS-Anrechnungspunkte.
@key 20012653/p43/abs1 -/
def spezialisierungUmfangReicht (ects : Nat) : Bool := decide (60 ≤ ects)

/-- § 59 Abs 6: Eine nach § 32 MTD-Gesetz 1992 bewilligte Sonderausbildung darf bis 31. Dezember 2029 weiter nach altem Recht
durchgeführt und abgeschlossen werden. `none` vor dem 1. September 2024; für eine nicht bewilligte Sonderausbildung sagt der Absatz
nichts (`offen`). *Lesart:* Der Tag ist ein reiner Ablauf ohne Verschiebung.
@key 20012653/p59/abs6 -/
def alteSonderausbildungWeiter (stichtag : Datum) (bewilligt : Bool) : Option Wertung :=
  abStichtag inkrafttreten stichtag
    (if bewilligt then Wertung.ofBool (Datum.le stichtag ⟨2029, 12, 31⟩) else .offen)

example : spezialisierungUmfangReicht 59 = false ∧ spezialisierungUmfangReicht 60 = true := by decide
example : alteSonderausbildungWeiter ⟨2029, 12, 31⟩ true = some .ja ∧ alteSonderausbildungWeiter ⟨2030, 1, 1⟩ true = some .nein ∧
    alteSonderausbildungWeiter ⟨2027, 1, 1⟩ false = some .offen ∧ alteSonderausbildungWeiter ⟨2024, 8, 31⟩ true = none := by
  decide +kernel

example : genannt .physiotherapie .assessmentScreening = true ∧ genannt .diaetologie (.medizinprodukteAnwenden false) = true ∧
    genannt .biomedizinischeAnalytik (.medizinprodukteAnwenden false) = false ∧
    alteSonderausbildungWeiter ⟨2025, 1, 1⟩ true = some .ja := by decide +kernel

end AustrianLawLean.MTDG.Kompetenzen
