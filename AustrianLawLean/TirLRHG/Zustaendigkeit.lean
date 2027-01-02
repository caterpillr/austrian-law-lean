import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Landesrechnungshofgesetz: Prüfungszuständigkeit und Sonderprüfungen (§§ 1, 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer `20000274` (LGBl. Nr. 18/2003, zuletzt geändert durch LGBl. Nr. 25/2023), Stand 2. Jänner 2027.
Dokumentnummern: § 1 `LTI40049091` (ab 25. März 2023). Vorfassung `LTI40035097` (24. Mai 2013 bis 24. März 2023): in lit c bis e gleich,
geändert sind nur die Verweise auf die Landesordnung und das Landesverfassungsgesetz. § 3 `LTI40035099` (ab 24. Mai 2013, unverändert).

## Geltungsbeginn

Gelesen: § 12 Abs 1 (Inkrafttreten 1. März 2003, Außerkrafttreten des Landes-Kontrollamt-Gesetzes) und Abs 2 (Bedienstete des Landes-Kontrollamts).
Die Fassung von § 1 und § 3 gilt in dieser Form ab 24. Mai 2013. Vor diesem Tag ist die erste Fassung (2003) nicht gelesen: `mitFassung` sagt dort `offen`.
Übergangsvorschriften zu § 1 und § 3 enthält der Text nicht.

Lesarten (im Wortlaut nicht entschieden):
* Die Einwohnerzahl (§ 1 Abs 1 lit c bis e) ist Eingabe. Der Text nennt keinen Stichtag dafür.
* „mit mindestens 50 v. H. des Stamm-, Grund- oder Eigenkapitals beteiligt“ (§ 1 Abs 1 lit e): „mindestens“ ist inklusiv, genau die Hälfte genügt.
  Die Rechnung ist Kreuzmultiplikation (100 · Anteil ≥ 50 · Gesamt), ohne Bruch.
* „allein oder gemeinsam mit anderen Rechtsträgern, die der Prüfungszuständigkeit … unterliegen“ (lit e): die Anteile der prüfbaren Beteiligten werden addiert.
* „in einem Jahr“ (§ 3 Abs 3 lit d): Kalenderjahr.
* „wenigstens ein Viertel der Abgeordneten …, sofern diese Abgeordneten Wählergruppen angehören, die nicht in der Landesregierung vertreten sind“ (§ 3 Abs 3 lit d):
  Lesart: das Viertel besteht aus Abgeordneten solcher Gruppen. Nach anderem Satzbau wäre ein Viertel aller Abgeordneten nötig, und alle müssten aus solchen Gruppen stammen; das ist strenger.

## Nicht modelliert

Die Tags sind Zuordnungen für die Prüfung der Stellen; jede Zeile nennt den Grund.

@nicht-modelliert p1/abs1/lita: Prüfung der Gebarung des Landes; Grundzuständigkeit ohne Rechenregel.
@nicht-modelliert p1/abs1/litb: Stiftungen, Fonds und Anstalten des Landes; die Zugehörigkeit ist Tatsache (Eingabe), keine Rechenregel.
@nicht-modelliert p1/abs1/litd: Stiftungen, Fonds und Anstalten von Kleingemeinden; die Schwelle ist die von lit c (`gemeindeKlein`), die Zuordnung ist Eingabe.
@nicht-modelliert p1/abs1/litf: Ausfallshaftung und treuhändige Verwaltung; Tatsachen, keine Rechenregel.
@nicht-modelliert p1/abs1/litg: Unternehmen, die sich unterwerfen; „im öffentlichen Interesse“ und „verhältnismäßig“ sind Wertungen.
@nicht-modelliert p1/abs1/lith: Förderungen; dieselben Wertungen wie lit g.
@nicht-modelliert p1/abs1/liti: finanzielle Auswirkungen von Anträgen; keine Frist und keine Rechenregel im Text.
@nicht-modelliert p1/abs1/litj: Beweisaufnahmen für einen Untersuchungsausschuss; Auftrag, keine Rechenregel.
@nicht-modelliert p1/abs1/litk: Mitwirkung an der unionsrechtlichen Finanzkontrolle; bestimmt das Unionsrecht (§ 4), nicht dieses Gesetz.
@nicht-modelliert p1/abs2: Führung des Landeswappens; keine Rechtsfolge im Modell.
@nicht-modelliert p3/abs1: Einordnung in Initiativ- und Sonderprüfungen; ohne Rechenregel (der Vorrang steht in Abs 6).
@nicht-modelliert p3/abs4/satz2: Rücknahme eines Prüfungsauftrags nur durch den Auftraggeber; kein Ergebnis im Modell.
@nicht-modelliert p3/abs5: Einlauf bei der Landtagsdirektion mit Datum und Uhrzeit; der Zeitpunkt ist Eingabe, keine Frist.
@nicht-modelliert p3/abs6: Vorrang der Prüfungen vor anderen Aufgaben und Auftrag für lit i; Rangregel ohne Rechenergebnis.

Nicht modelliert im Text (ohne Tag, da die Paragraphen nicht beansprucht sind): § 2 (Ziele der Prüfung); § 1 lit e für Unternehmen weiterer Stufen
(nur die erste Stufe ist gerechnet); § 4 bis § 6a; § 8 bis § 12.
-/

namespace AustrianLawLean.TirLRHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der gelesenen Fassung von § 1 und § 3 (LGBl. Nr. 20/2013: 24. Mai 2013). -/
def fassungAb : Datum := ⟨2013, 5, 24⟩

/-- Ein Ergebnis, das nur für die gelesene Fassung gilt: `offen` vor deren Beginn. -/
def mitFassung (d : Datum) (b : Bool) : Wertung :=
  if Datum.le fassungAb d then Wertung.ofBool b else .offen

/-- § 1 Abs 1 lit c bis e: „Gemeinden mit weniger als 10.000 Einwohnern“ (strikt kleiner).
@key p1/abs1/litc -/
def gemeindeKlein (einwohner : Nat) : Bool := decide (einwohner < 10000)

/-- Beteiligter an einem Unternehmen (§ 1 Abs 1 lit e): das Land Tirol ist immer prüfbar, eine Gemeinde nur unter 10.000 Einwohnern,
sonstige Rechtsträger nach ihrem Flag. -/
inductive Beteiligter where
  | land
  | gemeinde (einwohner : Nat)
  | andererRechtstraeger (pruefbar : Bool)

/-- Ob ein Beteiligter der Prüfungszuständigkeit unterliegt. -/
def Beteiligter.pruefbar : Beteiligter → Bool
  | .land => true
  | .gemeinde einwohner => gemeindeKlein einwohner
  | .andererRechtstraeger p => p

/-- Summe der Anteile (in gleicher Einheit) der prüfbaren Beteiligten. -/
def anteilPruefbar (beteiligte : List (Beteiligter × Nat)) : Nat :=
  (beteiligte.filter (fun p => p.1.pruefbar)).foldl (fun s p => s + p.2) 0

/-- § 1 Abs 1 lit e: Unternehmen, an dem prüfbare Beteiligte mit mindestens 50 v. H. des Kapitals beteiligt sind (nur die erste Stufe).
Kreuzmultiplikation: `gesamt ≤ 2 · Anteil`, mit `gesamt > 0`. Ein Kapital von 0 erfüllt es nicht.
@key p1/abs1/lite -/
def unternehmenPruefbar (beteiligte : List (Beteiligter × Nat)) (gesamtkapital : Nat) : Bool :=
  decide (0 < gesamtkapital) && decide (gesamtkapital ≤ 2 * anteilPruefbar beteiligte)

/-- § 1 Abs 1 lit c bis e für eine Gemeinde, mit der Fassung. -/
def gemeindePruefbarAm (d : Datum) (einwohner : Nat) : Wertung :=
  mitFassung d (gemeindeKlein einwohner)

/-- § 1 Abs 1 lit e, mit der Fassung. -/
def unternehmenPruefbarAm (d : Datum) (beteiligte : List (Beteiligter × Nat)) (gesamtkapital : Nat) : Wertung :=
  mitFassung d (unternehmenPruefbar beteiligte gesamtkapital)

/-- Wer eine Sonderprüfung aus dem Bereich des Landes verlangen kann (§ 3 Abs 3 lit a bis e). -/
inductive Verlangen where
  /-- lit a: der Landtag beschließt. -/
  | landtag
  /-- lit b: der Finanzkontrollausschuss beschließt. -/
  | finanzkontrollausschuss
  /-- lit c: wenigstens ein Drittel der Abgeordneten (Anzahl `abgeordnete`). -/
  | drittel (abgeordnete : Nat)
  /-- lit d: wenigstens ein Viertel der Abgeordneten aus nicht in der Landesregierung vertretenen Wählergruppen.
  `schonVerlangtImJahr` zählt die früheren Verlangen nach lit d im selben Kalenderjahr. -/
  | viertel (abgeordnete : Nat) (schonVerlangtImJahr : Nat)
  /-- lit e: die Landesregierung verlangt es, und der Finanzkontrollausschuss stimmt zu. -/
  | landesregierung (fkaStimmtZu : Bool)

/-- § 3 Abs 3 (ohne die Form): ob das Verlangen wirksam ist, bei einer Landtagsgröße `gesamt`.
Lit d höchstens zweimal im Jahr: zulässig, wenn `schonVerlangtImJahr < 2`. Die Landtagsgröße ist Eingabe.
@key p3/abs3 -/
def verlangenWirksam (gesamt : Nat) : Verlangen → Bool
  | .landtag => true
  | .finanzkontrollausschuss => true
  | .drittel n => decide (gesamt ≤ 3 * n)
  | .viertel n schonVerlangt => decide (gesamt ≤ 4 * n) && decide (schonVerlangt < 2)
  | .landesregierung zustimmung => zustimmung

/-- § 3 Abs 4 Satz 1: ein Prüfungsauftrag muss schriftlich erfolgen (Formzwang, also notwendig), dazu `verlangenWirksam`.
@key p3/abs4/satz1 -/
def sonderpruefungAuftrag (gesamt : Nat) (schriftlich : Bool) (v : Verlangen) : Bool :=
  schriftlich && verlangenWirksam gesamt v

/-- Ein Ergebnis mit der Fassung (§ 3 Abs 3 und 4). -/
def sonderpruefungAm (d : Datum) (gesamt : Nat) (schriftlich : Bool) (v : Verlangen) : Wertung :=
  mitFassung d (sonderpruefungAuftrag gesamt schriftlich v)

/-- § 3 Abs 2: Übersicht der geplanten Initiativprüfungen für das nächste Kalenderjahr bis zum 15. November. Ein Eingang bis dahin ist `ja`;
danach `offen`, weil die Verschiebung des Fristendes nicht entschieden ist.
@key p3/abs2 -/
def uebersichtRechtzeitig (jahr : Nat) (eingang : Datum) : Wertung :=
  if Datum.le fassungAb ⟨jahr, 1, 1⟩ then (if Datum.le eingang ⟨jahr, 11, 15⟩ then .ja else .offen) else .offen

/-! ## Beispiele und Grenzen

Die Zahl 36 ist nur ein Rechenbeispiel, keine Angabe über die Größe des Tiroler Landtages. -/

theorem tirLRH_gemeinde_grenze : gemeindeKlein 9999 = true ∧ gemeindeKlein 10000 = false := by
  decide

theorem tirLRH_halbe_beteiligung :
    unternehmenPruefbar [(.land, 50)] 100 = true ∧ unternehmenPruefbar [(.land, 49)] 100 = false := by
  decide

theorem tirLRH_gemeinde_nur_unter_10000 :
    unternehmenPruefbar [(.gemeinde 12000, 60)] 100 = false ∧
    unternehmenPruefbar [(.gemeinde 9000, 60)] 100 = true := by
  decide

theorem tirLRH_anteile_addieren :
    unternehmenPruefbar [(.land, 30), (.andererRechtstraeger true, 20)] 100 = true ∧
    unternehmenPruefbar [(.land, 30), (.andererRechtstraeger false, 20)] 100 = false := by
  decide

theorem tirLRH_gemeinde_pruefbar_mit_fassung :
    gemeindePruefbarAm ⟨2013, 5, 23⟩ 5000 = .offen ∧
    gemeindePruefbarAm ⟨2013, 5, 24⟩ 5000 = .ja ∧
    gemeindePruefbarAm ⟨2013, 5, 24⟩ 12000 = .nein := by
  decide

theorem tirLRH_unternehmen_vor_fassung :
    unternehmenPruefbarAm ⟨2013, 5, 23⟩ [(.land, 50)] 100 = .offen := by
  decide

theorem tirLRH_drittel_grenze :
    verlangenWirksam 36 (.drittel 12) = true ∧ verlangenWirksam 36 (.drittel 11) = false := by
  decide

theorem tirLRH_viertel_hoechstens_zweimal :
    verlangenWirksam 36 (.viertel 9 0) = true ∧
    verlangenWirksam 36 (.viertel 9 1) = true ∧
    verlangenWirksam 36 (.viertel 9 2) = false := by
  decide

theorem tirLRH_regierung_nur_mit_fka :
    sonderpruefungAuftrag 36 true (.landesregierung false) = false ∧
    sonderpruefungAuftrag 36 true (.landesregierung true) = true := by
  decide

theorem tirLRH_auftrag_schriftlich : sonderpruefungAuftrag 36 false .landtag = false := by
  decide

theorem tirLRH_uebersicht_15_november :
    uebersichtRechtzeitig 2024 ⟨2024, 11, 15⟩ = .ja ∧
    uebersichtRechtzeitig 2024 ⟨2024, 11, 16⟩ = .offen := by
  decide

end AustrianLawLean.TirLRHG
