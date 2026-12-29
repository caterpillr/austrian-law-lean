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

* **Brüche von Hellern.** Nur für die Gewinstgebühr ordnet Anlage 1 Anmerkung 2 ein Aufrunden an (auf den durch 10 teilbaren
  Betrag). Lesart dort: Ein Bruchteil eines Hellers wird zuerst auf den vollen Heller aufgerundet (`aufrunden`). Für die
  Einsatz-, Totalisator- und Pauschalgebühr (§§ 3 und 5) nennt das Gesetz keine Rundung: Geht die Rechnung nicht in ganzen
  Hellern auf, geben diese Funktionen `none`.
* **Quote.** Nach Anlage 1 ist die Quote der Betrag ‚Gewinst zuzüglich des Wetteinsatzes‘ im Verhältnis
  zum Wetteinsatz: `Quote = (Gewinn + Einsatz) / Einsatz`. Die Stufen sind geschlossen oben
  („bis zum 2fachen“): Eine Quote von genau 2 fällt in die erste Stufe.

## Geltungsbeginn

Anlage 1 und § 3 Abs 1 bis 3 gelten in der Fassung von 1920 (Änderung von 5 auf 6 Prozent der Totalisatorgebühr).
§ 5 (Pauschalgebühr) gilt in der Fassung LBG40019411 seit dem 26. Juli 2017; vor diesem Datum galt
§ 5 in der Fassung LBG40010420 (1920 bis 2017, Inhalt im Modell nicht geprüft). Modelliert ist der
Stand am 29. Dezember 2026. Ein Betrag zu einem früheren Zeitpunkt ist nicht modelliert.

## Befunde

* **Der Tarifsatz allein verletzt Anlage 1 Anmerkung 3.** Bei 1 000 Heller Einsatz und 1 000 Heller Gewinn
  (Quote 2, 5 Prozent, Gebühr 50 Heller) bleiben 1 950 Heller übrig. Bei 1 001 Heller Gewinn (10 Prozent, Tarifbetrag 110 Heller)
  blieben nur 1 891 Heller (`verteilungsregel_verletzt`). Nach Anmerkung 3 dürfte die Gebühr dort höchstens 51 Heller betragen
  (`gewinstDeckel`); das ist nicht durch 10 teilbar (Anmerkung 2). Wie beides zusammengeht, sagt das Gesetz nicht: Wo der
  Tarifbetrag über dem Deckel liegt, gibt `gewinstGebuehr` deshalb `none`. Bei 1 000 Heller Einsatz gibt es so einen Bereich
  an jeder Stufengrenze, an der ersten bei Gewinnen von 1 001 bis 1 059 Heller; ab 1 060 Heller gibt das Modell wieder eine
  Gebühr an (zunächst 110 Heller).
* **Die Beträge in Heller sind nicht in Euro umgerechnet.** Siehe ‚Einheiten‘.

## Nicht modelliert

* § 6 Abs 3 und 4 (Buchwetten: Einsatzgebühr nur auf den tatsächlich geleisteten Einsatz; Rückvergütung bei Rückgängigmachung):
  der Einsatz ist der geleistete Betrag als Eingabe, die Rückvergütung ist nicht modelliert.
* §§ 1 bis 2i (Bewilligung, Geldwäsche): einzelne Schwellen stehen in `BgldWettGebG.Sorgfalt`, das Übrige ist nicht modelliert.
* § 3 Abs 3 (Außerkrafttreten des § 6 des Gesetzes von 1890 für Buchmacherwetten): betrifft das Gesetz von 1890; keine Rechnung.
* § 6 Abs 1 und 2, §§ 7 und 8 (wer die Gebühren entrichtet, Urkunden, Verfahren): ändern keinen Betrag, nicht modelliert.
* § 5 Abs 2 (Ermittlung des Gesamtgewinns, Abzug des Standgeldes): der Gesamtgewinn ist Eingabe.
* § 5 Abs 3 und 4: nicht modelliert.
* § 13a (Belohnung der Anzeiger): Anteil 20 Prozent, Gebühr-Erhöhung und Ordnungsstrafe; nicht modelliert.
* § 15 (Gemeindezuschlag mit einem Abgabensatz von 6 Prozent): Verweis auf das Niederösterreichische Landesgesetz
  von 1919; nicht modelliert.
* § 10 Abs 2 und 3 (Haftung für die erhöhte Gebühr); Abs 1 steht in `BgldWettGebG.Sorgfalt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 5, Anlage 1 Bgld. Wettgebührengesetz | `anmerkung3_eingehalten`, `verteilungsregel_verletzt`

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

/-- Der Tarifbetrag in Heller zum Satz `p`: bis 20 Heller Gewinn nichts (Anlage 1 Anmerkung 1), sonst Satz mal Gewinn,
    auf volle Heller und dann auf den nächsten durch 10 teilbaren Betrag aufgerundet (Anmerkung 2; Lesart siehe Kopf). -/
def tarifBetrag (gewinn p : Nat) : Nat :=
  if gewinn ≤ 20 then 0 else aufrunden (aufrunden (gewinn * p) 100) 10 * 10

/-- Die nächstniedrigere Tarifstufe zu einem Fall: die höchste Quote `k` dieser Stufe und ihr Satz (Anlage 1, Tabelle).
    `none` in der ersten Stufe. -/
def vorstufe (gewinn einsatz : Nat) : Option (Nat × Nat) :=
  if einsatz = 0 then none
  else if gewinn + einsatz ≤ 2 * einsatz then none
  else if gewinn + einsatz ≤ 3 * einsatz then some (2, 5)
  else if gewinn + einsatz ≤ 6 * einsatz then some (3, 10)
  else if gewinn + einsatz ≤ 11 * einsatz then some (6, 15)
  else if gewinn + einsatz ≤ 21 * einsatz then some (11, 20)
  else some (21, 30)

/-- Höchste Gebühr, die Anlage 1 Anmerkung 3 zulässt: Es darf nicht weniger übrig bleiben als bei der höchsten Quote `k`
    der nächstniedrigeren Stufe nach deren Tarifbetrag, also `k · einsatz − Tarifbetrag`. `none` in der ersten Stufe. -/
def gewinstDeckel (gewinn einsatz : Nat) : Option Nat :=
  match vorstufe gewinn einsatz with
  | none => none
  | some (k, p) => some (gewinn + einsatz - (k * einsatz - tarifBetrag ((k - 1) * einsatz) p))

/-- Gewinstgebühr in Heller (§ 4, Anlage 1 mit Anmerkungen 1 bis 3). `none` bei Einsatz 0 und dort, wo der Tarifbetrag
    über dem Deckel der Anmerkung 3 liegt (Anmerkungen 2 und 3 lassen sich dann nicht zugleich nach dem Tarif anwenden). -/
def gewinstGebuehr (gewinn einsatz : Nat) : Option Nat :=
  match gewinstSatz gewinn einsatz with
  | none => none
  | some p =>
    match gewinstDeckel gewinn einsatz with
    | none => some (tarifBetrag gewinn p)
    | some d => if tarifBetrag gewinn p ≤ d then some (tarifBetrag gewinn p) else none

/-- Einsatzgebühr für Wetten des Buchmachers (§ 3 Abs 2): 5 Prozent des Einsatzes, mindestens 10 Heller. Über dem
    Mindestbetrag `none`, wenn 5 Prozent keine ganzen Heller ergeben (das Gesetz nennt keine Rundung). -/
def einsatzGebuehr (einsatz : Nat) : Option Nat :=
  if einsatz * 5 ≤ 1000 then some 10
  else if einsatz * 5 % 100 = 0 then some (einsatz * 5 / 100) else none

/-- Totalisatorgebühr vom Gesamtbetrag der Wetteinsätze (§ 3 Abs 1, Satz von 6 Prozent); `none`, wenn 6 Prozent keine
    ganzen Heller ergeben. -/
def totalisatorGebuehr (gesamtEinsatz : Nat) : Option Nat :=
  if gesamtEinsatz * 6 % 100 = 0 then some (gesamtEinsatz * 6 / 100) else none

/-- Pauschalgebühr des Buchmachers (§ 5 Abs 1): 20 Prozent des Gesamtgewinns des Kalenderjahres. `none` bei negativem
    Gesamtgewinn (das Gesetz regelt diesen Fall nicht) und wenn 20 Prozent keine ganzen Heller ergeben. -/
def pauschalGebuehr (gesamtGewinn : Int) : Option Nat :=
  if gesamtGewinn < 0 then none
  else if gesamtGewinn.toNat * 20 % 100 = 0 then some (gesamtGewinn.toNat * 20 / 100) else none

/-- Anlage 1 und § 3 Abs 2 gelten nach dem RIS-Fassungsdatum ab dem 4. Mai 1920 (LBG40005343, LBG40010419). Vor diesem
    Tag gibt das Modell keine Gebühr an (die Fassung von 1919 ist nicht geprüft). -/
def fassungAb : Datum := { jahr := 1920, monat := 5, tag := 4 }

/-- Gewinstgebühr am Tag `stichtag` (Fassung ab 4. Mai 1920); `none` vor diesem Tag. -/
def gewinstGebuehrAm (stichtag : Datum) (gewinn einsatz : Nat) : Option Nat :=
  if Datum.lt stichtag fassungAb then none else gewinstGebuehr gewinn einsatz

/-- Beginn der modellierten Fassung des § 5. -/
def pauschaleAb : Datum := ⟨2017, 7, 26⟩

/-- Einsatzgebühr (§ 3 Abs 2) am Tag `stichtag`; `none` vor dem Beginn der modellierten Fassung und ohne Einsatz. -/
def einsatzGebuehrAm (stichtag : Datum) (einsatz : Nat) : Option Nat :=
  if Datum.lt stichtag fassungAb ∨ einsatz = 0 then none else einsatzGebuehr einsatz

/-- Totalisatorgebühr (§ 3 Abs 1) am Tag `stichtag`; `none` vor dem Beginn der modellierten Fassung. -/
def totalisatorGebuehrAm (stichtag : Datum) (gesamtEinsatz : Nat) : Option Nat :=
  if Datum.lt stichtag fassungAb then none else totalisatorGebuehr gesamtEinsatz

/-- Pauschalgebühr (§ 5 Abs 1) am Tag `stichtag`; `none` vor dem Beginn der modellierten Fassung. -/
def pauschalGebuehrAm (stichtag : Datum) (gesamtGewinn : Int) : Option Nat :=
  if Datum.lt stichtag pauschaleAb then none else pauschalGebuehr gesamtGewinn

example : einsatzGebuehrAm ⟨2026, 12, 29⟩ 100 = some 10 ∧ totalisatorGebuehrAm ⟨1919, 12, 31⟩ 1000 = none ∧
    pauschalGebuehrAm ⟨2017, 7, 25⟩ 1000 = none ∧ pauschalGebuehrAm ⟨2017, 7, 26⟩ 1000 = some 200 := by decide

/-! ## Sätze und Beispiele -/

/-- Glatte Beträge werden ohne Rundung berechnet. -/
example : einsatzGebuehr 199 = some 10 ∧ einsatzGebuehr 10000 = some 500 ∧ totalisatorGebuehr 50 = some 3 ∧
    totalisatorGebuehr 10000 = some 600 ∧ pauschalGebuehr 0 = some 0 ∧ pauschalGebuehr 5 = some 1 ∧
    pauschalGebuehr 10000 = some 2000 := by decide

/-- Jede Tarifstufe und der unmögliche Einsatz von 0. -/
example : gewinstSatz 3000 1000 = some 15 ∧ gewinstSatz 8000 1000 = some 20 ∧ gewinstSatz 15000 1000 = some 30 ∧
    gewinstSatz 25000 1000 = some 40 ∧ gewinstSatz 100 0 = none ∧ gewinstDeckel 100 0 = none ∧
    einsatzGebuehrAm ⟨2026, 12, 29⟩ 0 = none := by decide

/-- Beispiel Tarifstufen: Quote genau 2 (Gewinn 1000, Einsatz 1000) fällt in die 5-Prozent-Stufe. -/
example : gewinstSatz 1000 1000 = some 5 := by decide

/-- Beispiel: Quote 2,001 fällt in die 10-Prozent-Stufe. -/
example : gewinstSatz 1001 1000 = some 10 := by decide

/-- Beispiel Grenze ‚bis 20 Heller‘: keine Gewinstgebühr bei 20 Heller, Gebühr bei 21 Heller. -/
example : gewinstGebuehr 20 1000 = some 0 := by decide
example : gewinstGebuehr 21 1000 = some 10 := by decide

/-- Beispiel Aufrundung: 1 000 Heller Gewinn zu 1 000 Heller Einsatz, Quote 2, 5 Prozent = 50 Heller. -/
example : gewinstGebuehr 1000 1000 = some 50 := by decide

/-- Beispiel Stichtag: vor dem 4. Mai 1920 keine Aussage, danach der Tarif. -/
example : gewinstGebuehrAm { jahr := 1919, monat := 12, tag := 31 } 1000 1000 = none := by decide
example : gewinstGebuehrAm { jahr := 1920, monat := 5, tag := 4 } 1000 1000 = some 50 := by decide

/-- Beispiel Einsatzgebühr: der Mindestbetrag von 10 Heller greift bei kleinen Einsätzen. -/
example : einsatzGebuehr 100 = some 10 ∧ einsatzGebuehr 200 = some 10 := by decide
example : einsatzGebuehr 1000 = some 50 := by decide
/-- 201 Heller Einsatz: 5 Prozent sind 10,05 Heller; eine Rundung nennt das Gesetz nicht. -/
example : einsatzGebuehr 201 = none ∧ einsatzGebuehr 220 = some 11 := by decide

/-- Beispiel Totalisator: 6 Prozent von 1 000 Heller Gesamteinsatz. -/
example : totalisatorGebuehr 1000 = some 60 ∧ totalisatorGebuehr 1001 = none := by decide

/-- Beispiel Pauschale: 20 Prozent von 1 000 Heller Gesamtgewinn; ein Verlust ergibt keine Pauschale im Modell. -/
example : pauschalGebuehr 1000 = some 200 := by decide
example : pauschalGebuehr (-5) = none ∧ pauschalGebuehr 1001 = none := by decide

/-- Befund Anlage 1 Anmerkung 3: Bei Quote 2 bleiben 1 950 Heller übrig. Bei Quote 2,001 ließe der Tarifbetrag von
    110 Heller nur 1 891; der Deckel ist 51 Heller, das Modell gibt keine Gebühr an. -/
theorem verteilungsregel_verletzt :
    gewinstGebuehr 1000 1000 = some 50 ∧ tarifBetrag 1001 10 = 110 ∧ (1000 + 1001) - 110 < 1950 ∧
      gewinstDeckel 1001 1000 = some 51 ∧ gewinstGebuehr 1001 1000 = none := by
  decide

/-- Grenze des Deckelbereichs bei 1 000 Heller Einsatz: 1 059 Heller Gewinn sind noch offen, 1 060 nicht mehr. -/
example : gewinstGebuehr 1059 1000 = none ∧ gewinstGebuehr 1060 1000 = some 110 := by decide

/-- Wo das Modell eine Gewinstgebühr angibt, ist Anmerkung 3 eingehalten: Es bleibt nicht weniger übrig als bei der
    höchsten Quote der nächstniedrigeren Stufe. -/
theorem anmerkung3_eingehalten (g e f k p : Nat) (hf : gewinstGebuehr g e = some f) (hv : vorstufe g e = some (k, p)) :
    k * e - tarifBetrag ((k - 1) * e) p ≤ g + e - f := by
  have hk : k * e < g + e := by
    unfold vorstufe at hv
    split at hv
    · cases hv
    split at hv
    · cases hv
    split at hv
    · cases hv; omega
    split at hv
    · cases hv; omega
    split at hv
    · cases hv; omega
    split at hv
    · cases hv; omega
    · cases hv; omega
  unfold gewinstGebuehr gewinstDeckel at hf
  rw [hv] at hf
  split at hf
  · cases hf
  · dsimp only at hf
    split at hf
    · cases hf; omega
    · cases hf

end AustrianLawLean.BgldWettGebG
