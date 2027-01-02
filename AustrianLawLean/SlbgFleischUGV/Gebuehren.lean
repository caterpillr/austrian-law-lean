import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Fleischuntersuchungsgebühren-Verordnung 2024 (S.FlUGebVO 2024): Tarif, Zuschläge, Mindestgebühr, Rückstandszuschlag und Entschädigung (§§ 1 bis 3)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20001475`, Stand 2. Jänner 2027 (abgefragt über den Nachtabruf vom
1. Jänner 2027).
Fassung: § 1 (`LSB40028069`), § 2 (`LSB40028070`), § 3 (`LSB40028071`), § 4 (`LSB40028072`), § 5 (`LSB40028073`), je ab 29. März 2024.

Die Verordnung gilt für Leistungen nach dem 29. März 2024 (§ 5); die Vorgängerverordnung 2023 (LGBl Nr 107/2022)
tritt damit außer Kraft und ist nicht modelliert. Grundlage: §§ 2 und 6 FlUGG 2008 (LGBl Nr 35/2009), dessen Text nicht in der
Bibliothek liegt: die Beträge der §§ 1 bis 3 stehen in der Verordnung selbst, nicht im Gesetz.

**Beträge in Cent.** Jede Funktion rechnet nur, wo der Text ohne Rundung auskommt; sonst `offen`. Der Text sieht keine
Valorisierung vor, die Beträge sind die der Fassung vom 2. Jänner 2027; eine spätere Änderung müsste nachgezogen werden.

**Lesarten (Annahmen):**
1. Die Ermäßigung nach Anm 1 zu den Tarifposten 1.5 und 1.6 gilt nur, wenn alle Voraussetzungen der Anmerkung vorliegen (Antrag,
   Zustimmung des Untersuchungsorgans, Betrieb mit einer Schlachtkapazität von mehr als 300 Tieren im Jahr, elektronische Daten). Fehlt eine, gilt der Regelsatz. Die
   Voraussetzungen sind Eingaben (Pflichtfeld, kein Standardwert).
2. Die Gebühr je Tier oder Partie (Tarifposten 1) wird je Einheit der Eingabe `anzahl` gerechnet; die Trichinenuntersuchung
   (TP 2) ist nicht gerechnet.
3. Der Text sagt nicht, ob der Zuschlag nach § 2 Abs 1 vor oder nach der Mindestgebühr des § 1 Abs 2 kommt. Wo beide
   Reihenfolgen denselben Betrag ergeben, steht er fest, sonst `offen`.
4. Ein Samstag, der zugleich Feiertag ist, zählt als Sonn- und Feiertag (100 %), wie bei der Steiermärkischen Verordnung.
5. Samstage sind Werktage (§ 1 Abs 1: „an Werktagen, ausgenommen Samstage“). Ein Samstag außerhalb 5:30 bis 22:00 Uhr fällt
   daher unter den Satz für Werktage zwischen 22:00 und 5:30 Uhr: 100 %.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 1 Abs 1 S.1 S.FlUGebVO 2024:** „Die Fleischuntersuchungsgebühren werden für folgende Maßnahmen an Werktagen, ausgenommen Samstage, jeweils in der Zeit zwischen 5:30 und 22:00 Uhr festgelegt:“
* **§ 1 Abs 2 S.FlUGebVO 2024:** „Die Mindestgebühr für Schlachttier- und Fleischuntersuchungen, Trichinenuntersuchungen und Überprüfungen gemäß § 11 Abs 4 FlUVO in einem Arbeitsgang am selben Ort beträgt 41,11 €.“
* **§ 2 Abs 1 S.FlUGebVO 2024:** „Die Gebühren gemäß § 1 erhöhen sich für Tätigkeiten an Samstagen in der Zeit zwischen 5:30 und 22:00 Uhr um 50 %, an Werktagen in der Zeit zwischen 22:00 und 5:30 Uhr und an Sonn- und Feiertagen um 100 %.“
* **§ 3 Abs 1 S.FlUGebVO 2024:** „Die Mindestentschädigung (§ 6 Abs 2 Z 1 FlUGG) beträgt 60 % der sich gemäß § 1 und § 2 Abs 1 ergebenden Gebühr, mindestens jedoch 38,67 € für Schlachttier- und Fleischuntersuchungen, Trichinenuntersuchungen und Überprüfungen gemäß § 11 Abs 4 FlUVO in einem Arbeitsgang am selben Ort.“

## Rechtsprechung

Keine Entscheidung gefunden: Titelabfrage im RIS-Index (VwGH, LVwG, VfGH) für „Salzburger Fleischuntersuchungsgebühren-Verordnung“,
ohne Norm-Abfrage.

## Geltungsbeginn

Die Verordnung gilt für Leistungen nach dem 29. März 2024 (§ 5). Für davor geben die Funktionen `nichtImModell` (die Vorgängerverordnung 2023
ist nicht modelliert); für den 29. März 2024 selbst `offen` (der Text sagt „nach diesem Zeitpunkt“, nicht, ob der Tag selbst dazugehört).

## Befunde

* **Die Ermäßigung für Schafe und Ziegen ist nie höher als der Regelsatz (`slbg_ermaessigung_nie_hoeher`).** Der ermäßigte Satz
  der Tarifposten 1.5 und 1.6 (3,24 und 2,16 Euro) liegt unter dem Regelsatz (3,78 Euro). Ohne alle vier Voraussetzungen bleibt es
  beim Regelsatz.
* **Werktags zwischen 5:30 und 22:00 Uhr gibt es keinen Zuschlag (`slbg_werktag_innen_kein_zuschlag`); am Samstag sind es 50 %, nachts und
  an Sonn- und Feiertagen 100 %.** Das gilt auch für die Samstagnacht (Lesart 5, `zuschlag_samstag_nacht_hundert`).
* **Die Mindestgebühr von 41,11 Euro greift bei einem einzelnen Schwein bis 25 kg (3,78 Euro) schon allein (`mindest_greift`).** Die
  Mindestentschädigung folgt einer eigenen Rechnung: 60 % der Gebühr, mindestens 38,67 Euro (`mindestentschaedigung`).
* **Der Rückstandszuschlag des § 2 Abs 2 rechnet je Einheit (je 1 000 Hühner, je 100 Puten, Gänse, Enten und Kaninchen, je Tier
  sonst)**. Eine Zahl, die keine volle Einheit ergibt, ist `offen` (`rueckstand_volle_einheit`), weil der Text kein Aufrunden nennt.

## Nicht modelliert

§ 1 Abs 3 (zwei Untersuchungsorgane bei Notschlachtung außerhalb des Schlachthofes: je Untersuchung ist `gebuehrArbeitsgang` einzeln
aufzurufen, die Regel selbst ist nicht als Satz modelliert); die Kontrollen nach § 54 LMSVG (TP 4, 30,21 Euro je angefangener Viertelstunde, auf die § 2 Abs 3 aufschlägt); die Trichinenuntersuchung (TP 2, 1,51 Euro) und die Überprüfung nach
§ 11 Abs 4 FlUVO (TP 3, 200 % von TP 1) sind nicht als Funktion modelliert; § 2 Abs 3 (Verwaltungsbeitrag 15,60 Euro je Kontrolle) und Abs 4 (Versand 1,70 Euro je Rechnung) sind nicht
modelliert, weil sie keine Voraussetzung ändern; § 3 Abs 2 bis 5 (Wegentschädigung je Kilometer, Probenentnahme 16,90 Euro,
Entschädigung je Viertelstunde in Betrieben über 1 000 GVE, Dokumentation 9,67 Euro) nicht modelliert; § 4 (Verweisungen auf FlUVO
und LMSVG) enthält keine Rechtsfolge.

-/

-- Modultabelle: § 1 Abs 1 und 2, § 2 Abs 1 und 2, § 3 Abs 1 S.FlUGebVO 2024 | `gebuehrArbeitsgang`, `zuschlagProzent`, `mindestentschaedigung`

namespace AustrianLawLean.SlbgFleischUGV.Gebuehren

open AustrianLawLean.Grundlagen (Datum)

/-- Ergebnis einer Gebührenberechnung in Cent. -/
inductive Ergebnis where
  /-- Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Der Text regelt diesen Fall nicht oder verlangt eine Rundung, die er nicht nennt. -/
  | offen
  /-- Das Datum liegt vor dem Inkrafttreten (29. März 2024): die Verordnung gilt nicht. -/
  | nichtImModell
  deriving DecidableEq, Repr

/-- Tierarten und Partien der Tarifposten 1.1 bis 1.12 (§ 1 Abs 1). -/
inductive Tierart where
  /-- TP 1.1: Rinder und Einhufer über 6 Monate. -/
  | rindEinhuferUeber6
  /-- TP 1.2: Rinder und Einhufer bis 6 Monate (Kälber, Fohlen). -/
  | rindEinhuferBis6
  /-- TP 1.3: Schweine über 25 kg. -/
  | schweinUeber25
  /-- TP 1.4: Schweine bis 25 kg (Ferkel). -/
  | schweinBis25
  /-- TP 1.5: Schafe und Ziegen über 6 Monate (Ermäßigung nach Anm 1). -/
  | schafZiegeUeber6
  /-- TP 1.6: Schafe und Ziegen bis 6 Monate (Schaflämmer, Ziegenkitze; Ermäßigung nach Anm 1). -/
  | schafZiegeBis6
  /-- TP 1.7: Wild aus freier Wildbahn. -/
  | wildFrei
  /-- TP 1.8: Farmwild. -/
  | farmwild
  /-- TP 1.9: Hühner (je Tier). -/
  | huhn
  /-- TP 1.10: Puten, Gänse und Enten (je Tier). -/
  | gefluegelGross
  /-- TP 1.11: Kaninchen und Hasenartige (je Tier). -/
  | kaninchen
  /-- TP 1.12: Fische (je Partie). -/
  | fisch
  deriving DecidableEq, Repr

/-- Gebühr je Tier bzw. Partie in Cent, Regelsatz (§ 1 Abs 1 TP 1.1 bis 1.12).

@key p1/abs1
-/
def tarif : Tierart → Nat
  | .rindEinhuferUeber6 => 1208
  | .rindEinhuferBis6 => 725
  | .schweinUeber25 => 725
  | .schweinBis25 => 378
  | .schafZiegeUeber6 => 378
  | .schafZiegeBis6 => 378
  | .wildFrei => 725
  | .farmwild => 725
  | .huhn => 6
  | .gefluegelGross => 14
  | .kaninchen => 60
  | .fisch => 3021

/-- Ermäßigter Satz in Cent nach Anm 1 zu TP 1.5 und 1.6 (3,24 und 2,16 Euro), sonst keiner.

@key p1/abs1
-/
def ermaessigt : Tierart → Option Nat
  | .schafZiegeUeber6 => some 324
  | .schafZiegeBis6 => some 216
  | _ => none

/-- Die Gebühr für `anzahl` Tiere oder Partien einer Art in Cent. `voraussetzungen`: alle vier Voraussetzungen der Anm 1
(Antrag, Zustimmung, Schlachtkapazität von mehr als 300 Tieren im Jahr, elektronische Daten). Fehlt eine, gilt der Regelsatz (Lesart 1). -/
def grundGebuehr (t : Tierart) (anzahl : Nat) (voraussetzungen : Bool) : Nat :=
  match voraussetzungen, ermaessigt t with
  | true, some r => r * anzahl
  | _, _ => tarif t * anzahl

/-- Die Ermäßigung senkt nie über den Regelsatz hinaus: bei gleicher Anzahl ist der Betrag höchstens der Regelsatz. -/
theorem slbg_ermaessigung_nie_hoeher (t : Tierart) (n : Nat) (v : Bool) :
    grundGebuehr t n v ≤ tarif t * n := by
  cases v <;> cases t <;> simp [grundGebuehr, ermaessigt, tarif] <;> omega

/-- Beispiel: Schafe über 6 Monate, zehn Tiere, alle Voraussetzungen: 32,40 Euro statt 37,80 Euro. -/
example : grundGebuehr .schafZiegeUeber6 10 true = 3240 ∧ grundGebuehr .schafZiegeUeber6 10 false = 3780 := by
  decide

/-- Art des Tages für den Zuschlag (§ 2 Abs 1). -/
inductive Tagesart where
  /-- Werktag, nicht Samstag. -/
  | werktag
  /-- Samstag (kein Feiertag). -/
  | samstag
  /-- Sonntag oder Feiertag (auch ein Samstag, der Feiertag ist, Lesart 4). -/
  | sonnUndFeiertag
  deriving DecidableEq, Repr

/-- Zuschlag in Prozent nach § 2 Abs 1 für einen Tag und eine Uhrzeit (Minuten seit Mitternacht, 0 bis 1439).
Werktage (ohne Samstag) zwischen 5:30 und 22:00 Uhr: 0 %; Werktag außerhalb: 100 %; Samstag zwischen 5:30 und 22:00 Uhr: 50 %;
Sonn- und Feiertage: 100 %. Samstag außerhalb: 100 % (Lesart 5).

@key p2/abs1
-/
def zuschlagProzent (tag : Tagesart) (minuten : Nat) : Nat :=
  match tag with
  | .werktag => if 330 ≤ minuten ∧ minuten < 1320 then 0 else 100
  | .samstag => if 330 ≤ minuten ∧ minuten < 1320 then 50 else 100
  | .sonnUndFeiertag => 100

/-- Werktags zwischen 5:30 und 22:00 Uhr gibt es keinen Zuschlag. -/
theorem slbg_werktag_innen_kein_zuschlag (m : Nat) (h1 : 330 ≤ m) (h2 : m < 1320) :
    zuschlagProzent .werktag m = 0 := by
  simp [zuschlagProzent, h1, h2]

/-- Die Samstagnacht zählt wie die Werktagnacht (Lesart 5). -/
theorem zuschlag_samstag_nacht_hundert (m : Nat) (h : m < 330 ∨ 1320 ≤ m) :
    zuschlagProzent .samstag m = 100 := by
  have hn : ¬ (330 ≤ m ∧ m < 1320) := by omega
  simp [zuschlagProzent, hn]

/-- Beispiel: Samstag um 22:30 Uhr und Sonntag um 10 Uhr 100 %, Samstag um 9 Uhr 50 %. -/
example : zuschlagProzent .samstag 1350 = 100 ∧ zuschlagProzent .sonnUndFeiertag 600 = 100 ∧
    zuschlagProzent .samstag 540 = 50 := by
  decide

/-- Mindestgebühr des § 1 Abs 2 für einen Arbeitsgang am selben Ort (Cent).

@key p1/abs2
-/
def mindestgebuehr : Nat := 4111

/-- Gebühr eines Arbeitsgangs (Schlachttier- und Fleischuntersuchung, TP 1; Trichinen und Überprüfung nicht enthalten):
Summe der Tarifposten, Zuschlag nach § 2 Abs 1 und Mindestgebühr (Lesart 3; `offen`, wo die Reihenfolge den Betrag ändert).
Ohne Posten `offen`. `posten`: Tierart und Anzahl.
Das Ergebnis muss in ganzen Cent aufgehen, sonst `offen`. Vor dem 29. März 2024 gilt nichts (§ 5).

@key p5

@nicht-modelliert p1/abs3: zwei Untersuchungsorgane bei Notschlachtung, die Regel ist nicht als Satz modelliert (je Untersuchung gesondert aufrufen)

@nicht-modelliert p4: Verweisungen auf Bundesrecht, keine Rechtsfolge
-/
def gebuehrArbeitsgang (stichtag : Datum) (tag : Tagesart) (minuten : Nat)
    (posten : List (Tierart × Nat)) (voraussetzungen : Bool) : Ergebnis :=
  if Datum.lt stichtag ⟨2024, 3, 29⟩ then .nichtImModell
  else if Datum.le stichtag ⟨2024, 3, 29⟩ then .offen
  else
    let summe := (posten.map fun p => grundGebuehr p.1 p.2 voraussetzungen).sum
    let p := zuschlagProzent tag minuten
    -- in Hundertstel-Cent: Zuschlag vor bzw. nach der Mindestgebühr (Lesart 3)
    let davor := max (summe * (100 + p)) (mindestgebuehr * 100)
    let danach := max summe mindestgebuehr * (100 + p)
    if summe = 0 then .offen
    else if davor = danach ∧ davor % 100 = 0 then .betrag (davor / 100)
    else .offen

/-- Mindest greift: ein einzelnes Schwein bis 25 kg an einem Werktag um 10 Uhr kostet die Mindestgebühr 41,11 Euro. -/
theorem mindest_greift :
    gebuehrArbeitsgang ⟨2026, 6, 1⟩ .werktag 600 [(.schweinBis25, 1)] false = .betrag 4111 := by
  decide

/-- Beispiel: 20 Rinder über 6 Monate an einem Samstag um 9 Uhr: 20 · 12,08 Euro = 241,60 Euro, plus 50 % = 362,40 Euro. -/
example : gebuehrArbeitsgang ⟨2026, 6, 6⟩ .samstag 540 [(.rindEinhuferUeber6, 20)] false = .betrag 36240 := by
  decide

/-- Beispiel: 20 Rinder an einem Samstag um 22:30 Uhr: 241,60 Euro plus 100 %. -/
example : gebuehrArbeitsgang ⟨2026, 6, 6⟩ .samstag 1350 [(.rindEinhuferUeber6, 20)] false = .betrag 48320 := by
  decide

/-- Ein einzelnes Ferkel am Sonntag: 41,11 oder 82,22 Euro je nach Reihenfolge, daher `offen`; ohne Posten ebenfalls `offen`. -/
example : gebuehrArbeitsgang ⟨2026, 6, 7⟩ .sonnUndFeiertag 600 [(.schweinBis25, 1)] false = .offen ∧
    gebuehrArbeitsgang ⟨2026, 6, 1⟩ .werktag 600 [] false = .offen := by
  decide

/-- Beispiel: vor dem 29. März 2024 nicht im Modell, am 29. März selbst offen. -/
example : gebuehrArbeitsgang ⟨2024, 3, 28⟩ .werktag 600 [(.rindEinhuferUeber6, 1)] false = .nichtImModell ∧
    gebuehrArbeitsgang ⟨2024, 3, 29⟩ .werktag 600 [(.rindEinhuferUeber6, 1)] false = .offen := by
  decide

/-- Rückstandszuschlag nach § 2 Abs 2: Einheit (Stück) und Zuschlag in Cent je Einheit. Fisch hat keinen Satz. -/
def rueckstandSatz : Tierart → Option (Nat × Nat)
  | .rindEinhuferUeber6 => some (1, 90)
  | .rindEinhuferBis6 => some (1, 90)
  | .schweinUeber25 => some (1, 20)
  | .schweinBis25 => some (1, 20)
  | .schafZiegeUeber6 => some (1, 30)
  | .schafZiegeBis6 => some (1, 30)
  | .wildFrei => some (1, 30)
  | .farmwild => some (1, 30)
  | .huhn => some (1000, 190)
  | .gefluegelGross => some (100, 190)
  | .kaninchen => some (100, 100)
  | .fisch => none

/-- Rückstandszuschlag in Cent für `stueck` Tiere; `offen`, wo keine volle Einheit aufgeht oder kein Satz besteht.

@key p2/abs2

@nicht-modelliert p2/abs3: Verwaltungsbeitrag 15,60 Euro je Kontrolle, eine feste Zahl ohne Voraussetzung

@nicht-modelliert p2/abs4: Versand 1,70 Euro je Rechnung, eine feste Zahl ohne Voraussetzung
-/
def rueckstandZuschlag (t : Tierart) (stueck : Nat) : Ergebnis :=
  match rueckstandSatz t with
  | none => .offen
  | some (einheit, satz) =>
    if stueck % einheit = 0 then .betrag (stueck / einheit * satz) else .offen

/-- Eine Rückstandskontrolle mit 999 Hühnern hat keinen Satz: die Einheit sind 1 000 Stück (§ 2 Abs 2 Z 4). -/
theorem rueckstand_volle_einheit (s : Nat) (h : s % 1000 ≠ 0) :
    rueckstandZuschlag .huhn s = .offen := by
  simp [rueckstandZuschlag, rueckstandSatz, h]

/-- Beispiel: 2 000 Hühner kosten 3,80 Euro Zuschlag, 999 Hühner sind `offen`. -/
example : rueckstandZuschlag .huhn 2000 = .betrag 380 ∧ rueckstandZuschlag .huhn 999 = .offen := by
  decide

/-- Mindestentschädigung nach § 3 Abs 1: 60 % der Gebühr, mindestens 38,67 Euro (3867 Cent). Liegt 60 % nicht über 38,67 Euro, gilt der Mindestbetrag; sonst muss 60 % ganze Cent ergeben, sonst `offen`.

@key p3/abs1

@nicht-modelliert p3/abs2: Wegentschädigung je Kilometer, Rechnung nach Kilometern des Weges, ohne Rundungsregel

@nicht-modelliert p3/abs3: Probenentnahme 16,90 Euro, eine feste Zahl ohne Voraussetzung

@nicht-modelliert p3/abs4: Entschädigung je Viertelstunde über 1 000 GVE, Zeitmaß nicht modelliert

@nicht-modelliert p3/abs5: Dokumentation 9,67 Euro, eine feste Zahl ohne Voraussetzung
-/
def mindestentschaedigung (gebuehr : Nat) : Ergebnis :=
  if gebuehr * 60 ≤ 3867 * 100 then .betrag 3867
  else if (gebuehr * 60) % 100 = 0 then .betrag (gebuehr * 60 / 100)
  else .offen

/-- Beispiel: Bei einer Gebühr von 50,00 Euro sind es 30,00 Euro, die Mindestentschädigung bleibt bei 38,67 Euro;
bei 100,00 Euro sind es 60,00 Euro. -/
example : mindestentschaedigung 5000 = .betrag 3867 ∧ mindestentschaedigung 4111 = .betrag 3867 ∧
    mindestentschaedigung 10000 = .betrag 6000 ∧ mindestentschaedigung 10001 = .offen := by
  decide

/-- Ein Betrag der Mindestentschädigung ist nie unter 38,67 Euro (3867 Cent). -/
theorem mindestentschaedigung_untergrenze (g : Nat) (v : Nat) (h : mindestentschaedigung g = .betrag v) :
    3867 ≤ v := by
  unfold mindestentschaedigung at h
  split at h
  · cases h; exact Nat.le_refl _
  · split at h
    · cases h; omega
    · cases h

example : grundGebuehr .huhn 100 true ≤ tarif .huhn * 100 := slbg_ermaessigung_nie_hoeher .huhn 100 true
example : zuschlagProzent .werktag 600 = 0 := slbg_werktag_innen_kein_zuschlag 600 (by decide) (by decide)
example : zuschlagProzent .samstag 1350 = 100 := zuschlag_samstag_nacht_hundert 1350 (Or.inr (by decide))
example : rueckstandZuschlag .huhn 1500 = .offen := rueckstand_volle_einheit 1500 (by decide)
example : 3867 ≤ 3867 := mindestentschaedigung_untergrenze 3867 3867 (by decide)

end AustrianLawLean.SlbgFleischUGV.Gebuehren
