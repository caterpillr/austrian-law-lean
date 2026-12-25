import AustrianLawLean.FMedG.Zulaessigkeit
import AustrianLawLean.FMedG.Verfahren
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Medizinisch unterstützte Fortpflanzung: Übergangsrecht 2015 und die Fassungen davor (§ 26, §§ 2, 3, 8 FMedG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Fortpflanzungsmedizingesetz, Gesetzesnummer `10003046`), § 26
(`NOR40204958`). Frühere Fassungen: § 2 (`NOR40112797`, 1. 1. 2010 bis 31. 12. 2014) und (`NOR40160923`, 1. 1. bis 23. 2.
2015); § 3 (`NOR12036050`, bis 31. 12. 2014) und (`NOR40160924`, 1. 1. bis 23. 2. 2015); § 8 (`NOR40124518`, 1. 5. 2011 bis
23. 2. 2015). Quelle: RIS, CC BY 4.0.

Zitate:
* **§ 26 Abs 3 FMedG** (Auszug): „in der Fassung des Fortpflanzungsmedizinrechts-Änderungsgesetzes 2015, BGBl. I
  Nr. 35/2015, sind auf medizinisch unterstützte Fortpflanzungen, die Präimplantationsdiagnostik und die Entnahme von Samen
  und Eizellen anzuwenden, die ab dem Inkrafttreten durchgeführt werden.“
* **§ 2 Abs 1 FMedG (1. 1. 2015 bis 23. 2. 2015):** „Eine medizinisch unterstützte Fortpflanzung ist nur in einer Ehe oder
  Lebensgemeinschaft zulässig.“
* **§ 3 Abs 3 FMedG (1. 1. 2015 bis 23. 2. 2015):** „Eizellen und entwicklungsfähige Zellen dürfen nur bei der Frau
  verwendet werden, von der sie stammen.“
* **§ 2 Abs 1 FMedG (bis 31. 12. 2014):** „Eine medizinisch unterstützte Fortpflanzung ist nur in einer Ehe oder
  Lebensgemeinschaft von Personen verschiedenen Geschlechts zulässig.“
* **§ 3 Abs 1 und 2 FMedG (bis 31. 12. 2014):** „Für eine medizinisch unterstützte Fortpflanzung dürfen nur die Eizellen
  und der Samen der Ehegatten oder Lebensgefährten verwendet werden. (2) Für die Methode nach § 1 Abs. 2 Z 1 darf jedoch der
  Samen eines Dritten verwendet werden, wenn der des Ehegatten oder Lebensgefährten nicht fortpflanzungsfähig ist.“
* **§ 8 Abs 1 FMedG (bis 23. 2. 2015):** „Eine medizinisch unterstützte Fortpflanzung darf bei Ehegatten nur mit deren
  schriftlicher Zustimmung durchgeführt werden; bei Lebensgefährten muß die Zustimmung in Form eines Notariatsakts erteilt
  werden. Bei Verwendung von Samen eines Dritten bedarf die Zustimmung zu dieser Methode stets eines Notariatsakts.“

## Geltungsbeginn

Nach § 26 Abs 3 gilt die Fassung 2015 der §§ 2, 3 und 6 bis 8 für Behandlungen ab dem 24. 2. 2015 (Tag nach der
Kundmachung, § 26 Abs 2). Davor gilt die am Behandlungstag geltende alte Fassung, mit einem Sonderzeitraum: Der VfGH hat
mit G16/2013 die Wortfolge „von Personen verschiedenen Geschlechts“ in § 2 Abs 1 sowie § 2 Abs 2 und § 3 Abs 1 und 2 mit
Ablauf des 31. 12. 2014 aufgehoben (BGBl. I Nr. 4/2014). Vom 1. 1. bis 23. 2. 2015 verlangte der Text deshalb weder
verschiedene Geschlechter noch eine Indikation und begrenzte den Samen nicht; Eizellen und entwicklungsfähige Zellen durften nach § 3 Abs 3
weiter nur bei der Frau verwendet werden, von der sie stammen. Fassungen vor dem 1. 1. 2010 sind nicht modelliert.

§ 26 Abs 4: §§ 9 bis 18 in der Fassung 2015 gelten auch für vorher begonnene Aufbewahrungen, Verwendungen, Untersuchungen
und Behandlungen. Die Höchstfrist von zehn Jahren für entwicklungsfähige Zellen stand schon in § 17 Abs 1 in der Fassung
davor (`NOR40059102`), sodass `Spende.aufbewahrungZulaessig` auch für damals begonnene Aufbewahrungen passt.

## Rechtsprechung

* **VfGH G16/2013 ua** (10. 12. 2013, `ECLI:AT:VFGH:2013:G16.2013`): Aufhebung, siehe oben und `FMedG/Zulaessigkeit.lean`.
* Abfrage (RIS, 25. 12. 2026): `ris.py judikatur "FMedG §26"` (Justiz, VwGH, VfGH): kein Treffer.

## Befunde

* **Ein Zeitfenster von 54 Tagen** (`fenster_2015`): Dieselbe Behandlung bei zwei Frauen in Lebensgemeinschaft ist am 31. 12.
  2014 nach altem Recht unzulässig, vom 1. 1. bis 23. 2. 2015 erfüllt sie die §§ 2 und 3, ab dem 24. 2. 2015 richtet sie
  sich nach der Fassung 2015.
* **Eingetragene Partnerschaft im Fenster** (`fenster_eingetragene_partnerschaft`): Der Text des Fensters nennt nur Ehe und
  Lebensgemeinschaft. Ob eine eingetragene Partnerschaft darunter fällt, ist im Modell `offen`.
* **Die Schriftform der Ehegatten ist entfallen** (`schriftform_entfallen`): Bis 23. 2. 2015 verlangte § 8 Abs 1 bei
  Ehegatten ohne Keimzellen Dritter die schriftliche Zustimmung; die geltende Fassung verlangt dafür keine Form.

## Nicht modelliert

* Die übrigen Fassungen der §§ 4, 6 und 7 vor 2015 (Befugnis, Beratung) und die Präimplantationsdiagnostik vor 2015.
* § 8 Abs 2 bis 5 in der Fassung vor 2015 (Widerruf und Höchstalter der Zustimmung, damals ein Jahr statt zwei).
  `FMedG.Zulaessigkeit.Verfahren` gilt nur für Behandlungen ab dem 24. 2. 2015.
* § 26 Abs 1, 2, 6 und 7 als eigene Regeln; die Berichtspflicht für die Jahre vor 2016 steht in `FMedG/Aufzeichnungen.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 8 FMedG in den Fassungen vor 2015, § 26 Abs 3, VfGH G16/2013 | `fenster_2015`, `fenster_eingetragene_partnerschaft`, `schriftform_entfallen`

namespace AustrianLawLean.FMedG.Uebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FMedG.Zulaessigkeit (Lage Beziehung Paarung Ergebnis Methode Herkunft pruefen)

/-- Die Zellen, die bei der Behandlung verwendet werden. -/
structure Keimzellen where
  /-- Die Methode nach § 1 Abs 2. -/
  methode : Methode
  /-- Eizellen oder entwicklungsfähige Zellen, die nicht von der behandelten Frau stammen (dritte Person oder Partnerin;
      § 3 Abs 1 und 3 alt). -/
  eizellenFremd : Bool
  /-- Samen einer dritten Person. -/
  samenDritter : Bool
  /-- Ist der Samen des Ehegatten oder Lebensgefährten fortpflanzungsfähig? (§ 3 Abs 2 alt) -/
  samenPartnerFortpflanzungsfaehig : Bool
  deriving DecidableEq, Repr

/-- Warum eine Behandlung nach altem Recht unzulässig war. -/
inductive AltMangel where
  | keineBeziehung
  | gleichesGeschlecht
  | keineIndikation
  | eizellenFremd
  | samenDritterMethode
  | samenPartnerFaehig
  deriving DecidableEq, Repr

/-- Ergebnis je nach Behandlungstag. -/
inductive Am where
  /-- Ab dem 24. 2. 2015: die Prüfung des § 2 in der geltenden Fassung (`Zulaessigkeit.pruefen`). -/
  | geltend (e : Ergebnis)
  | altUnzulaessig (m : AltMangel)
  /-- Die alten §§ 2 und 3 sind erfüllt; die übrigen Voraussetzungen sind nicht geprüft. -/
  | altErfuellt
  | altOffen
  /-- Vor dem 1. 1. 2010. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 26 Abs 2 und 3: Beginn der Fassung 2015. -/
def inkrafttreten2015 : Datum := ⟨2015, 2, 24⟩

/-- §§ 2 und 3 in der Fassung bis 31. 12. 2014: verschiedene Geschlechter, Indikation, nur eigene Zellen, Samen eines Dritten
    nur bei der Insemination und nicht fortpflanzungsfähigem Samen des Partners. Feststehende Mängel zuerst. Die Eingabe
    lässt auch zwei verschiedene Geschlechter in eingetragener Partnerschaft zu; eine solche gab es in diesem Zeitraum nicht,
    das Ergebnis ist `keineBeziehung`. -/
def altBis2014 (l : Lage) (k : Keimzellen) : Am :=
  if l.beziehung = .keine ∨ !l.beziehungAufrecht then .altUnzulaessig .keineBeziehung
  else if l.paarung = .zweiFrauen then .altUnzulaessig .gleichesGeschlecht
  else if l.beziehung = .eingetragenePartnerschaft then .altUnzulaessig .keineBeziehung
  else if k.eizellenFremd then .altUnzulaessig .eizellenFremd
  else if k.samenDritter && k.methode != .samenEinbringen then .altUnzulaessig .samenDritterMethode
  else if k.samenDritter && k.samenPartnerFortpflanzungsfaehig then .altUnzulaessig .samenPartnerFaehig
  else
    match Wertung.oder l.andereBehandlungenErfolglos l.infektionsgefahr with
    | .ja => .altErfuellt
    | .nein => .altUnzulaessig .keineIndikation
    | .offen => .altOffen

/-- §§ 2 und 3 vom 1. 1. bis 23. 2. 2015: Ehe oder Lebensgemeinschaft, Eizellen nur die eigenen; keine Indikation und keine
    Samenschranke mehr. Ob die eingetragene Partnerschaft unter „Ehe oder Lebensgemeinschaft“ fällt, ist offen. -/
def altFenster (l : Lage) (k : Keimzellen) : Am :=
  if l.beziehung = .keine ∨ !l.beziehungAufrecht then .altUnzulaessig .keineBeziehung
  else if k.eizellenFremd then .altUnzulaessig .eizellenFremd
  else if l.beziehung = .eingetragenePartnerschaft then .altOffen
  else .altErfuellt

/-- § 26 Abs 3: die am Behandlungstag geltende Regel. Die Trennung oder der Tod eines Partners beendet die Beziehung wie nach
    OGH RS0106728 (**Anwendung** auf die alten Fassungen). -/
def pruefenAm (l : Lage) (k : Keimzellen) (behandlung : Datum) : Am :=
  if Datum.le inkrafttreten2015 behandlung then .geltend (pruefen l)
  else if Datum.le ⟨2015, 1, 1⟩ behandlung then altFenster l k
  else if Datum.le ⟨2010, 1, 1⟩ behandlung then altBis2014 l k
  else .nichtModelliert

/-- **Satz (§ 26 Abs 3):** Ab dem 24. 2. 2015 ist das Ergebnis die Prüfung der geltenden Fassung. -/
theorem neues_recht_wie_pruefen (l : Lage) (k : Keimzellen) (d : Datum) (h : Datum.le inkrafttreten2015 d = true) :
    pruefenAm l k d = .geltend (pruefen l) := by
  simp [pruefenAm, h]

/-- Zwei Frauen in Lebensgemeinschaft, Insemination mit dem Samen eines Dritten. -/
def musterFrauen : Lage := { beziehung := .lebensgemeinschaft, paarung := .zweiFrauen, beziehungAufrecht := true }

def musterKeimzellen : Keimzellen :=
  { methode := .samenEinbringen, eizellenFremd := false, samenDritter := true, samenPartnerFortpflanzungsfaehig := false }

/-- **Satz (vier Grenztage):** Am 31. 12. 2014 unzulässig, am 1. 1. und am 23. 2. 2015 erfüllt, am 24. 2. 2015 die
    geltende Fassung. -/
theorem fenster_2015 :
    pruefenAm musterFrauen musterKeimzellen ⟨2014, 12, 31⟩ = .altUnzulaessig .gleichesGeschlecht ∧
    pruefenAm musterFrauen musterKeimzellen ⟨2015, 1, 1⟩ = .altErfuellt ∧
    pruefenAm musterFrauen musterKeimzellen ⟨2015, 2, 23⟩ = .altErfuellt ∧
    pruefenAm musterFrauen musterKeimzellen ⟨2015, 2, 24⟩ = .geltend (pruefen musterFrauen) ∧
    pruefenAm musterFrauen musterKeimzellen ⟨2009, 12, 31⟩ = .nichtModelliert := by
  decide

/-- **Satz (eingetragene Partnerschaft):** Im Fenster ist sie `offen`, davor unzulässig. -/
theorem fenster_eingetragene_partnerschaft :
    pruefenAm { musterFrauen with beziehung := .eingetragenePartnerschaft } musterKeimzellen ⟨2015, 1, 1⟩ = .altOffen ∧
    pruefenAm { musterFrauen with beziehung := .eingetragenePartnerschaft } musterKeimzellen ⟨2014, 12, 31⟩ =
      .altUnzulaessig .gleichesGeschlecht := by
  decide

/-- **Satz (Eizellspende vor 2015, alle Lagen):** Mit Eizellen oder entwicklungsfähigen Zellen, die nicht von der behandelten Frau stammen, ist die Behandlung in keinem
    modellierten Zeitraum vor dem 24. 2. 2015 erfüllt. -/
theorem fremde_eizellen_vor_2015_nie (l : Lage) (k : Keimzellen) (d : Datum) (h : k.eizellenFremd = true)
    (hd : Datum.le inkrafttreten2015 d = false) : pruefenAm l k d ≠ .altErfuellt ∧ pruefenAm l k d ≠ .altOffen := by
  unfold pruefenAm altFenster altBis2014
  simp only [hd, h, Bool.false_eq_true, ite_false, ite_true]
  repeat' split
  all_goals simp

/-- Nicht-Leerheit für die Indikation und die Mängel bis 2014 (Frau und Mann, eigene Zellen). -/
theorem alt_bis_2014_beispiele :
    let l : Lage := { beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true, andereBehandlungenErfolglos := .ja }
    let k : Keimzellen := { methode := .vereinigungAusserhalb, eizellenFremd := false, samenDritter := false, samenPartnerFortpflanzungsfaehig := true }
    pruefenAm l k ⟨2014, 6, 2⟩ = .altErfuellt ∧
    pruefenAm { l with andereBehandlungenErfolglos := .nein, infektionsgefahr := .nein } k ⟨2014, 6, 2⟩ =
      .altUnzulaessig .keineIndikation ∧
    pruefenAm { l with andereBehandlungenErfolglos := .offen, infektionsgefahr := .nein } k ⟨2014, 6, 2⟩ = .altOffen ∧
    pruefenAm l { k with samenDritter := true, samenPartnerFortpflanzungsfaehig := false } ⟨2014, 6, 2⟩ =
      .altUnzulaessig .samenDritterMethode ∧
    pruefenAm l { k with methode := .samenEinbringen, samenDritter := true } ⟨2014, 6, 2⟩ =
      .altUnzulaessig .samenPartnerFaehig ∧
    pruefenAm l { k with eizellenFremd := true } ⟨2014, 6, 2⟩ = .altUnzulaessig .eizellenFremd ∧
    pruefenAm { l with beziehungAufrecht := false } k ⟨2014, 6, 2⟩ = .altUnzulaessig .keineBeziehung := by
  decide

/-! ## Form der Zustimmung (§ 8 Abs 1) -/

/-- Welche Form die Zustimmung braucht. -/
inductive Form where
  | notariatsakt
  /-- Fassung bis 23. 2. 2015: schriftliche Zustimmung. -/
  | schriftlich
  /-- Fassung seit 24. 2. 2015: Zustimmung nötig, der Text verlangt dafür keine Form. -/
  | keineBesondereForm
  /-- Die Fassung nennt diese Beziehung nicht. -/
  | nichtGeregelt
  /-- Vor dem 1. 5. 2011. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 8 Abs 1 nach dem Behandlungstag. Ab dem 24. 2. 2015 gilt `Verfahren.notariatsaktNoetig`; wo kein Notariatsakt nötig
    ist, verlangt § 8 Abs 1 keine Form mehr (die Schriftform für Ehegatten ist entfallen; schriftlich festzuhalten ist nach
    Abs 4 nur der Widerruf). -/
def formAm (b : Beziehung) (keimzellenDritter : Bool) (behandlung : Datum) : Form :=
  if Datum.le inkrafttreten2015 behandlung then
    if b = .keine then .nichtGeregelt
    else if FMedG.Verfahren.notariatsaktNoetig b keimzellenDritter then .notariatsakt
    else .keineBesondereForm
  else if Datum.le ⟨2011, 5, 1⟩ behandlung then
    match b with
    | .ehe => if keimzellenDritter then .notariatsakt else .schriftlich
    | .lebensgemeinschaft => .notariatsakt
    | .eingetragenePartnerschaft | .keine => .nichtGeregelt
  else .nichtModelliert

/-- **Satz (Schriftform entfallen):** Ehegatten ohne Keimzellen Dritter brauchten am 23. 2. 2015 noch die Schriftform, am
    24. 2. 2015 keine Form mehr. -/
theorem schriftform_entfallen :
    formAm .ehe false ⟨2015, 2, 23⟩ = .schriftlich ∧ formAm .ehe false ⟨2015, 2, 24⟩ = .keineBesondereForm := by
  decide

/-- **Satz (Notariatsakt unverändert):** Für Ehegatten und Lebensgefährten ist am 23. und am 24. 2. 2015 in denselben Fällen
    ein Notariatsakt nötig. -/
theorem notariatsakt_unveraendert (b : Beziehung) (k : Bool) (hb : b = .ehe ∨ b = .lebensgemeinschaft) :
    formAm b k ⟨2015, 2, 23⟩ = .notariatsakt ↔ formAm b k ⟨2015, 2, 24⟩ = .notariatsakt := by
  rcases hb with rfl | rfl <;> cases k <;> decide

/-- Nicht-Leerheit: alle Ausgänge, mit der Grenze 30. 4. und 1. 5. 2011. -/
theorem fmedg_form_beispiele :
    formAm .ehe false ⟨2026, 1, 1⟩ = .keineBesondereForm ∧ formAm .lebensgemeinschaft false ⟨2014, 1, 1⟩ = .notariatsakt ∧
    formAm .eingetragenePartnerschaft true ⟨2014, 1, 1⟩ = .nichtGeregelt ∧
    formAm .ehe true ⟨2011, 4, 30⟩ = .nichtModelliert ∧ formAm .ehe true ⟨2011, 5, 1⟩ = .notariatsakt ∧
    formAm .keine true ⟨2026, 1, 1⟩ = .nichtGeregelt := by
  decide

/-- **Satz (Grenze 2010):** Am 31. 12. 2009 nicht modelliert, am 1. 1. 2010 die alte Fassung. -/
theorem grenze_2010 :
    pruefenAm musterFrauen musterKeimzellen ⟨2009, 12, 31⟩ = .nichtModelliert ∧
    pruefenAm musterFrauen musterKeimzellen ⟨2010, 1, 1⟩ = .altUnzulaessig .gleichesGeschlecht := by
  decide

end AustrianLawLean.FMedG.Uebergang
