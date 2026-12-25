import AustrianLawLean.KOVG.Rente

/-!
# Der Leistungsbetrag seit 1. Februar 2017: keine Neubemessung, keine neue Alterserhöhung (§§ 113j, 113k KOVG 1957)

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 113j (`NOR40170125`), § 113k (`NOR40170126`), § 115 Abs 16 (`NOR40278463`).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 113j gilt nach § 115 Abs 16 Z 2 „nach Ablauf des Monates der Kundmachung der Verordnung“, die die Voraussetzungen
feststellt; das RIS verweist dazu auf BGBl. II Nr. 29/2017, die Fassung `NOR40170125` gilt seit 1. 2. 2017. Das Modell
nimmt den 1. 2. 2017 (`zeitpunkt`). § 113k gilt seit 1. 7. 2015 (§ 115 Abs 16 Z 1, `zeitpunktSterbevierteljahr`).

Zitate:
* **§ 113j Abs 1 Z 3 KOVG:** „Es sind keine Neubemessungen von einkommensabhängigen Rentenleistungen auf Antrag und von
  Amts wegen mehr durchzuführen.“
* **§ 113j Abs 1 Z 4 KOVG:** „Erhöhungen der Zulage zur Grundrente gemäß § 11 Abs. 2 und 3, der Schwerstbeschädigtenzulage
  gemäß § 11a und des Kleider- und Wäschepauschales gemäß § 20a erfolgen nicht mehr.“
* **§ 113j Abs 1 Z 5 KOVG:** „Anträge und Erhöhungsanträge auf Beschädigtengrundrente, Pflege- und Blindenzulage und
  Diätkostenzuschuss bleiben weiterhin möglich. Anträge auf sonstige Rentenleistungen für Beschädigte zu bereits geltend
  gemachten Ansprüchen können nicht mehr eingebracht werden.“
* **§ 113j Abs 1 Z 6 KOVG:** „Anträge von Personen, die noch keine Anträge nach diesem Bundesgesetz eingebracht haben, sind
  weiterhin zulässig. Nach der Zuerkennung sind die Z 1-5 sinngemäß anzuwenden.“
* **§ 113k KOVG:** „Für ab dem in § 115 Abs. 16 Z 1 bezeichneten Zeitpunkt entstehende Ansprüche auf Gebührnisse für das
  Sterbevierteljahr nach diesem Bundesgesetz erfolgt keine Anrechnung im Sinne des § 48 Abs. 1 letzter Satz. Der Anspruch
  auf Sterbegeld (§ 47) entfällt in diesen Fällen.“

## Materialien

ErläutRV 527 BlgNR XXV. GP, Zu Art. 1 Z 5 (§ 113j Abs. 1 KOVG 1957), gelesen auf parlament.gv.at am 25. 12. 2026:
‚Altersbedingte Erhöhungen einer zuerkannten Beschädigtengrundrente in Form einer sogenannten Alters- oder
Erschwerniszulage gemäß § 11 Abs. 2 und 3 KOVG 1957 sollen nicht mehr erfolgen können.‘ Und: ‚Personen, die erstmals
Ansprüche nach dem KOVG 1957 erheben, stehen bei der Erstantragstellung und danach sämtliche Leistungen offen.‘

## Rechtsprechung

Keine: Die Abfrage `KOVG §113j` (VwGH, VfGH, Justiz) ergab am 25. 12. 2026 keinen Rechtssatz.

## Spannungen

### Ob nach einer Erstzuerkennung nach 2017 weitere Leistungen offen bleiben
**Art:** Materialien

**Wortlaut:** § 113j Abs 1 Z 6 Satz 2: „Nach der Zuerkennung sind die Z 1-5 sinngemäß anzuwenden.“ (`NOR40170125`)

**Materialien:** ErläutRV 527 BlgNR XXV. GP, Zu Art. 1 Z 5: ‚Personen, die erstmals Ansprüche nach dem KOVG 1957 erheben,
stehen bei der Erstantragstellung und danach sämtliche Leistungen offen.‘

**Modell:** folgt für weitere Anträge dem Wortlaut: `antragMoeglich` mit `schonGeltendGemacht = true` erlaubt nach der
Zuerkennung nur die Leistungen der Z 5.

## Befunde

* **Wer schon eine Grundrente hatte, bekommt mit 60 (Frauen 55) keine Erhöhung mehr (`keine_neue_erhoehung`):** Liegt
  der Beginn der Erhöhung nach § 11 Abs 2 nicht vor dem 1. 2. 2017 und war die Grundrente schon davor zuerkannt, tritt
  sie nie ein, auch nicht bei später festgestellter Schwerbeschädigung. `Rente.erhoeht` allein beschreibt nur die
  Voraussetzungen des § 11 Abs 2.
* **Wer erstmals später eine Grundrente bekommt, erhält die Erhöhung nach dem Alter bei der Zuerkennung, aber keine
  spätere (`erstzuerkennung_mit_alter`, `erstzuerkennung_dann_eingefroren`; Lesart, gestützt auf die Materialien).**
* **Wer schon Ansprüche geltend gemacht hat, kann nur noch Grundrente, Pflege- und Blindenzulage und
  Diätkostenzuschuss beantragen (`weitere_antraege`).**

**Annahmen:** (1) Die Grundrente ist erstmals vom Ersten eines Monats an zuerkannt (`zuerkanntAb`, Eingabe). Wer vor einer
erstmaligen Zuerkennung nach 2017 schon erfolglos Ansprüche geltend gemacht hat, fällt nicht unter Z 6; das prüft
`gebuehrt` nicht. (2) Lesart: Eine
Erhöhung, die am Tag der erstmaligen Zuerkennung schon gebührt, ist Teil der Zuerkennung nach § 113j Abs 1 Z 6 und keine
spätere Erhöhung nach Z 4. (3) Lesart: Wer am 1. 2. 2017 die Erhöhung bereits hatte, behält sie (Z 1, Leistungsbetrag).

## Nicht modelliert

* Die Zusammenfassung zum Leistungsbetrag und seine jährliche Anpassung mit dem Richtsatzfaktor (§ 113j Abs 1 Z 1, 2 und
  8; der Faktor ist eine Zahl aus dem ASVG), offene Anträge (Z 7), der Versicherungsbeitrag (Z 9), die Ausgleichszulage
  (Z 10) und die anderen Sozialentschädigungsgesetze (Abs 2).
* Ansprüche der Hinterbliebenen nach dem 1. 2. 2017.
* Ob ein höherer Grad nach einer Nachuntersuchung die Spalte der Erhöhung nach § 11 Abs 3 ändert: Text und Materialien
  sagen dazu nichts.

Keine Rechtsauskunft. Siehe README.

@nicht-modelliert 10008166/p11/abs1: Grundrente und Hundertsätze, siehe `KOVG/Rente.lean`.
@nicht-modelliert 10008166/p11/abs2: Beträge und Voraussetzungen nach Abs 2 stehen in `KOVG/Rente.lean`; hier nur § 113j.
@nicht-modelliert 10008166/p113j/abs2: Keine Auswirkung auf andere Sozialentschädigungsgesetze.
@nicht-modelliert 10008166/p115: Inkrafttretensbestimmungen; Abs 16 ist in `zeitpunkt` und `zeitpunktSterbevierteljahr` verwendet.
-/

-- Modultabelle: §§ 113j, 113k KOVG | `keine_neue_erhoehung`, `erstzuerkennung_dann_eingefroren`, `weitere_antraege`

namespace AustrianLawLean.KOVG.Leistungsbetrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.KOVG.Rente

/-- § 115 Abs 16 Z 2 KOVG mit BGBl. II Nr. 29/2017: Ab diesem Tag gilt § 113j. -/
def zeitpunkt : Datum := ⟨2017, 2, 1⟩

/-- § 115 Abs 16 Z 1 KOVG: Ab diesem Tag gilt § 113k. -/
def zeitpunktSterbevierteljahr : Datum := ⟨2015, 7, 1⟩

/-- § 11 Abs 2 und 3 KOVG: Der Erste des Monats, der auf die Vollendung des `jahre`-ten Lebensjahres folgt (Vollendung mit
Ablauf des Vortags wie in `Rente.erhoehungBeginn`, Lesart). -/
def beginnNach (geburt : Datum) (jahre : Nat) : Datum :=
  if geburt.tag == 1 then ⟨geburt.jahr + jahre, geburt.monat, 1⟩
  else if geburt.monat == 12 then ⟨geburt.jahr + jahre + 1, 1, 1⟩
  else ⟨geburt.jahr + jahre, geburt.monat + 1, 1⟩

/-- Für 60 und 55 Jahre stimmt `beginnNach` mit `Rente.erhoehungBeginn` überein. -/
theorem beginnNach_abs2 (geburt : Datum) (maennlich : Bool) :
    beginnNach geburt (if maennlich then 60 else 55) = erhoehungBeginn geburt maennlich := by
  cases maennlich <;> rfl

/-- § 113j Abs 1 Z 4 und Z 6 KOVG: Gebührt eine altersbedingte Erhöhung, die ab `beginn` vorgesehen ist, am `stichtag`,
wenn die Grundrente erstmals ab `zuerkanntAb` zuerkannt ist? Ja, wenn der Beginn erreicht ist und entweder vor dem
1. 2. 2017 lag (dann gehört sie zum Leistungsbetrag, Z 1) oder schon bei der erstmaligen Zuerkennung bestand (Z 6,
Lesart). Vorausgesetzt ist, dass die Grundrente am `stichtag` schon zuerkannt ist (`zuerkanntAb ≤ stichtag`).
@key 10008166/p113j/abs1/z4 -/
def gebuehrt (beginn zuerkanntAb stichtag : Datum) : Bool :=
  Datum.le beginn stichtag && (Datum.lt beginn zeitpunkt || Datum.le beginn zuerkanntAb)

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- § 11 Abs 2 mit § 113j Abs 1 Z 4 KOVG: Die Erhöhung nach § 11 Abs 2 gebührt Schwerbeschädigten. `schwerAb` ist der Tag,
ab dem die Schwerbeschädigung (§ 9 Abs 2) festgestellt ist, `none` ohne sie: Wird jemand erst nach dem 1. 2. 2017
schwerbeschädigt, ist auch das eine neue Erhöhung einer schon zuerkannten Grundrente. `zuerkanntAb` ist der Tag, ab dem die
Grundrente **erstmals** zuerkannt ist. Lesart: Die spätere Schwerbeschädigung zählt als neue Erhöhung (Z 4); Gegenlesart:
Die Feststellung ist eine weiterhin mögliche Entscheidung (Z 5 Satz 1, Z 8), dann gebührte die Erhöhung. -/
def erhoehtAbs2 (geburt zuerkanntAb stichtag : Datum) (maennlich : Bool) (schwerAb : Option Datum) : Bool :=
  match schwerAb with
  | none => false
  | some a => gebuehrt (spaeter (erhoehungBeginn geburt maennlich) a) zuerkanntAb stichtag

/-- § 11 Abs 3 mit § 113j Abs 1 Z 4 KOVG: Die Altersstufe (65, 70, 75 oder 80), deren Betrag an die Stelle des Betrags
nach Abs 2 tritt; `schwerAb` wie bei `erhoehtAbs2`. `none`: keine Stufe nach Abs 3 (es bleibt gegebenenfalls bei Abs 2).
@key 10008166/p11/abs3 -/
def stufeAbs3 (geburt zuerkanntAb stichtag : Datum) (schwerAb : Option Datum) : Option Nat :=
  match schwerAb with
  | none => none
  | some a => [80, 75, 70, 65].find? fun j => gebuehrt (spaeter (beginnNach geburt j) a) zuerkanntAb stichtag

private theorem lt_von_lt_le {a b c : Datum} (h1 : Datum.lt a b = true) (h2 : Datum.le b c = true) :
    Datum.lt a c = true := by
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

private theorem le_von_lt_le {a b c : Datum} (h1 : Datum.lt a b = true) (h2 : Datum.le b c = true) :
    Datum.le a c = true := by
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

/-- § 113j Abs 1 Z 4 KOVG: War die Grundrente schon vor dem 1. 2. 2017 zuerkannt, tritt eine Erhöhung, die nicht vor
diesem Tag beginnt, an keinem Stichtag ein. -/
theorem keine_neue_erhoehung (beginn zuerkanntAb stichtag : Datum)
    (hz : Datum.lt zuerkanntAb zeitpunkt = true) (hb : Datum.le zeitpunkt beginn = true) :
    gebuehrt beginn zuerkanntAb stichtag = false := by
  have h1 : Datum.lt beginn zeitpunkt = false := Datum.lt_eq_false_of_le _ _ hb
  have h2 : Datum.le beginn zuerkanntAb = false := Datum.le_eq_false_of_lt _ _ (lt_von_lt_le hz hb)
  simp [gebuehrt, h1, h2]

/-- Ein Mann, Grundrente seit 2000, geboren am 15. 3. 1957: Die Erhöhung begann am 1. 4. 2017 nicht mehr. -/
example : gebuehrt (erhoehungBeginn ⟨1957, 3, 15⟩ true) ⟨2000, 1, 1⟩ ⟨2026, 12, 25⟩ = false :=
  keine_neue_erhoehung _ _ _ (by decide) (by decide)

/-- § 113j Abs 1 Z 4, beide Seiten der Grenze: Geburt am 1. 2. 1957 (Beginn 1. 2. 2017) keine Erhöhung mehr, Geburt am
31. 1. 1957 (Beginn 1. 2. 2017) ebenso keine, Geburt am 1. 1. 1957 (Beginn 1. 1. 2017) weiterhin. Wer 1950 geboren ist,
aber erst ab 2020 schwerbeschädigt, bekommt sie bei einer 2000 zuerkannten Grundrente nicht. -/
theorem grenze_2017 :
    erhoehtAbs2 ⟨1957, 2, 1⟩ ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ true (some ⟨2000, 1, 1⟩) = false ∧
    erhoehtAbs2 ⟨1957, 1, 31⟩ ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ true (some ⟨2000, 1, 1⟩) = false ∧
    erhoehtAbs2 ⟨1957, 1, 1⟩ ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ true (some ⟨2000, 1, 1⟩) = true ∧
    erhoehtAbs2 ⟨1950, 5, 5⟩ ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ true (some ⟨2020, 1, 1⟩) = false ∧
    erhoehtAbs2 ⟨1950, 5, 5⟩ ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ true none = false := by decide

/-- § 113j Abs 1 Z 6 KOVG (Lesart): Wird die Grundrente erstmals zuerkannt, nachdem der Beginn der Erhöhung erreicht ist,
gebührt die Erhöhung. -/
theorem erstzuerkennung_mit_alter (beginn zuerkanntAb stichtag : Datum)
    (h1 : Datum.le beginn zuerkanntAb = true) (h2 : Datum.le beginn stichtag = true) :
    gebuehrt beginn zuerkanntAb stichtag = true := by
  simp [gebuehrt, h1, h2]

/-- Erstmals ab 1. 1. 2020 zuerkannt, Mann, geboren 1958: Erhöhung nach Abs 2 gebührt. -/
example : gebuehrt (erhoehungBeginn ⟨1958, 5, 5⟩ true) ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ = true :=
  erstzuerkennung_mit_alter _ _ _ (by decide) (by decide)

/-- § 113j Abs 1 Z 4 und 6: Wer erstmals ab 2020 eine Grundrente bekommt und 1958 geboren ist, hat die Erhöhung nach
Abs 2, mit 65 (ab 1. 6. 2023) aber keine Stufe nach Abs 3; wer 1954 geboren ist, hat die Stufe 65 und mit 70
(ab 1. 6. 2024) nicht die Stufe 70. -/
theorem erstzuerkennung_dann_eingefroren :
    erhoehtAbs2 ⟨1958, 5, 5⟩ ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ true (some ⟨2020, 1, 1⟩) = true ∧
    stufeAbs3 ⟨1958, 5, 5⟩ ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ (some ⟨2020, 1, 1⟩) = none ∧
    stufeAbs3 ⟨1954, 5, 5⟩ ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ (some ⟨2020, 1, 1⟩) = some 65 := by decide

/-- § 11 Abs 3 vor dem 1. 2. 2017: Die Stufen folgen dem Alter; ohne Schwerbeschädigung gibt es keine. -/
theorem stufen_vor_2017 :
    stufeAbs3 ⟨1936, 5, 5⟩ ⟨2000, 1, 1⟩ ⟨2016, 5, 1⟩ (some ⟨2000, 1, 1⟩) = some 75 ∧
    stufeAbs3 ⟨1936, 5, 5⟩ ⟨2000, 1, 1⟩ ⟨2016, 6, 1⟩ (some ⟨2000, 1, 1⟩) = some 80 ∧
    stufeAbs3 ⟨1936, 5, 5⟩ ⟨2000, 1, 1⟩ ⟨2016, 6, 1⟩ none = none ∧
    stufeAbs3 ⟨1946, 5, 5⟩ ⟨2000, 1, 1⟩ ⟨2016, 6, 1⟩ (some ⟨2000, 1, 1⟩) = some 70 ∧
    stufeAbs3 ⟨1946, 5, 5⟩ ⟨2000, 1, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2000, 1, 1⟩) = some 70 := by decide

/-- § 113j Abs 1 Z 4, jede Altersstufe: Ab dem 1. 2. 2017 ändert sich bei einer davor zuerkannten Grundrente an
`gebuehrt` nichts mehr: Zwei Stichtage ab diesem Tag ergeben dasselbe. -/
theorem seit_2017_unveraendert (beginn zuerkanntAb s1 s2 : Datum)
    (hz : Datum.lt zuerkanntAb zeitpunkt = true)
    (h1 : Datum.le zeitpunkt s1 = true) (h2 : Datum.le zeitpunkt s2 = true) :
    gebuehrt beginn zuerkanntAb s1 = gebuehrt beginn zuerkanntAb s2 := by
  by_cases hb : Datum.lt beginn zeitpunkt = true
  · simp [gebuehrt, le_von_lt_le hb h1, le_von_lt_le hb h2, hb]
  · have hb' : Datum.le zeitpunkt beginn = true := by
      simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hb ⊢
      omega
    rw [keine_neue_erhoehung _ _ _ hz hb', keine_neue_erhoehung _ _ _ hz hb']

/-- Zu `seit_2017_unveraendert`: 1956 geboren, 2017 und 2026 gleich. -/
example : gebuehrt (beginnNach ⟨1956, 5, 5⟩ 60) ⟨2000, 1, 1⟩ ⟨2017, 2, 1⟩ =
    gebuehrt (beginnNach ⟨1956, 5, 5⟩ 60) ⟨2000, 1, 1⟩ ⟨2026, 12, 25⟩ :=
  seit_2017_unveraendert _ _ _ _ (by decide) (by decide) (by decide)

/-! ## Anträge nach § 113j Abs 1 Z 3, 5 und 6 -/

/-- Die Rentenleistungen für Beschädigte (Aufzählung nach den Materialien zu § 113j Abs 1). -/
inductive Leistung where
  | grundrente
  | zusatzrente
  | schwerstbeschaedigtenzulage
  | familienzulage
  | pflegeOderBlindenzulage
  | diaetzuschuss
  | kleiderpauschale
  | blindenfuehrzulage
  deriving DecidableEq, Repr

/-- § 113j Abs 1 Z 5 Satz 1: Leistungen, für die Anträge und Erhöhungsanträge möglich bleiben. -/
def bleibtBeantragbar : Leistung → Bool
  | .grundrente => true
  | .pflegeOderBlindenzulage => true
  | .diaetzuschuss => true
  | _ => false

/-- § 113j Abs 1 Z 5 und 6 KOVG: Kann ein Beschädigter am `tag` die Leistung noch beantragen? Vor dem 1. 2. 2017 ja (die
Voraussetzungen der Leistung selbst sind nicht Gegenstand). Danach bei `bleibtBeantragbar` und für Personen, die noch nie
einen Antrag nach dem KOVG eingebracht haben (`schonGeltendGemacht = false`, Tatsache zum Zeitpunkt des Antrags).
@key 10008166/p113j/abs1/z5
@key 10008166/p113j/abs1/z6 -/
def antragMoeglich (l : Leistung) (schonGeltendGemacht : Bool) (tag : Datum) : Bool :=
  Datum.lt tag zeitpunkt || bleibtBeantragbar l || !schonGeltendGemacht

/-- § 113j Abs 1 Z 5 und 6: Wer schon einen Anspruch geltend gemacht hat, kann ab dem 1. 2. 2017 nur noch Grundrente,
Pflege- oder Blindenzulage und Diätkostenzuschuss beantragen. -/
theorem weitere_antraege (l : Leistung) (tag : Datum) (h : Datum.le zeitpunkt tag = true) :
    antragMoeglich l true tag = bleibtBeantragbar l := by
  have : Datum.lt tag zeitpunkt = false := Datum.lt_eq_false_of_le _ _ h
  simp [antragMoeglich, this]

/-- Die Zusatzrente am 25. 12. 2026. -/
example : antragMoeglich .zusatzrente true ⟨2026, 12, 25⟩ = false := by
  rw [weitere_antraege _ _ (by decide)]; rfl

/-- § 113j Abs 1 Z 6 und die Grenze: Der Erstantrag auf Zusatzrente bleibt möglich; am 31. 1. 2017 konnte ihn jeder
stellen, am 1. 2. 2017 nicht mehr, wer schon Ansprüche geltend gemacht hat. -/
theorem erstantrag_und_grenze :
    antragMoeglich .zusatzrente false ⟨2026, 12, 25⟩ = true ∧
    antragMoeglich .zusatzrente true ⟨2017, 1, 31⟩ = true ∧
    antragMoeglich .zusatzrente true ⟨2017, 2, 1⟩ = false ∧
    antragMoeglich .diaetzuschuss true ⟨2026, 12, 25⟩ = true ∧
    antragMoeglich .grundrente true ⟨2026, 12, 25⟩ = true ∧
    antragMoeglich .pflegeOderBlindenzulage true ⟨2026, 12, 25⟩ = true ∧
    antragMoeglich .familienzulage true ⟨2026, 12, 25⟩ = false := by decide

/-- § 113j Abs 1 Z 3: Wird eine einkommensabhängige Rentenleistung am `tag` noch neu bemessen? (Vor dem 1. 2. 2017 nach
den allgemeinen Regeln.)
@key 10008166/p113j/abs1/z3 -/
def neubemessungEinkommen (tag : Datum) : Bool := Datum.lt tag zeitpunkt

/-- § 113j Abs 1 Z 3: beide Seiten der Grenze. -/
theorem neubemessung_grenze :
    neubemessungEinkommen ⟨2017, 1, 31⟩ = true ∧ neubemessungEinkommen ⟨2017, 2, 1⟩ = false := by decide

/-! ## Sterbevierteljahr (§ 113k) -/

/-- § 113k KOVG: Besteht bei einem Anspruch auf Gebührnisse für das Sterbevierteljahr, der am `entstanden` entsteht,
daneben noch der Anspruch auf Sterbegeld nach § 47 (mit Anrechnung nach § 48 Abs 1 letzter Satz)? Die Voraussetzungen
von §§ 47 und 48 sind nicht modelliert.
@key 10008166/p113k -/
def sterbegeldNebenSterbevierteljahr (entstanden : Datum) : Bool := Datum.lt entstanden zeitpunktSterbevierteljahr

/-- § 113k: beide Seiten der Grenze. -/
theorem sterbegeld_grenze :
    sterbegeldNebenSterbevierteljahr ⟨2015, 6, 30⟩ = true ∧ sterbegeldNebenSterbevierteljahr ⟨2015, 7, 1⟩ = false := by
  decide

end AustrianLawLean.KOVG.Leistungsbetrag
