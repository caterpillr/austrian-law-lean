import AustrianLawLean.Heilvorkommen.Fristen

/-!
# Kärntner Heilvorkommen- und Kurortegesetz (K-HKG): Nutzungsbewilligung, Nachweise, Fristen, Analysen, Kurort-Arzt, Sperre, Strafe

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `10000024` (K-HKG), Stand der Abfrage 29. Dezember 2026.
Dokumentnummern der hier zitierten Bestimmungen (Fassung seit 1. April 2021, LGBl. Nr. 31/2021):
§ 3 `LKT40015497`, § 7 `LKT40015499`, § 8 `LKT40015500`, § 10 `LKT40015502`, § 18a `LKT40015505`, § 21 `LKT40009312`
(seit 1. Januar 2014), § 23 `LKT40015507`, § 24a `LKT40015509`, § 28 `LKT40015510`, Anlage 1 `LKT40015496`; seit 1. Januar 1963 unverändert: § 12
`LKT12000072`, § 20 `LKT12000080`; § 13 `LKT40009308` (seit 1. Januar 2014).

Zitate (wörtlich nach dem RIS-Text):
* **§ 8 Abs 2 K-HKG:** „Die Nutzungsbewilligung ist zu erteilen, wenn 1. die Erklärung zum Heilvorkommen ausgesprochen worden ist, 2. die hygienisch und technisch einwandfreie Gewinnung beziehungsweise Aufbereitung der Produkte des Heilvorkommens gewährleistet ist, 3. bei ortsgebundener Nutzung […] auch am Ort der Anwendung das Vorhandensein des Mindestgehaltes im Sinne des § 2 Abs. 1 Z 2 gewährleistet ist.“
* **§ 8 Abs 2a K-HKG:** „Die Nachweise dürfen zum Zeitpunkt der Antragstellung nicht älter als ein Jahr sein.“
* **§ 7 Abs 1 K-HKG:** Bekanntgabe der Indikationen „binnen sechs Monaten nach Zustellung der Entscheidung“.
* **§ 7 Abs 4 K-HKG:** „Erfolgt die Untersagung nicht binnen sechs Monaten nach Einlangen der Meldung, gelten die gemeldeten Indikationen und therapeutischen Anwendungsformen als anerkannt.“
* **§ 8 Abs 2 Z 3 K-HKG, zweiter Satz:** „Bei Säuerlingen für Badekuren genügt eine Menge von 700 mg/kg freies Kohlendioxyd als Mindestwert am Nutzungsort.“
* **§ 3 Abs 1 Z 4 K-HKG:** „eine Analyse des Vorkommens, die nicht älter als ein Jahr sein darf“
* **§ 9 Abs 2a K-HKG** (Vertriebsbewilligung), zweiter Satz: „Die Nachweise dürfen zum Zeitpunkt der Antragstellung nicht älter als ein Jahr sein.“
* **§ 10 Abs 2 K-HKG:** „Für einfache kalte Quellen (Akratopegen) ist eine Vollanalyse nicht erforderlich.“
* **Anlage 1, Art II Abs 3 (LGBl. Nr. 31/2021):** Bewilligungen für Kuranstalten nach dem früheren II. Teil „sind bis 1. Jänner 2030 auf Antrag an Art. I dieses Gesetzes anzupassen. Erfolgt keine Anpassung, sind die entsprechenden Bewilligungen zu widerrufen.“
* **§ 10 Abs 1 K-HKG:** „mindestens alle zwanzig Jahre eine Vollanalyse und mindestens alle fünf Jahre eine Kontrollanalyse“
* **§ 12 Abs 1 K-HKG:** „auch nicht binnen zwei Jahren nach entsprechender Aufforderung durch die Landesregierung mit einer zureichenden Ausnützung begonnen wird“
* **§ 13 Z 3 K-HKG:** „innerhalb eines Jahres nach Entscheidung der Landesregierung die Feststellung des Entschädigungsbetrages bei jenem Bezirksgericht zu begehren“
* **§ 18a Abs 4 K-HKG:** „Wenn binnen vier Wochen ab dem Einlangen der Kuranstaltsordnung bei der Bezirksverwaltungsbehörde von dieser keine Bedenken vorgebracht werden, gilt die Kuranstaltsordnung oder deren Änderung als bedenkenfrei.“
* **§ 20 Abs 3 K-HKG:** „ein geeigneter Stellvertreter binnen einer Frist von acht Wochen, gerechnet vom Zeitpunkt des Todes des bisher Berechtigten, nicht bestellt“
* **§ 24a Abs 1 und 2 K-HKG:** „Binnen sechs Monaten nach der Erklärung eines Gebietes zum heilklimatischen Kurort hat die Gemeinde die Indikationen der Landesregierung bekanntzugeben.“ „Kurorte haben mindestens alle zehn Jahre den schriftlichen Nachweis zu erbringen, dass die Voraussetzungen gemäß § 23 noch vorliegen.“
* **§ 23 Abs 1 Z 3 lit d K-HKG** (Voraussetzung der Erklärung zum Kurort, „Ein Gebiet darf nur dann zum Kurort erklärt werden, wenn“): „die dauernde Anwesenheit mindestens eines Arztes im Kurort oder, bei einer jährlichen Frequenz von weniger als 1000 Kurgästen, das Vorhandensein eines Arztes in angemessener Entfernung“.
* **§ 21 Abs 1 K-HKG:** „die Sperre von Kuranstalten und Kureinrichtungen zu verfügen, wenn“ a) der Betrieb ohne Bewilligung nach § 14 oder § 19 erfolgt, b) der Betrieb entgegen § 20 erfolgt, c) Auflagen nicht erfüllt sind und dadurch der gesicherte Betrieb nicht mehr gewährleistet ist.
* **§ 28 Abs 1 K-HKG:** „mit Geldstrafe bis zu 5.000 Euro zu bestrafen. Der Versuch ist strafbar. Eine Ersatzfreiheitsstrafe darf nicht verhängt werden.“

Annahmen (Lesarten):
(1) Monate und Jahre werden kalendarisch gerechnet, mit der Klemmregel des Grundlagenmoduls (fehlt der Tag im Zielmonat, gilt der letzte Tag dieses Monats).
(2) „Nicht älter als ein Jahr“ zum Zeitpunkt der Antragstellung: Ein Nachweis vom selben Tag des Vorjahres ist noch nicht älter als ein Jahr (Grenze eingeschlossen). Das ist eine Lesart; der Text entscheidet den Jahrestag selbst nicht.
(3) Die Nachweis- und Strafefunktionen geben für Anträge und Taten vor dem 1. April 2021 `none` aus („nicht geprüft“). § 7 Abs 1 und 4 hatte schon in der Fassung seit 1. Januar 2014 (`LKT40009305`) dieselben sechs Monate; die Funktionen dazu rechnen ab diesem Tag.
(4) Fristenden an freien Tagen und das Frühjahr 2020 behandelt `Heilvorkommen.Fristen` (dort Annahmen 1 und 2): In beiden Fällen ist das Ergebnis `offen` bzw. `fraglich`, nicht „abgelaufen“. Das Nachweisalter ist keine laufende Frist und wird nicht verschoben.
(5) § 8 Abs 2 sagt, wann die Bewilligung zu erteilen ist, nicht, dass sie bei fehlenden Voraussetzungen versagt werden muss. Fehlt eine Voraussetzung, ergibt das Modell daher „nicht belegt“ und nie „nein“.
Fiktion und Unterlagen: § 7 Abs 1 verlangt zur Meldung ein Gutachten; bei § 18a Abs 4 ist die Kuranstaltsordnung selbst vorzulegen. Ob eine Eingabe ohne diese Unterlagen die Frist auslöst, sagt das Gesetz nicht. Eine
Fiktion gibt das Modell daher nur, wenn die Vollständigkeit feststeht (Eingabe); sonst ist sie offen.

## Geltungsbeginn

§ 3, § 7, § 8, § 9, § 10, § 18a, § 23, § 24a und § 28 gelten in der heutigen Fassung seit 1. April 2021 (LGBl. Nr. 31/2021); § 13 und § 21 seit 1. Januar 2014; § 12 und § 20 seit 1. Januar 1963. Für Sachverhalte vor dem jeweiligen Tag geben die Frist-, Nachweis- und Strafefunktionen `none` aus (bei § 7 ab 1. Januar 2014, Annahme 3; bei § 12 und § 20 ab 1. Januar 1963); `arztRegel`, `nutzungsanspruch`, `sperreZuVerfuegen`, `vollanalyseSpaetestens` und `kurortNachweisSpaetestens` haben keinen Stichtag und geben die heutige Regel. Anlage 1 Artikel II Abs 4: die Strafe nach dem Schlussteil des § 28 Abs 1 gilt für Übertretungen nach dem Inkrafttreten.

**Altbestand (§ 29):** Vor 1930 bzw. nach dem Gesetz LGBl. Nr. 43/1930 anerkannte Quellen gelten unter den Bedingungen des § 29 Abs 1 als Heilvorkommen; ihre Nutzung und Kuranstalten brauchen nach § 29 Abs 2 keine neue Bewilligung, wenn eine alte besteht und bis 1. Jänner 1963 nicht widerrufen wurde. „Ohne Bewilligung“ bei `sperreZuVerfuegen` meint daher eine nach dem Gesetz erforderliche Bewilligung.

## Rechtsprechung

Im RIS unter dem Titel des Gesetzes abgefragt (Vwgh, Lvwg, Vfgh): kein Rechtssatz verzeichnet (Stand 29. Dezember 2026). Es gibt daher keinen Rechtssatz, auf den sich ein Satz dieses Moduls stützt.

## Befunde

* **Ein Nachweis, der am Antragstag über ein Jahr alt ist, erfüllt § 8 Abs 2a nicht und damit nicht den Anspruch nach Abs 2.** Ob die Behörde dann versagen muss, sagt der Text nicht. Die Grenze liegt am Jahrestag (`nachweisAktuell_grenze_ktn`).
* **Die Untersagung nach § 7 Abs 4 wirkt nur innerhalb von sechs Monaten (bei vollständiger Meldung);** zum Beispiel ändert eine Untersagung einen Monat danach nichts daran, dass die Indikationen als anerkannt gelten (`untersagung_nach_frist_ohne_wirkung`). Fällt das Ende auf ein Wochenende oder in die Zeit des Frühjahrs 2020, ist das offen (`indikationen_2020_offen`).
* **Die Erklärung zum Kurort setzt ab 1000 Kurgästen im Jahr einen dauernd anwesenden Arzt im Ort voraus** (`arztRegel_grenze`); darunter genügt ein Arzt in angemessener Entfernung, was „angemessen“ ist, sagt der Text nicht.
* **Die Strafe ist seit 1. April 2021 bis 5.000 Euro; für frühere Taten gibt das Modell `none` aus** (`strafrahmen_vor_fassung_ktn`).

## Nicht modelliert

* § 3 (Antrag und Unterlagen: die Analyse nach Z 4 und das Gutachten nach Z 5 dürfen nicht älter als ein Jahr sein, ein Bezugstag ist nicht genannt).
* § 1, § 2 (Begriffe und Mindestgehalte: Analysen als Tatsachen), § 4 bis § 6 (Erklärung von Amts wegen, Gutachten, Bezeichnung), § 9 außer der Nachweisfrist des Abs 2a (wie § 8 Abs 2a, `nachweisAktuell`) und § 11 (Werbung: Verbote; Abs 2 knüpft an die Meldung nach § 7).
* § 7 Abs 2 (Meldung bei Erklärung von Amts wegen spätestens mit dem Antrag nach § 8): an einen Antrag geknüpft, keine eigene Frist; § 7 Abs 3 (Gutachten): Verfahren.
* § 14 bis § 19a außer § 18a Abs 4 (Betriebsbewilligung, Voraussetzungen, Verfahren, Hygiene, Änderungen, Verschwiegenheit): Voraussetzungen sind Wertungen oder Tatsachen ohne Zahl.
* § 20 Abs 1 und 2 (Anzeige des Übergangs, Stellvertreter); § 22, § 23 Abs 1 Z 1 bis 3 außer lit d, § 24 (Kurort: Voraussetzungen als Wertungen), § 25 (überholt).
* § 26, § 27 (Widerruf, Verständigung): Wertungen und Behördenpflicht.
* § 28 Abs 1 Satz 1 (Subsidiarität gegenüber strengerer Strafdrohung) und § 28 Abs 2 (Verantwortung bei Prospekten).
* § 29 Abs 1 und 2 (oben beschrieben), Abs 3, 4 und 6 (Zurücknahme bzw. Widerruf alter Erklärungen und Bewilligungen, Wertungen), Abs 5 (alte Kurorte gelten weiter), § 30 (Inkrafttreten). Anlage 1: nur die Anpassungsfrist bis 2030 ist modelliert; die Beträge 2180 Euro und S 30.000 sind überholt.
* Die Fassungen vor den genannten Daten sind, außer § 7, nicht gelesen.
Keine Rechtsauskunft. Siehe README.

## Stellen ohne Rechenregel

@nicht-modelliert 10000024/p10/abs3: Verfahren und Behördenpflichten, keine Rechenregel
@nicht-modelliert 10000024/p10/abs4: Verfahren und Behördenpflichten, keine Rechenregel
@nicht-modelliert 10000024/p10/abs5: Verfahren und Behördenpflichten, keine Rechenregel
@nicht-modelliert 10000024/p12/t1: Enteignung bei Nichtnutzung: Verfahren
@nicht-modelliert 10000024/p12/abs2: Enteignung bei Nichtnutzung: Verfahren
@nicht-modelliert 10000024/p12/abs3: Enteignung bei Nichtnutzung: Verfahren
@nicht-modelliert 10000024/p13/t1: Enteignungsverfahren; gerechnet wird nur die Frist der Z 3
@nicht-modelliert 10000024/p13/z1: Enteignungsverfahren; gerechnet wird nur die Frist der Z 3
@nicht-modelliert 10000024/p13/z2: Enteignungsverfahren; gerechnet wird nur die Frist der Z 3
@nicht-modelliert 10000024/p13/z4: Enteignungsverfahren; gerechnet wird nur die Frist der Z 3
@nicht-modelliert 10000024/p13/z5: Enteignungsverfahren; gerechnet wird nur die Frist der Z 3
@nicht-modelliert 10000024/p18a/abs1: Inhalt der Kuranstaltsordnung
@nicht-modelliert 10000024/p18a/abs2: Inhalt der Kuranstaltsordnung
@nicht-modelliert 10000024/p18a/abs3: Inhalt der Kuranstaltsordnung
@nicht-modelliert 10000024/p18a/abs5: Inhalt der Kuranstaltsordnung
@nicht-modelliert 10000024/p20/t1: Anzeige und Stellvertreter: Tatsachen; gerechnet wird Abs 3
@nicht-modelliert 10000024/p20/abs1: Anzeige und Stellvertreter: Tatsachen; gerechnet wird Abs 3
@nicht-modelliert 10000024/p20/abs2: Anzeige und Stellvertreter: Tatsachen; gerechnet wird Abs 3
@nicht-modelliert 10000024/p21/abs2: Verfahren und Behördenpflichten, keine Rechenregel
@nicht-modelliert 10000024/p23/abs2: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 10000024/p23/abs3: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 10000024/p24a/abs3: Verfahren und Behördenpflichten, keine Rechenregel
@nicht-modelliert 10000024/p28/abs2: Verfall und Verfahren zur Strafe
@nicht-modelliert 10000024/p7/abs2: Verfahren zur Meldung der Indikationen
@nicht-modelliert 10000024/p7/abs3: Verfahren zur Meldung der Indikationen
@nicht-modelliert 10000024/p8/abs1: Antrag, Gutachten und Bewilligungspflicht; gerechnet wird Abs 2 und 2a
@nicht-modelliert 10000024/p8/abs3: Antrag, Gutachten und Bewilligungspflicht; gerechnet wird Abs 2 und 2a
@nicht-modelliert 10000024/p8/abs4: Antrag, Gutachten und Bewilligungspflicht; gerechnet wird Abs 2 und 2a
-/
-- Modultabelle: §§ 7, 8, 9, 10, 12, 13, 18a, 20, 21, 23, 24a, 28 und Anlage 1 K-HKG | `nachweisAktuell_grenze_ktn`, `untersagung_nach_frist_ohne_wirkung`

namespace AustrianLawLean.KHKG.Heilvorkommen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Heilvorkommen.Fristen

/-- Geltungsbeginn der Fassung, aus der dieses Modul liest (LGBl. Nr. 31/2021). -/
def geltungsbeginn : Datum := ⟨2021, 4, 1⟩

/-- § 8 Abs 2a K-HKG: Die Nachweise dürfen zum Zeitpunkt der Antragstellung nicht älter als ein Jahr sein.
Annahme (2), Grenze eingeschlossen: Der Antrag darf nicht nach dem ersten Jahrestag des Nachweises liegen. Dieselbe Regel gilt nach
§ 9 Abs 2a für die Vertriebsbewilligung. `none`, wenn der Antrag vor der Fassung liegt oder der Nachweis nach dem Antrag datiert ist.
@key p8/abs2a/satz2 -/
def nachweisAktuell (nachweis antrag : Datum) : Option Bool :=
  if Datum.le geltungsbeginn antrag then nichtAelterAlsMonate 12 nachweis antrag else none

/-- Grenzfall des Nachweises (§ 8 Abs 2a): am Jahrestag noch aktuell, einen Tag später nicht mehr. -/
theorem nachweisAktuell_grenze_ktn :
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

/-- § 8 Abs 2 K-HKG: Die Bewilligung ist zu erteilen, wenn Z 1 bis 3 erfüllt sind und der Nachweis aktuell ist.
@key p8/abs2 -/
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

/-- Geltungsbeginn der Fassung, ab der § 7 Abs 1 und 4 dieselben sechs Monate enthält (`LKT40009305`). -/
def geltungsbeginnIndikationen : Datum := ⟨2014, 1, 1⟩

/-- § 7 Abs 1 K-HKG: Ist die Bekanntgabe am Tag `meldetag` rechtzeitig (binnen sechs Monaten nach Zustellung der
Entscheidung)? Nur bei Erklärung auf Antrag (`aufAntrag`); von Amts wegen gilt Abs 2.
@key p7/abs1/satz1 -/
def meldungRechtzeitig (zustellung : Datum) (aufAntrag : Bool) (meldetag : Datum) : Option Wertung :=
  if aufAntrag && Datum.le geltungsbeginnIndikationen zustellung then monatsfrist zustellung 6 meldetag else none

/-- Zustellung am 31. August 2026 (Klemmregel): das Ende ist Sonntag, 28. Februar 2027; am Montag danach ist es offen,
am Dienstag zu spät. -/
theorem meldefrist_zustellung_grenze :
    meldungRechtzeitig ⟨2026, 8, 31⟩ true ⟨2027, 2, 28⟩ = some .ja ∧
    meldungRechtzeitig ⟨2026, 8, 31⟩ true ⟨2027, 3, 1⟩ = some .offen ∧
    meldungRechtzeitig ⟨2026, 8, 31⟩ true ⟨2027, 3, 2⟩ = some .nein ∧
    meldungRechtzeitig ⟨2026, 8, 31⟩ false ⟨2027, 2, 1⟩ = none := by decide +kernel

/-- § 7 Abs 4 K-HKG: Untersagt die Landesregierung nicht binnen sechs Monaten nach Einlangen der Meldung, gelten die
Indikationen als anerkannt (`Stand.fiktion`); `Stand.erledigt` heißt rechtzeitig untersagt. `none` vor 2014 und bei
unmöglichen Eingaben.
@key p7/abs4 -/
def indikationsStand (einlangen : Datum) (untersagungAm : Option Datum) (pruefTag : Datum)
    (unterlagenVollstaendig : Wertung) : Option Stand :=
  if Datum.le geltungsbeginnIndikationen einlangen then (monatsFiktion einlangen 6 untersagungAm pruefTag).map (nurVollstaendig unterlagenVollstaendig) else none

/-- Eine Untersagung nach dem Fristende wirkt nicht: Meldung am 10. Jänner 2026, Frist bis Freitag, 10. Juli; Untersagung
am 11. August, geprüft am 1. September. -/
theorem untersagung_nach_frist_ohne_wirkung :
    indikationsStand ⟨2026, 1, 10⟩ (some ⟨2026, 8, 11⟩) ⟨2026, 9, 1⟩ .ja = some .fiktion := by decide +kernel

/-- Am letzten Tag der Frist untersagt ist rechtzeitig; ohne Untersagung tritt die Fiktion am nächsten Tag ein. -/
example : indikationsStand ⟨2026, 1, 10⟩ (some ⟨2026, 7, 10⟩) ⟨2026, 8, 11⟩ .ja = some .erledigt ∧
    indikationsStand ⟨2026, 1, 10⟩ none ⟨2026, 7, 10⟩ .ja = some .nochOffen ∧
    indikationsStand ⟨2026, 1, 10⟩ none ⟨2026, 7, 11⟩ .ja = some .fiktion := by decide +kernel

/-- Meldung am 1. Oktober 2019: Am 10. April 2020 ist wegen des Frühjahrs 2020 offen, ob die Frist abgelaufen ist. -/
theorem indikationen_2020_offen :
    indikationsStand ⟨2019, 10, 1⟩ none ⟨2020, 4, 10⟩ .ja = some .fraglich := by decide +kernel

/-- § 24a Abs 1 K-HKG: Die Gemeinde hat die Indikationen binnen sechs Monaten nach der Erklärung zum heilklimatischen
Kurort bekanntzugeben (§ 7 Abs 3 und 4 gelten sinngemäß). Die Bestimmung nennt nur den heilklimatischen Kurort, nicht den
Luftkurort. `none` vor dem 1. April 2021.
@key p24a/abs1/satz1 -/
def gemeindeMeldungRechtzeitig (erklaerung meldetag : Datum) : Option Wertung :=
  if Datum.le geltungsbeginn erklaerung then monatsfrist erklaerung 6 meldetag else none

/-- § 24a Abs 2 K-HKG: spätester Tag des nächsten Nachweises (Kurorte) und Gutachtens (heilklimatische Kurorte und
Luftkurorte), zehn Jahre nach dem letzten (**Lesart**: gerechnet ab dem letzten Nachweis).
@key p24a/abs2/satz1 -/
def kurortNachweisSpaetestens (letzter : Datum) : Datum := Datum.plusJahre letzter 10

/-- § 18a Abs 4 K-HKG: Die Kuranstaltsordnung gilt als bedenkenfrei, wenn die Bezirksverwaltungsbehörde binnen vier
Wochen ab Einlangen keine Bedenken vorbringt.
@key p18a/abs4/satz3 -/
def kuranstaltsordnungStand (einlangen : Datum) (bedenkenAm : Option Datum) (pruefTag : Datum)
    (unterlagenVollstaendig : Wertung) : Option Stand :=
  if Datum.le geltungsbeginn einlangen then (wochenFiktion einlangen 4 bedenkenAm pruefTag).map (nurVollstaendig unterlagenVollstaendig) else none

/-- § 20 Abs 3 K-HKG: Ist der Stellvertreter am Tag `bestellung` rechtzeitig bestellt (binnen acht Wochen ab dem Tod)?
@key p20/abs3 -/
def stellvertreterRechtzeitig (tod bestellung : Datum) : Option Wertung :=
  if Datum.le ⟨1963, 1, 1⟩ tod then wochenfrist tod 8 bestellung else none

/-- § 12 Abs 1 K-HKG: Ist der Beginn einer zureichenden Ausnützung am Tag `beginn` noch binnen zwei Jahren nach der
Aufforderung? Ein „nein“ ist eine der Voraussetzungen der Enteignung, nicht schon die Enteignung.
@key p12/abs1 -/
def ausnuetzungRechtzeitig (aufforderung beginn : Datum) : Option Wertung :=
  if Datum.le ⟨1963, 1, 1⟩ aufforderung then monatsfrist aufforderung 24 beginn else none

/-- § 13 Z 3 K-HKG: Feststellung des Entschädigungsbetrages beim Bezirksgericht innerhalb eines Jahres nach der
Entscheidung der Landesregierung. **Vereinfachung:** Für das Frühjahr 2020 rechnet das Modell wie für Behördenfristen;
für das Gericht gälte das 1. COVID-19-JuBG (nicht nachgelesen). Das Ergebnis ist dort höchstens zu oft `offen`.
@key p13/z3 -/
def entschaedigungBegehrenRechtzeitig (entscheidung begehren : Datum) : Option Wertung :=
  if Datum.le geltungsbeginnIndikationen entscheidung then monatsfrist entscheidung 12 begehren else none

/-- Beispiele zu §§ 12, 13, 18a, 20 und 24a: letzter Tag und der Tag danach. -/
example : ausnuetzungRechtzeitig ⟨2024, 3, 4⟩ ⟨2026, 3, 4⟩ = some .ja ∧
    ausnuetzungRechtzeitig ⟨2024, 3, 4⟩ ⟨2026, 3, 5⟩ = some .nein ∧
    entschaedigungBegehrenRechtzeitig ⟨2025, 3, 4⟩ ⟨2026, 3, 4⟩ = some .ja ∧
    entschaedigungBegehrenRechtzeitig ⟨2025, 3, 4⟩ ⟨2026, 3, 5⟩ = some .nein ∧
    kuranstaltsordnungStand ⟨2026, 3, 2⟩ none ⟨2026, 3, 30⟩ .ja = some .nochOffen ∧
    kuranstaltsordnungStand ⟨2026, 3, 2⟩ none ⟨2026, 3, 31⟩ .ja = some .fiktion ∧
    stellvertreterRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    stellvertreterRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 3⟩ = some .nein ∧
    gemeindeMeldungRechtzeitig ⟨2026, 1, 28⟩ ⟨2026, 7, 29⟩ = some .nein ∧
    kurortNachweisSpaetestens ⟨2026, 3, 2⟩ = ⟨2036, 3, 2⟩ := by decide +kernel

/-- Ergebnis des Kurort-Arzt-Erfordernisses nach § 23 Abs 1 Z 3 lit d K-HKG. -/
inductive ArztRegel where
  | arztImKurort
  | arztInAngemessenerEntfernung
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Z 3 lit d K-HKG (Voraussetzung der Erklärung zum Kurort): bei einer jährlichen Frequenz von weniger als 1000 Kurgästen genügt ein Arzt in
angemessener Entfernung; was angemessen ist, regelt der Text nicht (offen, nicht modelliert).
@key p23/abs1/z3/litd -/
def arztRegel (gaeste : Nat) : ArztRegel :=
  if gaeste < 1000 then .arztInAngemessenerEntfernung else .arztImKurort

/-- Grenze der Frequenz: 999 Kurgäste genügt die Entfernung, 1000 nicht mehr. -/
theorem arztRegel_grenze :
    arztRegel 999 = .arztInAngemessenerEntfernung ∧ arztRegel 1000 = .arztImKurort := by decide

/-- § 21 Abs 1 K-HKG: Sperre zu verfügen, wenn a) ohne Bewilligung betrieben wird, b) entgegen § 20 betrieben
wird oder c) Auflagen nicht erfüllt sind und dadurch der gesicherte Betrieb nicht mehr gewährleistet ist.
Die Eingaben sind Tatsachen; die Bewertung des Satzes c) ist eine Eingabe.
@key p21/abs1 -/
def sperreZuVerfuegen (ohneBewilligung entgegenSec20 auflagenNichtErfuellt gesicherterBetriebFehlt : Bool) : Bool :=
  ohneBewilligung || entgegenSec20 || (auflagenNichtErfuellt && gesicherterBetriebFehlt)

/-- Beispiel: Ein Betrieb ohne Bewilligung wird gesperrt. -/
example : sperreZuVerfuegen true false false false = true := by decide

/-- Beispiel: Nicht erfüllte Auflagen allein genügen nicht, der gesicherte Betrieb muss fehlen (Satz c). -/
example : sperreZuVerfuegen false false true false = false := by decide

/-- § 28 Abs 1 K-HKG: Geldstrafe bis zu 5.000 Euro (in Cent). Für Taten vor der Fassung `none`.
@key p28/abs1 -/
def strafrahmen (tat : Datum) : Option Nat :=
  if Datum.le geltungsbeginn tat then some 500000 else none

/-- Vor dem 1. April 2021 ist der Strafrahmen im Modell nicht angegeben (frühere Fassung nicht gelesen). -/
theorem strafrahmen_vor_fassung_ktn : strafrahmen ⟨2020, 6, 1⟩ = none := by decide

/-- Beispiel: Tat am 1. April 2021 unter der geltenden Fassung. -/
example : strafrahmen ⟨2021, 4, 1⟩ = some 500000 := by decide

/-- § 10 Abs 1 und 2 K-HKG: spätester Tag der nächsten Vollanalyse; für Akratopegen (einfache kalte Quellen) ist keine
erforderlich (`none`).
@key p10/abs1, p10/abs2 -/
def vollanalyseSpaetestens (letzte : Datum) (akratopege : Bool) : Option Datum :=
  if akratopege then none else some (analyseSpaetestens letzte .voll)

/-- Akratopegen brauchen keine Vollanalyse. -/
theorem akratopege_ohne_vollanalyse : ∀ d : Datum, vollanalyseSpaetestens d true = none := fun _ => rfl

/-- Beispiel: andere Quellen nach zwanzig Jahren. -/
example : vollanalyseSpaetestens ⟨2026, 3, 2⟩ false = some ⟨2046, 3, 2⟩ ∧
    vollanalyseSpaetestens ⟨2026, 3, 2⟩ true = none := by decide +kernel

/-- Anlage 1 Art II Abs 3 K-HKG: Ist eine alte Kuranstalt-Bewilligung (II. Teil, Fassung LGBl. Nr. 85/2013) am Tag `tag`
zu widerrufen, weil sie nicht angepasst wurde? `antragRechtzeitig` sagt, dass die Anpassung bis 1. Jänner 2030 beantragt wurde: Ob
dann der noch unerledigte Antrag genügt, sagt der Text nicht (`offen`). `none` vor dem 1. April 2021. -/
def altbewilligungZuWiderrufen (angepasst antragRechtzeitig : Bool) (tag : Datum) : Option Wertung :=
  if angepasst then (if Datum.le geltungsbeginn tag then some .nein else none) else
  match frist geltungsbeginn ⟨2030, 1, 1⟩ ⟨2030, 1, 1⟩ tag with
  | none => none
  | some .ja => some .nein
  | some .offen => some .offen
  | some .nein => if antragRechtzeitig then some .offen else some .ja

/-- Bis 1. Jänner 2030 kein Widerruf, am 2. Jänner offen (Feiertag), ab 3. Jänner zu widerrufen. -/
theorem altbewilligung_2030 : altbewilligungZuWiderrufen false false ⟨2030, 1, 1⟩ = some .nein ∧
    altbewilligungZuWiderrufen false false ⟨2030, 1, 2⟩ = some .offen ∧
    altbewilligungZuWiderrufen false false ⟨2030, 1, 3⟩ = some .ja ∧
    altbewilligungZuWiderrufen false true ⟨2030, 1, 3⟩ = some .offen ∧
    altbewilligungZuWiderrufen true false ⟨2030, 1, 3⟩ = some .nein := by decide +kernel

/-- Ohne feststehende Vollständigkeit keine Fiktion: Meldung am 10. Jänner 2026 ohne (oder mit fraglichem) Gutachten. -/
example : indikationsStand ⟨2026, 1, 10⟩ none ⟨2026, 9, 1⟩ .ja = some .fiktion ∧
    indikationsStand ⟨2026, 1, 10⟩ none ⟨2026, 9, 1⟩ .nein = some .fraglich ∧
    kuranstaltsordnungStand ⟨2026, 1, 10⟩ none ⟨2026, 9, 1⟩ .offen = some .fraglich := by decide +kernel

/-- Geltungsbeginn: am Tag davor keine Antwort, ab dem ersten Tag eine; dazu letzter Tag und Tag danach der einzelnen Fristen. -/
theorem geltung_und_fristen_ktn :
    nachweisAktuell ⟨2021, 1, 1⟩ ⟨2021, 3, 31⟩ = none ∧ nachweisAktuell ⟨2021, 1, 1⟩ ⟨2021, 4, 1⟩ = some true ∧
    strafrahmen ⟨2021, 3, 31⟩ = none ∧ strafrahmen ⟨2021, 4, 1⟩ = some 500000 ∧
    indikationsStand ⟨2013, 12, 31⟩ none ⟨2015, 1, 1⟩ .ja = none ∧ indikationsStand ⟨2014, 1, 1⟩ none ⟨2015, 1, 1⟩ .ja = some .fiktion ∧
    kuranstaltsordnungStand ⟨2021, 3, 31⟩ none ⟨2021, 7, 1⟩ .ja = none ∧ kuranstaltsordnungStand ⟨2021, 4, 1⟩ none ⟨2021, 7, 1⟩ .ja = some .fiktion ∧
    gemeindeMeldungRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 7, 12⟩ = some .ja ∧ gemeindeMeldungRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = some .nein ∧
    ausnuetzungRechtzeitig ⟨2027, 1, 12⟩ ⟨2029, 1, 12⟩ = some .ja ∧ ausnuetzungRechtzeitig ⟨2027, 1, 12⟩ ⟨2029, 1, 13⟩ = some .nein ∧
    entschaedigungBegehrenRechtzeitig ⟨2027, 1, 12⟩ ⟨2028, 1, 12⟩ = some .ja ∧
    entschaedigungBegehrenRechtzeitig ⟨2027, 1, 12⟩ ⟨2028, 1, 13⟩ = some .nein := by decide +kernel

end AustrianLawLean.KHKG.Heilvorkommen
