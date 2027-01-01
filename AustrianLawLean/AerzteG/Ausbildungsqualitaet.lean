import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Ausbildungsqualität, Teilzeit und Spezialisierung (§§ 11 bis 11b)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 11 (`NOR40260684`), § 11a (`NOR40260685`), § 11b (`NOR40250626`).
Geltung: § 11 Abs 1 bis 5, 8 und 9 in dieser Form seit 1. Juni 2026 (§ 263 Abs 3). Frühere Fassungen rechnet das Modul
nicht.

Zitate:
* **§ 11 Abs 3 Satz 2:** „Eine Ausbildung einer Ärztin/eines Arztes in einer Abteilung oder sonstigen
  Organisationseinheit, die unter deren/dessen Leitung steht, ist unzulässig.“
* **§ 11 Abs 8 Satz 4** (Auszug): „Von den 35 Wochenstunden sind jedenfalls 25 Stunden in der Zeit zwischen 7.00 Uhr und
  16.00 Uhr zu absolvieren“.
* **§ 11 Abs 9 Satz 2:** „Die vereinbarte Teilzeitbeschäftigung muss mindestens zwölf Stunden pro Woche betragen.“
* **§ 11a Abs 1 Satz 2:** „Die Spezialisierung darf die Dauer von sechsunddreißig Monaten nicht überschreiten.“

## Rechtsprechung

Justiz (Rechtssätze, 1. Jänner 2027; auch unter „ÄrzteG §N“ gesucht, dort nur Treffer zu älteren Ärztegesetzen mit anderer
Zählung): zu §§ 11, 11a und 11b je 0 Treffer. VwGH: zu §§ 11a und 11b 0 Treffer, zu § 11 einer
(2008/11/0124) zu den Additivfächern der Fassung BGBl. I Nr. 140/2003, hier nicht verwertet. VfGH nicht abgefragt.

## Spannungen

### § 11b Abs 5 verweist auf „Abs. 4b“

**Art:** Wortlaut. **Wortlaut:** „Als Leistungszahlen gemäß Abs. 4b Z 1 lit. c“; § 11b hat keinen Abs 4b, die
Leistungszahlen nennt § 11b Abs 4 Z 1 lit c. **Modell:** Das Modell rechnet die Leistungszahlen nicht.

## Annahmen

* Die Verlängerung bei Teilzeit ist im Gesetz nur „entsprechend“; das Modell rechnet sie als Verhältnis der
  vereinbarten zu den Vollzeitstunden (Lesart, `teilzeitDauerErreicht`). Die Vollzeitstunden sind Eingabe.
* Ob eine Bestätigung verlangt wurde oder eine Einrichtung die fachlichen Erfordernisse erfüllt, ist Angabe.

## Nicht modelliert

* Unterbrechungen der Ausbildung (Krankheit, Karenz): § 11 sagt dazu nichts.
* Die Dienste in der Nacht, am Wochenende und am Feiertag, der Ausbildungsplan und die Verordnung über Spezialisierungen
  (§ 11a Abs 3).

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p11/abs1: Pflicht zur bestqualifizierenden Ausbildung und theoretischen Unterweisung ohne Rechengröße`
* `@nicht-modelliert 10011138/p11/abs2: Vorlage eines Ausbildungsplans ohne genannte Folge`
* `@nicht-modelliert 10011138/p11/abs4: Unterstützung durch einen Facharzt ist eine Möglichkeit ohne Rechtsfolge`
* `@nicht-modelliert 10011138/p11/abs5/satz1: laufende Überprüfung der Kenntnisse ohne genannte Folge`
* `@nicht-modelliert 10011138/p11/abs8/satz2: Nacht-, Wochenend- und Feiertagsdienste „sofern fachlich erforderlich“, ohne Maß`
* `@nicht-modelliert 10011138/p11/abs8/satz3: Zeitliche Lage „möglichst“ in den Hauptzeiten, ohne Maß`
* `@nicht-modelliert 10011138/p11/abs9/satz3: eingeschränkte Dienste bei Teilzeit ohne Maß`
* `@nicht-modelliert 10011138/p11a/abs3: Verordnungsermächtigung der Ärztekammer`
* `@nicht-modelliert 10011138/p11b/abs4: Nachweis mit Schablonen, Leistungszahlen und Richtzahlen; die Verordnung ist nicht gelesen`
* `@nicht-modelliert 10011138/p11b/abs5: Herkunft der Leistungszahlen und Bereitstellung durch den Minister`
* `@nicht-modelliert 10011138/p11b/abs11: Vorlage eines Weiterbildungsplans ohne genannte Folge`
-/

-- Modultabelle: §§ 11, 11a, 11b ÄrzteG (eigene Abteilung, Kernzeit, Teilzeit, Spezialisierung) | `aerzteg_teilzeit_mindestens_zwoelf`, `aerzteg_spezialisierung_hoechstens_36`, `aerzteg_kernzeit_grenzen`

namespace AustrianLawLean.AerzteG.Ausbildungsqualitaet

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p11/abs3
    § 11 Abs 3: Ausbildungsverantwortlich ist der Leiter der Stätte oder der Abteilung für die Basisausbildung; in der
    eigenen Abteilung darf eine Ärztin nicht ausgebildet werden. -/
def ausbildungInAbteilungZulaessig (abteilungUnterEigenerLeitung : Bool) : Wertung :=
  if abteilungUnterEigenerLeitung then .nein else .offen

/-- @key 10011138/p11/abs5/satz2
    § 11 Abs 5 Satz 2: Bestätigung auf Verlangen: bei der Allgemeinmedizin nach jedem Teil der Grundausbildung, sonst
    nach der Hälfte der Ausbildungszeit der Sonderfach-Grundausbildung. -/
def bestaetigungGeschuldet (verlangt allgemeinmedizin teilAbgeschlossen : Bool) (absolvierteMonate grundMonate : Nat) : Bool :=
  verlangt && (if allgemeinmedizin then teilAbgeschlossen else decide (grundMonate ≤ 2 * absolvierteMonate))

/-- @key 10011138/p11/abs8/satz1, 10011138/p11/abs8/satz4
    § 11 Abs 8: Kernausbildungszeit von 35 Wochenstunden, davon mindestens 25 zwischen 7 und 16 Uhr. Ausnahmen aus dem
    KA-AZG und Teilzeit nach Abs 9 (`abweichung`) lassen es offen. Nacht-, Wochenend- und Feiertagsdienste (`zusatzdienste`)
    sind bei den 25 Stunden „entsprechend zu berücksichtigen“; mit ihnen sind weniger als 25 Stunden offen. -/
def kernzeitEingehalten (wochenstunden zwischen7und16 : Nat) (abweichung zusatzdienste : Bool) : Wertung :=
  if abweichung then .offen
  else if decide (wochenstunden ≠ 35) then .nein
  else if 25 ≤ zwischen7und16 then .ja
  else if zusatzdienste then .offen else .nein

/-- @key 10011138/p11/abs9/satz1, 10011138/p11/abs9/satz2
    § 11 Abs 9: Teilzeit kann auf Wunsch der Turnusärztin vereinbart werden, mindestens zwölf Stunden pro Woche, unter
    Wahrung der Qualität. -/
def teilzeitVereinbarungZulaessig (aufWunsch : Bool) (wochenstunden : Nat) (qualitaetGewahrt : Wertung) : Wertung :=
  if !aufWunsch || decide (wochenstunden < 12) then .nein else qualitaetGewahrt

/-- @key 10011138/p11/abs9/satz4
    § 11 Abs 9 Satz 4: Die Dauer verlängert sich entsprechend: absolvierte Monate in Teilzeit erreichen die Mindestdauer,
    wenn ihr Stundenanteil sie deckt (Lesart). Mehr als die Vollzeitstunden verkürzen die Dauer nicht. -/
def teilzeitDauerErreicht (absolvierteMonate wochenstunden vollzeitStunden mindestMonate : Nat) : Bool :=
  decide (0 < vollzeitStunden) &&
    decide (mindestMonate * vollzeitStunden ≤ absolvierteMonate * min wochenstunden vollzeitStunden)

/-- @key 10011138/p11a/abs1/satz1, 10011138/p11a/abs1/satz2
    § 11a Abs 1: Spezialisierung nach der Ausbildung zum Arzt für Allgemeinmedizin oder Facharzt, höchstens 36 Monate. -/
def spezialisierungZulaessig (ausbildungAbgeschlossen : Bool) (monate : Nat) : Bool :=
  ausbildungAbgeschlossen && decide (monate ≤ 36)

/-- @key 10011138/p11a/abs2
    § 11a Abs 2: Die Spezialisierung wird in anerkannten Spezialisierungsstätten absolviert. -/
def spezialisierungOrtZulaessig (einrichtungNachZ1bis3 alsStaetteAnerkannt : Bool) : Bool :=
  einrichtungNachZ1bis3 && alsStaetteAnerkannt

/-- @key 10011138/p11/abs6, 10011138/p11b/abs8
    § 11 Abs 6 und § 11b Abs 8: Änderungen der maßgeblichen Umstände sind unverzüglich schriftlich bekanntzugeben. -/
def aenderungsmeldungOffen (massgeblicheAenderung bekanntgegeben : Bool) : Bool :=
  massgeblicheAenderung && !bekanntgegeben

/-- Die Voraussetzungen des § 11b Abs 1 Z 1 bis 5. -/
structure Spezialisierungsstaette where
  /-- Z 1: Anleitung durch Ärzte mit der entsprechenden Spezialisierung. -/
  anleitungMitSpezialisierung : Bool
  /-- Z 2: Wochenstunden aller Ärzte mit Spezialisierung, die für die Stellen beschäftigt sind. -/
  wochenstunden : Nat
  /-- Z 2: ein Arzt ist Spezialisierungsverantwortlicher. -/
  verantwortlicherBenannt : Bool
  /-- Zahl der beantragten Spezialisierungsstellen. -/
  stellen : Nat
  /-- Z 3: ausreichendes Leistungsspektrum (bei Lehrpraxen auch die Patientenfrequenz). -/
  leistungsspektrum : Wertung
  /-- Z 4: Einrichtungen, Geräte, Material. -/
  ausstattung : Bool
  /-- Z 5: schriftliches Konzept. -/
  konzept : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p11b/abs1
    § 11b Abs 1: Die Anerkennung als Spezialisierungsstätte ist zu erteilen, wenn alle Voraussetzungen gewährleistet
    sind; je Stelle mindestens 35 Wochenstunden mit der Spezialisierung. -/
def spezialisierungsstaette (s : Spezialisierungsstaette) : Wertung :=
  if !s.anleitungMitSpezialisierung || decide (s.wochenstunden < 35 * s.stellen) || !s.verantwortlicherBenannt ||
      !s.ausstattung || !s.konzept then .nein
  else s.leistungsspektrum

/-- @key 10011138/p11b/abs2, 10011138/p11b/abs3
    § 11b Abs 2 und 3: Antrag mit Unterlagen; ein Verbundantrag braucht die gemeinsame Antragstellung und die
    Einverständniserklärungen, eine Teilanerkennung gibt es nicht. -/
def verbundAntragZulaessig (gemeinsam einverstaendnisAller teilanerkennung : Bool) : Bool :=
  gemeinsam && einverstaendnisAller && !teilanerkennung

/-- @key 10011138/p11b/abs6
    § 11b Abs 6: Auflagen und Bedingungen, wenn für gesetzmäßige Weiterbildung, Niveau oder Voraussetzungen geboten. -/
def spezialisierungAuflagenPflicht (gebotenAusbildung gebotenNiveau gebotenVoraussetzungen : Wertung) : Wertung :=
  Wertung.oder gebotenAusbildung (Wertung.oder gebotenNiveau gebotenVoraussetzungen)

/-- @key 10011138/p11b/abs7
    § 11b Abs 7: Rückwirkung nur auf Antrag, höchstens ein Jahr (zurück vom Antrag) und nur ohne Unterbrechung. -/
def spezialisierungRueckwirkung (antrag : Bool) (antragstag beginnWirkung : Datum) (ununterbrochen : Bool) : Bool :=
  antrag && Datum.le antragstag (Datum.plusJahre beginnWirkung 1) && ununterbrochen

/-- @key 10011138/p11b/abs9
    § 11b Abs 9: Rücknahme oder Einschränkung bei ursprünglichem Mangel, Wegfall, Nichterfüllung oder Veränderungen; bei
    Umstrukturierung ist zu melden, die Anerkennung bleibt bei weiter erfüllten Voraussetzungen. -/
def spezialisierungRuecknahme (urspruenglich weggefallen nichtErfuellt veraenderungen : Bool) : Bool :=
  urspruenglich || weggefallen || nichtErfuellt || veraenderungen

/-- @key 10011138/p11b/abs10
    § 11b Abs 10: Die Anerkennung einer Lehr- oder Lehrgruppenpraxis erlischt mit der Schließung oder mit Einstellung,
    Untersagung oder Erlöschen der Berufsberechtigung des Inhabers oder Verantwortlichen, und zwar erst mit der Eintragung
    dieses Datums in die Ärzteliste (`eingetragen`). -/
def spezialisierungErlischt (praxisGeschlossen berufsausuebungEingestellt untersagt berechtigungErloschen : Bool)
    (eingetragen : Bool) : Bool :=
  (praxisGeschlossen || berufsausuebungEingestellt || untersagt || berechtigungErloschen) && eingetragen

/-- @key 10011138/p11b/abs12
    § 11b Abs 12: Keine Spezialisierung in einer Abteilung unter eigener Leitung. -/
def spezialisierungInEigenerAbteilung (unterEigenerLeitung : Bool) : Wertung :=
  if unterEigenerLeitung then .nein else .offen

/-- Teilzeit unter zwölf Stunden ist nicht vereinbar; bei 20 von 40 Stunden dauert es doppelt so lang. -/
theorem aerzteg_teilzeit_mindestens_zwoelf :
    teilzeitVereinbarungZulaessig true 11 .ja = .nein ∧ teilzeitVereinbarungZulaessig true 12 .ja = .ja ∧
    teilzeitDauerErreicht 72 20 40 36 = true ∧ teilzeitDauerErreicht 71 20 40 36 = false ∧
    teilzeitDauerErreicht 35 60 40 36 = false ∧ teilzeitDauerErreicht 36 40 40 36 = true ∧
    teilzeitDauerErreicht 36 40 0 36 = false ∧ teilzeitDauerErreicht 36 1 1 36 = true := by
  decide

/-- Eine Spezialisierung darf höchstens 36 Monate dauern. -/
theorem aerzteg_spezialisierung_hoechstens_36 :
    spezialisierungZulaessig true 36 = true ∧ spezialisierungZulaessig true 37 = false ∧
    spezialisierungZulaessig false 12 = false := by
  decide

/-- Kernzeit: 35 Stunden, davon mindestens 25 zwischen 7 und 16 Uhr. -/
theorem aerzteg_kernzeit_grenzen :
    kernzeitEingehalten 35 25 false false = .ja ∧ kernzeitEingehalten 35 24 false false = .nein ∧
    kernzeitEingehalten 35 24 false true = .offen ∧ kernzeitEingehalten 36 25 false true = .nein ∧
    kernzeitEingehalten 34 25 false false = .nein ∧ kernzeitEingehalten 35 20 true false = .offen := by
  decide

/-- Beispiel: alle Voraussetzungen des § 11b Abs 1 erfüllt, zwei Stellen mit 70 Wochenstunden. -/
def spezErfuellt : Spezialisierungsstaette :=
  { anleitungMitSpezialisierung := true, wochenstunden := 70, verantwortlicherBenannt := true, stellen := 2,
    leistungsspektrum := .ja, ausstattung := true, konzept := true }

example :
    spezialisierungsstaette spezErfuellt = .ja ∧
    spezialisierungsstaette { spezErfuellt with wochenstunden := 69 } = .nein ∧
    spezialisierungsstaette { spezErfuellt with anleitungMitSpezialisierung := false } = .nein ∧
    spezialisierungsstaette { spezErfuellt with verantwortlicherBenannt := false } = .nein ∧
    spezialisierungsstaette { spezErfuellt with ausstattung := false } = .nein ∧
    spezialisierungsstaette { spezErfuellt with konzept := false } = .nein ∧
    spezialisierungsstaette { spezErfuellt with leistungsspektrum := .offen } = .offen := by
  decide

example :
    ausbildungInAbteilungZulaessig true = .nein ∧ ausbildungInAbteilungZulaessig false = .offen ∧
    bestaetigungGeschuldet true true true 0 0 = true ∧ bestaetigungGeschuldet true true false 12 12 = false ∧
    bestaetigungGeschuldet true false false 14 27 = true ∧ bestaetigungGeschuldet true false false 13 27 = false ∧
    bestaetigungGeschuldet false true true 0 0 = false ∧
    teilzeitVereinbarungZulaessig false 20 .ja = .nein ∧ teilzeitVereinbarungZulaessig true 20 .offen = .offen ∧
    spezialisierungOrtZulaessig true true = true ∧ spezialisierungOrtZulaessig true false = false ∧
    spezialisierungOrtZulaessig false true = false ∧
    aenderungsmeldungOffen true false = true ∧ aenderungsmeldungOffen true true = false ∧
    aenderungsmeldungOffen false false = false := by
  decide

example :
    verbundAntragZulaessig true true false = true ∧ verbundAntragZulaessig false true false = false ∧
    verbundAntragZulaessig true false false = false ∧ verbundAntragZulaessig true true true = false ∧
    spezialisierungAuflagenPflicht .nein .nein .nein = .nein ∧ spezialisierungAuflagenPflicht .ja .nein .nein = .ja ∧
    spezialisierungAuflagenPflicht .nein .ja .nein = .ja ∧ spezialisierungAuflagenPflicht .nein .nein .ja = .ja ∧
    spezialisierungRueckwirkung true ⟨2027, 2, 1⟩ ⟨2026, 2, 1⟩ true = true ∧
    spezialisierungRueckwirkung true ⟨2027, 2, 1⟩ ⟨2026, 1, 31⟩ true = false ∧
    spezialisierungRueckwirkung false ⟨2027, 2, 1⟩ ⟨2026, 2, 1⟩ true = false ∧
    spezialisierungRueckwirkung true ⟨2027, 2, 1⟩ ⟨2026, 2, 1⟩ false = false ∧
    spezialisierungRuecknahme false false false false = false ∧ spezialisierungRuecknahme true false false false = true ∧
    spezialisierungRuecknahme false true false false = true ∧ spezialisierungRuecknahme false false true false = true ∧
    spezialisierungRuecknahme false false false true = true ∧
    spezialisierungErlischt false false false false true = false ∧ spezialisierungErlischt true false false false true = true ∧
    spezialisierungErlischt false true false false true = true ∧ spezialisierungErlischt false false true false true = true ∧
    spezialisierungErlischt false false false true true = true ∧ spezialisierungErlischt true false false true false = false ∧
    spezialisierungInEigenerAbteilung true = .nein ∧ spezialisierungInEigenerAbteilung false = .offen := by
  decide

/-- Genau die Hälfte der Grundausbildung genügt. -/
example : bestaetigungGeschuldet true false false 14 28 = true := by decide

end AustrianLawLean.AerzteG.Ausbildungsqualitaet
