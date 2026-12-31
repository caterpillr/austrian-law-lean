import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Sozialbetreuungsberufegesetz (WSBBG): Berufsberechtigung (§ 3)

Keine Rechtsauskunft. Siehe README.

Fassung: Wiener Sozialbetreuungsberufegesetz (WSBBG), LGBl. für Wien, Gesetzesnummer 20000248, in der am
1. Jänner 2027 geltenden Fassung (RIS-Abruf 31. 12. 2026). Dokumentnummer von § 3: LWI40017808, in Kraft seit
19. November 2025. Die frühere Fassung (1. Jänner 2014 bis 18. November 2025) ist nicht gelesen.

§ 3 Abs 1 (Wortlaut, Anfang): „Zur Ausübung eines Sozialbetreuungsberufs unter Führung einer Berufsbezeichnung gemäß § 2 sind Personen berechtigt, die“
§ 3 Abs 2 (Wortlaut): „Heimhelferinnen und Heimhelfer, Fach-Sozialbetreuerinnen und Fach-Sozialbetreuer sowie Diplom-Sozialbetreuerinnen und Diplom-Sozialbetreuer müssen das 18. Lebensjahr vollendet haben.“

## Geltungsbeginn

Die Funktion `berechtigt` rechnet nur für Stichtage ab dem 19. November 2025 (`geltungsbeginn`, Fassung von § 3).
Davor steht `offen`, weil die frühere Fassung von § 3 hier nicht gelesen ist.

## Ausbildung und Zahlen

Das Mindestalter (§ 3 Abs 2) ist für alle drei Stufen 18 Jahre; es ist in diesem Gesetz kein Wert, der je Stufe wechselt.
Die Stufen selbst (§ 2) sind als Aufzählung `Stufe` modelliert, ohne die Schwerpunkte A, BA, BB, F.

## Befunde

* **Alter in vollendeten Jahren am Stichtag:** Das Gesetz sagt „das 18. Lebensjahr vollendet haben“. Das Modell rechnet
  das Lebensjahr am Geburtstag als vollendet (Konvention der Grundlagen, `Datum.lebensalter`); eine Person, die am 31. Dezember
  2008 geboren ist, ist am 31. Dezember 2026 volljährig im Sinn von § 3 Abs 2, am 30. Dezember 2026 noch nicht. Die Zeitrechnung
  des ABGB wird hier auf das Landesrecht angewendet (Lesart, nicht vom Landesgesetz selbst gesagt).
* **Drei Teile, eine Berufsberechtigung:** § 3 Abs 1 verlangt Alter, Qualifikationsnachweis und gesundheitliche Eignung mit
  Vertrauenswürdigkeit zugleich. Das Modell verknüpft sie deshalb mit „und“: Ein fehlender Teil ergibt `nein`, ein offener
  `offen`. Ein ausdrückliches `nein` in einem Teil gewinnt gegen ein `offen` in einem anderen (feststehend schlägt offen).
* **Vertrauenswürdigkeit ist eine Wertung:** Ob die Verurteilung nach § 3 Abs 4 („wenn nach der Eigenart der strafbaren Handlung
  … zu befürchten ist“) die Berufsberechtigung ausschließt, entscheidet die Behörde im Einzelfall. Das Modell nimmt sie als
  Eingabe `vertrauenswuerdig` mit Pflichtangabe, es setzt keine Voreinstellung.
* **Einrichtungspflicht ist keine Voraussetzung der Berechtigung:** § 3 Abs 6 sagt, dass die Heimhelferin nur in einer Einrichtung
  tätig wird, deren Rechtsträger Qualitätssicherung betreibt. Das ist eine Berufsausübungsregel und bleibt außerhalb dieser
  Funktion (siehe „Nicht modelliert“).

## Rechtsprechung

* Suche (Stand 31. 12. 2026) nach dem Titel „Wiener Sozialbetreuungsberufegesetz“ in VwGH, LVwG, VfGH: keine Rechtssätze im RIS
  zu diesem Gesetz gefunden. Kein Rechtssatz wird hier zitiert.

## Nicht modelliert

* § 3 Abs 3 (ärztliches Zeugnis als Nachweis der gesundheitlichen Eignung): nur als Wertung `gesundheitlichGeeignet` eingegeben.
* § 3 Abs 4 (Verurteilungen, Tilgung): Tatsachenfrage, nicht als Strafregister-Regel modelliert.
* § 3 Abs 5 (Führung der Schwerpunkt-Bezeichnung), § 3 Abs 6 (Einrichtung für die Heimhelferin), § 3 Abs 7 und 8
  (Untersagung durch den Magistrat mit Bescheid, Einziehung der Nachweise), § 3 Abs 9 (Wiedererteilung).
* § 17 (Geldstrafe bis 3 600 Euro bei Verstößen, Versuch strafbar): nicht modelliert.
* § 4 (Berufsbezeichnung für Berechtigte aus dem EWR und vorübergehende Dienstleistung), §§ 5 bis 9 und 19 bis 21.
-/

namespace AustrianLawLean.WrSBBG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die drei Stufen nach § 2 WSBBG: Heimhelferin, Fach-Sozialbetreuerin, Diplom-Sozialbetreuerin. -/
inductive Stufe where
  | heimhelfer
  | fach
  | diplom
  deriving DecidableEq, Repr

/-- Beginn der Fassung von § 3 (RIS: in Kraft seit 19. November 2025). -/
def geltungsbeginn : Datum := { jahr := 2025, monat := 11, tag := 19 }

/-- Mindestalter nach § 3 Abs 2: „das 18. Lebensjahr vollendet haben“, für alle drei Stufen. -/
def mindestalter : Stufe → Nat
  | _ => 18

/-- Tatsachen und Wertungen, die § 3 Abs 1 verlangt. Jede Angabe ist Pflicht; es gibt keine Voreinstellung. -/
structure Person where
  /-- Geburtsdatum, aus dem das Alter am Stichtag gerechnet wird (§ 3 Abs 2). -/
  geburt : Datum
  /-- § 3 Abs 1 Z 2: „über einen Qualifikationsnachweis verfügen“ (§§ 15 und 16). -/
  qualifikation : Wertung
  /-- § 3 Abs 1 Z 3 und Abs 3: die für die Berufspflichten erforderliche gesundheitliche Eignung. -/
  gesundheitlichGeeignet : Wertung
  /-- § 3 Abs 1 Z 3 und Abs 4: Vertrauenswürdigkeit (keine Verurteilung, die nach Abs 4 ausschließt). -/
  vertrauenswuerdig : Wertung

/-- Berufsberechtigung nach § 3 Abs 1 und 2 für eine Stufe am Stichtag.
    Vor dem Beginn der Fassung (`geltungsbeginn`) ist es `offen`. Sonst ist es `ja`, wenn Alter, Qualifikationsnachweis,
    gesundheitliche Eignung und Vertrauenswürdigkeit alle `ja` sind; ein `nein` in einem Teil ergibt `nein`, sonst `offen`.
    Lesart: Das Lebensjahr ist am Geburtstag vollendet (wie in `Grundlagen.Lebensalter`). Angenommen ist, dass die Ausübung nicht
    nach § 3 Abs 7 untersagt ist; eine Untersagung (bis zur Wiedererteilung nach Abs 9) ändert das Ergebnis und ist nicht modelliert. -/
def berechtigt (s : Stufe) (p : Person) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag geltungsbeginn then offen
  else
    und (ofBool (decide (mindestalter s ≤ Datum.lebensalter p.geburt stichtag)))
      (und p.qualifikation (und p.gesundheitlichGeeignet p.vertrauenswuerdig))

/-- Beispielperson: geboren am 1. Juni 2008, alle Angaben `ja`. -/
def beispielFach : Person :=
  { geburt := { jahr := 2008, monat := 6, tag := 1 }, qualifikation := ja,
    gesundheitlichGeeignet := ja, vertrauenswuerdig := ja }

/-- Nicht-Leerheit: am 31. Dezember 2026 ist die Person achtzehn und die Fach-Berechtigung `ja`. -/
theorem beispiel_fach_berechtigt :
    berechtigt .fach beispielFach { jahr := 2026, monat := 12, tag := 31 } = ja := by
  decide

/-- Grenze am Geburtstag: geboren am 31. Dezember 2008, am 30. Dezember 2026 noch siebzehn, also `nein`. -/
theorem grenze_vor_dem_geburtstag :
    berechtigt .heimhelfer
      { geburt := { jahr := 2008, monat := 12, tag := 31 }, qualifikation := ja,
        gesundheitlichGeeignet := ja, vertrauenswuerdig := ja }
      { jahr := 2026, monat := 12, tag := 30 } = nein := by
  decide

/-- Grenze am Geburtstag: dieselbe Person am 31. Dezember 2026 (Lesart: das Lebensjahr ist am Tag vollendet), also `ja`. -/
theorem grenze_am_geburtstag :
    berechtigt .heimhelfer
      { geburt := { jahr := 2008, monat := 12, tag := 31 }, qualifikation := ja,
        gesundheitlichGeeignet := ja, vertrauenswuerdig := ja }
      { jahr := 2026, monat := 12, tag := 31 } = ja := by
  decide

/-- Feststehend schlägt offen: eine nicht vertrauenswürdige Person ist `nein`, auch wenn die Qualifikation offen ist. -/
theorem wsbbg_nein_schlaegt_offen :
    berechtigt .diplom
      { geburt := { jahr := 2000, monat := 1, tag := 1 }, qualifikation := offen,
        gesundheitlichGeeignet := ja, vertrauenswuerdig := nein }
      { jahr := 2026, monat := 12, tag := 31 } = nein := by
  decide

/-- Vor dem Beginn der Fassung ist das Ergebnis `offen`, hier für die Beispielperson mit allen Angaben `ja`. -/
theorem wsbbg_vor_geltungsbeginn_offen :
    berechtigt .fach beispielFach { jahr := 2025, monat := 1, tag := 1 } = offen := by
  decide

/-- Allgemein: wer am Stichtag noch nicht achtzehn ist, hat keine Berufsberechtigung (`nein`), gleich wie die übrigen Angaben
    lauten; der Stichtag liegt in der geltenden Fassung. -/
theorem unter_achtzehn_nein (s : Stufe) (p : Person) (st : Datum)
    (hg : Datum.lt st geltungsbeginn = false) (h : Datum.lebensalter p.geburt st < 18) :
    berechtigt s p st = nein := by
  unfold berechtigt
  have hs : mindestalter s = 18 := by cases s <;> rfl
  have h2 : decide (mindestalter s ≤ Datum.lebensalter p.geburt st) = false := by
    rw [hs]
    exact decide_eq_false (by omega)
  simp [hg, h2, Wertung.ofBool, Wertung.und]

end AustrianLawLean.WrSBBG
