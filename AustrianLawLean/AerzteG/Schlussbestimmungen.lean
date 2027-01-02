import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Inkrafttreten, Übergang der Organe und erledigtes Recht (§§ 206 bis 255, 263)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 206 (`NOR40022971`), § 207 (`NOR40031586`), § 208 (`NOR40165476`), § 213 (`NOR12142851`), § 214 (`NOR40139265`),
§ 216 (`NOR40022979`), § 217 (`NOR40022980`), § 218 (`NOR40080356`), § 219 (`NOR40072059`), § 221 (`NOR40072061`),
§ 222 (`NOR40072062`), § 223 (`NOR40072063`), § 224 (`NOR40080358`), § 225 (`NOR40080359`), § 226 (`NOR40107077`),
§ 227 (`NOR40107078`), § 228 (`NOR40114463`), § 229 (`NOR40114480`), § 231 (`NOR40141314`), § 232 (`NOR40150181`),
§ 233 (`NOR40150182`), § 234 (`NOR40163053`), § 236 (`NOR40170097`), § 237 (`NOR40190761`), § 238 (`NOR40190767`),
§ 239 (`NOR40203544`), § 240 (`NOR40205094`), § 243 (`NOR40225266`), § 244 (`NOR40228011`), § 245 (`NOR40235502`),
§ 246 (`NOR40235503`), § 247 (`NOR40243892`), § 249 (`NOR40260715`), § 251 (`NOR40258985`), § 252 (`NOR40258977`),
§ 254 (`NOR40258987`), § 254a (`NOR40271135`), § 255 (`NOR40260717`), § 263 (`NOR40260725`).

Das Modul rechnet nur die rückwirkende Wiederkehr der vier befristeten Bestimmungen (§§ 243, 244, 246). Alle anderen Stellen
sind Fassungsgeschichte, erledigter Übergang oder Organisation und stehen unter „Nicht modelliert“. Welche Fassung einer
Bestimmung an einem früheren Tag galt, rechnen diese Angaben nicht.

Zitate:
* **§ 246 Abs 1:** „§ 27 Abs. 10, § 59 Abs. 3, § 117c Abs. 1 Z 6 und § 125 Abs. 4 treten rückwirkend mit 1. Juli 2021 in Kraft.“
* **§ 249 Abs 1:** „§ 117c Abs. 3 in der Fassung der Ärztegesetz-Novelle 2022, BGBl. I Nr. 17/2023, tritt mit 31. Dezember
  2023 rückwirkend in Kraft.“

## Rechtsprechung

RIS am 2. Jänner 2027 (Rechtssätze, Normsuche „ÄrzteG §N“ und „ÄrzteG 1998 §N“, die Justiz nur unter „ÄrzteG 1998 §N“): in der
Justiz kein Treffer; VwGH und VfGH je ein Treffer, beide zu erledigtem Übergangsrecht:

* **VfGH G159/08** (2009-12-09, `ECLI:AT:VFGH:2009:G159.2008`): § 221 Abs 2 Satz 1 ist nicht verfassungswidrig. Die
  Vollversammlungen durften nach dem Ausscheiden der Zahnärzte für eine befristete Übergangszeit weiter bestehen.
* **VwGH 2009/11/0212** (2012-04-24, `ECLI:AT:VWGH:2012:2009110212.X02`): § 228 ordnet die Geltung der §§ 4, 5 und 5a ab
  20. Oktober 2007 rückwirkend und ohne Ausnahme an, auch für Anträge aus der Zeit vor der Kundmachung.

## Spannungen

### Verweis auf „§ 1a Z 1“

**Art:** Wortlaut. **Wortlaut:** § 247 lässt „§ 1a Z 1“ mit dem Tag nach der Kundmachung in Kraft treten; die Anmerkung des RIS
sagt, offensichtlich sei § 1 Z 1 gemeint. Das Ärztegesetz hat keinen § 1a mit Ziffern. **Modell:** Das Inkrafttreten wird
nicht gerechnet.

### § 117c Abs 3 „mit 31. Dezember 2023 rückwirkend“

**Art:** Wortlaut. **Wortlaut:** § 249 Abs 1 lässt § 117c Abs 3 in der Fassung BGBl. I Nr. 17/2023 am 31. Dezember 2023
„rückwirkend“ in Kraft treten, während die Novelle 2023 kundgemacht wurde, also vor diesem Tag. **Modell:** Das Inkrafttreten
wird nicht gerechnet.

### § 31 Abs 3 Z 5: in und außer Kraft am selben Tag

**Art:** Wortlaut. **Wortlaut:** § 249 Abs 3 lässt § 31 Abs 3 Z 5 und 6 am Tag nach der Kundmachung in Kraft treten, Abs 5
lässt § 31 Abs 3 Z 5 „in der jeweils geltenden Fassung“ am selben Tag außer Kraft treten. **Modell:** Ob Z 5 nach diesem Tag
gilt, wird nicht gerechnet.

### § 27a in der „jeweils geltenden Fassung“

**Art:** Wortlaut. **Wortlaut:** § 249 Abs 4 setzt § 27a samt Überschrift „in der jeweils geltenden Fassung“ mit Ablauf des
31. Dezember 2022 außer Kraft; Abs 2 setzt einen neuen § 27a mit 1. Jänner 2023 in Kraft. Gelesen ist Abs 4 als Aufhebung
des alten § 27a. Dasselbe gilt für § 13a, den Abs 4 aufhebt und Abs 2 neu in Kraft setzt. **Modell:** Der neue § 27a steht
in `Aerzteliste`, der neue § 13a in `Ausbildungsverfahren`; die Aufhebung wird nicht gerechnet.

### Ablauf am 30. Juni 2021

**Art:** Wortlaut. **Wortlaut:** §§ 243 Abs 2 und 244 Abs 2 lassen vier Bestimmungen „mit 30. Juni 2021 außer Kraft“ treten;
§ 246 Abs 1 setzt sie „rückwirkend mit 1. Juli 2021“ wieder in Kraft. Gilt „mit 30. Juni“ als Ende dieses Tages, gibt es keine
Lücke; sonst fehlt der 30. Juni. **Modell:** Für den 30. Juni 2021 offen (`befristeteBestimmungenGelten`).

## Nicht modelliert

Erledigtes Übergangsrecht:

* `@nicht-modelliert 10011138/p206: nur für vor dem 1. Jänner 1995 begonnene Ausbildungen zum Arzt für Allgemeinmedizin, längst beendet`
* `@nicht-modelliert 10011138/p207: nur für vor dem 1. Jänner 1997 begonnene und vor dem 31. Dezember 2006 beendete Ausbildungen`
* `@nicht-modelliert 10011138/p208: Ausbildungsstätten für vor 1998 begonnene Ausbildungen, Verfahren bis 2006, erledigt`
* `@nicht-modelliert 10011138/p213: Anwendung des Disziplinarrechts auf beim Inkrafttreten 1998 anhängige Verfahren, erledigt`
* `@nicht-modelliert 10011138/p217: Mietrechtsfolgen bei Gründung einer Gruppenpraxis innerhalb von drei Jahren nach der 2. Ärztegesetz-Novelle, abgelaufen`
* `@nicht-modelliert 10011138/p219: Übergabe von Daten und Unterlagen an die Zahnärztekammer bis 2006, erledigt`
* `@nicht-modelliert 10011138/p221: Konstituierung der Kammerorgane 2006 und 2007, erledigt`
* `@nicht-modelliert 10011138/p222: vorzeitige Kammerwahlen nach Beschlüssen von 2005 und 2006, erledigt`
* `@nicht-modelliert 10011138/p224/abs1: Zahnfach für 2006 in Ausbildung zum Facharzt für Mund-, Kiefer- und Gesichtschirurgie Stehende, erledigt`
* `@nicht-modelliert 10011138/p224/abs2: Beschlüsse der Präsidialausschüsse bis zur Konstituierung 2006, erledigt`
* `@nicht-modelliert 10011138/p226: Ausbildung vor 2007 begonnener bulgarischer und rumänischer Staatsangehöriger nach altem Recht, erledigt`
* `@nicht-modelliert 10011138/p227: Auslegungsregel, wie Verweise in §§ 207, 210 Abs 7 und 223 zu lesen sind`
* `@nicht-modelliert 10011138/p229: Übergang der 13. Ärztegesetz-Novelle (Anwendung auf Sachverhalte ab 2010, Verfahren, Verordnungen bis 2014), erledigt`
* `@nicht-modelliert 10011138/p238: befristete Verordnung bis 2017, Wahlrecht der Wahlen 2017 (von `Kammerwahl` gerechnet) und Inkrafttreten`
* `@nicht-modelliert 10011138/p245/abs1-5: Fortführung 2022 oder früher anhängiger Verfahren und Übergangsgebühren, erledigt`
* `@nicht-modelliert 10011138/p245/abs6: Evaluierung der Qualitätssicherung und Zuständigkeitswechsel der Verordnung, Organisation ohne Folge für Arzt oder Patienten`
* `@nicht-modelliert 10011138/p245/abs7: Übergang einer Aufgabe von der Österreichischen Ärztekammer auf den Gesundheitsminister zum 1. Jänner 2024, Organisation`

Vollziehung, Inkrafttreten und Außerkrafttreten (Fassungsgeschichte):

* `@nicht-modelliert 10011138/p214: Inkrafttreten 1999 bis 2012, Aufhebung des Ärztegesetzes 1984, Übergang der Organe um 1998 und Umstellung der Beträge auf Euro`
* `@nicht-modelliert 10011138/p216: Inkrafttreten mit dem Freizügigkeitsabkommen mit der Schweiz`
* `@nicht-modelliert 10011138/p218: Vollziehungsklausel`
* `@nicht-modelliert 10011138/p223: Inkrafttreten und Entfall zum 1. Jänner 2006`
* `@nicht-modelliert 10011138/p225: Inkrafttreten 2007`
* `@nicht-modelliert 10011138/p228: Inkrafttreten 2007`
* `@nicht-modelliert 10011138/p231: Inkrafttreten 2012`
* `@nicht-modelliert 10011138/p232: Inkrafttreten und Außerkrafttreten 2014`
* `@nicht-modelliert 10011138/p233: erster Bericht der Österreichischen Ärztekammer bis 31. März 2015, erledigt`
* `@nicht-modelliert 10011138/p234: Inkrafttreten 2015`
* `@nicht-modelliert 10011138/p236: Inkrafttreten 2015`
* `@nicht-modelliert 10011138/p237: Inkrafttreten 2016`
* `@nicht-modelliert 10011138/p239: Inkrafttreten 2018`
* `@nicht-modelliert 10011138/p240: Inkrafttreten 2018`
* `@nicht-modelliert 10011138/p243/abs1: Inkrafttreten 2020`
* `@nicht-modelliert 10011138/p243/abs3: Außerkrafttreten der Ärzteliste-Verordnung 2011`
* `@nicht-modelliert 10011138/p244/abs1: Wiederholung des Inkrafttretens 2020`
* `@nicht-modelliert 10011138/p244/abs3: Außerkrafttreten der Ärzteliste-Verordnung 2011`
* `@nicht-modelliert 10011138/p246/abs2-5: Inkrafttreten und Außerkrafttreten 2021 bis 2023`
* `@nicht-modelliert 10011138/p247: Inkrafttreten 2022; siehe Spannungen`
* `@nicht-modelliert 10011138/p249: Inkrafttreten und Außerkrafttreten der Novelle 2022; siehe Spannungen`
* `@nicht-modelliert 10011138/p251: Inkrafttreten und Außerkrafttreten 2023`
* `@nicht-modelliert 10011138/p252: Inkrafttreten 2024`
* `@nicht-modelliert 10011138/p254: Inkrafttreten 2023`
* `@nicht-modelliert 10011138/p254a: Inkrafttreten zum 1. September 2025 (von `Kammerorgane` für § 89 verwendet)`
* `@nicht-modelliert 10011138/p255: Erlassung und Inkrafttreten von Verordnungen`
* `@nicht-modelliert 10011138/p263: Inkrafttreten der Novelle BGBl. I Nr. 21/2024 (die Module der Pakete nennen ihre Geltung)`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 243, 244, 246 ÄrzteG (vier befristete Bestimmungen), §§ 206 bis 263 sonst Fassungsgeschichte | `aerzteg_befristete_bestimmungen_wiederkehr`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Schlussbestimmungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p243/abs2, 10011138/p244/abs2, 10011138/p246/abs1
    §§ 243 Abs 2, 244 Abs 2 und 246 Abs 1: Galten § 27 Abs 10, § 59 Abs 3, § 117c Abs 1 Z 6 und § 125 Abs 4 an diesem Tag,
    soweit es auf die Befristung zum 30. Juni 2021 ankommt? Ab 1. September 2020 ja, weil das Ende rückwirkend geschlossen
    wurde. Mit welchem Inhalt sie gelten, ist nicht gesagt: Spätere Novellen haben sie geändert (§ 125 Abs 4 zuletzt BGBl. I
    Nr. 65/2026). Vorher offen: Frühere Fassungen rechnet das Modul nicht. -/
def befristeteBestimmungenGelten (tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2020, 9, 1⟩ || tag == ⟨2021, 6, 30⟩ then .offen else .ja

/-- Die Lücke von 2021 ist rückwirkend geschlossen, bis auf den 30. Juni. -/
theorem aerzteg_befristete_bestimmungen_wiederkehr :
    befristeteBestimmungenGelten ⟨2020, 8, 31⟩ = .offen ∧ befristeteBestimmungenGelten ⟨2020, 9, 1⟩ = .ja ∧
    befristeteBestimmungenGelten ⟨2021, 6, 29⟩ = .ja ∧ befristeteBestimmungenGelten ⟨2021, 6, 30⟩ = .offen ∧
    befristeteBestimmungenGelten ⟨2021, 7, 1⟩ = .ja ∧ befristeteBestimmungenGelten ⟨2026, 1, 1⟩ = .ja := by
  decide

end AustrianLawLean.AerzteG.Schlussbestimmungen
