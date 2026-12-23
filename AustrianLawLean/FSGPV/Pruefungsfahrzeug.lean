import AustrianLawLean.FSG.Klassen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Prüfungsfahrzeuge der praktischen Fahrprüfung (§ 7 FSG-PV, § 12 Abs 2 FSG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 7 Fahrprüfungsverordnung (FSG-PV, BGBl. II Nr. 321/1997): `NOR40226745`, in Kraft seit 1. Dezember 2020. § 12 FSG: `NOR40277338`.

§ 7 Abs 1 FSG-PV (Sätze 1 bis 4): „Legt der Bewerber um eine Lenkberechtigung die praktische Fahrprüfung auf einem Kraftfahrzeug mit automatischer Kraftübertragung ab, so ist die Lenkberechtigung auf das
Lenken solcher Fahrzeuge einzuschränken. Dies gilt nicht für Bewerber um eine Lenkberechtigung für die Klassen BE, C, CE, C1, C1E, D, DE, D1 oder D1E, sofern von dieser Person die praktische Fahrprüfung für
zumindest eine der Klassen B, BE, C, CE, C1, C1E, D, DE, D1 oder D1E auf einem Kraftfahrzeug mit einem mechanisch schaltbarem Getriebe abgelegt wurde. Unter einem Kraftfahrzeug mit automatischer Kraftübertragung
ist ein Kraftfahrzeug zu verstehen, das kein Kupplungspedal (bzw. keinen Schalthebel bei Fahrzeugen der Klasse A(A1, A2)) besitzt. Für den Wegfall dieser Einschränkung ist die Ablegung einer praktischen
Fahrprüfung auf einem Kraftfahrzeug mit mechanisch schaltbarem Getriebe erforderlich.“

§ 7 Abs 2 Z 1 FSG-PV: „1.1. Klasse A1: Einspurige Krafträder der Klasse A1 ohne Beiwagen, mit einem Hubraum von mindestens 115 ccm und einer Bauartgeschwindigkeit von mindestens 90 km/h; im Fall von Fahrzeugen
mit Elektromotor muss das Verhältnis von Leistung/Eigengewicht mindestens 0,08 kW/kg betragen; 1.2. Klasse A2: Einspurige Krafträder der Klasse A2 ohne Beiwagen, mit einer Motorleistung von mindestens 20 kW und
einem Hubraum von mindestens 245 ccm; im Fall von Fahrzeugen mit Elektromotor muss das Verhältnis von Leistung/Eigengewicht mindestens 0,15 kW/kg betragen; 1.3. Klasse A: Einspurige Krafträder ohne Beiwagen,
mit einem Eigengewicht über 175 kg mit einem Hubraum von mindestens 595 ccm und einer Motorleistung von mindestens 50 kW; im Fall von Fahrzeugen mit Elektromotor muss das Verhältnis von Leistung/Eigengewicht
mindestens 0,25 kW/kg betragen“.

§ 7 Abs 2 Z 2 FSG-PV: „Klasse B: vierrädrige Fahrzeuge der Klasse B, mit einer Bauartgeschwindigkeit von mindestens 100 km/h und mindestens einer Zugangstüre in der Sitzreihe, in der der Fahrprüfer Platz nimmt“.
Z 3 (C), Z 3.2 (C1), Z 4 (D) und Z 4.2 (D1) nennen Mindestmaße, Mindestmassen und Ausstattung; die Werte stehen bei `kraftwagenWerte`.

§ 7 Abs 3 FSG-PV: „Praktische Fahrprüfungen für die Klasse F sind sowohl auf Zugmaschinen mit einer Bauartgeschwindigkeit von mindestens 30 km/h allein als auch mit einem zum Verkehr zugelassenem Anhänger
abzunehmen, dessen Gesamtmasse mindestens 1000 kg beträgt und der eine Bremsanlage gemäß § 6 Abs. 10 erster Satz KFG 1967 aufweist. Die Zugmaschinen müssen nicht mit Rückfahrscheinwerfern ausgerüstet sein. Falls
der Fahrprüfer nicht am Prüfungsfahrzeug mitfährt, ist eine Funkverbindung zwischen Kandidat und Fahrprüfer zu verwenden.“

§ 7 Abs 4 FSG-PV: „Bei Fahrprüfungen für die Klasse A gemäß Abs. 2 Z 1 muss eine Funkverbindung verwendet werden, mit der der Fahrprüfer während der Prüfungsfahrt dem Kandidaten die jeweils zu fahrende Strecke
mitteilt.“

§ 12 Abs 2 letzter Satz FSG: „Die Prüfung für die Klasse C1 kann auch auf einem Kraftfahrzeug der Klasse C und die Prüfung für die Klasse D1 kann auch auf einem Kraftfahrzeug der Klasse D abgelegt werden.“

## Ältere Fassungen

Maßgebend ist der Tag der Prüfung (Eingabe `tag`). Die Verordnung wurde seit 2013 mehrmals geändert:

* **Motorräder:** ab 19. Jänner 2013 (`NOR40140908`) A1 120 ccm, A2 25 kW und 395 ccm (ohne die Worte „der Klasse A2“), A 40 kW und 595 ccm, noch keine Regel für Elektromotoren. Ab 1. Jänner 2014 (`NOR40156566`,
  `NOR40172219`) A1 115 ccm, A2 20 kW, Elektroregel für A1 und A2. Ab 1. Jänner 2019 (`NOR40172205`, `NOR40216800`) A 50 kW, über 175 kg, Elektroregel. Ab 1. Dezember 2020 A2 245 ccm.
* **Klasse F:** 30 km/h erst ab 1. Oktober 2019 (`NOR40216800`), davor ohne Mindestgeschwindigkeit.
* **Klasse C:** bis 31. Dezember 2013 „einem mehrstufigen Gruppengetriebe mit mindestens 8 Vorwärtsgängen“ statt der manuellen Gangwahl (`NOR40140908`).
* **Automatik:** Die Ausnahme galt ab 1. Jänner 2014 für C(CE) und D(DE), wenn die Prüfung für B mit Schaltgetriebe abgelegt war, ab 1. Jänner 2016 genügte auch eine der anderen Klassen, ab 1. Dezember 2020 gilt sie
  auch für BE, C1, C1E, D1 und D1E.

Für Tage vor diesen Fassungen ist das Ergebnis `offen`.

## Elektromotorräder

Ein Elektromotor hat keinen Hubraum. Die Verordnung sagt nicht ausdrücklich, welche der anderen Werte neben dem Verhältnis von Leistung und Eigengewicht gelten. Anhang II Nr. 5.2 der Richtlinie 2006/126/EG in der Fassung
der Richtlinie 2012/36/EU ordnet es: Leistung (A2 mindestens 20 kW, A mindestens 50 kW), Masse (A) und Geschwindigkeit (A1 mindestens 90 km/h) gelten für alle Motorräder, der Hubraum nur für solche mit
Verbrennungsmotor, das Verhältnis nur für solche mit Elektromotor. So liest das Modell auch § 7 Abs 2 Z 1: Das Verhältnis ersetzt nur den Hubraum.

## Rechtsprechung

Zur Auslegung des § 7 FSG-PV ist nichts gefunden. Abgefragt am 23. Dezember 2026 in den Entscheidungstexten von VwGH, VfGH und Landesverwaltungsgerichten: ‚Fahrprüfung UND Prüfungsfahrzeug‘, ‚Fahrprüfung UND
Automatikgetriebe‘, ‚Fahrprüfung UND Kraftübertragung‘, ‚Fahrprüfungsverordnung UND Motorrad‘, bei VwGH und Landesverwaltungsgerichten auch ‚Fahrprüfungsverordnung UND Prüfungsfahrzeug‘ und ‚FSG-PV UND
Prüfungsfahrzeug‘. Das LVwG Niederösterreich gibt § 7 wieder (LVwG-AV-1420/001-2021, 17. November 2021), legt ihn aber nicht aus.

## Befunde

* **Für A1, A2, A und F gilt keine beliebige Klasse** (`motorrad_grenzen`, `f_grenzen`): § 12 Abs 2 FSG nimmt diese Klassen nur von seinem ersten Satz aus; was das Fahrzeug können muss, sagt § 7 FSG-PV.
* **Das Motorrad für A taugt nicht für A2 und umgekehrt** (`a2_und_a_getrennt`): seit 2014 liegen 35 kW (Höchstwert der Klasse A2) und die Mindestleistung für A auseinander. 2013 konnte dasselbe Motorrad beide Prüfungen tragen
  (`a2_und_a_2013`).
* **Elektromotorräder haben ein Höchstgewicht** (`elektro_hoechstgewicht`): Höchstleistung der Klasse und Mindestverhältnis zusammen lassen für A1 höchstens 137 kg und für A2 höchstens 233 kg zu.
* **Die Änderung 2020 hat für A2 nur erweitert** (`a2_seit_2020_nur_erweitert`), die Änderung 2019 für A verengt (`a_seit_2019_enger`).
* **Prüfung für C1 auf einem Fahrzeug der Klasse C** (`aufGroesserem`): Ob dann die Werte für C oder die für C1 gelten, sagt die Verordnung nicht. Erfüllt das Fahrzeug nur die einen, ist das Ergebnis `offen`. Für C1 genügt es, die Werte
  für C zu erfüllen (`c_werte_genuegen_c1`), für D1 nicht ganz: D nennt keine Mindestmasse.
* **Nur wer Automatik gefahren ist, wird eingeschränkt, und bei B, A1, A2, A und F immer** (`automatik_ohne_ausnahme`). Mit Schaltgetriebe in B bleibt die Prüfung für C auf Automatik ohne Folge (`automatik_grenzen`).

## Nicht modelliert

* § 7 Abs 2 Z 2.1, 3.1, 3.3, 4.1, 4.3 (Fahrzeuge mit Anhänger: BE, CE, C1E, DE, D1E).
* § 12 Abs 1 FSG (Beistellung, Zustimmung des Zulassungsbesitzers, Ausgleichkraftfahrzeug), Abs 2 Z 1 und 2 (Schulfahrzeug nach § 112 Abs 3 KFG, Übungs- und Ausbildungsfahrten): `kraftwagenGenuegt` prüft nur die Werte des § 7.
* Ob das Kontrollgerät der Verordnung (EWG) Nr. 3821/85 entspricht, ob der Frachtraum die Sicht nach hinten verdeckt und ob die Bremsanlage § 6 Abs 10 erster Satz KFG entspricht, sind Eingaben.
* Ob ein Motorrad mit Verbrennungs- und Elektromotor unter die Elektroregel fällt; die Eingabe `elektro` entscheidet es.
* Ob eine Prüfung mit Schaltgetriebe in einer Klasse die Einschränkung einer anderen Klasse beseitigt (Abs 1 Satz 4 nennt keine Klasse).
* Folgen einer Prüfung auf einem unzulässigen Fahrzeug.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 FSG-PV, § 12 Abs 2 FSG (Prüfungsfahrzeuge für A1, A2, A, B, C1, C, D1, D und F, Automatik, Funk; Fassungen seit 2013), Richtlinie 2012/36/EU | `motorrad_grenzen`, `elektro_grenzen`, `a2_und_a_getrennt`, `elektro_hoechstgewicht`, `f_grenzen`, `kraftwagen_grenzen`, `automatik_grenzen`

namespace AustrianLawLean.FSGPV.Pruefungsfahrzeug

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen

/-! ## Motorräder (Abs 2 Z 1) -/

/-- Die Klassen des § 7 Abs 2 Z 1. -/
inductive Motorradklasse where
  | A1 | A2 | A
  deriving DecidableEq, Repr

/-- Ein Motorrad, auf dem die Prüfung abgelegt werden soll. -/
structure Motorrad where
  /-- Leistung, Hubraum, Eigengewicht und Bauartgeschwindigkeit. -/
  fahrzeug : Fahrzeug
  /-- Das Kraftrad ist einspurig. -/
  einspurig : Bool
  /-- Das Kraftrad hat einen Beiwagen. -/
  beiwagen : Bool
  /-- Fahrzeug mit Elektromotor. -/
  elektro : Bool
  deriving DecidableEq, Repr

/-- Die Mindestwerte einer Fassung des § 7 Abs 2 Z 1. `none` heißt: Die Fassung nennt keinen solchen Wert. -/
structure Motorradwerte where
  /-- Mindesthubraum in ccm. -/
  hubraumCcm : Nat
  /-- Mindestleistung in Watt (0: kein Mindestwert). -/
  leistungWatt : Nat
  /-- Mindestens diese Bauartgeschwindigkeit in km/h (0: kein Mindestwert). -/
  geschwindigkeitKmh : Nat
  /-- Das Eigengewicht muss über diesem Wert liegen (kg). -/
  gewichtUeberKg : Option Nat
  /-- Mindestverhältnis von Leistung und Eigengewicht bei Elektromotor in Watt je kg (0,08 kW/kg sind 80 W/kg). -/
  elektroWattJeKg : Option Nat
  deriving DecidableEq, Repr

/-- § 7 Abs 2 Z 1.1 bis 1.3: die Mindestwerte am Tag der Prüfung. `none` vor dem 19. Jänner 2013. -/
def motorradwerte (k : Motorradklasse) (tag : Datum) : Option Motorradwerte :=
  if Datum.lt tag ⟨2013, 1, 19⟩ then none
  else match k with
    | .A1 =>
        if Datum.lt tag ⟨2014, 1, 1⟩ then some ⟨120, 0, 90, none, none⟩
        else some ⟨115, 0, 90, none, some 80⟩
    | .A2 =>
        if Datum.lt tag ⟨2014, 1, 1⟩ then some ⟨395, 25000, 0, none, none⟩
        else if Datum.lt tag ⟨2020, 12, 1⟩ then some ⟨395, 20000, 0, none, some 150⟩
        else some ⟨245, 20000, 0, none, some 150⟩
    | .A =>
        if Datum.lt tag ⟨2019, 1, 1⟩ then some ⟨595, 40000, 0, none, none⟩
        else some ⟨595, 50000, 0, some 175, some 250⟩

/-- Die Werte aller Fassungen seit 2013: Eine Mindestgeschwindigkeit nennt § 7 Abs 2 Z 1 nur für A1, eine Mindestleistung nur für A2 und A, ein Eigengewicht nur für A seit 2019. -/
theorem motorradwerte_tabelle :
    motorradwerte .A1 ⟨2013, 6, 1⟩ = some ⟨120, 0, 90, none, none⟩ ∧ motorradwerte .A1 ⟨2026, 12, 23⟩ = some ⟨115, 0, 90, none, some 80⟩ ∧
    motorradwerte .A2 ⟨2013, 6, 1⟩ = some ⟨395, 25000, 0, none, none⟩ ∧ motorradwerte .A2 ⟨2017, 6, 1⟩ = some ⟨395, 20000, 0, none, some 150⟩ ∧
    motorradwerte .A2 ⟨2026, 12, 23⟩ = some ⟨245, 20000, 0, none, some 150⟩ ∧
    motorradwerte .A ⟨2013, 6, 1⟩ = some ⟨595, 40000, 0, none, none⟩ ∧ motorradwerte .A ⟨2026, 12, 23⟩ = some ⟨595, 50000, 0, some 175, some 250⟩ := by
  decide +kernel

/-- § 7 Abs 2 Z 1.1 und 1.2: Muss das Motorrad selbst in die Klasse fallen? Für A1 immer, für A2 seit 1. Jänner 2014; für A nennt Z 1.3 keine Klasse, verlangt ist nur ein Motorrad. -/
def inVerlangterKlasse (k : Motorradklasse) (tag : Datum) (f : Fahrzeug) : Bool :=
  match k with
  | .A1 => a1Motorrad f
  | .A2 => Datum.lt tag ⟨2014, 1, 1⟩ || inA2 f
  | .A => true

/-- Die Werte, die für jede Antriebsart gelten: einspurig, ohne Beiwagen, Klasse, Leistung, Geschwindigkeit, Eigengewicht. -/
def allgemeineWerte (k : Motorradklasse) (tag : Datum) (w : Motorradwerte) (m : Motorrad) : Bool :=
  m.fahrzeug.art == .motorrad && m.einspurig && !m.beiwagen && inVerlangterKlasse k tag m.fahrzeug &&
    w.leistungWatt ≤ m.fahrzeug.leistungWatt && w.geschwindigkeitKmh ≤ m.fahrzeug.bauartgeschwindigkeitKmh &&
    w.gewichtUeberKg.all (· < m.fahrzeug.eigengewichtKg)

/-- § 7 Abs 2 Z 1: Genügt das Motorrad am Tag der Prüfung den Mindesterfordernissen? Bei Verbrennungsmotor zählt der Hubraum, bei Elektromotor stattdessen das Verhältnis von Leistung und Eigengewicht (ohne Division geprüft).
    `offen` vor dem 19. Jänner 2013 und für Elektromotorräder, solange die Fassung keine Regel für sie hatte. -/
def motorradGenuegt (k : Motorradklasse) (tag : Datum) (m : Motorrad) : Wertung :=
  match motorradwerte k tag with
  | none => .offen
  | some w =>
      if !allgemeineWerte k tag w m then .nein
      else if m.elektro then
        match w.elektroWattJeKg with
        | none => .offen
        | some v => ofBool (v * m.fahrzeug.eigengewichtKg ≤ m.fahrzeug.leistungWatt)
      else ofBool (w.hubraumCcm ≤ m.fahrzeug.hubraumCcm)

/-- Ein einspuriges Motorrad ohne Beiwagen mit Verbrennungsmotor: Hubraum (ccm), Leistung (Watt), Eigengewicht (kg), Bauartgeschwindigkeit (km/h). -/
def benziner (ccm watt kg kmh : Nat) : Motorrad :=
  { fahrzeug := { Fahrzeug.leer .motorrad with hubraumCcm := ccm, leistungWatt := watt, eigengewichtKg := kg, bauartgeschwindigkeitKmh := kmh },
    einspurig := true, beiwagen := false, elektro := false }

/-- Ein einspuriges Elektromotorrad ohne Beiwagen: Leistung (Watt), Eigengewicht (kg), Bauartgeschwindigkeit (km/h). -/
def elektromotorrad (watt kg kmh : Nat) : Motorrad :=
  { benziner 0 watt kg kmh with elektro := true }

/-- Ein Elektromotorrad hat keinen Hubraum. -/
theorem elektromotorrad_ohne_hubraum (watt kg kmh : Nat) : (elektromotorrad watt kg kmh).fahrzeug.hubraumCcm = 0 := rfl

/-- § 7 Abs 2 Z 1 in der geltenden Fassung, Verbrennungsmotor: jede Grenze von beiden Seiten; mit Beiwagen, mehrspurig oder als Dreirad nie. -/
theorem motorrad_grenzen :
    motorradGenuegt .A1 ⟨2026, 12, 23⟩ (benziner 115 11000 120 90) = .ja ∧ motorradGenuegt .A1 ⟨2026, 12, 23⟩ (benziner 114 11000 120 90) = .nein ∧
    motorradGenuegt .A1 ⟨2026, 12, 23⟩ (benziner 125 11000 120 89) = .nein ∧ motorradGenuegt .A1 ⟨2026, 12, 23⟩ (benziner 126 11000 120 90) = .nein ∧
    motorradGenuegt .A2 ⟨2026, 12, 23⟩ (benziner 245 20000 150 130) = .ja ∧ motorradGenuegt .A2 ⟨2026, 12, 23⟩ (benziner 244 20000 150 130) = .nein ∧
    motorradGenuegt .A2 ⟨2026, 12, 23⟩ (benziner 245 19999 150 130) = .nein ∧ motorradGenuegt .A2 ⟨2026, 12, 23⟩ (benziner 650 35001 200 170) = .nein ∧
    motorradGenuegt .A ⟨2026, 12, 23⟩ (benziner 595 50000 176 200) = .ja ∧ motorradGenuegt .A ⟨2026, 12, 23⟩ (benziner 594 50000 176 200) = .nein ∧
    motorradGenuegt .A ⟨2026, 12, 23⟩ (benziner 595 49999 176 200) = .nein ∧ motorradGenuegt .A ⟨2026, 12, 23⟩ (benziner 595 50000 175 200) = .nein ∧
    motorradGenuegt .A ⟨2026, 12, 23⟩ { benziner 595 50000 176 200 with beiwagen := true } = .nein ∧
    motorradGenuegt .A ⟨2026, 12, 23⟩ { benziner 595 50000 176 200 with einspurig := false } = .nein ∧
    motorradGenuegt .A ⟨2026, 12, 23⟩ { benziner 595 50000 176 200 with fahrzeug := { (benziner 595 50000 176 200).fahrzeug with art := .dreirad } } = .nein := by
  decide +kernel

/-- § 7 Abs 2 Z 1 in der geltenden Fassung, Elektromotor: das Verhältnis von beiden Seiten, und die übrigen Werte gelten weiter (Leistung bei A2 und A, Geschwindigkeit bei A1, Eigengewicht bei A). -/
theorem elektro_grenzen :
    motorradGenuegt .A1 ⟨2026, 12, 23⟩ (elektromotorrad 8000 100 90) = .ja ∧ motorradGenuegt .A1 ⟨2026, 12, 23⟩ (elektromotorrad 7999 100 90) = .nein ∧
    motorradGenuegt .A1 ⟨2026, 12, 23⟩ (elektromotorrad 8000 100 89) = .nein ∧
    motorradGenuegt .A2 ⟨2026, 12, 23⟩ (elektromotorrad 30000 200 130) = .ja ∧ motorradGenuegt .A2 ⟨2026, 12, 23⟩ (elektromotorrad 29999 200 130) = .nein ∧
    motorradGenuegt .A2 ⟨2026, 12, 23⟩ (elektromotorrad 19999 120 130) = .nein ∧
    motorradGenuegt .A ⟨2026, 12, 23⟩ (elektromotorrad 50000 200 180) = .ja ∧ motorradGenuegt .A ⟨2026, 12, 23⟩ (elektromotorrad 50000 201 180) = .nein ∧
    motorradGenuegt .A ⟨2026, 12, 23⟩ (elektromotorrad 49999 180 180) = .nein ∧ motorradGenuegt .A ⟨2026, 12, 23⟩ (elektromotorrad 50000 175 180) = .nein := by
  decide +kernel

/-- Die Fassungen seit 2013, jeweils der letzte und der erste Tag: A1 115 statt 120 ccm und A2 20 statt 25 kW (1. Jänner 2014), A 50 statt 40 kW und über 175 kg (1. Jänner 2019), A2 245 statt 395 ccm (1. Dezember 2020). Vor dem
    19. Jänner 2013 `offen`, ebenso Elektromotorräder vor ihrer Regel (A1 und A2 bis Ende 2013, A bis Ende 2018). -/
theorem motorrad_fassungen :
    motorradGenuegt .A1 ⟨2013, 1, 18⟩ (benziner 125 11000 120 90) = .offen ∧ motorradGenuegt .A1 ⟨2013, 1, 19⟩ (benziner 120 11000 120 90) = .ja ∧
    motorradGenuegt .A1 ⟨2013, 12, 31⟩ (benziner 119 11000 120 90) = .nein ∧ motorradGenuegt .A1 ⟨2014, 1, 1⟩ (benziner 115 11000 120 90) = .ja ∧
    motorradGenuegt .A1 ⟨2013, 12, 31⟩ (elektromotorrad 8000 100 90) = .offen ∧ motorradGenuegt .A1 ⟨2013, 12, 31⟩ (elektromotorrad 8000 100 89) = .nein ∧
    motorradGenuegt .A1 ⟨2014, 1, 1⟩ (elektromotorrad 8000 100 90) = .ja ∧
    motorradGenuegt .A2 ⟨2013, 12, 31⟩ (benziner 395 25000 180 150) = .ja ∧ motorradGenuegt .A2 ⟨2013, 12, 31⟩ (benziner 394 25000 180 150) = .nein ∧
    motorradGenuegt .A2 ⟨2013, 12, 31⟩ (benziner 395 24999 180 150) = .nein ∧
    motorradGenuegt .A2 ⟨2014, 1, 1⟩ (benziner 395 20000 180 150) = .ja ∧ motorradGenuegt .A2 ⟨2013, 12, 31⟩ (elektromotorrad 30000 200 130) = .offen ∧
    motorradGenuegt .A2 ⟨2014, 1, 1⟩ (elektromotorrad 30000 200 130) = .ja ∧ motorradGenuegt .A2 ⟨2014, 1, 1⟩ (elektromotorrad 29999 200 130) = .nein ∧
    motorradGenuegt .A2 ⟨2014, 1, 1⟩ (benziner 395 19999 180 150) = .nein ∧
    motorradGenuegt .A2 ⟨2020, 11, 30⟩ (benziner 394 20000 180 150) = .nein ∧ motorradGenuegt .A2 ⟨2020, 12, 1⟩ (benziner 245 20000 180 150) = .ja ∧
    motorradGenuegt .A ⟨2018, 12, 31⟩ (benziner 595 40000 170 180) = .ja ∧ motorradGenuegt .A ⟨2018, 12, 31⟩ (benziner 595 39999 170 180) = .nein ∧
    motorradGenuegt .A ⟨2018, 12, 31⟩ (benziner 594 40000 170 180) = .nein ∧ motorradGenuegt .A ⟨2019, 1, 1⟩ (benziner 595 40000 200 180) = .nein ∧
    motorradGenuegt .A ⟨2018, 12, 31⟩ (elektromotorrad 60000 200 180) = .offen ∧ motorradGenuegt .A ⟨2019, 1, 1⟩ (elektromotorrad 60000 200 180) = .ja := by
  decide +kernel

/-- Ist das Ergebnis `ja`, gelten die allgemeinen Werte der Fassung. -/
theorem motorradGenuegt_ja_allgemein (k : Motorradklasse) (tag : Datum) (m : Motorrad) (h : motorradGenuegt k tag m = .ja) :
    ∃ w, motorradwerte k tag = some w ∧ allgemeineWerte k tag w m = true := by
  unfold motorradGenuegt at h
  cases hw : motorradwerte k tag with
  | none => simp [hw] at h
  | some w =>
      refine ⟨w, rfl, ?_⟩
      cases ha : allgemeineWerte k tag w m with
      | true => rfl
      | false => simp [hw, ha] at h

/-- **Satz:** Seit 1. Jänner 2014 gibt es kein Motorrad, das für die Prüfung der Klasse A2 und für die der Klasse A genügt: A2 endet bei 35 kW, A beginnt bei 40 (seit 2019: 50) kW. -/
theorem a2_und_a_getrennt (tag : Datum) (h : Datum.lt tag ⟨2014, 1, 1⟩ = false) (m : Motorrad) :
    ¬ (motorradGenuegt .A2 tag m = .ja ∧ motorradGenuegt .A tag m = .ja) := by
  rintro ⟨h2, h1⟩
  obtain ⟨w2, _, ha2⟩ := motorradGenuegt_ja_allgemein _ _ _ h2
  obtain ⟨w1, hw1, ha1⟩ := motorradGenuegt_ja_allgemein _ _ _ h1
  have hhoch : m.fahrzeug.leistungWatt ≤ 35000 := by
    simp [allgemeineWerte, inVerlangterKlasse, h, inA2] at ha2
    omega
  have hmin : 40000 ≤ w1.leistungWatt := by
    unfold motorradwerte at hw1
    split at hw1
    · cases hw1
    · dsimp only at hw1
      split at hw1 <;> cases hw1 <;> decide
  simp [allgemeineWerte] at ha1
  omega

/-- Die Annahme von `a2_und_a_getrennt` ist nötig: 2013 genügte ein Motorrad mit 600 ccm und 45 kW für beide Prüfungen, weil Z 1.2 noch nicht „der Klasse A2“ verlangte. -/
theorem a2_und_a_2013 :
    motorradGenuegt .A2 ⟨2013, 6, 1⟩ (benziner 600 45000 200 190) = .ja ∧ motorradGenuegt .A ⟨2013, 6, 1⟩ (benziner 600 45000 200 190) = .ja ∧
    motorradGenuegt .A2 ⟨2014, 6, 1⟩ (benziner 600 45000 200 190) = .nein := by
  decide +kernel

/-- **Satz:** Ein Elektromotorrad, das für die Prüfung der Klasse A1 genügt, wiegt höchstens 137 kg, eines für A2 höchstens 233 kg (geltende Fassung): Mehr Gewicht verlangte mehr Leistung, als die Klasse zulässt. -/
theorem elektro_hoechstgewicht (m : Motorrad) (he : m.elektro = true) :
    (motorradGenuegt .A1 ⟨2026, 12, 23⟩ m = .ja → m.fahrzeug.eigengewichtKg ≤ 137) ∧
    (motorradGenuegt .A2 ⟨2026, 12, 23⟩ m = .ja → m.fahrzeug.eigengewichtKg ≤ 233) := by
  have w1 : motorradwerte .A1 ⟨2026, 12, 23⟩ = some ⟨115, 0, 90, none, some 80⟩ := by decide +kernel
  have w2 : motorradwerte .A2 ⟨2026, 12, 23⟩ = some ⟨245, 20000, 0, none, some 150⟩ := by decide +kernel
  have hl : Datum.lt ⟨2026, 12, 23⟩ ⟨2014, 1, 1⟩ = false := by decide +kernel
  constructor <;> intro h
  · by_cases hv : 80 * m.fahrzeug.eigengewichtKg ≤ m.fahrzeug.leistungWatt
    · cases ha : allgemeineWerte .A1 ⟨2026, 12, 23⟩ ⟨115, 0, 90, none, some 80⟩ m with
      | false => simp [motorradGenuegt, w1, ha] at h
      | true =>
          simp [allgemeineWerte, inVerlangterKlasse, a1Motorrad] at ha
          omega
    · simp [motorradGenuegt, w1, he, hv, ofBool] at h
  · by_cases hv : 150 * m.fahrzeug.eigengewichtKg ≤ m.fahrzeug.leistungWatt
    · cases ha : allgemeineWerte .A2 ⟨2026, 12, 23⟩ ⟨245, 20000, 0, none, some 150⟩ m with
      | false => simp [motorradGenuegt, w2, ha] at h
      | true =>
          simp [allgemeineWerte, inVerlangterKlasse, hl, inA2] at ha
          omega
    · simp [motorradGenuegt, w2, he, hv, ofBool] at h

/-- Beide Höchstgewichte werden erreicht. -/
theorem elektro_hoechstgewicht_erreicht :
    motorradGenuegt .A1 ⟨2026, 12, 23⟩ (elektromotorrad 11000 137 90) = .ja ∧ motorradGenuegt .A1 ⟨2026, 12, 23⟩ (elektromotorrad 11000 138 90) = .nein ∧
    motorradGenuegt .A2 ⟨2026, 12, 23⟩ (elektromotorrad 35000 233 130) = .ja ∧ motorradGenuegt .A2 ⟨2026, 12, 23⟩ (elektromotorrad 35000 234 130) = .nein := by
  decide +kernel

/-- **Satz:** Die Änderung vom 1. Dezember 2020 hat die Prüfung für A2 nur erweitert: Was am 30. November 2020 genügte, genügt auch danach. -/
theorem a2_seit_2020_nur_erweitert (m : Motorrad) (h : motorradGenuegt .A2 ⟨2020, 11, 30⟩ m = .ja) : motorradGenuegt .A2 ⟨2020, 12, 1⟩ m = .ja := by
  have w1 : motorradwerte .A2 ⟨2020, 11, 30⟩ = some ⟨395, 20000, 0, none, some 150⟩ := by decide +kernel
  have w2 : motorradwerte .A2 ⟨2020, 12, 1⟩ = some ⟨245, 20000, 0, none, some 150⟩ := by decide +kernel
  have l1 : Datum.lt ⟨2020, 11, 30⟩ ⟨2014, 1, 1⟩ = false := by decide +kernel
  have l2 : Datum.lt ⟨2020, 12, 1⟩ ⟨2014, 1, 1⟩ = false := by decide +kernel
  have hg : allgemeineWerte .A2 ⟨2020, 12, 1⟩ ⟨245, 20000, 0, none, some 150⟩ m = allgemeineWerte .A2 ⟨2020, 11, 30⟩ ⟨395, 20000, 0, none, some 150⟩ m := by
    simp [allgemeineWerte, inVerlangterKlasse, l1, l2]
  unfold motorradGenuegt at h ⊢
  rw [w1] at h
  rw [w2]
  dsimp only at h ⊢
  rw [hg]
  cases ha : allgemeineWerte .A2 ⟨2020, 11, 30⟩ ⟨395, 20000, 0, none, some 150⟩ m <;> cases he : m.elektro <;> simp [ha, he] at h ⊢
  · by_cases hc : 395 ≤ m.fahrzeug.hubraumCcm
    · have : 245 ≤ m.fahrzeug.hubraumCcm := by omega
      simp [this, ofBool]
    · simp [hc, ofBool] at h
  · exact h

/-- Die Änderung vom 1. Jänner 2019 hat die Prüfung für A dagegen verengt: Ein Motorrad mit 45 kW genügte am 31. Dezember 2018 und am Tag danach nicht mehr. -/
theorem a_seit_2019_enger :
    motorradGenuegt .A ⟨2018, 12, 31⟩ (benziner 600 45000 200 190) = .ja ∧ motorradGenuegt .A ⟨2019, 1, 1⟩ (benziner 600 45000 200 190) = .nein := by
  decide +kernel

/-! ## Kraftwagen (Abs 2 Z 2, 3, 3.2, 4 und 4.2) -/

/-- Die Klassen ohne Anhänger des § 7 Abs 2 Z 2 bis 4.2. -/
inductive Kraftwagenklasse where
  | B | C1 | C | D1 | D
  deriving DecidableEq, Repr

/-- Die zugehörige Klasse des § 2 Abs 1 FSG. -/
def Kraftwagenklasse.klasse : Kraftwagenklasse → Klasse
  | .B => .B | .C1 => .C1 | .C => .C | .D1 => .D1 | .D => .D

/-- Ein Kraftwagen, auf dem die Prüfung abgelegt werden soll. Höchste zulässige Gesamtmasse, Länge, Plätze und Bauartgeschwindigkeit stehen in `fahrzeug`. -/
structure Pruefkraftwagen where
  /-- Die Merkmale nach § 2 Abs 1 FSG. -/
  fahrzeug : Fahrzeug
  /-- Vierrädrig (nur Klasse B). -/
  vierraedrig : Bool
  /-- Mindestens eine Zugangstüre in der Sitzreihe des Fahrprüfers (nur Klasse B). -/
  tuerBeimPruefer : Bool
  /-- Tatsächliche Gesamtmasse bei der Prüfung in kg (nur Klasse C). -/
  istMasseKg : Nat
  /-- Breite in cm. -/
  breiteCm : Nat
  /-- Kraftübertragungssystem mit der Möglichkeit der manuellen Gangwahl (nur Klasse C). -/
  manuelleGangwahl : Bool
  /-- Antiblockiersystem. -/
  antiblockiersystem : Bool
  /-- Kontrollgerät nach der genannten EU-Verordnung. -/
  kontrollgeraet : Bool
  /-- Frachtraum als geschlossener Körper, so breit und hoch wie die Führerkabine, Sicht nach hinten nur über die Außenspiegel (Klassen C1 und C). -/
  frachtraumGeschlossen : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 2 Z 2, 3, 3.2, 4, 4.2: die Werte der Klasse ohne die Frage, in welche Klasse das Fahrzeug fällt.
    B: vier Räder, 100 km/h, Türe. C: 12 000 kg höchste zulässige und 10 000 kg tatsächliche Gesamtmasse, 8 m lang, 2,4 m breit, manuelle Gangwahl, zwei Plätze, geschlossener Frachtraum. C1: 4 000 kg, 5 m, geschlossener Frachtraum.
    D: 10 m lang, 2,4 m breit. D1: 4 000 kg, 5 m. C, C1, D und D1 alle mit 80 km/h, Antiblockiersystem und Kontrollgerät. -/
def kraftwagenWerte (k : Kraftwagenklasse) (w : Pruefkraftwagen) : Bool :=
  match k with
  | .B => w.vierraedrig && w.tuerBeimPruefer && 100 ≤ w.fahrzeug.bauartgeschwindigkeitKmh
  | .C =>
      12000 ≤ w.fahrzeug.gesamtmasseKg && 10000 ≤ w.istMasseKg && 800 ≤ w.fahrzeug.gesamtlaengeCm && 240 ≤ w.breiteCm && w.manuelleGangwahl && w.antiblockiersystem &&
        w.kontrollgeraet && 2 ≤ w.fahrzeug.plaetze && w.frachtraumGeschlossen && 80 ≤ w.fahrzeug.bauartgeschwindigkeitKmh
  | .C1 =>
      4000 ≤ w.fahrzeug.gesamtmasseKg && 500 ≤ w.fahrzeug.gesamtlaengeCm && 80 ≤ w.fahrzeug.bauartgeschwindigkeitKmh && w.antiblockiersystem && w.kontrollgeraet &&
        w.frachtraumGeschlossen
  | .D => 1000 ≤ w.fahrzeug.gesamtlaengeCm && 240 ≤ w.breiteCm && w.antiblockiersystem && w.kontrollgeraet && 80 ≤ w.fahrzeug.bauartgeschwindigkeitKmh
  | .D1 =>
      4000 ≤ w.fahrzeug.gesamtmasseKg && 500 ≤ w.fahrzeug.gesamtlaengeCm && 80 ≤ w.fahrzeug.bauartgeschwindigkeitKmh && w.antiblockiersystem && w.kontrollgeraet

/-- Ab wann § 7 Abs 2 die Werte der Klasse in dieser Form nennt: seit 19. Jänner 2013, für C seit 1. Jänner 2014 (davor acht Vorwärtsgänge). -/
def kraftwagenWerteSeit : Kraftwagenklasse → Datum
  | .C => ⟨2014, 1, 1⟩
  | _ => ⟨2013, 1, 19⟩

/-- § 12 Abs 2 letzter Satz FSG: Die Prüfung für `k` auf einem Fahrzeug der größeren Klasse `g`. Offen, ob die Werte für `g` oder die für `k` gelten: `ja`, wenn beide erfüllt sind, `nein`, wenn keine. -/
def aufGroesserem (k g : Kraftwagenklasse) (w : Pruefkraftwagen) : Wertung :=
  if kraftwagenWerte g w && kraftwagenWerte k w then .ja else if kraftwagenWerte g w || kraftwagenWerte k w then .offen else .nein

/-- § 7 Abs 2 FSG-PV mit § 12 Abs 2 FSG: Genügt der Kraftwagen am Tag der Prüfung nach Klasse und Werten? Die Anforderungen an Schulfahrzeuge (§ 12 Abs 2 Z 1 und 2 FSG) sind nicht geprüft. -/
def kraftwagenGenuegt (k : Kraftwagenklasse) (tag : Datum) (w : Pruefkraftwagen) : Wertung :=
  if Datum.lt tag (kraftwagenWerteSeit k) then .offen
  else if inKlasse k.klasse w.fahrzeug then ofBool (kraftwagenWerte k w)
  else if k = .C1 && inC w.fahrzeug then aufGroesserem .C1 .C w
  else if k = .D1 && inD w.fahrzeug then aufGroesserem .D1 .D w
  else .nein

/-- Ein Kraftwagen mit voller Ausstattung: höchste zulässige und tatsächliche Gesamtmasse (kg), Länge und Breite (cm), Plätze außer dem Lenkerplatz, Bauartgeschwindigkeit (km/h), zur Personenbeförderung gebaut. -/
def kraftwagen (hzg masse laenge breite plaetze kmh : Nat) (personen : Bool) : Pruefkraftwagen :=
  { fahrzeug := { Fahrzeug.leer .kraftwagen with gesamtmasseKg := hzg, gesamtlaengeCm := laenge, plaetze := plaetze, bauartgeschwindigkeitKmh := kmh, fuerPersonenbefoerderung := personen },
    vierraedrig := true, tuerBeimPruefer := true, istMasseKg := masse, breiteCm := breite, manuelleGangwahl := true, antiblockiersystem := true, kontrollgeraet := true,
    frachtraumGeschlossen := true }

/-- Klasse B: 100 km/h, Türe beim Fahrprüfer, vier Räder; auf einem Lkw nie, vor dem 19. Jänner 2013 `offen`. -/
theorem kraftwagen_grenzen_b :
    kraftwagenGenuegt .B ⟨2026, 12, 23⟩ (kraftwagen 1900 1400 430 180 4 100 true) = .ja ∧ kraftwagenGenuegt .B ⟨2026, 12, 23⟩ (kraftwagen 1900 1400 430 180 4 99 true) = .nein ∧
    kraftwagenGenuegt .B ⟨2026, 12, 23⟩ { kraftwagen 1900 1400 430 180 4 100 true with tuerBeimPruefer := false } = .nein ∧
    kraftwagenGenuegt .B ⟨2026, 12, 23⟩ { kraftwagen 1900 1400 430 180 4 100 true with vierraedrig := false } = .nein ∧
    kraftwagenGenuegt .B ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 240 2 100 false) = .nein ∧
    kraftwagenGenuegt .B ⟨2013, 1, 18⟩ (kraftwagen 1900 1400 430 180 4 100 true) = .offen ∧ kraftwagenGenuegt .B ⟨2013, 1, 19⟩ (kraftwagen 1900 1400 430 180 4 100 true) = .ja := by
  decide +kernel

/-- Klasse C: jeder Mindestwert von beiden Seiten und jedes Stück Ausstattung; bis Ende 2013 `offen` (acht Vorwärtsgänge). -/
theorem kraftwagen_grenzen :
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 240 2 80 false) = .ja ∧ kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 11999 10000 800 240 2 80 false) = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 9999 800 240 2 80 false) = .nein ∧ kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 799 240 2 80 false) = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 239 2 80 false) = .nein ∧ kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 240 1 80 false) = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 240 2 79 false) = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ { kraftwagen 12000 10000 800 240 2 80 false with manuelleGangwahl := false } = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ { kraftwagen 12000 10000 800 240 2 80 false with antiblockiersystem := false } = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ { kraftwagen 12000 10000 800 240 2 80 false with kontrollgeraet := false } = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ { kraftwagen 12000 10000 800 240 2 80 false with frachtraumGeschlossen := false } = .nein ∧
    kraftwagenGenuegt .C ⟨2013, 12, 31⟩ (kraftwagen 12000 10000 800 240 2 80 false) = .offen ∧ kraftwagenGenuegt .C ⟨2014, 1, 1⟩ (kraftwagen 12000 10000 800 240 2 80 false) = .ja := by
  decide +kernel

/-- Klasse C1: jeder Mindestwert von beiden Seiten, und die Prüfung auf einem Fahrzeug der Klasse C: `ja` mit den Werten für C, `offen`, wenn nur die für C1 erfüllt sind (Lkw mit 9 t), `nein`, wenn keine. Ein Pkw genügt nie. -/
theorem kraftwagen_grenzen_c1 :
    kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ (kraftwagen 4000 3000 500 200 2 80 false) = .ja ∧ kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ (kraftwagen 3999 3000 500 200 2 80 false) = .nein ∧
    kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ (kraftwagen 4000 3000 499 200 2 80 false) = .nein ∧ kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ (kraftwagen 4000 3000 500 200 2 79 false) = .nein ∧
    kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ { kraftwagen 4000 3000 500 200 2 80 false with antiblockiersystem := false } = .nein ∧
    kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ { kraftwagen 4000 3000 500 200 2 80 false with kontrollgeraet := false } = .nein ∧
    kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ { kraftwagen 4000 3000 500 200 2 80 false with frachtraumGeschlossen := false } = .nein ∧
    kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 240 2 80 false) = .ja ∧ kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ (kraftwagen 9000 7000 700 240 2 80 false) = .offen ∧
    kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ (kraftwagen 9000 7000 700 240 2 79 false) = .nein ∧ kraftwagenGenuegt .C1 ⟨2026, 12, 23⟩ (kraftwagen 1900 1400 430 180 4 100 true) = .nein := by
  decide +kernel

/-- Klassen D und D1: jeder Mindestwert von beiden Seiten; die Prüfung für D1 auf einem Bus der Klasse D ist mit dessen Werten zulässig, mit 9 m Länge `offen`. Für D genügt ein Lkw nicht. -/
theorem kraftwagen_grenzen_d :
    kraftwagenGenuegt .D ⟨2026, 12, 23⟩ (kraftwagen 18000 12000 1000 240 50 80 true) = .ja ∧ kraftwagenGenuegt .D ⟨2026, 12, 23⟩ (kraftwagen 18000 12000 999 240 50 80 true) = .nein ∧
    kraftwagenGenuegt .D ⟨2026, 12, 23⟩ (kraftwagen 18000 12000 1000 239 50 80 true) = .nein ∧ kraftwagenGenuegt .D ⟨2026, 12, 23⟩ (kraftwagen 18000 12000 1000 240 50 79 true) = .nein ∧
    kraftwagenGenuegt .D ⟨2026, 12, 23⟩ { kraftwagen 18000 12000 1000 240 50 80 true with antiblockiersystem := false } = .nein ∧
    kraftwagenGenuegt .D ⟨2026, 12, 23⟩ { kraftwagen 18000 12000 1000 240 50 80 true with kontrollgeraet := false } = .nein ∧
    kraftwagenGenuegt .D ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 1000 240 2 80 false) = .nein ∧
    kraftwagenGenuegt .D1 ⟨2026, 12, 23⟩ (kraftwagen 4000 3000 500 200 16 80 true) = .ja ∧ kraftwagenGenuegt .D1 ⟨2026, 12, 23⟩ (kraftwagen 3999 3000 500 200 16 80 true) = .nein ∧
    kraftwagenGenuegt .D1 ⟨2026, 12, 23⟩ (kraftwagen 4000 3000 499 200 16 80 true) = .nein ∧ kraftwagenGenuegt .D1 ⟨2026, 12, 23⟩ (kraftwagen 4000 3000 500 200 16 79 true) = .nein ∧
    kraftwagenGenuegt .D1 ⟨2026, 12, 23⟩ { kraftwagen 4000 3000 500 200 16 80 true with antiblockiersystem := false } = .nein ∧
    kraftwagenGenuegt .D1 ⟨2026, 12, 23⟩ { kraftwagen 4000 3000 500 200 16 80 true with kontrollgeraet := false } = .nein ∧
    kraftwagenGenuegt .D1 ⟨2026, 12, 23⟩ (kraftwagen 18000 12000 1000 240 50 80 true) = .ja ∧ kraftwagenGenuegt .D1 ⟨2026, 12, 23⟩ (kraftwagen 14000 9000 900 240 30 80 true) = .offen ∧
    kraftwagenGenuegt .D1 ⟨2026, 12, 23⟩ (kraftwagen 14000 9000 900 240 30 79 true) = .nein ∧ kraftwagenGenuegt .D1 ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 240 2 80 false) = .nein := by
  decide +kernel

/-- **Satz:** Wer die Werte für C erfüllt, erfüllt auch die für C1. Die Prüfung für C1 auf einem Fahrzeug der Klasse C ist deshalb nie `offen`, wenn dessen eigene Werte erfüllt sind. -/
theorem c_werte_genuegen_c1 (w : Pruefkraftwagen) (h : kraftwagenWerte .C w = true) : kraftwagenWerte .C1 w = true ∧ aufGroesserem .C1 .C w = .ja := by
  have h1 : kraftwagenWerte .C1 w = true := by
    simp [kraftwagenWerte] at h ⊢
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨a, _⟩, c⟩, _⟩, _⟩, f⟩, g⟩, _⟩, i⟩, j⟩ := h
    exact ⟨⟨⟨⟨⟨by omega, by omega⟩, j⟩, f⟩, g⟩, i⟩
  exact ⟨h1, by simp [aufGroesserem, h, h1]⟩

/-- Für D und D1 gilt das nicht: Z 4 nennt für D keine Mindestmasse. -/
theorem d_werte_genuegen_d1_nicht :
    kraftwagenWerte .D (kraftwagen 3999 3000 1000 240 20 80 true) = true ∧ aufGroesserem .D1 .D (kraftwagen 3999 3000 1000 240 20 80 true) = .offen := by
  decide +kernel

/-! ## Klasse F (Abs 3) und Funk (Abs 3 und 4) -/

/-- Eine praktische Prüfung für die Klasse F. -/
structure PruefungF where
  /-- Das ziehende Fahrzeug ist eine Zugmaschine (kein Motorkarren, keine Arbeitsmaschine). -/
  zugmaschine : Bool
  /-- Bauartgeschwindigkeit der Zugmaschine in km/h. -/
  geschwindigkeitKmh : Nat
  /-- Es wurde mit der Zugmaschine allein gefahren. -/
  alleinGefahren : Bool
  /-- Es wurde mit Anhänger gefahren. -/
  mitAnhaengerGefahren : Bool
  /-- Der Anhänger ist zum Verkehr zugelassen. -/
  anhaengerZugelassen : Bool
  /-- Gesamtmasse des Anhängers in kg. -/
  anhaengerMasseKg : Nat
  /-- Bremsanlage nach § 6 Abs 10 erster Satz KFG. -/
  anhaengerBremse : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 3 Satz 1: Genügen die Fahrzeuge am Tag der Prüfung? Verlangt sind beide Fahrten, allein und mit Anhänger. Mindestens 30 km/h seit 1. Oktober 2019. `offen` vor dem 1. September 2012 und für Zugmaschinen über 50 km/h,
    die nicht in die Klasse F fallen (§ 2 Abs 1 Z 15 FSG): Abs 3 verlangt die Klasse nicht ausdrücklich. -/
def fGenuegt (tag : Datum) (p : PruefungF) : Wertung :=
  if Datum.lt tag ⟨2012, 9, 1⟩ then .offen
  else if !(p.zugmaschine && p.alleinGefahren && p.mitAnhaengerGefahren && p.anhaengerZugelassen && 1000 ≤ p.anhaengerMasseKg && p.anhaengerBremse) then .nein
  else if p.geschwindigkeitKmh < 30 && !Datum.lt tag ⟨2019, 10, 1⟩ then .nein
  else if 50 < p.geschwindigkeitKmh then .offen
  else .ja

/-- Eine vollständige Prüfung mit einer Zugmaschine der angegebenen Geschwindigkeit und einem Anhänger der angegebenen Masse. -/
def pruefungF (kmh anhaengerKg : Nat) : PruefungF := ⟨true, kmh, true, true, true, anhaengerKg, true⟩

/-- § 7 Abs 3 Satz 1: 30 km/h und 1000 kg von beiden Seiten, jede Voraussetzung einzeln, und die Fassungen davor. -/
theorem f_grenzen :
    fGenuegt ⟨2026, 12, 23⟩ (pruefungF 30 1000) = .ja ∧ fGenuegt ⟨2026, 12, 23⟩ (pruefungF 29 1000) = .nein ∧ fGenuegt ⟨2026, 12, 23⟩ (pruefungF 30 999) = .nein ∧
    fGenuegt ⟨2026, 12, 23⟩ (pruefungF 50 1000) = .ja ∧ fGenuegt ⟨2026, 12, 23⟩ (pruefungF 51 1000) = .offen ∧
    fGenuegt ⟨2026, 12, 23⟩ { pruefungF 40 1000 with zugmaschine := false } = .nein ∧ fGenuegt ⟨2026, 12, 23⟩ { pruefungF 40 1000 with alleinGefahren := false } = .nein ∧
    fGenuegt ⟨2026, 12, 23⟩ { pruefungF 40 1000 with mitAnhaengerGefahren := false } = .nein ∧ fGenuegt ⟨2026, 12, 23⟩ { pruefungF 40 1000 with anhaengerZugelassen := false } = .nein ∧
    fGenuegt ⟨2026, 12, 23⟩ { pruefungF 40 1000 with anhaengerBremse := false } = .nein ∧
    fGenuegt ⟨2019, 9, 30⟩ (pruefungF 25 1000) = .ja ∧ fGenuegt ⟨2019, 10, 1⟩ (pruefungF 25 1000) = .nein ∧
    fGenuegt ⟨2012, 9, 1⟩ (pruefungF 25 1000) = .ja ∧ fGenuegt ⟨2012, 8, 31⟩ (pruefungF 25 1000) = .offen := by
  decide +kernel

/-- § 7 Abs 3 Satz 3 und Abs 4: Braucht die Prüfung eine Funkverbindung? Bei A1, A2 und A immer (Abs 4 verweist auf Abs 2 Z 1), bei F nur, wenn der Fahrprüfer nicht mitfährt; für die anderen Klassen nennt § 7 keine. -/
def funkNoetig (k : Klasse) (prueferFaehrtMit : Bool) : Bool :=
  match k with
  | .A1 | .A2 | .A => true
  | .F => !prueferFaehrtMit
  | _ => false

/-- **Satz:** Funk ist genau dann nötig, wenn es um ein Motorrad geht oder um die Klasse F und der Fahrprüfer nicht mitfährt. -/
theorem funk_noetig_gdw (k : Klasse) (mit : Bool) :
    funkNoetig k mit = true ↔ (k = .A1 ∨ k = .A2 ∨ k = .A) ∨ (k = .F ∧ mit = false) := by
  cases k <;> cases mit <;> decide

/-! ## Automatik (Abs 1) -/

/-- § 7 Abs 1 Satz 3: Hat das Fahrzeug eine automatische Kraftübertragung? Beim Motorrad fehlt der Schalthebel, sonst das Kupplungspedal. -/
def automatisch (motorrad kupplungspedal schalthebel : Bool) : Bool :=
  if motorrad then !schalthebel else !kupplungspedal

/-- § 7 Abs 1 Satz 3: Ein Kraftwagen mit Wählhebel, aber ohne Kupplungspedal ist automatisch, ein Motorrad mit Schalthebel nicht. -/
theorem automatisch_faelle :
    automatisch false false true = true ∧ automatisch false true true = false ∧ automatisch true false true = false ∧ automatisch true true false = true := by
  decide

/-- § 7 Abs 1 Satz 2: die Klassen, bei denen eine frühere Prüfung mit Schaltgetriebe die Einschränkung verhindert, am Tag der Prüfung. -/
def ausnahmeklassen (tag : Datum) : List Klasse :=
  if Datum.lt tag ⟨2020, 12, 1⟩ then [.C, .CE, .D, .DE] else [.BE, .C, .CE, .C1, .C1E, .D, .DE, .D1, .D1E]

/-- § 7 Abs 1 Satz 2: die Klassen, in denen die Prüfung mit Schaltgetriebe abgelegt sein kann; bis Ende 2015 nur B. -/
def nachweisklassen (tag : Datum) : List Klasse :=
  if Datum.lt tag ⟨2016, 1, 1⟩ then [.B] else [.B, .BE, .C, .CE, .C1, .C1E, .D, .DE, .D1, .D1E]

/-- § 7 Abs 1 Sätze 1 und 2: Ist die Lenkberechtigung auf Fahrzeuge mit automatischer Kraftübertragung einzuschränken? `geschaltet` sind die Klassen, für die diese Person die praktische Prüfung schon mit Schaltgetriebe abgelegt hat.
    `offen` für Prüfungen auf Automatik vor dem 1. Jänner 2014. -/
def aufAutomatikEingeschraenkt (tag : Datum) (k : Klasse) (automatik : Bool) (geschaltet : List Klasse) : Wertung :=
  if !automatik then .nein
  else if Datum.lt tag ⟨2014, 1, 1⟩ then .offen
  else ofBool !((ausnahmeklassen tag).contains k && geschaltet.any (nachweisklassen tag).contains)

/-- § 7 Abs 1: B mit Schaltgetriebe schützt C und C1 (C1 erst seit 1. Dezember 2020), A mit Schaltgetriebe schützt sie nicht; bis Ende 2015 zählte nur B. -/
theorem automatik_grenzen :
    aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ .B true [] = .ja ∧ aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ .B false [] = .nein ∧
    aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ .C true [.B] = .nein ∧ aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ .C true [] = .ja ∧
    aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ .C true [.A] = .ja ∧ aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ .BE true [.B] = .nein ∧
    aufAutomatikEingeschraenkt ⟨2020, 11, 30⟩ .C1 true [.B] = .ja ∧ aufAutomatikEingeschraenkt ⟨2020, 12, 1⟩ .C1 true [.B] = .nein ∧
    aufAutomatikEingeschraenkt ⟨2015, 12, 31⟩ .D true [.C] = .ja ∧ aufAutomatikEingeschraenkt ⟨2016, 1, 1⟩ .D true [.C] = .nein ∧
    aufAutomatikEingeschraenkt ⟨2014, 1, 1⟩ .CE true [.B] = .nein ∧ aufAutomatikEingeschraenkt ⟨2014, 1, 1⟩ .C true [.B] = .nein ∧
    aufAutomatikEingeschraenkt ⟨2014, 1, 1⟩ .DE true [.B] = .nein ∧ aufAutomatikEingeschraenkt ⟨2013, 12, 31⟩ .CE true [.B] = .offen ∧
    aufAutomatikEingeschraenkt ⟨2013, 12, 31⟩ .CE false [] = .nein := by
  decide +kernel

/-- **Satz:** Bei B, A1, A2, A, AM und F hilft keine frühere Prüfung: Wer sie seit 2014 auf Automatik ablegt, wird immer eingeschränkt. -/
theorem automatik_ohne_ausnahme (tag : Datum) (h : Datum.lt tag ⟨2014, 1, 1⟩ = false) (k : Klasse) (hk : k ∈ [Klasse.AM, .A1, .A2, .A, .B, .F]) (geschaltet : List Klasse) :
    aufAutomatikEingeschraenkt tag k true geschaltet = .ja := by
  have hn : (ausnahmeklassen tag).contains k = false := by
    unfold ausnahmeklassen
    split <;> (revert hk; cases k <;> decide)
  unfold aufAutomatikEingeschraenkt
  rw [h, hn]
  rfl

/-- **Satz:** In der geltenden Fassung wird in einer anderen Klasse als AM, A1, A2, A, B und F genau eingeschränkt, wer auf Automatik fährt und noch keine der zehn Klassen mit Schaltgetriebe abgelegt hat. -/
theorem automatik_mit_ausnahme (k : Klasse) (hk : k ∉ [Klasse.AM, .A1, .A2, .A, .B, .F]) (geschaltet : List Klasse) :
    aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ k true geschaltet = .ja ↔ ∀ g ∈ geschaltet, g ∈ [Klasse.AM, .A1, .A2, .A, .F] := by
  have hj : (ausnahmeklassen ⟨2026, 12, 23⟩).contains k = true := by revert hk; cases k <;> decide +kernel
  have hd : Datum.lt ⟨2026, 12, 23⟩ ⟨2014, 1, 1⟩ = false := by decide +kernel
  have hg : ∀ g : Klasse, (nachweisklassen ⟨2026, 12, 23⟩).contains g = false ↔ g ∈ [Klasse.AM, .A1, .A2, .A, .F] := by intro g; cases g <;> decide +kernel
  have hw : aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ k true geschaltet = ofBool !(geschaltet.any (nachweisklassen ⟨2026, 12, 23⟩).contains) := by
    unfold aufAutomatikEingeschraenkt
    rw [hd, hj]
    rfl
  rw [hw]
  constructor
  · intro h g hm
    rw [← hg]
    cases hc : (nachweisklassen ⟨2026, 12, 23⟩).contains g with
    | false => rfl
    | true =>
        have : geschaltet.any (nachweisklassen ⟨2026, 12, 23⟩).contains = true := List.any_eq_true.mpr ⟨g, hm, hc⟩
        rw [this] at h
        cases h
  · intro h
    have : geschaltet.any (nachweisklassen ⟨2026, 12, 23⟩).contains = false := by
      rw [List.any_eq_false]
      intro g hm
      rw [(hg g).mpr (h g hm)]
      decide
    rw [this]
    rfl

/-- § 7 Abs 1 Sätze 4 und 5: Fällt die Einschränkung weg? Mit einer praktischen Prüfung auf Schaltgetriebe; beim Aufstieg nach § 18a Abs 1 oder 2 FSG (auf A2 oder A) auch, wenn die praktische Ausbildung auf einem geschalteten Motorrad
    absolviert und bestätigt ist. -/
def einschraenkungEntfaellt (k : Klasse) (pruefungGeschaltet ausbildung18aGeschaltet : Bool) : Bool :=
  pruefungGeschaltet || ((k = .A2 || k = .A) && ausbildung18aGeschaltet)

/-- § 7 Abs 1 Sätze 4 und 5: Ausbildung statt Prüfung genügt nur beim Aufstieg auf A2 oder A, nicht bei B und nicht bei A1. -/
theorem einschraenkung_entfaellt_faelle :
    einschraenkungEntfaellt .B true false = true ∧ einschraenkungEntfaellt .B false true = false ∧ einschraenkungEntfaellt .A1 false true = false ∧
    einschraenkungEntfaellt .A2 false true = true ∧ einschraenkungEntfaellt .A false true = true ∧ einschraenkungEntfaellt .A false false = false := by
  decide

end AustrianLawLean.FSGPV.Pruefungsfahrzeug
