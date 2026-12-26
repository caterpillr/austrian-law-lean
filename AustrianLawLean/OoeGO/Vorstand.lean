import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Oö. Gemeindeordnung 1990: Gemeindevorstand, Misstrauensantrag und Volksabstimmung über die Abberufung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Gemeindeordnung 1990, Gesetzesnummer 10000288, Fassung vom 26. Dezember 2026:
§ 24 (`LOO40008232`, seit 1. Jänner 2008), § 31 (`LOO40025956`, seit 1. Juli 2025), § 31a (`LOO40026955`, seit 31. Juli 2026).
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

Die Staffel `vorstandsgroesse` und `abberufen` haben keinen Stichtag. Die Prüfungen mit Stichtag geben vor dem Beginn der modellierten Fassung (`beginn31`, `beginn31a`, `beginn24`) `none`. Die Fassung des § 31 vor
dem 1. Juli 2025 (`LOO40019328`) hatte dieselben Quoren und Fristen (nur die Kundmachung der Volksabstimmung lief über die
Amtstafel); § 31a vor dem 31. Juli 2026 (`LOO40019329`) ließ für die Überprüfung eines Einspruchs drei Tage statt nun eine Woche und verlangte bei den Unterschriften keine Angaben zur Person
(gelesen am 26. Dezember 2026). § 24 Abs 1a ist in der geltenden Fassung seit 2008.

## Lesarten

* **Vizebürgermeister und Gesamtzahl.** Ein Bürgermeister, der in die Gesamtzahl einzurechnen ist, belegt einen Platz; die
  Vizebürgermeister passen in die übrigen (Abs 1 und 1a).
* **Ausstehende Volksabstimmung.** Sie ist eine Tatsache (`none`): Bis dahin ist der Bürgermeister nicht abberufen.
* **Sitzung binnen acht Wochen.** § 31 Abs 3 spricht von der Sitzung, die „anzuberaumen ist“; das Modell prüft den Tag, für
  den sie angesetzt wird. Schriftform, Begründung und die Unzulässigkeit als Dringlichkeitsantrag sind Annahmen.
* **Berechtigte.** „Stimmberechtigt“ sind nach Abs 3 die Antragsberechtigten; das Mitglied, auf das sich der Antrag bezieht, zählt
  nicht dazu (Abs 2 Satz 3 und 4). Die Eingabe berechtigte ist diese Zahl.
* **Acht Wochen.** 56 Tage ab der Einbringung des Antrages; § 31 Abs 3 nennt den Beginn nicht.
* **Sechs bis zwölf Wochen.** 42 bis 84 Tage ab der Beschlussfassung, beide Grenzen eingeschlossen; weil der Tag ein Sonntag oder
  Feiertag sein muss, verschiebt sich nichts.
* **„unbedingte Mehrheit“.** Mehr als die Hälfte der abgegebenen gültigen Stimmen.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH): zu § 31 kein Treffer; zu § 24 zwei VwGH-Rechtssätze zur
Stellung von Gemeindeorganen (98/14/0083, 2009/12/0188), nicht zur Zusammensetzung.

## Befunde

* **Gegen ein Vorstandsmitglied braucht es zweimal zwei Drittel (`ooe_abberufung_doppelte_zweidrittelschwelle`).** Ein
  gültiger Antrag und der Beschluss haben je die Schwelle von zwei Dritteln der Berechtigten.
* **Beim direkt gewählten Bürgermeister entscheidet die Bevölkerung (`ooe_direkt_gewaehlt_braucht_volksabstimmung`).** Der
  Beschluss des Gemeinderates allein beruft ihn nicht ab.

## Nicht modelliert

* Die Wahlen (§§ 25 bis 29), die Nachbesetzung (§ 32), die Kundmachung der Volksabstimmung binnen vier Wochen (§ 31 Abs 4), der Grund des Einspruchs, die Vertretung, die Aufsicht durch die Landesregierung und die Durchführung
  der Volksabstimmung im Einzelnen (§ 31a Abs 2 bis 4 und 6).
* Verzicht und Verlust des Mandats nach § 30.

-/

-- Modultabelle: §§ 24, 31, 31a Oö. GemO | `ooe_abberufung_doppelte_zweidrittelschwelle`, `ooe_direkt_gewaehlt_braucht_volksabstimmung`, `ooe_volksabstimmungstag_beispiel`

namespace AustrianLawLean.OoeGO.Vorstand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der modellierten Fassung des § 24. -/
def beginn24 : Datum := ⟨2008, 1, 1⟩

/-- Beginn der modellierten Fassung des § 31. -/
def beginn31 : Datum := ⟨2025, 7, 1⟩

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

/-- § 31 Abs 2: Der Antrag ist gültig, wenn mindestens zwei Drittel der Antragsberechtigten unterschrieben haben. -/
def antragGueltig (stichtag : Datum) (unterschriften berechtigte : Nat) : Option Wertung :=
  seit beginn31 stichtag (pruefeZahl unterschriften berechtigte (mindestensZweiDrittel unterschriften berechtigte))

/-- § 31 Abs 3: Der Beschluss braucht die Zustimmung von mindestens zwei Dritteln der Stimmberechtigten. -/
def beschlussGefasst (stichtag : Datum) (ja berechtigte : Nat) (geheim : Bool) : Option Wertung :=
  seit beginn31 stichtag (pruefeZahl ja berechtigte (geheim && mindestensZweiDrittel ja berechtigte))

/-- § 31 Abs 3 Satz 1: Die Sitzung ist binnen acht Wochen ab Einbringung anzuberaumen. -/
def sitzungRechtzeitig (einbringung anberaumt : Datum) : Option Wertung :=
  seit beginn31 einbringung (binnenTagen einbringung anberaumt 56)

/-- § 31 Abs 4: Der Tag der Volksabstimmung liegt 42 bis 84 Tage nach dem Beschluss und ist ein Sonntag oder gesetzlicher
Feiertag (feiertag ist eine Eingabe). -/
def abstimmungstagZulaessig (beschlussTag tag : Datum) (feiertag : Bool) : Option Bool :=
  seit beginn31 beschlussTag
    (decide (2000 ≤ tag.jahr) && decide (beschlussTag.toTag + 42 ≤ tag.toTag) && decide (tag.toTag ≤ beschlussTag.toTag + 84) &&
      (decide (tag.wochentag = 6) || feiertag))

/-- § 31a Abs 1: Bestätigt ist der Misstrauensausspruch bei mehr als der Hälfte der abgegebenen gültigen Stimmen. -/
def volksabstimmungBestaetigt (stichtag : Datum) (ja gueltige : Nat) : Option Wertung :=
  seit beginn31a stichtag (pruefeZahl ja gueltige (mehrAlsHaelfte ja gueltige))

/-- § 31 Abs 1 bis 3 und § 31a: Ist das Mitglied abberufen? Antrag und Beschluss brauchen je zwei Drittel; beim direkt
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

/-- Bei 30 Antragsberechtigten brauchen Antrag und Beschluss je 20 Stimmen. -/
theorem ooe_abberufung_doppelte_zweidrittelschwelle :
    antragGueltig ⟨2026, 9, 1⟩ 20 30 = some .ja ∧ antragGueltig ⟨2026, 9, 1⟩ 19 30 = some .nein ∧
    beschlussGefasst ⟨2026, 9, 1⟩ 20 30 true = some .ja ∧ beschlussGefasst ⟨2026, 9, 1⟩ 19 30 true = some .nein ∧
    beschlussGefasst ⟨2026, 9, 1⟩ 20 30 false = some .nein := by decide +kernel

/-- Ohne die Volksabstimmung steht die Abberufung eines direkt gewählten Bürgermeisters nie fest. -/
theorem ooe_direkt_gewaehlt_braucht_volksabstimmung (a b : Wertung) : abberufen a b true none ≠ .ja := by
  cases a <;> cases b <;> decide

/-- Vor der Volksabstimmung ist der direkt gewählte Bürgermeister nicht abberufen. -/
example : abberufen .ja .ja true none = .nein ∧ abberufen .ja .ja true (some .nein) = .nein ∧
    abberufen .ja .ja true (some .ja) = .ja ∧ abberufen .ja .ja false none = .ja ∧
    abberufen .ja .ja true (some .offen) = .offen := by decide

/-- Unmögliche Zahlen bleiben offen. -/
example : antragGueltig ⟨2026, 9, 1⟩ 31 30 = some .offen ∧ beschlussGefasst ⟨2026, 9, 1⟩ 0 0 true = some .offen ∧
    volksabstimmungBestaetigt ⟨2026, 9, 1⟩ 11 10 = some .offen := by decide +kernel

/-- Gleichstand in der Volksabstimmung bestätigt nicht. -/
example : volksabstimmungBestaetigt ⟨2026, 9, 1⟩ 500 1000 = some .nein ∧
    volksabstimmungBestaetigt ⟨2026, 9, 1⟩ 501 1000 = some .ja := by decide +kernel

/-! ## Fristen -/

/-- Antrag am Montag, 3. August 2026: die Sitzung ist bis Montag, 28. September, anzuberaumen. -/
example : sitzungRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 9, 28⟩ = some .ja ∧
    sitzungRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 9, 29⟩ = some .nein := by decide +kernel

/-- Beschluss am Montag, 3. August 2026: der früheste Sonntag ist der 20. September (48 Tage), der 13. September ist zu früh;
der 25. Oktober (Sonntag, 83 Tage) und der 26. Oktober (Nationalfeiertag, 84 Tage) sind zulässig, der 27. Oktober und der
1. November zu spät. -/
theorem ooe_volksabstimmungstag_beispiel :
    abstimmungstagZulaessig ⟨2026, 8, 3⟩ ⟨2026, 9, 13⟩ false = some false ∧
    abstimmungstagZulaessig ⟨2026, 8, 3⟩ ⟨2026, 9, 20⟩ false = some true ∧
    abstimmungstagZulaessig ⟨2026, 8, 3⟩ ⟨2026, 10, 25⟩ false = some true ∧
    abstimmungstagZulaessig ⟨2026, 8, 3⟩ ⟨2026, 10, 26⟩ true = some true ∧
    abstimmungstagZulaessig ⟨2026, 8, 3⟩ ⟨2026, 10, 27⟩ true = some false ∧
    abstimmungstagZulaessig ⟨2026, 8, 3⟩ ⟨2026, 11, 1⟩ false = some false := by decide +kernel

/-- Einspruch: 1 % von 2.000 Stimmberechtigten sind 20 Unterschriften; die Frist läuft drei Tage ab Kundmachung. -/
example : einspruchGueltig ⟨2026, 9, 21⟩ ⟨2026, 9, 24⟩ 20 2000 true = some .ja ∧
    einspruchGueltig ⟨2026, 9, 21⟩ ⟨2026, 9, 24⟩ 19 2000 true = some .nein ∧
    einspruchGueltig ⟨2026, 9, 21⟩ ⟨2026, 9, 25⟩ 20 2000 true = some .nein ∧
    einspruchGueltig ⟨2026, 9, 21⟩ ⟨2026, 9, 22⟩ 20 2000 false = some .nein := by decide +kernel

/-- Vor dem Beginn der Fassungen sagt das Modell nichts. -/
example : antragGueltig ⟨2025, 6, 30⟩ 20 30 = none ∧ volksabstimmungBestaetigt ⟨2026, 7, 30⟩ 2 3 = none ∧
    vizebuergermeisterZulaessig ⟨2007, 12, 31⟩ 1 9 true = none := by decide +kernel

end AustrianLawLean.OoeGO.Vorstand
