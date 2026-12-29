import AustrianLawLean.Heilvorkommen.Fristen

/-!
# Tiroler Heilvorkommen- und Kurortegesetz 2004 (Tir. HKG): Nachweise, Fristen, Nutzungsbewilligung, Werbung, Apotheke, Sperre, Strafe

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer `20000191`, Stand der Abfrage 29. Dezember 2026 (LGBl. Nr. 24/2004 in der geltenden Fassung).
Dokumentnummern: § 2 `LTI40043257` (seit 1. Januar 2020), § 6 `LTI40035769` (seit 1. Januar 2014), § 8 `LTI40033665`, § 14 `LTI40033669`
(beide seit 25. April 2012), § 7 `LTI40035770` (seit 1. Januar 2014), § 11 `LTI40043259` (seit 1. Januar 2020), § 12 `LTI40013541` (seit
14. April 2004), § 17 `LTI40049873`, § 18 `LTI40049874`, § 19
`LTI40049875`, § 25 `LTI40049877` (seit 1. Januar 2024).

Zitate (wörtlich nach dem RIS-Text):
* **§ 6 Abs 3 Tir. HKG:** „Die Nachweise dürfen im Zeitpunkt der Antragstellung nicht älter als ein Jahr sein.“
* **§ 6 Abs 4 Tir. HKG:** Die Bezirksverwaltungsbehörde hat die Bewilligung „zu erteilen, wenn die Voraussetzungen nach diesem Gesetz vorliegen.“
* **§ 6 Abs 5 Tir. HKG:** „Eine Nutzungsbewilligung nach Abs. 1 darf nur erteilt werden, wenn a) die Anerkennung nach § 2 vorliegt, b) die hygienisch und technisch einwandfreie Fassung der Heilquellen […] nachgewiesen wird, c) bei ortsgebundener Nutzung eines Heilvorkommens gewährleistet ist, dass auch am Ort der Anwendung der Mindestgehalt […] vorhanden ist […] und d) bei ortsgebundener Nutzung ein behindertengerechter Betrieb gewährleistet ist.“
* **§ 17 Abs 1 Tir. HKG:** Die Bezirksverwaltungsbehörde hat „die teilweise oder gänzliche Sperre von Kuranstalten zu verfügen, wenn die Kuranstalt ohne die nach § 16 Abs. 1 oder 10 erforderliche Bewilligung betrieben wird.“ Sie „kann“ die Sperre verfügen, wenn „die Bedingungen oder Auflagen der Bewilligung nicht erfüllt sind, dieser Missstand nicht in einer für den Kurbetrieb angemessenen Frist behoben wird und dadurch der ordnungsgemäße Betrieb der Kuranstalt nicht mehr gewährleistet ist.“
* **§ 25 Abs 1 Tir. HKG:** „ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 5.000,- Euro zu bestrafen. Der Versuch ist strafbar.“
* **§ 2 Abs 3 und 7 Tir. HKG:** „Die Nachweise dürfen im Zeitpunkt der Antragstellung nicht älter als ein Jahr sein.“ Neue Indikationen sind „mindestens sechs Monate vorher“ anzuzeigen; sie „gelten als anerkannt, wenn die Bezirksverwaltungsbehörde nicht binnen sechs Monaten nach dem Einlangen der Anzeige ihre Anführung oder Anwendung untersagt oder wenn sie ihrer Anführung oder Anwendung ausdrücklich zustimmt.“
* **§ 7 Abs 3 Tir. HKG:** „In der Werbung für ein Heilvorkommen dürfen nur seine nach § 2 Abs. 4 und 7 anerkannten Indikationen und therapeutischen Anwendungsformen verwendet werden. Jede irreführende Werbung und die Verwendung von Laienurteilen über die Behandlungserfolge mit einem Heilvorkommen in der Werbung sind verboten.“ „Die Werbung für ein Heilvorkommen darf auch keine Anleitung für eine Selbstbehandlung von Krankheiten durch den Patienten enthalten.“
* **§ 11 Abs 5 lit d Z 2 Tir. HKG:** „eine im Ort oder im Umkreis von höchstens fünf Kilometern vorhandene Verabreichungsstelle von Arzneimitteln“
* **§ 12 Abs 5 Tir. HKG:** „durch eine Klimabeschreibung zu erbringen, die im Zeitpunkt der Antragstellung nicht älter als ein Jahr sein darf.“
* **§ 8 Abs 1 Tir. HKG:** „mindestens alle 20 Jahre eine Vollanalyse entsprechend der Anlage III bzw. V und mindestens alle fünf Jahre eine Kontrollanalyse“
* **§ 14 Abs 1 Tir. HKG:** Gemeinden heilklimatischer Kurorte und Luftkurorte haben „alle fünf Jahre ein Gutachten darüber erstellen zu lassen“.
* **§ 18 Abs 2 Tir. HKG:** „Wird der Betrieb nicht innerhalb von zwei Monaten nach dem Einlangen der Anzeige untersagt oder stimmt die Behörde ausdrücklich zu, so gilt der Betrieb durch den neuen Rechtsträger als genehmigt.“
* **§ 19 Abs 3 Tir. HKG:** Die Kuranstaltsordnung gilt als genehmigt, wenn sie „nicht innerhalb von zwei Monaten nach dem Einlangen der Anzeige für unzulässig erklärt“ wird oder die Behörde ausdrücklich zustimmt.

Annahmen (Lesarten):
(1) Monate und Jahre sind kalendarisch gerechnet (Klemmregel des Grundlagenmoduls). Der Jahrestag zählt noch als aktuell (Grenze eingeschlossen; Lesart).
(2) § 6 Abs 5 nennt die Voraussetzungen mit „darf nur erteilt werden, wenn“ und den Punkten a) bis d). Sie sind notwendig; dass sie genügen, sagt der Text nicht (§ 6 Abs 4 verlangt „die Voraussetzungen nach diesem Gesetz“). Das Ergebnis ist daher nur „kein Hindernis aus Abs 5“.
(3) § 6 Abs 5 lit c und d gelten nur bei ortsgebundener Nutzung; bei anderer Nutzung entfallen sie.
(4) § 17 Abs 1 Satz 1 („zu verfügen“) verlangt die Sperre; Satz 2 („kann“) gibt eine Befugnis. Die Befugnis ist nicht die Pflicht.
(5) Die Fassung von § 25 gilt seit 1. Januar 2024; für frühere Taten gibt das Modell `none` aus.
(6) Fristenden an freien Tagen und das Frühjahr 2020 behandelt `Heilvorkommen.Fristen`. Die Vorlauffristen („mindestens … vorher“) rechnen das Frühjahr 2020 nicht. Das Nachweisalter ist keine laufende Frist und wird nicht verschoben.

## Geltungsbeginn

§ 6 gilt in der Fassung seit 1. Januar 2014, § 2 und § 11 seit 1. Januar 2020, § 8 und § 14 seit 25. April 2012, § 17 bis § 19 und § 25 seit 1. Januar 2024. Frist-, Nachweis- und Strafefunktionen geben für ältere Sachverhalte `none` aus; die Funktionen zu § 6 Abs 5, § 7 (`werbung`), § 11 (`verabreichungsstelleGenuegt`), § 14 (`klimagutachtenSpaetestens`) und § 17 haben keinen Stichtag und gelten für die gelesenen Fassungen.

**Altbestand (§ 24 Abs 1):** Vor dem Inkrafttreten erteilte Bewilligungen, Erklärungen, Genehmigungen und Anerkennungen bleiben bestehen; für ihre Zurücknahme gilt § 9 sinngemäß. „Ohne Bewilligung“ bei `sperre` meint auch nicht ohne eine solche alte Bewilligung.

## Rechtsprechung

Im RIS unter dem Titel des Gesetzes abgefragt (Stand 29. Dezember 2026): keine Entscheidung, auf die ein Satz dieses Moduls gestützt ist.

## Befunde

* **Fehlt einer der vier Punkte des § 6 Abs 5, darf die Nutzungsbewilligung nicht erteilt werden; sind alle erfüllt, ist nur das Hindernis aus Abs 5 ausgeräumt** (bewiesen für lit a und lit d: `nutzung_tirol_ohne_anerkennung`, `nutzung_tirol_behindertengerecht`).
* **Die Sperre ist nach § 17 bei einer Kuranstalt ohne Bewilligung Pflicht, bei nicht behobenen Mängeln, die den Betrieb gefährden, nur eine Befugnis** (`sperre_ohne_bewilligung_pflicht`, `sperre_maengel_nur_kann`).
* **Strafe bis 5.000 Euro seit 1. Januar 2024; davor gibt das Modell `none` aus** (`strafrahmen_vor_fassung`).

## Nicht modelliert

* § 1, § 3 bis § 5 und § 2 Abs 1, 2, 4 bis 6 und 8 (Begriffe, Anerkennung, Kundmachung, Verbote): Tatsachen und Wertungen.
* § 6 Abs 1 und 2 (Antrag und Bewilligungspflicht), § 6 Abs 6 (Vertriebsbewilligung) und § 6 Abs 7 (Kennzeichnung): nicht modelliert.
* § 7 Abs 1 und 2 (Bezeichnung), § 9 und § 10 (Zurücknahme, Information der Landesregierung): Wertungen und Behördenpflichten.
* § 11 außer Arzt-Schwelle (`Heilvorkommen.Fristen.arztGanzjaehrig`) und Apotheke (`verabreichungsstelleGenuegt`), § 12 außer Abs 5, § 13, § 15 (Kurorte, Zurücknahme): Wertungen.
* § 16 (Betriebsbewilligung, Antrag, Wirtschaftskammer, elektronische Zustellung): nur Abs 1 als Ursprung der Sperre, sonst nicht modelliert.
* § 17 Abs 2 und 3 (Sperre bei Missständen nach § 20 Abs 5; Aufhebung auf Antrag): nicht modelliert.
* § 18 Abs 1, § 19 Abs 1, 2 und 4 (Anzeigepflichten ohne Frist, Inhalt), § 20 bis § 23a (Aufsicht, Verschwiegenheit, Zurücknahme, Enteignung, Datenverarbeitung): Wertungen und Verfahren. Die Zweijahresfrist der Enteignung in § 23 Abs 1 ist nicht modelliert.
* § 24 (Übergangsbestimmungen) und § 26 (Schlussbestimmungen, Außerkrafttreten des Gesetzes LGBl. Nr. 55/1961): nicht modelliert.
* § 25 Abs 1 Tatbestände lit a bis l und Abs 2 (Verfall): nicht modelliert.
* Die Fassungen vor den genannten Daten (§ 6 seit 2014, § 17 und § 25 seit 2024) sind nicht gelesen.
Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 6, 7, 8, 11, 12, 14, 17, 18, 19, 25 Tir. HKG | `nutzung_tirol_ohne_anerkennung`, `zustimmung_oder_ablauf`

namespace AustrianLawLean.TirHKG.Heilvorkommen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Heilvorkommen.Fristen

/-- Geltungsbeginn der Fassung der Nachweisregel (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnNachweis : Datum := ⟨2014, 1, 1⟩

/-- Geltungsbeginn der Fassung der Strafvorschrift (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnStrafe : Datum := ⟨2024, 1, 1⟩

/-- § 6 Abs 3 Tir. HKG: Nachweise „im Zeitpunkt der Antragstellung nicht älter als ein Jahr“ (Fassung seit 1. Januar 2014). -/
def nachweisAktuell (antrag nachweis : Datum) : Option Bool :=
  if Datum.le geltungsbeginnNachweis antrag && Datum.le nachweis antrag then
    some (Datum.le antrag (Datum.plusJahre nachweis 1))
  else none

/-- Grenze am Jahrestag, Zeitpunkt der Antragstellung (der Text nennt ihn selbst). -/
theorem nachweisAktuell_grenze :
    nachweisAktuell ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧
    nachweisAktuell ⟨2027, 3, 2⟩ ⟨2026, 3, 1⟩ = some false := by decide

/-- § 6 Abs 5 Tir. HKG: notwendige Voraussetzungen a) bis d). Das Ergebnis sagt nur „kein Hindernis aus Abs 5“ (Annahme 2). -/
inductive NutzungAbs5 where
  | nichtErteilbar
  | keinHindernisAusAbs5
  deriving DecidableEq, Repr

/-- Die Punkte a) bis d); lit c und d gelten nur bei ortsgebundener Nutzung (Annahme 3). -/
def nutzungAbs5 (anerkannt hygiene ortsgebunden mindestgehalt behindertengerecht : Bool) : NutzungAbs5 :=
  if anerkannt && hygiene && (!ortsgebunden || (mindestgehalt && behindertengerecht)) then .keinHindernisAusAbs5
  else .nichtErteilbar

/-- Fehlt die Anerkennung (lit a), darf die Nutzungsbewilligung nicht erteilt werden. -/
theorem nutzung_tirol_ohne_anerkennung :
    ∀ x y z w : Bool, nutzungAbs5 false x y z w = .nichtErteilbar := by decide

/-- Fehlt der behindertengerechte Betrieb bei ortsgebundener Nutzung (lit d), ist die Erteilung ausgeschlossen. -/
theorem nutzung_tirol_behindertengerecht : ∀ x y : Bool, nutzungAbs5 true x true y false = .nichtErteilbar := by decide

/-- Beispiel: ortsgebundene Nutzung ohne behindertengerechten Betrieb: kein Ausweg, Ergebnis „nichtErteilbar“. -/
example : nutzungAbs5 true true true true false = .nichtErteilbar := by decide

/-- Beispiel: nicht ortsgebundene Nutzung, alle übrigen Punkte erfüllt. -/
example : nutzungAbs5 true true false false false = .keinHindernisAusAbs5 := by decide

/-- Ergebnis der Sperre nach § 17 Abs 1 Tir. HKG. -/
inductive Sperre where
  | pflicht
  | kann
  | nichtGeboten
  deriving DecidableEq, Repr

/-- § 17 Abs 1 Tir. HKG: Pflicht bei Betrieb ohne Bewilligung nach § 16 Abs 1 oder 10; Befugnis (kann) bei nicht
erfüllten Auflagen, ungenutzter angemessener Frist und gefährdetem Betrieb. -/
def sperre (ohneBewilligung auflagenNichtErfuellt fristUngenutzt betriebGefaehrdet : Bool) : Sperre :=
  if ohneBewilligung then .pflicht
  else if auflagenNichtErfuellt && fristUngenutzt && betriebGefaehrdet then .kann
  else .nichtGeboten

/-- Betrieb ohne Bewilligung: die Sperre ist Pflicht. -/
theorem sperre_ohne_bewilligung_pflicht : ∀ x y z : Bool, sperre true x y z = .pflicht := by decide

/-- Nur Mängel, ohne Betrieb ohne Bewilligung: die Sperre ist eine Befugnis, keine Pflicht. -/
theorem sperre_maengel_nur_kann : sperre false true true true = .kann := by decide

/-- § 25 Abs 1 Tir. HKG: Geldstrafe bis 5.000 Euro (in Cent) für Taten ab dem 1. Januar 2024; davor `none`. -/
def strafrahmen (tat : Datum) : Option Nat :=
  if Datum.le geltungsbeginnStrafe tat then some 500000 else none

/-- Vor dem 1. Januar 2024 ist der Strafrahmen im Modell nicht angegeben (frühere Fassung nicht gelesen). -/
theorem strafrahmen_vor_fassung : strafrahmen ⟨2023, 12, 31⟩ = none := by decide

/-- Beispiel: Tat am 1. Januar 2024. -/
example : strafrahmen ⟨2024, 1, 1⟩ = some 500000 := by decide

/-- „Gilt als anerkannt“ bzw. „genehmigt“, wenn die Behörde nicht binnen `n` Monaten untersagt oder wenn sie ausdrücklich
zustimmt. `ja`: gilt so; `nein`: untersagt oder die Frist läuft noch; `offen`: Fristablauf offen. `none` bei
unmöglichen Eingaben, auch bei Zustimmung und Untersagung zugleich. -/
def giltAls (einlangen : Datum) (n : Nat) (untersagtAm : Option Datum) (zugestimmt : Bool) (pruefTag : Datum) :
    Option Wertung :=
  match monatsFiktion einlangen n untersagtAm pruefTag with
  | none => none
  | some stand =>
    if zugestimmt then (if untersagtAm.isSome then none else some .ja)
    else match stand with
      | .fiktion => some .ja
      | .fraglich => some .offen
      | .erledigt => some .nein
      | .nochOffen => some .nein

/-- § 2 Abs 7 Tir. HKG: Stand der angezeigten neuen Indikationen (sechs Monate). -/
def indikationenAnerkannt (einlangen : Datum) (untersagtAm : Option Datum) (zugestimmt : Bool) (pruefTag : Datum) :
    Option Wertung :=
  if Datum.le ⟨2020, 1, 1⟩ einlangen then giltAls einlangen 6 untersagtAm zugestimmt pruefTag else none

/-- § 2 Abs 7 Tir. HKG: Ist die Anzeige rechtzeitig („mindestens sechs Monate vorher“)? -/
def indikationenAnzeigeRechtzeitig (anzeige beginn : Datum) : Option Wertung :=
  if Datum.le ⟨2020, 1, 1⟩ anzeige then some (vorlauf anzeige beginn 6) else none

/-- § 18 Abs 2 Tir. HKG: Betrieb durch den neuen Rechtsträger genehmigt (zwei Monate)? -/
def uebergangGenehmigt (einlangen : Datum) (untersagtAm : Option Datum) (zugestimmt : Bool) (pruefTag : Datum) :
    Option Wertung :=
  if Datum.le geltungsbeginnStrafe einlangen then giltAls einlangen 2 untersagtAm zugestimmt pruefTag else none

/-- § 19 Abs 3 Tir. HKG: Kuranstaltsordnung genehmigt (zwei Monate)? -/
def kuranstaltsordnungGenehmigt (einlangen : Datum) (unzulaessigAm : Option Datum) (zugestimmt : Bool) (pruefTag : Datum) :
    Option Wertung :=
  if Datum.le geltungsbeginnStrafe einlangen then giltAls einlangen 2 unzulaessigAm zugestimmt pruefTag else none

/-- § 14 Abs 1 Tir. HKG: spätester Tag des nächsten Klimagutachtens, fünf Jahre nach dem letzten (**Lesart**: ab dem
letzten Gutachten). -/
def klimagutachtenSpaetestens (letztes : Datum) : Datum := Datum.plusJahre letztes 5

/-- Zustimmung wirkt sofort, ohne sie erst der Ablauf der zwei Monate. -/
theorem zustimmung_oder_ablauf :
    uebergangGenehmigt ⟨2026, 3, 2⟩ none true ⟨2026, 3, 3⟩ = some .ja ∧
    uebergangGenehmigt ⟨2026, 3, 2⟩ none false ⟨2026, 5, 4⟩ = some .offen ∧
    uebergangGenehmigt ⟨2026, 3, 2⟩ none false ⟨2026, 5, 5⟩ = some .ja ∧
    uebergangGenehmigt ⟨2026, 3, 2⟩ (some ⟨2026, 4, 1⟩) false ⟨2026, 6, 1⟩ = some .nein ∧
    uebergangGenehmigt ⟨2026, 3, 2⟩ (some ⟨2026, 4, 1⟩) true ⟨2026, 6, 1⟩ = none := by decide +kernel

/-- Weitere Beispiele zu §§ 2, 14 und 19. -/
example : indikationenAnerkannt ⟨2026, 3, 2⟩ none false ⟨2026, 9, 3⟩ = some .ja ∧
    indikationenAnerkannt ⟨2026, 3, 2⟩ none false ⟨2026, 9, 2⟩ = some .nein ∧
    indikationenAnzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some .ja ∧
    indikationenAnzeigeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 9, 2⟩ = some .nein ∧
    kuranstaltsordnungGenehmigt ⟨2023, 12, 31⟩ none true ⟨2024, 1, 2⟩ = none ∧
    klimagutachtenSpaetestens ⟨2026, 3, 2⟩ = ⟨2031, 3, 2⟩ := by decide +kernel

/-- § 7 Abs 3 Tir. HKG: Werbung für ein Heilvorkommen. -/
inductive Werbung where
  | unzulaessig
  | stehtNichtEntgegen
  deriving DecidableEq, Repr

/-- § 7 Abs 3 Tir. HKG: nur anerkannte Indikationen, nicht irreführend, keine Laienurteile, keine Anleitung zur
Selbstbehandlung. Sonst steht (nur) § 7 Abs 3 nicht entgegen. -/
def werbung (nurAnerkannteIndikationen irrefuehrend laienurteil selbstbehandlung : Bool) : Werbung :=
  if nurAnerkannteIndikationen && !irrefuehrend && !laienurteil && !selbstbehandlung then .stehtNichtEntgegen
  else .unzulaessig

/-- Jeder der vier Punkte allein macht die Werbung unzulässig. -/
theorem werbung_nur_bei_allen : ∀ a b c d : Bool,
    werbung a b c d = .stehtNichtEntgegen ↔ (a = true ∧ b = false ∧ c = false ∧ d = false) := by decide

/-- Beispiel: ein Laienurteil macht die Werbung unzulässig. -/
example : werbung true false true false = .unzulaessig := by decide

/-- § 11 Abs 5 lit d Z 2 Tir. HKG: Verabreichungsstelle von Arzneimitteln im Ort oder in höchstens 5 km Umkreis, ohne
Rücksicht auf die Zahl der Kurgäste. -/
def verabreichungsstelleGenuegt (imOrt : Bool) (entfernungMeter : Nat) : Bool := imOrt || decide (entfernungMeter ≤ 5000)

/-- Grenze: 5000 m genügen, 5001 m nicht; anders als in Oö. und Salzburg zählt die Gästezahl nicht. -/
theorem verabreichungsstelle_grenze : verabreichungsstelleGenuegt false 5000 = true ∧
    verabreichungsstelleGenuegt false 5001 = false ∧ verabreichungsstelleGenuegt true 0 = true ∧
    apothekeGenuegt 1000 false 3000 = false ∧ verabreichungsstelleGenuegt false 3000 = true := by decide

/-- § 12 Abs 5 Tir. HKG: Die Klimabeschreibung darf bei Antragstellung nicht älter als ein Jahr sein. -/
def klimabeschreibungAktuell (antrag beschreibung : Datum) : Option Bool :=
  if Datum.le ⟨2004, 4, 14⟩ antrag && Datum.le beschreibung antrag then
    some (Datum.le antrag (Datum.plusJahre beschreibung 1))
  else none

/-- Am Jahrestag noch aktuell, einen Tag später nicht. -/
example : klimabeschreibungAktuell ⟨2027, 3, 2⟩ ⟨2026, 3, 2⟩ = some true ∧
    klimabeschreibungAktuell ⟨2027, 3, 3⟩ ⟨2026, 3, 2⟩ = some false := by decide

end AustrianLawLean.TirHKG.Heilvorkommen
