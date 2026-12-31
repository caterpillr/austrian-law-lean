import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BgldHKG.Strafen

/-!
# Burgenland: Registrierung mittelgroßer Feuerungsanlagen (§§ 3, 44, 45, 51 Bgld. Heizungs- und Klimaanlagengesetz)

§ 2 Abs 3, § 3 Z 7 und 35, § 44, § 45 Abs 1, 4 und 5, § 51 Abs 1 Z 36. Fassung: RIS, Gesamtfassung am 29. Dezember 2026
(Gesetzesnummer 20001217): § 3 `LBG40029803` (seit 24. November 2026), § 44 `LBG40020933` (seit 1. Juli 2019), § 45
`LBG40024977` (seit 29. September 2022), davor `LBG40020934` (1. Juli 2019 bis 28. September 2022), § 51 `LBG40023971`
(seit 29. September 2021).

Zitate (wörtlich, gekürzt mit […]):
* **§ 2 Abs 3** (`LBG40024973`): „die nach gewerberechtlichen, abfallrechtlichen oder elektrizitätsrechtlichen Vorschriften des Bundes einer Genehmigung unterliegen, beschränkt sich der Anwendungsbereich auf die Bestimmungen über das Inverkehrbringen von Feuerungsanlagen bis 400 kW Nennwärmeleistung und die Überprüfung von Heizungsanlagen.“
* **§ 3 Z 35** (`LBG40029803`): „mittelgroße Feuerungsanlage: Feuerungsanlage mit einer Brennstoffwärmeleistung von mindestens 1 MW und weniger als 50 MW, unabhängig von der Art des verwendeten Brennstoffs“
* **§ 3 Z 7** (`LBG40029803`): „bestehende mittelgroße Feuerungsanlage: eine mittelgroße Feuerungsanlage, die vor dem 20. Dezember 2018 in Betrieb genommen wurde“
* **§ 44** (`LBG40020933`): „Eine aus zwei oder mehreren neuen mittelgroßen Feuerungsanlagen oder Blockheizkraftwerken gebildete Kombination gilt als eine mittelgroße Feuerungsanlage und werden für die Berechnung der gesamten Brennstoffwärmeleistung der Anlage ihre Brennstoffwärmeleistungen addiert“
* **§ 45 Abs 1** (`LBG40024977`): „Neue mittelgroße Feuerungsanlagen sind vor Inbetriebnahme von der Betreiberin oder dem Betreiber mittels Anlagendatenblatt im Onlineregister unter www.edm.gv.at zu registrieren. Jede geplante Änderung einer bestehenden mittelgroßen Feuerungsanlage ist innerhalb von vier Wochen ab Änderung in diesem Onlineregister zu registrieren.“
* **§ 45 Abs 1 alte Fassung** (`LBG40020934`): „hat diese sowie jede geplante Änderung der Anlage innerhalb von vier Wochen ab Inbetriebnahme sowie ab Änderung mittels Anlagedatenblatt im Onlineregister unter www.edm.gv.at zu registrieren.“
* **§ 45 Abs 4** (`LBG40024977`): „Bestehende mittelgroße Feuerungsanlagen mit einer Brennstoffwärmeleistung von mehr als 5 MW sind von der Betreiberin oder dem Betreiber bis 31. Dezember 2023 zu registrieren.“
* **§ 45 Abs 5** (`LBG40024977`): „Eine Registrierung nach Abs. 1 ist nicht erforderlich, wenn die Anlage bereits aufgrund einer bundesrechtlichen Verpflichtung registriert worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 45 gilt seit 1. Juli 2019. Für neue Anlagen, die ab dem 29. September 2022 in Betrieb gehen, gilt die Registrierung
vor Inbetriebnahme, für frühere die alte Frist von vier Wochen danach. Anlagen mit Inbetriebnahme vor dem 1. Juli 2019
gibt das Modell als nicht geregelt aus (`none`). Eine eigene Übergangsbestimmung zum Wechsel hat das Modell nicht
gefunden (§ 56 Abs 7 nennt nur das Inkrafttreten).

Die Novelle LGBl. Nr. 79/2026 (in Kraft seit 24. November 2026) hat § 3 neu kundgemacht; § 3 Z 7 und 35 lauten in
`LBG40024974` und `LBG40029803` gleich.

## Rechtsprechung

Am 28. Dezember 2026 nach dem Titel des Gesetzes abgefragt (Verwaltungsgerichtshof, Verfassungsgerichtshof,
Landesverwaltungsgerichte): kein Rechtssatz unter diesem Gesetz. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Bundesrechtlich genehmigte Anlagen sind nicht erfasst.** Braucht die Anlage eine Genehmigung nach Gewerbe-, Abfall- oder
  Elektrizitätsrecht des Bundes, gilt die Registrierung nach § 45 nicht (§ 2 Abs 3, `bundesgenehmigt_nicht_erfasst`). Für
  Tage vor dem 29. September 2022 ist die frühere Fassung des § 2 Abs 3 nicht geprüft; das Modell antwortet auch dort
  `none`.
* **Vor statt nach der Inbetriebnahme.** Bis 28. September 2022 reichte die Registrierung vier Wochen nach der
  Inbetriebnahme, seit 29. September 2022 muss sie davor geschehen (`neue_fristwechsel`).
* **Änderung einer neuen Anlage.** Die geltende Fassung nennt bei Änderungen nur noch die bestehende Anlage, die § 3 Z 7
  als Anlage mit Inbetriebnahme vor dem 20. Dezember 2018 festlegt. Für eine geplante Änderung einer neueren Anlage
  ordnet der Wortlaut keine Registrierung an (`aenderung_neue_anlage_nicht_geregelt`); die alte Fassung tat es. Eine
  Gegenlesart versteht „bestehenden“ hier als jede schon betriebene Anlage.
* **Zwei kleine Anlagen werden nicht zusammengezählt.** § 44 addiert nur Anlagen, die selbst schon mittelgroß sind
  (mindestens 1 MW), und nur neue (`zwei_kleine_bleiben_klein`). Für Blockheizkraftwerke nimmt das Modell dieselbe
  Schwelle an (Lesart).

## Nicht modelliert

* § 45 Abs 2 (Angaben bei der Registrierung) und Abs 3 (Berichtigung), §§ 46 und 47 (Betreiberpflichten) und die
  Nennung in § 51 Abs 1 Z 36, soweit sie diese betrifft.
* § 3 Z 7 am Tag der Inbetriebnahme ohne bekanntes Datum (§ 45 Abs 2 Z 4).
* § 33 Abs 2 AVG für die Fristen ist eine Lesart: Fällt das Ende auf einen freien Tag, gibt das Modell für die Tage
  zwischen Fristende und nächstem Werktag `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 44, 45 Bgld. Heizungs- und Klimaanlagengesetz (Registrierung mittelgroßer Feuerungsanlagen) | `neue_fristwechsel`, `zwei_kleine_bleiben_klein`, `aenderung_neue_anlage_nicht_geregelt`

namespace AustrianLawLean.BgldHKG.Registrierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (endeMitOderOhne)

/-- Beginn der ersten Fassung des § 45.
@key 20001217/p2@LBG40024973/abs3
@nicht-modelliert 20001217/p45@LBG40024977/abs2: Angaben bei der Registrierung; Inhalt des Datenblatts, ohne eigene Rechtsfolge in diesem Modul.
@nicht-modelliert 20001217/p45@LBG40024977/abs3: Berichtigung unrichtiger Eintragungen auf Aufforderung der Behörde, ohne Frist in Tagen.
@nicht-modelliert 20001217/p3@LBG40029803/z1: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z10: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z11: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z11a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z11b: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z12: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z13: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z14: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z15: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z16: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z16a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z16b: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z17: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z18: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z18a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z19: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z2: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z20: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z20a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z21: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z22: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z22a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z22b: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z23: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z23a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z24: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z24a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z25: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z26: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z27: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z28: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z28a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z28b: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z29: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z3: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z30: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z31: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z32: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z32a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z33: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z34: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z34a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z36: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z37: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z38: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z39: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z3a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z4: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z40: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z41: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z42: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z43: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z44: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z45: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z45a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z46: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z47: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z48: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z48a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z48b: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z49: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z49a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z5: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z50: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z51: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z52: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z53: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z54: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z55: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z56: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z56a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z57: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z58: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z58a: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z59: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z6: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z60: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z61: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z62: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z63: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z64: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z65: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z66: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z67: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z8: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35.
@nicht-modelliert 20001217/p3@LBG40029803/z9: Andere Begriffsbestimmung; die Registrierung braucht nur Z 7 und Z 35. -/
def inkraft : Datum := ⟨2019, 7, 1⟩

/-- Erster Tag der Registrierung vor Inbetriebnahme. -/
def neuFassungAb : Datum := ⟨2022, 9, 29⟩

/-- § 3 Z 35: mittelgroß ist eine Anlage ab 1 MW und unter 50 MW Brennstoffwärmeleistung.
@key 20001217/p3@LBG40029803/z35 -/
def mittelgross (kw : Nat) : Bool := decide (1000 ≤ kw ∧ kw < 50000)

/-- § 3 Z 7: bestehend ist eine mittelgroße Anlage mit Inbetriebnahme vor dem 20. Dezember 2018.
@key 20001217/p3@LBG40029803/z7 -/
def bestehend (inbetriebnahme : Datum) : Bool := Datum.lt inbetriebnahme ⟨2018, 12, 20⟩

/-- § 44: Brennstoffwärmeleistung (kW) der Anlage, als die eine Kombination aus neuen mittelgroßen Anlagen oder
Blockheizkraftwerken gilt. `gemeinsamerSchornstein` ist Z 1, `koennteGemeinsam` die Ansicht der Behörde nach Z 2.
Gezählt werden nur die mittelgroßen Anlagen der Liste;
kleinere am selben Schornstein bleiben außer Betracht. Das Ergebnis ist `none`, wenn die Leistungen nicht addiert werden.
@key 20001217/p44@LBG40020933 -/
def kombinationKw (alleNeu : Bool) (leistungen : List Nat) (gemeinsamerSchornstein : Bool) (koennteGemeinsam : Wertung) :
    Wertung × Option Nat :=
  let m := leistungen.filter mittelgross
  if alleNeu && decide (2 ≤ m.length) then
    let w := Wertung.oder (Wertung.ofBool gemeinsamerSchornstein) koennteGemeinsam
    (w, if w = .ja then some m.sum else none)
  else (.nein, none)

/-- § 45 Abs 1 Satz 1 und Abs 5: Ist die Registrierung einer neuen mittelgroßen Anlage rechtzeitig?
`kw` ist die Brennstoffwärmeleistung; außerhalb von § 3 Z 35 (1 MW bis unter 50 MW) `none`.
`bundesGenehmigt`: die Anlage unterliegt einer Genehmigung nach Gewerbe-, Abfall- oder Elektrizitätsrecht des Bundes
(§ 2 Abs 3, dann `none`). `bundRegistriert`: schon auf Grund einer bundesrechtlichen Verpflichtung registriert (dann nicht erforderlich).
Ab dem 29. September 2022 muss vor der Inbetriebnahme registriert sein; der Tag der Inbetriebnahme selbst ist offen.
Davor lief eine Frist von vier Wochen ab Inbetriebnahme.
@key 20001217/p45@LBG40024977/abs1/satz1
@key 20001217/p45@LBG40024977/abs5 -/
def neueRechtzeitig (bundesGenehmigt : Bool) (kw : Nat) (inbetriebnahme registriert : Datum) (bundRegistriert : Bool) :
    Option Wertung :=
  if bundesGenehmigt || !mittelgross kw then none
  else if bundRegistriert then some .ja
  else if Datum.lt inbetriebnahme inkraft then none
  else if Datum.lt inbetriebnahme neuFassungAb then
    some ((endeMitOderOhne (Datum.plusTage inbetriebnahme 28)).rechtzeitig registriert.toTag)
  else if Datum.lt registriert inbetriebnahme then some .ja
  else if registriert = inbetriebnahme then some .offen
  else some .nein

/-- § 45 Abs 1 Satz 2 und Abs 5: Registrierung einer geplanten Änderung binnen vier Wochen ab Änderung. Die geltende
Fassung nennt nur bestehende Anlagen, die bis 28. September 2022 geltende nur neue; für die jeweils andere Gruppe ist
die Änderung nicht geregelt (`none`).
@key 20001217/p45@LBG40024977/abs1/satz2 -/
def aenderungRechtzeitig (bundesGenehmigt : Bool) (kw : Nat) (inbetriebnahme aenderung registriert : Datum)
    (bundRegistriert : Bool) : Option Wertung :=
  if bundesGenehmigt || !mittelgross kw || Datum.lt aenderung inkraft then none
  else if Datum.lt aenderung neuFassungAb = bestehend inbetriebnahme then none
  else if bundRegistriert then some .ja
  else some ((endeMitOderOhne (Datum.plusTage aenderung 28)).rechtzeitig registriert.toTag)

/-- § 45 Abs 4: rechnerisch letzter Tag für die Registrierung einer bestehenden Anlage. -/
def altStichtag (kw : Nat) : Datum := if 5000 < kw then ⟨2023, 12, 31⟩ else ⟨2028, 12, 31⟩

/-- § 45 Abs 4: Ist eine bestehende Anlage rechtzeitig registriert? Beide Stichtage fallen auf einen Sonntag.
@key 20001217/p45@LBG40024977/abs4 -/
def bestehendeRechtzeitig (bundesGenehmigt : Bool) (kw : Nat) (registriert : Datum) : Option Wertung :=
  if bundesGenehmigt || !mittelgross kw || Datum.lt registriert inkraft then none
  else some ((endeMitOderOhne (altStichtag kw)).rechtzeitig registriert.toTag)

/-- § 51 Abs 1 Z 36: Höchststrafe in Cent für die Betreiberin oder den Betreiber, die oder der § 45 nicht oder nicht
rechtzeitig nachkommt.
@key 20001217/p51@LBG40023971/abs1/z36 -/
def hoechststrafeCent : Nat := Strafen.hoechststrafeCent

/-- Seit dem 29. September 2022 ist die Registrierung nach der Inbetriebnahme verspätet; davor war sie binnen vier Wochen
rechtzeitig. -/
theorem neue_fristwechsel :
    neueRechtzeitig false 2000 ⟨2022, 9, 28⟩ ⟨2022, 10, 5⟩ false = some .ja ∧
    neueRechtzeitig false 2000 ⟨2022, 9, 29⟩ ⟨2022, 10, 5⟩ false = some .nein := by decide +kernel

/-- Ab dem 29. September 2022 ist die Registrierung einer Anlage mit 2 MW, die weder bundesrechtlich genehmigt noch registriert
ist, an einem späteren Tag als die Inbetriebnahme verspätet. -/
theorem neue_vorher (i r : Datum) (h1 : Datum.lt i inkraft = false) (h2 : Datum.lt i neuFassungAb = false)
    (h3 : Datum.lt r i = false) (h4 : r ≠ i) : neueRechtzeitig false 2000 i r false = some .nein := by
  simp [neueRechtzeitig, mittelgross, h1, h2, h3, h4]

/-- Zwei Anlagen mit je 0,6 MW werden nicht zu einer Anlage von 1,2 MW. -/
theorem zwei_kleine_bleiben_klein : kombinationKw true [600, 600] true .ja = (.nein, none) := by decide

/-- Eine geplante Änderung einer seit 2019 betriebenen Anlage ist seit dem 29. September 2022 nicht geregelt. -/
theorem aenderung_neue_anlage_nicht_geregelt :
    aenderungRechtzeitig false 2000 ⟨2019, 8, 1⟩ ⟨2023, 3, 1⟩ ⟨2023, 3, 2⟩ false = none := by decide +kernel

/-- Am 31. Dezember 2028 ist die Registrierung bei 5000 kW rechtzeitig, bei 5001 kW nicht mehr. -/
theorem bestehende_fristen :
    bestehendeRechtzeitig false 5000 ⟨2028, 12, 31⟩ = some .ja ∧
    bestehendeRechtzeitig false 5001 ⟨2028, 12, 31⟩ = some .nein := by decide +kernel

/-- § 2 Abs 3: Für eine bundesrechtlich genehmigte Anlage beantwortet das Modell keine der drei Registrierungsfragen. Ausgewiesen: entfaltet die Definition. -/
theorem bundesgenehmigt_nicht_erfasst (i a r : Datum) (kw : Nat) (b : Bool) :
    neueRechtzeitig true kw i r b = none ∧ aenderungRechtzeitig true kw i a r b = none ∧
    bestehendeRechtzeitig true kw r = none := by
  simp [neueRechtzeitig, aenderungRechtzeitig, bestehendeRechtzeitig]

/- Nicht-Leerheit: beide Seiten jeder Schwelle. -/
example : mittelgross 999 = false ∧ mittelgross 1000 = true ∧ mittelgross 49999 = true ∧ mittelgross 50000 = false := by
  decide
example : bestehend ⟨2018, 12, 19⟩ = true ∧ bestehend ⟨2018, 12, 20⟩ = false := by decide
example : kombinationKw true [1000, 2000] true .nein = (.ja, some 3000) := by decide
example : kombinationKw true [1000, 2000] false .offen = (.offen, none) := by decide
example : kombinationKw true [1000, 2000] false .nein = (.nein, none) := by decide
example : kombinationKw false [1000, 2000] true .ja = (.nein, none) := by decide
example : kombinationKw true [1000] true .ja = (.nein, none) := by decide
example : kombinationKw true [1000, 2000, 500] true .nein = (.ja, some 3000) := by decide
example : neueRechtzeitig false 2000 ⟨2023, 5, 2⟩ ⟨2023, 5, 1⟩ false = some .ja := by decide +kernel
example : neueRechtzeitig false 2000 ⟨2023, 5, 2⟩ ⟨2023, 5, 2⟩ false = some .offen := by decide +kernel
example : neueRechtzeitig false 2000 ⟨2023, 5, 2⟩ ⟨2024, 1, 1⟩ true = some .ja := by decide +kernel
example : neueRechtzeitig false 2000 ⟨2019, 6, 30⟩ ⟨2019, 7, 2⟩ false = none := by decide +kernel
example : neueRechtzeitig false 2000 ⟨2023, 5, 2⟩ ⟨2023, 5, 3⟩ false = some .nein :=
  neue_vorher _ _ (by decide) (by decide) (by decide) (by decide)
/- Vier Wochen ab 3. Juni 2020 enden am 1. Juli 2020 (Mittwoch). -/
example : neueRechtzeitig false 2000 ⟨2020, 6, 3⟩ ⟨2020, 7, 1⟩ false = some .ja := by decide +kernel
example : neueRechtzeitig false 2000 ⟨2020, 6, 3⟩ ⟨2020, 7, 2⟩ false = some .nein := by decide +kernel
example : aenderungRechtzeitig false 2000 ⟨2015, 1, 1⟩ ⟨2023, 3, 1⟩ ⟨2023, 3, 29⟩ false = some .ja := by decide +kernel
example : aenderungRechtzeitig false 2000 ⟨2015, 1, 1⟩ ⟨2023, 3, 1⟩ ⟨2023, 3, 30⟩ false = some .nein := by decide +kernel
example : aenderungRechtzeitig false 2000 ⟨2019, 8, 1⟩ ⟨2022, 1, 3⟩ ⟨2022, 1, 10⟩ false = some .ja := by decide +kernel
example : aenderungRechtzeitig false 2000 ⟨2015, 1, 1⟩ ⟨2019, 6, 1⟩ ⟨2019, 6, 2⟩ false = none := by decide +kernel
/- 31. Dezember 2023 war ein Sonntag, der 1. Jänner ein Feiertag. -/
example : bestehendeRechtzeitig false 6000 ⟨2024, 1, 2⟩ = some .offen := by decide +kernel
example : bestehendeRechtzeitig false 6000 ⟨2024, 1, 3⟩ = some .nein := by decide +kernel
example : bestehendeRechtzeitig false 6000 ⟨2023, 12, 31⟩ = some .ja := by decide +kernel
example : bestehendeRechtzeitig false 500 ⟨2029, 6, 1⟩ = none := by decide +kernel
example : neueRechtzeitig false 50000 ⟨2023, 5, 2⟩ ⟨2023, 5, 3⟩ false = none := by decide +kernel
example : aenderungRechtzeitig false 2000 ⟨2015, 1, 1⟩ ⟨2022, 1, 3⟩ ⟨2022, 3, 1⟩ false = none := by decide +kernel
example : aenderungRechtzeitig false 2000 ⟨2015, 1, 1⟩ ⟨2023, 3, 1⟩ ⟨2023, 3, 30⟩ true = some .ja := by decide +kernel
example : hoechststrafeCent = 720000 := by decide

end AustrianLawLean.BgldHKG.Registrierung
