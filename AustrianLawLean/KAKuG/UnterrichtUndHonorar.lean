import AustrianLawLean.Grundlagen.Wertung

/-!
# Universitätskliniken: Unterricht am Patienten und Honorar des Klinikchefs (§§ 43, 44, 46 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 43 (`NOR40179635`), § 44 (`NOR40010407`), § 46 (`NOR40179636`).

* **Studierende am Krankenbett:** Für den Unterricht darf man Patienten nur heranziehen, wenn sie zustimmen und es ihrer Gesundheit nicht schadet.
* **Aufnahme für den Unterricht:** Universitätskliniken in öffentlichen Spitälern dürfen ausnahmsweise auch Personen aufnehmen, die kein Spital brauchen, und Patienten länger behalten.
* **Honorar des Klinikchefs:** Es ist nur in der Sonderklasse oder bei Behandlung auf eigene Kosten möglich, und nur, wenn der Chef auf Wunsch des Patienten persönlich behandelt.
* **Bundesrecht:** Diese Regeln gelten unmittelbar in ganz Österreich.
* **Seit wann:** §§ 43 und 46 gelten in dieser Fassung seit 24. Februar 2016, § 44 seit 9. August 2000. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §43`, `§44` und `§46`, dazu die Entscheidungstexte der Gerichte im Volltext.

* **VfGH 17. 3. 2007, G 119/06:** Ein Land darf vorsehen, dass Vorstände Honorare in der Sonderklasse vereinbaren und andere Ärzte beteiligen. Regeln des Arbeits- und Dienstrechts darf es dabei aber nicht treffen. Es ging um Wien.
* **OGH 24. 11. 2010, 9 ObA 156/09w:** In Tirol darf auch der Klinikchef nach § 46 nur dann ein Honorar vereinbaren, wenn es darüber eine Vereinbarung mit dem Betreiber des Spitals gibt. So steht es auch heute in § 41 Abs 4 Tiroler Krankenanstaltengesetz, der § 46 ausdrücklich nennt.
* **OLG Wien 10. 10. 2012, 7 Ra 5/12z:** Verliert ein beamteter Professor die Leitung der Klinik, kann er entgangene Honorare nach § 46 nicht vor dem Zivilgericht verlangen.

## Zweifel

* **Patient kann nicht gefragt werden:** § 44 Satz 2 verbietet den Unterricht dann nur bei einem Widerspruch. Dass er ohne Widerspruch erlaubt ist, sagt der Satz nicht ausdrücklich. Das Ergebnis ist `offen`.
* **Vereinbarung mit dem Betreiber:** § 46 verlangt sie nicht, Landesrecht kann sie verlangen (OGH 9 ObA 156/09w). Im Modell ist sie eine Eingabe. Fehlt sie, obwohl das Land sie verlangt, ist das Honorar nicht erlaubt.
* **Länger behalten (§ 43):** Der Paragraf sagt nicht, dass dafür der Wille des Patienten gleichgültig ist. Ob und wann er gehen darf, steht in § 24.

## Nicht modelliert

* @nicht-modelliert 10010285/p43/abs1/satz2: Anmerkung zum aufgehobenen Abs 2.
* @nicht-modelliert 10010285/p46/abs2: Das Honorar ist von §§ 27 und 28 ausgenommen, reine Abgrenzung.
* @nicht-modelliert 10010285/p46/abs3/satz2: Auftrag an das Ministerium, die Vergütung durch Verordnung zu regeln.
* @nicht-modelliert 10010285/p46/abs3/satz3: Anhörung der Spitäler vor dieser Verordnung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 43, 44, 46 KAKuG: Studierende am Krankenbett, Aufnahme für Unterricht und Forschung, Honorar des Klinikvorstands | `unterricht_nur_mit_zustimmung`, `aufnahme_fuer_unterricht`, `honorar_des_klinikchefs`

namespace AustrianLawLean.KAKuG.UnterrichtUndHonorar

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Was der Patient zum Unterricht gesagt hat. -/
inductive Wille where
  | zugestimmt
  /-- Er kann zustimmen, hat es aber nicht getan. -/
  | nichtZugestimmt
  /-- Sein Zustand lässt keine Frage zu, etwa bei Bewusstlosigkeit. `widerspruch`: Ein Widerspruch von ihm liegt vor. -/
  | nichtBefragbar (widerspruch : Bool)
  deriving DecidableEq, Repr

/-- § 44: Darf man den Patienten für den Unterricht heranziehen? `klinischerUnterricht`: Das Haus ist eine Universitätsklinik oder ein anderes Spital mit klinischem Unterricht. `schadet`: Es wäre seinem Gesundheitszustand abträglich.
    * @key 10010285/p44/t1/satz1
    * @key 10010285/p44/t1/satz2 -/
def unterrichtErlaubt (klinischerUnterricht : Bool) (schadet : Wertung) (w : Wille) : Wertung :=
  if klinischerUnterricht then und schadet.nicht (match w with
    | .zugestimmt => .ja
    | .nichtZugestimmt | .nichtBefragbar true => .nein
    | .nichtBefragbar false => .offen)
  else .offen

/-- **Studierende am Krankenbett:** Ohne Zustimmung geht es nicht. Schadet es der Gesundheit, hilft auch die Zustimmung nicht. -/
theorem unterricht_nur_mit_zustimmung :
    unterrichtErlaubt true .nein .zugestimmt = .ja ∧ unterrichtErlaubt true .ja .zugestimmt = .nein ∧ unterrichtErlaubt true .nein .nichtZugestimmt = .nein ∧
    unterrichtErlaubt true .nein (.nichtBefragbar true) = .nein ∧ unterrichtErlaubt true .nein (.nichtBefragbar false) = .offen ∧ unterrichtErlaubt false .nein .zugestimmt = .offen := by decide

/-- Wofür die Klinik jemanden aufnimmt oder länger behält. -/
inductive Zweck where
  | unterricht
  | medizinischeForschung
  | anderer
  deriving DecidableEq, Repr

/-- § 43 Abs 1: Darf die Klinik jemanden aufnehmen, der kein Spital braucht oder sonst nicht dafür geeignet ist, oder einen Patienten länger behalten als sonst zulässig? `klinik`: Universitätsklinik als Abteilung eines öffentlichen Spitals. `ausnahme`: Es ist ein Ausnahmefall.
    * @key 10010285/p43/abs1/satz1 -/
def ohneBedarfAufnehmen (klinik : Bool) (ausnahme : Wertung) (z : Zweck) : Wertung :=
  if klinik && z != .anderer then ausnahme else .offen

/-- **Aufnahme für Unterricht und Forschung:** Sie ist an der Universitätsklinik möglich, aber nur ausnahmsweise. -/
theorem aufnahme_fuer_unterricht :
    [Zweck.unterricht, .medizinischeForschung].all (fun z => ohneBedarfAufnehmen true .ja z == .ja && ohneBedarfAufnehmen true .nein z == .nein && ohneBedarfAufnehmen false .ja z == .offen) = true ∧ ohneBedarfAufnehmen true .ja .anderer = .offen := by decide

/-- Wer das Honorar vereinbaren will. -/
inductive Arzt where
  | klinikvorstand
  | leiterKlinischeAbteilung
  /-- Jeder andere Arzt, auch der Primar eines Spitals ohne Universität. -/
  | anderer
  deriving DecidableEq, Repr

/-- Wen er behandelt. -/
inductive Patient where
  | sonderklasse
  | ambulantAufEigeneKosten
  | allgemeineKlasse
  /-- Ambulant auf Kosten einer Kasse. -/
  | ambulantAufKassenkosten
  deriving DecidableEq, Repr

/-- § 46 Abs 1: Darf der Arzt ein besonderes Honorar vereinbaren? `aufWunschPersoenlich`: Er behandelt den Patienten auf dessen Wunsch persönlich. Pflegegebühr und Sondergebühr sind daneben zu zahlen. Für stationäre Patienten schließt § 27 Abs 5 andere Entgelte aus. `landesrechtErfuellt`: Was das Land dafür zusätzlich verlangt, liegt vor, etwa eine Vereinbarung mit dem Betreiber. Für andere Ärzte ist es `offen`, das regelt das Land.
    * @key 10010285/p46/abs1 -/
def honorarErlaubt (a : Arzt) (p : Patient) (aufWunschPersoenlich landesrechtErfuellt : Bool) : Wertung :=
  if a = .anderer then .offen else match p with
    | .sonderklasse | .ambulantAufEigeneKosten => ofBool (aufWunschPersoenlich && landesrechtErfuellt)
    | .allgemeineKlasse => .nein
    | .ambulantAufKassenkosten => .offen

/-- **Honorar des Klinikchefs:** In der Sonderklasse und bei Selbstzahlern geht es, wenn er auf Wunsch persönlich behandelt. In der allgemeinen Klasse geht es nie. -/
theorem honorar_des_klinikchefs :
    [Arzt.klinikvorstand, .leiterKlinischeAbteilung].all (fun a => [Patient.sonderklasse, .ambulantAufEigeneKosten].all (fun p => honorarErlaubt a p true true == .ja && honorarErlaubt a p false true == .nein && honorarErlaubt a p true false == .nein) && honorarErlaubt a .allgemeineKlasse true true == .nein && honorarErlaubt a .ambulantAufKassenkosten true true == .offen) = true ∧
    honorarErlaubt .anderer .sonderklasse true true = .offen := by decide

/-- Wer Geld für die Nutzung der Universitätsklinik verlangen kann. -/
inductive Berechtigter where
  | betreiberDesSpitals
  /-- Der Bund als Träger der Universität. -/
  | bund
  deriving DecidableEq, Repr

/-- § 46 Abs 3 Satz 1: Wer kann eine Vergütung verlangen, wenn für eine wissenschaftliche Arbeit an der Universitätsklinik Personal oder Geräte des Spitals gebraucht werden? `klinik`: Es ist eine Universitätsklinik, nur für sie gilt der Paragraf. `auftragDritter`: Die Arbeit geschieht im Auftrag Dritter. `bundTraegtKosten`: Der Bund trägt diese Kosten als klinischen Mehraufwand (§ 55).
    * @key 10010285/p46/abs3/satz1 -/
def verguetung (klinik auftragDritter nutztSpital bundTraegtKosten : Bool) : Option Berechtigter :=
  if klinik && auftragDritter && nutztSpital then some (if bundTraegtKosten then .bund else .betreiberDesSpitals) else none

/-- **Auftragsforschung an der Universitätsklinik:** Nutzt sie Personal oder Geräte des Spitals, kann der Betreiber Geld verlangen, oder der Bund, wenn er die Kosten trägt. -/
theorem auftragsforschung_kostet :
    verguetung true true true false = some .betreiberDesSpitals ∧ verguetung true true true true = some .bund ∧ verguetung true false true false = none ∧ verguetung true true false false = none ∧ verguetung false true true false = none := by decide

end AustrianLawLean.KAKuG.UnterrichtUndHonorar
