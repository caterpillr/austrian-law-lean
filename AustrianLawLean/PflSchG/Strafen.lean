import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflanzenschutzgesetz 2018: Strafbestimmung (§ 14 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: § 14 (`NOR40204878`), § 19 (`NOR40219745`), Pflanzenschutzgesetz 2018 (Gesetzesnummer `20010262`), Fassung vom 1. Jänner 2027
(RIS). § 14 gilt seit 14. Dezember 2019. Das Gesetz trat am 14. Dezember 2019 in Kraft (§ 19 Abs 1). Vor diesem Tag galt das Pflanzenschutzgesetz 2011 (§ 19 Abs 4),
das nicht modelliert ist.

Zitat (wörtlich, § 14 Abs 1 Satzteil nach dem Schlussteil „Wer gegen … verstößt“):
* „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 30 000 €, im Wiederholungsfalle
  bis zu 60 000 €, zu bestrafen. Der Versuch ist strafbar.“

Zählweise: Beträge in Cent (Euro × 100). Datum nach `Grundlagen.Datum`.

Lesarten (nicht im Gesetz entschieden):
* **Wiederholungsfall:** Das Gesetz sagt nicht, wann ein Wiederholungsfall vorliegt. Die Eingabe `wiederholung` ist daher eine Wertung;
  solange sie `offen` ist, gibt das Modell keinen Höchstbetrag aus.
* **Maßgeblicher Tag:** Das Modell nimmt den Tag der Tat. Nach § 1 Abs 2 VStG 1991 zählt das Recht der Tatzeit, außer das spätere ist für den Täter günstiger; die Beträge des § 14 sind seit dem Inkrafttreten unverändert.
* **Versuch:** Der Satz „Der Versuch ist strafbar“ wird nur genannt, nicht als Höchstbetrag modelliert.

## Geltungsbeginn

In Kraft seit 14. Dezember 2019 (§ 19 Abs 1). Für eine Tat vor diesem Tag gibt `hoechstbetragCent` `none` aus: das Pflanzenschutzgesetz 2011
ist nicht modelliert. Ein ungültiges Datum ergibt ebenfalls `none`.

## Rechtsprechung

Abgefragt im RIS (Vwgh, Vfgh, Lvwg, Justiz) mit den Titeln „PflSchG 2018“ und „Pflanzenschutzgesetz 2018“ sowie „§ 14 PflSchG“
beim Vwgh: keine Entscheidung. Es gibt also keinen Rechtssatz, der § 14 auslegt.

## Befunde

* **Höchstbetrag ohne Wiederholungsfall (`hoechstbetragErsttatCent`):** 30 000 Euro, eine Obergrenze und keine Mindeststrafe.
* **Höchstbetrag im Wiederholungsfall (`hoechstbetragWiederholungCent`):** 60 000 Euro. Er gilt nur, wenn der Wiederholungsfall
  feststeht (`ja`); bei `nein` gilt der Betrag ohne Wiederholungsfall (30 000 Euro).
* **Offen bleibt der Betrag, solange die Wiederholung offen ist:** `hoechstbetragCent … .offen = none`.

## Nicht modelliert

* Die Pflichten, deren Verletzung bestraft wird (§§ 3 bis 13 und die Verordnungen des Bundesministers).
* Die Strafbemessung nach VStG 1991 (§§ 19 ff), die Verfolgungsverjährung (§ 31 VStG) und der Verfall (§ 14 Abs 2) und die
  Beschlagnahme (§ 14 Abs 3).
* Die Fassung vor dem 14. Dezember 2019 (Pflanzenschutzgesetz 2011).
* Die Verstöße gegen die unmittelbar anwendbaren Unionsvorschriften (§ 14 Abs 1 Z 1) als Tatbestände.
* Die Subsidiarität gegenüber gerichtlich strafbaren Taten (§ 22 Abs 1 VStG 1991) und die Tilgung früherer Verwaltungsstrafen
  (§ 55 VStG 1991), die für die Eingabe `wiederholung` Bedeutung haben kann.

Zuordnung der übrigen Stellen:

* @nicht-modelliert 20010262/p14/abs2: Verfall, Gefährlichkeit für die Ausbreitung von Schädlingen: Ermessen der Behörde, keine Zahl.
* @nicht-modelliert 20010262/p14/abs3: Beschlagnahme zur Sicherung des Verfalls: Organe und Anzeige, keine Zahl.
* @nicht-modelliert 20010262/p19/abs1: Inkrafttreten ist im Geltungsbeginn berücksichtigt (`inkraft`).
* @nicht-modelliert 20010262/p14/abs1/satz1: Eingangssatz: Verweis auf die Pflichten der Verordnungen und des Gesetzes, keine Zahl.
* @nicht-modelliert 20010262/p14/abs1/z1: Verstoß gegen unmittelbar anwendbare EU-Vorschriften zur Einfuhr und Ausfuhr: Tatbestand, keine Zahl.
* @nicht-modelliert 20010262/p14/abs1/z2: Verstoß gegen Bestimmungen des Gesetzes: Tatbestand, keine Zahl.
* @nicht-modelliert 20010262/p14/abs1/s1/satz2: „Der Versuch ist strafbar“: genannt, nicht als Betrag modelliert.
* @nicht-modelliert 20010262/p14/abs4: Erlag statt Beschlagnahme ist unzulässig: keine Zahl, keine Rechtsfolge im Modell.
* @nicht-modelliert 20010262/p19/abs3: Verordnungen vor dem Inkrafttreten: eigene Verordnungen, nicht modelliert.
* @nicht-modelliert 20010262/p19/abs4: Außerkrafttreten des Pflanzenschutzgesetzes 2011: Vorgänger, nicht modelliert.
* @nicht-modelliert 20010262/p19/abs5: Vollziehung: Zuständigkeit, keine Rechtsfolge im Modell.

-/

-- Modultabelle: § 14 Abs 1 Pflanzenschutzgesetz 2018 (Geldstrafe bis 30 000 €, im Wiederholungsfall bis 60 000 €, § 19 Abs 1) | `hoechstbetrag_nach_inkraft`, `hoechstbetrag_vor_inkraft_none`

namespace AustrianLawLean.PflSchG.Strafen

open AustrianLawLean.Grundlagen

/-- Inkrafttreten des Gesetzes (§ 19 Abs 1): 14. Dezember 2019. -/
def inkraft : Datum := ⟨2019, 12, 14⟩

/-- Höchstbetrag der Geldstrafe ohne Wiederholungsfall in Cent (§ 14 Abs 1: 30 000 €). -/
def hoechstbetragErsttatCent : Nat := 3000000

/-- Höchstbetrag der Geldstrafe im Wiederholungsfall in Cent (§ 14 Abs 1: 60 000 €). -/
def hoechstbetragWiederholungCent : Nat := 6000000

/-- @key 20010262/p14/abs1/s1/satz1
    Höchstbetrag der Geldstrafe in Cent für eine Tat am Tag `tat` (§ 14 Abs 1 mit § 19 Abs 1).
    `wiederholung` ist die Eingabe, ob ein Wiederholungsfall vorliegt. `none`: vor dem Inkrafttreten, bei ungültigem Datum
    oder bei `offen` (das Gesetz sagt nicht, wann ein Wiederholungsfall vorliegt). -/
def hoechstbetragCent (tat : Datum) (wiederholung : Wertung.Wertung) : Option Nat :=
  if tat.gueltig && Datum.le inkraft tat then
    match wiederholung with
    | .ja => some hoechstbetragWiederholungCent
    | .nein => some hoechstbetragErsttatCent
    | .offen => none
  else none

/-- **Satz (Geltungsbeginn):** Für eine Tat nach dem Inkrafttreten ist der Höchstbetrag ohne Wiederholungsfall 30 000 Euro und
    mit Wiederholungsfall 60 000 Euro, sofern die Wiederholung feststeht (`ja`) oder ausgeschlossen ist (`nein`). -/
theorem hoechstbetrag_nach_inkraft (tat : Datum) (h : Datum.le inkraft tat = true) (hg : tat.gueltig = true) :
    hoechstbetragCent tat .nein = some 3000000 ∧ hoechstbetragCent tat .ja = some 6000000 := by
  simp [hoechstbetragCent, h, hg, hoechstbetragErsttatCent, hoechstbetragWiederholungCent]

/-- **Satz (vor dem Inkrafttreten):** Für Taten vor dem 14. Dezember 2019 gibt das Modell keinen Betrag aus, auch nicht bei `nein`. -/
theorem hoechstbetrag_vor_inkraft_none (tat : Datum) (h : Datum.lt tat inkraft = true) (w : Wertung.Wertung) :
    hoechstbetragCent tat w = none := by
  have hn : Datum.le inkraft tat = false := Datum.le_eq_false_of_lt inkraft tat h
  cases w <;> simp [hoechstbetragCent, hn]

/-- **Satz (offen):** Ist der Wiederholungsfall offen, nennt das Modell keine Zahl. -/
theorem hoechstbetrag_offen_none (tat : Datum) : hoechstbetragCent tat .offen = none := by
  simp [hoechstbetragCent]

/-- Beispiel (Nicht-Leerheit): Eine Tat am 1. März 2020 ohne Wiederholungsfall ist bis 30 000 Euro strafbar. -/
example : hoechstbetragCent ⟨2020, 3, 1⟩ .nein = some 3000000 := by decide

/-- Beispiel (Grenze): Am Tag vor dem Inkrafttreten gilt keine Zahl, am Inkrafttreten selbst schon. -/
example : hoechstbetragCent ⟨2019, 12, 13⟩ .nein = none ∧ hoechstbetragCent ⟨2019, 12, 14⟩ .nein = some 3000000 := by
  decide

/-- Beispiel (Wiederholungsfall): 60 000 Euro bei feststehender Wiederholung, 30 000 Euro bei ausgeschlossener. -/
example : hoechstbetragCent ⟨2026, 6, 1⟩ .ja = some 6000000 ∧ hoechstbetragCent ⟨2026, 6, 1⟩ .nein = some 3000000 := by
  decide

/-- Beispiel (ungültiges Datum): 31. Februar gibt keinen Betrag. -/
example : hoechstbetragCent ⟨2026, 2, 31⟩ .nein = none := by decide

end AustrianLawLean.PflSchG.Strafen
