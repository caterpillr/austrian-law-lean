import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Rettungsdienstgesetz: Beitragsstreit, Beitrag 2016 bis 2025, Berg- und besondere Rettungsdienste, Übergang (§§ 6, 9, 11, 16a)

Fassung: RIS, Landesrecht Steiermark, abgefragt am 25. Dezember 2026 (Gesetzesnummer `20000433`), CC BY 4.0. Dokumentnummern:
§ 6 (`LST40006991`), § 9 (`LST40006994`), § 11 (`LST40033821`, seit 1. Jänner 2025; davor `LST40019700`), § 16a (`LST40007002`),
§ 18 (`LST40035701`). §§ 6, 9 und 16a stehen in der verwendeten Fassung seit 1. Juli 2009.

## Geltungsbeginn

§§ 6 und 9 ab 1. Juli 2009. § 11 Abs 4 wird ab 1. Jänner 2016 beantwortet; in den beiden Fassungen des § 11 seit diesem
Tag ist die Regel dieselbe. Der Beitrag je Einwohner steht für 2016 bis 2025 im Gesetz; ab 2026 ist er nach dem
Verbraucherpreisindex angepasst und das Modell gibt ihn nicht an.

Zitate:
* **§ 6 Abs 2 Z 1 und 4 Steiermärkisches Rettungsdienstgesetz:** „1. Sitz in der Steiermark; […] 4. die Tätigkeit darf nicht auf
  Gewinn berechnet sein;“
* **§ 6 Abs 3 Satz 2 Steiermärkisches Rettungsdienstgesetz:** „Die Anerkennung ist zu widerrufen, wenn eine Voraussetzung für ihre
  Erteilung weggefallen ist oder die vorgeschriebenen Bedingungen nicht fristgerecht erfüllt worden sind.“
* **§ 9 Abs 2 Z 1 und 4 Steiermärkisches Rettungsdienstgesetz:** „1. Sitz in der Steiermark; […] 4. die Tätigkeit darf nicht auf
  Gewinn berechnet sein;“
* **§ 11 Abs 4 Steiermärkisches Rettungsdienstgesetz:** „Erachtet sich eine Gemeinde für nicht oder nicht im bekanntgegebenen Maße
  beitragspflichtig, so kann sie innerhalb einer nicht erstreckbaren Frist von sechs Wochen, vom Tag der Zustellung der schriftlichen
  Bekanntgabe an gerechnet, die Entscheidung der Landesregierung beantragen. Verweigert eine Gemeinde die Leistung des
  Rettungsbeitrages, ohne innerhalb der ihr eingeräumten Frist einen solchen Antrag einzubringen, so kann die berechtigte
  Rettungsorganisation ihrerseits die Entscheidung der Landesregierung beantragen. In beiden Fällen entscheidet die Landesregierung
  durch Bescheid.“
* **§ 16a Steiermärkisches Rettungsdienstgesetz (Satz 2):** „Sie haben bis spätestens 31. Dezember 2010 nachzuweisen, dass sie den in
  § 3 Abs. 2, § 6 Abs. 2 und § 9 Abs. 2 jeweils genannten Voraussetzungen entsprechen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 im RIS mit der Norm ‚RettungsdienstG Stmk‘ (Vwgh, Lvwg), siehe `StmkRDG.Rettungsdienst`: keine der
angesehenen Rechtssätze betrifft § 6, § 9, § 11 Abs 4 oder § 16a.

## Befunde

* **Der Antrag der Organisation setzt das Verstreichen der Frist voraus (`organisationsantrag_nach_frist`):** Solange die
  Gemeinde noch beantragen kann, hat die Organisation kein Antragsrecht; verweigert die Gemeinde die Leistung und versäumt die
  Frist, hat sie es.
* **Die Aufzählung der Voraussetzungen ist nicht erschöpfend (`anerkennung_offen`):** Sind Sitz und Gewinnverbot erfüllt, steht die
  Anerkennung noch nicht fest; fehlt eine der beiden, ist sie ausgeschlossen.

## Nicht modelliert

* § 6 Abs 1 und 4 bis 5, § 9 Abs 1: Verfahren, Kundmachung, Vertragspflicht; die Anerkennung des Bergrettungsdienstes kraft Gesetzes
  (§ 6 Abs 5) und die weiteren Voraussetzungen der Z 2, 3 und 5 bis 7.
* § 11 Abs 4: die Fristen, die in die Unterbrechung nach dem Verwaltungsrechtlichen COVID-19-Begleitgesetz (22. März bis
  30. April 2020) fallen (`none`); die Zustellung nach dem ZustG (Eingabe: Tag der Zustellung); § 11 Abs 1: die Anpassung nach dem Verbraucherpreisindex
  ab 2026 und Abs 5.
* § 16a: die Rechtsfolge eines unterbliebenen Nachweises nennt der Text nicht.
-/
-- Modultabelle: §§ 6, 9, 11 Abs 1 und 4, 16a StRDG (Beitragsstreit, Beitrag je Einwohner, Anerkennung der Rettungsdienste) | `gemeindeantrag_grenze`, `organisationsantrag_nach_frist`, `beitragJeEinwohner_grenze`, `anerkennung_offen`

namespace AustrianLawLean.StmkRDG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Beitrag je Einwohner (§ 11 Abs 1) -/

/-- § 11 Abs 1: 9,00 Euro ab 1. Jänner 2016 (Fassung `LST40019700`), 12,00 Euro ab 1. Jänner 2025 (`LST40033821`), für 2025 noch ohne
Anpassung (erstmalig 2026). Vor 2016 und ab 2026 `none`. -/
def beitragJeEinwohnerCent (jahr : Nat) : Option Nat :=
  if jahr < 2016 then none
  else if jahr < 2025 then some 900
  else if jahr = 2025 then some 1200
  else none

theorem beitragJeEinwohner_grenze :
    beitragJeEinwohnerCent 2015 = none ∧ beitragJeEinwohnerCent 2016 = some 900 ∧ beitragJeEinwohnerCent 2024 = some 900 ∧
      beitragJeEinwohnerCent 2025 = some 1200 ∧ beitragJeEinwohnerCent 2026 = none := by decide

/-! ## Antrag auf Entscheidung (§ 11 Abs 4) -/

/-- § 11 Abs 4: sechs Wochen (42 Tage) ab dem Tag der Zustellung. Fällt das Ende auf einen freien Tag, rückt es nach § 33 Abs 2 AVG
(Verfahrensfrist vor der Landesregierung); am Karfreitag und 24. Dezember geht die Regel mit Art 5 EuFrÜb auseinander. -/
def antragsfristEnde (zustellung : Datum) : Ende :=
  endeAvgOderArt5 (zustellung.plusTage 42)

/-- Ab diesem Tag beantwortet das Modell § 11 Abs 4. -/
def geltungsbeginnAntrag : Datum := ⟨2016, 1, 1⟩

/-- Antwort nur ab `geltungsbeginnAntrag`. -/
def geltend {α : Type} (tag : Datum) (antwort : α) : Option α :=
  if Datum.le geltungsbeginnAntrag tag then some antwort else none

/-- Ob die sechs Wochen in die Unterbrechung der Verfahrensfristen vom 22. März bis 30. April 2020 (Verwaltungsrechtliches
COVID-19-Begleitgesetz) fallen (maßgeblich ist das nach § 33 Abs 2 AVG verschobene Ende); dann rechnet das Modell nicht. -/
def covidBeruehrt (zustellung : Datum) : Bool :=
  Datum.le ⟨2020, 3, 22⟩ (fristendeAvg33 (zustellung.plusTage 42)) && Datum.le zustellung ⟨2020, 4, 30⟩

/-- Ob der Antrag der Gemeinde rechtzeitig ist. `antrag` ist der Tag, der für die Frist zählt (bei Versand durch einen Zustelldienst der
Tag der Übergabe, § 33 Abs 3 AVG; Eingabe, das Modell prüft die Art der Einbringung nicht). Ein Antrag vor der Zustellung ist
eine unmögliche Eingabe (`none`). -/
def gemeindeantragRechtzeitig (zustellung antrag : Datum) : Option Wertung :=
  if covidBeruehrt zustellung || Datum.lt antrag zustellung then none
  else geltend zustellung ((antragsfristEnde zustellung).rechtzeitig antrag.toTag)

/-- § 11 Abs 4 Satz 2: Die Organisation kann beantragen, wenn die Gemeinde die Leistung verweigert und innerhalb der Frist keinen
Antrag eingebracht hat. `gemeindeAntrag` ist der Tag des Antrags der Gemeinde (`none`: keiner); ein Antrag vor der Zustellung
ist eine unmögliche Eingabe (`none`). -/
def organisationsantrag (zustellung heute : Datum) (verweigert : Bool) (gemeindeAntrag : Option Datum) : Option Wertung :=
  if covidBeruehrt zustellung || gemeindeAntrag.any (fun a => Datum.lt a zustellung) then none
  else geltend zustellung <|
    if !verweigert then .nein
    else
      let abgelaufen := ((antragsfristEnde zustellung).rechtzeitig heute.toTag).nicht
      match gemeindeAntrag with
      | none => abgelaufen
      | some a => abgelaufen.und ((antragsfristEnde zustellung).rechtzeitig a.toTag).nicht

/-- Zustellung am 2. März 2026, Ende Montag 13. April 2026. -/
theorem gemeindeantrag_grenze :
    gemeindeantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
      gemeindeantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein ∧
      gemeindeantragRechtzeitig ⟨2015, 12, 31⟩ ⟨2016, 1, 5⟩ = none ∧
      gemeindeantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
      organisationsantrag ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true (some ⟨2026, 3, 1⟩) = none := by decide +kernel

/-- Zustellung am 1. März 2020: Die Frist fällt in die Unterbrechung; das Modell antwortet nicht. Davor und danach schon. -/
theorem covid_grenze :
    gemeindeantragRechtzeitig ⟨2020, 3, 1⟩ ⟨2020, 3, 2⟩ = none ∧ gemeindeantragRechtzeitig ⟨2020, 2, 7⟩ ⟨2020, 2, 10⟩ = some .ja ∧
      gemeindeantragRechtzeitig ⟨2020, 5, 1⟩ ⟨2020, 5, 4⟩ = some .ja ∧
      organisationsantrag ⟨2020, 3, 1⟩ ⟨2020, 6, 1⟩ true none = none := by decide +kernel

/-- Zustellung am 8. Februar 2020: rechnerisches Ende Samstag, 21. März, verschoben auf Montag, 23. März, also in der Unterbrechung. Am
7. Februar endet die Frist am Freitag, 20. März, davor. -/
example : covidBeruehrt ⟨2020, 2, 8⟩ = true ∧ covidBeruehrt ⟨2020, 2, 7⟩ = false := by decide +kernel

/-- Vor Ablauf der Frist kein Antragsrecht der Organisation; danach nur bei Verweigerung und ohne rechtzeitigen Antrag der
Gemeinde. -/
theorem organisationsantrag_nach_frist :
    organisationsantrag ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ true none = some .nein ∧
      organisationsantrag ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true none = some .ja ∧
      organisationsantrag ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true (some ⟨2026, 4, 13⟩) = some .nein ∧
      organisationsantrag ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true (some ⟨2026, 4, 14⟩) = some .ja ∧
      organisationsantrag ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ false none = some .nein := by decide +kernel

/-- Ein Antrag am Tag der Zustellung ist möglich und rechtzeitig. -/
example : gemeindeantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    organisationsantrag ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true (some ⟨2026, 3, 2⟩) = some .nein := by decide +kernel

/-! ## Anerkennung der Berg- und besonderen Rettungsdienste (§ 6, § 9) -/

/-- § 6 Abs 2 bzw. § 9 Abs 2 Z 1 und 4: Sitz in der Steiermark und kein Gewinnzweck. Die übrigen Voraussetzungen sind mit
„insbesondere“ nicht erschöpfend aufgezählt; `uebrige` ist die eine Wertung über alle weiteren, auch die ausdrücklich genannten
(Z 2, 3 und 5 bis 7). -/
def anerkennung (tag : Datum) (sitzSteiermark nichtAufGewinn : Bool) (uebrige : Wertung) : Option Wertung :=
  if Datum.le ⟨2009, 7, 1⟩ tag then
    some (if sitzSteiermark && nichtAufGewinn then uebrige else .nein)
  else none

/-- Fehlt Sitz oder Gewinnverbot, ist die Anerkennung ausgeschlossen, auch bei sonst erfüllten Voraussetzungen; sind beide erfüllt,
steht sie nicht schon fest. -/
theorem anerkennung_offen :
    anerkennung ⟨2026, 6, 1⟩ false true .ja = some .nein ∧ anerkennung ⟨2026, 6, 1⟩ true false .ja = some .nein ∧
      anerkennung ⟨2026, 6, 1⟩ true true .offen = some .offen ∧ anerkennung ⟨2026, 6, 1⟩ true true .ja = some .ja ∧
      anerkennung ⟨2009, 6, 30⟩ true true .ja = none := by decide

/-- § 6 Abs 3 Satz 2 und § 9 Abs 3 Satz 2: Widerruf, wenn eine Voraussetzung weggefallen ist oder die Bedingungen nicht fristgerecht
erfüllt wurden. -/
def widerrufZwingend (tag : Datum) (voraussetzungWeggefallen bedingungNichtFristgerecht : Bool) : Option Bool :=
  if Datum.le ⟨2009, 7, 1⟩ tag then some (voraussetzungWeggefallen || bedingungNichtFristgerecht) else none

theorem widerruf_je_grund :
    widerrufZwingend ⟨2026, 6, 1⟩ true false = some true ∧ widerrufZwingend ⟨2026, 6, 1⟩ false true = some true ∧
      widerrufZwingend ⟨2026, 6, 1⟩ false false = some false ∧ widerrufZwingend ⟨2009, 6, 30⟩ true true = none := by decide

/-! ## Übergang zur Novelle 2009 (§ 16a) -/

/-- § 16a: vor der Novelle anerkannte Organisationen gelten als anerkannt. -/
def bestandsanerkennung (tag : Datum) (vorNovelleAnerkannt : Bool) : Option Bool :=
  if Datum.le ⟨2009, 7, 1⟩ tag then some vorNovelleAnerkannt else none

/-- § 16a Satz 2: Nachweis „bis spätestens 31. Dezember 2010“. -/
def nachweisFristgerecht (nachweis : Datum) : Bool := Datum.le nachweis ⟨2010, 12, 31⟩

theorem uebergang_grenze :
    bestandsanerkennung ⟨2009, 7, 1⟩ true = some true ∧ bestandsanerkennung ⟨2009, 6, 30⟩ true = none ∧
      nachweisFristgerecht ⟨2010, 12, 31⟩ = true ∧ nachweisFristgerecht ⟨2011, 1, 1⟩ = false := by decide

end AustrianLawLean.StmkRDG.Verfahren
