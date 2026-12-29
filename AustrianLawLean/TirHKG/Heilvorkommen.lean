import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Heilvorkommen- und Kurortegesetz 2004 (Tir. HKG): Nachweise, Nutzungsbewilligung, Sperre, Strafe

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer `20000191`, Stand der Abfrage 29. Dezember 2026 (LGBl. Nr. 24/2004 in der geltenden Fassung).
Dokumentnummern: § 6 `LTI40035769` (seit 1. Januar 2014), § 17 `LTI40049873` (seit 1. Januar 2024), § 25 `LTI40049877` (seit 1. Januar 2024).

Zitate (wörtlich nach dem RIS-Text):
* **§ 6 Abs 3 Tir. HKG:** „Die Nachweise dürfen im Zeitpunkt der Antragstellung nicht älter als ein Jahr sein.“
* **§ 6 Abs 4 Tir. HKG:** Die Bezirksverwaltungsbehörde hat die Bewilligung „zu erteilen, wenn die Voraussetzungen nach diesem Gesetz vorliegen.“
* **§ 6 Abs 5 Tir. HKG:** „Eine Nutzungsbewilligung nach Abs. 1 darf nur erteilt werden, wenn a) die Anerkennung nach § 2 vorliegt, b) die hygienisch und technisch einwandfreie Fassung der Heilquellen […] nachgewiesen wird, c) bei ortsgebundener Nutzung eines Heilvorkommens gewährleistet ist, dass auch am Ort der Anwendung der Mindestgehalt […] vorhanden ist […] und d) bei ortsgebundener Nutzung ein behindertengerechter Betrieb gewährleistet ist.“
* **§ 17 Abs 1 Tir. HKG:** Die Bezirksverwaltungsbehörde hat „die teilweise oder gänzliche Sperre von Kuranstalten zu verfügen, wenn die Kuranstalt ohne die nach § 16 Abs. 1 oder 10 erforderliche Bewilligung betrieben wird.“ Sie „kann“ die Sperre verfügen, wenn „die Bedingungen oder Auflagen der Bewilligung nicht erfüllt sind, dieser Missstand nicht in einer für den Kurbetrieb angemessenen Frist behoben wird und dadurch der ordnungsgemäße Betrieb der Kuranstalt nicht mehr gewährleistet ist.“
* **§ 25 Abs 1 Tir. HKG:** „ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 5.000,- Euro zu bestrafen. Der Versuch ist strafbar.“

Annahmen (Lesarten):
(1) Monate und Jahre sind kalendarisch gerechnet (Klemmregel des Grundlagenmoduls).
(2) § 6 Abs 5 nennt die Voraussetzungen als abschließende Liste („darf nur erteilt werden, wenn“ mit a) bis d)). Die Liste ist notwendig; ob sie für die Bewilligung genügt, hängt von § 6 Abs 3 und Abs 4 ab, die das Modell nicht vollständig abbildet. Das Ergebnis ist daher nur „kein Hindernis aus Abs 5“.
(3) § 6 Abs 5 lit c und d gelten nur bei ortsgebundener Nutzung; bei anderer Nutzung entfallen sie.
(4) § 17 Abs 1 Satz 1 („zu verfügen“) verlangt die Sperre; Satz 2 („kann“) gibt eine Befugnis. Die Befugnis ist nicht die Pflicht.
(5) Die Fassung von § 25 gilt seit 1. Januar 2024; für frühere Taten gibt das Modell `none` aus.

## Geltungsbeginn

§ 6 gilt in der Fassung seit 1. Januar 2014 (LTI40035769), § 17 und § 25 seit 1. Januar 2024 (LTI40049873, LTI40049877). Nachweis und Strafe haben einen Stichtag; die Funktionen zu § 6 Abs 5 und zu § 17 haben keinen Stichtag und gelten nur für die Fassungen ab 2024 (§ 17) bzw. 2014 (§ 6 Abs 5), die gelesen sind.

## Rechtsprechung

Im RIS unter dem Titel des Gesetzes abgefragt (Stand 29. Dezember 2026): keine Entscheidung, auf die ein Satz dieses Moduls gestützt ist.

## Befunde

* **Das Tiroler Gesetz hat keine offene Liste:** Die vier Punkte des § 6 Abs 5 sind abschließend genannt. Fehlt einer, darf die Nutzungsbewilligung nicht erteilt werden; sind alle erfüllt, ist nur das Hindernis aus Abs 5 ausgeräumt (`nutzung_tirol_hindernis_nur_bei_fehlen`).
* **Die Sperre ist nach § 17 bei einer Kuranstalt ohne Bewilligung Pflicht, bei Mängeln nur eine Befugnis** (`sperre_ohne_bewilligung_pflicht`, `sperre_maengel_nur_kann`).
* **Strafe bis 5.000 Euro seit 1. Januar 2024; davor gibt das Modell `none` aus** (`strafrahmen_vor_fassung`).

## Nicht modelliert

* § 1 bis § 5 (Begriffe, Anerkennung als Heilquelle, Peloid, sonstige Vorkommen): Tatsachen, nicht modelliert.
* § 6 Abs 1 und 2 (Antrag und Bewilligungspflicht), § 6 Abs 6 (Vertriebsbewilligung) und § 6 Abs 7 (Kennzeichnung): nicht modelliert.
* § 7 bis § 10 (Bezeichnung, wiederkehrende Analysen, Zurücknahme, Information der Landesregierung): nicht modelliert. § 9 (Zurücknahme) ist eine Wertung.
* § 11 bis § 15 (Kurorte, heilklimatischer Kurort, Gutachten über klimatische Veränderungen, Zurücknahme): nicht modelliert.
* § 16 (Betriebsbewilligung, Antrag, Wirtschaftskammer, elektronische Zustellung): nur Abs 1 als Ursprung der Sperre, sonst nicht modelliert.
* § 17 Abs 2 und 3 (Sperre bei Missständen nach § 20 Abs 5; Aufhebung auf Antrag): nicht modelliert.
* § 18 bis § 23a (Verpachtung, Kuranstaltsordnung, sanitäre Aufsicht, Verschwiegenheit, Zurücknahme, Enteignung, Datenverarbeitung): nicht modelliert.
* § 24 (Übergangsbestimmungen) und § 26 (Schlussbestimmungen, Außerkrafttreten des Gesetzes LGBl. Nr. 55/1961): nicht modelliert.
* § 25 Abs 1 Tatbestände lit a bis l und Abs 2 (Verfall): nicht modelliert.
* Die Fassungen vor den genannten Daten (§ 6 seit 2014, § 17 und § 25 seit 2024) sind nicht gelesen.
Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 6 Abs 3 und 5, § 17 Abs 1, § 25 Abs 1 Tir. HKG | `nutzung_tirol_hindernis_nur_bei_fehlen`, `sperre_maengel_nur_kann`

namespace AustrianLawLean.TirHKG.Heilvorkommen

open AustrianLawLean.Grundlagen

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

/-- § 6 Abs 5 Tir. HKG: abschließende Liste a) bis d). Das Ergebnis sagt nur „kein Hindernis aus Abs 5“ (Annahme 2). -/
inductive NutzungAbs5 where
  | nichtErteilbar
  | keinHindernisAusAbs5
  deriving DecidableEq, Repr

/-- Die Punkte a) bis d); lit c und d gelten nur bei ortsgebundener Nutzung (Annahme 3). -/
def nutzungAbs5 (anerkannt hygiene ortsgebunden mindestgehalt behindertengerecht : Bool) : NutzungAbs5 :=
  if anerkannt && hygiene && (!ortsgebunden || (mindestgehalt && behindertengerecht)) then .keinHindernisAusAbs5
  else .nichtErteilbar

/-- Fehlt die Anerkennung (lit a), darf die Nutzungsbewilligung nicht erteilt werden. -/
theorem nutzung_tirol_hindernis_nur_bei_fehlen :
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

end AustrianLawLean.TirHKG.Heilvorkommen
