import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenland: Schwellen für Buchmacher und Totalisateure (§§ 2a, 2b, 2e, 2g, 9, 10)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000338, geltende Fassung am 29. Dezember 2026.
§ 2a (LBG40019413), § 2b (LBG40019414), beide ab 26. Juli 2017; § 2e (LBG40023156), § 2g (LBG40023157), beide ab
19. Dezember 2020; § 9 (LBG40005333), § 10 (LBG40005334), beide aus 1919. 

## Geltungsbeginn

§§ 2a und 2b gelten in den genannten Fassungen ab dem 26. Juli 2017, §§ 2e und 2g ab dem 19. Dezember 2020. §§ 9 und 10
führt das RIS mit einer Fassung von 1919. Jede Funktion nimmt den Stichtag und gibt vor dem Beginn `none`. Frühere Fassungen
sind nicht modelliert; § 19 (Inkrafttreten) enthält dazu keine modellierte Übergangsregel.

Zitate (wörtlich, gekürzt mit …):
* **§ 2a Abs 7**: „Übersteigt im Fall einer gewonnenen Wette der auszuzahlende Gewinn je Wettabschluss den Betrag von 2 000 Euro …“
* **§ 2b**: „Unabhängig von der Anzahl der Standorte wird die Höhe der Bankgarantie je Buchmacher mit maximal 1 000 000 Euro begrenzt.“
* **§ 2e Abs 1 Z 2**: „bei Wetteinsätzen als auch bei der Auszahlung von Wettgewinnen, die jeweils pro Wettkunden und Spieltag einen Geldbetrag von 2 000 Euro übersteigen …“
* **§ 2g Abs 3**: „… sofern der Wetteinsatz oder der Wettgewinn jeweils einen Geldbetrag von 1 250 Euro übersteigt.“
* **§ 9 Abs 1**: „… haben hiervon spätestens 48 Stunden vor der Veranstaltung der leitenden Finanzbehörde erster Instanz die Anzeige zu erstatten.“
* **§ 10 Abs 1**: „… erhöhte Gebühr einzuheben, welche mit Einschluss der ordentlichen Gebühr das Zehnfache des nicht oder nicht rechtzeitig oder nicht vorschriftsmäßig entrichteten Gebührenbetrages ausmacht.“

## Lesarten

* **§ 2a Abs 7 und § 2e Abs 1 Z 2** nennen beide 2 000 Euro, einmal je Wettabschluss, einmal je Wettkunde und Spieltag.
  Das Modell führt sie getrennt.

## Rechtsprechung

* Keine Rechtssätze zum Gesetz gefunden (Suche nach dem Titel, Stand 29. Dezember 2026).

## Befunde

* Burgenland knüpft zweimal an 2 000 Euro an, je Wettabschluss (§ 2a Abs 7) und je Wettkunde und Spieltag (§ 2e Abs 1 Z 2)
  (`ausweis_auch_sorgfalt`).

## Nicht modelliert

* §§ 2a Abs 1 bis 6, 2c, 2d, 2f und 2i und die übrigen Sorgfaltspflichten (Verdacht, Identifizierung, Aufbewahrung). § 2h Abs 1
  (Verdacht, Zweifel, Äußerung der Meldestelle) und die Aufbewahrung nach § 2h Abs 6 stehen in `BgldWettGebG.Voraussetzungen`.
* § 9 Abs 2 und 3; § 10 Abs 2 und 3 (Haftung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2a, 2b, 2e, 2g, 9, 10 Bgld. Gesetz 20000338 | `ausweis_auch_sorgfalt`

namespace AustrianLawLean.BgldWettGebG

open AustrianLawLean.Grundlagen

/-- Beginn der modellierten Fassung der §§ 2a und 2b. -/
def schwellenAb : Datum := ⟨2017, 7, 26⟩

/-- Beginn der modellierten Fassung der §§ 2e und 2g. -/
def sorgfaltAb : Datum := ⟨2020, 12, 19⟩

/-- Ab diesem Tag führt das RIS die Fassung der §§ 9 und 10. -/
def altbestandAb : Datum := ⟨1919, 9, 1⟩

/-- § 2a Abs 7: Ist bei der Auszahlung dieses Gewinns (je Wettabschluss) die Identität festzustellen? `some false`: nur dieser Auslöser greift nicht. -/
def ausweisBeiGewinn (stichtag : Datum) (gewinnCent : Nat) : Option Bool :=
  if Datum.lt stichtag schwellenAb then none else some (decide (200000 < gewinnCent))

/-- § 2e Abs 1 Z 2: Lösen die Einsätze oder die Auszahlungen eines Wettkunden an einem Spieltag (Summe) die
    Sorgfaltspflichten aus? Erkennbar zusammenhängende Wettvorgänge zählen zusammen. `some false`: nur dieser Auslöser greift nicht. -/
def sorgfaltJeSpieltag (stichtag : Datum) (summeCent : Nat) : Option Bool :=
  if Datum.lt stichtag sorgfaltAb then none else some (decide (200000 < summeCent))

/-- § 2g Abs 3: Ist die Landesregierung zu informieren? Nur bei Beteiligung eines Drittlands mit hohem Risiko, wenn
    Einsatz oder Gewinn 1 250 Euro übersteigt. Verbundene Transaktionen zählen zusammen: Die Beträge sind ihre Summen.
    `some false`: nur diese Meldepflicht greift nicht. -/
def meldungDrittland (stichtag : Datum) (drittlandHohesRisiko : Bool) (einsatzCent gewinnCent : Nat) : Option Bool :=
  if Datum.lt stichtag sorgfaltAb then none else some (drittlandHohesRisiko && (decide (125000 < einsatzCent) || decide (125000 < gewinnCent)))

/-- § 2b: Bleibt die von einem Buchmacher verlangte Bankgarantie (alle Standorte zusammen) in der Grenze? -/
def garantieInGrenze (stichtag : Datum) (verlangtCent : Nat) : Option Bool :=
  if Datum.lt stichtag schwellenAb then none else some (decide (verlangtCent ≤ 100000000))

/-- § 9 Abs 1: Ist die Anzeige des Buchmachers rechtzeitig? `vorlaufMinuten`: Minuten von der Anzeige bis zum Beginn der
    Veranstaltung. -/
def anzeigeRechtzeitig (stichtag : Datum) (vorlaufMinuten : Nat) : Option Bool :=
  if Datum.lt stichtag altbestandAb then none else some (decide (48 * 60 ≤ vorlaufMinuten))

/-- § 10 Abs 1: Die erhöhte Gebühr einschließlich der ordentlichen: das Zehnfache des nicht richtig entrichteten
    Betrags, in Heller. -/
def erhoehteGebuehr (stichtag : Datum) (offenerBetrag : Nat) : Option Nat :=
  if Datum.lt stichtag altbestandAb then none else some (10 * offenerBetrag)

/-! ## Sätze und Beispiele -/

example : anzeigeRechtzeitig ⟨1919, 8, 31⟩ 2880 = none ∧ erhoehteGebuehr ⟨1919, 8, 31⟩ 30 = none ∧
    garantieInGrenze ⟨2017, 7, 25⟩ 1 = none ∧ meldungDrittland ⟨2020, 12, 18⟩ true 125001 0 = none := by decide

example : ausweisBeiGewinn ⟨2026, 12, 29⟩ 200000 = some false ∧ ausweisBeiGewinn ⟨2026, 12, 29⟩ 200001 = some true ∧
    ausweisBeiGewinn ⟨2017, 7, 25⟩ 200001 = none := by decide
example : sorgfaltJeSpieltag ⟨2026, 12, 29⟩ 200000 = some false ∧
    sorgfaltJeSpieltag ⟨2026, 12, 29⟩ 200001 = some true ∧ sorgfaltJeSpieltag ⟨2020, 12, 18⟩ 200001 = none := by decide

/-- Ohne Drittlandsbezug keine Meldung nach § 2g Abs 3; mit Bezug erst über 1 250 Euro. -/
example : meldungDrittland ⟨2026, 12, 29⟩ false 500000 0 = some false ∧
    meldungDrittland ⟨2026, 12, 29⟩ true 125000 125000 = some false ∧
    meldungDrittland ⟨2026, 12, 29⟩ true 0 125001 = some true := by decide

example : garantieInGrenze ⟨2026, 12, 29⟩ 100000000 = some true ∧
    garantieInGrenze ⟨2026, 12, 29⟩ 100000001 = some false := by decide
example : anzeigeRechtzeitig ⟨2026, 12, 29⟩ 2880 = some true ∧ anzeigeRechtzeitig ⟨2026, 12, 29⟩ 2879 = some false := by
  decide

/-- 30 Heller nicht entrichtet: 300 Heller erhöhte Gebühr. -/
example : erhoehteGebuehr ⟨2026, 12, 29⟩ 30 = some 300 := by decide

/-- Ab dem Beginn beider Fassungen gilt: Wo je Wettabschluss der Ausweis zu verlangen ist, ist auch die Tagesschwelle
    überschritten, wenn die Auszahlungen des Tages diesen Gewinn enthalten. -/
theorem ausweis_auch_sorgfalt (s : Datum) (g summe : Nat) (hs : ¬ Datum.lt s sorgfaltAb) (h : g ≤ summe)
    (ha : ausweisBeiGewinn s g = some true) : sorgfaltJeSpieltag s summe = some true := by
  unfold ausweisBeiGewinn at ha
  unfold sorgfaltJeSpieltag
  rw [ite_eq_right hs]
  split at ha
  · cases ha
  · simp only [Option.some.injEq, decide_eq_true_iff] at ha ⊢
    omega

end AustrianLawLean.BgldWettGebG
