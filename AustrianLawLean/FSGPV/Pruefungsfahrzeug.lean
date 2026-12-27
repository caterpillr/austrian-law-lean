import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Pruefung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Prüfungsfahrzeuge der praktischen Fahrprüfung (§ 7 FSG-PV, § 12 Abs 2 FSG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 7 Fahrprüfungsverordnung (FSG-PV, BGBl. II Nr. 321/1997): `NOR40226745`, in Kraft seit 1. Dezember 2020. § 12 FSG: `NOR40277338`.

§ 7 Abs 1 FSG-PV (Sätze 1 bis 6): „Legt der Bewerber um eine Lenkberechtigung die praktische Fahrprüfung auf einem Kraftfahrzeug mit automatischer Kraftübertragung ab, so ist die Lenkberechtigung auf das
Lenken solcher Fahrzeuge einzuschränken. Dies gilt nicht für Bewerber um eine Lenkberechtigung für die Klassen BE, C, CE, C1, C1E, D, DE, D1 oder D1E, sofern von dieser Person die praktische Fahrprüfung für
zumindest eine der Klassen B, BE, C, CE, C1, C1E, D, DE, D1 oder D1E auf einem Kraftfahrzeug mit einem mechanisch schaltbarem Getriebe abgelegt wurde. Unter einem Kraftfahrzeug mit automatischer Kraftübertragung
ist ein Kraftfahrzeug zu verstehen, das kein Kupplungspedal (bzw. keinen Schalthebel bei Fahrzeugen der Klasse A(A1, A2)) besitzt. Für den Wegfall dieser Einschränkung ist die Ablegung einer praktischen
Fahrprüfung auf einem Kraftfahrzeug mit mechanisch schaltbarem Getriebe erforderlich. Im Fall der Ausdehnung der Klasse A1 oder A2 auf eine höherwertige Klasse gemäß § 18a Abs. 1 oder 2 FSG entfällt die
Einschränkung auf Kraftfahrzeuge mit automatischer Kraftübertragung auch dann, wenn die in § 18a Abs. 1 und 2 FSG genannte praktische Ausbildung auf einem Motorrad mit mechanisch schaltbarem Getriebe absolviert
wurde. Die Absolvierung dieser Ausbildung auf einem Motorrad mit mechanisch schaltbarem Getriebe ist von der Fahrschule oder von dem zur Ausbildung befugten Verein zu bestätigen.“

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
* **Automatik:** Ab 19. Jänner 2013 galt die Ausnahme „für die Klassen C und D“ (`NOR40140908`), ab 1. Jänner 2014 „für die Klassen C(CE) und D(DE)“, jeweils wenn die Prüfung für B mit Schaltgetriebe abgelegt war. Ab
  1. Jänner 2016 genügte auch eine der anderen Klassen, ab 1. Dezember 2020 gilt sie auch für BE, C1, C1E, D1 und D1E. Ob „C und D“ 2013 schon CE und DE einschloss, sagt der Text nicht: `offen`.
* **D1 auf einem Fahrzeug der Klasse D:** erst seit 1. Oktober 2015 (`NOR40172240`). Davor nannte § 12 Abs 2 FSG nur C1 auf einem Fahrzeug der Klasse C (`NOR40147655`); die Prüfung für D1 war auf einem Fahrzeug dieser Klasse
  abzulegen.

Die Tage des Inkrafttretens stehen in § 18 Abs 11 und 13 bis 16 FSG-PV (`NOR40226746`), für § 12 Abs 2 FSG in § 43 Abs 23 FSG.

Für Tage vor diesen Fassungen ist das Ergebnis `offen`.

## Übergangsbestimmung bis 1. Oktober 2013

§ 17 Abs 3 FSG-PV (`NOR40140904`, aufgehoben mit 1. Oktober 2019): „Prüfungsfahrzeuge für die Klassen BE, C(C1), D, CE(C1E) und DE, die nicht den Anforderungen des § 7 Abs. 2 Z 2.1. bis 4.1. in der Fassung
BGBl. II Nr. 115/2004 entsprechen, dürfen bis zum 1. Oktober 2013 verwendet werden, sofern sie der bisherigen Rechtslage entsprechen.“

* **Welche Werte sie ersetzt:** Für C, C1 und D nennen die Fassungen BGBl. II Nr. 115/2004 (`NOR40050724`) und die ab 19. Jänner 2013 dieselben Werte. Wer die einen verfehlt, verfehlt auch die anderen; die Ausnahme hilft also gegen beide.
* **Bisherige Rechtslage** ist § 7 Abs 1 in der Fassung davor (`NOR40010443`): C mit 10 000 kg, 7 m, 2,4 m Breite, 3,5 m Radstand, mehrstufigem Gruppengetriebe, zwei Plätzen und 80 km/h; C1 mit 4 000 kg, 5 m, 2,3 m Breite und
  80 km/h; D mit 9 m und 80 km/h. Die dort genannte „zulässige Gesamtmasse“ ist im Modell dieselbe Zahl wie die höchste zulässige Gesamtmasse.
* **Letzter Tag (Lesart):** „bis zum 1. Oktober 2013“ schließt den 1. Oktober ein. Gegenlesart: Der 30. September war der letzte Tag. Gewählt ist der Wortsinn, eine Entscheidung dazu ist nicht gefunden.
* **D1** nennt § 17 Abs 3 nicht, das Modell wendet ihn dort nicht an.

## Elektromotorräder

Ein Elektromotor hat keinen Hubraum. Die Verordnung sagt nicht ausdrücklich, welche der anderen Werte neben dem Verhältnis von Leistung und Eigengewicht gelten. Anhang II Nr. 5.2 der Richtlinie 2006/126/EG in der Fassung
der Richtlinie 2012/36/EU ordnet es: Leistung (A2 mindestens 20 kW, A mindestens 50 kW), Masse (A) und Geschwindigkeit (A1 mindestens 90 km/h) gelten für alle Motorräder, der Hubraum nur für solche mit
Verbrennungsmotor, das Verhältnis nur für solche mit Elektromotor.

* **Lesart des Modells:** Das Verhältnis ersetzt in § 7 Abs 2 Z 1 nur den Hubraum. Dafür spricht die Richtlinie, die die Verordnung umsetzt.
* **Gegenlesart:** „im Fall von Fahrzeugen mit Elektromotor“ gilt allein das Verhältnis, die übrigen Zahlen der Ziffer entfallen (`elektroGegenlesart`). Dafür spricht, dass der Halbsatz die Elektromotorräder für sich nennt.
  Dagegen spricht, dass die Verordnung damit weniger verlangte als die Richtlinie, deren Werte Mindestwerte sind.
* **Unterschied** (`elektro_lesarten_unterschied`): 45 kW bei 178 kg genügen für A nur nach der Gegenlesart.

## Rechtsprechung

Zur Auslegung des § 7 FSG-PV ist nichts gefunden. Abgefragt am 23. Dezember 2026 in den Entscheidungstexten von VwGH, VfGH und Landesverwaltungsgerichten: ‚Fahrprüfung UND Prüfungsfahrzeug‘, ‚Fahrprüfung UND
Automatikgetriebe‘, ‚Fahrprüfung UND Kraftübertragung‘, ‚Fahrprüfungsverordnung UND Motorrad‘, bei VwGH und Landesverwaltungsgerichten auch ‚Fahrprüfungsverordnung UND Prüfungsfahrzeug‘ und ‚FSG-PV UND
Prüfungsfahrzeug‘, bei den Landesverwaltungsgerichten dazu ‚Fahrprüfungsverordnung UND Funk‘. Die Treffer sind nach Stichworten durchsucht, nicht ganz gelesen. Zwei geben § 7 wieder, ohne ihn auszulegen: LVwG
Niederösterreich LVwG-AV-1420/001-2021 (17. November 2021) und LVwG Kärnten KLVwG-665/2/2020 (8. Juni 2020). In Kärnten rügte der Beschwerdeführer, dass der Fahrlehrer und nicht der Fahrprüfer die Strecke über Funk
ansagte; ausdrücklich entscheidet das Gericht diese Frage nicht.

## Befunde

* **Für A1, A2, A und F gilt keine beliebige Klasse** (`motorrad_grenzen`, `f_grenzen`): § 12 Abs 2 FSG nimmt diese Klassen nur von seinem ersten Satz aus; was das Fahrzeug können muss, sagt § 7 FSG-PV.
* **Das Motorrad für A taugt nicht für A2 und umgekehrt** (`a2_und_a_getrennt`): seit 2014 liegen 35 kW (Höchstwert der Klasse A2) und die Mindestleistung für A auseinander. 2013 konnte dasselbe Motorrad beide Prüfungen tragen
  (`a2_und_a_2013`).
* **Elektromotorräder haben ein Höchstgewicht** (`elektro_hoechstgewicht`): Höchstleistung der Klasse und Mindestverhältnis zusammen lassen für A1 höchstens 137 kg und für A2 höchstens 233 kg zu.
* **Die Änderung 2020 hat für A2 nur erweitert** (`a2_seit_2020_nur_erweitert`), die Änderung 2019 für A bei Verbrennungsmotoren nur verengt
  (`a_seit_2019_nur_verengt`, `a_seit_2019_enger`).
* **Prüfung für C1 auf einem Fahrzeug der Klasse C** (`aufGroesserem`): Ob dann die Werte für C oder die für C1 gelten, sagt die Verordnung nicht. Erfüllt das Fahrzeug nur die einen, ist das Ergebnis `offen`. Für C1 genügt es, die Werte
  für C zu erfüllen (`c_werte_genuegen_c1`), für D1 nicht ganz: D nennt keine Mindestmasse.
* **Die Klassenfrage beantworten § 12 Abs 2 FSG und dieses Modul gleich** (`falsche_klasse_nie`): Fällt der Kraftwagen in keine nach `FSG.Pruefung.pruefungsfahrzeugKlasse` zulässige Klasse, genügt er auch hier nicht. Für A1, A2, A und
  F gilt nur § 7 FSG-PV.
* **Ältere Lkw und Busse waren bis 1. Oktober 2013 zulässig** (`fsgpv_uebergang_grenztage`): § 17 Abs 3 ließ Fahrzeuge für C, C1 und D nach den Werten vor 2004 noch zu.
* **Nur wer Automatik gefahren ist, wird eingeschränkt, und bei B, A1, A2, A und F immer** (`automatik_ohne_ausnahme`). Mit Schaltgetriebe in B bleibt die Prüfung für C auf Automatik ohne Folge (`automatik_grenzen`).

## Nicht modelliert

* § 7 Abs 2 Z 2.1, 3.1, 3.3, 4.1, 4.3 (Fahrzeuge mit Anhänger: BE, CE, C1E, DE, D1E) und § 17 Abs 3, soweit er diese Klassen nennt.
* § 12 Abs 1 FSG (Beistellung, Zustimmung des Zulassungsbesitzers, Ausgleichkraftfahrzeug), Abs 2 Z 1 und 2 (Schulfahrzeug nach § 112 Abs 3 KFG, Übungs- und Ausbildungsfahrten): `kraftwagenGenuegt` prüft nur die Werte des § 7; diese Stellen stehen in `FSG/Fahrpruefung10`.
* Ob das Kontrollgerät der Verordnung (EWG) Nr. 3821/85 entspricht, ob der Frachtraum die Sicht nach hinten verdeckt und ob die Bremsanlage § 6 Abs 10 erster Satz KFG entspricht, sind Eingaben.
* Ob ein Motorrad mit Verbrennungs- und Elektromotor unter die Elektroregel fällt; die Eingabe `elektro` entscheidet es.
* Ob eine Prüfung mit Schaltgetriebe in einer Klasse die Einschränkung einer anderen Klasse beseitigt (Abs 1 Satz 4 nennt keine Klasse): `einschraenkungEntfaellt` gibt dort `offen`.
* Einschränkungen auf Automatik aus dem ärztlichen Gutachten.
* Bei § 17 Abs 3: weitere Anforderungen der Rechtslage vor 2004 außerhalb des § 7.
* Folgen einer Prüfung auf einem unzulässigen Fahrzeug.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 FSG-PV, § 12 Abs 2 FSG (Prüfungsfahrzeuge für A1, A2, A, B, C1, C, D1, D und F, Automatik, Funk; Fassungen seit 2013), § 17 Abs 3 FSG-PV, Richtlinie 2012/36/EU | `motorrad_grenzen`, `elektro_grenzen`, `a2_und_a_getrennt`, `elektro_hoechstgewicht`, `f_grenzen`, `kraftwagen_grenzen`, `fsgpv_uebergang_grenztage`, `automatik_grenzen`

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

/-- Ausgewiesen (Tabelle der Definition): die Werte aller Fassungen seit 2013. Eine Mindestgeschwindigkeit nennt § 7 Abs 2 Z 1 nur für A1, eine Mindestleistung nur für A2 und A, ein Eigengewicht nur für A seit 2019. -/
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

/-- Prüfung eines Motorrads an gegebenen Werten: erst die allgemeinen Werte, dann bei Verbrennungsmotor der Hubraum, bei Elektromotor das Verhältnis. -/
def motorradGenuegtMit (k : Motorradklasse) (tag : Datum) (w : Motorradwerte) (m : Motorrad) : Wertung :=
  if !allgemeineWerte k tag w m then .nein
  else if m.elektro then
    match w.elektroWattJeKg with
    | none => .offen
    | some v => ofBool (v * m.fahrzeug.eigengewichtKg ≤ m.fahrzeug.leistungWatt)
  else ofBool (w.hubraumCcm ≤ m.fahrzeug.hubraumCcm)

/-- § 7 Abs 2 Z 1: Genügt das Motorrad am Tag der Prüfung den Mindesterfordernissen? Bei Verbrennungsmotor zählt der Hubraum, bei Elektromotor stattdessen das Verhältnis von Leistung und Eigengewicht (ohne Division geprüft).
    Dass die übrigen Werte auch bei Elektromotor gelten, ist eine Lesart (Kopf, Abschnitt Elektromotorräder); die andere steht bei `elektroGegenlesart`.
    `offen` vor dem 19. Jänner 2013 und für Elektromotorräder, solange die Fassung keine Regel für sie hatte. -/
def motorradGenuegt (k : Motorradklasse) (tag : Datum) (m : Motorrad) : Wertung :=
  match motorradwerte k tag with
  | none => .offen
  | some w => motorradGenuegtMit k tag w m

/-- Gegenlesart für Elektromotorräder in der Fassung am Tag `tag`: Neben Klasse, einspurig und ohne Beiwagen zählt nur das Verhältnis, nicht Leistung, Eigengewicht und Geschwindigkeit. `offen`, solange die Fassung keine Regel für sie hatte. -/
def elektroGegenlesart (k : Motorradklasse) (tag : Datum) (m : Motorrad) : Wertung :=
  match motorradwerte k tag with
  | none => .offen
  | some w => motorradGenuegtMit k tag { w with leistungWatt := 0, geschwindigkeitKmh := 0, gewichtUeberKg := none } m

/-- Ein einspuriges Motorrad ohne Beiwagen mit Verbrennungsmotor: Hubraum (ccm), Leistung (Watt), Eigengewicht (kg), Bauartgeschwindigkeit (km/h). -/
def benziner (ccm watt kg kmh : Nat) : Motorrad :=
  { fahrzeug := { Fahrzeug.leer .motorrad with hubraumCcm := ccm, leistungWatt := watt, eigengewichtKg := kg, bauartgeschwindigkeitKmh := kmh },
    einspurig := true, beiwagen := false, elektro := false }

/-- Ein einspuriges Elektromotorrad ohne Beiwagen: Leistung (Watt), Eigengewicht (kg), Bauartgeschwindigkeit (km/h). -/
def elektromotorrad (watt kg kmh : Nat) : Motorrad :=
  { benziner 0 watt kg kmh with elektro := true }

/-- Ausgewiesen (Hilfskonstruktor): Ein mit `elektromotorrad` gebildetes Beispiel hat keinen Hubraum. -/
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

/-- Die Höchstwerte der Klassen A1 und A2 begrenzen auch das Prüfungsmotorrad, von beiden Seiten: A1 125 ccm, 11 kW und 0,1 kW/kg, A2 35 kW und 0,2 kW/kg. -/
theorem motorrad_hoechstwerte :
    motorradGenuegt .A1 ⟨2026, 12, 23⟩ (benziner 125 11000 120 90) = .ja ∧ motorradGenuegt .A1 ⟨2026, 12, 23⟩ (benziner 125 11001 120 90) = .nein ∧
    motorradGenuegt .A1 ⟨2026, 12, 23⟩ (benziner 125 11000 110 90) = .ja ∧ motorradGenuegt .A1 ⟨2026, 12, 23⟩ (benziner 125 11000 109 90) = .nein ∧
    motorradGenuegt .A2 ⟨2026, 12, 23⟩ (benziner 650 35000 175 170) = .ja ∧ motorradGenuegt .A2 ⟨2026, 12, 23⟩ (benziner 650 35000 174 170) = .nein := by
  decide +kernel

/-- Die beiden Lesarten der Elektroregel weichen ab: 45 kW bei 178 kg (0,253 kW/kg) genügen für A nur, wenn das Verhältnis alle anderen Werte ersetzt; 90 km/h bei A1 und 20 kW bei A2 ebenso. Fehlt das Verhältnis, genügt das Motorrad
    nach keiner; vor der Elektroregel sind beide `offen`. -/
theorem elektro_lesarten_unterschied :
    motorradGenuegt .A ⟨2026, 12, 23⟩ (elektromotorrad 45000 178 180) = .nein ∧ elektroGegenlesart .A ⟨2026, 12, 23⟩ (elektromotorrad 45000 178 180) = .ja ∧
    motorradGenuegt .A ⟨2026, 12, 23⟩ (elektromotorrad 50000 170 180) = .nein ∧ elektroGegenlesart .A ⟨2026, 12, 23⟩ (elektromotorrad 50000 170 180) = .ja ∧
    motorradGenuegt .A1 ⟨2026, 12, 23⟩ (elektromotorrad 8000 100 80) = .nein ∧ elektroGegenlesart .A1 ⟨2026, 12, 23⟩ (elektromotorrad 8000 100 80) = .ja ∧
    motorradGenuegt .A2 ⟨2026, 12, 23⟩ (elektromotorrad 18000 120 130) = .nein ∧ elektroGegenlesart .A2 ⟨2026, 12, 23⟩ (elektromotorrad 18000 120 130) = .ja ∧
    elektroGegenlesart .A ⟨2026, 12, 23⟩ (elektromotorrad 45000 181 180) = .nein ∧ elektroGegenlesart .A ⟨2018, 12, 31⟩ (elektromotorrad 45000 178 180) = .offen ∧
    elektroGegenlesart .A ⟨2013, 1, 18⟩ (elektromotorrad 45000 178 180) = .offen ∧ elektroGegenlesart .A ⟨2026, 12, 23⟩ (elektromotorrad 45000 178 0) = .ja := by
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
  unfold motorradGenuegt motorradGenuegtMit at h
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
      | false => simp [motorradGenuegt, motorradGenuegtMit, w1, ha] at h
      | true =>
          simp [allgemeineWerte, inVerlangterKlasse, a1Motorrad] at ha
          omega
    · simp [motorradGenuegt, motorradGenuegtMit, w1, he, hv, ofBool] at h
  · by_cases hv : 150 * m.fahrzeug.eigengewichtKg ≤ m.fahrzeug.leistungWatt
    · cases ha : allgemeineWerte .A2 ⟨2026, 12, 23⟩ ⟨245, 20000, 0, none, some 150⟩ m with
      | false => simp [motorradGenuegt, motorradGenuegtMit, w2, ha] at h
      | true =>
          simp [allgemeineWerte, inVerlangterKlasse, hl, inA2] at ha
          omega
    · simp [motorradGenuegt, motorradGenuegtMit, w2, he, hv, ofBool] at h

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
  unfold motorradGenuegt motorradGenuegtMit at h ⊢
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

/-- **Satz:** Die Änderung vom 1. Jänner 2019 hat die Prüfung für A bei Verbrennungsmotoren nur verengt: Was seither genügt, genügte auch am 31. Dezember 2018. Für Elektromotorräder gab es davor keine Regel (`motorrad_fassungen`). -/
theorem a_seit_2019_nur_verengt (m : Motorrad) (he : m.elektro = false) (h : motorradGenuegt .A ⟨2019, 1, 1⟩ m = .ja) :
    motorradGenuegt .A ⟨2018, 12, 31⟩ m = .ja := by
  have w1 : motorradwerte .A ⟨2018, 12, 31⟩ = some ⟨595, 40000, 0, none, none⟩ := by decide +kernel
  have w2 : motorradwerte .A ⟨2019, 1, 1⟩ = some ⟨595, 50000, 0, some 175, some 250⟩ := by decide +kernel
  unfold motorradGenuegt motorradGenuegtMit at h ⊢
  rw [w2] at h
  rw [w1]
  dsimp only at h ⊢
  cases ha : allgemeineWerte .A ⟨2019, 1, 1⟩ ⟨595, 50000, 0, some 175, some 250⟩ m with
  | false => simp [ha] at h
  | true =>
      have hb : allgemeineWerte .A ⟨2018, 12, 31⟩ ⟨595, 40000, 0, none, none⟩ m = true := by
        simp [allgemeineWerte, inVerlangterKlasse] at ha ⊢
        obtain ⟨⟨⟨⟨a, b⟩, c⟩, d⟩, _⟩ := ha
        exact ⟨⟨⟨a, b⟩, c⟩, by omega⟩
      simpa [ha, hb, he] using h

/-- Verengt hat sie wirklich, zum Beispiel: Ein Motorrad mit 45 kW genügte am 31. Dezember 2018 und am Tag danach nicht mehr. -/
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
  /-- Mehrstufiges Gruppengetriebe (Klasse C bis Ende 2013); `offen`: nicht angegeben. -/
  gruppengetriebe : Wertung := .offen
  /-- Mindestens acht Vorwärtsgänge (Klasse C bis Ende 2013); `offen`: nicht angegeben. -/
  achtVorwaertsgaenge : Wertung := .offen
  /-- Radstand mindestens 3,5 m (Klasse C nach der Rechtslage vor 2004); `offen`: nicht angegeben. -/
  radstand350 : Wertung := .offen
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

/-- Die Werte des § 7 Abs 2 am Tag der Prüfung (ab 19. Jänner 2013). Nur bei C haben sie sich geändert: bis Ende 2013 mehrstufiges Gruppengetriebe mit mindestens acht Vorwärtsgängen statt der manuellen Gangwahl. -/
def kraftwagenWerteAm (tag : Datum) (k : Kraftwagenklasse) (w : Pruefkraftwagen) : Wertung :=
  if k = .C && Datum.lt tag ⟨2014, 1, 1⟩ then
    Wertung.und (ofBool (kraftwagenWerte .C { w with manuelleGangwahl := true })) (Wertung.und w.gruppengetriebe w.achtVorwaertsgaenge)
  else ofBool (kraftwagenWerte k w)

/-- Die Werte der Rechtslage vor BGBl. II Nr. 115/2004 (`NOR40010443`) für die Klassen, die § 17 Abs 3 ohne Anhänger nennt: C, C1 und D. Für B und D1 `nein`: § 17 Abs 3 erfasst sie nicht. -/
def bisherigeWerte (k : Kraftwagenklasse) (w : Pruefkraftwagen) : Wertung :=
  match k with
  | .C =>
      Wertung.und (ofBool (10000 ≤ w.fahrzeug.gesamtmasseKg && 700 ≤ w.fahrzeug.gesamtlaengeCm && 240 ≤ w.breiteCm && 2 ≤ w.fahrzeug.plaetze && 80 ≤ w.fahrzeug.bauartgeschwindigkeitKmh))
        (Wertung.und w.radstand350 w.gruppengetriebe)
  | .C1 => ofBool (4000 ≤ w.fahrzeug.gesamtmasseKg && 500 ≤ w.fahrzeug.gesamtlaengeCm && 230 ≤ w.breiteCm && 80 ≤ w.fahrzeug.bauartgeschwindigkeitKmh)
  | .D => ofBool (900 ≤ w.fahrzeug.gesamtlaengeCm && 80 ≤ w.fahrzeug.bauartgeschwindigkeitKmh)
  | .B | .D1 => .nein

/-- § 17 Abs 3: Gilt die Übergangsbestimmung am Tag der Prüfung noch? „bis zum 1. Oktober 2013“ einschließlich dieses Tages (Lesart, siehe Kopf). -/
def uebergang17 (tag : Datum) : Bool := !Datum.lt ⟨2013, 10, 1⟩ tag

/-- § 7 Abs 2 mit § 17 Abs 3: Genügt das Fahrzeug bei der Prüfung für `pruefung` den Werten der Klasse `ziffer`? In der Übergangszeit reichen für die Prüfungen C, C1 und D auch die bisherigen Werte. -/
def werteErfuellt (tag : Datum) (pruefung ziffer : Kraftwagenklasse) (w : Pruefkraftwagen) : Wertung :=
  if uebergang17 tag && (pruefung = .C || pruefung = .C1 || pruefung = .D) then Wertung.oder (kraftwagenWerteAm tag ziffer w) (bisherigeWerte ziffer w)
  else kraftwagenWerteAm tag ziffer w

/-- § 12 Abs 2 letzter Satz FSG: Die Prüfung für `k` auf einem Fahrzeug der größeren Klasse `g`. Offen, ob die Werte für `g` oder die für `k` gelten: `ja`, wenn beide erfüllt sind, `nein`, wenn keine. -/
def aufGroesserem (tag : Datum) (k g : Kraftwagenklasse) (w : Pruefkraftwagen) : Wertung :=
  if werteErfuellt tag k g w = werteErfuellt tag k k w then werteErfuellt tag k k w else .offen

/-- § 7 Abs 2 FSG-PV mit § 17 Abs 3 FSG-PV und § 12 Abs 2 FSG: Genügt der Kraftwagen am Tag der Prüfung nach Klasse und Werten? `offen` vor dem 19. Jänner 2013. Die Anforderungen an Schulfahrzeuge (§ 12 Abs 2 Z 1 und 2 FSG) sind nicht
    geprüft. -/
def kraftwagenGenuegt (k : Kraftwagenklasse) (tag : Datum) (w : Pruefkraftwagen) : Wertung :=
  if Datum.lt tag ⟨2013, 1, 19⟩ then .offen
  else if inKlasse k.klasse w.fahrzeug then werteErfuellt tag k k w
  else if k = .C1 && inC w.fahrzeug then aufGroesserem tag .C1 .C w
  else if k = .D1 && inD w.fahrzeug && !Datum.lt tag ⟨2015, 10, 1⟩ then aufGroesserem tag .D1 .D w
  else .nein

/-- Ein Kraftwagen mit voller Ausstattung: höchste zulässige und tatsächliche Gesamtmasse (kg), Länge und Breite (cm), Plätze außer dem Lenkerplatz, Bauartgeschwindigkeit (km/h), zur Personenbeförderung gebaut. -/
def kraftwagen (hzg masse laenge breite plaetze kmh : Nat) (personen : Bool) : Pruefkraftwagen :=
  { fahrzeug := { Fahrzeug.leer .kraftwagen with gesamtmasseKg := hzg, gesamtlaengeCm := laenge, plaetze := plaetze, bauartgeschwindigkeitKmh := kmh, fuerPersonenbefoerderung := personen },
    vierraedrig := true, tuerBeimPruefer := true, istMasseKg := masse, breiteCm := breite, manuelleGangwahl := true, antiblockiersystem := true, kontrollgeraet := true,
    frachtraumGeschlossen := true }

/-- Beispiel: ein Lkw, der 2013 alle Werte für C erfüllte, mit Gruppengetriebe und acht Vorwärtsgängen. -/
def beispielLkw2013 : Pruefkraftwagen := { kraftwagen 12000 10000 800 240 2 80 false with gruppengetriebe := .ja, achtVorwaertsgaenge := .ja }

/-- Beispiel: ein Lkw der Klasse C genau an den Werten der Rechtslage vor 2004, ohne Antiblockiersystem, Kontrollgerät und geschlossenen Frachtraum. -/
def beispielAlterLkwC : Pruefkraftwagen :=
  { kraftwagen 10000 7000 700 240 2 80 false with
      manuelleGangwahl := false, antiblockiersystem := false, kontrollgeraet := false, frachtraumGeschlossen := false, gruppengetriebe := .ja, achtVorwaertsgaenge := .nein, radstand350 := .ja }

/-- Beispiel: ein Lkw der Klasse C1 genau an den Werten der Rechtslage vor 2004, ohne Antiblockiersystem, Kontrollgerät und geschlossenen Frachtraum. -/
def beispielAlterLkwC1 : Pruefkraftwagen :=
  { kraftwagen 4000 3000 500 230 2 80 false with antiblockiersystem := false, kontrollgeraet := false, frachtraumGeschlossen := false }

/-- Beispiel: ein Bus der Klasse D genau an den Werten der Rechtslage vor 2004, 9 m lang, ohne Antiblockiersystem und Kontrollgerät. -/
def beispielAlterBus : Pruefkraftwagen := { kraftwagen 14000 9000 900 240 30 80 true with antiblockiersystem := false, kontrollgeraet := false }

/-- Klasse B: 100 km/h, Türe beim Fahrprüfer, vier Räder; auf einem Lkw nie, vor dem 19. Jänner 2013 `offen`. -/
theorem kraftwagen_grenzen_b :
    kraftwagenGenuegt .B ⟨2026, 12, 23⟩ (kraftwagen 1900 1400 430 180 4 100 true) = .ja ∧ kraftwagenGenuegt .B ⟨2026, 12, 23⟩ (kraftwagen 1900 1400 430 180 4 99 true) = .nein ∧
    kraftwagenGenuegt .B ⟨2026, 12, 23⟩ { kraftwagen 1900 1400 430 180 4 100 true with tuerBeimPruefer := false } = .nein ∧
    kraftwagenGenuegt .B ⟨2026, 12, 23⟩ { kraftwagen 1900 1400 430 180 4 100 true with vierraedrig := false } = .nein ∧
    kraftwagenGenuegt .B ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 240 2 100 false) = .nein ∧
    kraftwagenGenuegt .B ⟨2013, 1, 18⟩ (kraftwagen 1900 1400 430 180 4 100 true) = .offen ∧ kraftwagenGenuegt .B ⟨2013, 1, 19⟩ (kraftwagen 1900 1400 430 180 4 100 true) = .ja := by
  decide +kernel

/-- Klasse C: jeder Mindestwert von beiden Seiten und jedes Stück Ausstattung. -/
theorem kraftwagen_grenzen :
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 240 2 80 false) = .ja ∧ kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 11999 10000 800 240 2 80 false) = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 9999 800 240 2 80 false) = .nein ∧ kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 799 240 2 80 false) = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 239 2 80 false) = .nein ∧ kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 240 1 80 false) = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ (kraftwagen 12000 10000 800 240 2 79 false) = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ { kraftwagen 12000 10000 800 240 2 80 false with manuelleGangwahl := false } = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ { kraftwagen 12000 10000 800 240 2 80 false with antiblockiersystem := false } = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ { kraftwagen 12000 10000 800 240 2 80 false with kontrollgeraet := false } = .nein ∧
    kraftwagenGenuegt .C ⟨2026, 12, 23⟩ { kraftwagen 12000 10000 800 240 2 80 false with frachtraumGeschlossen := false } = .nein := by
  decide +kernel

/-- Klasse C bis Ende 2013: Statt der manuellen Gangwahl zählten Gruppengetriebe und acht Vorwärtsgänge. Fehlt eines, `nein`; sind sie nicht angegeben, `offen`, außer es steht schon aus einem anderen Grund fest, dass das Fahrzeug nicht
    genügt (Pkw, zu kurzer Lkw). Seit 1. Jänner 2014 zählt nur die Gangwahl. -/
theorem kraftwagen_c_2013 :
    kraftwagenGenuegt .C ⟨2013, 12, 31⟩ { beispielLkw2013 with manuelleGangwahl := false } = .ja ∧ kraftwagenGenuegt .C ⟨2014, 1, 1⟩ { beispielLkw2013 with manuelleGangwahl := false } = .nein ∧
    kraftwagenGenuegt .C ⟨2013, 12, 31⟩ { beispielLkw2013 with gruppengetriebe := .nein } = .nein ∧ kraftwagenGenuegt .C ⟨2013, 12, 31⟩ { beispielLkw2013 with achtVorwaertsgaenge := .nein } = .nein ∧
    kraftwagenGenuegt .C ⟨2014, 1, 1⟩ { beispielLkw2013 with gruppengetriebe := .nein, achtVorwaertsgaenge := .nein } = .ja ∧
    kraftwagenGenuegt .C ⟨2013, 12, 31⟩ (kraftwagen 12000 10000 800 240 2 80 false) = .offen ∧ kraftwagenGenuegt .C ⟨2013, 12, 31⟩ (kraftwagen 12000 10000 799 240 2 80 false) = .nein ∧
    kraftwagenGenuegt .C ⟨2013, 6, 1⟩ (kraftwagen 1900 1400 430 180 4 100 true) = .nein ∧ kraftwagenGenuegt .C ⟨2013, 1, 18⟩ (kraftwagen 1900 1400 430 180 4 100 true) = .offen ∧
    kraftwagenGenuegt .C ⟨2013, 1, 19⟩ (kraftwagen 1900 1400 430 180 4 100 true) = .nein := by
  decide +kernel

/-- **§ 17 Abs 3, die Grenztage:** Fahrzeuge, die nur den Werten vor 2004 genügen, waren am 30. September und am 1. Oktober 2013 noch zulässig, am 2. Oktober nicht mehr: ein Lkw für C mit 10 000 kg und 7 m, einer für C1 ohne
    Antiblockiersystem, Kontrollgerät und geschlossenen Frachtraum, ein Bus für D mit 9 m. Für B und D1 half § 17 Abs 3 nie. -/
theorem fsgpv_uebergang_grenztage :
    kraftwagenGenuegt .C ⟨2013, 9, 30⟩ beispielAlterLkwC = .ja ∧ kraftwagenGenuegt .C ⟨2013, 10, 1⟩ beispielAlterLkwC = .ja ∧ kraftwagenGenuegt .C ⟨2013, 10, 2⟩ beispielAlterLkwC = .nein ∧
    kraftwagenGenuegt .C1 ⟨2013, 9, 30⟩ beispielAlterLkwC1 = .ja ∧ kraftwagenGenuegt .C1 ⟨2013, 10, 1⟩ beispielAlterLkwC1 = .ja ∧ kraftwagenGenuegt .C1 ⟨2013, 10, 2⟩ beispielAlterLkwC1 = .nein ∧
    kraftwagenGenuegt .D ⟨2013, 9, 30⟩ beispielAlterBus = .ja ∧ kraftwagenGenuegt .D ⟨2013, 10, 1⟩ beispielAlterBus = .ja ∧ kraftwagenGenuegt .D ⟨2013, 10, 2⟩ beispielAlterBus = .nein ∧
    kraftwagenGenuegt .D1 ⟨2013, 9, 30⟩ { kraftwagen 4000 3000 500 200 16 80 true with antiblockiersystem := false } = .nein ∧
    kraftwagenGenuegt .D1 ⟨2013, 9, 30⟩ { kraftwagen 14000 9000 1000 240 30 80 true with antiblockiersystem := false } = .nein ∧
    kraftwagenGenuegt .B ⟨2013, 9, 30⟩ { kraftwagen 1900 1400 430 180 4 100 true with tuerBeimPruefer := false } = .nein ∧
    kraftwagenGenuegt .C1 ⟨2013, 9, 30⟩ beispielAlterLkwC = .ja ∧ kraftwagenGenuegt .C1 ⟨2013, 10, 2⟩ beispielAlterLkwC = .nein := by
  decide +kernel

/-- Die Werte der Rechtslage vor 2004, jede Grenze von beiden Seiten. Sind Radstand oder Getriebe nicht angegeben, bleibt C `offen`. -/
theorem bisherige_werte_grenzen :
    bisherigeWerte .C beispielAlterLkwC = .ja ∧ bisherigeWerte .C { beispielAlterLkwC with fahrzeug.gesamtmasseKg := 9999 } = .nein ∧ bisherigeWerte .C { beispielAlterLkwC with fahrzeug.gesamtlaengeCm := 699 } = .nein ∧
    bisherigeWerte .C { beispielAlterLkwC with breiteCm := 239 } = .nein ∧ bisherigeWerte .C { beispielAlterLkwC with fahrzeug.plaetze := 1 } = .nein ∧
    bisherigeWerte .C { beispielAlterLkwC with fahrzeug.bauartgeschwindigkeitKmh := 79 } = .nein ∧ bisherigeWerte .C { beispielAlterLkwC with radstand350 := .nein } = .nein ∧
    bisherigeWerte .C { beispielAlterLkwC with gruppengetriebe := .nein } = .nein ∧ bisherigeWerte .C { beispielAlterLkwC with radstand350 := .offen } = .offen ∧
    bisherigeWerte .C { beispielAlterLkwC with gruppengetriebe := .offen } = .offen ∧
    bisherigeWerte .C1 beispielAlterLkwC1 = .ja ∧ bisherigeWerte .C1 { beispielAlterLkwC1 with fahrzeug.gesamtmasseKg := 3999 } = .nein ∧ bisherigeWerte .C1 { beispielAlterLkwC1 with fahrzeug.gesamtlaengeCm := 499 } = .nein ∧
    bisherigeWerte .C1 { beispielAlterLkwC1 with breiteCm := 229 } = .nein ∧ bisherigeWerte .C1 { beispielAlterLkwC1 with fahrzeug.bauartgeschwindigkeitKmh := 79 } = .nein ∧
    bisherigeWerte .D beispielAlterBus = .ja ∧ bisherigeWerte .D { beispielAlterBus with fahrzeug.gesamtlaengeCm := 899 } = .nein ∧ bisherigeWerte .D { beispielAlterBus with fahrzeug.bauartgeschwindigkeitKmh := 79 } = .nein ∧
    bisherigeWerte .B beispielAlterBus = .nein ∧ bisherigeWerte .D1 beispielAlterBus = .nein := by
  decide +kernel

/-- § 12 Abs 2 letzter Satz FSG: Die Prüfung für D1 auf einem Bus der Klasse D ist erst seit 1. Oktober 2015 zulässig, die für C1 auf einem Lkw der Klasse C schon 2013; dort zählten noch acht Vorwärtsgänge. -/
theorem groessere_klasse_fassungen :
    kraftwagenGenuegt .D1 ⟨2015, 9, 30⟩ (kraftwagen 18000 12000 1000 240 50 80 true) = .nein ∧ kraftwagenGenuegt .D1 ⟨2015, 10, 1⟩ (kraftwagen 18000 12000 1000 240 50 80 true) = .ja ∧
    kraftwagenGenuegt .D1 ⟨2015, 9, 30⟩ (kraftwagen 4000 3000 500 200 16 80 true) = .ja ∧ kraftwagenGenuegt .C1 ⟨2013, 12, 31⟩ beispielLkw2013 = .ja ∧
    kraftwagenGenuegt .C1 ⟨2013, 12, 31⟩ { beispielLkw2013 with achtVorwaertsgaenge := .nein } = .offen := by
  decide +kernel

/-- **Satz** (§ 12 Abs 2 FSG mit § 7 Abs 2 FSG-PV): Fällt der Kraftwagen in keine Klasse, die `FSG.Pruefung.pruefungsfahrzeugKlasse` für die Prüfung zulässt, genügt er an keinem Tag ab dem 19. Jänner 2013, welche Werte er auch hat. -/
theorem falsche_klasse_nie (k : Kraftwagenklasse) (tag : Datum) (ht : Datum.lt tag ⟨2013, 1, 19⟩ = false) (w : Pruefkraftwagen)
    (h : ∀ f, FSG.Pruefung.pruefungsfahrzeugKlasse k.klasse f = true → inKlasse f w.fahrzeug = false) : kraftwagenGenuegt k tag w = .nein := by
  have hk := h k.klasse (by simp [FSG.Pruefung.pruefungsfahrzeugKlasse])
  have hc : k = .C1 → inC w.fahrzeug = false := fun e => h .C (by subst e; rfl)
  have hd : k = .D1 → inD w.fahrzeug = false := fun e => h .D (by subst e; rfl)
  unfold kraftwagenGenuegt
  cases k <;> simp_all

/-- Anwendung von `falsche_klasse_nie`: Ein Pkw genügt für die Prüfung C an keinem Tag. -/
example (tag : Datum) (ht : Datum.lt tag ⟨2013, 1, 19⟩ = false) : kraftwagenGenuegt .C tag (kraftwagen 1900 1500 450 180 4 180 true) = .nein :=
  falsche_klasse_nie .C tag ht _ (by intro f; cases f <;> decide)

/-- **Satz:** Die Übergangsbestimmung hat nur erweitert: Was ohne sie genügt, genügt mit ihr. -/
theorem uebergang_nur_erweitert (tag : Datum) (p z : Kraftwagenklasse) (w : Pruefkraftwagen) (h : kraftwagenWerteAm tag z w = .ja) : werteErfuellt tag p z w = .ja := by
  unfold werteErfuellt
  split
  · rw [h]; rfl
  · exact h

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

/-- **Satz:** Wer die Werte für C erfüllt, erfüllt auch die für C1 (Fassungen seit 1. Jänner 2014). Die Prüfung für C1 auf einem Fahrzeug der Klasse C ist dann nie `offen`, wenn dessen eigene Werte erfüllt sind. -/
theorem c_werte_genuegen_c1 (tag : Datum) (ht : Datum.lt tag ⟨2014, 1, 1⟩ = false) (w : Pruefkraftwagen) (h : kraftwagenWerte .C w = true) :
    kraftwagenWerte .C1 w = true ∧ aufGroesserem tag .C1 .C w = .ja := by
  have h1 : kraftwagenWerte .C1 w = true := by
    simp [kraftwagenWerte] at h ⊢
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨a, _⟩, c⟩, _⟩, _⟩, f⟩, g⟩, _⟩, i⟩, j⟩ := h
    exact ⟨⟨⟨⟨⟨by omega, by omega⟩, j⟩, f⟩, g⟩, i⟩
  have hc : werteErfuellt tag .C1 .C w = .ja := uebergang_nur_erweitert _ _ _ _ (by simp [kraftwagenWerteAm, ht, h, ofBool])
  have hk : werteErfuellt tag .C1 .C1 w = .ja := uebergang_nur_erweitert _ _ _ _ (by simp [kraftwagenWerteAm, h1, ofBool])
  exact ⟨h1, by simp [aufGroesserem, hc, hk]⟩

/-- Für D und D1 gilt das nicht: Z 4 nennt für D keine Mindestmasse. -/
theorem d_werte_genuegen_d1_nicht :
    kraftwagenWerte .D (kraftwagen 3999 3000 1000 240 20 80 true) = true ∧ aufGroesserem ⟨2026, 12, 23⟩ .D1 .D (kraftwagen 3999 3000 1000 240 20 80 true) = .offen := by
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

/-- Antwort des § 7 auf die Frage nach einer Funkverbindung. -/
inductive Funk where
  /-- § 7 verlangt sie. -/
  | noetig
  /-- § 7 Abs 3 Satz 3 verlangt sie nur, falls der Fahrprüfer nicht mitfährt; er fährt mit. -/
  | nichtNoetig
  /-- § 7 sagt zu dieser Klasse nichts über Funk. Das ist kein „nicht nötig“. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 7 Abs 3 Satz 3 und Abs 4: Verlangt § 7 eine Funkverbindung? Bei A1, A2 und A immer (Abs 4 verweist auf Abs 2 Z 1), bei F, wenn der Fahrprüfer nicht mitfährt. Zu den anderen Klassen, auch denen mit Anhänger, schweigt § 7. Beide
    Sätze lauten in allen Fassungen seit 19. Jänner 2013 gleich. -/
def funkNachParagraph7 (k : Klasse) (prueferFaehrtMit : Bool) : Funk :=
  match k with
  | .A1 | .A2 | .A => .noetig
  | .F => if prueferFaehrtMit then .nichtNoetig else .noetig
  | .AM | .B | .BE | .C1 | .C1E | .C | .CE | .D1 | .D1E | .D | .DE => .nichtGeregelt

/-- Ausgewiesen (Fälle der Definition): Funk ist genau dann verlangt, wenn es um ein Motorrad geht oder um die Klasse F und der Fahrprüfer nicht mitfährt; ungeregelt ist er genau bei den übrigen Klassen außer F. -/
theorem funk_faelle (k : Klasse) (mit : Bool) :
    (funkNachParagraph7 k mit = .noetig ↔ (k = .A1 ∨ k = .A2 ∨ k = .A) ∨ (k = .F ∧ mit = false)) ∧
    (funkNachParagraph7 k mit = .nichtGeregelt ↔ k ∉ [Klasse.A1, .A2, .A, .F]) := by
  cases k <;> cases mit <;> decide

/-! ## Automatik (Abs 1) -/

/-- § 7 Abs 1 Satz 3: Hat das Fahrzeug eine automatische Kraftübertragung? Beim Motorrad fehlt der Schalthebel, sonst das Kupplungspedal. -/
def automatisch (motorrad kupplungspedal schalthebel : Bool) : Bool :=
  if motorrad then !schalthebel else !kupplungspedal

/-- Ausgewiesen (Fälle der Definition), § 7 Abs 1 Satz 3: Ein Kraftwagen mit Wählhebel, aber ohne Kupplungspedal ist automatisch, ein Motorrad mit Schalthebel nicht. -/
theorem automatisch_faelle :
    automatisch false false true = true ∧ automatisch false true true = false ∧ automatisch true false true = false ∧ automatisch true true false = true := by
  decide

/-- § 7 Abs 1 Satz 2: die Klassen, bei denen eine frühere Prüfung mit Schaltgetriebe die Einschränkung verhindert, am Tag der Prüfung. -/
def ausnahmeklassen (tag : Datum) : List Klasse :=
  if Datum.lt tag ⟨2014, 1, 1⟩ then [.C, .D] else if Datum.lt tag ⟨2020, 12, 1⟩ then [.C, .CE, .D, .DE] else [.BE, .C, .CE, .C1, .C1E, .D, .DE, .D1, .D1E]

/-- § 7 Abs 1 Satz 2: die Klassen, in denen die Prüfung mit Schaltgetriebe abgelegt sein kann; bis Ende 2015 nur B. -/
def nachweisklassen (tag : Datum) : List Klasse :=
  if Datum.lt tag ⟨2016, 1, 1⟩ then [.B] else [.B, .BE, .C, .CE, .C1, .C1E, .D, .DE, .D1, .D1E]

/-- § 7 Abs 1 Sätze 1 und 2: Ist die Lenkberechtigung auf Fahrzeuge mit automatischer Kraftübertragung einzuschränken? `geschaltet` sind die Klassen, für die diese Person die praktische Prüfung schon mit Schaltgetriebe abgelegt hat.
    `offen` vor dem 19. Jänner 2013, für AM (dort gibt es keine praktische Fahrprüfung, § 18 Abs 1 FSG) und 2013 für CE und DE, wenn B mit Schaltgetriebe abgelegt war: Die Ausnahme nannte damals nur „die Klassen C und D“. -/
def aufAutomatikEingeschraenkt (tag : Datum) (k : Klasse) (automatik : Bool) (geschaltet : List Klasse) : Wertung :=
  if !automatik then .nein
  else if Datum.lt tag ⟨2013, 1, 19⟩ || k = .AM then .offen
  else if Datum.lt tag ⟨2014, 1, 1⟩ && (k = .CE || k = .DE) && geschaltet.any (nachweisklassen tag).contains then .offen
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

/-- § 7 Abs 1 im Jahr 2013: C und D sind mit B auf Schaltgetriebe geschützt, ohne B nicht; B, A und C1 werden immer eingeschränkt. CE und DE sind mit B `offen`, ohne B eingeschränkt. Vor dem 19. Jänner 2013 `offen`. -/
theorem automatik_2013 :
    aufAutomatikEingeschraenkt ⟨2013, 1, 19⟩ .C true [.B] = .nein ∧ aufAutomatikEingeschraenkt ⟨2013, 1, 18⟩ .C true [.B] = .offen ∧
    aufAutomatikEingeschraenkt ⟨2013, 12, 31⟩ .D true [.B] = .nein ∧ aufAutomatikEingeschraenkt ⟨2013, 6, 1⟩ .C true [] = .ja ∧
    aufAutomatikEingeschraenkt ⟨2013, 6, 1⟩ .D true [.C] = .ja ∧ aufAutomatikEingeschraenkt ⟨2013, 1, 19⟩ .B true [] = .ja ∧ aufAutomatikEingeschraenkt ⟨2013, 6, 1⟩ .A true [.B] = .ja ∧
    aufAutomatikEingeschraenkt ⟨2013, 6, 1⟩ .C1 true [.B] = .ja ∧ aufAutomatikEingeschraenkt ⟨2013, 6, 1⟩ .CE true [] = .ja ∧ aufAutomatikEingeschraenkt ⟨2013, 6, 1⟩ .DE true [.B] = .offen ∧
    aufAutomatikEingeschraenkt ⟨2013, 6, 1⟩ .DE true [.C] = .ja ∧ aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ .AM true [] = .offen ∧
    ausnahmeklassen ⟨2013, 12, 31⟩ = [.C, .D] := by
  decide +kernel

/-- **Satz:** Bei B, A1, A2, A und F hilft keine frühere Prüfung: Wer sie seit 19. Jänner 2013 auf Automatik ablegt, wird immer eingeschränkt. -/
theorem automatik_ohne_ausnahme (tag : Datum) (h : Datum.lt tag ⟨2013, 1, 19⟩ = false) (k : Klasse) (hk : k ∈ [Klasse.A1, .A2, .A, .B, .F]) (geschaltet : List Klasse) :
    aufAutomatikEingeschraenkt tag k true geschaltet = .ja := by
  have hn : (ausnahmeklassen tag).contains k = false := by
    unfold ausnahmeklassen
    split
    · revert hk; cases k <;> decide
    · split <;> (revert hk; cases k <;> decide)
  have hc : (k = .CE || k = .DE) = false ∧ (decide (k = .AM)) = false := by revert hk; cases k <;> decide
  simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not] at hc
  unfold aufAutomatikEingeschraenkt
  rw [hn]
  simp [h, hc, ofBool]

/-- **Satz:** In der geltenden Fassung wird in einer anderen Klasse als AM, A1, A2, A, B und F genau eingeschränkt, wer auf Automatik fährt und noch keine der zehn Klassen mit Schaltgetriebe abgelegt hat. -/
theorem automatik_mit_ausnahme (k : Klasse) (hk : k ∉ [Klasse.AM, .A1, .A2, .A, .B, .F]) (geschaltet : List Klasse) :
    aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ k true geschaltet = .ja ↔ ∀ g ∈ geschaltet, g ∈ [Klasse.AM, .A1, .A2, .A, .F] := by
  have hj : (ausnahmeklassen ⟨2026, 12, 23⟩).contains k = true := by revert hk; cases k <;> decide +kernel
  have hd : Datum.lt ⟨2026, 12, 23⟩ ⟨2014, 1, 1⟩ = false := by decide +kernel
  have hd' : Datum.lt ⟨2026, 12, 23⟩ ⟨2013, 1, 19⟩ = false := by decide +kernel
  have ha : decide (k = .AM) = false := by revert hk; cases k <;> decide
  have hg : ∀ g : Klasse, (nachweisklassen ⟨2026, 12, 23⟩).contains g = false ↔ g ∈ [Klasse.AM, .A1, .A2, .A, .F] := by intro g; cases g <;> decide +kernel
  have hw : aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ k true geschaltet = ofBool !(geschaltet.any (nachweisklassen ⟨2026, 12, 23⟩).contains) := by
    unfold aufAutomatikEingeschraenkt
    rw [hd, hd', hj, ha]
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

/-- § 7 Abs 1 Sätze 4 bis 6: Fällt die Einschränkung auf Automatik für die Klasse `k` weg? `geschaltet` sind die Klassen, für die diese Person nach der Einschränkung eine praktische Prüfung mit Schaltgetriebe abgelegt hat. In derselben
    Klasse: `ja`. Nur in einer anderen: `offen`, denn Satz 4 nennt keine Klasse. Beim Aufstieg nach § 18a Abs 1 oder 2 FSG (auf A2 oder A) genügt auch die praktische Ausbildung auf einem geschalteten Motorrad, wenn sie absolviert und
    bestätigt ist. Gemeint ist nur die Einschränkung nach § 7 Abs 1, nicht eine aus dem ärztlichen Gutachten. -/
def einschraenkungEntfaellt (k : Klasse) (geschaltet : List Klasse) (ausbildung18aGeschaltet : Bool) : Wertung :=
  if geschaltet.contains k || ((k = .A2 || k = .A) && ausbildung18aGeschaltet) then .ja
  else if geschaltet.isEmpty then .nein
  else .offen

/-- Ausgewiesen (Fälle der Definition), § 7 Abs 1 Sätze 4 bis 6: Eine Prüfung mit Schaltgetriebe hilft in derselben Klasse sicher, in einer anderen ist es `offen`; Ausbildung statt Prüfung genügt nur beim Aufstieg auf A2 oder A, nicht bei B
    und nicht bei A1. -/
theorem einschraenkung_entfaellt_faelle :
    einschraenkungEntfaellt .B [.B] false = .ja ∧ einschraenkungEntfaellt .B [.C] false = .offen ∧ einschraenkungEntfaellt .B [] false = .nein ∧ einschraenkungEntfaellt .B [.C, .B] false = .ja ∧
    einschraenkungEntfaellt .B [] true = .nein ∧ einschraenkungEntfaellt .A1 [] true = .nein ∧
    einschraenkungEntfaellt .A2 [] true = .ja ∧ einschraenkungEntfaellt .A [] true = .ja ∧ einschraenkungEntfaellt .A [] false = .nein ∧ einschraenkungEntfaellt .A [.B] true = .ja := by
  decide

end AustrianLawLean.FSGPV.Pruefungsfahrzeug
