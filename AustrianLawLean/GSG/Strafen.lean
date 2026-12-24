import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gewebesicherheit: Strafrahmen, Eskalation und Entziehung (§§ 28 Abs 1 Z 3 und 4, 35 Abs 1 bis 3 GSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Gewebesicherheitsgesetz (GSG), Gesetzesnummer `20005698`:
§ 28 (`NOR40096695`), § 35 (`NOR40188216`), StF BGBl. I Nr. 49/2008.

Die Titelliste nennt für § 28 das Datum 20. März 2008 und für § 35 das Datum
29. April 2017. Frühere Fassungen dieser Paragraphen sind nicht gelesen; `entziehungZurZeit` und `abs1ZurZeit`/`abs2ZurZeit`
geben vor diesen Daten `none`.

Zitate (RIS, geltende Fassung):
* **§ 35 Abs 1 GSG (Schluss):** „… begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
  strafbaren Handlung erfüllt, eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 7.270 Euro zu bestrafen.“
* **§ 35 Abs 2 GSG (Schluss):** „… ist mit Geldstrafe bis zu 36.340 Euro zu bestrafen. Gleiches gilt, wenn aus einer Tat gemäß
  Abs. 1 eine schwerwiegende Gefahr für Leben und Gesundheit einer Person entstanden oder der Täter bereits zweimal nach Abs. 1
  bestraft worden ist.“
* **§ 35 Abs 3 GSG (Schluss):** „… ist mit Geldstrafe bis zu 7.270 Euro zu bestrafen.“ (verantwortliche Person, Z 1 bis 4)
* **§ 28 Abs 1 Z 3 GSG:** „… der Inhaber eines Zertifikats bzw. einer Bewilligung wegen Verletzung von Bestimmungen dieses
  Bundesgesetzes gemäß § 35 Abs. 1 innerhalb von fünf Jahren mindestens dreimal bestraft worden ist, …“
* **§ 28 Abs 1 Z 4 GSG:** „… der Inhaber eines Zertifikats bzw. einer Bewilligung wegen Verletzungen von Bestimmungen dieses
  Bundesgesetzes gemäß § 35 Abs. 2 mindestens zweimal bestraft worden ist.“

## Rechtsprechung

Abfrage am 24. Dezember 2026 (`Justiz`, Suchworte ‚Gewebesicherheitsgesetz‘): ein Treffer, OGH 6 Ob 230/23a, dort zum
Geltungsbereich (siehe `GSG/Spende.lean`), nicht zu §§ 28 und 35. `Justiz` nach der Norm ‚GSG‘: keine Treffer. `Vwgh`: keine Treffer. `Vfgh`: zwei Treffer (G 8/2017,
G 49/2016), die das Gesetz nur im Wortlaut des § 57b Arzneimittelgesetz nennen. Zu den Strafen gibt es
damit keine Rechtsprechung im Abruf; die Anwendungen unten sind Anwendung des Wortlauts.

Zu getilgten Verwaltungsstrafen bei einer Entziehung (für diese Frage abgefragt am 24. Dezember 2026, `Vwgh`: Norm ‚VStG § 55‘
mit Suchwort ‚Entziehung‘, 4 Treffer; Suchworte ‚getilgte Verwaltungsstrafen Entziehung Gewerbeberechtigung‘, 9 Treffer; nicht
alle Treffer gelesen):

* VwGH 30. Juni 1999, 97/03/0374 (ECLI:AT:VWGH:1999:1997030374.X00), Taxikonzession, und VwGH 9. April 2013, 2012/04/0151
  (ECLI:AT:VWGH:2013:2012040151.X00), § 87 Abs 1 Z 3 GewO 1994: Bei der Prüfung der Zuverlässigkeit dürfen auch getilgte
  Strafen berücksichtigt werden. Nach der Entscheidung von 2013 ergibt sich die fehlende Zuverlässigkeit dann aber nicht
  zwingend aus den Bestrafungen.
* VwGH 21. Februar 2022, Ra 2022/03/0038 (ECLI:AT:VWGH:2022:RA2022030038.L00), Güterbeförderung: nennt die zwingende
  Rechtsvermutung der Unzuverlässigkeit bei nicht getilgten schweren Verstößen; über getilgte Strafen wurde dort nicht entschieden.

Alle drei betreffen eine Prüfung der Zuverlässigkeit, nicht § 28 Abs 1 Z 4 GSG, der eine Zahl von Bestrafungen nennt. Ob eine
getilgte Strafe dort mitzählt, ist in den gelesenen Texten nicht entschieden. Das Modell bleibt bei `offen`.

Lesart des Schlusssatzes von § 35 Abs 2: Der Satz steht am Ende des Abs 2, nennt aber eine Tat „gemäß Abs. 1“. Das Modell liest
ihn wie in `BSG/Strafen.lean`: Eine Tat nach Abs 1 bekommt den höheren Rahmen bei schwerwiegender Gefahr oder bei zweiter
Vorstrafe nach Abs 1.

## Befunde

* Die Entziehung nach § 28 Abs 1 Z 3 verlangt drei Strafen nach § 35 Abs 1 innerhalb von fünf Jahren, Z 4 nur zwei nach
  § 35 Abs 2 ohne Zeitgrenze im Wortlaut. Liegen beide schweren Strafen in den letzten fünf Jahren, ist Z 4 erfüllt. Reicht es
  nur mit einer älteren Strafe, die getilgt sein kann, bleibt das Ergebnis `offen` (`z4_alte_strafe_offen`).
* „innerhalb von fünf Jahren“ lässt sich als Rückschau vom Entziehungsdatum oder als Abstand zwischen den Strafen lesen.
  Wo nur die zweite Lesart zur Entziehung führt, bleibt das Ergebnis `offen` (`z3_lesarten_offen`).
* Eine Tat nach Abs 1 bekommt den höheren Rahmen bei schwerwiegender Gefahr oder bei zweiter Vorstrafe nach Abs 1
  (`gefahr_erhoeht`, `zweite_vorstrafe_erhoeht`); eine erste Vorstrafe reicht nicht (`erste_vorstrafe_nicht_erhoeht`).

## Geltungsbeginn

Gelesen: § 37 (Übergang: Meldung oder Antrag binnen sechs Monaten nach Inkrafttreten) und § 37a Abs 1 (die Änderungen von § 35
durch BGBl. I Nr. 105/2016 treten am 29. April 2017 in Kraft). Die Titelliste nennt den 29. April 2017 für § 35 und den
20. März 2008 für § 28. Die Funktionen `abs1ZurZeit`, `abs2ZurZeit` und `entziehungZurZeit` geben vor diesen Daten `none`.

## Nicht modelliert

* § 35 Abs 3 (verantwortliche Person) und Abs 3a (mit der Verteilung Beauftragte): je bis 7 270 Euro, nicht als Funktion;
  Abs 4 (Versuch).
* Die Subsidiarität (‚sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren
  Handlung erfüllt‘): Der Rahmen gilt nur für die Verwaltungsübertretung.

* § 35 Abs 1 Z 1 bis 16 und Abs 2 Z 1 bis 16 (einzelne Pflichten): nur der Strafrahmen ist erfasst.
* § 28 Abs 1 Z 1 und 2 (Wegfall von Voraussetzungen, Mängelbeseitigung) und § 28 Abs 2 (Untersagung der Tätigkeit einer
  verantwortlichen Person ab drei Strafen): nicht modelliert.
* Tilgung (§ 55 Abs 1 und 2 VStG, BGBl. I Nr. 57/2018, gelesen am 24. Dezember 2026): Sofern gesetzlich nicht anderes bestimmt
  ist, zieht ein Straferkenntnis keine Straffolgen nach sich und gilt mit Ablauf von fünf Jahren nach Eintritt der Rechtskraft als
  getilgt; getilgte Strafen werden bei der Strafbemessung nicht berücksichtigt. In den gelesenen Fassungen der beiden
  Gesetze steht dazu nichts anderes. Rechtskraft und Tag der Rechtskraft sind keine Eingaben: Die Listen enthalten rechtskräftige
  Strafen, und `vorstrafenAbs1` zählt nur nicht getilgte (Anwendung des Wortlauts). Eine Strafe, die höchstens fünf Jahre vor
  dem Entziehungsdatum verhängt wurde, ist noch nicht getilgt, weil die Rechtskraft nicht vor der Bestrafung liegt. Ob eine
  getilgte Strafe bei der Entziehung noch zählt, sagt § 55 nicht ausdrücklich; wo es darauf ankommen kann, ist das Ergebnis
  `offen`. Frühere Fassungen des § 55 sind nicht gelesen.
* Ob eine nach dem höheren Rahmen bestrafte Tat nach Abs 1 als Strafe „gemäß § 35 Abs. 1“ oder „Abs. 2“ zählt: nicht entschieden;
  die Zuordnung zu den beiden Listen ist Eingabe.
* Allgemeines Verwaltungsstrafrecht (Tatzeit, Milderung, Verjährung, Zusammentreffen): nicht im Abruf.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28, 35 GSG: Strafrahmen und Entziehung von Zertifikat und Bewilligung | `weitere_strafe_hebt_z4_nicht_auf`, `z3_lesarten_offen`

namespace AustrianLawLean.GSG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Verwaltungsstrafe mit Datum und Betrag in Cent. -/
structure Strafe where
  /-- Tag, an dem die Strafe verhängt wurde (die Rechtskraft liegt nicht davor). -/
  datum : Datum
  /-- Verhängte Geldstrafe in Cent. -/
  cent : Nat
  deriving DecidableEq, Repr

/-- Höchststrafe nach § 35 Abs 1 und 3 in Cent (7 270 Euro). -/
def rahmenAbs1 : Nat := 727000

/-- Höchststrafe nach § 35 Abs 2 in Cent (36 340 Euro). -/
def rahmenAbs2 : Nat := 3634000

/-- Der Strafrahmen für eine Tat nach § 35 Abs 1 (Lesart siehe Dateikopf): der Rahmen des Abs 2 bei schwerwiegender Gefahr oder
bei zweiter Vorstrafe nach Abs 1, sonst der des Abs 1. -/
def abs1Eskaliert (gefahr : Bool) (vorstrafenAbs1 : Nat) : Nat :=
  if gefahr || 2 ≤ vorstrafenAbs1 then rahmenAbs2 else rahmenAbs1

/-- Der Rahmen für eine Tat nach § 35 Abs 1 samt der Erhöhung im Schlusssatz von Abs 2 (`abs1Eskaliert`) ab dem 29. April 2017
(Titelliste); vorher `none`. `vorstrafenAbs1` zählt nur rechtskräftige, nicht getilgte Strafen (§ 55 VStG). Abs 3 (verantwortliche
Person) ist nicht erfasst. -/
def abs1ZurZeit (stichtag : Datum) (gefahr : Bool) (vorstrafenAbs1 : Nat) : Option Nat :=
  if Datum.le { jahr := 2017, monat := 4, tag := 29 } stichtag then some (abs1Eskaliert gefahr vorstrafenAbs1) else none

/-- Der Rahmen nach § 35 Abs 2 ab dem 29. April 2017 (Titelliste); vorher `none`. -/
def abs2ZurZeit (stichtag : Datum) : Option Nat :=
  if Datum.le { jahr := 2017, monat := 4, tag := 29 } stichtag then some rahmenAbs2 else none

/-- Lesart A (Rückschau): eine Strafe zählt, wenn sie in den fünf Jahren vor dem Entziehungsdatum verhängt wurde.
Annahme (Zählweise): der Jahrestag zählt mit. -/
def imFenster (entziehung : Datum) (s : Strafe) : Bool :=
  Datum.le s.datum entziehung && Datum.le entziehung (s.datum.plusJahre 5)

/-- Lesart B (Abstand): die Strafen, die ab `erste` innerhalb von fünf Jahren verhängt wurden, höchstens bis zum Entziehungsdatum, das beliebig spät liegen kann. -/
def abErster (entziehung : Datum) (erste : Strafe) (strafen : List Strafe) : List Strafe :=
  strafen.filter fun s =>
    Datum.le s.datum entziehung && Datum.le erste.datum s.datum && Datum.le s.datum (erste.datum.plusJahre 5)

/-- § 28 Abs 1 Z 3: mindestens dreimal nach § 35 Abs 1 innerhalb von fünf Jahren. `ja`, wenn schon die Rückschau (A) es
ergibt; `offen`, wenn nur der Abstand zwischen den Strafen (B) es ergibt; sonst `nein`. Annahme: die Liste enthält nur
rechtskräftige Strafen. -/
def entziehungZ3 (entziehung : Datum) (abs1 : List Strafe) : Wertung :=
  if 3 ≤ (abs1.filter (imFenster entziehung)).length then .ja
  else if abs1.any (fun erste => 3 ≤ (abErster entziehung erste abs1).length) then .offen
  else .nein

/-- § 28 Abs 1 Z 4: mindestens zweimal nach § 35 Abs 2. Der Wortlaut nennt keine Zeitgrenze. `ja`, wenn zwei Strafen in den
letzten fünf Jahren verhängt wurden (noch nicht getilgt); `offen`, wenn es nur mit älteren Strafen bis zum Entziehungsdatum
reicht, die getilgt sein können (§ 55 VStG, siehe Dateikopf); sonst `nein`. Annahme: die Liste enthält nur rechtskräftige
Strafen. -/
def entziehungZ4 (entziehung : Datum) (abs2 : List Strafe) : Wertung :=
  if 2 ≤ (abs2.filter (imFenster entziehung)).length then .ja
  else if 2 ≤ (abs2.filter fun s => Datum.le s.datum entziehung).length then .offen
  else .nein

/-- Die Entziehung nach § 28 Abs 1 (Z 3 oder Z 4) ab dem 20. März 2008 (Titelliste); vorher `none`. -/
def entziehungZurZeit (entziehung : Datum) (abs1 abs2 : List Strafe) : Option Wertung :=
  if Datum.le { jahr := 2008, monat := 3, tag := 20 } entziehung then
    some (Wertung.oder (entziehungZ4 entziehung abs2) (entziehungZ3 entziehung abs1))
  else none

/-! ## Sätze -/

/-- Ausgewiesen: Ohne schwerwiegende Gefahr und mit höchstens einer Vorstrafe nach Abs 1 bleibt es beim Rahmen des Abs 1. -/
theorem erste_vorstrafe_nicht_erhoeht (n : Nat) (h : n < 2) : abs1Eskaliert false n = rahmenAbs1 := by
  have : ¬ 2 ≤ n := by omega
  simp [abs1Eskaliert, this]

/-- Ausgewiesen: Ab zwei Vorstrafen nach Abs 1 gilt der höhere Rahmen. -/
theorem zweite_vorstrafe_erhoeht (gefahr : Bool) (n : Nat) (h : 2 ≤ n) : abs1Eskaliert gefahr n = rahmenAbs2 := by
  simp [abs1Eskaliert, h]

/-- Ausgewiesen: Eine schwerwiegende Gefahr genügt bei jeder Zahl von Vorstrafen. -/
theorem gefahr_erhoeht (n : Nat) : abs1Eskaliert true n = rahmenAbs2 := by
  simp [abs1Eskaliert]

example : abs1Eskaliert false 1 = 727000 ∧ abs1Eskaliert false 2 = 3634000 := by
  decide

/-- Drei Strafen nach Abs 1 im Fenster genügen für Z 3; zwei genügen nicht (Grenze). -/
theorem z3_drei_im_fenster :
    entziehungZ3 { jahr := 2012, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩,
          ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] = .ja ∧
    entziehungZ3 { jahr := 2012, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] = .nein := by
  decide

/-- Drei Strafen über mehr als fünf Jahre verteilt genügen hier in keiner der beiden Lesarten. -/
theorem z3_fenster_grenze :
    entziehungZ3 { jahr := 2017, monat := 6, tag := 1 } [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2015, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2016, monat := 1, tag := 1 }, 100⟩ ] = .nein := by
  decide

/-- Die beiden Lesarten gehen auseinander: drei Strafen 2009 bis 2011, Entziehung 2018. Die Rückschau zählt keine, der
Abstand ist kleiner als fünf Jahre. Das Ergebnis ist `offen`. -/
theorem z3_lesarten_offen :
    entziehungZ3 { jahr := 2018, monat := 6, tag := 1 } [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] = .offen := by
  decide

/-- Der Abstand zwischen den Strafen endet am fünften Jahrestag. -/
theorem abstand_grenze :
    entziehungZ3 { jahr := 2018, monat := 6, tag := 1 } [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2014, monat := 1, tag := 1 }, 100⟩ ] = .offen ∧
    entziehungZ3 { jahr := 2018, monat := 6, tag := 1 } [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2014, monat := 1, tag := 2 }, 100⟩ ] = .nein := by
  decide

/-- Fenster, Außenrand: eine Strafe am 1. Juni 2007 zählt bei der Entziehung am 1. Juni 2012 (Jahrestag), am 2. Juni 2012 nicht mehr. -/
theorem fenster_grenze :
    imFenster { jahr := 2012, monat := 6, tag := 1 } ⟨{ jahr := 2007, monat := 6, tag := 1 }, 0⟩ = true ∧
    imFenster { jahr := 2012, monat := 6, tag := 2 } ⟨{ jahr := 2007, monat := 6, tag := 1 }, 0⟩ = false := by
  decide

/-- § 28 nennt für Z 4 keine Frist, aber eine alte Strafe kann getilgt sein: bei zwei Strafen 2009 und 2019 und Entziehung 2020
bleibt das Ergebnis `offen`; 2018 und 2019 führen zu `ja`. -/
theorem z4_alte_strafe_offen :
    entziehungZ4 { jahr := 2020, monat := 1, tag := 1 } [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2019, monat := 1, tag := 1 }, 100⟩ ] = .offen ∧
    entziehungZ4 { jahr := 2020, monat := 1, tag := 1 } [ ⟨{ jahr := 2018, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2019, monat := 1, tag := 1 }, 100⟩ ] = .ja := by
  decide

/-- Grenze des Fensters bei Z 4: eine Strafe vom 1. Jänner 2015 zählt am 1. Jänner 2020 sicher, am 2. Jänner 2020 ist das
Ergebnis `offen`. -/
theorem z4_fenster_grenze :
    entziehungZ4 { jahr := 2020, monat := 1, tag := 1 } [ ⟨{ jahr := 2015, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2019, monat := 1, tag := 1 }, 100⟩ ] = .ja ∧
    entziehungZ4 { jahr := 2020, monat := 1, tag := 2 } [ ⟨{ jahr := 2015, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2019, monat := 1, tag := 1 }, 100⟩ ] = .offen := by
  decide

/-- Z 4: eine Strafe allein genügt nicht, und eine nach dem Entziehungsdatum verhängte zählt nicht. -/
theorem z4_eine_strafe :
    entziehungZ4 { jahr := 2020, monat := 1, tag := 1 } [ ⟨{ jahr := 2019, monat := 1, tag := 1 }, 100⟩ ] = .nein ∧
    entziehungZ4 { jahr := 2020, monat := 1, tag := 1 } [ ⟨{ jahr := 2019, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2021, monat := 1, tag := 1 }, 100⟩ ] = .nein := by
  decide

/-- Innenrand: Eine Strafe vom Tag der Entziehung selbst zählt mit, auch neben einer älteren Strafe (`offen`) und beim Abstand
zwischen den Strafen. -/
theorem strafe_am_entziehungstag :
    entziehungZ4 { jahr := 2020, monat := 1, tag := 1 }
        [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2020, monat := 1, tag := 1 }, 100⟩ ] = .offen ∧
    (abErster { jahr := 2020, monat := 1, tag := 1 } ⟨{ jahr := 2018, monat := 1, tag := 1 }, 100⟩
        [ ⟨{ jahr := 2020, monat := 1, tag := 1 }, 100⟩ ]).length = 1 := by
  decide

/-- Eine weitere Strafe in der Liste hebt ein `ja` nach Z 4 nie auf. -/
theorem weitere_strafe_hebt_z4_nicht_auf (e : Datum) (s : Strafe) (l : List Strafe) (h : entziehungZ4 e l = .ja) :
    entziehungZ4 e (s :: l) = .ja := by
  have h2 : 2 ≤ (l.filter (imFenster e)).length := by
    unfold entziehungZ4 at h
    by_cases hb : 2 ≤ (l.filter (imFenster e)).length
    · exact hb
    · simp only [hb, ite_false] at h
      split at h <;> cases h
  have h3 : 2 ≤ ((s :: l).filter (imFenster e)).length := by
    rw [List.filter_cons]; split
    · simp only [List.length_cons]; omega
    · exact h2
  simp [entziehungZ4, h3]

/-- Ab 2008: Z 3 allein führt zu `ja`, ohne Strafen ist das Ergebnis `nein`. Zwei Strafen nach Abs 1 genügen nicht: Sie zählen nur
für Z 3, nicht für Z 4. -/
theorem entzug_ausgaenge :
    entziehungZurZeit { jahr := 2012, monat := 6, tag := 1 } [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] [] = some .ja ∧
    entziehungZurZeit { jahr := 2018, monat := 6, tag := 1 } [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] [] = some .offen ∧
    entziehungZurZeit { jahr := 2012, monat := 6, tag := 1 } [] [] = some .nein ∧
    entziehungZurZeit { jahr := 2012, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] [] = some .nein := by
  decide

/-- Zeitgrenze des Strafrahmens: am 28. April 2017 nicht festgestellt, am 29. April 2017 der Rahmen von 7 270 Euro, bei zwei
Vorstrafen der von 36 340 Euro. -/
theorem abs1_zeitgrenze :
    abs1ZurZeit { jahr := 2017, monat := 4, tag := 28 } false 0 = none ∧
    abs1ZurZeit { jahr := 2017, monat := 4, tag := 29 } false 0 = some 727000 ∧
    abs1ZurZeit { jahr := 2017, monat := 4, tag := 29 } false 2 = some 3634000 := by
  decide

/-- Zeitgrenze des Rahmens nach Abs 2: am 28. April 2017 nicht festgestellt, am 29. April 2017 der Rahmen von 36 340 Euro. -/
theorem abs2_zeitgrenze :
    abs2ZurZeit { jahr := 2017, monat := 4, tag := 28 } = none ∧
    abs2ZurZeit { jahr := 2017, monat := 4, tag := 29 } = some 3634000 := by
  decide

/-- Zeitgrenze der Entziehung: am 19. März 2008 nicht festgestellt, am 20. März 2008 mit Z 4 festgestellt. -/
theorem entzug_zeitgrenze :
    entziehungZurZeit { jahr := 2008, monat := 3, tag := 19 } [] [] = none ∧
    entziehungZurZeit { jahr := 2008, monat := 3, tag := 20 } []
        [ ⟨{ jahr := 2008, monat := 3, tag := 20 }, 100⟩, ⟨{ jahr := 2008, monat := 3, tag := 20 }, 100⟩ ] = some .ja := by
  decide

/-- Nicht-Leerheit: beide Rahmen werden ausgegeben, je nach Eingabe. -/
example : abs1Eskaliert true 0 = rahmenAbs2 ∧ abs1Eskaliert false 0 = rahmenAbs1 := by
  decide

end AustrianLawLean.GSG.Strafen
