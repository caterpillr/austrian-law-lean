import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WrWWPG.Anwendungsbereich

/-!
# Wiener Wohn- und Pflegeheimgesetz (WWPG): Personal (§§ 9 bis 15 WWPG)

Fassung: RIS, Landesrecht Wien, Gesamte Rechtsvorschrift für Wiener Wohn- und Pflegeheimgesetz (CC BY 4.0),
Gesetzesnummer `20000277`, StF LGBl Nr 15/2005. Dokumentnummern: §§ 9 bis 15 `LWI40005162`, `LWI40005163`, `LWI40005164`,
`LWI40005165`, `LWI40005166`, `LWI40005167`, `LWI40005168`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 10 WWPG:** „Der Heimträger hat eine fachlich und zur Leitung geeignete Person zu bestellen, die für den gesamten Heimbetrieb verantwortlich ist.“
* **§ 10 WWPG:** „Eine Person ist für die Wahrnehmung der Aufgaben der Direktion fachlich geeignet, wenn sie durch entsprechende Schulung über hinreichende betriebwirtschaftliche Kenntnisse verfügt, und zur Leitung eines Heimes geeignet, wenn sie durch entsprechende Schulung über hinreichende Kenntnisse in der Organisation und Personalführung verfügt.“
* **§ 11 Abs 1 WWPG:** „Der Träger eines Pflegeheimes hat eine fachlich und zur Leitung geeignete Person zu bestellen, die für den gesamten Pflegebereich verantwortlich ist.“
* **§ 11 Abs 1 WWPG:** „Eine Person ist für die Pflegedienstleitung fachlich geeignet, wenn sie eine Angehörige des gehobenen Dienstes für Gesundheits- und Krankenpflege ist, und zur Leitung geeignet, wenn sie durch entsprechende Weiterbildung über hinreichende Kenntnisse in der Organisation und Personalführung verfügt.“
* **§ 12 Abs 1 WWPG:** „Die Betreuung kann durch im Heim tätige Ärzte oder durch rasche Erreichbarkeit von Ärzten erfolgen.“
* **§ 12 Abs 2 WWPG:** „Das Notfallprogramm ist schriftlich festzulegen und dem Personal nachweislich schriftlich zur Kenntnis zu bringen.“
* **§ 13 Abs 1 WWPG:** „Der Heimträger hat einen zur selbstständigen Berufsausübung berechtigten Arzt als medizinischen Verantwortlichen zu bestellen.“
* **§ 14 Abs 1 WWPG:** „Eine Person ist als Hygienefachkraft fachlich geeignet, wenn sie eine Angehörige des gehobenen Dienstes für Gesundheits- und Krankenpflege ist.“
* **§ 15 Abs 1 WWPG:** „Eine Person ist als Sicherheitsbeauftragter fachlich geeignet, wenn sie durch entsprechende Schulung über hinreichende Kenntnisse auf dem Gebiet der technischen Sicherheit und des Brandschutzes verfügt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) ‚Der Träger eines Pflegeheimes‘ (§ 11 Abs 1) erfasst nach § 2 Abs 2 auch den Träger von Pflegestationen (dort den Pflegeheimen
    gleichgestellt). Für Wohnheime verlangt das Gesetz keine Pflegedienstleitung.
(2) ‚Hinreichende Kenntnisse durch entsprechende Schulung‘ ist eine Wertung; ob jemand eine Angehörige des gehobenen Dienstes oder
    zur selbstständigen Berufsausübung als Arzt berechtigt ist, ist Tatsache.
(3) Die Vertretung bei Verhinderung ordnet das Gesetz nur für Direktion und Pflegedienstleitung an; für die anderen Funktionen
    sagt es nichts (`none`, nie ‚nicht nötig‘).
(4) Ob eine Person mehrere Funktionen zugleich ausüben darf, sagt das Gesetz nicht.
(5) Wie viel Pflegepersonal nötig ist, richtet sich nach Zahl und Pflegebedarf der Bewohner (§ 9 Abs 1 Satz 3); der Schlüssel
    steht in der Verordnung nach § 30 und ist nicht modelliert.

## Geltungsbeginn

Die RIS-Dokumente dieser Bestimmungen führen als Inkrafttreten den 1. Jänner 2014. Seither wurde das Gesetz durch LGBl Nr
30/2015 (nur § 21), 49/2018 (§§ 17, 25 und 26, sprachlich und im Datenschutzverweis) und 30/2020 (§ 2) geändert. Die Funktionen
mit `stichtag` geben für frühere Tage `none`; die Fassungen vor 2014 sind nicht gelesen.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026: Rechtssätze von VwGH und VfGH zu ‚WWPG‘ keine Treffer (aus früherer Abfrage
der Entscheidungstexte: VwGH Ra 2015/10/0118 zu §§ 4 und 31, siehe `WrWWPG.Strafen`); VwGH-Rechtssätze zu ‚Wiener Wohn- und Pflegeheimgesetz‘ ein
Treffer (2011/04/0184, betrifft das Steiermärkische Pflegeheimgesetz); LVwG Wien zu ‚WWPG‘ zwei Treffer (VGW-111/077/13686/2024,
Baurecht; VGW-123/074/10317/2022, Vergaberecht). Keine der gelesenen Entscheidungen legt die hier gerechneten Bestimmungen aus.
Nicht abgefragt: die Suche nach dem Gesetzestitel bei LVwG und VfGH.

## Befunde

* **Pflegedienstleitung nur im Pflegebereich (`wohnheim_ohne_pflegedienstleitung`):** Ein reines Wohnheim für alte Menschen muss
  nach diesem Gesetz keine Pflegedienstleitung bestellen, eine Pflegestation schon.
* **Direktion braucht beides (`direktion_braucht_beides`):** Betriebswirtschaft allein oder Personalführung allein genügt nicht.

## Nicht modelliert

Die Zahl des Personals (§ 9 Abs 1 Satz 3, Verordnung nach § 30), die inhaltlichen Aufgaben der Direktion, des medizinischen
Verantwortlichen, der Hygienefachkraft und des Sicherheitsbeauftragten (Pflichten ohne Zahl), das zeitliche Ausmaß nach Größe und
Leistungsangebot (§ 14 Abs 1, § 15 Abs 1), die Pflicht zur Anpassung des Notfallprogramms (§ 12 Abs 3), Fortbildung und
Supervision (§ 20: Pflichten ohne Zahl) und die Konzepte (`WrWWPG.Konzepte`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 15 WWPG (Landesrecht Wien): Funktionen, Eignung, Vertretung, ärztliche Betreuung | `direktion_braucht_beides`, `wohnheim_ohne_pflegedienstleitung`

namespace AustrianLawLean.WrWWPG.Personal

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)

/-- Der erste Tag, für den das Modell antwortet (siehe „Geltungsbeginn“). -/
def giltAb : AustrianLawLean.Grundlagen.Datum := ⟨2014, 1, 1⟩

/-- Die Art des Heims nach § 2 Abs 1: Wohnheim für alte Menschen mit Betreuungsbedarf (Z 1), Pflegeheim (Z 2), Pflegestation (Z 3). -/
inductive Heimart where
  | wohnheim
  | pflegeheim
  | pflegestation
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Pflegestationen sind den Pflegeheimen gleichgestellt. -/
def Heimart.alsPflegeheim : Heimart → Bool
  | .wohnheim => false
  | .pflegeheim | .pflegestation => true

/-- Die Funktionen, die der Heimträger zu besetzen hat (§§ 10, 11, 13, 14, 15). -/
inductive Funktion where
  /-- § 10. -/
  | direktion
  /-- § 11. -/
  | pflegedienstleitung
  /-- § 13 Abs 1. -/
  | medizinischerVerantwortlicher
  /-- § 14. -/
  | hygienefachkraft
  /-- § 15. -/
  | sicherheitsbeauftragter
  deriving DecidableEq, Repr

/-- Muss ein Heim dieser Art die Funktion besetzen? Alle außer der Pflegedienstleitung in jedem Heim, diese nur im Pflegebereich
    (§ 11 Abs 1, § 2 Abs 2, Annahme 1). -/
def zuBestellen (h : Heimart) : Funktion → Bool
  | .pflegedienstleitung => h.alsPflegeheim
  | _ => true

/-- **Ein Wohnheim braucht nach diesem Gesetz keine Pflegedienstleitung**, Pflegeheim und Pflegestation schon; die übrigen vier
    Funktionen braucht jedes Heim (ausgewiesen: entfaltet nur die Definition). -/
theorem wohnheim_ohne_pflegedienstleitung :
    zuBestellen .wohnheim .pflegedienstleitung = false ∧ zuBestellen .pflegeheim .pflegedienstleitung = true ∧
      zuBestellen .pflegestation .pflegedienstleitung = true ∧
      (∀ h f, f ≠ Funktion.pflegedienstleitung → zuBestellen h f = true) := by
  refine ⟨rfl, rfl, rfl, fun h f hf => ?_⟩
  cases f <;> first | exact absurd rfl hf | rfl

/-- Die Qualifikation einer Person. Tatsachen sind `Bool`, Beurteilungen der Kenntnisse Wertungen. -/
structure Person where
  /-- § 10: durch Schulung hinreichende betriebswirtschaftliche Kenntnisse. -/
  betriebswirtschaft : Wertung := .offen
  /-- §§ 10, 11: durch Schulung bzw. Weiterbildung hinreichende Kenntnisse in Organisation und Personalführung. -/
  organisationPersonalfuehrung : Wertung := .offen
  /-- §§ 11, 14: Angehörige oder Angehöriger des gehobenen Dienstes für Gesundheits- und Krankenpflege. -/
  diplomPflege : Bool
  /-- § 13 Abs 1: Arzt. -/
  arzt : Bool
  /-- § 13 Abs 1: zur selbstständigen Berufsausübung berechtigt. -/
  selbststaendigBerechtigt : Bool
  /-- § 15 Abs 1: durch Schulung hinreichende Kenntnisse in technischer Sicherheit und Brandschutz. -/
  technikBrandschutz : Wertung := .offen
  deriving DecidableEq

/-- Ein Beispiel: eine diplomierte Pflegeperson mit Leitungsweiterbildung. -/
def musterPflegeleitung : Person :=
  { organisationPersonalfuehrung := .ja, diplomPflege := true, arzt := false, selbststaendigBerechtigt := false }

/-- Ist die Person für die Funktion geeignet (§§ 10, 11, 13, 14, 15)? -/
def geeignet (p : Person) : Funktion → Wertung
  | .direktion => und p.betriebswirtschaft p.organisationPersonalfuehrung
  | .pflegedienstleitung => und (ofBool p.diplomPflege) p.organisationPersonalfuehrung
  | .medizinischerVerantwortlicher => ofBool (p.arzt && p.selbststaendigBerechtigt)
  | .hygienefachkraft => ofBool p.diplomPflege
  | .sicherheitsbeauftragter => p.technikBrandschutz

/-- **Die Direktion braucht beide Kenntnisse:** fehlt eine, ist die Person nicht geeignet. -/
theorem direktion_braucht_beides (p : Person) (h : p.betriebswirtschaft = .nein ∨ p.organisationPersonalfuehrung = .nein) :
    geeignet p .direktion = .nein := by
  obtain ⟨b, o, d, a, s, t⟩ := p
  cases b <;> cases o <;> simp_all [geeignet, Wertung.und]

/-- **Ohne Diplom keine Pflegedienstleitung und keine Hygienefachkraft.** -/
theorem ohne_diplom_nicht (p : Person) (h : p.diplomPflege = false) :
    geeignet p .pflegedienstleitung = .nein ∧ geeignet p .hygienefachkraft = .nein := by
  obtain ⟨b, o, d, a, s, t⟩ := p
  cases o <;> simp_all [geeignet, Wertung.und, ofBool]

example : geeignet musterPflegeleitung .pflegedienstleitung = .ja ∧ geeignet musterPflegeleitung .hygienefachkraft = .ja ∧
    geeignet musterPflegeleitung .direktion = .offen ∧ geeignet musterPflegeleitung .medizinischerVerantwortlicher = .nein ∧
    geeignet { musterPflegeleitung with arzt := true, selbststaendigBerechtigt := true } .medizinischerVerantwortlicher = .ja ∧
    geeignet { musterPflegeleitung with arzt := true } .medizinischerVerantwortlicher = .nein ∧
    geeignet musterPflegeleitung .sicherheitsbeauftragter = .offen := by decide

/-- Ist für den Fall der Verhinderung eine qualifizierte Vertretung sicherzustellen (§§ 10, 11 Abs 1)? `none`: Das Gesetz ordnet für
    diese Funktion nichts an (Annahme 3). -/
def vertretungAngeordnet : Funktion → Option Bool
  | .direktion | .pflegedienstleitung => some true
  | _ => none

/-- § 12 Abs 1: Ist die ärztliche Betreuung gesichert? Durch Ärzte im Heim oder durch rasche Erreichbarkeit. Beide Eingaben sind
    „in Abhängigkeit vom Betreuungsbedarf der Bewohner“ zu beurteilen. -/
def aerztlicheBetreuungGesichert (imHeim rascheErreichbarkeit : Wertung) : Wertung := oder imHeim rascheErreichbarkeit

/-- § 12 Abs 2: Ist das Notfallprogramm in Ordnung? Schriftlich festgelegt, dem Personal nachweislich schriftlich zur Kenntnis
    gebracht und das Personal darauf geschult. -/
def notfallprogrammErfuellt (schriftlich nachweislichBekannt geschult : Bool) : Bool :=
  schriftlich && nachweislichBekannt && geschult

example : aerztlicheBetreuungGesichert .nein .ja = .ja ∧ aerztlicheBetreuungGesichert .ja .nein = .ja ∧
    aerztlicheBetreuungGesichert .nein .nein = .nein ∧ aerztlicheBetreuungGesichert .nein .offen = .offen ∧
    vertretungAngeordnet .direktion = some true ∧ vertretungAngeordnet .hygienefachkraft = none ∧
    notfallprogrammErfuellt true true true = true ∧ notfallprogrammErfuellt true false true = false ∧
    notfallprogrammErfuellt false true true = false ∧ notfallprogrammErfuellt true true false = false := by decide

/-! ## Mit Stichtag -/

/-- § 10, § 11, § 13, § 14, § 15 am `stichtag`: Ist die Person geeignet? `none` vor `giltAb`. -/
def geeignetAm (stichtag : AustrianLawLean.Grundlagen.Datum) (p : Person) (f : Funktion) : Option Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag giltAb then none else some (geeignet p f)

/-- Muss die Funktion am `stichtag` besetzt werden? `none` vor `giltAb`. -/
def zuBestellenAm (stichtag : AustrianLawLean.Grundlagen.Datum) (h : Heimart) (f : Funktion) : Option Bool :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag giltAb then none else some (zuBestellen h f)

example : geeignetAm ⟨2013, 12, 31⟩ musterPflegeleitung .hygienefachkraft = none ∧
    geeignetAm ⟨2014, 1, 1⟩ musterPflegeleitung .hygienefachkraft = some .ja ∧
    zuBestellenAm ⟨2014, 1, 1⟩ .wohnheim .pflegedienstleitung = some false ∧
    zuBestellenAm ⟨2013, 12, 31⟩ .wohnheim .pflegedienstleitung = none := by decide

end AustrianLawLean.WrWWPG.Personal
