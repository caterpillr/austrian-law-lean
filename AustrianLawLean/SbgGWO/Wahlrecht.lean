import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Salzburger Gemeindewahlordnung 1998: Aktives Wahlrecht, Wählbarkeit und Größe der Gemeindevertretung (§§ 5, 19, 21, 36 SGWO)

Fassung: RIS, Fassung vom 15. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0. Salzburger
Gemeindewahlordnung 1998 – GWO 1998, LGBl. Nr. 117/1998, zuletzt geändert durch LGBl. Nr. 70/2024 (Gesetzesnummer `10001108`).
Dokumentnummern (NOR): § 5 `LSB40005415`, § 19 `LSB40006350`, § 21 `LSB40014278`, § 36 `LSB40027475`.

Zitate:
* **§ 5 Abs 1 SGWO:** „Die Gemeindevertretung besteht in Gemeinden bis zu 800 Einwohnern aus .................. 9 von 801 bis zu
  1.500 Einwohnern aus ...... 13 von 1.501 bis zu 2.500 Einwohnern aus ...... 17 von 2.501 bis zu 3.500 Einwohnern aus ...... 19
  von 3.501 bis zu 5.000 Einwohnern aus ...... 21 von mehr als 5.000 Einwohnern aus .......... 25 Mitgliedern.“
* **§ 19 Abs 1 SGWO:** „Wahlberechtigt sind alle österreichischen Staatsbürger und alle Staatsbürger anderer Mitgliedsstaaten
  der Europäischen Union, die 1. bis zum Ende des Tages der Wahl das 16. Lebensjahr vollendet haben; 2. vom Wahlrecht nicht
  ausgeschlossen sind; und 3. in der Gemeinde ihren Hauptwohnsitz haben.“
* **§ 19 Abs 2 SGWO:** „Ob, das Wahlalter ausgenommen, die Voraussetzungen gemäß Abs. 1 vorliegen, ist nach dem Stichtag (§ 3)
  zu beurteilen.“
* **§ 21 Abs 1 SGWO:** „Vom Wahlrecht ist ausgeschlossen, wer durch ein inländisches Gericht nach § 446a StPO vom Wahlrecht zum
  Nationalrat ausgeschlossen worden ist.“
* **§ 36 Abs 1 SGWO:** „Wählbar sind alle wahlberechtigten Personen, die am Stichtag in der Gemeinde ihren Hauptwohnsitz haben
  und am Tag der Wahl das 18. Lebensjahr vollendet haben. Nicht wählbar ist, wer durch ein inländisches Gericht wegen einer oder
  mehrerer mit Vorsatz begangener und von Amts wegen zu verfolgender gerichtlich strafbarer Handlungen rechtskräftig 1. zu einer
  nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe verurteilt wurde, 2. zu einer bedingt nachgesehenen ein
  Jahr übersteigenden Freiheitsstrafe verurteilt wurde oder 3. zu einer sechs Monate übersteigenden Freiheitsstrafe verurteilt
  wurde, sofern diese Verurteilung auch oder ausschließlich wegen §§ 304 bis 307b StGB erfolgt ist.“
* **§ 36 Abs 2 SGWO:** „Voraussetzung für die Wählbarkeit als Bürgermeister ist ferner die österreichische Staatsbürgerschaft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 im RIS, Höchstgericht VwGH, mit den Normen „Gemeindewahlordnung“ und „Gemeinderatswahl“: keine Treffer. Zu §§ 5, 19, 21 oder 36 ist daher keine Entscheidung gefunden; die Modelle dieser Datei sind der Gesetzeswortlaut. Die
Rechtsprechungsdatenbank des RIS wurde für diese Datei nicht abgefragt (Lesart-Hinweise unten).

## Befunde

* **Wahlalter bis zum Ende des Wahltags (`wahlalter_grenze`):** Wer am Tag nach dem Wahltag 16 wird, ist noch wahlberechtigt
  (Lebensjahr mit Ablauf des Vortags des Geburtstags vollendet, `Datum.vollendetBisAblauf`); wer am Tag nach dem Wahltag 16 wird
  wer zwei Tage nach dem Wahltag 16 wird, ist es nicht mehr.
* **Wählbarkeit mit 18 am Wahltag (`wahlbar_alter_grenze`):** Am Tag vor dem 18. Geburtstag ist die Person noch nicht wählbar, am
  Geburtstag selbst schon (Vollendung mit dem Beginn des Geburtstags).
* **Verurteilung: Grenzen beidseitig (`verurteilung_grenzen`):** Sechs Monate unbedingt sind noch wählbar, sieben nicht; zwölf
  Monate bedingt sind noch wählbar, dreizehn nicht; für §§ 304 bis 307b StGB gilt sechs Monate als Grenze.
* **Größe der Gemeindevertretung (`mitgliederzahl_grenzen`, `mitgliederzahl_monoton`):** 9, 13, 17, 19, 21, 25 Mitglieder; die Zahl
  steigt nie, wenn die Einwohnerzahl steigt.

## Annahmen (Lesarten)

(1) „bis zum Ende des Tages der Wahl … vollendet haben“ (§ 19 Abs 1 Z 1): das 16. Lebensjahr ist mit Ablauf des Tages
vollendet, der dem Geburtstag vorangeht (VwGH 95/08/0240, im Modell `Datum.vollendetBisAblauf`). **Gegenlesart:** VwGH 84/03/0354 (Vollendung am Geburtstag, nach dem Vermerk in
`Grundlagen/Lebensalter`): dann ist die Person am Tag nach dem Wahltag nicht wahlberechtigt, und der Unterschied in
`wahlalter_vergleich` (`Fragen/Gemeindewahl`) entfällt. Beide Entscheidungen sind im RIS nicht geprüft. Damit gilt die Wahlberechtigung
noch für die Person, deren 16. Geburtstag auf den Tag nach dem Wahltag fällt. (2) „am Tag der Wahl das 18. Lebensjahr vollendet“
(§ 36 Abs 1): Vollendung mit dem Beginn des Geburtstags (`Datum.vollendetAmAnfang`, § 903 Satz 1 ABGB). (3) Die Angaben über
Hauptwohnsitz, Staatsbürgerschaft, Ausschluss nach § 21 und die Verurteilungen sind Tatsachen, die der Aufrufer am Stichtag
festgestellt hat (Pflichtfelder, keine Voreinstellung). Ob der Ausschluss nach § 21 Abs 1 am Stichtag besteht, entscheidet das
Modell nicht; es nimmt die Angabe des Aufrufers.

## Nicht modelliert

Die Dauer des Ausschlusses vom Wahlrecht und der Wählbarkeit (§ 21 Abs 2, § 36 Abs 3: Ende der Strafe, sechs Monate), das
Wählerverzeichnis und die Einsichtsfrist (§§ 22 bis 25), die Wahlbehörden (§§ 6, 20), die Stichtagsregel für den Wohnsitz im
Einzelnen (§ 3), die Verurteilung zu Geldstrafen oder Freiheitsstrafen unter einem Monat (Monate sind ganze Zahlen), die
Strafen in Tagen (die Grenzen gelten nur für ganze Monate), die Wählbarkeit für den Landtag und die Gemeinde Salzburg (§ 1: diese Gemeinde ist ausgenommen; das Modell gilt nur für die übrigen
Gemeinden des Landes), und der Bürgermeister außer dem Staatsbürgerschaftserfordernis (§ 36 Abs 2; Wahl- und Stichwahlregeln in
§§ 78 bis 79 nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SbgGWO.Wahlrecht

open AustrianLawLean.Grundlagen

/-- Staatsangehörigkeit für das Wahlrecht (§ 19 Abs 1 Eingang): österreichisch, Staatsbürger eines anderen Mitgliedstaats der
    Europäischen Union oder anders. -/
inductive Staatsangehoerigkeit where
  | oesterreich
  | euMitgliedstaat
  | andere
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Eingang: österreichische oder EU-Staatsbürgerschaft. -/
def staatsbuergerOderEu : Staatsangehoerigkeit → Bool
  | .oesterreich => true
  | .euMitgliedstaat => true
  | .andere => false

/-- § 5 Abs 1: Zahl der Mitglieder der Gemeindevertretung nach der Einwohnerzahl am Stichtag (§ 5 Abs 2). -/
def mitgliederzahl (einwohner : Nat) : Nat :=
  if einwohner ≤ 800 then 9
  else if einwohner ≤ 1500 then 13
  else if einwohner ≤ 2500 then 17
  else if einwohner ≤ 3500 then 19
  else if einwohner ≤ 5000 then 21
  else 25

/-- § 19 Abs 1 Z 1: das 16. Lebensjahr bis zum Ende des Tages der Wahl vollendet (Lesart 1). -/
def wahlalter (geburtstag wahltag : Datum) : Bool :=
  Datum.vollendetBisAblauf geburtstag wahltag 16

/-- § 36 Abs 1: am Tag der Wahl das 18. Lebensjahr vollendet (Lesart 2). -/
def wahlbarAlter (geburtstag wahltag : Datum) : Bool :=
  Datum.vollendetAmAnfang geburtstag wahltag 18

/-- Verurteilung nach § 36 Abs 1 (nur die Angaben, auf die es für die Wählbarkeit ankommt). Monate sind ganze Zahlen. -/
inductive Verurteilung where
  | keine
  /-- § 36 Abs 1 Z 1: unbedingte Freiheitsstrafe. -/
  | unbedingt (monate : Nat)
  /-- § 36 Abs 1 Z 2: bedingt nachgesehene Freiheitsstrafe. -/
  | bedingt (monate : Nat)
  /-- § 36 Abs 1 Z 3: Freiheitsstrafe wegen §§ 304 bis 307b StGB, bedingt oder unbedingt. -/
  | stgb304bis307b (monate : Nat)
  deriving DecidableEq, Repr

/-- § 36 Abs 1 Z 1 bis 3: schließt die Verurteilung die Wählbarkeit aus? -/
def schliesstWaehlbarkeitAus : Verurteilung → Bool
  | .keine => false
  | .unbedingt m => decide (6 < m)
  | .bedingt m => decide (12 < m)
  | .stgb304bis307b m => decide (6 < m)

/-- Die Angaben über eine Person, die das Wahlrecht betreffen. Alle Felder sind Tatsachen, es gibt keine Voreinstellung. -/
structure Person where
  /-- Geburtstag (Tag und Monat und Jahr). -/
  geburtstag : Datum
  /-- Staatsangehörigkeit. -/
  staatsangehoerigkeit : Staatsangehoerigkeit
  /-- Hauptwohnsitz in der Gemeinde am Stichtag (§ 19 Abs 1 Z 3, § 36 Abs 1). -/
  hauptwohnsitzAmStichtag : Bool
  /-- Gericht hat vom Wahlrecht zum Nationalrat ausgeschlossen (§ 21 Abs 1, Angabe am Stichtag). -/
  gerichtlichAusgeschlossen : Bool
  /-- Verurteilung für die Wählbarkeit (§ 36 Abs 1). -/
  verurteilung : Verurteilung

/-- § 19 Abs 1: wahlberechtigt am Wahltag (Lesart 3: die Angaben gelten für den Stichtag). -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Bool :=
  staatsbuergerOderEu p.staatsangehoerigkeit && wahlalter p.geburtstag wahltag
    && !p.gerichtlichAusgeschlossen && p.hauptwohnsitzAmStichtag

/-- § 36 Abs 1: wählbar in den Gemeinderat (die Gemeindevertretung) am Wahltag. Wahlberechtigt, 18 Jahre am Tag der Wahl,
    keine Verurteilung nach § 36 Abs 1 Z 1 bis 3. -/
def waehlbar (p : Person) (wahltag : Datum) : Bool :=
  staatsbuergerOderEu p.staatsangehoerigkeit && wahlberechtigt p wahltag && wahlbarAlter p.geburtstag wahltag
    && !schliesstWaehlbarkeitAus p.verurteilung

/-- § 36 Abs 2: wählbar als Bürgermeister, zusätzlich österreichische Staatsbürgerschaft. -/
def waehlbarAlsBuergermeister (p : Person) (wahltag : Datum) : Bool :=
  waehlbar p wahltag && (p.staatsangehoerigkeit == .oesterreich)

/-! ## Sätze -/

/-- **Satz (Größe der Gemeindevertretung, § 5 Abs 1):** Mehr Einwohner bedeuten nie weniger Mitglieder. -/
theorem mitgliederzahl_monoton {a b : Nat} (hab : a ≤ b) : mitgliederzahl a ≤ mitgliederzahl b := by
  unfold mitgliederzahl
  repeat' split
  all_goals omega

/-- **Satz (Grenzen der Größe, § 5 Abs 1):** Der letzte Wert einer Stufe und der erste der nächsten, beide genau an der Grenze. -/
theorem mitgliederzahl_grenzen :
    mitgliederzahl 800 = 9 ∧ mitgliederzahl 801 = 13 ∧ mitgliederzahl 1500 = 13 ∧ mitgliederzahl 1501 = 17 ∧
    mitgliederzahl 2500 = 17 ∧ mitgliederzahl 2501 = 19 ∧ mitgliederzahl 3500 = 19 ∧ mitgliederzahl 3501 = 21 ∧
    mitgliederzahl 5000 = 21 ∧ mitgliederzahl 5001 = 25 := by
  decide

/-- **Satz (Wahlalter, § 19 Abs 1 Z 1):** Wer am Tag nach dem Wahltag 16 wird, ist nach dem Wortlaut „bis zum Ende des Tages
    der Wahl“ noch wahlberechtigt; wer erst zwei Tage nach dem Wahltag 16 wird, nicht. Der Wahltag selbst ist eingeschlossen. -/
theorem wahlalter_grenze :
    wahlalter ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ = true ∧ wahlalter ⟨2010, 12, 15⟩ ⟨2026, 12, 15⟩ = true ∧
    wahlalter ⟨2010, 12, 17⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-- **Satz (Wählbarkeit mit 18, § 36 Abs 1):** Am Geburtstag selbst ist das 18. Lebensjahr am Tag der Wahl vollendet, am Tag
    davor nicht. -/
theorem wahlbar_alter_grenze :
    wahlbarAlter ⟨2008, 12, 15⟩ ⟨2026, 12, 15⟩ = true ∧ wahlbarAlter ⟨2008, 12, 16⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-- **Satz (Verurteilungen, § 36 Abs 1):** Die Grenzen sind je Fall scharf: sechs Monate unbedingt sind noch zulässig, sieben nicht;
    zwölf Monate bedingt sind noch zulässig, dreizehn nicht; §§ 304 bis 307b StGB schon ab sieben Monaten. -/
theorem verurteilung_grenzen :
    schliesstWaehlbarkeitAus (.unbedingt 6) = false ∧ schliesstWaehlbarkeitAus (.unbedingt 7) = true ∧
    schliesstWaehlbarkeitAus (.bedingt 12) = false ∧ schliesstWaehlbarkeitAus (.bedingt 13) = true ∧
    schliesstWaehlbarkeitAus (.stgb304bis307b 6) = false ∧ schliesstWaehlbarkeitAus (.stgb304bis307b 7) = true := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine Person aus Österreich, 30 Jahre, mit Hauptwohnsitz, nicht ausgeschlossen, unbescholten. Wählbar am 15. Dezember 2026. -/
def beispielWaehlbar : Person :=
  ⟨⟨1996, 5, 3⟩, .oesterreich, true, false, .keine⟩

example : waehlbar beispielWaehlbar ⟨2026, 12, 15⟩ = true := by decide
example : waehlbarAlsBuergermeister beispielWaehlbar ⟨2026, 12, 15⟩ = true := by decide

/-- Gleiche Person ohne Hauptwohnsitz am Stichtag: nicht wählbar und nicht wahlberechtigt. -/
example : waehlbar ⟨⟨1996, 5, 3⟩, .oesterreich, false, false, .keine⟩ ⟨2026, 12, 15⟩ = false := by decide
example : wahlberechtigt ⟨⟨1996, 5, 3⟩, .oesterreich, false, false, .keine⟩ ⟨2026, 12, 15⟩ = false := by decide

/-- Eine Unionsbürgerin mit Hauptwohnsitz ist wahlberechtigt, aber nicht Bürgermeisterin (§ 36 Abs 2). -/
example : wahlberechtigt ⟨⟨1990, 1, 1⟩, .euMitgliedstaat, true, false, .keine⟩ ⟨2026, 12, 15⟩ = true := by decide
example : waehlbarAlsBuergermeister ⟨⟨1990, 1, 1⟩, .euMitgliedstaat, true, false, .keine⟩ ⟨2026, 12, 15⟩ = false := by decide

/-- Ausschluss durch ein Gericht nach § 21 Abs 1: nicht wahlberechtigt, auch wenn alles andere passt. -/
example : wahlberechtigt ⟨⟨1990, 1, 1⟩, .oesterreich, true, true, .keine⟩ ⟨2026, 12, 15⟩ = false := by decide

/-- Eine Verurteilung zu sieben Monaten unbedingt: wahlberechtigt, aber nicht wählbar. -/
example : waehlbar ⟨⟨1990, 1, 1⟩, .oesterreich, true, false, .unbedingt 7⟩ ⟨2026, 12, 15⟩ = false := by decide
example : wahlberechtigt ⟨⟨1990, 1, 1⟩, .oesterreich, true, false, .unbedingt 7⟩ ⟨2026, 12, 15⟩ = true := by decide

end AustrianLawLean.SbgGWO.Wahlrecht
