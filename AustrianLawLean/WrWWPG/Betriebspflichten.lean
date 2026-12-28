import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Wohn- und Pflegeheimgesetz (WWPG): Verschwiegenheit, Patientenbrief, Arzneimittelvorrat (§§ 21, 25, 26 WWPG)

Fassung: RIS, Landesrecht Wien, Gesamte Rechtsvorschrift für Wiener Wohn- und Pflegeheimgesetz (CC BY 4.0),
Gesetzesnummer `20000277`, StF LGBl Nr 15/2005. Dokumentnummern: § 4 `LWI40005157`, § 21 `LWI40010632`, § 25 `LWI40012847`,
§ 26 `LWI40012848`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 25 Abs 1 WWPG:** „Der Heimträger und die in einem Heim tätigen Personen sind zur Verschwiegenheit über alle ihnen anvertrauten oder bekannt gewordenen Tatsachen verpflichtet.“
* **§ 25 Abs 2 WWPG:** „Die Verschwiegenheitspflicht besteht nicht, wenn:“ „nach gesetzlichen Vorschriften eine Auskunftspflicht vorgesehen ist;“ „die durch die Offenbarung der Tatsache betroffene Person von der Geheimhaltung entbunden hat;“
* **§ 25 Abs 2 Z 4 WWPG:** „die Offenbarung der Tatsache nach Art und Inhalt zum Schutz höherwertiger Interessen der öffentlichen Gesundheitspflege, der Rechtspflege, der Entscheidung über Pflegegeld oder vergleichbare Leistungen unbedingt erforderlich ist.“
* **§ 26 Abs 1 WWPG:** „sofern der Heimträger diese Daten benötigt, um seinen Verpflichtungen nach diesem Gesetz nachzukommen und die Bewohnerin oder der Bewohner nicht in der Lage ist, den Patientenbrief an den Heimträger zu übergeben.“
* **§ 21 Abs 2 WWPG:** „Der Heimträger kann darüber hinaus die für einzelne Bewohnerinnen und Bewohner verordneten Arzneimittel vorrätig halten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die vier Gründe des § 25 Abs 2 sind Alternativen. Ob eine Mitteilung „erforderlich“ (Z 2) oder „unbedingt erforderlich“ (Z 4)
    ist, ist eine Wertung.
(2) Ob nach anderem Recht (Datenschutz, HeimAufG, Strafprozess) eine Offenbarung zulässig oder verboten ist, ist nicht geprüft;
    die Funktion sagt nur, ob die Pflicht des § 25 Abs 1 entgegensteht.
(3) Bei der Aufnahme „nach einem Aufenthalt in einer Krankenanstalt“ gilt § 26 Abs 1; die Weitergabe ist für den Heimträger
    kostenlos und nur „auf dessen Anfrage“ geschuldet.
(4) § 4 Abs 2 Z 7 gibt ein Recht auf eine Vertrauensperson, die in wesentlichen Belangen zu verständigen ist. Ob das eine
    Auskunftspflicht nach § 25 Abs 2 Z 1 ist, sagt der Text nicht: Die Mitteilung an sie ist in diesem Fall `offen`.

## Geltungsbeginn

Das RIS führt die gelesenen Dokumente ab verschiedenen Tagen: § 21 (`LWI40010632`) ab 25. Juli 2015, §§ 25 und 26
(`LWI40012847`, `LWI40012848`) ab 29. September 2018. Für §§ 25 und 26 antwortet das Modell dennoch ab 1. Jänner 2014, weil LGBl
Nr 49/2018 dort nur den Wortlaut und den Datenschutzverweis änderte (**Lesart**). Seither wurde das Gesetz durch LGBl Nr
30/2015 (nur § 21), 49/2018 (§§ 17, 25 und 26, sprachlich und im Datenschutzverweis) und 30/2020 (§ 2) geändert. § 21 gilt in der Fassung LGBl Nr 30/2015 (ausgegeben am 24. Juli 2015); das RIS führt sie ab dem 25. Juli 2015, ab diesem Tag antwortet das Modell dazu. Die Funktionen
mit `stichtag` geben für frühere Tage `none`; die Fassungen vor 2014 sind nicht gelesen.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026: Rechtssätze von VwGH und VfGH zu ‚WWPG‘ keine Treffer (aus früherer Abfrage
der Entscheidungstexte: VwGH Ra 2015/10/0118 zu §§ 4 und 31, siehe `WrWWPG.Strafen`); VwGH-Rechtssätze zu ‚Wiener Wohn- und Pflegeheimgesetz‘ ein
Treffer (2011/04/0184, betrifft das Steiermärkische Pflegeheimgesetz); LVwG Wien zu ‚WWPG‘ zwei Treffer (VGW-111/077/13686/2024,
Baurecht; VGW-123/074/10317/2022, Vergaberecht). Keine der gelesenen Entscheidungen legt die hier gerechneten Bestimmungen aus.
Nicht abgefragt: die Suche nach dem Gesetzestitel bei LVwG und VfGH.

## Befunde

* **Ohne Grund bleibt die Verschwiegenheit (`ohne_grund_verschwiegen`):** Verwandtschaft allein ist in § 25 Abs 2 kein Grund.
* **Zustimmung genügt (`wwpg_entbindung_genuegt`):** Hat die betroffene Person entbunden, gilt die Pflicht nicht.

## Nicht modelliert

Der Hinweis an das Personal (§ 25 Abs 3), die fachgerechte Verwahrung (§ 21 Abs 3), die organisatorischen Vorkehrungen (§ 26 Abs 2) und die Verordnung über den Vorrat
(§ 21 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 25, 26 WWPG (Landesrecht Wien): Verschwiegenheit mit Ausnahmen, Patientenbrief, Arzneimittelvorrat | `ohne_grund_verschwiegen`, `wwpg_entbindung_genuegt`

namespace AustrianLawLean.WrWWPG.Betriebspflichten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Der erste Tag, für den das Modell antwortet (siehe „Geltungsbeginn“). -/
def giltAb : AustrianLawLean.Grundlagen.Datum := ⟨2014, 1, 1⟩

/-- Die Gründe des § 25 Abs 2. -/
structure Offenbarung where
  /-- Z 1: gesetzliche Auskunftspflicht. -/
  auskunftspflicht : Bool
  /-- Z 2: Mitteilung an Bundes-, Landes- oder Gemeindebehörden oder die Pflege-, Patientinnen- und Patientenanwaltschaft. -/
  anBehoerdeOderAnwaltschaft : Bool
  /-- Z 2: zur Wahrnehmung der übertragenen Aufgaben erforderlich. -/
  erforderlich : Wertung := .offen
  /-- Z 3: die betroffene Person hat entbunden. -/
  entbunden : Bool
  /-- Z 4: eines der genannten höherwertigen Interessen (Gesundheitspflege, Rechtspflege, Pflegegeld und vergleichbare Leistungen). -/
  hoeherwertigesInteresse : Bool
  /-- Z 4: die Offenbarung ist dafür unbedingt erforderlich. -/
  unbedingtErforderlich : Wertung := .offen
  /-- § 4 Abs 2 Z 7: Mitteilung an die namhaft gemachte Vertrauensperson in einem wesentlichen Belang. -/
  vertrauenspersonWesentlich : Bool
  deriving DecidableEq

/-- Ein Beispiel: eine Auskunft ohne jeden Grund. -/
def musterOhneGrund : Offenbarung :=
  { auskunftspflicht := false, anBehoerdeOderAnwaltschaft := false, entbunden := false, hoeherwertigesInteresse := false,
    vertrauenspersonWesentlich := false }

/-- § 25 Abs 2: Besteht die Verschwiegenheitspflicht **nicht**? -/
def befreit (o : Offenbarung) : Wertung :=
  oder (ofBool (o.auskunftspflicht || o.entbunden))
    (oder (und (ofBool o.anBehoerdeOderAnwaltschaft) o.erforderlich)
      (oder (und (ofBool o.hoeherwertigesInteresse) o.unbedingtErforderlich) (und (ofBool o.vertrauenspersonWesentlich) .offen)))

/-- **Ohne Grund bleibt es bei der Verschwiegenheit.** -/
theorem ohne_grund_verschwiegen : befreit musterOhneGrund = .nein := by decide

/-- **Die Entbindung oder eine Auskunftspflicht genügt**, gleich was sonst vorliegt. -/
theorem wwpg_entbindung_genuegt (o : Offenbarung) (h : o.entbunden = true ∨ o.auskunftspflicht = true) : befreit o = .ja := by
  obtain ⟨a, b, e, ent, i, u, v⟩ := o
  cases e <;> cases u <;> cases a <;> cases ent <;> cases v <;> simp_all [befreit, Wertung.und, Wertung.oder, ofBool]

example : befreit { musterOhneGrund with anBehoerdeOderAnwaltschaft := true, erforderlich := .ja } = .ja ∧
    befreit { musterOhneGrund with anBehoerdeOderAnwaltschaft := true, erforderlich := .nein } = .nein ∧
    befreit { musterOhneGrund with anBehoerdeOderAnwaltschaft := true } = .offen ∧
    befreit { musterOhneGrund with hoeherwertigesInteresse := true, unbedingtErforderlich := .ja } = .ja ∧
    befreit { musterOhneGrund with hoeherwertigesInteresse := true } = .offen ∧
    befreit { musterOhneGrund with entbunden := true } = .ja ∧
    befreit { musterOhneGrund with vertrauenspersonWesentlich := true } = .offen := by decide

/-! ## Patientenbrief (§ 26 Abs 1) -/

/-- § 26 Abs 1: Hat der Rechtsträger der Krankenanstalt dem Heimträger eine Ausfertigung des Patientenbriefs (kostenlos)
    weiterzugeben? Aufnahme nach Krankenhausaufenthalt, Anfrage des Heimträgers, Bedarf für seine Pflichten und Unvermögen der
    Bewohnerin oder des Bewohners, den Brief selbst zu übergeben. -/
def patientenbriefWeiterzugeben (nachSpital anfrage : Bool) (benoetigt nichtSelbstMoeglich : Wertung) : Wertung :=
  und (ofBool (nachSpital && anfrage)) (und benoetigt nichtSelbstMoeglich)

/-- **Ohne Anfrage nichts**, ebenso ohne vorherigen Krankenhausaufenthalt. -/
theorem patientenbrief_nur_auf_anfrage (s a : Bool) (b n : Wertung) (h : s = false ∨ a = false) :
    patientenbriefWeiterzugeben s a b n = .nein := by
  cases s <;> cases a <;> cases b <;> cases n <;> simp_all [patientenbriefWeiterzugeben, Wertung.und, ofBool]

example : patientenbriefWeiterzugeben true true .ja .ja = .ja ∧ patientenbriefWeiterzugeben true true .ja .nein = .nein ∧
    patientenbriefWeiterzugeben true true .nein .ja = .nein ∧ patientenbriefWeiterzugeben true true .offen .ja = .offen := by decide

/-! ## Arzneimittelvorrat (§ 21) -/

/-- Die Art eines Vorrats. -/
inductive Vorrat where
  /-- § 21 Abs 1: für die Hilfeleistung notwendige Arzneimittel, jedenfalls auch die für die Erste Hilfe. -/
  | notwendig
  /-- § 21 Abs 2: für einzelne Bewohner verordnete Arzneimittel. -/
  | verordnetFuerEinzelne
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 2: Muss der Heimträger den Vorrat halten? Den notwendigen ja; bei den verordneten hat er nur das Recht („kann“). -/
def vorratPflicht : Vorrat → Bool
  | .notwendig => true
  | .verordnetFuerEinzelne => false

example : vorratPflicht .notwendig = true ∧ vorratPflicht .verordnetFuerEinzelne = false := by decide

/-! ## Mit Stichtag -/

/-- § 25 Abs 2 am `stichtag`; `none` vor `giltAb`. -/
def befreitAm (stichtag : AustrianLawLean.Grundlagen.Datum) (o : Offenbarung) : Option Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag giltAb then none else some (befreit o)

/-- Der erste Tag, für den § 21 in der Fassung LGBl Nr 30/2015 beantwortet wird. -/
def arzneiGiltAb : AustrianLawLean.Grundlagen.Datum := ⟨2015, 7, 25⟩

/-- § 21 Abs 1 und 2 am `stichtag`; `none` vor `arzneiGiltAb`. -/
def vorratPflichtAm (stichtag : AustrianLawLean.Grundlagen.Datum) (v : Vorrat) : Option Bool :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag arzneiGiltAb then none else some (vorratPflicht v)

example : befreitAm ⟨2013, 12, 31⟩ musterOhneGrund = none ∧ befreitAm ⟨2014, 1, 1⟩ musterOhneGrund = some .nein ∧
    vorratPflichtAm ⟨2015, 7, 24⟩ .notwendig = none ∧ vorratPflichtAm ⟨2015, 7, 25⟩ .notwendig = some true := by decide

end AustrianLawLean.WrWWPG.Betriebspflichten
