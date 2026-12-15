import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Steiermärkische Gemeindewahlordnung 2009: Wahlrecht, Wählbarkeit und Zahl der Gemeinderäte (§§ 3, 22, 23, 41 GWO Stmk)

Fassung: RIS, Fassung vom 15. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0. Gemeindewahlordnung 2009 –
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

Abgefragt am 15. Dezember 2026 im RIS, Höchstgericht VwGH, mit den Normen „Gemeindewahlordnung“ und „Gemeinderatswahl“: keine Treffer. Zu §§ 3, 22, 23 oder 41 ist daher keine Entscheidung gefunden; die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Wahlalter bis zum Ende des Wahltags (`wahlalter_grenze`, `wahlbar_alter_grenze`):** Wie in Salzburg („spätestens am Wahltag“, Lesart 1): Wer am Tag nach dem Wahltag 16 wird, ist noch wahlberechtigt. Im Burgenland (§ 16: „am Wahltag … vollendet“) ist diese
  Person nicht wahlberechtigt; der Vergleich steht in `Fragen/Gemeindewahl`.
* **Die Zahl der Gemeinderäte steigt in vier Stufen (`anzahl_grenzen`, `anzahl_monoton`):** Die Grenzen liegen bei „über“ 1 000, 3 000,
  5 000 und 10 000 Einwohnern, also 1 000 Einwohner noch neun, 1 001 schon 15 Mitglieder.
* **Wohnsitz ist der Hauptwohnsitz am Stichtag (§ 22 Abs 1):** Anders als im Burgenland genügt kein Mittelpunkt der Lebensverhältnisse.
* **Der Ausschluss vom Wahlrecht ist eine gerichtliche Tatsache (§ 23 Abs 1):** Das Modell prüft nur, ob sie vorliegt.

## Annahmen (Lesarten)

(1) „spätestens am Wahltag das 16. Lebensjahr vollendet“ (bei § 41: das 18.): bis zum Ende des Wahltags, also mit Ablauf des Vortags des
Geburtstags, wie in Salzburg (`Datum.vollendetBisAblauf`). (2) Die Angaben zu Staatsangehörigkeit, Hauptwohnsitz, Ausschluss und
Verurteilung gelten am Stichtag (§ 22 Abs 2, § 41 Abs 1 Satz 2) und sind Tatsachen, nicht voreingestellt. (3) Die Einwohnerzahl
(§ 3 Abs 3) ist eine Tatsache, die der Aufrufer aus der amtlichen Statistik übernimmt. (4) Die Verurteilung nach § 41 Abs 2 ist
mit der Salzburger Regel gleich (Monate als ganze Zahlen). (5) Lesart: Wer nach § 23 vom Wahlrecht ausgeschlossen ist, ist auch nicht wählbar.
Der Wortlaut von § 41 Abs 1 nennt nur die Wählbarkeit („von der Wählbarkeit nicht ausgeschlossen“); das Modell zieht den
Wahlrechtsausschluss mit heran, ohne ihn im Wortlaut belegen zu können.

## Nicht modelliert

Die Dauer des Ausschlusses (§ 23 Abs 2; § 41 Abs 3: sechs Monate und Vollstreckung), die Wählerverzeichnisse und der Einsichtszeitraum
(§§ 24 bis 33), die Wahlbehörden (§ 6), die Wahlausschreibung und die Landeshauptstadt Graz (§ 1 und § 4 Abs 1: diese ist ausgenommen), die
Wählbarkeit bei Nachsicht (§ 41 Abs 4), die Wahlsprengel (§ 5), die Briefwahl (§ 2 Z 1) und die Wahlkarte. Strafen in Tagen
sind nicht darstellbar: die Grenzen gelten nur für ganze Monate.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkGWO.Wahlrecht

open AustrianLawLean.Grundlagen

/-- Staatsangehörigkeit für das Wahlrecht (§ 22 Abs 1, § 41 Abs 1): österreichisch, Staatsangehörige eines anderen EU-Mitgliedstaats
    oder anders. -/
inductive Staatsangehoerigkeit where
  | oesterreich
  | euMitgliedstaat
  | andere
  deriving DecidableEq, Repr

/-- § 22 Abs 1 und § 41 Abs 1: österreichische oder EU-Staatsangehörigkeit. -/
def staatsbuergerOderEu : Staatsangehoerigkeit → Bool
  | .oesterreich => true
  | .euMitgliedstaat => true
  | .andere => false

/-- § 3 Abs 2: Zahl der Gemeinderäte nach der Einwohnerzahl (Stufen mit „über“). -/
def anzahlGemeinderaete (einwohner : Nat) : Nat :=
  if einwohner ≤ 1000 then 9
  else if einwohner ≤ 3000 then 15
  else if einwohner ≤ 5000 then 21
  else if einwohner ≤ 10000 then 25
  else 31

/-- § 22 Abs 1: das 16. Lebensjahr spätestens am Wahltag vollendet (Lesart 1). -/
def wahlalter (geburtstag wahltag : Datum) : Bool :=
  Datum.vollendetBisAblauf geburtstag wahltag 16

/-- § 41 Abs 1: das 18. Lebensjahr spätestens am Wahltag vollendet (Lesart 1). -/
def wahlbarAlter (geburtstag wahltag : Datum) : Bool :=
  Datum.vollendetBisAblauf geburtstag wahltag 18

/-- Verurteilung nach § 41 Abs 2 (Monate als ganze Zahlen). -/
inductive Verurteilung where
  | keine
  /-- § 41 Abs 2 Z 1: unbedingte Freiheitsstrafe. -/
  | unbedingt (monate : Nat)
  /-- § 41 Abs 2 Z 2: bedingt nachgesehene Freiheitsstrafe. -/
  | bedingt (monate : Nat)
  /-- § 41 Abs 2 Z 3: Freiheitsstrafe wegen §§ 304 bis 307b StGB, bedingt oder unbedingt. -/
  | stgb304bis307b (monate : Nat)
  deriving DecidableEq, Repr

/-- § 41 Abs 2: schließt die Verurteilung die Wählbarkeit aus? -/
def schliesstWaehlbarkeitAus : Verurteilung → Bool
  | .keine => false
  | .unbedingt m => decide (6 < m)
  | .bedingt m => decide (12 < m)
  | .stgb304bis307b m => decide (6 < m)

/-- Angaben über eine Person; alle Felder sind Tatsachen, es gibt keine Voreinstellung. -/
structure Person where
  /-- Geburtstag. -/
  geburtstag : Datum
  /-- Staatsangehörigkeit am Stichtag. -/
  staatsangehoerigkeit : Staatsangehoerigkeit
  /-- Hauptwohnsitz in der Gemeinde am Stichtag (§ 22 Abs 1, § 26 Abs 1). -/
  hauptwohnsitzAmStichtag : Bool
  /-- Ein ordentliches Gericht hat vom Wahlrecht ausgeschlossen (§ 23 Abs 1, Angabe am Stichtag). -/
  gerichtlichAusgeschlossen : Bool
  /-- Verurteilung für die Wählbarkeit (§ 41 Abs 2). -/
  verurteilung : Verurteilung

/-- § 22 Abs 1: wahlberechtigt am Wahltag (Lesart 2: die Angaben gelten für den Stichtag, Wahlalter am Wahltag). -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Bool :=
  staatsbuergerOderEu p.staatsangehoerigkeit && wahlalter p.geburtstag wahltag
    && !p.gerichtlichAusgeschlossen && p.hauptwohnsitzAmStichtag

/-- § 41 Abs 1: wählbar am Wahltag. Hauptwohnsitz, EU-Staatsangehörigkeit, 18 Jahre, nicht ausgeschlossen und keine Verurteilung
    nach § 41 Abs 2. -/
def waehlbar (p : Person) (wahltag : Datum) : Bool :=
  staatsbuergerOderEu p.staatsangehoerigkeit && wahlbarAlter p.geburtstag wahltag
    && p.hauptwohnsitzAmStichtag && !p.gerichtlichAusgeschlossen && !schliesstWaehlbarkeitAus p.verurteilung

/-! ## Sätze -/

/-- **Satz (Zahl der Gemeinderäte, § 3 Abs 2):** Mehr Einwohner bedeuten nie weniger Gemeinderäte. -/
theorem anzahl_monoton {a b : Nat} (hab : a ≤ b) : anzahlGemeinderaete a ≤ anzahlGemeinderaete b := by
  unfold anzahlGemeinderaete
  repeat' split
  all_goals omega

/-- **Satz (Grenzen der Zahl, § 3 Abs 2):** An jeder Grenze gilt die kleinere Zahl bis zur Grenze, die größere ab der nächsten Zahl. -/
theorem anzahl_grenzen :
    anzahlGemeinderaete 1000 = 9 ∧ anzahlGemeinderaete 1001 = 15 ∧ anzahlGemeinderaete 3000 = 15 ∧
    anzahlGemeinderaete 3001 = 21 ∧ anzahlGemeinderaete 5000 = 21 ∧ anzahlGemeinderaete 5001 = 25 ∧
    anzahlGemeinderaete 10000 = 25 ∧ anzahlGemeinderaete 10001 = 31 := by
  decide

/-- **Satz (Wahlalter, § 22 Abs 1):** Wer am Tag nach dem Wahltag 16 wird, ist noch wahlberechtigt (Vollendung „spätestens am Wahltag“,
    Lesart 1); wer zwei Tage nach dem Wahltag 16 wird, nicht. -/
theorem wahlalter_grenze :
    wahlalter ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ = true ∧ wahlalter ⟨2010, 12, 17⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-- **Satz (Wählbarkeit mit 18, § 41 Abs 1):** Wer am Tag nach dem Wahltag 18 wird, ist noch wählbar, wer zwei Tage danach nicht. -/
theorem wahlbar_alter_grenze :
    wahlbarAlter ⟨2008, 12, 16⟩ ⟨2026, 12, 15⟩ = true ∧ wahlbarAlter ⟨2008, 12, 17⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-- **Satz (Verurteilungen, § 41 Abs 2):** Die Grenzen sind je Fall scharf (sechs und sieben Monate, zwölf und dreizehn Monate). -/
theorem verurteilung_grenzen :
    schliesstWaehlbarkeitAus (.unbedingt 6) = false ∧ schliesstWaehlbarkeitAus (.unbedingt 7) = true ∧
    schliesstWaehlbarkeitAus (.bedingt 12) = false ∧ schliesstWaehlbarkeitAus (.bedingt 13) = true ∧
    schliesstWaehlbarkeitAus (.stgb304bis307b 6) = false ∧ schliesstWaehlbarkeitAus (.stgb304bis307b 7) = true := by
  decide

/-- **Satz (Hauptwohnsitz, § 22 Abs 1 und § 41 Abs 1):** Ohne Hauptwohnsitz am Stichtag ist niemand wahlberechtigt oder wählbar, auch
    nicht mit allen anderen Angaben. -/
theorem ohne_hauptwohnsitz_nichts (g : Datum) (s : Staatsangehoerigkeit) (ausg : Bool) (v : Verurteilung) (w : Datum) :
    wahlberechtigt ⟨g, s, false, ausg, v⟩ w = false ∧ waehlbar ⟨g, s, false, ausg, v⟩ w = false := by
  unfold wahlberechtigt waehlbar
  simp

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine Person mit österreichischer Staatsbürgerschaft, Hauptwohnsitz, 30 Jahre, nicht ausgeschlossen. -/
def beispielWaehlbar : Person :=
  ⟨⟨1996, 5, 3⟩, .oesterreich, true, false, .keine⟩

example : waehlbar beispielWaehlbar ⟨2026, 12, 15⟩ = true := by decide
example : wahlberechtigt beispielWaehlbar ⟨2026, 12, 15⟩ = true := by decide
example : anzahlGemeinderaete 2500 = 15 := by decide

/-- Eine Verurteilung zu sieben Monaten unbedingt: wahlberechtigt, aber nicht wählbar. -/
example : wahlberechtigt ⟨⟨1990, 1, 1⟩, .oesterreich, true, false, .unbedingt 7⟩ ⟨2026, 12, 15⟩ = true := by decide
example : waehlbar ⟨⟨1990, 1, 1⟩, .oesterreich, true, false, .unbedingt 7⟩ ⟨2026, 12, 15⟩ = false := by decide

/-- Ein Unionsbürger mit Hauptwohnsitz ist wahlberechtigt und wählbar. -/
example : waehlbar ⟨⟨1980, 6, 1⟩, .euMitgliedstaat, true, false, .keine⟩ ⟨2026, 12, 15⟩ = true := by decide

end AustrianLawLean.StmkGWO.Wahlrecht
