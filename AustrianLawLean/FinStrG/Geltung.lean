import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.UebergangUrteilsregel

/-!
# Welches Recht gilt für ein Finanzvergehen? (§ 4, § 265 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 4 FinStrG `NOR40144872`, § 265 `NOR40279952`.

* **§ 4 Abs 1:** „Eine Strafe wegen eines Finanzvergehens darf nur verhängt werden, wenn die Tat schon zur Zeit ihrer Begehung mit Strafe bedroht war.“
* **§ 4 Abs 2:** „Die Strafe richtet sich nach dem zur Zeit der Tat geltenden Recht, es sei denn, dass das zur Zeit der Entscheidung des Gerichtes erster Instanz oder der Finanzstrafbehörde geltende Recht in seiner Gesamtauswirkung für
  den Täter günstiger wäre.“ Bis 31. Dezember 2013 (`NOR12043035`) hieß es „zur Zeit der Entscheidung erster Instanz“; am Ergebnis ändert das nichts.
* **§ 265 Abs 1h Satz 2:** „§ 28 Abs. 1 in der vor In-Kraft-Treten des Bundesgesetzes BGBl. I Nr. 161/2005 geltenden Fassung ist auf vor In-Kraft-Treten des Bundesgesetzes BGBl. I Nr. 161/2005 begangene Finanzvergehen weiter anzuwenden.“ Für § 28 nennt § 265 keinen
  eigenen Tag. Das Gesetz trat insoweit am 31. Dezember 2005 in Kraft (`NOR40072321`; bis 30. Dezember 2005 `NOR12051328`); der 1. Jänner 2006 in Satz 1 gilt nur für „§§ 68 und 99 Abs. 4“.
* **§ 265 Abs 1p:** „Die §§ 38, 39, 40 und 44 in der vor Inkrafttreten des Bundesgesetzes BGBl. I Nr. 104/2010 geltenden Fassung sind auf vor Inkrafttreten des Bundesgesetzes BGBl. I Nr. 104/2010 begangene Finanzvergehen weiterhin
  anzuwenden.“ In Kraft getreten ist es am 1. Jänner 2011.
* **§ 265 Abs 1w:** „§ 29 in der Fassung des Bundesgesetzes BGBl. I Nr. 65/2014 ist auf Selbstanzeigen, die nach dem 30. September 2014 erstattet werden, anzuwenden.“

Dieses Modul ist die gemeinsame Stelle für alle Module zum FinStrG: Fassungstage der §§ 1 bis 194e, Übergangsregeln des § 265 und der Günstigkeitsvergleich. Wer eine Strafe berechnet, fragt `anzuwendendesRecht`.

## Rechtsprechung

Abfragen am 23. Dezember 2026: ‚FinStrG § 4‘ bei OGH, VwGH und VfGH (VfGH ein Treffer), im Volltext ‚§ 4 Abs 2 FinStrG UND Gesamtauswirkung‘ (Justiz 49, VwGH 11 Treffer). Die Entscheidungen des Bundesfinanzgerichts sind nicht durchsucht.

* **OGH RS0119085:** »Beim Günstigkeitsvergleich (§ 4 Abs 2 zweiter Halbsatz FinStrG) sind nicht isoliert einzelne Sanktionselemente des Tatzeitrechts und des im Urteilszeitpunkt geltenden Rechts einander gegenüberzustellen. Vielmehr ist zu
  prüfen, welches Gesetz in seiner Gesamtauswirkung für den Täter günstiger wäre.« Deshalb ist die Günstigkeit eine Eingabe und wird nicht aus Einzelwerten berechnet.
* **OGH RS0086016:** »§ 4 Abs 1 und 2 FinStrG stellt nur auf die Änderung finanzstrafrechtlicher Vorschriften ab und kommt daher bei Gesetzesänderungen im außerstrafrechtlichen Bereich der Abgabenfestsetzung nicht zum Tragen.« Ebenso OGH
  RS0132285 und VwGH Ra 2021/01/0026. Eine später gesenkte Steuer hilft dem Täter also nicht.
* **OGH RS0085934:** Verglichen werden Tatbestandsmerkmale und Strafbestimmungen, nicht Zuständigkeit und Verfahren (ergangen zur Übergangsregel Art VII § 2 BGBl. Nr. 335/1975, nicht zu § 4 Abs 2). **VwGH 2002/16/0149:** »Die Verjährung zählt zu den Strafaufhebungsgründen.« Sie wird mit verglichen.
* **VwGH Ra 2021/01/0026:** § 265 Abs 1p macht das Recht der Tatzeit kraft Gesetzes auch zum Recht der Entscheidung; ein Vergleich findet insoweit nicht statt.
* Recht, das nur zwischen Tat und Entscheidung galt, bleibt außer Betracht (OGH 16 Os 62/91, 14 Os 62/00). Das Modell kennt deshalb nur zwei Rechtslagen.

## Befunde

* **Bei Gleichstand gilt nach § 4 Abs 2 das alte Recht, nach dem StGB das neue** (`gleichstand_anders_als_stgb`): § 4 Abs 2 verlangt, dass das spätere Recht günstiger ist; nach § 61 StGB genügt es, dass das frühere nicht günstiger war. Das folgt aus
  dem Wortlaut; eine Entscheidung zum Gleichstand nach § 4 Abs 2 ist nicht gefunden. Die Übergangsregeln der Novellen 1975 und 1985 stellen anders als § 4 Abs 2 darauf ab, ob das alte Recht günstiger war; dort gilt der Satz nicht.
* **Fällt die Strafdrohung bis zur Entscheidung weg, darf nicht mehr gestraft werden** (`strafdrohung_weggefallen`), außer § 265 lässt die alte Fassung weiter gelten (`fortgeltung_haelt_strafbarkeit`).
* **Die Fortgeltung geht dem Vergleich vor** (`fortgeltung_schlaegt_guenstigkeit`), auch wenn das neue Recht günstiger wäre.

## Nicht modelliert

* Die Übergangsregeln der Novellen 1975 und 1985 (BGBl. Nr. 335/1975 und 571/1985), § 265 Abs 2g und die Fassungstage der §§ 220 bis 265: Sie kommen mit den Paketen zu diesen Bestimmungen hierher.
* Wann eine Tat begangen ist, die sich über mehrere Rechtslagen erstreckt.
* Ob ein Recht in der Gesamtauswirkung günstiger ist, sowie der Fall, dass der Verfassungsgerichtshof eine Abgabenpflicht rückwirkend beseitigt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 265 Abs 1h, 1p, 1w FinStrG (Tatzeitrecht, Günstigkeitsvergleich, Fortgeltung alter Fassungen), OGH RS0119085, RS0086016, RS0085934, VwGH 2002/16/0149, Ra 2021/01/0026 | `recht_drei_faelle`, `gleichstand_anders_als_stgb`, `fortgeltung_grenztage`, `strafdrohung_weggefallen`

namespace AustrianLawLean.FinStrG.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StGB.UebergangUrteilsregel (Recht Guenstigkeit rechtNachGuenstigkeit)

/-! ## Fassungstage der §§ 1 bis 194e -/

/-- Novellen, die §§ 1 bis 219 geändert haben und deren Tag die Module brauchen. -/
inductive Novelle where
  /-- BGBl. Nr. 681/1994: Abgaben der Europäischen Union, Zollgebiet. -/
  | eu1995
  /-- § 5 Abs 2: Auslandstaten österreichischer Staatsangehöriger (`NOR12057360`). -/
  | staatsangehoerige1999
  /-- § 7 Abs 3: Jugendliche unter 19 (`NOR12049659`). -/
  | unter19
  /-- § 7 Abs 3: wieder unter 18 (`NOR40032066`). -/
  | unter18
  /-- BGBl. I Nr. 161/2005: Verbände (§ 1 Abs 2). -/
  | verbaende2005
  /-- BGBl. I Nr. 44/2007: Auslieferung auch nach Bundesgesetzen (§ 5 Abs 3). -/
  | auslieferung2008
  /-- BGBl. I Nr. 54/2010 und 104/2010: Verbrechen, Wettgebühren, fremde Verbrauchsteuern, Staatsanwaltschaft. -/
  | novelle2011
  /-- BGBl. I Nr. 14/2013: Bundesfinanzgericht (§ 14 Abs 3). -/
  | bundesfinanzgericht2014
  /-- BGBl. I Nr. 118/2015: grobe Fahrlässigkeit (§ 8 Abs 3, § 9). -/
  | grobeFahrlaessigkeit2016
  /-- BGBl. I Nr. 62/2019: grenzüberschreitender Umsatzsteuerbetrug (§ 2 Abs 1 lit d, § 40), höhere Freiheitsstrafen (§§ 33, 35, 37, 39), Wegfall der Gewerbsmäßigkeit (§ 38). -/
  | umsatzsteuerbetrug2019
  /-- BGBl. I Nr. 144/2001: Mindestgeldstrafe in Euro (§ 16). -/
  | euro2002
  /-- BGBl. I Nr. 57/2004: Zehntel als Untergrenze, zwei Jahre Ersatzfreiheitsstrafe, Nebendelikte des StGB (§§ 16, 20, 22, 23, 31). -/
  | novelle2004
  /-- BGBl. I Nr. 99/2007: Mindestgeldstrafe 20 Euro (§ 16). -/
  | mindestgeldstrafe2007
  /-- § 26 Abs 3 und § 31 Abs 2 (Finanzordnungswidrigkeit nach § 49b). -/
  | milderung2018
  /-- § 31 Abs 2: zehn Jahre bei schwerem Abgabenbetrug und Umsatzsteuerbetrug. -/
  | verjaehrung2023
  /-- BGBl. I Nr. 105/2014: andere Ausschlüsse beim Verkürzungszuschlag (§ 30a Abs 5 und 9). -/
  | zuschlag2014
  /-- BGBl. I Nr. 107/2024: §§ 22 Abs 3, 30a, 31 Abs 2, 35 Abs 5, 51b. -/
  | novelle2024
  /-- BGBl. I Nr. 98/2025: höherer Verkürzungszuschlag (§ 30a), zu Unrecht erklärte Verluste (§§ 33, 34), § 51a. -/
  | zuschlag2026
  /-- BGBl. I Nr. 112/2012: §§ 38, 38a, 39, 48b, 51. -/
  | novelle2012
  /-- BGBl. I Nr. 14/2013: Die Verkürzung ist mit Bekanntgabe des Bescheides bewirkt (§ 33 Abs 3 lit a und c). -/
  | bescheid2013
  /-- BGBl. I Nr. 163/2015: Beim Monopolrückfall wird nur noch die Geldstrafe geschärft (§ 47). -/
  | rueckfall2015
  /-- BGBl. I Nr. 163/2015: Schmuggel nach dem Zollkodex der Union (§ 35). -/
  | zollgebiet2016
  /-- BGBl. I Nr. 77/2016: länderbezogener Bericht (§ 49b). -/
  | laenderbericht2016
  /-- BGBl. I Nr. 91/2019: Aufzeichnungen nach § 18 Abs 11 und 12 UStG (§ 49d). -/
  | plattformen2020
  /-- BGBl. I Nr. 91/2019: EU-Meldepflichtgesetz (§ 49c). -/
  | meldepflicht2020
  /-- BGBl. I Nr. 227/2021: Barmittelverkehr (§ 48b). -/
  | barmittel2021
  /-- BGBl. I Nr. 106/2023: Aufzeichnungen der Zahlungsdienstleister (§ 49e). -/
  | zahlungsdienstleister2024
  /-- BGBl. I Nr. 62/2026: tabakverwandte Produkte, Waren nach dem Tabakmonopolgesetz, § 26 Abs 3 Z 2 UStG (§§ 35, 43, 44, 46). -/
  | tabakprodukte2027
  /-- BGBl. I Nr. 85/2008: unterlassene Schenkungsmeldung (§ 49a Abs 1 und 2). -/
  | schenkungsmeldung2008
  /-- BGBl. I Nr. 155/2013: Übersetzungshilfe (§ 57 Abs 3 bis 4a). -/
  | uebersetzung2013
  /-- BGBl. I Nr. 32/2018: Datenschutz (§§ 57a bis 57d). -/
  | datenschutz2018
  /-- BGBl. I Nr. 91/2019: Datenschutzbeschwerde (§ 57e). -/
  | datenschutzbeschwerde2019
  /-- BGBl. I Nr. 104/2019 und 99/2020: Amt für Betrugsbekämpfung und Zollamt Österreich (§§ 53, 56b, 58, 59, 64, 65, 67, 69, 70). -/
  | organisation2021
  /-- BGBl. I Nr. 108/2022: Niederschrift neben der Aufnahme (§ 56a). -/
  | aufnahme2022
  /-- BGBl. I Nr. 50/2025: Geheimhaltung statt Amtsverschwiegenheit (§§ 57a, 74a, 74b). -/
  | geheimhaltung2025
  /-- BGBl. I Nr. 34/2024: Verzicht auf den Verteidiger nur nach Hinweis auf die Folgen, Zuwarten bei Festgenommenen (§§ 77, 84, 85). -/
  | verteidiger2024
  /-- BGBl. Nr. 571/1985: Verwertungsverbot (§ 98 Abs 4). -/
  | verwertungsverbot1986
  /-- BGBl. I Nr. 161/2005: Auskünfte über Postsendungen (§ 99 Abs 4). -/
  | postauskunft2006
  /-- BGBl. I Nr. 85/2008: Verweis auf § 84 Abs 4 im Verwertungsverbot (§ 98 Abs 4). -/
  | verweis2008
  /-- BGBl. I Nr. 118/2015: Daten aus dem Strafverfahren nach der StPO (§ 98 Abs 5). -/
  | datenAusStpo2015
  /-- BGBl. I Nr. 43/2026: Vorsitzender eines Spruchsenates bei Auskünften (§ 99 Abs 3a und 6). -/
  | auskunft2026
  /-- BGBl. I Nr. 118/2015: neue Fassung der Amtshilfe (§ 120 Abs 1 und 2), Einsicht in Daten der Sicherheitsbehörden (Abs 3). Derselbe Tag wie `grobeFahrlaessigkeit2016`. -/
  | amtshilfe2016
  /-- § 125 Abs 2: Obergrenze 10 000 Euro nach einer Unzuständigkeit des Spruchsenates (`NOR40224329`). -/
  | senatsgrenze2020
  /-- § 127 Abs 1: Dolmetscher auch bei hochgradiger Sprachbehinderung statt „stumm“ (`NOR40267249`). -/
  | sprachbehindert2025
  /-- § 127 Abs 1: Dolmetscher auch für Gehörlose und hochgradig Hörbehinderte (`NOR12057323`). -/
  | gehoerlos1999
  /-- BGBl. I Nr. 13/2014: neue Fassung der mündlichen Verhandlung vor dem Bundesfinanzgericht (§ 160). -/
  | bfgVerhandlung2014
  /-- BGBl. I Nr. 94/2021: Europäische Staatsanwaltschaft (§ 195 Abs 1). -/
  | eusta2021
  deriving DecidableEq, Repr

/-- Tag des Inkrafttretens der Novelle für §§ 1 bis 219. -/
def Novelle.inkraft : Novelle → Datum
  | .eu1995 => ⟨1995, 1, 1⟩
  | .staatsangehoerige1999 => ⟨1999, 1, 13⟩
  | .unter19 => ⟨1989, 1, 1⟩
  | .unter18 => ⟨2002, 6, 26⟩
  | .verbaende2005 => ⟨2005, 12, 31⟩
  | .auslieferung2008 => ⟨2008, 1, 1⟩
  | .novelle2011 => ⟨2011, 1, 1⟩
  | .bundesfinanzgericht2014 => ⟨2014, 1, 1⟩
  | .grobeFahrlaessigkeit2016 => ⟨2016, 1, 1⟩
  | .umsatzsteuerbetrug2019 => ⟨2019, 7, 23⟩
  | .euro2002 => ⟨2002, 1, 1⟩
  | .novelle2004 => ⟨2004, 6, 5⟩
  | .mindestgeldstrafe2007 => ⟨2007, 12, 29⟩
  | .milderung2018 => ⟨2018, 8, 15⟩
  | .verjaehrung2023 => ⟨2023, 7, 22⟩
  | .zuschlag2014 => ⟨2014, 12, 30⟩
  | .novelle2024 => ⟨2024, 7, 20⟩
  | .zuschlag2026 => ⟨2026, 1, 1⟩
  | .novelle2012 => ⟨2012, 12, 15⟩
  | .bescheid2013 => ⟨2013, 1, 12⟩
  | .rueckfall2015 => ⟨2015, 12, 29⟩
  | .zollgebiet2016 => ⟨2016, 5, 1⟩
  | .laenderbericht2016 => ⟨2016, 8, 2⟩
  | .plattformen2020 => ⟨2020, 1, 1⟩
  | .meldepflicht2020 => ⟨2020, 7, 1⟩
  | .barmittel2021 => ⟨2021, 12, 31⟩
  | .zahlungsdienstleister2024 => ⟨2024, 1, 1⟩
  | .tabakprodukte2027 => ⟨2027, 1, 1⟩
  | .schenkungsmeldung2008 => ⟨2008, 8, 1⟩
  | .uebersetzung2013 => ⟨2013, 8, 1⟩
  | .datenschutz2018 => ⟨2018, 5, 25⟩
  | .datenschutzbeschwerde2019 => ⟨2019, 10, 23⟩
  | .organisation2021 => ⟨2021, 1, 1⟩
  | .aufnahme2022 => ⟨2022, 7, 20⟩
  | .geheimhaltung2025 => ⟨2025, 9, 1⟩
  | .verteidiger2024 => ⟨2024, 4, 18⟩
  | .verwertungsverbot1986 => ⟨1986, 1, 1⟩
  | .postauskunft2006 => ⟨2006, 1, 1⟩
  | .verweis2008 => ⟨2008, 6, 27⟩
  | .datenAusStpo2015 => ⟨2015, 8, 15⟩
  | .auskunft2026 => ⟨2026, 7, 1⟩
  | .amtshilfe2016 => ⟨2016, 1, 1⟩
  | .senatsgrenze2020 => ⟨2020, 8, 7⟩
  | .sprachbehindert2025 => ⟨2025, 1, 1⟩
  | .gehoerlos1999 => ⟨1999, 8, 18⟩
  | .bfgVerhandlung2014 => ⟨2014, 3, 1⟩
  | .eusta2021 => ⟨2021, 5, 29⟩

/-- Gilt die Novelle am Tag `tag` schon? -/
def seit (n : Novelle) (tag : Datum) : Bool := !Datum.lt tag n.inkraft

/-- Antwort nur für Tage seit 1. Jänner 2008, dem Inkrafttreten der neuen Strafprozessordnung; davor `none` (nicht gerechnet). -/
def nurSeit2008 {α : Type} (tag : Datum) (antwort : α) : Option α := if seit .auslieferung2008 tag then some antwort else none

/-- Grenztag 1. Jänner 2008. -/
theorem nur_seit_2008_grenztag : nurSeit2008 ⟨2008, 1, 1⟩ true = some true ∧ nurSeit2008 ⟨2007, 12, 31⟩ true = none := by
  decide

/-- Grenztage: Am Tag des Inkrafttretens gilt jede Novelle, am Tag davor nicht. -/
theorem novellen_grenztage :
    seit .eu1995 ⟨1995, 1, 1⟩ = true ∧ seit .eu1995 ⟨1994, 12, 31⟩ = false ∧
    seit .staatsangehoerige1999 ⟨1999, 1, 13⟩ = true ∧ seit .staatsangehoerige1999 ⟨1999, 1, 12⟩ = false ∧
    seit .unter19 ⟨1989, 1, 1⟩ = true ∧ seit .unter19 ⟨1988, 12, 31⟩ = false ∧
    seit .unter18 ⟨2002, 6, 26⟩ = true ∧ seit .unter18 ⟨2002, 6, 25⟩ = false ∧
    seit .verbaende2005 ⟨2005, 12, 31⟩ = true ∧ seit .verbaende2005 ⟨2005, 12, 30⟩ = false ∧
    seit .auslieferung2008 ⟨2008, 1, 1⟩ = true ∧ seit .auslieferung2008 ⟨2007, 12, 31⟩ = false ∧
    seit .novelle2011 ⟨2011, 1, 1⟩ = true ∧ seit .novelle2011 ⟨2010, 12, 31⟩ = false ∧
    seit .bundesfinanzgericht2014 ⟨2014, 1, 1⟩ = true ∧ seit .bundesfinanzgericht2014 ⟨2013, 12, 31⟩ = false ∧
    seit .grobeFahrlaessigkeit2016 ⟨2016, 1, 1⟩ = true ∧ seit .grobeFahrlaessigkeit2016 ⟨2015, 12, 31⟩ = false ∧
    seit .umsatzsteuerbetrug2019 ⟨2019, 7, 23⟩ = true ∧ seit .umsatzsteuerbetrug2019 ⟨2019, 7, 22⟩ = false ∧
    seit .euro2002 ⟨2002, 1, 1⟩ = true ∧ seit .euro2002 ⟨2001, 12, 31⟩ = false ∧
    seit .novelle2004 ⟨2004, 6, 5⟩ = true ∧ seit .novelle2004 ⟨2004, 6, 4⟩ = false ∧
    seit .mindestgeldstrafe2007 ⟨2007, 12, 29⟩ = true ∧ seit .mindestgeldstrafe2007 ⟨2007, 12, 28⟩ = false ∧
    seit .milderung2018 ⟨2018, 8, 15⟩ = true ∧ seit .milderung2018 ⟨2018, 8, 14⟩ = false ∧
    seit .verjaehrung2023 ⟨2023, 7, 22⟩ = true ∧ seit .verjaehrung2023 ⟨2023, 7, 21⟩ = false ∧
    seit .zuschlag2014 ⟨2014, 12, 30⟩ = true ∧ seit .zuschlag2014 ⟨2014, 12, 29⟩ = false ∧
    seit .novelle2024 ⟨2024, 7, 20⟩ = true ∧ seit .novelle2024 ⟨2024, 7, 19⟩ = false ∧
    seit .zuschlag2026 ⟨2026, 1, 1⟩ = true ∧ seit .zuschlag2026 ⟨2025, 12, 31⟩ = false ∧
    seit .novelle2012 ⟨2012, 12, 15⟩ = true ∧ seit .novelle2012 ⟨2012, 12, 14⟩ = false ∧
    seit .bescheid2013 ⟨2013, 1, 12⟩ = true ∧ seit .bescheid2013 ⟨2013, 1, 11⟩ = false ∧
    seit .rueckfall2015 ⟨2015, 12, 29⟩ = true ∧ seit .rueckfall2015 ⟨2015, 12, 28⟩ = false ∧
    seit .zollgebiet2016 ⟨2016, 5, 1⟩ = true ∧ seit .zollgebiet2016 ⟨2016, 4, 30⟩ = false ∧
    seit .laenderbericht2016 ⟨2016, 8, 2⟩ = true ∧ seit .laenderbericht2016 ⟨2016, 8, 1⟩ = false ∧
    seit .plattformen2020 ⟨2020, 1, 1⟩ = true ∧ seit .plattformen2020 ⟨2019, 12, 31⟩ = false ∧
    seit .meldepflicht2020 ⟨2020, 7, 1⟩ = true ∧ seit .meldepflicht2020 ⟨2020, 6, 30⟩ = false ∧
    seit .barmittel2021 ⟨2021, 12, 31⟩ = true ∧ seit .barmittel2021 ⟨2021, 12, 30⟩ = false ∧
    seit .zahlungsdienstleister2024 ⟨2024, 1, 1⟩ = true ∧ seit .zahlungsdienstleister2024 ⟨2023, 12, 31⟩ = false ∧
    seit .tabakprodukte2027 ⟨2027, 1, 1⟩ = true ∧ seit .tabakprodukte2027 ⟨2026, 12, 31⟩ = false ∧
    seit .schenkungsmeldung2008 ⟨2008, 8, 1⟩ = true ∧ seit .schenkungsmeldung2008 ⟨2008, 7, 31⟩ = false := by
  decide +kernel

/-- Grenztage der Novellen, die nur §§ 53 bis 88 betreffen. -/
theorem novellen_grenztage_verfahren :
    seit .uebersetzung2013 ⟨2013, 8, 1⟩ = true ∧ seit .uebersetzung2013 ⟨2013, 7, 31⟩ = false ∧
    seit .datenschutz2018 ⟨2018, 5, 25⟩ = true ∧ seit .datenschutz2018 ⟨2018, 5, 24⟩ = false ∧
    seit .datenschutzbeschwerde2019 ⟨2019, 10, 23⟩ = true ∧ seit .datenschutzbeschwerde2019 ⟨2019, 10, 22⟩ = false ∧
    seit .organisation2021 ⟨2021, 1, 1⟩ = true ∧ seit .organisation2021 ⟨2020, 12, 31⟩ = false ∧
    seit .aufnahme2022 ⟨2022, 7, 20⟩ = true ∧ seit .aufnahme2022 ⟨2022, 7, 19⟩ = false ∧
    seit .geheimhaltung2025 ⟨2025, 9, 1⟩ = true ∧ seit .geheimhaltung2025 ⟨2025, 8, 31⟩ = false ∧
    seit .verteidiger2024 ⟨2024, 4, 18⟩ = true ∧ seit .verteidiger2024 ⟨2024, 4, 17⟩ = false := by
  decide +kernel

/-- Grenztage der Novellen, die nur §§ 98 bis 114 betreffen. -/
theorem novellen_grenztage_beweise :
    seit .verwertungsverbot1986 ⟨1986, 1, 1⟩ = true ∧ seit .verwertungsverbot1986 ⟨1985, 12, 31⟩ = false ∧
    seit .postauskunft2006 ⟨2006, 1, 1⟩ = true ∧ seit .postauskunft2006 ⟨2005, 12, 31⟩ = false ∧
    seit .verweis2008 ⟨2008, 6, 27⟩ = true ∧ seit .verweis2008 ⟨2008, 6, 26⟩ = false ∧
    seit .datenAusStpo2015 ⟨2015, 8, 15⟩ = true ∧ seit .datenAusStpo2015 ⟨2015, 8, 14⟩ = false ∧
    seit .auskunft2026 ⟨2026, 7, 1⟩ = true ∧ seit .auskunft2026 ⟨2026, 6, 30⟩ = false := by
  decide +kernel

/-- Grenztage der Novellen, die nur §§ 115 bis 142 betreffen. -/
theorem novellen_grenztage_erkenntnis :
    seit .amtshilfe2016 ⟨2016, 1, 1⟩ = true ∧ seit .amtshilfe2016 ⟨2015, 12, 31⟩ = false ∧
    seit .senatsgrenze2020 ⟨2020, 8, 7⟩ = true ∧ seit .senatsgrenze2020 ⟨2020, 8, 6⟩ = false ∧
    seit .sprachbehindert2025 ⟨2025, 1, 1⟩ = true ∧ seit .sprachbehindert2025 ⟨2024, 12, 31⟩ = false ∧
    seit .gehoerlos1999 ⟨1999, 8, 18⟩ = true ∧ seit .gehoerlos1999 ⟨1999, 8, 17⟩ = false := by
  decide +kernel

/-- Grenztag für das Beschwerdeverfahren (§ 160). -/
theorem novellen_grenztag_bfg : seit .bfgVerhandlung2014 ⟨2014, 3, 1⟩ = true ∧ seit .bfgVerhandlung2014 ⟨2014, 2, 28⟩ = false := by
  decide +kernel

/-- Grenztag für das gerichtliche Verfahren (§ 195). -/
theorem novellen_grenztag_eusta : seit .eusta2021 ⟨2021, 5, 29⟩ = true ∧ seit .eusta2021 ⟨2021, 5, 28⟩ = false := by
  decide +kernel

/-! ## Fortgeltung alter Fassungen (§ 265) -/

/-- Bestimmungen, für die § 265 die alte Fassung auf alte Taten weiter anwendet; `andere` für alle übrigen. -/
inductive Bestimmung where
  | p28Abs1 | p38 | p39 | p40 | p44 | andere
  deriving DecidableEq, Repr

/-- § 265 Abs 1h und 1p: Ist auf eine Tat dieses Tages die alte Fassung kraft Gesetzes weiter anzuwenden? -/
def fortgeltung (b : Bestimmung) (tat : Datum) : Bool :=
  match b with
  | .p28Abs1 => Datum.lt tat ⟨2005, 12, 31⟩
  | .p38 | .p39 | .p40 | .p44 => Datum.lt tat ⟨2011, 1, 1⟩
  | .andere => false

/-- Grenztage der Fortgeltung: 30. und 31. Dezember 2005 bei § 28 Abs 1, 31. Dezember 2010 und 1. Jänner 2011 bei den §§ 38, 39, 40 und 44. -/
theorem fortgeltung_grenztage :
    fortgeltung .p28Abs1 ⟨2005, 12, 30⟩ = true ∧ fortgeltung .p28Abs1 ⟨2005, 12, 31⟩ = false ∧
    fortgeltung .p38 ⟨2010, 12, 31⟩ = true ∧ fortgeltung .p38 ⟨2011, 1, 1⟩ = false ∧
    fortgeltung .p39 ⟨2010, 12, 31⟩ = true ∧ fortgeltung .p39 ⟨2011, 1, 1⟩ = false ∧
    fortgeltung .p40 ⟨2010, 12, 31⟩ = true ∧ fortgeltung .p40 ⟨2011, 1, 1⟩ = false ∧
    fortgeltung .p44 ⟨2010, 12, 31⟩ = true ∧ fortgeltung .p44 ⟨2011, 1, 1⟩ = false ∧
    fortgeltung .andere ⟨2005, 12, 30⟩ = false := by
  decide +kernel

/-- § 265 Abs 1w: Auf welche Fassung des § 29 kommt es bei einer Selbstanzeige dieses Tages an? Maßgebend ist der Tag der Selbstanzeige, nicht der Tat. `neues` ist die Fassung BGBl. I Nr. 65/2014. -/
def fassungSelbstanzeige (erstattet : Datum) : Recht := if Datum.lt ⟨2014, 9, 30⟩ erstattet then .neues else .altes

/-- Grenztage: Selbstanzeige am 30. September 2014 nach der alten, am 1. Oktober 2014 nach der neuen Fassung. -/
theorem fassung_selbstanzeige_grenztage :
    fassungSelbstanzeige ⟨2014, 9, 30⟩ = .altes ∧ fassungSelbstanzeige ⟨2014, 10, 1⟩ = .neues := by
  decide +kernel

/-! ## Der Günstigkeitsvergleich (§ 4 Abs 2) -/

/-- § 4 Abs 2 für sich: `guenstiger` ist die Wertung, ob das Recht zur Zeit der Entscheidung erster Instanz in seiner Gesamtauswirkung für den Täter günstiger ist. `altes` heißt Recht der Tatzeit, `none`: Die Wertung ist offen. -/
def rechtNachParagraph4 (guenstiger : Wertung) : Option Recht :=
  match guenstiger with
  | .ja => some .neues
  | .nein => some .altes
  | .offen => none

/-- § 4 Abs 2 mit § 265 Abs 1h und 1p: Welches Recht gilt für eine Tat vom Tag `tat` bei der Bestimmung `b`? Zuerst die Fortgeltung, dann der Vergleich. -/
def anzuwendendesRecht (b : Bestimmung) (tat : Datum) (guenstiger : Wertung) : Option Recht :=
  if fortgeltung b tat then some .altes else rechtNachParagraph4 guenstiger

/-- Ausgewiesen (Fälle der Definition): günstiger, nicht günstiger, nicht entschieden. -/
theorem recht_drei_faelle :
    anzuwendendesRecht .p39 ⟨2012, 5, 1⟩ .ja = some .neues ∧ anzuwendendesRecht .p39 ⟨2012, 5, 1⟩ .nein = some .altes ∧
    anzuwendendesRecht .p39 ⟨2012, 5, 1⟩ .offen = none := by
  decide +kernel

/-- **Satz (§ 265 Abs 1h, 1p):** Gilt die alte Fassung kraft Gesetzes weiter, kommt es auf die Günstigkeit nicht an. -/
theorem fortgeltung_schlaegt_guenstigkeit (b : Bestimmung) (tat : Datum) (h : fortgeltung b tat = true) (g : Wertung) : anzuwendendesRecht b tat g = some .altes := by
  simp [anzuwendendesRecht, h]

/-- Die beiden Rechtslagen sind in der Gesamtauswirkung gleich: So liest § 4 Abs 2 FinStrG den Gleichstand (das spätere Recht ist nicht günstiger). -/
def gleichstandFinStrG : Wertung := .nein

/-- So liest § 61 StGB den Gleichstand (das frühere Recht ist nicht günstiger). -/
def gleichstandStGB : Guenstigkeit := .neuesRechtMindestensGleichguenstig

/-- Ausgewiesen (folgt aus den beiden Definitionen davor), **Befund:** Bei Gleichstand gilt nach § 4 Abs 2 FinStrG das Recht der Tatzeit, nach § 61 StGB das spätere Recht. -/
theorem gleichstand_anders_als_stgb :
    rechtNachParagraph4 gleichstandFinStrG = some .altes ∧ rechtNachGuenstigkeit gleichstandStGB = .neues := by
  decide

/-! ## Darf überhaupt gestraft werden? (§ 4 Abs 1 und 2) -/

/-- § 4 Abs 1 und 2: Darf eine Strafe verhängt werden? Die Tat muss zur Tatzeit mit Strafe bedroht gewesen sein. War sie es bei der Entscheidung nicht mehr, ist dieses Recht günstiger, außer die alte Fassung gilt nach § 265 weiter. -/
def strafeZulaessig (b : Bestimmung) (tat : Datum) (bedrohtZurTatzeit bedrohtBeiEntscheidung : Wertung) : Wertung :=
  if fortgeltung b tat then bedrohtZurTatzeit else Wertung.und bedrohtZurTatzeit bedrohtBeiEntscheidung

/-- **Satz (§ 4 Abs 1):** War die Tat zur Zeit ihrer Begehung nicht mit Strafe bedroht, darf nie gestraft werden, was auch immer später gilt. -/
theorem ohne_drohung_zur_tatzeit (b : Bestimmung) (tat : Datum) (e : Wertung) : strafeZulaessig b tat .nein e = .nein := by
  unfold strafeZulaessig
  split <;> cases e <;> rfl

/-- **Satz (§ 4 Abs 2):** Ist die Strafdrohung bei der Entscheidung weggefallen und gilt die alte Fassung nicht weiter, darf nicht gestraft werden. -/
theorem strafdrohung_weggefallen (b : Bestimmung) (tat : Datum) (h : fortgeltung b tat = false) (t : Wertung) : strafeZulaessig b tat t .nein = .nein := by
  cases t <;> simp [strafeZulaessig, h, Wertung.und]

/-- Gilt die alte Fassung weiter, bleibt die Tat strafbar, auch wenn das neue Recht sie nicht mehr bedroht; einen Tag später nicht mehr. -/
theorem fortgeltung_haelt_strafbarkeit :
    strafeZulaessig .p44 ⟨2010, 12, 31⟩ .ja .nein = .ja ∧ strafeZulaessig .p44 ⟨2011, 1, 1⟩ .ja .nein = .nein ∧
    strafeZulaessig .p44 ⟨2011, 1, 1⟩ .ja .ja = .ja ∧ strafeZulaessig .andere ⟨2020, 1, 1⟩ .ja .offen = .offen := by
  decide +kernel

end AustrianLawLean.FinStrG.Geltung
