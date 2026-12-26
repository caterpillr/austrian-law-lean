import AustrianLawLean.KtnSHG.Sonderleistungen
import AustrianLawLean.Grundlagen.Fristende
/-!
# K-SHG 2021: Zuständigkeit, Kostentragung der Gemeinden, Abgabenfreiheit (§§ 35, 37, 38)

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 35
(`LKT40019901`; davor `LKT40015174` und `LKT40018071`), § 37 (`LKT40019904`; davor `LKT40015176` und `LKT40019902`), § 38
(`LKT40015177`).

Zitate (wörtlich, Auszüge):
* **§ 35 Abs 4 Satz 1 (Auszug):** „stimmen diese nicht überein, nach dem Hauptwohnsitz des Hilfe Suchenden.“
* **§ 37 Abs 1:** „Die Kosten für Aufgaben nach diesem Gesetz, ausgenommen jene nach § 20, sind vom Land zu tragen. Die
  Gemeinden haben dem Land den Kostenaufwand in Höhe von 50 vH zu erstatten.“
* **§ 37 Abs 3 (Auszug):** „Der Mittelwert zwischen dem Faktor eins und dem Finanzkraftfaktor einer Gemeinde ist mit der Volkszahl“
* **§ 37 Abs 6 (Auszug):** „so sind diese von den von Land und Gemeinden gemeinschaftlich zu tragenden Kosten abzuziehen.“
* **§ 37 Abs 8 Satz 1:** „Die Endabrechnung hat spätestens im zweiten Quartal des Folgejahres zu erfolgen.“
* **§ 38 (Auszug):** „sind keine Landes- und Gemeindeverwaltungsabgaben zu entrichten.“

## Geltungsbeginn
Seit 1. Jänner 2021; davor `none`. § 35: Bis 30. April 2023 fehlten die Regel für abweichenden Hauptwohnsitz und § 16a
(`LKT40015174`); bis 31. März 2025 entschied das Land über § 14 (`LKT40018071`). § 37 Abs 5 (Kosten nach § 14 direkt der
Antragsgemeinde) ist seit 1. April 2025 entfallen (`LKT40019904`), gilt aber nach Art. V Abs. 3 LGBl. Nr. 82/2024 für anhängige
Verfahren weiter. Die Volkszahl und die Finanzkraft richten sich seit 1. Jänner 2025 nach dem FAG 2024 (vorher FAG 2017); beide
sind hier Eingaben.

## Rechtsprechung
Abgefragt am 26. 12. 2026 unter „SHG Krnt 2021“ beim LVwG Kärnten: KLVwG-118/2/2024 (22. Jänner 2024) wendet § 35 Abs 4 an
(Hauptwohnsitz geht vor, wenn er vom tatsächlichen Aufenthalt abweicht). Zu § 37 keine Treffer.

## Befunde
* **Die nach der gewichteten Volkszahl aufgeteilten Anteile ergeben zusammen genau die Hälfte der verteilten Kosten
  (`ktn_anteile_summe`).** Der Satz nimmt die Kosten nach Abzug der Kostenersätze (Abs 6) und ohne die nach Abs 5 direkt
  zugerechneten Kosten als Eingabe. Eine Gemeinde mit doppelter Finanzkraft zählt bei gleicher Volkszahl eineinhalbmal so viel wie eine
  durchschnittliche (`gewicht_beispiele`).
* **Bei Nichtübereinstimmung von Hauptwohnsitz und Aufenthalt sagt erst die Fassung seit 1. Mai 2023, wer zuständig ist
  (`oertlich_fassung`).**

## Nicht modelliert
* § 36 (Vereinbarungen mit den Trägern der freien Wohlfahrtspflege).
* Die Ermittlung der Finanzkraft (§ 27 Abs 3 Z 3 lit b FAG 2024), die Vorschüsse (Abs 7) außer als Eingabe und ihre Festsetzung.
* Rundung: Das Gesetz sagt nichts; die Anteile sind als Brüche (`Rat`) gerechnet.
* § 39 (eigener Wirkungsbereich), §§ 40 und 42 (Daten, Verweise).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 35, 37, 38 K-SHG 2021 (Zuständigkeit, Kostentragung der Gemeinden, Abgabenfreiheit) | `ktn_anteile_summe`, `oertlich_fassung`
namespace AustrianLawLean.KtnSHG.Kosten
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KtnSHG.Fassungen AustrianLawLean.KtnSHG.Sonderleistungen

/-- Wer entscheidet oder vorsorgt. -/
inductive Traeger where
  | bezirksverwaltungsbehoerde
  /-- Das Land im Wege der Privatwirtschaftsverwaltung. -/
  | land
  | gemeinde
  deriving DecidableEq, Repr

/-- § 35 Abs 1 bis 3. `anhaengig14` = ein am 1. April 2025 anhängiges Verfahren nach § 14. `none` = für diese Leistung nennt § 35
    am Stichtag niemanden (vor 2021; § 16a vor 1. Mai 2023; § 14 nach seinem Entfall ohne anhängiges Verfahren). -/
def zustaendig (stichtag : Datum) (l : Leistung) (anhaengig14 : Bool) : Option Traeger :=
  match fassung stichtag with
  | none => none
  | some f =>
    match l with
    | .lebensunterhalt12 | .haertefall15 | .kvBeitrag16 | .krankheit16 | .weitereGesundheit16 | .alterssicherung17 =>
        some .bezirksverwaltungsbehoerde
    | .ueberbrueckung16a => if f = .stamm then none else some .bezirksverwaltungsbehoerde
    | .heizzuschuss14 => if Datum.lt stichtag ⟨2025, 4, 1⟩ || anhaengig14 then some .land else none
    | .gewalt18 | .schulden19 => some .land
    | .wohnungslos20 => some .gemeinde

theorem ktn_zustaendig_faelle :
    zustaendig ⟨2026, 1, 1⟩ .lebensunterhalt12 false = some .bezirksverwaltungsbehoerde ∧
    zustaendig ⟨2026, 1, 1⟩ .gewalt18 false = some .land ∧ zustaendig ⟨2026, 1, 1⟩ .wohnungslos20 false = some .gemeinde ∧
    zustaendig ⟨2023, 4, 30⟩ .ueberbrueckung16a false = none ∧
    zustaendig ⟨2023, 5, 1⟩ .ueberbrueckung16a false = some .bezirksverwaltungsbehoerde ∧
    zustaendig ⟨2025, 3, 31⟩ .heizzuschuss14 false = some .land ∧ zustaendig ⟨2025, 4, 1⟩ .heizzuschuss14 false = none ∧
    zustaendig ⟨2025, 4, 1⟩ .heizzuschuss14 true = some .land := by decide

/-- § 35 Abs 4 und 5: Örtlich zuständige Bezirksverwaltungsbehörde. `hws` und `aufenthalt` sind die Bezirke des
    Hauptwohnsitzes und des tatsächlichen Aufenthalts. Ab 1. Mai 2023 gilt bei Abweichung der Hauptwohnsitz, ebenso für § 16a
    (Abs 5). Vorher sagt der Text nicht, was bei Abweichung gilt: `none`. -/
def oertlich (stichtag : Datum) (hws aufenthalt : Nat) : Option Nat :=
  match fassung stichtag with
  | none => none
  | some f =>
      if hws = aufenthalt then some hws
      else if f = .stamm then none
      else some hws

theorem oertlich_fassung :
    oertlich ⟨2026, 1, 1⟩ 1 2 = some 1 ∧ oertlich ⟨2023, 5, 1⟩ 1 2 = some 1 ∧ oertlich ⟨2023, 4, 30⟩ 1 2 = none ∧
    oertlich ⟨2023, 4, 30⟩ 3 3 = some 3 := by decide

/-- § 35 Abs 4 Satz 2: Bei Gefahr in Verzug hat jede Bezirksverwaltungsbehörde die unaufschiebbaren Maßnahmen in ihrem
    Amtsbereich zu treffen (und die zuständige zu verständigen). -/
def mussEingreifen (stichtag : Datum) (gefahrInVerzug imAmtsbereich : Bool) : Option Bool :=
  (fassung stichtag).map (fun _ => gefahrInVerzug && imAmtsbereich)

theorem eingreifen_grenzen :
    mussEingreifen ⟨2026, 1, 1⟩ true true = some true ∧ mussEingreifen ⟨2026, 1, 1⟩ false true = some false ∧
    mussEingreifen ⟨2026, 1, 1⟩ true false = some false := by decide

/-- Eine Gemeinde: Finanzkraft je Einwohner im Verhältnis zum Landesdurchschnitt (`faktor`) und Volkszahl. -/
structure Gemeinde where
  faktor : Rat
  volkszahl : Nat

/-- § 37 Abs 3: Mittelwert zwischen eins und dem Finanzkraftfaktor, mal Volkszahl. -/
def gewicht (g : Gemeinde) : Rat := (1 + g.faktor) / 2 * (g.volkszahl : Rat)

/-- Bei gleicher, positiver Volkszahl zählt die finanzstärkere Gemeinde mehr. -/
theorem ktn_gewicht_monoton (a b : Rat) (n : Nat) (h : a < b) (hn : 0 < n) : gewicht ⟨a, n⟩ < gewicht ⟨b, n⟩ := by
  unfold gewicht
  have hn' : (0 : Rat) < (n : Rat) := by exact_mod_cast hn
  refine Rat.mul_lt_mul_of_pos_right ?_ hn'
  grind

theorem gewicht_beispiele :
    gewicht ⟨1, 1000⟩ = 1000 ∧ gewicht ⟨2, 1000⟩ = 1500 ∧ gewicht ⟨0, 1000⟩ = 500 ∧ gewicht ⟨1 / 2, 2000⟩ = 1500 := by decide +kernel

/-- § 37 Abs 6: Vom Land erhaltene Kostenersätze sind abzuziehen. Abs 1 und 2: die Kosten nach § 20 zählen nicht dazu. -/
def gemeinsameKosten (kostenOhne20Cent ersaetzeCent : Nat) : Nat := kostenOhne20Cent - ersaetzeCent

example : gemeinsameKosten 100000 30000 = 70000 ∧ gemeinsameKosten 100000 100000 = 0 := by decide

/-- § 37 Abs 1: der von allen Gemeinden zu erstattende Teil, die Hälfte. -/
def anteilAllerGemeinden (kostenCent : Nat) : Rat := (kostenCent : Rat) / 2

/-- § 37 Abs 3: Anteil einer Gemeinde nach der gewichteten Volkszahl; `summe` = Summe der Gewichte aller Gemeinden. `kostenCent` =
    die gemeinsamen Kosten nach Abs 6 (`gemeinsameKosten`), ohne die nach Abs 5 direkt zugerechneten Leistungen nach § 14
    („soweit Abs. 5 nicht anderes bestimmt“, `anteil14`). -/
def anteil (kostenCent : Nat) (g : Gemeinde) (summe : Rat) : Rat := anteilAllerGemeinden kostenCent * gewicht g / summe

/-- Die Summe der Gewichte. -/
def summeGewichte (l : List Gemeinde) : Rat := (l.map gewicht).sum

theorem anteil_liste (k : Nat) (S : Rat) (l : List Gemeinde) :
    (l.map (fun g => anteil k g S)).sum = anteilAllerGemeinden k * summeGewichte l / S := by
  induction l with
  | nil => simp [summeGewichte, Rat.div_def]
  | cons g t ih =>
      simp only [summeGewichte, List.map_cons, List.sum_cons] at ih ⊢
      rw [ih]
      simp only [anteil, Rat.div_def, Rat.mul_add, Rat.add_mul]

/-- Die Anteile aller Gemeinden ergeben zusammen genau die Hälfte der Kosten, sofern die Summe der Gewichte nicht null ist. -/
theorem ktn_anteile_summe (k : Nat) (l : List Gemeinde) (h : summeGewichte l ≠ 0) :
    (l.map (fun g => anteil k g (summeGewichte l))).sum = anteilAllerGemeinden k := by
  rw [anteil_liste, Rat.div_def, Rat.mul_assoc, Rat.mul_inv_cancel _ h, Rat.mul_one]

example : (([⟨1, 1000⟩, ⟨2, 1000⟩] : List Gemeinde).map
    (fun g => anteil 500000 g (summeGewichte [⟨1, 1000⟩, ⟨2, 1000⟩]))).sum = 250000 := by decide +kernel

example : anteil 500000 ⟨2, 1000⟩ 2500 = 150000 ∧ anteil 500000 ⟨1, 1000⟩ 2500 = 100000 := by decide +kernel

/-- § 37 Abs 5: Kostenanteil, der für eine Leistung nach § 14 unmittelbar der Antragsgemeinde zuzurechnen ist. Seit
    1. April 2025 nur für anhängige Verfahren. `none` = es gibt keine solche Zurechnung. -/
def anteil14 (stichtag : Datum) (anhaengig14 : Bool) (kosten14Cent : Nat) : Option Rat :=
  match fassung stichtag with
  | none => none
  | some _ => if Datum.lt stichtag ⟨2025, 4, 1⟩ || anhaengig14 then some (anteilAllerGemeinden kosten14Cent) else none

theorem zurechnung14 :
    anteil14 ⟨2025, 3, 31⟩ false 1000 = some 500 ∧ anteil14 ⟨2025, 4, 1⟩ false 1000 = none ∧
    anteil14 ⟨2025, 4, 1⟩ true 1000 = some 500 := by decide +kernel

/-- Das Ergebnis der Endabrechnung (§ 37 Abs 8). -/
inductive Abrechnung where
  /-- Z 1: Der Vorschuss war niedriger; die Differenz wird von den Ertragsanteilen einbehalten. -/
  | einbehalten (cent : Rat)
  /-- Z 2: Der Vorschuss war höher; die Differenz wird ausbezahlt. -/
  | auszahlen (cent : Rat)
  | ausgeglichen
  deriving DecidableEq, Repr

/-- § 37 Abs 8 Z 1 und 2: Vergleich des im Vorjahr geleisteten Vorschusses mit dem Kostenanteil. -/
def endabrechnung (vorschussCent anteilCent : Rat) : Abrechnung :=
  if vorschussCent < anteilCent then .einbehalten (anteilCent - vorschussCent)
  else if anteilCent < vorschussCent then .auszahlen (vorschussCent - anteilCent)
  else .ausgeglichen

theorem endabrechnung_grenze :
    endabrechnung 99 100 = .einbehalten 1 ∧ endabrechnung 101 100 = .auszahlen 1 ∧ endabrechnung 100 100 = .ausgeglichen := by
  decide +kernel

/-- § 37 Abs 8 Satz 1: Ist die Endabrechnung für das Jahr `jahr` rechtzeitig? Spätestens im zweiten Quartal des Folgejahres, also
    bis 30. Juni. Ob sich das Ende an einem freien Tag verschiebt, sagt der Text nicht (beide Enden, dazwischen offen). -/
def endabrechnungRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  (fassung ⟨jahr, 12, 31⟩).map (fun _ => rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 6, 30⟩ tag)

/-- Der 30. Juni 2029 ist ein Samstag: am Montag, 2. Juli, offen. -/
theorem abrechnung_frist :
    endabrechnungRechtzeitig 2026 ⟨2027, 6, 30⟩ = some ja ∧ endabrechnungRechtzeitig 2028 ⟨2029, 7, 2⟩ = some offen ∧
    endabrechnungRechtzeitig 2028 ⟨2029, 7, 3⟩ = some nein ∧ endabrechnungRechtzeitig 2020 ⟨2021, 1, 1⟩ = none := by decide +kernel

/-- § 38: Keine Landes- und Gemeindeverwaltungsabgaben in den Angelegenheiten des Gesetzes; Zeugnisse, Bestätigungen und
    Beglaubigungen nur, soweit sie in einem Verfahren auf Leistungen verwendet werden sollen. Ob Bundesabgaben (Gebühren) anfallen
    und ob außerhalb dieser Fälle Abgaben zu entrichten sind, sagt § 38 nicht (`none`). -/
def abgabenfrei (stichtag : Datum) (landOderGemeindeabgabe angelegenheitDesGesetzes zeugnisFuerLeistung : Bool) : Option Bool :=
  if !landOderGemeindeabgabe then none
  else match fassung stichtag with
    | none => none
    | some _ => if angelegenheitDesGesetzes || zeugnisFuerLeistung then some true else none

theorem abgaben_grenzen :
    abgabenfrei ⟨2026, 1, 1⟩ true true false = some true ∧ abgabenfrei ⟨2026, 1, 1⟩ true false true = some true ∧
    abgabenfrei ⟨2026, 1, 1⟩ true false false = none ∧ abgabenfrei ⟨2026, 1, 1⟩ false true true = none := by decide

end AustrianLawLean.KtnSHG.Kosten
