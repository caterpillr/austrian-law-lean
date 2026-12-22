import AustrianLawLean.GemeindeWahl.Gemeinsam

/-!
# Salzburger Gemeindewahlordnung 1998: Aktives Wahlrecht, Wählbarkeit und Größe der Gemeindevertretung (§§ 5, 19, 21, 36 SGWO)

Fassung: RIS, Fassung vom 18. Dezember 2026, CC BY 4.0. Salzburger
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

Am 15. Dezember 2026 im RIS beim VwGH mit den Normbezeichnungen „Gemeindewahlordnung“ und „Gemeinderatswahl“ abgefragt: keine
Treffer. Das RIS führt Landesgesetze in Rechtssätzen unter Kurzbezeichnungen; mit diesen und beim VfGH wurde **nicht** gesucht.
Die Modelle dieser Datei beruhen daher nur auf dem Gesetzeswortlaut und den genannten Lesarten.

## Befunde

* **Wahlalter bis zum Ende des Wahltags (`wahlalter_grenze`):** Wer am Tag nach dem Wahltag 16 wird, erfüllt nach Lesart 1 noch das
  Wahlalter (nach der Gegenlesart nicht); wer zwei Tage nach dem Wahltag 16 wird, nicht.
* **Wählbarkeit mit 18 (`wahlbar_alter_grenze`):** § 36 Abs 1 sagt nur „am Tag der Wahl“, ohne „bis zum Ende“. Wer am Tag danach
  18 wird, ist im Modell offen.
* **Verurteilung:** § 36 Abs 1, 3 und 4 wie in `GemeindeWahl.Verurteilung.schliesstAus`: sechs Monate und ein Tag unbedingt
  schließen aus, eine teilbedingte Strafe über sechs Monaten bleibt offen.
* **Größe der Gemeindevertretung (`mitgliederzahl_grenzen`, `mitgliederzahl_monoton`):** 9, 13, 17, 19, 21, 25 Mitglieder; die Zahl
  sinkt nie, wenn die Einwohnerzahl steigt.

## Annahmen (Lesarten)

(1) „bis zum Ende des Tages der Wahl … vollendet haben“ (§ 19 Abs 1 Z 1): das Lebensjahr ist mit Ablauf des Vortags des Geburtstags
vollendet (VwGH 95/08/0240, `Datum.vollendetBisAblauf`). **Gegenlesart:** Vollendung erst am Geburtstag (VwGH 84/03/0354): dann ist
die Person, die am Tag nach der Wahl 16 wird, nicht wahlberechtigt (`wahlalter_gegenlesart`). Beide Entscheidungen ergingen nicht
zum Wahlrecht. (2) „am Tag der Wahl das 18. Lebensjahr vollendet“ (§ 36 Abs 1): am Tag danach Geburtstag ist offen
(`GemeindeWahl.vollendetAmWahltag`). (3) Hauptwohnsitz, Staatsbürgerschaft, Ausschluss nach § 21 und Verurteilung sind am Stichtag
festgestellte Tatsachen.

## Nicht modelliert

Beginn und Ende des Ausschlusses vom Wahlrecht (§ 21 Abs 2; ob es nach dem Stichtag liegt, ist eine Eingabe), Wählerverzeichnis und Einsichtsfrist (§§ 22 bis 25), die Wahlbehörden,
der Stichtag (§ 3), Wahl- und Stichwahlregeln des Bürgermeisters. § 1: Das Hauptstück gilt nicht für die Landeshauptstadt
Salzburg. Übergang und Inkrafttreten: Das Modell bildet die Fassung vom 18. Dezember 2026 ab; für frühere Wahlen gelten die
damaligen Fassungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 19, 21, 36 SGWO (Wahlrecht, Wählbarkeit, Größe der Gemeindevertretung) | `mitgliederzahl_monoton`, `wahlalter_grenze`, `wahlbar_alter_grenze`

namespace AustrianLawLean.SbgGWO.Wahlrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GemeindeWahl

/-- § 5 Abs 1: Zahl der Mitglieder der Gemeindevertretung nach der Einwohnerzahl (§ 5 Abs 2: am Ende des Stichtags). -/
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
def wahlbarAlter (geburtstag wahltag : Datum) : Wertung :=
  vollendetAmWahltag geburtstag wahltag 18

/-- Die Angaben über eine Person. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Person where
  geburtstag : Datum
  staatsangehoerigkeit : Staatsangehoerigkeit
  /-- Hauptwohnsitz in der Gemeinde am Stichtag (§ 19 Abs 1 Z 3, § 36 Abs 1). -/
  hauptwohnsitzAmStichtag : Bool
  /-- Am Stichtag: Nach § 446a StPO vom Wahlrecht zum Nationalrat ausgeschlossen (§ 21 Abs 1). -/
  gerichtlichAusgeschlossen : Bool
  /-- Das Ende dieses Ausschlusses fällt in die Zeit nach dem Stichtag (letzter Satz des Abs 2). -/
  ausschlussEndetNachStichtag : Bool
  /-- Verurteilung für die Wählbarkeit (§ 36 Abs 1); `none`: keine. -/
  verurteilung : Option Verurteilung

/-- § 19 Abs 1 und § 21 Abs 2: wahlberechtigt am Wahltag. -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Wertung :=
  und (ofBool (staatsbuergerOderEu p.staatsangehoerigkeit && wahlalter p.geburtstag wahltag && p.hauptwohnsitzAmStichtag))
    (nichtAusgeschlossen p.gerichtlichAusgeschlossen p.ausschlussEndetNachStichtag)

/-- § 36 Abs 1, 3 und 4: wählbar in die Gemeindevertretung. -/
def waehlbar (p : Person) (wahltag : Datum) : Wertung :=
  und (und (wahlberechtigt p wahltag) (wahlbarAlter p.geburtstag wahltag))
    (nicht (verurteilungSchliesstAus p.verurteilung))

/-- § 36 Abs 2: wählbar als Bürgermeister, zusätzlich österreichische Staatsbürgerschaft. -/
def waehlbarAlsBuergermeister (p : Person) (wahltag : Datum) : Wertung :=
  und (waehlbar p wahltag) (ofBool (p.staatsangehoerigkeit == .oesterreich))

/-! ## Sätze -/

/-- **Satz (Größe der Gemeindevertretung, § 5 Abs 1):** Mehr Einwohner bedeuten nie weniger Mitglieder. -/
theorem mitgliederzahl_monoton {a b : Nat} (hab : a ≤ b) : mitgliederzahl a ≤ mitgliederzahl b := by
  unfold mitgliederzahl
  repeat' split
  all_goals omega

/-- **Satz (Grenzen der Größe, § 5 Abs 1):** Jede Stufengrenze auf beiden Seiten. -/
theorem mitgliederzahl_grenzen :
    mitgliederzahl 800 = 9 ∧ mitgliederzahl 801 = 13 ∧ mitgliederzahl 1500 = 13 ∧ mitgliederzahl 1501 = 17 ∧
    mitgliederzahl 2500 = 17 ∧ mitgliederzahl 2501 = 19 ∧ mitgliederzahl 3500 = 19 ∧ mitgliederzahl 3501 = 21 ∧
    mitgliederzahl 5000 = 21 ∧ mitgliederzahl 5001 = 25 := by
  decide

/-- **Satz (Wahlalter, § 19 Abs 1 Z 1):** Geburtstag am Wahltag oder am Tag danach: ja; zwei Tage danach: nein. -/
theorem wahlalter_grenze :
    wahlalter ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ = true ∧ wahlalter ⟨2010, 12, 15⟩ ⟨2026, 12, 15⟩ = true ∧
    wahlalter ⟨2010, 12, 17⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-- **Satz (Gegenlesart, § 19 Abs 1 Z 1):** Nach der Vollendung erst am Geburtstag (`Datum.vollendetAmAnfang`) fiele die Person,
    die am Tag nach der Wahl 16 wird, heraus. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem wahlalter_gegenlesart :
    wahlalter ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ = true ∧ Datum.vollendetAmAnfang ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ 16 = false := by
  decide

/-- **Satz (Wählbarkeit mit 18, § 36 Abs 1):** Geburtstag am Wahltag: ja; am Tag danach: offen. -/
theorem wahlbar_alter_grenze :
    wahlbarAlter ⟨2008, 12, 15⟩ ⟨2026, 12, 15⟩ = .ja ∧ wahlbarAlter ⟨2008, 12, 16⟩ ⟨2026, 12, 15⟩ = .offen ∧
    wahlbarAlter ⟨2008, 12, 17⟩ ⟨2026, 12, 15⟩ = .nein := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Österreichische Person mit Hauptwohnsitz, unbescholten. -/
def beispielWaehlbar : Person :=
  ⟨⟨1996, 5, 3⟩, .oesterreich, true, false, false, none⟩

example : waehlbar beispielWaehlbar ⟨2026, 12, 15⟩ = .ja := by decide
example : waehlbarAlsBuergermeister beispielWaehlbar ⟨2026, 12, 15⟩ = .ja := by decide
example : waehlbar { beispielWaehlbar with hauptwohnsitzAmStichtag := false } ⟨2026, 12, 15⟩ = .nein := by decide
example : waehlbarAlsBuergermeister { beispielWaehlbar with staatsangehoerigkeit := .euMitgliedstaat } ⟨2026, 12, 15⟩ = .nein := by
  decide
example : wahlberechtigt { beispielWaehlbar with gerichtlichAusgeschlossen := true } ⟨2026, 12, 15⟩ = .nein := by decide
example : wahlberechtigt { beispielWaehlbar with gerichtlichAusgeschlossen := true, ausschlussEndetNachStichtag := true }
    ⟨2026, 12, 15⟩ = .offen := by decide
example : waehlbar { beispielWaehlbar with verurteilung := some (musterVerurteilung 6 1 .keine false) } ⟨2026, 12, 15⟩ = .nein := by
  decide
example : waehlbar { beispielWaehlbar with verurteilung := some (musterVerurteilung 9 0 .teilweise false) } ⟨2026, 12, 15⟩
    = .offen := by decide

end AustrianLawLean.SbgGWO.Wahlrecht
