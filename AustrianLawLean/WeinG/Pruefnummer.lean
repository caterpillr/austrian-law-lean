import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Weingesetz 2009: Staatliche Prüfnummer (§ 25)

RIS, Weingesetz 2009 (Gesetzesnummer `20006524`), Fassung am 31. Dezember 2026.
Fassung: § 25 (`NOR40181273`), Weingesetz 2009 (Gesetzesnummer `20006524`), Fassung ab 14. Juni 2016.

## Geltungsbeginn

Die Prüfungen mit Datum geben für Ereignisse vor dem 14. Juni 2016 `offen` bzw. `none` aus; frühere Fassungen
(`NOR40111462`, `NOR40152209`) lauten in Abs 4 letzter Satz und in Abs 7, 9, 10 und 12 gleich, das Modell rechnet sie
dennoch nicht.

## Was der Text sagt

§ 25 Abs 4: „Die Einreichung eines Antrags auf Erteilung der staatlichen Prüfnummer ist unzulässig, solange ein nach Abs.
12 vorgeschriebenes Entgelt innerhalb einer Frist von vier Wochen ab Vorschreibung noch nicht entrichtet worden ist.“

§ 25 Abs 7: „Über den Antrag auf Erteilung der staatlichen Prüfnummer hat der Bundesminister für Land- und
Forstwirtschaft, Umwelt und Wasserwirtschaft so rasch wie möglich, längstens jedoch innerhalb von fünf Wochen zu
entscheiden.“

§ 25 Abs 9: Das Recht zur Verwendung ist zu entziehen, wenn einer von vier Gründen vorliegt (Angaben unrichtig oder
Voraussetzungen fehlen; Verstoß gegen Abs 6; Kontrollmaßnahmen behindert; Nummer für einen anderen Wein verwendet).

§ 25 Abs 10: Weitere Nummern sind zu versagen, wenn einmal eine Nummer aus einem Grund des Abs 9 entzogen wurde, der
Entzug auf ein gerichtlich strafbares Verhalten zurückgeht und „seit Zustellung des Entziehungsbescheides ein Zeitraum
von zwei Jahren noch nicht verstrichen ist“.

§ 25 Abs 12: Der Tarif ist so zu erstellen, „dass je Betrieb mit festem Sitz in Österreich und Jahr bis zu fünf
Untersuchungen kostenlos zu erfolgen haben. Die diesen Untersuchungen zu Grunde liegende Weinmenge darf jedoch insgesamt
20.000 Liter nicht übersteigen. Weitere Voraussetzung für die kostenlose Untersuchung ist, dass die staatliche
Prüfnummer erteilt wird.“

## Annahmen (Lesarten)

* **Vier Wochen (Abs 4):** Die Sperre setzt voraus, dass die vier Wochen ohne Zahlung abgelaufen sind; innerhalb der
  Frist steht die Einreichung nicht entgegen. Ein Fristende an einem Samstag, Sonntag oder Feiertag rückt auf den
  nächsten Werktag (Lesart: § 33 Abs 2 AVG bzw. Art 5 EuFrÜb); wo beide Regeln auseinandergehen, bleibt es offen.
  Berührt die Frist den Zeitraum 22. März bis 30. April 2020, ist der Zusatzzeitraum offen (COVID-19-VwBG).
  Gegenlesart zur Sperre: „solange … noch nicht entrichtet“ sperrt schon während der vier Wochen.
* **Fünf Wochen (Abs 7):** Sie beginnen mit dem Einlangen des Antrags (der Text nennt keinen Beginn). Die Verschiebung an
  freien Tagen ist offen; das Frühjahr 2020 (§ 2 COVID-19-VwBG) wird wie bei anderen Behördenfristen berücksichtigt.
* **Zwei Jahre (Abs 10):** Die Sperre besteht bis einschließlich desselben Tages zwei Jahre nach der Zustellung
  (Zeitablauf, an dem keine Handlung hängt; Lesart: keine Verschiebung). Gegenlesart: Ablauf schon mit Beginn dieses Tags.
* **Fünf Untersuchungen (Abs 12):** Geprüft wird, ob der Tarif eine bestimmte Untersuchung kostenlos stellen muss. Passt
  die Menge zusammen mit den vorangegangenen kostenlosen nicht unter 20 000 Liter, aber allein darunter, bleibt das offen:
  Der Text sagt nicht, welche Untersuchung dann entfällt.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 über den Reader (Norm „WeinG 2009 § 25“ bei Justiz, Vwgh, Vfgh und Lvwg): keine Treffer.
Unter den Treffern zum Wort „Prüfnummer“ betrifft VwGH 21. 1. 2015, 2013/10/0090, das heutige Gesetz (§ 25 Abs 1
mit § 10 Abs 1 Z 4, Fassung BGBl. I Nr. 111/2010): Die Abweisung von Anträgen auf Prüfnummer nach negativer sensorischer
Prüfung blieb bestehen; zu den hier gerechneten Absätzen sagt das Erkenntnis nichts. Die übrigen gesichteten Treffer
ergingen zu den Weingesetzen 1985 und 1999 oder zu anderen Fragen; nicht alle Treffer sind gelesen.

## Befunde

* Nach der Lesart oben beginnt die Sperre für die Einreichung erst nach den vier Wochen (Satz
  `entgelt_sperre_grenze`); die Gegenlesart sperrt sofort.
* Nach der Lesart oben ist zwei Jahre nach der Zustellung des Entziehungsbescheids am Jahrestag noch gesperrt, am
  Tag danach nicht (Satz `versagung_zwei_jahre`).
* Für eine sechste Untersuchung oder eine mit mehr als 20 000 Litern muss der Tarif nichts Kostenloses vorsehen; die
  ersten fünf bleiben davon unberührt (Satz `kostenlos_grenzen`).

## Nicht modelliert

* Abs 1 bis 3, 5, 6, 8, 11, 13 bis 16 (Untersuchung, Verzeichnis, Veränderungsverbot, Verwendung, Proben, Befreiung von
  Bundesverwaltungsabgaben, Nachbehandlung), die Angaben im Antrag (Abs 4 Satz 1) und der Sitz in der EU (Abs 4).
* Die Höhe des Tarifs (Verordnung).
* Die Sperre nach wiederholt verletzter Meldepflicht (§ 29 Abs 1: kein Antrag für die Ernte des betroffenen Jahrgangs)
  steht in `WeinG.Meldungen`; `einreichungGesperrt` prüft nur das Entgelt nach § 25 Abs 4.

@nicht-modelliert 20006524/p25/abs1: Untersuchungsverfahren und Erteilungsvoraussetzung (keine Verdachtslage)
@nicht-modelliert 20006524/p25/abs2: Bekanntgabe der Nummer bei Einreichung
@nicht-modelliert 20006524/p25/abs3: Verwendung nur für den geprüften Wein (Entziehungsgrund in Abs 9 Z 4)
@nicht-modelliert 20006524/p25/abs5: Verzeichnis der Behörde
@nicht-modelliert 20006524/p25/abs6: Veränderungsverbot (Entziehungsgrund in Abs 9 Z 2)
@nicht-modelliert 20006524/p25/abs8: Nachweispflicht und Übergang des Verwendungsrechts
@nicht-modelliert 20006524/p25/abs11: Entfernen angebrachter Nummern nach Entziehung
@nicht-modelliert 20006524/p25/abs12/satz1: Entgeltpflicht des Antragstellers nach dem Tarif; die Höhe steht in der Tarifverordnung
@nicht-modelliert 20006524/p25/abs12/satz2: Verordnungsermächtigung zum Tarif
@nicht-modelliert 20006524/p25/abs13: Befreiung von Bundesverwaltungsabgaben
@nicht-modelliert 20006524/p25/abs14: Versiegelung der Zusatzprobe
@nicht-modelliert 20006524/p25/abs15: Ermächtigung eines Bundesamts
@nicht-modelliert 20006524/p25/abs16: Nachbehandlung bis zur Erteilung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 25 Abs 4, 7, 9, 10, 12 WeinG 2009 | `entgelt_sperre_grenze`, `versagung_zwei_jahre`, `kostenlos_grenzen`

namespace AustrianLawLean.WeinG.Pruefnummer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung von § 25. -/
def fassungBeginn : Datum := ⟨2016, 6, 14⟩

/-- § 25 Abs 4: Ist die Einreichung am Tag `heute` wegen eines vorgeschriebenen, nicht bezahlten Entgelts unzulässig?
    `vorschreibung` ist der Tag der Vorschreibung, `bezahlt` sagt, ob das Entgelt bis heute entrichtet ist.
    `.ja` = unzulässig, `.nein` = steht nicht entgegen, `.offen` = Fristende hängt an einer offenen Regel oder vor der Fassung.

@key 20006524/p25/abs4 -/
def einreichungGesperrt (vorschreibung heute : Datum) (bezahlt : Bool) : Wertung :=
  if Datum.lt vorschreibung fassungBeginn then .offen
  else if bezahlt then .nein
  else match GrundverkehrFrist.antragsfrist vorschreibung (Datum.plusTage vorschreibung 28) heute with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- § 25 Abs 7: Läuft am Tag `tag` die Entscheidungsfrist von fünf Wochen ab dem Einlangen am `antrag` noch? `none`:
    vor der modellierten Fassung.

@key 20006524/p25/abs7 -/
def entscheidungsfristOffen (antrag tag : Datum) : Option Wertung :=
  if Datum.lt antrag fassungBeginn then none
  else some (GrundverkehrFrist.behoerdenfrist antrag (Datum.plusTage antrag 35) tag)

/-- Die Entziehungsgründe des § 25 Abs 9 Z 1 bis 4 als Wertungen. -/
structure Entziehungsgruende where
  /-- Z 1: Angaben waren unrichtig oder der Wein entspricht den Voraussetzungen nicht (mehr). -/
  angabenOderVoraussetzungen : Wertung := .offen
  /-- Z 2: Verstoß gegen das Veränderungsverbot des Abs 6. -/
  veraenderung : Wertung := .offen
  /-- Z 3: Kontrollmaßnahmen behindert oder vereitelt. -/
  kontrolleBehindert : Wertung := .offen
  /-- Z 4: Nummer für einen Wein verwendet, für den sie nicht zugeteilt wurde. -/
  falscherWein : Wertung := .offen

/-- § 25 Abs 9: Ist das Recht zur Verwendung der Prüfnummer zu entziehen? Ein feststehender Grund genügt.

@key 20006524/p25/abs9 -/
def zuEntziehen (g : Entziehungsgruende) : Wertung :=
  Wertung.oder g.angabenOderVoraussetzungen
    (Wertung.oder g.veraenderung (Wertung.oder g.kontrolleBehindert g.falscherWein))

/-- § 25 Abs 10: Ist die Erteilung einer weiteren Nummer am Tag `tag` zu versagen? `entzogen`: eine Nummer wurde dem
    Antragsteller (oder dem, dem er das Verfügungsrecht übertragen hat) aus einem Grund des Abs 9 entzogen;
    `gerichtlichStrafbar`: der Entzug geht auf ein gerichtlich strafbares Verhalten zurück; `zustellung`: Zustellung des
    Entziehungsbescheids.

@key 20006524/p25/abs10 -/
def weitereVersagen (entzogen : Bool) (gerichtlichStrafbar : Wertung) (zustellung tag : Datum) : Wertung :=
  if Datum.lt zustellung fassungBeginn then .offen
  else if !entzogen then .nein
  else if Datum.lt tag zustellung then .offen
  else if Datum.lt (Datum.plusJahre zustellung 2) tag then .nein
  else gerichtlichStrafbar

/-- § 25 Abs 12: Muss der Tarif diese Untersuchung kostenlos stellen? `vorherKostenlos`: Zahl der im Jahr schon
    kostenlosen Untersuchungen; `vorherLiter`: die ihnen zugrunde liegende Weinmenge in Litern; `liter`: Menge dieser
    Untersuchung; `erteilt`: die Prüfnummer wird erteilt; `sitzOesterreich`: fester Sitz in Österreich.

@key 20006524/p25/abs12/satz3
@key 20006524/p25/abs12/satz4
@key 20006524/p25/abs12/satz5 -/
def tarifMussKostenlosSein (sitzOesterreich erteilt : Bool) (vorherKostenlos vorherLiter liter : Nat) : Wertung :=
  if !sitzOesterreich || !erteilt || decide (5 ≤ vorherKostenlos) || decide (20000 < liter) then .nein
  else if decide (vorherLiter + liter ≤ 20000) then .ja
  else .offen

/-- Sperre nach Abs 4: Vorschreibung Dienstag, 1. September 2026; die vier Wochen enden am Dienstag, 29. September 2026
    (bis dahin nicht gesperrt), am 30. gesperrt; bezahlt nie. -/
theorem entgelt_sperre_grenze :
    einreichungGesperrt ⟨2026, 9, 1⟩ ⟨2026, 9, 29⟩ false = .nein ∧
    einreichungGesperrt ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ false = .ja ∧
    einreichungGesperrt ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ true = .nein ∧
    einreichungGesperrt ⟨2016, 6, 1⟩ ⟨2026, 9, 30⟩ false = .offen := by decide +kernel

/-- Fällt das Ende auf einen Samstag (Vorschreibung 29. August 2026, rechnerisches Ende 26. September), rückt es auf
    Montag, 28. September; ab Dienstag gesperrt. -/
theorem entgelt_sperre_wochenende :
    einreichungGesperrt ⟨2026, 8, 29⟩ ⟨2026, 9, 26⟩ false = .nein ∧
    einreichungGesperrt ⟨2026, 8, 29⟩ ⟨2026, 9, 28⟩ false = .nein ∧
    einreichungGesperrt ⟨2026, 8, 29⟩ ⟨2026, 9, 29⟩ false = .ja := by decide +kernel

/-- Fünf Wochen ab Antrag am 1. September 2026 (Ende 6. Oktober, Dienstag). -/
theorem entscheidung_fuenf_wochen :
    entscheidungsfristOffen ⟨2026, 9, 1⟩ ⟨2026, 10, 6⟩ = some .ja ∧
    entscheidungsfristOffen ⟨2026, 9, 1⟩ ⟨2026, 10, 7⟩ = some .nein ∧
    entscheidungsfristOffen ⟨2016, 5, 1⟩ ⟨2016, 6, 1⟩ = none := by decide +kernel

/-- Ein feststehender Grund genügt zur Entziehung, auch wenn die anderen offen sind; alle nein: keine Entziehung. -/
theorem entziehung_ein_grund :
    zuEntziehen { veraenderung := .ja } = .ja ∧
    zuEntziehen ⟨.nein, .nein, .nein, .nein⟩ = .nein ∧
    zuEntziehen { angabenOderVoraussetzungen := .nein } = .offen := by decide

/-- Versagung: Zustellung 15. März 2025, am 15. März 2027 noch gesperrt, am 16. März 2027 nicht mehr. -/
theorem versagung_zwei_jahre :
    weitereVersagen true .ja ⟨2025, 3, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    weitereVersagen true .ja ⟨2025, 3, 15⟩ ⟨2027, 3, 16⟩ = .nein ∧
    weitereVersagen true .nein ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = .nein ∧
    weitereVersagen false .ja ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = .nein ∧
    weitereVersagen true .offen ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = .offen ∧
    weitereVersagen true .ja ⟨2025, 3, 15⟩ ⟨2025, 3, 14⟩ = .offen := by decide +kernel

/-- Die Grenzen der kostenlosen Untersuchungen: fünf und 20 000 Liter, nur mit Erteilung und Sitz in Österreich. -/
theorem kostenlos_grenzen :
    tarifMussKostenlosSein true true 4 0 20000 = .ja ∧
    tarifMussKostenlosSein true true 5 0 1 = .nein ∧
    tarifMussKostenlosSein true true 0 0 20001 = .nein ∧
    tarifMussKostenlosSein true true 1 15000 5000 = .ja ∧
    tarifMussKostenlosSein true true 1 15000 5001 = .offen ∧
    tarifMussKostenlosSein true false 0 0 100 = .nein ∧
    tarifMussKostenlosSein false true 0 0 100 = .nein := by decide

end AustrianLawLean.WeinG.Pruefnummer
