import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Jagdgesetz 2004: Eigenjagd- und Genossenschaftsjagdgebiet (§§ 5, 6, 8, 9)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10000088 (TJG 2004). Dokumentnummern: § 5
(`LTI40051026`, seit 20. 8. 2024), § 6 (`LTI40039527`, seit 31. 3. 2017), § 8 (`LTI40047294`, seit 1. 4. 2022), § 9 (`LTI40037534`,
seit 1. 10. 2015), § 69 (`LTI40053960`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 5 Abs 1 (Auszug):** „Ein Eigenjagdgebiet ist eine im Zeitpunkt des Inkrafttretens dieses Gesetzes demselben Eigentümer […] gehörige
  zusammenhängende land- oder forstwirtschaftlich nutzbare Grundfläche von mindestens 200 Hektar“
* **§ 5 Abs 2:** „Ein Eigenjagdgebiet ist auch eine Grundfläche im Ausmaß von 115 bis 200 Hektar, wenn sie vor Inkrafttreten dieses
  Gesetzes als Eigenjagdgebiet festgestellt und ihrem Eigentümer die Ausübung der Jagd zuerkannt war.“
* **§ 5 Abs 4 (Auszug):** „Sofern nicht die Voraussetzungen der Abs. 1 bis 3 vorliegen, ist ein Eigenjagdgebiet eine demselben Eigentümer
  […] gehörige zusammenhängende land- oder forstwirtschaftlich nutzbare Grundfläche von mindestens 300 Hektar“
* **§ 5 Abs 5 (Auszug):** „Abweichend vom Abs. 4 ist eine demselben Eigentümer […] gehörige zusammenhängende land- oder forstwirtschaftlich
  nutzbare Grundfläche im Ausmaß von mindestens 115 Hektar dann ein Eigenjagdgebiet, wenn a) sich nach Einstands- und
  Äsungsbedingungen zumindest eine Schalenwildart ganzjährig als Standwild halten kann und die abschussplanmäßige Nutzung zumindest
  einer Schalenwildart möglich ist, b) Interessen der Landeskultur der Feststellung als Eigenjagdgebiet nicht entgegenstehen, c) die
  ordnungsgemäße Jagdausübung auf den betroffenen Grundflächen und den benachbarten Jagdgebieten nicht wesentlich erschwert wird und
  d) Dritte dadurch in ihren rechtlichen und wirtschaftlichen Interessen nicht unverhältnismäßig beeinträchtigt werden.“
* **§ 69 Abs 3:** „Ein Antrag auf Feststellung einer Eigenjagd nach § 5 Abs. 5 in der Fassung des Gesetzes LGBl. Nr. 64/2015 ist bei
  sonstiger Unzulässigkeit bis zum Ablauf des 31. Dezember 2017 bei der Bezirksverwaltungsbehörde einzubringen.“
* **§ 6 Abs 1 (Satz 1):** „Alle in einer Ortsgemeinde liegenden Grundflächen, die nicht als Eigenjagdgebiete festgestellt sind, bilden das
  Genossenschaftsjagdgebiet, wenn sie zusammenhängen (§ 9 Abs. 1) und mindestens 500 Hektar umfassen.“
* **§ 6 Abs 3:** „Grundflächen, die vor Inkrafttreten dieses Gesetzes als Genossenschaftsjagdgebiete festgestellt wurden, bilden, solange
  sie das Ausmaß von mindestens 300 Hektar umfassen, weiterhin ein Genossenschaftsjagdgebiet.“
* **§ 8 Abs 2 (Auszug):** „Grundflächen, die von einem Eigenjagd- oder Genossenschaftsjagdgebiet wenigstens zu drei Vierteln ihres
  Umfanges umschlossen werden, sind auf Antrag […] diesem Jagdgebiet anzugliedern, wenn es die ordnungsgemäße Jagdausübung erfordert
  und wenn dadurch die Mindestgröße eines Jagdgebietes nicht verlorengeht.“
* **§ 9 Abs 1 (Satz 2):** „Der Zusammenhang von Grundstücken ist auch dann gegeben, wenn sie nur in einem Punkt zusammenstoßen.“
* **§ 9 Abs 3:** „Grundflächen, die an ihrer breitesten Stelle weniger als 200 Meter breit sind, bilden kein Jagdgebiet; sie stellen bei
  einer Länge von mehr als 400 Metern den Zusammenhang zur Bildung eines Jagdgebietes zwischen Grundstücksteilen nicht her und dürfen
  bei der Berechnung der Größe des Jagdgebietes nicht mitgerechnet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 5 gilt in dieser Fassung seit 20. August 2024, § 6 seit 31. März 2017. „Inkrafttreten dieses Gesetzes“ in § 5 Abs 1 bis 3 ist
das ursprüngliche Inkrafttreten; das Modell nimmt die damalige Lage (Eigentümer, Fläche, Feststellung) als Eingabe.
`eigenjagdgebiet` und `genossenschaftsjagdgebiet` geben vor dem 20. August 2024 `none`. Die Funktionen zu §§ 8 und 9 haben keinen
Stichtag: Sie beschreiben § 8 seit 1. April 2022 und § 9 seit 1. Oktober 2015.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH, Rechtssätze): „JagdG Tir 2004 §5“ (40 Treffer, zehn gezeigt), „§6“ (10), „§8“ (6), „§9“ (4).
* **VwGH Ra 2021/03/0066** (5. 10. 2021, ECLI:AT:VWGH:2021:RA2021030066.L01): Die Feststellung nach § 5 Abs 5 war »befristet für bis
  zum Ablauf des 31. Dezember 2017 gestellte Anträge« möglich; die vier Voraussetzungen »müssen kumulativ vorliegen«
  (`antragFristgerecht`, `neuantrag_unter_300_nein`).
* **VwGH Ra 2019/03/0121** (28. 1. 2020, ECLI:AT:VWGH:2020:RA2019030121.L02): Der Zusammenhang nach § 9 Abs 1 gilt auch für
  Eigenjagdgebiete. Er ist hier Voraussetzung der Eingabe (`Grundflaeche` ist zusammenhängend).

## Befunde

* **Für neue Anträge gilt die 115-ha-Schwelle nicht mehr (`neuantrag_unter_300_nein`):** Ohne Altrecht braucht es seit 2018 die 300 ha;
  nur ein bis 31. Dezember 2017 eingebrachter Antrag kann noch nach § 5 Abs 5 beurteilt werden (`eigenjagd_grenzen`). Die 200 ha der Abs 1 gelten nur
  für Grundflächen, die schon bei Inkrafttreten demselben Eigentümer gehörten.
* **Eine schmale Fläche zählt nicht mit (`schmal_zaehlt_nicht`):** unter 200 m breit und über 400 m lang.
* **Die Angliederung nach § 8 Abs 2 braucht wenigstens drei Viertel des Umfangs (`angliederung_grenze`).**

## Nicht modelliert

* § 5 Abs 3 die Überprüfung selbst (nur ihr Ergebnis ist Eingabe), § 5 Abs 6 und 7 (Grenzflächen mit anderen Bundesländern, Teilung
  ab 3300 ha; nur als `offen`), § 69 Abs 1 und 2 (Fortgeltung alter Jagdgebiete); § 6 Abs 2 (Zerlegung); § 7 (Gehege); § 8 Abs 1, 3 bis 6 (Angliederung zu kleiner Gemeindeflächen, Grenzbegradigung,
  Pachtzinsanteil); § 9 Abs 2, 4 und 5 (Straßen und Gewässer, Vereinbarungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 8, 9 Tiroler Jagdgesetz 2004: Eigenjagd ab 300 ha (200 oder 115 ha nur bei Altbestand oder Antrag bis Ende 2017), Genossenschaftsjagd ab 500 ha, schmale Flächen, Angliederung | `eigenjagd_grenzen`, `schmal_zaehlt_nicht`, `angliederung_grenze`

namespace AustrianLawLean.TirJagdG.Jagdgebiet

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die geltende Fassung des § 5. -/
def giltAb : Datum := ⟨2024, 8, 20⟩

/-- Flächen in Quadratmetern: `n` Hektar. -/
def ha (n : Nat) : Nat := n * 10000

/-- § 5 Abs 1 bis 5: die Lage einer zusammenhängenden, land- oder forstwirtschaftlich nutzbaren Grundfläche desselben Eigentümers. -/
structure Grundflaeche where
  flaeche : Nat
  /-- Abs 1: schon beim Inkrafttreten des Gesetzes demselben Eigentümer gehörig (Fläche wie heute). -/
  schonBeiInkrafttretenEigen : Bool
  /-- Abs 2: vor Inkrafttreten als Eigenjagdgebiet festgestellt. -/
  altFestgestellt : Bool
  /-- Abs 2: dem Eigentümer war die Ausübung der Jagd zuerkannt. -/
  altZuerkannt : Bool
  /-- Abs 5 lit a: Schalenwild als Standwild und abschussplanmäßige Nutzung möglich (Wertung). -/
  wildStandort : Wertung
  /-- Abs 5 lit b: Interessen der Landeskultur stehen nicht entgegen (Wertung). -/
  landeskulturUnbedenklich : Wertung
  /-- Abs 5 lit c: Jagdausübung nicht wesentlich erschwert (Wertung). -/
  jagdNichtErschwert : Wertung
  /-- Abs 5 lit d: Dritte nicht unverhältnismäßig beeinträchtigt (Wertung). -/
  dritteUnbeeintraechtigt : Wertung
  /-- § 69 Abs 3: Tag, an dem der Antrag auf Feststellung eingebracht wurde. -/
  antragAm : Datum
  /-- Abs 3: Eine bis 31. Dezember 1965 beantragte Überprüfung ergab Standwild und abschussplanmäßige Nutzung. -/
  ueberpruefungPositiv : Bool
  /-- Abs 6 oder 7: Feststellung wegen Zusammenhangs mit einem Eigenjagdgebiet im Nachbarland oder als Teil eines großen
      Eigenjagdgebiets kommt in Betracht (nicht modelliert). -/
  sonderfeststellungMoeglich : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 5 lit a bis d zusammen. -/
def vierVoraussetzungen (g : Grundflaeche) : Wertung :=
  und g.wildStandort (und g.landeskulturUnbedenklich (und g.jagdNichtErschwert g.dritteUnbeeintraechtigt))

/-- § 69 Abs 3: Der Weg des § 5 Abs 5 steht nur einem bis zum Ablauf des 31. Dezember 2017 eingebrachten Antrag offen. -/
def antragFristgerecht (antrag : Datum) : Bool := Datum.le antrag ⟨2017, 12, 31⟩

/-- § 5 Abs 1 bis 5 mit § 69 Abs 3: Ist die Fläche ein Eigenjagdgebiet? Abs 1 (200 ha, schon bei Inkrafttreten), Abs 2 (115 ha, alt
    festgestellt und zuerkannt), Abs 3 (115 bis 200 ha, alt festgestellt, nicht zuerkannt, Überprüfung positiv), Abs 4 (300 ha) oder
    Abs 5 (115 ha mit den vier Voraussetzungen). Kommt eine Feststellung nach Abs 6 oder 7 in Betracht, bleibt ein sonstiges „nein“
    `offen`. `none` vor dem 20. August 2024. -/
def eigenjagdgebiet (am : Datum) (g : Grundflaeche) : Option Wertung :=
  if Datum.lt am giltAb then none
  else some (oder (ofBool (g.schonBeiInkrafttretenEigen && decide (ha 200 ≤ g.flaeche)))
    (oder (ofBool (g.altFestgestellt && (g.altZuerkannt || g.ueberpruefungPositiv) && decide (ha 115 ≤ g.flaeche) &&
        decide (g.flaeche ≤ ha 200)))
      (oder (ofBool (decide (ha 300 ≤ g.flaeche)))
        (oder (und (ofBool (antragFristgerecht g.antragAm && decide (ha 115 ≤ g.flaeche))) (vierVoraussetzungen g))
          (if g.sonderfeststellungMoeglich then offen else nein)))))

/-- § 6 Abs 1 und 3: Genossenschaftsjagdgebiet der Ortsgemeinde. `altFestgestellt` heißt vor Inkrafttreten als Genossenschaftsjagdgebiet
    festgestellt; `flaeche` ist die anrechenbare Fläche (ohne angegliederte und ruhende Flächen). `none` vor dem 20. August 2024. -/
def genossenschaftsjagdgebiet (am : Datum) (zusammenhaengend altFestgestellt : Bool) (flaeche : Nat) : Option Bool :=
  if Datum.lt am giltAb then none
  else some ((zusammenhaengend && decide (ha 500 ≤ flaeche)) || (altFestgestellt && decide (ha 300 ≤ flaeche)))

/-- § 9 Abs 3: ein Flächenstreifen mit größter Breite und Länge in Metern. -/
structure Streifen where
  groessteBreite : Nat
  laenge : Nat
  deriving DecidableEq, Repr

/-- § 9 Abs 3 Halbsatz 2: Unter 200 m breit und länger als 400 m: stellt keinen Zusammenhang her und wird nicht mitgerechnet. -/
def streifenAusgeschlossen (s : Streifen) : Bool := decide (s.groessteBreite < 200) && decide (400 < s.laenge)

/-- § 9 Abs 3 Halbsatz 1: unter 200 m breit bildet für sich kein Jagdgebiet. -/
def bildetKeinJagdgebiet (s : Streifen) : Bool := decide (s.groessteBreite < 200)

/-- § 9 Abs 3: die Fläche, die bei der Größe mitgerechnet wird (Quadratmeter): die Grundfläche ohne die ausgeschlossenen Streifen. Die
    Fläche eines Streifens gibt der Aufrufer mit an. -/
def anrechenbareFlaeche (flaeche : Nat) (streifen : List (Streifen × Nat)) : Nat :=
  flaeche - (streifen.filter (fun p => streifenAusgeschlossen p.1)).foldr (fun p s => p.2 + s) 0

/-- § 8 Abs 2: Anzugliedern ist auf Antrag, wenn die Fläche wenigstens zu drei Vierteln ihres Umfangs umschlossen ist, die Jagdausübung es
    erfordert (Wertung) und die Mindestgröße nicht verloren geht. Umfang in Metern. -/
def angliederung (antrag : Bool) (umschlossen umfang : Nat) (erfordert : Wertung) (mindestgroesseBleibt : Bool) : Wertung :=
  und (ofBool (antrag && decide (0 < umfang) && decide (umschlossen ≤ umfang) && decide (3 * umfang ≤ 4 * umschlossen) &&
    mindestgroesseBleibt)) erfordert

/-! ## Sätze -/

/-- Ein neu erworbenes Gebiet ohne Altrecht und ohne Standortfragen, mit Antrag am Tag `antrag`. -/
def neuErworben (flaeche : Nat) (w : Wertung) (antrag : Datum) : Grundflaeche :=
  ⟨flaeche, false, false, false, w, ja, ja, ja, antrag, false, false⟩

/-- § 5 Abs 4 und 5: ohne Altrecht ja ab 300 ha; mit fristgerechtem Antrag zwischen 115 und 300 ha nach den vier Voraussetzungen. -/
theorem eigenjagd_grenzen :
    eigenjagdgebiet ⟨2026, 12, 25⟩ (neuErworben (ha 300) nein ⟨2026, 1, 1⟩) = some ja ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ (neuErworben (ha 300 - 1) nein ⟨2017, 1, 1⟩) = some nein ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ (neuErworben (ha 200) offen ⟨2017, 1, 1⟩) = some offen ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ (neuErworben (ha 115) ja ⟨2017, 12, 31⟩) = some ja ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ (neuErworben (ha 115 - 1) ja ⟨2017, 1, 1⟩) = some nein ∧
    eigenjagdgebiet ⟨2024, 8, 19⟩ (neuErworben (ha 300) ja ⟨2017, 1, 1⟩) = none ∧
    eigenjagdgebiet ⟨2024, 8, 20⟩ (neuErworben (ha 300) ja ⟨2017, 1, 1⟩) = some ja := by decide

/-- § 69 Abs 3: Ab dem 1. Jänner 2018 eingebracht, genügen 115 ha nie, so gut die Voraussetzungen sind; dasselbe Gebiet mit Antrag am
    31. Dezember 2017 ist eines. -/
theorem neuantrag_unter_300_nein :
    eigenjagdgebiet ⟨2026, 12, 25⟩ (neuErworben (ha 300 - 1) ja ⟨2018, 1, 1⟩) = some nein ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ (neuErworben (ha 300 - 1) ja ⟨2017, 12, 31⟩) = some ja := by decide

/-- § 5 Abs 1 bis 3 und 6: Altbestand genügt mit 200 ha, mit Zuerkennung oder positiver Überprüfung schon mit 115 ha, ohne beides
    nicht; kommt Abs 6 oder 7 in Betracht, ist es offen. -/
theorem eigenjagd_altrecht :
    eigenjagdgebiet ⟨2026, 12, 25⟩ ⟨ha 200, true, false, false, nein, ja, ja, ja, ⟨2026, 1, 1⟩, false, false⟩ = some ja ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ ⟨ha 200 - 1, true, false, false, nein, ja, ja, ja, ⟨2026, 1, 1⟩, false, false⟩ = some nein ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ ⟨ha 115, false, true, true, nein, ja, ja, ja, ⟨2026, 1, 1⟩, false, false⟩ = some ja ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ ⟨ha 115, false, true, false, nein, ja, ja, ja, ⟨2026, 1, 1⟩, false, false⟩ = some nein ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ ⟨ha 150, false, true, false, nein, ja, ja, ja, ⟨2026, 1, 1⟩, true, false⟩ = some ja ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ ⟨ha 50, false, false, false, nein, ja, ja, ja, ⟨2026, 1, 1⟩, false, true⟩ = some offen := by decide

/-- § 5 Abs 5 lit a bis d: kumulativ; steht eine nicht fest, offen, steht eine fest entgegen, nein. -/
theorem vier_voraussetzungen_zaehlen :
    eigenjagdgebiet ⟨2026, 12, 25⟩ ⟨ha 150, false, false, false, ja, nein, ja, ja, ⟨2017, 6, 1⟩, false, false⟩ = some nein ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ ⟨ha 150, false, false, false, ja, ja, offen, ja, ⟨2017, 6, 1⟩, false, false⟩ = some offen ∧
    eigenjagdgebiet ⟨2026, 12, 25⟩ ⟨ha 150, false, false, false, ja, ja, ja, nein, ⟨2017, 6, 1⟩, false, false⟩ = some nein := by decide

/-- § 6 Abs 1 und 3: 500 ha neu, 300 ha bei Altbestand. -/
theorem genossenschaft_grenzen :
    genossenschaftsjagdgebiet ⟨2026, 12, 25⟩ true false (ha 500) = some true ∧
    genossenschaftsjagdgebiet ⟨2026, 12, 25⟩ true false (ha 500 - 1) = some false ∧
    genossenschaftsjagdgebiet ⟨2026, 12, 25⟩ false true (ha 300) = some true ∧
    genossenschaftsjagdgebiet ⟨2026, 12, 25⟩ false true (ha 300 - 1) = some false ∧
    genossenschaftsjagdgebiet ⟨2026, 12, 25⟩ false false (ha 900) = some false := by decide

/-- § 9 Abs 3: 199 m breit und 401 m lang wird nicht mitgerechnet; 400 m Länge oder 200 m Breite schon. -/
theorem schmal_zaehlt_nicht :
    anrechenbareFlaeche (ha 300) [(⟨199, 401⟩, 1)] = ha 300 - 1 ∧ anrechenbareFlaeche (ha 300) [(⟨199, 400⟩, 1)] = ha 300 ∧
    anrechenbareFlaeche (ha 300) [(⟨200, 9000⟩, 1)] = ha 300 ∧ bildetKeinJagdgebiet ⟨199, 100⟩ = true ∧
    bildetKeinJagdgebiet ⟨200, 100⟩ = false := by decide

/-- § 8 Abs 2: genau drei Viertel genügen, weniger nicht; ohne Antrag oder mit Verlust der Mindestgröße nie. -/
theorem angliederung_grenze :
    angliederung true 750 1000 ja true = ja ∧ angliederung true 749 1000 ja true = nein ∧
    angliederung false 1000 1000 ja true = nein ∧ angliederung true 1000 1000 ja false = nein ∧
    angliederung true 750 1000 offen true = offen := by decide

end AustrianLawLean.TirJagdG.Jagdgebiet
