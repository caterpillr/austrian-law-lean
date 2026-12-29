import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenland: Gebühren für Totalisateur- und Buchmacherwetten (§§ 3 bis 5, Anlage 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000338 (Gebühren von Totalisateur- und
Buchmacherwetten sowie Maßnahmen zur Unterdrückung des Winkelwettwesens), geltende Fassung am
29. Dezember 2026. Die Gebührenbestimmungen stammen aus der Fassung von 1920 (§ 3 Dokumentnummer
LBG40010419, Anlage 1 LBG40005343), § 5 aus der Fassung LBG40019411 (ab 26. Juli 2017).

Zitate (wörtlich):
* **§ 3 Abs 1** (LBG40010419): „… bleiben mit der Änderung aufrecht, dass das Ausmaß der Gebühr von 5 auf 6 Prozent erhöht wird.“
* **§ 3 Abs 2** (LBG40010419): „… welche in jedem Einzelfalle 5 Prozent des Wetteinsatzes, mindestens aber 10 h beträgt.“
* **§ 5 Abs 1** (LBG40019411): „… eine jährliche Pauschalgebühr von 20 Prozent des sich für ihn in dem betreffenden Kalenderjahre ergebenden Gesamtgewinnes …“
* **Anlage 1, Anmerkung 1** (LBG40005343): „Von Gewinsten bis zum Betrag von 20 h ist keine Gewinstgebühr zu entrichten.“
* **Anlage 1, Anmerkung 2** (LBG40005343): „Ist der tarifmäßige Betrag … in Hellern ausgedrückt, durch 10 nicht ohne Rest teilbar, so ist er auf den nächsthöheren, durch 10 ohne Rest teilbaren Hellerbetrag aufzurunden.“
* **Anlage 1, Anmerkung 3** (LBG40005343): „Die Gewinstgebühr ist in der Weise zu berechnen, dass von der unter eine höhere Tarifstufe fallenden Quote nach Abzug der Gewinstgebühr niemals weniger erübrigen darf, als von der höchsten unter die nächstniedrigere Tarifstufe fallenden Quote nach Abzug der der letzteren entsprechenden Gewinstgebühr.“

## Einheiten

Die Beträge des Gesetzes stehen in **Heller** (§ 3 Abs 2 „10 h“, Anlage 1 „20 h“). Das Gesetz sagt
nicht, wie Heller in Euro umzurechnen sind. Das Modell rechnet deshalb nur in Heller; jede Aussage in
Euro ist `offen` (keine Umrechnung im Modell). Im Modell sind Beträge `Nat`, ohne Brüche.

## Lesarten

* **Brüche von Hellern.** Der Tarif ergibt oft einen Bruchteil eines Hellers. Das Gesetz regelt nur
  Beträge „in Hellern ausgedrückt“. Lesart: Ein Bruchteil wird zuerst auf den vollen Heller
  aufgerundet, dann auf den nächsten durch 10 teilbaren Betrag (`aufrunden`). Ohne Aufrundung auf
  den vollen Heller wäre das Ergebnis nicht anders, wenn der Betrag schon ganzzahlig ist.
* **Quote.** Nach Anlage 1 ist die Quote der Betrag „Gewinst zuzüglich des Wetteinsatzes“ im Verhältnis
  zum Wetteinsatz: `Quote = (Gewinn + Einsatz) / Einsatz`. Die Stufen sind geschlossen oben
  („bis zum 2fachen“): Eine Quote von genau 2 fällt in die erste Stufe.

## Geltungsbeginn

Anlage 1 und § 3 Abs 1 bis 3 gelten in der Fassung von 1920 (Änderung von 5 auf 6 Prozent der Totalisatorgebühr).
§ 5 (Pauschalgebühr) gilt in der Fassung LBG40019411 seit dem 26. Juli 2017; vor diesem Datum galt
§ 5 in der Fassung LBG40010420 (1920 bis 2017, Inhalt im Modell nicht geprüft). Modelliert ist der
Stand am 29. Dezember 2026. Ein Betrag zu einem früheren Zeitpunkt ist nicht modelliert.

## Befunde

* **Anlage 1 Anmerkung 3 wird vom Tarifsatz allein verletzt.** Bei 1 000 Heller Einsatz und 1 000 Heller Gewinn
  (Quote 2, Stufe 5 Prozent, Gebühr 50 Heller) bleiben 1 950 Heller übrig. Bei 1 001 Heller Gewinn (Quote 2,001,
  Stufe 10 Prozent, Gebühr 110 Heller) bleiben nur 1 891 Heller. Die Regel verlangt, dass die höhere Stufe nicht
  weniger erübrigen darf. Das Gesetz sagt nicht, wie das auszugleichen ist. Deshalb steht im Modell nur der Tarif;
  die Regel wird nicht umgesetzt (`verteilungsregel_verletzt`). Liest man Anmerkung 3 als Deckel der Gebühr, darf die Gebühr
  bei 1 001 Heller Gewinn höchstens 51 Heller betragen (2 001 − 1 950). Diese Lesart ist `offen` und nicht im Tarif umgesetzt.
* **Die Beträge in Heller sind nicht in Euro umgerechnet.** Siehe „Einheiten“.

## Nicht modelliert

* § 1 bis § 2i (Bewilligung, Geldwäsche): eigene Dateien, nicht in dieser Datei.
* § 3 Abs 3 (Außerkrafttreten des § 6 des Gesetzes von 1890 für Buchmacherwetten): Rechtsfolge nur für den
  Wortlaut vor 1920; nicht als Rechnung modelliert.
* § 4 (Gewinnstgebühr nach der Anlage): hier als `gewinstGebuehr` modelliert, aber ohne die Abzüge, die § 5 Abs 2 (Standgeld)
  und § 5 Abs 4 (erwiesene Wettgewinne) vorsehen. Die Gewinnberechnung nach § 5 Abs 2 ist eine Lesart (Kalenderjahr,
  Gutschrift) und nicht im Modell.
* § 5 Abs 3 und 4 (Rückgängigmachung, Abzugsfähigkeit der Gewinne nach § 4 der Gebühreneinrichtung): nicht modelliert.
* § 13a (Belohnung der Anzeiger): Anteil 20 Prozent, Gebühr-Erhöhung und Ordnungsstrafe; nicht modelliert.
* § 15 (Gemeindezuschlag mit einem Abgabensatz von 6 Prozent): Verweis auf das Niederösterreichische Landesgesetz
  von 1919; nicht modelliert.
* § 9 (Anzeigepflicht 48 Stunden vor der Veranstaltung): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldWettGebG

open AustrianLawLean.Grundlagen

/-- Aufrunden: kleinste ganze Zahl mit `a ≤ n * b`, für `b > 0`. Ganzzahlige Division aufgerundet. -/
def aufrunden (a b : Nat) : Nat := (a + b - 1) / b

/-- Tarifsatz der Gewinstgebühr in Prozent nach Anlage 1: Quote `(gewinn + einsatz) / einsatz`.
    Stufen: bis zum 2fachen 5, mehr als 2 bis 3 10, mehr als 3 bis 6 15, mehr als 6 bis 11 20,
    mehr als 11 bis 21 30, mehr als 21 40 (Anlage 1, Tabelle). `none` bei einem Einsatz von 0. -/
def gewinstSatz (gewinn einsatz : Nat) : Option Nat :=
  if einsatz = 0 then none
  else if gewinn + einsatz ≤ 2 * einsatz then some 5
  else if gewinn + einsatz ≤ 3 * einsatz then some 10
  else if gewinn + einsatz ≤ 6 * einsatz then some 15
  else if gewinn + einsatz ≤ 11 * einsatz then some 20
  else if gewinn + einsatz ≤ 21 * einsatz then some 30
  else some 40

/-- Gewinstgebühr in Heller (§ 4 und Anlage 1). Bis 20 Heller Gewinn keine Gebühr (Anmerkung 1);
    sonst Satz mal Gewinn, auf volle Heller aufgerundet, dann auf den nächsten durch 10 teilbaren
    Betrag aufgerundet (Anmerkung 2). Lesart der Aufrundung: siehe Kopf. -/
def gewinstGebuehr (gewinn einsatz : Nat) : Option Nat :=
  match gewinstSatz gewinn einsatz with
  | none => none
  | some p =>
    if gewinn ≤ 20 then some 0
    else some (aufrunden (aufrunden (gewinn * p) 100) 10 * 10)

/-- Einsatzgebühr für Wetten des Buchmachers (§ 3 Abs 2): 5 Prozent des Einsatzes, mindestens 10 Heller.
    Lesart der Aufrundung wie oben. -/
def einsatzGebuehr (einsatz : Nat) : Nat :=
  max (aufrunden (einsatz * 5) 100) 10

/-- Totalisatorgebühr vom Gesamtbetrag der Wetteinsätze (§ 3 Abs 1, Satz von 6 Prozent). -/
def totalisatorGebuehr (gesamtEinsatz : Nat) : Nat :=
  aufrunden (gesamtEinsatz * 6) 100

/-- Pauschalgebühr des Buchmachers (§ 5 Abs 1): 20 Prozent des Gesamtgewinns des Kalenderjahres. Die Aufrundung ist wie oben eine Lesart.
    Ein negativer Gesamtgewinn ergibt `none`: das Gesetz regelt diesen Fall nicht (`offen`). -/
def pauschalGebuehr (gesamtGewinn : Int) : Option Nat :=
  if gesamtGewinn < 0 then none
  else some (aufrunden (gesamtGewinn.toNat * 20) 100)

/-- Anlage 1 und § 3 Abs 2 gelten nach dem RIS-Fassungsdatum ab dem 4. Mai 1920 (LBG40005343, LBG40010419). Vor diesem
    Tag gibt das Modell keine Gebühr an (die Fassung von 1919 ist nicht geprüft). -/
def fassungAb : Datum := { jahr := 1920, monat := 5, tag := 4 }

/-- Gewinnstgebühr am Tag `stichtag` (Fassung ab 4. Mai 1920); `none` vor diesem Tag. -/
def gewinstGebuehrAm (stichtag : Datum) (gewinn einsatz : Nat) : Option Nat :=
  if Datum.lt stichtag fassungAb then none else gewinstGebuehr gewinn einsatz


/-! ## Sätze und Beispiele -/

/-- Beispiel Tarifstufen: Quote genau 2 (Gewinn 1000, Einsatz 1000) fällt in die 5-Prozent-Stufe. -/
example : gewinstSatz 1000 1000 = some 5 := by decide

/-- Beispiel: Quote 2,001 fällt in die 10-Prozent-Stufe. -/
example : gewinstSatz 1001 1000 = some 10 := by decide

/-- Beispiel Grenze „bis 20 Heller“: kein Gewinnstgebühr bei 20 Heller, Gebühr bei 21 Heller. -/
example : gewinstGebuehr 20 1000 = some 0 := by decide
example : gewinstGebuehr 21 1000 = some 10 := by decide

/-- Beispiel Aufrundung: 1 000 Heller Gewinn zu 1 000 Heller Einsatz, Quote 2, 5 Prozent = 50 Heller. -/
example : gewinstGebuehr 1000 1000 = some 50 := by decide

/-- Beispiel Stichtag: vor dem 4. Mai 1920 keine Aussage, danach der Tarif. -/
example : gewinstGebuehrAm { jahr := 1919, monat := 12, tag := 31 } 1000 1000 = none := by decide
example : gewinstGebuehrAm { jahr := 1920, monat := 5, tag := 4 } 1000 1000 = some 50 := by decide

/-- Beispiel Einsatzgebühr: der Mindestbetrag von 10 Heller greift bei kleinen Einsätzen. -/
example : einsatzGebuehr 100 = 10 := by decide
example : einsatzGebuehr 1000 = 50 := by decide

/-- Beispiel Totalisator: 6 Prozent von 1 000 Heller Gesamteinsatz. -/
example : totalisatorGebuehr 1000 = 60 := by decide

/-- Beispiel Pauschale: 20 Prozent von 1 000 Heller Gesamtgewinn; ein Verlust ergibt keine Pauschale im Modell. -/
example : pauschalGebuehr 1000 = some 200 := by decide
example : pauschalGebuehr (-5) = none := by decide

/-- Befund Anlage 1 Anmerkung 3: bei Quote 2 bleiben 1 950 Heller übrig (1 000 Einsatz + 1 000 Gewinn − 50),
    bei Quote 2,001 nur 1 891 (2 001 − 110). Die Regel „niemals weniger erübrigen“ ist also verletzt. -/
theorem verteilungsregel_verletzt :
    gewinstGebuehr 1000 1000 = some 50 ∧ gewinstGebuehr 1001 1000 = some 110 ∧
      (1000 + 1000) - 50 = 1950 ∧ (1000 + 1001) - 110 < 1950 := by
  decide

end AustrianLawLean.BgldWettGebG
