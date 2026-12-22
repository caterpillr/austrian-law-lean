import AustrianLawLean.GemeindeWahl.Gemeinsam

/-!
# Steiermärkische Gemeindewahlordnung 2009: Wahlrecht, Wählbarkeit und Zahl der Gemeinderäte (§§ 3, 22, 23, 41 GWO Stmk)

Fassung: RIS, Fassung vom 18. Dezember 2026, CC BY 4.0. Gemeindewahlordnung 2009 –
GWO Stmk, LGBl. Nr. 59/2009, zuletzt geändert durch LGBl. Nr. 68/2025 (Gesetzesnummer `20000769`). Dokumentnummern (NOR): § 3
`LST40017924`, § 22 `LST40024698`, § 23 `LST40024699`, § 41 `LST40031842`.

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

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 15. Dezember 2026 im RIS beim VwGH mit den Normbezeichnungen „Gemeindewahlordnung“ und „Gemeinderatswahl“ abgefragt: keine
Treffer. Das RIS führt Landesgesetze in Rechtssätzen unter Kurzbezeichnungen; mit diesen und beim VfGH wurde **nicht** gesucht.
Die Modelle dieser Datei beruhen daher nur auf dem Gesetzeswortlaut und den genannten Lesarten.

## Befunde

* **Am Tag nach der Wahl 16 oder 18: offen (`wahlalter_grenze`, `wahlbar_alter_grenze`):** ‚Spätestens am Wahltag‘ entscheidet nicht, ob das Lebensjahr
  mit Ablauf des Wahltags oder erst am Geburtstag vollendet ist.
* **Die Zahl der Gemeinderäte steigt in vier Stufen (`anzahl_grenzen`, `anzahl_monoton`):** „Über“ 1 000, 3 000, 5 000 und 10 000
  Einwohner; bei 1 000 Einwohnern noch neun, bei 1 001 schon 15 Mitglieder.
* **Vom Wahlrecht ausgeschlossen, wählbar? (`wahlrechtsausschluss_offen`):** § 41 nennt nur den Ausschluss „von der
  Wählbarkeit“; das Modell sagt dort `offen`, anders als in Salzburg und im Burgenland, wo der Text den Fall erfasst.
* **Ohne Hauptwohnsitz nichts (`ohne_hauptwohnsitz_nichts`).**

## Annahmen (Lesarten)

(1) ‚spätestens am Wahltag vollendet‘: am Tag nach dem Wahltag Geburtstag ist offen
(`GemeindeWahl.vollendetAmWahltag`). (2) Staatsangehörigkeit, Hauptwohnsitz, Ausschluss und Verurteilung gelten am Stichtag (§ 22
Abs 2, § 41 Abs 1 Satz 2). (3) Die Einwohnerzahl (§ 3 Abs 3) ist eine Tatsache. (4) Ob der Ausschluss vom Wahlrecht (§ 23) auch die
Wählbarkeit nimmt, ist offen.

## Nicht modelliert

Beginn und Ende des Ausschlusses vom Wahlrecht (§ 23 Abs 2; ob es nach dem Stichtag liegt, ist eine Eingabe), die Einwohnerzahl nach Gemeindezusammenlegungen (§ 3 Abs 3a), die
Wählerverzeichnisse (§§ 24 bis 33), die Wahlbehörden, die Briefwahl. § 1: nicht für die Landeshauptstadt Graz. Übergang und
Inkrafttreten: Das Gesetz gilt für nach seinem Inkrafttreten durchzuführende Gemeinderatswahlen; das Modell bildet die Fassung
vom 18. Dezember 2026 ab, nicht die früherer Wahlen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 22, 23, 41 GWO Stmk (Wahlrecht, Wählbarkeit, Zahl der Gemeinderäte) | `anzahl_monoton`, `wahlrechtsausschluss_offen`, `anzahl_grenzen`

namespace AustrianLawLean.StmkGWO.Wahlrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GemeindeWahl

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
  /-- Das Ende dieses Ausschlusses fällt in die Zeit nach dem Stichtag (letzter Satz des Abs 2). -/
  ausschlussEndetNachStichtag : Bool
  /-- Verurteilung für die Wählbarkeit (§ 41 Abs 2); `none`: keine. -/
  verurteilung : Option Verurteilung

/-- § 22 Abs 1: wahlberechtigt am Wahltag. -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Wertung :=
  und (und (ofBool (staatsbuergerOderEu p.staatsangehoerigkeit && p.hauptwohnsitzAmStichtag))
      (nichtAusgeschlossen p.gerichtlichAusgeschlossen p.ausschlussEndetNachStichtag))
    (wahlalter p.geburtstag wahltag)

/-- § 41 Abs 1 bis 4: wählbar. Ein Ausschluss nur vom Wahlrecht (§ 23) lässt das Ergebnis offen (Lesart 4). -/
def waehlbar (p : Person) (wahltag : Datum) : Wertung :=
  und (und (ofBool (staatsbuergerOderEu p.staatsangehoerigkeit && p.hauptwohnsitzAmStichtag)) (wahlbarAlter p.geburtstag wahltag))
    (und (if p.gerichtlichAusgeschlossen then .offen else .ja) (nicht (verurteilungSchliesstAus p.verurteilung)))

/-! ## Sätze -/

/-- **Satz (Zahl der Gemeinderäte, § 3 Abs 2):** Mehr Einwohner bedeuten nie weniger Gemeinderäte. -/
theorem anzahl_monoton {a b : Nat} (hab : a ≤ b) : anzahlGemeinderaete a ≤ anzahlGemeinderaete b := by
  unfold anzahlGemeinderaete
  repeat' split
  all_goals omega

/-- **Satz (Grenzen der Zahl, § 3 Abs 2):** Jede Grenze auf beiden Seiten. -/
theorem anzahl_grenzen :
    anzahlGemeinderaete 1000 = 9 ∧ anzahlGemeinderaete 1001 = 15 ∧ anzahlGemeinderaete 3000 = 15 ∧
    anzahlGemeinderaete 3001 = 21 ∧ anzahlGemeinderaete 5000 = 21 ∧ anzahlGemeinderaete 5001 = 25 ∧
    anzahlGemeinderaete 10000 = 25 ∧ anzahlGemeinderaete 10001 = 31 := by
  decide

/-- **Satz (Wahlalter, § 22 Abs 1):** Geburtstag am Wahltag: ja; am Tag danach: offen; zwei Tage danach: nein. -/
theorem wahlalter_grenze :
    wahlalter ⟨2010, 12, 15⟩ ⟨2026, 12, 15⟩ = .ja ∧ wahlalter ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ = .offen ∧
    wahlalter ⟨2010, 12, 17⟩ ⟨2026, 12, 15⟩ = .nein := by
  decide

/-- **Satz (Wählbarkeit mit 18, § 41 Abs 1):** Dieselben drei Ausgänge. -/
theorem wahlbar_alter_grenze :
    wahlbarAlter ⟨2008, 12, 15⟩ ⟨2026, 12, 15⟩ = .ja ∧ wahlbarAlter ⟨2008, 12, 16⟩ ⟨2026, 12, 15⟩ = .offen ∧
    wahlbarAlter ⟨2008, 12, 17⟩ ⟨2026, 12, 15⟩ = .nein := by
  decide

/-- **Satz (Ausschluss vom Wahlrecht und Wählbarkeit, §§ 23, 41):** Wer vom Wahlrecht ausgeschlossen ist, ist nicht
    wahlberechtigt; im Beispiel mit sonst erfüllten Voraussetzungen bleibt die Wählbarkeit offen, und eine ausschließende
    Verurteilung entscheidet trotzdem. -/
theorem wahlrechtsausschluss_offen :
    wahlberechtigt ⟨⟨1990, 1, 1⟩, .oesterreich, true, true, false, none⟩ ⟨2026, 12, 15⟩ = .nein ∧
    waehlbar ⟨⟨1990, 1, 1⟩, .oesterreich, true, true, false, none⟩ ⟨2026, 12, 15⟩ = .offen ∧
    waehlbar ⟨⟨1990, 1, 1⟩, .oesterreich, true, true, false, some (musterVerurteilung 24 0 .keine false)⟩ ⟨2026, 12, 15⟩ = .nein := by
  decide

/-- **Satz (Hauptwohnsitz, § 22 Abs 1 und § 41 Abs 1):** Ohne Hauptwohnsitz am Stichtag ist niemand wahlberechtigt oder
    wählbar. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem ohne_hauptwohnsitz_nichts (p : Person) (w : Datum) (h : p.hauptwohnsitzAmStichtag = false) :
    wahlberechtigt p w = .nein ∧ waehlbar p w = .nein := by
  simp [wahlberechtigt, waehlbar, h, ofBool, und]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Österreichische Person mit Hauptwohnsitz, unbescholten. -/
def beispielWaehlbar : Person :=
  ⟨⟨1996, 5, 3⟩, .oesterreich, true, false, false, none⟩

example : waehlbar beispielWaehlbar ⟨2026, 12, 15⟩ = .ja := by decide
example : wahlberechtigt beispielWaehlbar ⟨2026, 12, 15⟩ = .ja := by decide
example : anzahlGemeinderaete 2500 = 15 := by decide
example : waehlbar { beispielWaehlbar with verurteilung := some (musterVerurteilung 6 1 .keine false) } ⟨2026, 12, 15⟩ = .nein := by
  decide
example : wahlberechtigt { beispielWaehlbar with hauptwohnsitzAmStichtag := false } ⟨2026, 12, 15⟩ = .nein :=
  (ohne_hauptwohnsitz_nichts _ _ rfl).1

end AustrianLawLean.StmkGWO.Wahlrecht
