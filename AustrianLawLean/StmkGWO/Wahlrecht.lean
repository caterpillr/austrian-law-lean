import AustrianLawLean.GemeindeWahl.Gemeinsam
import AustrianLawLean.Wahlen.Waehler

/-!
# Steiermärkische Gemeindewahlordnung 2009: Wahlrecht, Wählbarkeit und Zahl der Gemeinderäte (§§ 3, 22, 23, 41 GWO Stmk)

Fassung: RIS, Fassung vom 18. Dezember 2026, CC BY 4.0. Gemeindewahlordnung 2009 –
GWO Stmk, LGBl. Nr. 59/2009, zuletzt geändert durch LGBl. Nr. 68/2025 (Gesetzesnummer `20000769`). Dokumentnummern (NOR): § 3
`LST40017924`, § 22 `LST40024698`, § 23 `LST40024699`, § 41 `LST40031842`, § 98 `LST40011011`, § 99 `LST40011012`, § 99a
`LST40034805`; § 23 Steiermärkische Gemeindeordnung 1967 `LST40003423`.

**Gilt ab 30. Jänner 2024** (`giltAb`). Das ist der Beginn der jüngsten hier verwendeten Fassung (§ 41, LGBl. Nr. 16/2024; § 99a
Abs 6 Z 1: „mit dem der Kundmachung folgenden Tag, das ist der 30. Jänner 2024“). Die übrigen sind älter: § 3 seit 1. Jänner 2015
(§ 3 Abs 3 gilt erstmals bei der ersten allgemeinen Gemeinderatswahl nach der Novelle LGBl. Nr. 98/2014, § 99a Abs 3 Z 2), §§ 22
und 23 seit 21. September 2019. Für Wahltage davor ist das Ergebnis `offen`. Die Zahl der Gemeinderäte (`anzahlGemeinderaete`)
hat keinen Wahltag und gilt für die Fassung. Das Stammgesetz (LGBl. Nr. 59/2009, seit 4. Juli 2009) ist „erstmals bei den nach dem
Inkrafttreten dieses Gesetzes durchzuführenden Gemeinderatswahlen anzuwenden“ (§ 99 Abs 2); schon ausgeschriebene Wahlen waren
nach ihm fortzuführen (§ 98 Abs 2).

Zitate:
* **§ 3 Abs 2 GWO Stmk:** „Der Gemeinderat besteht aus neun Mitgliedern, in Gemeinden mit über 1.000 Einwohnerinnen/Einwohnern aus 15,
  in Gemeinden mit über 3.000 Einwohnerinnen/Einwohnern aus 21, in Gemeinden mit über 5.000 Einwohnerinnen/Einwohnern aus 25 und
  in Gemeinden mit über 10.000 Einwohnerinnen/Einwohnern aus 31 Mitgliedern.“
* **§ 3 Abs 3 GWO Stmk (Satz 1 und 2):** „Die Einwohnerzahl der Gemeinde bestimmt sich nach dem von der Bundesanstalt
  „Statistik Österreich“ … dem Tag der Wahlausschreibung der allgemeinen Gemeinderatswahlen vorangegangenen letzten in der
  Statistik des Bevölkerungsstandes festgestellten Ergebnis. Die auf diese Weise bestimmte Einwohnerzahl ist für die Anzahl der
  Gemeinderäte maßgebend.“
* **§ 22 Abs 1 GWO Stmk:** „Wahlberechtigt sind alle Personen, die spätestens am Wahltag das 16. Lebensjahr vollendet haben und am
  Stichtag die österreichische Staatsbürgerschaft oder die Staatsangehörigkeit eines anderen Mitgliedstaates der Europäischen Union
  besitzen, vom Wahlrecht nicht ausgeschlossen sind und in der Gemeinde den Hauptwohnsitz haben.“
* **§ 22 Abs 2 GWO Stmk:** „Ob die Voraussetzungen nach Abs. 1 zutreffen, ist, abgesehen vom Wahlalter, nach dem Stichtag (§ 1
  Abs. 2) zu beurteilen.“
* **§ 23 Abs 1 GWO Stmk:** „Vom Wahlrecht ist ausgeschlossen, wer durch ein inländisches ordentliches Gericht nach § 22 Abs. 1 der
  Nationalrats-Wahlordnung 1992 – NRWO vom Wahlrecht ausgeschlossen wurde.“
* **§ 41 Abs 1 GWO Stmk:** „Wählbar sind alle Personen, die spätestens am Wahltag das 18. Lebensjahr vollendet haben, die
  Staatsangehörigkeit eines Mitgliedstaates der Europäischen Union besitzen, in der Gemeinde den Hauptwohnsitz haben und von der
  Wählbarkeit nicht ausgeschlossen sind. Das Vorliegen dieser Voraussetzungen ist abgesehen vom Wahlalter nach dem Stichtag zu
  beurteilen.“
* **§ 41 Abs 2 GWO Stmk:** „Nicht wählbar ist, wer durch ein inländisches Gericht wegen einer oder mehrerer mit Vorsatz begangener
  und von Amts wegen zu verfolgender gerichtlich strafbarer Handlungen rechtskräftig 1. zu einer nicht bedingt nachgesehenen sechs
  Monate übersteigenden Freiheitsstrafe verurteilt wurde, 2. zu einer bedingt nachgesehenen ein Jahr übersteigenden
  Freiheitsstrafe verurteilt wurde oder 3. zu einer sechs Monate übersteigenden Freiheitsstrafe verurteilt wurde, sofern diese
  Verurteilung auch oder ausschließlich wegen §§ 304 bis 307b StGB erfolgt ist.“
* **§ 3 Abs 4 GWO Stmk:** „Die Wahl erfolgt auf die Dauer von fünf Jahren (Wahlperiode).“
* **§ 23 Abs 1 Steiermärkische Gemeindeordnung 1967 (`LST40003423`):** „Der Bürgermeister ist vom Gemeinderat auf Grund von schriftlichen Wahlvorschlägen mittels Stimmzettel mit absoluter Mehrheit zu wählen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 22. Dezember 2026 im RIS beim VfGH und beim VwGH mit den Normbezeichnungen ‚GdWO Stmk‘, ‚GdWO Stmk 2009‘, ‚Stmk GdWO 2009‘,
‚GWO Stmk‘, ‚GWO Stmk 2009‘ und ‚Stmk GWO 2009‘ abgefragt. Treffer gibt es nur unter ‚GdWO Stmk‘: beim VfGH 14, beim VwGH drei
(1966 bis 1976). Die meisten betreffen die Gemeindewahlordnung 1960. Auf die geltende Gemeindewahlordnung 2009 beziehen sich
WI10/2020 (Zurückweisung: eine als Bescheid bezeichnete Erledigung ist kein anfechtbarer Bescheid) und WI12/2020 (Anfechtung einer
Gemeinderatswahl wegen Mängeln der Auszählung und Beurkundung abgewiesen). Die modellierten §§ 3, 22, 23 und 41 sind in keiner
der gelisteten Normbezeichnungen der Entscheidungen zur Ordnung 2009 genannt. Von WI10/2020 und WI12/2020 sind nur Leitsatz, Spruch
und Normen gesehen.

## Befunde

* **Am Tag nach der Wahl 16 oder 18: offen (`stmk_wahlalter_grenze`, `stmk_wahlbar_alter_grenze`):** ‚Spätestens am Wahltag‘ entscheidet nicht, ob das Lebensjahr
  mit Ablauf des Wahltags oder erst am Geburtstag vollendet ist.
* **Die Zahl der Gemeinderäte steigt in vier Stufen (`stmk_anzahl_grenzen`, `anzahl_monoton`):** „Über“ 1 000, 3 000, 5 000 und 10 000
  Einwohner; bei 1 000 Einwohnern noch neun, bei 1 001 schon 15 Mitglieder.
* **Vom Wahlrecht ausgeschlossen, wählbar? (`wahlrechtsausschluss_offen`):** § 41 nennt nur den Ausschluss „von der
  Wählbarkeit“; das Modell sagt dort `offen`, anders als in Salzburg und im Burgenland, wo der Text den Fall erfasst.
* **Ohne Hauptwohnsitz nichts (`ohne_hauptwohnsitz_nichts`).**

## Annahmen (Lesarten)

(1) ‚spätestens am Wahltag vollendet‘: am Tag nach dem Wahltag Geburtstag ist offen
(`GemeindeWahl.vollendetAmWahltag`). (2) Staatsangehörigkeit, Hauptwohnsitz, Ausschluss und Verurteilung gelten am Stichtag (§ 22
Abs 2, § 41 Abs 1 Satz 2). (3) Die Einwohnerzahl (§ 3 Abs 3) ist eine Tatsache. (4) Ob der Ausschluss vom Wahlrecht (§ 23) auch die
Wählbarkeit nimmt, ist offen. (5) Der Wahltag entscheidet über die anwendbare Fassung; wann die Wahl ausgeschrieben wurde,
prüft das Modell nicht.

## Nicht modelliert

Beginn und Ende des Ausschlusses vom Wahlrecht (§ 23 Abs 2; ob das Ende zwischen Stichtag und Ende der Einsichtsfrist liegt, ist eine Eingabe), die Einwohnerzahl nach Gemeindezusammenlegungen (§ 3 Abs 3a), die
Wählerverzeichnisse (§§ 24 bis 33), die Wahlbehörden, die Briefwahl. Die Wahl des Bürgermeisters: In der Steiermark wählt ihn nicht
das Volk; „Der Bürgermeister ist vom Gemeinderat auf Grund von schriftlichen Wahlvorschlägen mittels Stimmzettel mit absoluter
Mehrheit zu wählen.“ (§ 23 Abs 1 der Gemeindeordnung 1967). § 1: nicht für die Landeshauptstadt Graz. Übergang und
Inkrafttreten: Das Modell bildet die Fassung vom 18. Dezember 2026 ab; für Wahltage vor `giltAb` ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 22, 23, 41 GWO Stmk (Wahlrecht, Wählbarkeit, Zahl der Gemeinderäte) | `anzahl_monoton`, `wahlrechtsausschluss_offen`, `stmk_anzahl_grenzen`

namespace AustrianLawLean.StmkGWO.Wahlrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GemeindeWahl

/-- Beginn der jüngsten verwendeten Fassung (§ 41, LGBl. Nr. 16/2024). -/
def giltAb : Datum := ⟨2024, 1, 30⟩

/-- § 3 Abs 2: Zahl der Gemeinderäte nach der Einwohnerzahl (Stufen mit „über“). -/
def anzahlGemeinderaete (einwohner : Nat) : Nat :=
  if einwohner ≤ 1000 then 9
  else if einwohner ≤ 3000 then 15
  else if einwohner ≤ 5000 then 21
  else if einwohner ≤ 10000 then 25
  else 31

/-- § 22 Abs 1: das 16. Lebensjahr spätestens am Wahltag vollendet (Lesart 1). -/
def wahlalter (geburtstag wahltag : Datum) : Wertung :=
  vollendetAmWahltag geburtstag wahltag 16

/-- § 41 Abs 1: das 18. Lebensjahr spätestens am Wahltag vollendet (Lesart 1). -/
def wahlbarAlter (geburtstag wahltag : Datum) : Wertung :=
  vollendetAmWahltag geburtstag wahltag 18

/-- Angaben über eine Person; alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Person where
  geburtstag : Datum
  /-- Staatsangehörigkeit am Stichtag. -/
  staatsangehoerigkeit : Staatsangehoerigkeit
  /-- Hauptwohnsitz in der Gemeinde am Stichtag (§ 22 Abs 1, § 41 Abs 1). -/
  hauptwohnsitzAmStichtag : Bool
  /-- Am Stichtag: Von einem ordentlichen Gericht nach § 22 Abs 1 NRWO vom Wahlrecht ausgeschlossen (§ 23 Abs 1). -/
  gerichtlichAusgeschlossen : Bool
  /-- Dieser Ausschluss endet nach dem Stichtag, aber noch bis zum Ende der Einsichtsfrist (letzter Satz des Abs 2). -/
  ausschlussEndetInEinsichtsfrist : Bool
  /-- Verurteilung für die Wählbarkeit (§ 41 Abs 2); `none`: keine. -/
  verurteilung : Option Verurteilung

/-- § 22 Abs 1: wahlberechtigt am Wahltag. -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Wertung :=
  abInkrafttreten giltAb wahltag
    (und (und (ofBool (staatsbuergerOderEu p.staatsangehoerigkeit && p.hauptwohnsitzAmStichtag))
        (nichtAusgeschlossen p.gerichtlichAusgeschlossen p.ausschlussEndetInEinsichtsfrist))
      (wahlalter p.geburtstag wahltag))

/-- § 41 Abs 1 bis 4: wählbar. Ein Ausschluss nur vom Wahlrecht (§ 23) lässt das Ergebnis offen (Lesart 4). -/
def waehlbar (p : Person) (wahltag : Datum) : Wertung :=
  abInkrafttreten giltAb wahltag
    (und (und (ofBool (staatsbuergerOderEu p.staatsangehoerigkeit && p.hauptwohnsitzAmStichtag)) (wahlbarAlter p.geburtstag wahltag))
      (und (if p.gerichtlichAusgeschlossen then .offen else .ja) (nicht (verurteilungSchliesstAus p.verurteilung))))

/-! ## Sätze -/

/-- **Satz (Zahl der Gemeinderäte, § 3 Abs 2):** Mehr Einwohner bedeuten nie weniger Gemeinderäte. -/
theorem anzahl_monoton {a b : Nat} (hab : a ≤ b) : anzahlGemeinderaete a ≤ anzahlGemeinderaete b := by
  unfold anzahlGemeinderaete
  repeat' split
  all_goals omega

/-- **Satz (Grenzen der Zahl, § 3 Abs 2):** Jede Grenze auf beiden Seiten. -/
theorem stmk_anzahl_grenzen :
    anzahlGemeinderaete 1000 = 9 ∧ anzahlGemeinderaete 1001 = 15 ∧ anzahlGemeinderaete 3000 = 15 ∧
    anzahlGemeinderaete 3001 = 21 ∧ anzahlGemeinderaete 5000 = 21 ∧ anzahlGemeinderaete 5001 = 25 ∧
    anzahlGemeinderaete 10000 = 25 ∧ anzahlGemeinderaete 10001 = 31 := by
  decide

/-- **Satz (Wahlalter, § 22 Abs 1):** Geburtstag am Wahltag: ja; am Tag danach: offen; zwei Tage danach: nein. -/
theorem stmk_wahlalter_grenze :
    wahlalter ⟨2011, 3, 14⟩ ⟨2027, 3, 14⟩ = .ja ∧ wahlalter ⟨2011, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen ∧
    wahlalter ⟨2011, 3, 16⟩ ⟨2027, 3, 14⟩ = .nein := by
  decide

/-- **Satz (Wählbarkeit mit 18, § 41 Abs 1):** Dieselben drei Ausgänge. -/
theorem stmk_wahlbar_alter_grenze :
    wahlbarAlter ⟨2009, 3, 14⟩ ⟨2027, 3, 14⟩ = .ja ∧ wahlbarAlter ⟨2009, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen ∧
    wahlbarAlter ⟨2009, 3, 16⟩ ⟨2027, 3, 14⟩ = .nein := by
  decide

/-- **Satz (Ausschluss vom Wahlrecht und Wählbarkeit, §§ 23, 41):** Wer vom Wahlrecht ausgeschlossen ist, ist nicht
    wahlberechtigt; im Beispiel mit sonst erfüllten Voraussetzungen bleibt die Wählbarkeit offen, und eine ausschließende
    Verurteilung entscheidet trotzdem. -/
theorem wahlrechtsausschluss_offen :
    wahlberechtigt ⟨⟨1990, 1, 1⟩, .oesterreich, true, true, false, none⟩ ⟨2027, 3, 14⟩ = .nein ∧
    waehlbar ⟨⟨1990, 1, 1⟩, .oesterreich, true, true, false, none⟩ ⟨2027, 3, 14⟩ = .offen ∧
    waehlbar ⟨⟨1990, 1, 1⟩, .oesterreich, true, true, false, some (musterVerurteilung 24 0 .keine false)⟩ ⟨2027, 3, 14⟩ = .nein := by
  decide

/-- **Satz (Hauptwohnsitz, § 22 Abs 1 und § 41 Abs 1):** Ohne Hauptwohnsitz am Stichtag ist an einem Wahltag ab `giltAb` niemand
    wahlberechtigt oder wählbar. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem ohne_hauptwohnsitz_nichts (p : Person) (w : Datum) (h : p.hauptwohnsitzAmStichtag = false)
    (hw : Datum.lt w giltAb = false) : wahlberechtigt p w = .nein ∧ waehlbar p w = .nein := by
  simp [wahlberechtigt, waehlbar, abInkrafttreten, hw, h, ofBool, und]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Österreichische Person mit Hauptwohnsitz, unbescholten. -/
def beispielWaehlbar : Person :=
  ⟨⟨1996, 5, 3⟩, .oesterreich, true, false, false, none⟩

example : waehlbar beispielWaehlbar ⟨2027, 3, 14⟩ = .ja := by decide
example : wahlberechtigt beispielWaehlbar ⟨2027, 3, 14⟩ = .ja := by decide
example : anzahlGemeinderaete 2500 = 15 := by decide
example : waehlbar { beispielWaehlbar with verurteilung := some (musterVerurteilung 6 1 .keine false) } ⟨2027, 3, 14⟩ = .nein := by
  decide
example : wahlberechtigt { beispielWaehlbar with hauptwohnsitzAmStichtag := false } ⟨2027, 3, 14⟩ = .nein :=
  (ohne_hauptwohnsitz_nichts _ _ rfl rfl).1

/-- Drittstaatsangehörige: weder wahlberechtigt noch wählbar. -/
example : wahlberechtigt { beispielWaehlbar with staatsangehoerigkeit := .andere } ⟨2027, 3, 14⟩ = .nein ∧
    waehlbar { beispielWaehlbar with staatsangehoerigkeit := .andere } ⟨2027, 3, 14⟩ = .nein := by decide
/-- Am Tag vor dem Inkrafttreten nicht erfasst, am Tag des Inkrafttretens nach den Fassungen (§ 99a Abs 6). -/
example : wahlberechtigt beispielWaehlbar ⟨2024, 1, 29⟩ = .offen ∧ wahlberechtigt beispielWaehlbar ⟨2024, 1, 30⟩ = .ja ∧
    waehlbar beispielWaehlbar ⟨2024, 1, 29⟩ = .offen ∧ waehlbar beispielWaehlbar ⟨2024, 1, 30⟩ = .ja := by decide

/-- Mit 17 wahlberechtigt, aber nicht wählbar (§ 22 Abs 1 und § 41 Abs 1). -/
example : wahlberechtigt { beispielWaehlbar with geburtstag := ⟨2010, 1, 1⟩ } ⟨2027, 3, 14⟩ = .ja ∧
    waehlbar { beispielWaehlbar with geburtstag := ⟨2010, 1, 1⟩ } ⟨2027, 3, 14⟩ = .nein := by decide

/-! ## Wahlperiode und Wahl des Bürgermeisters -/

/-- § 3 Abs 4: Wahlperiode. -/
def wahlperiodeJahre : Nat := 5

/-- § 23 Abs 1 Gemeindeordnung 1967. -/
def buergermeisterWahl : AustrianLawLean.Wahlen.Wahlorgan := .gemeinderat

/-- **Satz (Periode und Bürgermeister).** -/
theorem stmk_periode_buergermeister : wahlperiodeJahre = 5 ∧ buergermeisterWahl = .gemeinderat := ⟨rfl, rfl⟩

end AustrianLawLean.StmkGWO.Wahlrecht
