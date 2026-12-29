import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.OoeGO.Sitzung

/-!
# Oö. Gemeindeordnung 1990: Gemeindevorstand, Misstrauensantrag und Volksabstimmung über die Abberufung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Gemeindeordnung 1990, Gesetzesnummer `10000288`, Fassung vom 26. Dezember 2026:
§ 24 (`LOO40008232`, seit 1. Jänner 2008), § 31 (`LOO40025956`, seit 1. Juli 2025), § 31a (`LOO40026955`, seit 31. Juli 2026),
§ 30 (`LOO40019981`, nur für die Rechtsfolge der Abberufung gelesen).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 24 Abs 1 und 1a:** „Der Gemeindevorstand besteht aus dem Bürgermeister, aus einem bis höchstens drei Vizebürgermeistern und
  aus den weiteren Vorstandsmitgliedern.“ „er ist in die Gesamtzahl der Mitglieder des Gemeindevorstandes gemäß Abs. 1a nicht
  einzurechnen.“ „in Gemeinden mit 31 oder 37 Gemeinderatsmitgliedern muß die Anzahl der Vizebürgermeister zumindest zwei
  betragen.“ (Abs 2). Die Staffel des Abs 1a: 9 oder 13 Gemeinderatsmitglieder 3, 19: 5, 25 oder 31: 7, 37: 9.
* **§ 31 Abs 1:** „Die Abberufung eines direkt gewählten Bürgermeisters bedarf zusätzlich der Bestätigung durch eine
  Volksabstimmung (§ 31a).“
* **§ 31 Abs 2:** „er ist gültig, wenn er von wenigstens zwei Drittel der Antragsberechtigten unterschrieben ist.“ „Das Mitglied
  des Gemeindevorstandes, auf das sich der Antrag bezieht, ist weder antrags- noch unterschriftsberechtigt.“
* **§ 31 Abs 3:** „in geheimer Abstimmung Beschluß zu fassen. Für diesen Beschluß ist die Mehrheit von zwei Dritteln der
  Stimmberechtigten erforderlich.“ „die spätestens binnen acht Wochen anzuberaumen ist“
* **§ 31 Abs 4:** „ist frühestens sechs und spätestens zwölf Wochen nach der Beschlußfassung eine Volksabstimmung gemäß § 31a
  darüber durchzuführen.“ „den Tag der Volksabstimmung, der ein Sonntag oder gesetzlicher Feiertag sein muß, festzulegen.“
* **§ 31a Abs 1:** „Wird die den Gegenstand bildende Frage von der unbedingten Mehrheit der abgegebenen gültigen Stimmen bejaht,
  gilt der Ausspruch des Mißtrauens gegen den Bürgermeister als bestätigt“
* **§ 31a Abs 5:** „Innerhalb von drei Tagen nach Kundmachung des Ergebnisses der Volksabstimmung kann wegen Unrichtigkeit der
  Ermittlung des Ergebnisses schriftlich Einspruch erhoben werden. Der Einspruch ist gültig, wenn er von mindestens 1% der
  Stimmberechtigten unter Angabe des Familien- und Vornamens, des Geburtsdatums und der Wohnadresse unterzeichnet ist und eine
  Begründung enthält.“

## Geltungsbeginn

Die Staffel `vorstandsgroesse` und `abberufen` haben keinen Stichtag. Die Prüfungen mit Stichtag geben vor dem Beginn der modellierten Fassung (`beginn31a`, `beginn24`, für § 31 in `OoeGO.Sitzung`) `none`. Die Fassung des § 31 vor
dem 1. Juli 2025 (`LOO40019328`) hatte dieselben Quoren und Fristen (nur die Kundmachung der Volksabstimmung lief über die
Amtstafel); § 31a vor dem 31. Juli 2026 (`LOO40019329`) ließ für die Überprüfung eines Einspruchs drei Tage statt nun eine Woche und verlangte bei den Unterschriften keine Angaben zur Person
(gelesen am 26. Dezember 2026). § 24 Abs 1a ist in der geltenden Fassung seit 2008.

## Lesarten

* **Vizebürgermeister und Gesamtzahl.** Ein Bürgermeister, der in die Gesamtzahl einzurechnen ist, belegt einen Platz; die
  Vizebürgermeister passen in die übrigen (Abs 1 und 1a).
* **Ausstehende Volksabstimmung.** Sie ist eine Tatsache (`none`): Bis dahin ist der Bürgermeister nicht abberufen.
* **Antrag, Beschluss und Fristen nach § 31 Abs 2 bis 4.** Die Funktionen und ihre Lesarten stehen in `OoeGO.Sitzung`; hier werden
  sie verwendet, nicht neu festgelegt.
* **„unbedingte Mehrheit“.** Mehr als die Hälfte der abgegebenen gültigen Stimmen.

## Rechtsprechung

Volltexte am 26. Dezember 2026 gelesen, alle zur früheren Fassung des § 31 (vor der Volksabstimmung für direkt gewählte
Bürgermeister):

* VfGH 9. 6. 1992, WII-1/92 (VfSlg 13060): Über einen Misstrauensantrag wird politisch entschieden; die Gründe prüft die
  Landesregierung nicht, wohl aber die Regeln des Verfahrens.
* VfGH 14. 3. 1997, WII-1/96 (VfSlg 14804): Der Beschluss ist frühestens in der nächsten Sitzung nach dem Einlangen zulässig; eine
  Sitzung erst nach acht Wochen oder ein Beschluss erst in einer späteren Sitzung macht ihn nicht ungültig. Das betroffene Mitglied
  ist weder antrags- noch unterschriftsberechtigt und auch nicht stimmberechtigt.
* VfGH 7. 3. 2002, WII-2/01 (VfSlg 16481): Ein früherer, später aufgehobener Mandatsverlust aus anderem Grund hindert die spätere
  Abberufung nicht.

Nach den damaligen Fassungen trat der Mandatsverlust erst mit dem Ausspruch der Landesregierung ein; nach dem geltenden § 30
Abs 4 (`LOO40019981`) tritt er durch Abberufung von Gesetzes wegen ein. Zu § 24 zwei VwGH-Rechtssätze zur Stellung von
Gemeindeorganen (98/14/0083, 2009/12/0188), nicht zur Zusammensetzung.

## Befunde

* **Beim direkt gewählten Bürgermeister entscheidet die Bevölkerung (`ooe_direkt_gewaehlt_braucht_volksabstimmung`).** Der
  Beschluss des Gemeinderates allein beruft ihn nicht ab.

## Nicht modelliert

* Befristete Sonderregeln der Länder zu den Fristen und Sitzungen während der COVID-19-Pandemie (2020 und danach): nicht geprüft und
  nicht gerechnet; die Fristfunktionen rechnen auch für diese Tage mit den allgemeinen Fristen.
* Die Nachbesetzung (§ 32; die Wahlen nach §§ 25 bis 29 stehen in `OoeGO.Vorstandswahl`), die Kundmachung der Volksabstimmung binnen vier Wochen (§ 31 Abs 4), der Grund des Einspruchs, die Vertretung, die Aufsicht durch die Landesregierung und die Durchführung
  der Volksabstimmung im Einzelnen (§ 31a Abs 2 bis 4 und 6).
* Verzicht auf das Vorstandsmandat (§ 30 Abs 2); Verlust und Wirkung nach § 30 Abs 3 bis 5 stehen in `OoeGO.Mandat`.

-/

-- Modultabelle: §§ 24, 31, 31a Oö. GemO | `ooe_direkt_gewaehlt_braucht_volksabstimmung`, `ooe_volksabstimmungstag_beispiel`

namespace AustrianLawLean.OoeGO.Vorstand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der modellierten Fassung des § 24. -/
def beginn24 : Datum := ⟨2008, 1, 1⟩

/-- Beginn der modellierten Fassung des § 31a. -/
def beginn31a : Datum := ⟨2026, 7, 31⟩

/-- § 24 Abs 1a: Gesamtzahl der Vorstandsmitglieder; `none` bei einer Gemeinderatsgröße, die die Staffel nicht nennt. -/
def vorstandsgroesse : Nat → Option Nat
  | 9 | 13 => some 3
  | 19 => some 5
  | 25 | 31 => some 7
  | 37 => some 9
  | _ => none

/-- § 24 Abs 2: Zahl der Vizebürgermeister: ein bis drei, bei 31 oder 37 Gemeinderatsmitgliedern mindestens zwei, und zusammen mit einem
einzurechnenden Bürgermeister nicht mehr als die Gesamtzahl (`some none`, wenn die Staffel die Ratsgröße nicht nennt). -/
def vizebuergermeisterZulaessig (stichtag : Datum) (vize gemeinderaete : Nat) (bgmEingerechnet : Bool) :
    Option (Option Bool) :=
  seit beginn24 stichtag
    ((vorstandsgroesse gemeinderaete).map fun g =>
      decide (1 ≤ vize) && decide (vize ≤ 3) && decide (vize + (if bgmEingerechnet then 1 else 0) ≤ g) &&
        decide (gemeinderaete = 31 ∨ gemeinderaete = 37 → 2 ≤ vize))

/-- § 31a Abs 1: Bestätigt ist der Misstrauensausspruch bei mehr als der Hälfte der abgegebenen gültigen Stimmen. -/
def volksabstimmungBestaetigt (stichtag : Datum) (ja gueltige : Nat) : Option Wertung :=
  seit beginn31a stichtag (pruefeZahl ja gueltige (mehrAlsHaelfte ja gueltige))

/-- § 31 Abs 1 bis 3 und § 31a: Ist das Mitglied abberufen? Antrag und Beschluss (`Sitzung.antragGueltig`, `Sitzung.angenommen`)
brauchen je zwei Drittel; beim direkt
gewählten Bürgermeister braucht es zusätzlich die Volksabstimmung (`volk`, `none`, solange sie nicht stattgefunden hat). -/
def abberufen (antrag beschluss : Wertung) (direktGewaehlterBgm : Bool) (volk : Option Wertung) : Wertung :=
  Wertung.und (Wertung.und antrag beschluss) (if direktGewaehlterBgm then volk.getD .nein else .ja)

/-- § 31a Abs 5: Ein Einspruch braucht mindestens 1 % der Stimmberechtigten, eine Begründung und muss binnen drei Tagen nach
Kundmachung erhoben werden. Annahmen: Er ist schriftlich eingebracht, und `unterschriften` zählt nur Unterschriften mit
Familien- und Vornamen, Geburtsdatum und Wohnadresse. -/
def einspruchGueltig (kundmachung eingebracht : Datum) (unterschriften stimmberechtigte : Nat) (begruendet : Bool) :
    Option Wertung :=
  seit beginn31a kundmachung
    (if stimmberechtigte = 0 ∨ stimmberechtigte < unterschriften then .offen
     else Wertung.und (binnenTagen kundmachung eingebracht 3)
       (Wertung.ofBool (decide (stimmberechtigte ≤ 100 * unterschriften) && begruendet)))

/-! ## Vorstandsgröße -/

/-- Die Staffel für alle genannten Größen; dazwischen sagt das Gesetz nichts. -/
theorem ooe_vorstandsgroesse :
    vorstandsgroesse 9 = some 3 ∧ vorstandsgroesse 13 = some 3 ∧ vorstandsgroesse 19 = some 5 ∧
    vorstandsgroesse 25 = some 7 ∧ vorstandsgroesse 31 = some 7 ∧ vorstandsgroesse 37 = some 9 ∧
    vorstandsgroesse 15 = none := by decide

/-- Zwei Vizebürgermeister sind erst ab 31 Gemeinderäten Pflicht. -/
example : vizebuergermeisterZulaessig ⟨2026, 9, 1⟩ 1 25 true = some (some true) ∧
    vizebuergermeisterZulaessig ⟨2026, 9, 1⟩ 1 31 true = some (some false) ∧
    vizebuergermeisterZulaessig ⟨2026, 9, 1⟩ 2 37 true = some (some true) ∧
    vizebuergermeisterZulaessig ⟨2026, 9, 1⟩ 4 37 true = some (some false) ∧
    vizebuergermeisterZulaessig ⟨2026, 9, 1⟩ 0 9 true = some (some false) ∧
    vizebuergermeisterZulaessig ⟨2026, 9, 1⟩ 3 9 true = some (some false) ∧
    vizebuergermeisterZulaessig ⟨2026, 9, 1⟩ 3 9 false = some (some true) ∧
    vizebuergermeisterZulaessig ⟨2026, 9, 1⟩ 2 9 true = some (some true) ∧
    vizebuergermeisterZulaessig ⟨2026, 9, 1⟩ 1 15 true = some none := by decide +kernel

/-! ## Abberufung -/

/-- Ohne die Volksabstimmung steht die Abberufung eines direkt gewählten Bürgermeisters nie fest. -/
theorem ooe_direkt_gewaehlt_braucht_volksabstimmung (a b : Wertung) : abberufen a b true none ≠ .ja := by
  cases a <;> cases b <;> decide

/-- Vor der Volksabstimmung ist der direkt gewählte Bürgermeister nicht abberufen. -/
example : abberufen .ja .ja true none = .nein ∧ abberufen .ja .ja true (some .nein) = .nein ∧
    abberufen .ja .ja true (some .ja) = .ja ∧ abberufen .ja .ja false none = .ja ∧
    abberufen .ja .ja true (some .offen) = .offen := by decide

/-- Unmögliche Zahlen bleiben offen. -/
example : Sitzung.antragGueltig true true false 31 30 ⟨2026, 9, 1⟩ = some .offen ∧ Sitzung.angenommen true 0 0 ⟨2026, 9, 1⟩ = some .offen ∧
    volksabstimmungBestaetigt ⟨2026, 9, 1⟩ 11 10 = some .offen := by decide +kernel

/-- Gleichstand in der Volksabstimmung bestätigt nicht. -/
example : volksabstimmungBestaetigt ⟨2026, 9, 1⟩ 500 1000 = some .nein ∧
    volksabstimmungBestaetigt ⟨2026, 9, 1⟩ 501 1000 = some .ja := by decide +kernel

/-! ## Fristen -/

/-- Beschluss am Montag, 3. August 2026: Der 13. September ist zu früh (41 Tage), der 20. September der früheste Sonntag (48 Tage);
der 25. Oktober (Sonntag, 83 Tage) und der 26. Oktober (Nationalfeiertag, 84 Tage) sind zulässig, der 1. November ist zu spät. -/
theorem ooe_volksabstimmungstag_beispiel :
    Sitzung.abstimmungstagZulaessig true ⟨2026, 8, 3⟩ ⟨2026, 9, 13⟩ = some .nein ∧
    Sitzung.abstimmungstagZulaessig true ⟨2026, 8, 3⟩ ⟨2026, 9, 20⟩ = some .ja ∧
    Sitzung.abstimmungstagZulaessig true ⟨2026, 8, 3⟩ ⟨2026, 10, 25⟩ = some .ja ∧
    Sitzung.abstimmungstagZulaessig true ⟨2026, 8, 3⟩ ⟨2026, 10, 26⟩ = some .ja ∧
    Sitzung.abstimmungstagZulaessig true ⟨2026, 8, 3⟩ ⟨2026, 11, 1⟩ = some .nein := by decide +kernel

/-- Einspruch: 1 % von 2.000 Stimmberechtigten sind 20 Unterschriften; die Frist läuft drei Tage ab Kundmachung. -/
example : einspruchGueltig ⟨2026, 9, 21⟩ ⟨2026, 9, 24⟩ 20 2000 true = some .ja ∧
    einspruchGueltig ⟨2026, 9, 21⟩ ⟨2026, 9, 24⟩ 19 2000 true = some .nein ∧
    einspruchGueltig ⟨2026, 9, 21⟩ ⟨2026, 9, 25⟩ 20 2000 true = some .nein ∧
    einspruchGueltig ⟨2026, 9, 21⟩ ⟨2026, 9, 22⟩ 20 2000 false = some .nein := by decide +kernel

/-- Vor dem Beginn der Fassungen sagt das Modell nichts. -/
example : Sitzung.antragGueltig true true false 20 30 ⟨2025, 6, 30⟩ = none ∧ volksabstimmungBestaetigt ⟨2026, 7, 30⟩ 2 3 = none ∧
    vizebuergermeisterZulaessig ⟨2007, 12, 31⟩ 1 9 true = none := by decide +kernel

end AustrianLawLean.OoeGO.Vorstand
