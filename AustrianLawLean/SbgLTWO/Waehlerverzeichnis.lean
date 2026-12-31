import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landtagswahlordnung 1998: Wählerverzeichnis, Berichtigung und Beschwerde (§§ 22a bis 32)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht am 31. Dezember 2026 (Gesetzesnummer `10001107`), CC BY 4.0, und die ab 1. Jänner 2027 geltende
Fassung nach LGBl. Nr. 142/2026. Dokumentnummern: § 22a `LSB40026591`, § 24 `LSB40026590`, § 25 `LSB40026592`, § 27
`LSB40027531`, § 28 `LSB40026595`, § 29 `LSB40026596`, § 30 `LSB40026597`, § 31 `LSB40026598`, § 110 `LSB40026670`.

Zitate (wörtlich):
* **§ 22a Abs 3 Z 3:** „vor dem 1. Jänner des Jahres der Eintragung das 14. Lebensjahr vollendet haben und“
* **§ 22a Abs 4:** „Nach dem Ablauf von zehn Jahren nach der für die Eintragung maßgeblichen Verlegung des Hauptwohnsitzes in das Ausland ist eine erfasste Person jedenfalls zu streichen.“
* **§ 25 Abs 1:** „Am 32. Tag nach dem Stichtag hat der Bürgermeister das Wählerverzeichnis in einem allgemein zugänglichen Amtsraum durch fünf Tage zur öffentlichen Einsichtnahme aufzulegen.“
* **§ 28 Abs 2:** „Die Berichtigungsanträge müssen bei der Stelle, bei der sie einzubringen sind, noch vor Ablauf des Einsichtszeitraums einlangen.“
* **§ 28 Abs 4:** „Wer offensichtlich mutwillig Berichtigungsanträge stellt, begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 500 Euro und für den Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einer Woche zu bestrafen.“
* **§ 31 Abs 1 Satz 1:** „Gegen die Entscheidung gemäß § 30 Abs 1 können der Antragsteller sowie der von der Entscheidung Betroffene binnen zwei Tagen nach Zustellung der Entscheidung bei der Gemeinde schriftlich Beschwerde einbringen.“
* **§ 110 Abs 1 Satz 1:** „Der Beginn und Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Sonntage oder andere öffentliche Ruhetage nicht behindert.“

## Fassung ab 1. Jänner 2027 (LGBl. Nr. 142/2026, § 113 Abs 7)

* § 24 Abs 1 knüpft an den Stichtag „um 24:00 Uhr“ an.
* § 27 Abs 1: Die Abschriften für die Parteien sind spätestens am 42. Tag nach dem Stichtag auszufolgen (bisher: am ersten Tag
  der Auflage, also am 32. Tag). Die Frist für das Verlangen (29. Tag) bleibt.
* § 28 Abs 3: Bei mehreren Antragstellern ohne Zustellungsbevollmächtigten gilt der zuerst Unterzeichnete.
* § 30 Abs 4: Wer als Auslandsösterreicher noch vor Ende der Einsicht in die Wählerevidenz kommt, ist auch in das
  Wählerverzeichnis aufzunehmen.

Die Kundmachung enthält keine Übergangsregel für eine laufende Wahl. **Lesart des Modells:** Maßgeblich ist die Fassung am
Tag der jeweiligen Handlung.

## Geltungsbeginn

Dokumentnummern dazu: § 113 `LSB40027532`.

Modelliert ist die ab 1. Dezember 2022 geltende Fassung (LGBl. Nr. 98/2022, § 113 Abs 5: „treten mit dem auf die Kundmachung
dieses Gesetzes folgenden Monatsersten in Kraft“) und die ab 1. Jänner 2027 geltende (§ 113 Abs 7, LGBl. Nr. 142/2026, ohne
Übergangsbestimmung). Die Entscheidungen über eine Person oder einen Antrag liefern für frühere Tage keine Antwort (`abGeltungsbeginn`); die reinen Fristtage sind nur für diesen Zeitraum gerechnet. Fristen aus dem Frühjahr 2020 liegen vor diesem Zeitraum.

## Annahmen (Lesarten)

(1) „Am 32. Tag nach dem Stichtag“ ist der Stichtag plus 32 Kalendertage; „durch fünf Tage“ zählt diesen Tag mit (letzter Tag:
Stichtag plus 36). Samstage und Feiertage zählen (§ 110 Abs 1), auch wenn an ihnen die Einsicht unterbleiben kann.
(2) Die Frist von zwei Tagen nach Zustellung endet am zweiten Tag nach dem Tag der Zustellung; ein freier Tag verschiebt sie
nicht (§ 110 Abs 1). (3) Die zehn Jahre des § 22a Abs 3 Z 1 und Abs 4 rechnen kalendarisch ab dem Tag der Verlegung. (4) „Vor dem 1. Jänner“ vollendet: Liegt der 14. Geburtstag genau am 1. Jänner des Eintragungsjahres, lässt das Modell die
Antwort offen (`vierzehn_lesarten`).

## Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)

§ 22a Abs 4 Satz 1, Abs 5 und Abs 6 Z 2 verweisen für Antrag und Eintragungsvoraussetzungen auf „Abs 2“. Abs 2 zählt aber nur
die Angaben auf, die die Evidenz enthält; Antrag und Voraussetzungen stehen in Abs 3. Das Modell liest die Verweise als
Verweise auf Abs 3 (Lesart).

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes (VwGH, Landesverwaltungsgerichte, VfGH; 31. 12. 2026) fand keinen Rechtssatz zu
diesen Bestimmungen.

## Nicht modelliert

Die Führung der Verzeichnisse und Muster (§ 23), Abschriften der Auslandsevidenz (§ 22a Abs 7 und 8), Kundmachungsinhalt
(§ 25 Abs 2), Richtigstellung nach Rechtskraft (§ 30 Abs 2 und 3), Abschluss und Zahlenmeldungen (§§ 32, 32a),
die Online-Prüfung nach § 25 Abs 3 in der Fassung 2027; die Wiederholungswahl nach Aufhebung (§§ 103 bis 105: altes
Verzeichnis unverändert); ob die Frist des § 22a Abs 6 die Einsicht überdauert; das Schriftformerfordernis des Antrags
nach § 22a Abs 3.
-/

-- Modultabelle: §§ 22a, 24, 25, 27, 28, 29, 30, 31 Salzburger Landtagswahlordnung 1998 (Wählerverzeichnis, bis 2026 und ab 2027) | `antrag_nach_einsicht_unzulaessig`, `abschriften_spaeter_ab_2027`, `evidenz_nach_zehn_jahren_nie`

namespace AustrianLawLean.SbgLTWO.Verzeichnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Erster Tag der Fassung nach LGBl. Nr. 142/2026 (§ 113 Abs 7). -/
def beginn2027 : Datum := ⟨2027, 1, 1⟩

/-- Gilt am Tag `d` die Fassung 2027? (Lesart: Tag der Handlung.) -/
def neu (d : Datum) : Bool := Datum.le beginn2027 d

/-- Erster Tag der modellierten Fassung (LGBl. Nr. 98/2022). -/
def geltungsbeginn : Datum := ⟨2022, 12, 1⟩

/-- Liegt der Tag im modellierten Zeitraum? -/
def abGeltungsbeginn (tag : Datum) : Bool := Datum.le geltungsbeginn tag

/-- `n` Kalendertage nach `d`. -/
def tageNach (d : Datum) (n : Nat) : Datum := Datum.plusTage d n

/-! ## § 22a: Wählerevidenz für Wahlberechtigte im Ausland -/

/-- Die Tatsachen zum Antrag auf Eintragung in die Wählerevidenz für Wahlberechtigte im Ausland. -/
structure Auslandsantrag where
  /-- Österreichische Staatsbürgerschaft. -/
  staatsbuerger : Bool
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Tag der Verlegung des Hauptwohnsitzes ins Ausland. -/
  verlegung : Datum
  /-- Tag der Antragstellung. -/
  antrag : Datum
  /-- Jahr der Eintragung (nicht vor dem Jahr des Antrags). -/
  eintragungsjahr : Nat
  /-- Der Hauptwohnsitz vor der Verlegung war in dieser Gemeinde. -/
  wohnsitzInDieserGemeinde : Bool
  /-- Er war der letzte Hauptwohnsitz in Österreich. -/
  letzterInOesterreich : Bool
  /-- Die Person hält sich zur Zeit der Eintragung noch im Ausland auf. -/
  imAusland : Bool
  /-- Vom Wahlrecht ausgeschlossen. -/
  ausgeschlossen : Bool

/-- Sind seit der Verlegung höchstens zehn Jahre vergangen (Tag `d`)? -/
def innerhalbZehnJahre (verlegung d : Datum) : Bool := Datum.le d (verlegung.plusJahre 10)

/-- § 22a Abs 3 Z 3, enge Lesart: Der 14. Geburtstag liegt spätestens am 31. Dezember vor dem Eintragungsjahr. -/
def vierzehnVorJahresbeginn (geburt : Datum) (jahr : Nat) : Bool :=
  Datum.vollendetAmAnfang geburt (Datum.vortag ⟨jahr, 1, 1⟩) 14

/-- Weite Lesart: Das Lebensjahr ist schon mit Ablauf des Tages vor dem Geburtstag vollendet, also zählt auch der Geburtstag
am 1. Jänner des Eintragungsjahres. -/
def vierzehnGegenlesart (geburt : Datum) (jahr : Nat) : Bool := Datum.vollendetAmAnfang geburt ⟨jahr, 1, 1⟩ 14

/-- Die übrigen Voraussetzungen des § 22a Abs 3, ohne das Alter. -/
def uebrigeVoraussetzungen (a : Auslandsantrag) : Bool :=
  a.staatsbuerger && innerhalbZehnJahre a.verlegung a.antrag && a.wohnsitzInDieserGemeinde && a.letzterInOesterreich &&
    a.imAusland && !a.ausgeschlossen

/-- § 22a Abs 3: Ist die Person auf ihren Antrag einzutragen? `none`: vor der modellierten Fassung, Eintragungsjahr vor
dem Antrag, oder alles andere liegt
vor und nur die beiden Lesarten zum Alter gehen auseinander. -/
def einzutragen (a : Auslandsantrag) : Option Bool :=
  if !abGeltungsbeginn a.antrag || decide (a.eintragungsjahr < a.antrag.jahr) then none
  else if !uebrigeVoraussetzungen a then some false
  else if vierzehnVorJahresbeginn a.geburt a.eintragungsjahr then some true
  else if vierzehnGegenlesart a.geburt a.eintragungsjahr then none
  else some false

/-- § 22a Abs 4: Ist eine eingetragene Person am Tag `d` zu streichen? Auf Antrag, bei Wegfall der Voraussetzungen oder nach
Ablauf der zehn Jahre („jedenfalls“). -/
def zuStreichen (verlegung d : Datum) (beantragt voraussetzungenEntfallen : Bool) : Option Bool :=
  if !abGeltungsbeginn d then none else some <| beantragt || voraussetzungenEntfallen || !innerhalbZehnJahre verlegung d

/-- Nach Ablauf der zehn Jahre ist jedenfalls zu streichen, auch ohne Antrag und ohne sonstigen Wegfall. -/
theorem evidenz_nach_zehn_jahren_nie (verlegung d : Datum) (h : innerhalbZehnJahre verlegung d = false)
    (he : abGeltungsbeginn d = true) (x y : Bool) : zuStreichen verlegung d x y = some true := by
  simp [zuStreichen, h, he]

/-- § 22a Abs 6: Berichtigungsantrag gegen Streichung oder Nichteintragung bis zwei Wochen nach der Verständigung. -/
def berichtigungAuslandBis (verstaendigung : Datum) : Datum := tageNach verstaendigung 14

/-- Beispiel: Verlegung am 1. 3. 2017, Antrag am 1. 3. 2027 ist noch innerhalb, am 2. 3. 2027 nicht mehr. -/
def musterAntrag : Auslandsantrag :=
  { staatsbuerger := true, geburt := ⟨1990, 5, 1⟩, verlegung := ⟨2017, 3, 1⟩, antrag := ⟨2027, 3, 1⟩, eintragungsjahr := 2027,
    wohnsitzInDieserGemeinde := true, letzterInOesterreich := true, imAusland := true, ausgeschlossen := false }

example : einzutragen musterAntrag = some true := by decide +kernel
/-- Vor dem 1. Dezember 2022 gibt das Modell keine Antwort. -/
example : einzutragen { musterAntrag with antrag := ⟨2022, 11, 30⟩ } = none := by decide +kernel
example : einzutragen { musterAntrag with imAusland := false } = some false := by decide +kernel
example : einzutragen { musterAntrag with antrag := ⟨2027, 3, 2⟩ } = some false := by decide +kernel
/-- Maßgeblich ist das Jahr der Eintragung: Antrag im Dezember 2026, Eintragung 2027, geboren im Juni 2012. -/
example : einzutragen { musterAntrag with antrag := ⟨2026, 12, 15⟩, geburt := ⟨2012, 6, 1⟩ } = some true ∧
    einzutragen { musterAntrag with antrag := ⟨2026, 12, 15⟩, eintragungsjahr := 2026, geburt := ⟨2012, 6, 1⟩ } = some false ∧
    einzutragen { musterAntrag with eintragungsjahr := 2026 } = none := by decide +kernel
/-- Die Lesarten unterscheiden sich nur beim Geburtstag am 1. Jänner. Wer am 1. 1. 2013 geboren ist, bekommt beim Antrag 2027
keine feste Antwort; einen Tag früher geboren ja, einen Tag später nein. -/
theorem vierzehn_lesarten :
    einzutragen { musterAntrag with geburt := ⟨2013, 1, 1⟩ } = none ∧
    einzutragen { musterAntrag with geburt := ⟨2012, 12, 31⟩ } = some true ∧
    einzutragen { musterAntrag with geburt := ⟨2013, 1, 2⟩ } = some false ∧
    einzutragen { musterAntrag with geburt := ⟨2013, 1, 1⟩, imAusland := false } = some false := by
  decide +kernel
example : berichtigungAuslandBis ⟨2027, 1, 25⟩ = ⟨2027, 2, 8⟩ := by decide +kernel

/-! ## § 24: Ort der Eintragung -/

/-- Wahlberechtigung nach § 20 Abs 1 Z 1 (Hauptwohnsitz im Land) oder Z 2 (im Ausland). -/
inductive Grundlage where
  | inland
  | ausland
  deriving DecidableEq, Repr

/-- § 24 Abs 1 und 3: die Gemeinde, in deren Verzeichnis einzutragen ist. `amStichtag` ist der Hauptwohnsitz am Stichtag,
`vorWegzug` der vor der Verlegung ins Ausland, `vorAnhaltung` der zuletzt vor einer Festnahme oder Anhaltung begründete
(`none`: die Person ist nicht angehalten). -/
def eintragungsort (g : Grundlage) (amStichtag vorWegzug : Nat) (vorAnhaltung : Option Nat) : Nat :=
  match g with
  | .inland => vorAnhaltung.getD amStichtag
  | .ausland => vorWegzug

/-- Angehaltene werden am früheren Hauptwohnsitz eingetragen, nicht am Ort der Anhaltung. -/
example : eintragungsort .inland 7 0 (some 3) = 3 ∧ eintragungsort .inland 7 0 none = 7 ∧
    eintragungsort .ausland 7 5 none = 5 := by decide

/-! ## §§ 25 und 28: Einsicht und Berichtigungsantrag -/

/-- § 25 Abs 1: erster Tag der Auflage. -/
def auflageBeginn (stichtag : Datum) : Datum := tageNach stichtag 32

/-- Letzter Tag der fünftägigen Auflage. -/
def auflageEnde (stichtag : Datum) : Datum := tageNach stichtag 36

/-- Liegt der Tag `d` im Einsichtszeitraum? -/
def imEinsichtszeitraum (stichtag d : Datum) : Bool :=
  Datum.le (auflageBeginn stichtag) d && Datum.le d (auflageEnde stichtag)

/-- Was ein Berichtigungsantrag begehrt. -/
inductive Begehren where
  /-- Aufnahme eines Wahlberechtigten. -/
  | aufnahme
  /-- Streichung eines Nicht-Wahlberechtigten. -/
  | streichung
  deriving DecidableEq, Repr

/-- Ein Berichtigungsantrag. -/
structure Berichtigung where
  /-- Antragsteller ist österreichischer Staatsbürger. -/
  staatsbuerger : Bool
  /-- Name und Wohnadresse sind angegeben. -/
  nameUndAdresse : Bool
  /-- Schriftlich (sonst mündlich). -/
  schriftlich : Bool
  /-- Zahl der Berichtigungsfälle in diesem Schriftstück. -/
  faelle : Nat
  /-- Tag des Einlangens. -/
  eingelangt : Datum
  /-- Begehren. -/
  begehren : Begehren
  /-- Belege zur Begründung angeschlossen (Aufnahme). -/
  belege : Bool
  /-- Grund angegeben (Streichung). -/
  grund : Bool

/-- Folge eines Antrags: Er ist einzubringen und zu behandeln, ist verspätet bzw. unzulässig, oder er leidet an einem
Mangel, dessen Folge das Gesetz nicht nennt. -/
inductive Antragsfolge where
  /-- Entgegenzunehmen und zu entscheiden. -/
  | zuEntscheiden
  /-- Außerhalb des Einsichtszeitraums oder nicht von einem Staatsbürger. -/
  | unzulaessig
  /-- Vor der modellierten Fassung. -/
  | nichtErfasst
  /-- Mangel (Sammelantrag, fehlende Angaben); § 28 Abs 3 verlangt trotzdem Entgegennahme, die Folge ist offen. -/
  | mangelhaft
  deriving DecidableEq, Repr

/-- § 28 Abs 1 bis 3. Fehlende Belege schließen nicht aus („Alle Berichtigungsanträge, auch mangelhaft belegte, sind
[...] entgegenzunehmen“), deshalb liest die Funktion `belege` nicht. -/
def antragsfolge (stichtag : Datum) (a : Berichtigung) : Antragsfolge :=
  if !abGeltungsbeginn stichtag then .nichtErfasst
  else if !a.staatsbuerger || !imEinsichtszeitraum stichtag a.eingelangt then .unzulaessig
  else if !a.nameUndAdresse || (a.schriftlich && a.faelle != 1) || (a.begehren == .streichung && !a.grund) then .mangelhaft
  else .zuEntscheiden

/-- Nach dem letzten Tag der Einsicht ist ein Berichtigungsantrag nach § 28 Abs 1 unzulässig. Die eigene Frist der
Auslandswahlberechtigten ab der Verständigung (§ 22a Abs 6, `berichtigungAuslandBis`) ist davon nicht erfasst. -/
theorem antrag_nach_einsicht_unzulaessig (stichtag : Datum) (a : Berichtigung)
    (h : Datum.le a.eingelangt (auflageEnde stichtag) = false) (he : abGeltungsbeginn stichtag = true) : antragsfolge stichtag a = .unzulaessig := by
  simp [antragsfolge, imEinsichtszeitraum, h, he]

/-- Fehlende Belege ändern die Folge nicht. -/
theorem belege_unerheblich (stichtag : Datum) (a : Berichtigung) (b : Bool) :
    antragsfolge stichtag { a with belege := b } = antragsfolge stichtag a := by
  simp [antragsfolge]

/-- Muster: rechtzeitiger Aufnahmeantrag (Stichtag 1. 3. 2027, Einsicht 2. bis 6. 4. 2027). -/
def musterBerichtigung : Berichtigung :=
  { staatsbuerger := true, nameUndAdresse := true, schriftlich := true, faelle := 1, eingelangt := ⟨2027, 4, 6⟩,
    begehren := .aufnahme, belege := false, grund := false }

example : auflageBeginn ⟨2027, 3, 1⟩ = ⟨2027, 4, 2⟩ ∧ auflageEnde ⟨2027, 3, 1⟩ = ⟨2027, 4, 6⟩ := by decide +kernel
example : antragsfolge ⟨2027, 3, 1⟩ musterBerichtigung = .zuEntscheiden := by decide +kernel
example : antragsfolge ⟨2027, 3, 1⟩ { musterBerichtigung with eingelangt := ⟨2027, 4, 7⟩ } = .unzulaessig := by
  decide +kernel
example : antragsfolge ⟨2027, 3, 1⟩ { musterBerichtigung with eingelangt := ⟨2027, 4, 1⟩ } = .unzulaessig := by
  decide +kernel
example : antragsfolge ⟨2027, 3, 1⟩ { musterBerichtigung with faelle := 2 } = .mangelhaft := by decide +kernel
example : antragsfolge ⟨2027, 3, 1⟩ { musterBerichtigung with begehren := .streichung } = .mangelhaft := by
  decide +kernel

/-- § 28 Abs 4: Höchststrafe für offensichtlich mutwillige Anträge in Cent. -/
def mutwillenStrafeMaxCent : Nat := 50000

/-- § 28 Abs 4: Höchstmaß der Ersatzfreiheitsstrafe in Tagen (eine Woche). -/
def mutwillenErsatzMaxTage : Nat := 7

/-- § 28 Abs 4: Strafbar ist nur der offensichtlich mutwillige Antrag (Wertung). -/
def mutwillig (w : Wertung) : Option Nat :=
  match w with
  | .ja => some mutwillenStrafeMaxCent
  | .nein => some 0
  | .offen => none

example : mutwillig .ja = some 50000 ∧ mutwillig .nein = some 0 ∧ mutwillig .offen = none := ⟨rfl, rfl, rfl⟩

/-! ## §§ 27, 29 bis 31: Fristen rund um das Verzeichnis -/

/-- § 27 Abs 2: letzter Tag für das Verlangen der Partei nach Abschriften. -/
def abschriftenVerlangenBis (stichtag : Datum) : Datum := tageNach stichtag 29

/-- § 27 Abs 1: spätester Tag der Ausfolgung: bisher der erste Tag der Auflage, ab 2027 der 42. Tag nach dem Stichtag.
`none` für Stichtage um den Jahreswechsel (30. November bis 2. Dezember 2026), bei denen das Verlangen noch 2026 und der
alte Endtag schon 2027 liegt: Die Kundmachung sagt nicht, welche Frist gilt. -/
def abschriftenBis (stichtag : Datum) : Option Datum :=
  if neu (tageNach stichtag 29) then some (tageNach stichtag 42)
  else if neu (auflageBeginn stichtag) then none else some (auflageBeginn stichtag)

/-- Ab 2027 haben die Gemeinden zehn Tage länger. -/
theorem abschriften_spaeter_ab_2027 :
    abschriftenBis ⟨2027, 3, 1⟩ = some (tageNach ⟨2027, 3, 1⟩ 42) ∧
    abschriftenBis ⟨2026, 3, 1⟩ = some (tageNach ⟨2026, 3, 1⟩ 32) := by
  decide +kernel

example : abschriftenBis ⟨2026, 12, 1⟩ = none ∧ abschriftenBis ⟨2026, 11, 29⟩ = some ⟨2026, 12, 31⟩ := by decide +kernel

/-- § 29 Satz 2: Einwendungen der zur Streichung beantragten Person binnen vier Tagen nach Zustellung. -/
def einwendungenBis (zustellung : Datum) : Datum := tageNach zustellung 4

/-- § 30 Abs 1: die Gemeindewahlbehörde entscheidet binnen sechs Tagen nach Ende der Einsicht. -/
def entscheidungBis (stichtag : Datum) : Datum := tageNach (auflageEnde stichtag) 6

/-- § 31 Abs 1: Beschwerde binnen zwei Tagen nach Zustellung der Entscheidung. -/
def beschwerdeBis (zustellung : Datum) : Datum := tageNach zustellung 2

/-- § 31 Abs 2: das Landesverwaltungsgericht entscheidet binnen vier Tagen nach Einlangen aller Unterlagen. -/
def lvwgBis (unterlagen : Datum) : Datum := tageNach unterlagen 4

/-- Ist eine am Tag `d` eingebrachte Beschwerde rechtzeitig? -/
def beschwerdeRechtzeitig (zustellung d : Datum) : Option Bool :=
  if abGeltungsbeginn zustellung then some (Datum.le d (beschwerdeBis zustellung)) else none

/-- Zugestellt am Freitag, 9. 4. 2027: letzter Tag ist Sonntag, 11. 4.; der Montag ist zu spät (§ 110 Abs 1). -/
example : beschwerdeBis ⟨2027, 4, 9⟩ = ⟨2027, 4, 11⟩ ∧ beschwerdeRechtzeitig ⟨2027, 4, 9⟩ ⟨2027, 4, 12⟩ = some false := by
  decide +kernel
example : abschriftenVerlangenBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 30⟩ ∧ entscheidungBis ⟨2027, 3, 1⟩ = ⟨2027, 4, 12⟩ ∧
    einwendungenBis ⟨2027, 4, 7⟩ = ⟨2027, 4, 11⟩ ∧ lvwgBis ⟨2027, 4, 14⟩ = ⟨2027, 4, 18⟩ := by decide +kernel

/-! ## Neuerungen 2027 zu §§ 28 und 30 -/

/-- § 28 Abs 3 letzter Satz (ab 2027): Wer ist bei mehreren Unterzeichnern zustellungsbevollmächtigt? `genannt` ist der im
Antrag genannte Bevollmächtigte. Vor 2027 regelt der Text das nicht (`none`). -/
def bevollmaechtigt (tag : Datum) (genannt : Option Nat) (unterzeichner : List Nat) : Option Nat :=
  if !abGeltungsbeginn tag then none else if neu tag then genannt.or unterzeichner.head? else genannt

/-- § 30 Abs 4 (ab 2027): Eine Eintragung in die Auslandsevidenz vor Ende der Einsicht führt ins Wählerverzeichnis.
Vor 2027 nennt der Text das nicht, und für eine spätere Eintragung sagt Abs 4 nichts (`offen`). -/
def auslandNachtrag (stichtag evidenzEintragung : Datum) : Wertung :=
  if neu evidenzEintragung && Datum.le evidenzEintragung (auflageEnde stichtag) then .ja else .offen

example : bevollmaechtigt ⟨2027, 4, 2⟩ none [4, 9] = some 4 ∧ bevollmaechtigt ⟨2026, 4, 2⟩ none [4, 9] = none ∧
    bevollmaechtigt ⟨2027, 4, 2⟩ (some 9) [4, 9] = some 9 := by decide +kernel
example : auslandNachtrag ⟨2027, 3, 1⟩ ⟨2027, 4, 6⟩ = .ja ∧ auslandNachtrag ⟨2027, 3, 1⟩ ⟨2027, 4, 7⟩ = .offen ∧
    auslandNachtrag ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.SbgLTWO.Verzeichnis
