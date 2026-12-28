import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Strafenfenster
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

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

Suchweg am 24. Dezember 2026: Suchwort ‚Gewebesicherheitsgesetz‘ bei `Justiz`, `Vwgh`, `Vfgh`, `Lvwg` und `Bvwg`, je in den
Rechtssätzen und in den Entscheidungstexten. Zu § 28 ergab sich keine Entscheidung zur Entziehung nach Z 3 oder 4. Zu § 35
liegt vor:

* VwGH 3. November 2017, Ro 2016/11/0002 (ECLI:AT:VWGH:2017:RO2016110002.J00): Eine Gewebebank an einem zweiten Standort ohne
  örtlichen Zusammenhang braucht eine eigene Bewilligung nach § 22 Abs 1 GSG; die Strafe war zu Recht auf § 35 Abs 2 Z 8 GSG
  gestützt, nicht auf die Änderung nach § 22 Abs 2 (Rn 15 bis 18; Fassung BGBl. I Nr. 108/2012). Zu den Rahmen und zur
  Entziehung sagt das Erkenntnis nichts.

Die Treffer beim BVwG (Sperre, Bewilligung, Gebühr) und beim VfGH (G 8/2017, G 49/2016) enthalten nach Stichwortsuche nichts zu
§§ 28 oder 35; sie sind nicht vollständig gelesen. Die Anwendungen unten sind Anwendung des Wortlauts.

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
Vorstrafe nach Abs 1. Die Gefahr ist eine Wertung; § 35 Abs 2 verlangt sie für Leben und Gesundheit (§ 22 Abs 2 BSG 1999
dagegen für Leben oder Gesundheit).

## Befunde

* Die Entziehung nach § 28 Abs 1 Z 3 verlangt drei Strafen nach § 35 Abs 1 innerhalb von fünf Jahren, Z 4 nur zwei nach
  § 35 Abs 2 ohne Zeitgrenze im Wortlaut. Liegen beide schweren Strafen in den letzten fünf Jahren, ist Z 4 erfüllt. Reicht es
  nur mit einer älteren Strafe, die getilgt sein kann, bleibt das Ergebnis `offen` (`z4_alte_strafe_offen`).
* „innerhalb von fünf Jahren“ lässt sich als Rückschau vom Entziehungsdatum oder als Abstand zwischen den Strafen lesen.
  Wo nur die zweite Lesart zur Entziehung führt, bleibt das Ergebnis `offen` (`z3_lesarten_offen`).
* Eine Tat nach Abs 1 bekommt den höheren Rahmen bei schwerwiegender Gefahr oder bei zweiter Vorstrafe nach Abs 1
  (`gsg_gefahr_erhoeht`, `gsg_zweite_vorstrafe_erhoeht`); eine erste Vorstrafe reicht nicht
  (`gsg_erste_vorstrafe_nicht_erhoeht`). Ist die Gefahr offen und gibt es höchstens eine Vorstrafe, bleibt der Rahmen offen
  (`gsg_gefahr_offen`).
* Eine Strafe, die vor dem 20. März 2008 datiert ist, kann nicht nach diesem Gesetz verhängt worden sein;
  `entziehungZurZeit` gibt dann `none` (`gsg_entzug_unmoegliche_strafe`).

## Geltungsbeginn

Gelesen: § 37 (Übergang: Meldung oder Antrag binnen sechs Monaten nach Inkrafttreten) und § 37a Abs 1 (die Änderungen von § 35
durch BGBl. I Nr. 105/2016 treten am 29. April 2017 in Kraft). Die Titelliste nennt den 29. April 2017 für § 35 und den
20. März 2008 für § 28. Die Funktionen `abs1ZurZeit`, `abs2ZurZeit` und `entziehungZurZeit` geben vor diesen Daten `none`.

Abs 3 steht seit 2008 in § 35 (`NOR40096702`), Abs 3a jedenfalls in der Fassung bis 28. April 2017 (`NOR40143497`), beide gelesen
am 28. Dezember 2026. `abs3Rahmen` rechnet erst ab dem 29. April 2017.

## Nicht modelliert

* Die Subsidiarität bei Abs 1 und 2 (‚sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
  strafbaren Handlung erfüllt‘): Dort gilt der Rahmen nur für die Verwaltungsübertretung. Bei Abs 3 und 3a ist sie Eingabe
  (`abs3Rahmen`).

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

-- Modultabelle: §§ 28, 35 GSG: Strafrahmen und Entziehung von Zertifikat und Bewilligung | `gsg_weitere_strafe_hebt_z4_nicht_auf`, `z3_lesarten_offen`

namespace AustrianLawLean.GSG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Strafenfenster (Strafe imFenster abErster)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Höchststrafe nach § 35 Abs 1 und 3 in Cent (7 270 Euro). -/
def rahmenAbs1 : Nat := 727000

/-- Höchststrafe nach § 35 Abs 2 in Cent (36 340 Euro). -/
def rahmenAbs2 : Nat := 3634000

/-- § 35 Abs 3 und 3a mit Abs 4: Höchstbetrag der Geldstrafe in Cent für eine vollendete oder versuchte Tat. `tatbestand` sagt, dass
eine der in Abs 3 (verantwortliche Person
oder wer ihre Tätigkeit ohne Voraussetzungen ausübt) oder Abs 3a (Verteilungsbeauftragte, die § 15 Abs 2 nicht einhalten) genannten
Pflichtverletzungen vorliegt; `gerichtlichStrafbar`, dass die Tat den Tatbestand einer in die Zuständigkeit der
Gerichte fallenden strafbaren Handlung erfüllt (dann keine Verwaltungsübertretung). Außen `none`: Die Tat liegt vor dem
29. April 2017 (§ 37a Abs 1: die Änderungen in § 35; frühere Fassungen nicht modelliert). `some none`: keine Verwaltungsübertretung
nach diesen Absätzen. -/
def abs3Rahmen (stichtag : Datum) (tatbestand gerichtlichStrafbar : Bool) : Option (Option Nat) :=
  if Datum.le { jahr := 2017, monat := 4, tag := 29 } stichtag then
    some (if tatbestand && !gerichtlichStrafbar then some rahmenAbs1 else none)
  else none

/-- Der Strafrahmen einer Tat. `offen` heißt: Er hängt an der Wertung der Gefahr. -/
inductive Rahmen where
  /-- Höchstbetrag in Cent. -/
  | bis (cent : Nat)
  /-- Höchstbetrag noch offen. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Rahmen := Verfeinerbar.flach Rahmen.offen

/-- Der Strafrahmen für eine Tat nach § 35 Abs 1 (Lesart siehe Dateikopf): der Rahmen des Abs 2 bei schwerwiegender Gefahr für
Leben und Gesundheit oder bei zweiter Vorstrafe nach Abs 1, sonst der des Abs 1. -/
def abs1Eskaliert (gefahr : Wertung) (vorstrafenAbs1 : Nat) : Rahmen :=
  if 2 ≤ vorstrafenAbs1 then .bis rahmenAbs2
  else match gefahr with
    | .ja => .bis rahmenAbs2
    | .nein => .bis rahmenAbs1
    | .offen => .offen

/-- Der Rahmen für eine Tat nach § 35 Abs 1 samt der Erhöhung im Schlusssatz von Abs 2 (`abs1Eskaliert`) ab dem 29. April 2017
(Titelliste); vorher `none`. `vorstrafenAbs1` zählt nur rechtskräftige, nicht getilgte Strafen (§ 55 VStG). Abs 3 (verantwortliche
Person) ist nicht erfasst. -/
def abs1ZurZeit (stichtag : Datum) (gefahr : Wertung) (vorstrafenAbs1 : Nat) : Option Rahmen :=
  if Datum.le { jahr := 2017, monat := 4, tag := 29 } stichtag then some (abs1Eskaliert gefahr vorstrafenAbs1) else none

/-- Der Rahmen nach § 35 Abs 2 ab dem 29. April 2017 (Titelliste); vorher `none`. -/
def abs2ZurZeit (stichtag : Datum) : Option Nat :=
  if Datum.le { jahr := 2017, monat := 4, tag := 29 } stichtag then some rahmenAbs2 else none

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

/-- Inkrafttreten des GSG nach dem RIS (20. März 2008). -/
def inKraft : Datum := { jahr := 2008, monat := 3, tag := 20 }

/-- Die Entziehung nach § 28 Abs 1 (Z 3 oder Z 4) ab dem 20. März 2008. Ergebnis `nein` heißt nur: weder nach Z 3 noch nach
Z 4; die Gründe der Z 1 und 2 sind nicht geprüft. `none` vor dem Inkrafttreten, oder wenn eine Strafe vor dem Inkrafttreten
datiert ist, was unmöglich ist. -/
def entziehungZurZeit (entziehung : Datum) (abs1 abs2 : List Strafe) : Option Wertung :=
  if Datum.le inKraft entziehung && (abs1 ++ abs2).all (fun s => Datum.le inKraft s.datum) then
    some (Wertung.oder (entziehungZ4 entziehung abs2) (entziehungZ3 entziehung abs1))
  else none

/-! ## Sätze -/

/-- Ausgewiesen: Ohne schwerwiegende Gefahr und mit höchstens einer Vorstrafe nach Abs 1 bleibt es beim Rahmen des Abs 1. -/
theorem gsg_erste_vorstrafe_nicht_erhoeht (n : Nat) (h : n < 2) : abs1Eskaliert .nein n = .bis rahmenAbs1 := by
  have : ¬ 2 ≤ n := by omega
  simp [abs1Eskaliert, this]

/-- Ausgewiesen: Ab zwei Vorstrafen nach Abs 1 gilt der höhere Rahmen. -/
theorem gsg_zweite_vorstrafe_erhoeht (gefahr : Wertung) (n : Nat) (h : 2 ≤ n) : abs1Eskaliert gefahr n = .bis rahmenAbs2 := by
  simp [abs1Eskaliert, h]

/-- Ausgewiesen: Eine schwerwiegende Gefahr genügt bei jeder Zahl von Vorstrafen. -/
theorem gsg_gefahr_erhoeht (n : Nat) : abs1Eskaliert .ja n = .bis rahmenAbs2 := by
  simp [abs1Eskaliert]

/-- Ist die Gefahr nicht beurteilt und gibt es höchstens eine Vorstrafe, ist der Rahmen offen. -/
theorem gsg_gefahr_offen (n : Nat) (h : n < 2) : abs1Eskaliert .offen n = .offen := by
  have : ¬ 2 ≤ n := by omega
  simp [abs1Eskaliert, this]

/-- Der Rahmen ist in der Wertung der Gefahr monoton. -/
theorem gsg_rahmen_monoton (n : Nat) : Monoton (fun g : Wertung => abs1Eskaliert g n) := by
  intro a a' h
  cases h with
  | inl h =>
    subst h
    by_cases h2 : 2 ≤ n
    · exact Or.inr (by simp [abs1Eskaliert, h2])
    · exact Or.inl (by simp [abs1Eskaliert, h2])
  | inr h => subst h; exact Or.inr rfl

example : abs1Eskaliert .nein 1 = .bis 727000 ∧ abs1Eskaliert .nein 2 = .bis 3634000 := by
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
theorem gsg_abstand_grenze :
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
theorem gsg_strafe_am_entziehungstag :
    entziehungZ4 { jahr := 2020, monat := 1, tag := 1 }
        [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2020, monat := 1, tag := 1 }, 100⟩ ] = .offen ∧
    (abErster { jahr := 2020, monat := 1, tag := 1 } ⟨{ jahr := 2018, monat := 1, tag := 1 }, 100⟩
        [ ⟨{ jahr := 2020, monat := 1, tag := 1 }, 100⟩ ]).length = 1 := by
  decide

/-- Eine weitere Strafe in der Liste hebt ein `ja` nach Z 4 nie auf. -/
theorem gsg_weitere_strafe_hebt_z4_nicht_auf (e : Datum) (s : Strafe) (l : List Strafe) (h : entziehungZ4 e l = .ja) :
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
theorem gsg_entzug_ausgaenge :
    entziehungZurZeit { jahr := 2012, monat := 6, tag := 1 } [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] [] = some .ja ∧
    entziehungZurZeit { jahr := 2018, monat := 6, tag := 1 } [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] [] = some .offen ∧
    entziehungZurZeit { jahr := 2012, monat := 6, tag := 1 } [] [] = some .nein ∧
    entziehungZurZeit { jahr := 2012, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] [] = some .nein := by
  decide

/-- Zeitgrenze des Strafrahmens: am 28. April 2017 nicht festgestellt, am 29. April 2017 der Rahmen von 7 270 Euro, bei zwei
Vorstrafen der von 36 340 Euro. -/
theorem abs1_zeitgrenze :
    abs1ZurZeit { jahr := 2017, monat := 4, tag := 28 } .nein 0 = none ∧
    abs1ZurZeit { jahr := 2017, monat := 4, tag := 29 } .nein 0 = some (.bis 727000) ∧
    abs1ZurZeit { jahr := 2017, monat := 4, tag := 29 } .nein 2 = some (.bis 3634000) := by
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

/-- Eine Strafe vom 19. März 2008 kann nicht nach diesem Gesetz verhängt worden sein: keine Antwort. Eine vom 20. März 2008
zählt. -/
theorem gsg_entzug_unmoegliche_strafe :
    entziehungZurZeit { jahr := 2009, monat := 1, tag := 1 } [] [ ⟨{ jahr := 2008, monat := 3, tag := 19 }, 100⟩ ] = none ∧
    entziehungZurZeit { jahr := 2009, monat := 1, tag := 1 } [ ⟨{ jahr := 2008, monat := 3, tag := 19 }, 100⟩ ] [] = none ∧
    entziehungZurZeit { jahr := 2009, monat := 1, tag := 1 } [] [ ⟨{ jahr := 2008, monat := 3, tag := 20 }, 100⟩ ] = some .nein := by
  decide

/-- Nicht-Leerheit: beide Rahmen und der offene Fall werden ausgegeben, je nach Eingabe. -/
example : abs1Eskaliert .ja 0 = .bis rahmenAbs2 ∧ abs1Eskaliert .nein 0 = .bis rahmenAbs1 ∧ abs1Eskaliert .offen 0 = .offen := by
  decide

/-- Höchstens 7 270 Euro; eine gerichtlich strafbare Tat ist keine Verwaltungsübertretung. -/
theorem abs3_hoechstbetrag :
    abs3Rahmen ⟨2026, 1, 1⟩ true false = some (some 727000) ∧ abs3Rahmen ⟨2026, 1, 1⟩ true true = some none ∧
    abs3Rahmen ⟨2026, 1, 1⟩ false false = some none ∧ abs3Rahmen ⟨2017, 4, 28⟩ true false = none := by decide

end AustrianLawLean.GSG.Strafen
