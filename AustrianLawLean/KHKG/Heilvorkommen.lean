import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Heilvorkommen- und Kurortegesetz (K-HKG): Nutzungsbewilligung, Nachweise, Meldefrist, Kurort-Arzt, Sperre, Strafe

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `10000024` (K-HKG), Stand der Abfrage 29. Dezember 2026.
Dokumentnummern der hier zitierten Bestimmungen (Fassung seit 1. April 2021, LGBl. Nr. 31/2021):
§ 7 `LKT40015499`, § 8 `LKT40015500`, § 21 `LKT40009312` (seit 1. Januar 2014), § 23 `LKT40015507`, § 28 `LKT40015510`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 8 Abs 2 K-HKG:** „Die Nutzungsbewilligung ist zu erteilen, wenn 1. die Erklärung zum Heilvorkommen ausgesprochen worden ist, 2. die hygienisch und technisch einwandfreie Gewinnung beziehungsweise Aufbereitung der Produkte des Heilvorkommens gewährleistet ist, 3. bei ortsgebundener Nutzung […] auch am Ort der Anwendung das Vorhandensein des Mindestgehaltes im Sinne des § 2 Abs. 1 Z 2 gewährleistet ist.“
* **§ 8 Abs 2a K-HKG:** „Die Nachweise dürfen zum Zeitpunkt der Antragstellung nicht älter als ein Jahr sein.“
* **§ 7 Abs 1 K-HKG:** Bekanntgabe der Indikationen „binnen sechs Monaten nach Zustellung der Entscheidung“.
* **§ 7 Abs 4 K-HKG:** „Erfolgt die Untersagung nicht binnen sechs Monaten nach Einlangen der Meldung, gelten die gemeldeten Indikationen und therapeutischen Anwendungsformen als anerkannt.“
* **§ 23 Abs 1 lit d K-HKG:** „die dauernde Anwesenheit mindestens eines Arztes im Kurort oder, bei einer jährlichen Frequenz von weniger als 1000 Kurgästen, das Vorhandensein eines Arztes in angemessener Entfernung“.
* **§ 21 Abs 1 K-HKG:** „die Sperre von Kuranstalten und Kureinrichtungen zu verfügen, wenn“ a) der Betrieb ohne Bewilligung nach § 14 oder § 19 erfolgt, b) der Betrieb entgegen § 20 erfolgt, c) Auflagen nicht erfüllt sind und dadurch der gesicherte Betrieb nicht mehr gewährleistet ist.
* **§ 28 Abs 1 K-HKG:** „mit Geldstrafe bis zu 5.000 Euro zu bestrafen. Der Versuch ist strafbar. Eine Ersatzfreiheitsstrafe darf nicht verhängt werden.“

Annahmen (Lesarten):
(1) Monate und Jahre werden kalendarisch gerechnet, mit der Klemmregel des Grundlagenmoduls (fehlt der Tag im Zielmonat, gilt der letzte Tag dieses Monats).
(2) „Nicht älter als ein Jahr“ zum Zeitpunkt der Antragstellung: Ein Nachweis vom selben Tag des Vorjahres ist noch nicht älter als ein Jahr (Grenze eingeschlossen). Das ist eine Lesart; der Text entscheidet den Jahrestag selbst nicht.
(3) Die Fassung gilt seit dem 1. April 2021. Die Nachweis- und Strafefunktionen geben für Anträge und Taten davor `none` aus („nicht geprüft“). Die übrigen Funktionen haben keinen Stichtag und gelten nur für die heutige Fassung.
(4) Die Verschiebung eines Fristendes auf den nächsten Werktag ist im K-HKG nicht geregelt. Das Modell rechnet das Fristende rechnerisch; einen Tag nach dem Ende gilt die Fiktion des § 7 Abs 4 Satz 2 als eingetreten (Lesart: keine Verschiebung).
(5) § 8 Abs 2 sagt, wann die Bewilligung zu erteilen ist, nicht, dass sie bei fehlenden Voraussetzungen versagt werden muss. Fehlt eine Voraussetzung, ergibt das Modell daher „nicht belegt“ und nie „nein“.

## Geltungsbeginn

Die geprüften Bestimmungen (§ 7, § 8 Abs 2 und 2a, § 23 Abs 1 lit d, § 28 Abs 1) gelten in der Fassung seit 1. April 2021 (LGBl. Nr. 31/2021, Artikel I); § 21 gilt seit 1. Januar 2014 (LKT40009312) und ist für frühere Fassungen nicht geprüft. Für Anträge und Taten vor diesem Tag gibt das Modell `none` aus, nie den heutigen Wert. Anlage 1 Artikel II Abs 4: die Strafe nach dem Schlussteil des § 28 Abs 1 gilt für Übertretungen nach dem Inkrafttreten. Abs 3 derselben Anlage betrifft Kuranstalten des II. Teils (Anpassung bis 1. Jänner 2030, nicht modelliert).

## Rechtsprechung

Im RIS unter dem Titel des Gesetzes abgefragt (Vwgh, Lvwg, Vfgh): kein Rechtssatz verzeichnet (Stand 29. Dezember 2026). Es gibt daher keinen Rechtssatz, auf den sich ein Satz dieses Moduls stützt.

## Befunde

* **Ein Nachweis, der am Antragstag über ein Jahr alt ist, erfüllt § 8 Abs 2a nicht und damit nicht den Anspruch nach Abs 2.** Ob die Behörde dann versagen muss, sagt der Text nicht. Die Grenze liegt am Jahrestag: der Nachweis vom 1. März 2026 trägt noch den Antrag vom 1. März 2027, nicht den vom 2. März 2027 (`nachweisAktuell_grenze`).
* **Meldefrist (§ 7 Abs 1, ab Zustellung, nur bei Antrag) und Untersagungsfrist (§ 7 Abs 4, ab Einlangen) sind beide sechs Monate, beginnen aber an verschiedenen Tagen** (`meldefrist_zustellung_grenze`, `untersagung_nach_frist_ohne_wirkung`).
* **Das Kurort-Ärzte-Erfordernis hat eine Schwelle bei 1000 Kurgästen im Jahr** (`arztRegel_grenze`): Darunter genügt ein Arzt in angemessener Entfernung, was „angemessen“ ist, sagt der Text nicht (offen).
* **Die Strafe ist seit 1. April 2021 bis 5.000 Euro; für frühere Taten gibt das Modell `none` aus**, weil die frühere Fassung nicht gelesen ist (`strafrahmen_vor_fassung`).

## Nicht modelliert

* § 1 bis § 6 (Anerkennung, Gutachten, Kennzeichnung), § 9 bis § 11 (Vertrieb, Analysen, Werbung): Tatsachen und Verfahren, nicht modelliert. § 3 und § 10 enthalten nach der Durchsicht Fristen oder Mengen, die nicht modelliert sind.
* § 16 Abs 1 (zehn Voraussetzungen der Kuranstalt-Bewilligung): Wertungen (Zuverlässigkeit, Ausreichend, angemessen); nicht modelliert.
* § 22 bis § 25 (Kurorte, klimatische Faktoren, Kontrolle alle zehn Jahre nach § 24a): nur § 23 Abs 1 lit d ist hier modelliert; der übrige Katalog des § 23 Abs 1 und die Zehn-Jahres-Frist des § 24a Abs 2 fehlen.
* § 26 (Widerruf): Voraussetzung „weggefallen“ und „schwerwiegende Mängel“ sind Wertungen, nicht modelliert.
* § 28 Abs 1 Satz 1 (Subsidiarität: „sofern die Tat nicht nach anderen Bestimmungen mit strengerer Strafe bedroht ist“) und § 28 Abs 2 (Verantwortung bei Prospekten): nicht modelliert.
* Anlage 1 (Artikel II, Übergangsbestimmungen 2001, 2003): historisch; die Beträge 2180 Euro und S 30.000 gelten nicht mehr.
* Die Fassungen vor 2021 (§ 7, § 8, § 21, § 28) sind nicht gelesen.
Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 7 Abs 1 und 4, § 8 Abs 2 und 2a, § 21 Abs 1, § 23 Abs 1 lit d, § 28 Abs 1 K-HKG | `nachweisAktuell_grenze`, `arztRegel_grenze`

namespace AustrianLawLean.KHKG.Heilvorkommen

open AustrianLawLean.Grundlagen

/-- Geltungsbeginn der Fassung, aus der dieses Modul liest (LGBl. Nr. 31/2021). -/
def geltungsbeginn : Datum := ⟨2021, 4, 1⟩

/-- § 8 Abs 2a K-HKG: Die Nachweise dürfen zum Zeitpunkt der Antragstellung nicht älter als ein Jahr sein.
Annahme (2): der Nachweis darf am Antragstag nicht vor dem Tag liegen, der ein Jahr früher liegt
(Grenze eingeschlossen). `none`, wenn der Antrag vor der Fassung liegt oder der Nachweis nach dem Antrag datiert ist. -/
def nachweisAktuell (nachweis antrag : Datum) : Option Bool :=
  if Datum.le geltungsbeginn antrag && Datum.le nachweis antrag then
    some (Datum.le antrag (Datum.plusJahre nachweis 1))
  else none

/-- Grenzfall des Nachweises (§ 8 Abs 2a): am Jahrestag noch aktuell, einen Tag später nicht mehr. -/
theorem nachweisAktuell_grenze :
    nachweisAktuell ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧
    nachweisAktuell ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some false := by decide

/-- Klemmregel über das Schaltjahr: ein Nachweis vom 29. Februar 2028 ist am 28. Februar 2029 noch aktuell. -/
theorem nachweisAktuell_schaltjahr :
    nachweisAktuell ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = some true ∧
    nachweisAktuell ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = some false := by decide

/-- Eingaben für § 8 Abs 2 K-HKG. Tatsachen sind Pflichtfelder, ohne Voreinstellung. -/
structure NutzungsEingaben where
  /-- Z 1: die Erklärung zum Heilvorkommen ist ausgesprochen. -/
  erklaert : Bool
  /-- Z 2: hygienisch und technisch einwandfreie Gewinnung bzw. Aufbereitung ist gewährleistet. -/
  hygienisch : Bool
  /-- Gilt die Ortsgebundenheit nach Z 3? Nur dann prüft der Text den Mindestgehalt am Ort. -/
  ortsgebunden : Bool
  /-- Z 3: Mindestgehalt auch am Ort der Anwendung gewährleistet (nur bei ortsgebundener Nutzung). -/
  mindestgehaltAmOrt : Bool

/-- Ergebnis des § 8 Abs 2 K-HKG. `nichtBelegt` heißt: die Bewilligung ist nach Abs 2 nicht geboten;
ob sie versagt werden muss, sagt der Text nicht. -/
inductive Nutzungsanspruch where
  | besteht
  | nichtBelegt
  deriving DecidableEq, Repr

/-- § 8 Abs 2 K-HKG: Die Bewilligung ist zu erteilen, wenn Z 1 bis 3 erfüllt sind und der Nachweis aktuell ist. -/
def nutzungsanspruch (e : NutzungsEingaben) (nachweisAktuellJa : Bool) : Nutzungsanspruch :=
  if e.erklaert && e.hygienisch && nachweisAktuellJa && (!e.ortsgebunden || e.mindestgehaltAmOrt) then
    .besteht
  else .nichtBelegt

/-- Ohne Erklärung zum Heilvorkommen besteht kein Anspruch nach § 8 Abs 2 (Z 1). -/
theorem kein_anspruch_ohne_erklaerung (e : NutzungsEingaben) (n : Bool) (h : e.erklaert = false) :
    nutzungsanspruch e n = .nichtBelegt := by
  simp [nutzungsanspruch, h]

/-- Beispiel, das alle Voraussetzungen erfüllt: Anspruch besteht. -/
example : nutzungsanspruch ⟨true, true, true, true⟩ true = .besteht := by decide

/-- Beispiel ohne Mindestgehalt am Ort: die Voraussetzung gilt, weil die Nutzung ortsgebunden ist. -/
example : nutzungsanspruch ⟨true, true, true, false⟩ true = .nichtBelegt := by decide

/-- Nicht ortsgebunden: der Mindestgehalt am Ort (Z 3) gilt nicht, der Anspruch besteht trotzdem. -/
example : nutzungsanspruch ⟨true, true, false, false⟩ true = .besteht := by decide

/-- § 7 Abs 1 K-HKG: Bekanntgabe binnen sechs Monaten nach Zustellung der Entscheidung.
Rechnerisches Ende (Annahme 1). Nur bei Erklärung auf Antrag (Eingabe `aufAntrag`); von Amts wegen gilt Abs 2 (nicht modelliert). -/
def meldefristEnde (zustellung : Datum) (aufAntrag : Bool) : Option Datum :=
  if aufAntrag then some (Datum.plusMonate zustellung 6) else none

/-- Grenzfall (Zustellung 31. August, Klemmregel): das rechnerische Ende ist der 28. Februar des Folgejahres. -/
theorem meldefrist_zustellung_grenze :
    meldefristEnde ⟨2026, 8, 31⟩ true = some ⟨2027, 2, 28⟩ ∧
    meldefristEnde ⟨2026, 8, 15⟩ true = some ⟨2027, 2, 15⟩ ∧
    meldefristEnde ⟨2026, 8, 31⟩ false = none := by decide

/-- Ergebnis des § 7 Abs 4 K-HKG. Die Fiktion ist nur nach dem rechnerischen Ende ausgegeben (Lesart). -/
inductive IndikationsStand where
  | untersagt
  | nochOffen
  | galtAlsAnerkannt
  deriving DecidableEq, Repr

/-- § 7 Abs 4 K-HKG: Untersagung binnen sechs Monaten nach Einlangen der Meldung. Eine Untersagung nach dem
rechnerischen Fristende ist ohne Wirkung. Lesart (Annahme 4): das rechnerische Ende ist das Ende; danach gelten die
Indikationen als anerkannt (`galtAlsAnerkannt`), vorher bleibt es offen. `pruefTag` ist der Tag der Prüfung. -/
def indikationsStand (einlangen : Datum) (untersagungAm : Option Datum) (pruefTag : Datum) : IndikationsStand :=
  let ende := Datum.plusMonate einlangen 6
  match untersagungAm with
  | some u => if Datum.le u ende then .untersagt else (if Datum.lt ende pruefTag then .galtAlsAnerkannt else .nochOffen)
  | none => if Datum.lt ende pruefTag then .galtAlsAnerkannt else .nochOffen

/-- Eine Untersagung nach dem rechnerischen Fristende hat keine Wirkung: am Ende selbst bleibt es offen. -/
theorem untersagung_nach_frist_ohne_wirkung :
    indikationsStand ⟨2026, 1, 10⟩ (some ⟨2026, 8, 11⟩) ⟨2026, 7, 10⟩ = .nochOffen := by decide

/-- Beispiel: Untersagung am letzten Tag der Frist ist noch rechtzeitig. -/
example : indikationsStand ⟨2026, 1, 10⟩ (some ⟨2026, 7, 10⟩) ⟨2026, 8, 11⟩ = .untersagt := by decide

/-- Beispiel: ohne Untersagung gilt die Anerkennung einen Tag nach dem Ende als eingetreten (Lesart). -/
example : indikationsStand ⟨2026, 1, 10⟩ none ⟨2026, 7, 11⟩ = .galtAlsAnerkannt := by decide

/-- Ergebnis des Kurort-Arzt-Erfordernisses nach § 23 Abs 1 lit d K-HKG. -/
inductive ArztRegel where
  | arztImKurort
  | arztInAngemessenerEntfernung
  deriving DecidableEq, Repr

/-- § 23 Abs 1 lit d K-HKG: bei einer jährlichen Frequenz von weniger als 1000 Kurgästen genügt ein Arzt in
angemessener Entfernung; was angemessen ist, regelt der Text nicht (offen, nicht modelliert). -/
def arztRegel (gaeste : Nat) : ArztRegel :=
  if gaeste < 1000 then .arztInAngemessenerEntfernung else .arztImKurort

/-- Grenze der Frequenz: 999 Kurgäste genügt die Entfernung, 1000 nicht mehr. -/
theorem arztRegel_grenze :
    arztRegel 999 = .arztInAngemessenerEntfernung ∧ arztRegel 1000 = .arztImKurort := by decide

/-- § 21 Abs 1 K-HKG: Sperre zu verfügen, wenn a) ohne Bewilligung betrieben wird, b) entgegen § 20 betrieben
wird oder c) Auflagen nicht erfüllt sind und dadurch der gesicherte Betrieb nicht mehr gewährleistet ist.
Die Eingaben sind Tatsachen; die Bewertung des Satzes c) ist eine Eingabe. -/
def sperreZuVerfuegen (ohneBewilligung entgegenSec20 auflagenNichtErfuellt gesicherterBetriebFehlt : Bool) : Bool :=
  ohneBewilligung || entgegenSec20 || (auflagenNichtErfuellt && gesicherterBetriebFehlt)

/-- Beispiel: Ein Betrieb ohne Bewilligung wird gesperrt. -/
example : sperreZuVerfuegen true false false false = true := by decide

/-- Beispiel: Nicht erfüllte Auflagen allein genügen nicht, der gesicherte Betrieb muss fehlen (Satz c). -/
example : sperreZuVerfuegen false false true false = false := by decide

/-- § 28 Abs 1 K-HKG: Geldstrafe bis zu 5.000 Euro (in Cent). Für Taten vor der Fassung `none`. -/
def strafrahmen (tat : Datum) : Option Nat :=
  if Datum.le geltungsbeginn tat then some 500000 else none

/-- Vor dem 1. April 2021 ist der Strafrahmen im Modell nicht angegeben (frühere Fassung nicht gelesen). -/
theorem strafrahmen_vor_fassung : strafrahmen ⟨2020, 6, 1⟩ = none := by decide

/-- Beispiel: Tat am 1. April 2021 unter der geltenden Fassung. -/
example : strafrahmen ⟨2021, 4, 1⟩ = some 500000 := by decide

end AustrianLawLean.KHKG.Heilvorkommen
