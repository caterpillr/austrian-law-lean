import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# ASVG: Beiträge aus ausländischen Renten und zur freiwilligen Versicherung; Mittel als Rahmen (§§ 73a bis 84e ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 73a (`NOR40178756`), § 74a
(`NOR40176641`), § 75 (`NOR40121004`), § 75a (`NOR40241548`), § 76 (`NOR40188770`), § 76a (`NOR40188771`), § 76b (`NOR40188772`),
§ 78 (`NOR12113465`), § 79 (`NOR12093537`), § 79a (`NOR40190812`), § 79b (`NOR40270811`), § 80 (`NOR40060027`), § 80a
(`NOR40221555`), § 80b (`NOR12093541`), § 80c (`NOR40211053`), § 81 (`NOR40211054`), § 81a (`NOR40211055`), § 82 (`NOR40211056`),
§ 83 (`NOR12093544`), § 84 (`NOR40264340`), § 84a (`NOR40259095`), § 84b (`NOR40061171`), § 84c (`NOR40211059`), § 84d
(`NOR40259043`), § 84e (`NOR40259044`).

Zitate:
* **§ 73a Abs 3 Satz 2 ASVG:** „Gleiches gilt auch für anfallende Krankenversicherungsbeiträge aus Vormonaten bis zu einer Höhe
  von insgesamt zehn Euro.“
* **§ 74a Abs 1 Satz 1:** „beläuft sich für das Kalenderjahr auf 1,16 €, im Fall des erweiterten Versicherungsschutzes nach
  § 22a Abs. 4 jedoch auf 2,18 €.“
* **§ 76a Abs 6 Satz 2:** „Der vervielfachte Betrag ist auf Cent zu runden.“
* **§ 78 Abs 1 Satz 1:** „Die Beiträge für Weiterversicherte in der Pensionsversicherung und für Selbstversicherte in der
  Krankenversicherung sind zu Beginn des Kalendermonates fällig.“

## Rechtsprechung

Zu §§ 73a bis 84e nicht abgefragt.

## Spannungen

**Wortlaut:**
* § 76 Abs 1 Z 3 und Z 2 tragen denselben Anmerkungshinweis (Anm. 2). Die Werte passen zu beiden: 22,14 € mit den
  Aufwertungszahlen ab 2013 fortgeschrieben (§ 108 Abs 6) ergibt 2017 bis 2026 genau die Werte der Anmerkung.
* § 76 Abs 2 spricht in lit c Satz 4 von ‚nächstfolgenden Kalenderjahres‘; das Modell liest das Jahr nach dem Jahr des Wirksamwerdens.

## Befunde

* **Höhe nur für belegte Jahre:** Die Beitragsgrundlagen der Anmerkungen reichen von 2017 bis 2026; für andere Jahre antwortet
  das Modell nicht (`asvg_bglTabellen76`).

## Annahmen

Beträge in Cent je Kalendertag, soweit nichts anderes gesagt ist. Rundung auf Cent in § 76a kaufmännisch.

## Nicht modelliert

Die Satzungsregeln, die Verordnungen nach §§ 74a und 75, die Verrechnung und Finanzierung (§§ 75a, 79a bis 84e, nur als Rahmen)
und die Ermessensfälle.

## Stellen

@nicht-modelliert p63/abs1/satz1: Abfuhr zwischen den Trägern (Katalog-Regel)
@nicht-modelliert p63/abs1/satz2: Abfuhr zwischen den Trägern (Katalog-Regel)
@nicht-modelliert p63/abs2: Abfuhr zwischen den Trägern (Katalog-Regel)
@nicht-modelliert p63/abs3: Abfuhr zwischen den Trägern (Katalog-Regel)
@nicht-modelliert p63/abs4: Abfuhr zwischen den Trägern (Katalog-Regel)
@nicht-modelliert p73a/abs2/satz1: Ermittlungspflicht des Pensionsversicherungsträgers ohne Rechenregel
@nicht-modelliert p73a/abs2/satz2: Feststellung der Höhe durch den Träger, Verfahren
@nicht-modelliert p73a/abs2/satz3: Bescheid auf Antrag, Verfahren
@nicht-modelliert p73a/abs5/satz3: Verweis auf die Vorschriften der Pflichtversicherung
@nicht-modelliert p74a/abs1/satz2: Beitragsschuldner ist der antragstellende Rechtsträger, ohne Rechenregel
@nicht-modelliert p74a/abs1/satz4: Anmerkung zum aufgehobenen Abs 2
@nicht-modelliert p74a/abs3: Fälligkeit nach der Satzung der AUVA
@nicht-modelliert p73a/abs1/s1/satz2: fällig mit der gesetzlichen Auszahlung der Rente; Vereinbarungen über den Transfer ändern nichts, ohne Rechenregel
@nicht-modelliert p76b/abs2: Verweis auf den Betrag nach § 5 Abs 2
@nicht-modelliert p75/t1/satz1: Aufbringung der Mittel durch Verordnung (Rahmen)
@nicht-modelliert p75/t1/satz2: Aufbringung der Mittel durch Verordnung (Rahmen)
@nicht-modelliert p75/t1/satz3: Aufbringung der Mittel durch Verordnung (Rahmen)
@nicht-modelliert p75a/abs1: Aufwandersatz des Bundes, Überweisung (Katalog-Regel)
@nicht-modelliert p75a/abs2: Aufwandersatz des Bundes, Überweisung (Katalog-Regel)
@nicht-modelliert p75a/abs3/satz1: Aufwandersatz des Bundes, Überweisung (Katalog-Regel)
@nicht-modelliert p75a/abs3/satz2: Aufwandersatz des Bundes, Überweisung (Katalog-Regel)
@nicht-modelliert p75a/abs3/satz3: Aufwandersatz des Bundes, Überweisung (Katalog-Regel)
@nicht-modelliert p76/abs2/litc/satz5: Erhöhung von Amts wegen oder auf Antrag bei geänderten Verhältnissen, ohne Betrag
@nicht-modelliert p76/abs2/litc/satz6: Wirkung nur für die Zukunft
@nicht-modelliert p76/abs3/satz1: Berücksichtigung von Unterhaltspflichten bei der Wertung der Verhältnisse
@nicht-modelliert p76/abs3/litb/satz2: Zurechnung von Vierzehnteln uneinbringlichen Unterhalts, Wertung der Aussichtslosigkeit
@nicht-modelliert p76/abs5/satz1: Rückausnahme bei abgewiesenem Notstandshilfeantrag (AlVG)
@nicht-modelliert p76/abs5/satz2: Ermessen bei sozialem Schutzbedarf
@nicht-modelliert p76a/abs1/satz4: Verweis auf § 76b Abs 4 bzw. 5 bei früherer Selbstversicherung; Abs 4 ist aufgehoben
@nicht-modelliert p76a/abs4/satz2: Geltungsdauer wie § 76 Abs 2, nicht gesondert gerechnet
@nicht-modelliert p76a/abs4/satz3: Erhöhung auf Antrag bei geänderten Verhältnissen
@nicht-modelliert p76a/abs4/satz4: Erhöhung von Amts wegen
@nicht-modelliert p76a/abs4/satz5: Wirkung nur für die Zukunft
@nicht-modelliert p76a/abs5: Verweis auf § 76 Abs 3 mit anderer Bezugsgröße
@nicht-modelliert p76b/abs3a/satz2: Anmerkung zum aufgehobenen Abs 4
@nicht-modelliert p76b/abs5/satz3: Verweis auf § 76a Abs 4 und 5
@nicht-modelliert p78/abs1/satz2: Fälligkeit nach der Satzung
@nicht-modelliert p78/abs2/satz1: Fälligkeit mit den Grundbeiträgen, Ausnahme durch Satzung oder Vereinbarung
@nicht-modelliert p78/abs3/satz1: Empfänger der Zahlung ohne Rechenregel
@nicht-modelliert p78/abs3/satz2: Empfänger der Zahlung ohne Rechenregel
@nicht-modelliert p78/abs3/satz3: Anmerkung zum aufgehobenen Abs 4
@nicht-modelliert p78/abs5/satz2: Anmerkung zum aufgehobenen Abs 6
@nicht-modelliert p79/abs2: Abfuhr an den Pensionsversicherungsträger (Katalog-Regel)
@nicht-modelliert p79a/abs1/satz1: Grundsatz der Finanzierung der Pensionsversicherung (Rahmen)
@nicht-modelliert p79a/abs1/satz2: Grundsatz der Finanzierung der Pensionsversicherung (Rahmen)
@nicht-modelliert p79b/abs1/satz1: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs1/satz2: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs1/satz3: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs1/satz4: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs1/satz5: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs1/satz6: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs1/satz7: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs2/satz1: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs2/satz2: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs2/satz3: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs3/satz1: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs3/satz2: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs3/satz3: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs3/satz4: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p79b/abs4: Nachhaltigkeitsmechanismus, Feststellungen für den Bundeshaushalt (Rahmen)
@nicht-modelliert p80/abs1/satz1: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80/abs1/satz2: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80/abs2: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs1: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs2/satz1: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs2/z1: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs2/z2: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs2/z3: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs2/z4: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs3: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs4/satz1: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs4/satz2: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs5/satz1: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs5/z1: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs5/z2: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs5/z3: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs5/s1: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs6: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs7: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs8: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80a/abs9: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80b/t1/satz1: Verwaltungsaufwand, Verrechnung (Katalog-Regel)
@nicht-modelliert p80b/t1/satz2: Verwaltungsaufwand, Verrechnung (Katalog-Regel)
@nicht-modelliert p80c/abs1: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80c/abs2/satz1: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80c/abs2/satz2: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80c/abs3: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p80c/abs4: Beitrag des Bundes (Mittel, Katalog-Regel)
@nicht-modelliert p81/abs1/satz1: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs1/satz2: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs1/satz3: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs1/satz4: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs2/satz1: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs2/satz2: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs2a: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs2b/satz1: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs2b/satz2: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs3/satz1: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs3/satz2: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs3/satz3: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs3/satz4: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81/abs3/satz5: Verwendung der Mittel (Rahmen)
@nicht-modelliert p81a/t1: Informationspflicht der Träger (Rahmen)
@nicht-modelliert p82/abs1/satz1: Vergütung zwischen Trägern und Stellen (Katalog-Regel)
@nicht-modelliert p82/abs1/satz2: Vergütung zwischen Trägern und Stellen (Katalog-Regel)
@nicht-modelliert p82/abs1/satz3: Vergütung zwischen Trägern und Stellen (Katalog-Regel)
@nicht-modelliert p82/abs1/satz4: Vergütung zwischen Trägern und Stellen (Katalog-Regel)
@nicht-modelliert p82/abs2: Vergütung zwischen Trägern und Stellen (Katalog-Regel)
@nicht-modelliert p82/abs3/satz1: Vergütung zwischen Trägern und Stellen (Katalog-Regel)
@nicht-modelliert p82/abs3/satz2: Vergütung zwischen Trägern und Stellen (Katalog-Regel)
@nicht-modelliert p82/abs4: Vergütung zwischen Trägern und Stellen (Katalog-Regel)
@nicht-modelliert p82/abs5/satz1: Vergütung zwischen Trägern und Stellen (Katalog-Regel)
@nicht-modelliert p82/abs5/satz2: Vergütung zwischen Trägern und Stellen (Katalog-Regel)
@nicht-modelliert p83/t1: Verweis auf Eintreibung, Haftung, Verjährung und Rückforderung für Zinsen und Kostenersätze
@nicht-modelliert p84/abs1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs2/satz1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs2/lita: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs2/litb: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs2/s1/satz1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs2/s1/satz2: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs3/satz1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs3/z1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs3/z2/satz1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs3/z2/lita: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs3/z2/litb: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs3/z2/s1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs3/s1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs4: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs5/satz1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs5/z1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs5/z2/satz1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs5/z2/lita: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs5/z2/litb: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs5/z2/s1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs5/s1: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84/abs6: Unterstützungsfonds, Vermögen und Überweisungen (Katalog-Regel)
@nicht-modelliert p84a/abs1/satz1: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs1/satz2: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs2/satz1: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs2/z1: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs2/z2: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs2/z3: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs2/z4: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs2/s1: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs3/satz1: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs3/satz2: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs3/satz3: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs4: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs5/satz1: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs5/z1/satz1: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs5/z1/lita: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs5/z1/litb: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs5/z2: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84a/abs5/s1: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84b/t1/satz1: Nahtstellenmanagement, Rahmen
@nicht-modelliert p84b/z1: Nahtstellenmanagement, Rahmen
@nicht-modelliert p84b/z2: Nahtstellenmanagement, Rahmen
@nicht-modelliert p84b/z3: Nahtstellenmanagement, Rahmen
@nicht-modelliert p84c/t1: Zielsteuerung-Gesundheit, Rahmen
@nicht-modelliert p84d/t1/satz1: Frühe Hilfen, Gremien (Rahmen)
@nicht-modelliert p84d/z1: Frühe Hilfen, Gremien (Rahmen)
@nicht-modelliert p84d/z2: Frühe Hilfen, Gremien (Rahmen)
@nicht-modelliert p84d/s1/satz1: Frühe Hilfen, Gremien (Rahmen)
@nicht-modelliert p84d/s1/satz2: Frühe Hilfen, Gremien (Rahmen)
@nicht-modelliert p84e/abs1: Finanzielle Beteiligung an Frühen Hilfen (Katalog-Regel)
@nicht-modelliert p84e/abs2: Finanzielle Beteiligung an Frühen Hilfen (Katalog-Regel)
@nicht-modelliert p84e/abs3: Finanzielle Beteiligung an Frühen Hilfen (Katalog-Regel)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 73a bis 79 ASVG (Beiträge aus Auslandsrenten und freiwillig Versicherter); §§ 79a bis 84e als Rahmen | `asvg_bglTabellen76`, `asvg_faelligkeit78`

namespace AustrianLawLean.ASVG.BeitraegeFreiwillig76

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Womit die ausländische Rente erfasst ist (§ 73a Abs 1). -/
inductive Erfassung where
  | verordnung883
  | verordnung1408
  | abkommenMitKv
  | keine
  deriving DecidableEq, Repr

/-- § 73a Abs 1: Ist von der ausländischen Rente ein Krankenversicherungsbeitrag nach § 73 Abs 1 zu entrichten?

    @key p73a/abs1/satz1
    @key p73a/abs1/strich1
    @key p73a/abs1/strich2
    @key p73a/abs1/strich3
    @key p73a/abs1/s1/satz1 -/
def auslandsrentenBeitragspflicht (e : Erfassung) (anspruchAufKvLeistungen : Bool) : Bool :=
  decide (e ≠ .keine) && anspruchAufKvLeistungen

/-- Träger der Pensionsversicherung. -/
inductive Traeger where
  | asvg
  | gsvg
  | bsvg
  deriving DecidableEq, Repr

/-- § 73a Abs 2 Satz 4 und 5: Zuständig ist der Träger, bei dem die Eigenpension fällig wurde; bleiben danach mehrere, in der
    Reihenfolge ASVG, GSVG, BSVG.

    @key p73a/abs2/satz4
    @key p73a/abs2/satz5 -/
def zustaendigerTraeger (eigenpension : Option Traeger) (uebrige : List Traeger) : Option Traeger :=
  match eigenpension with
  | some t => some t
  | none => [Traeger.asvg, .gsvg, .bsvg].find? (fun t => uebrige.contains t)

/-- Wie Beiträge aus Vormonaten eingehoben werden. -/
inductive Einhebung where
  | einbehalten
  | vorschreiben
  deriving DecidableEq, Repr

/-- § 73a Abs 3 Satz 2 und 3: Beiträge aus Vormonaten bis insgesamt 10 € werden einbehalten, darüber vorgeschrieben (Cent).

    @key p73a/abs3/satz1
    @key p73a/abs3/satz2
    @key p73a/abs3/satz3 -/
def vormonatsBeitraege (summeCent : Nat) : Einhebung := if summeCent ≤ 1000 then .einbehalten else .vorschreiben

/-- § 73a Abs 4: Übersteigt der Beitrag die inländische Pension, ist der Rest vorzuschreiben, außer die Rente fällt unter die
    Verordnungen 1408/71 und 574/72 (dann `none`: der Satz sagt nichts).

    @key p73a/abs4 -/
def restVorschreibung (beitrag pension : Nat) (e : Erfassung) : Option Nat :=
  if e = .verordnung1408 then none else if pension < beitrag then some (beitrag - pension) else some 0

/-- § 73a Abs 5: Ohne inländische Pension schreibt der Krankenversicherungsträger vor, mindestens einmal jährlich.

    @key p73a/abs5/satz1
    @key p73a/abs5/satz2 -/
def vorschreibungZulaessig (hatInlandspension : Bool) (abstandMonate : Nat) : Bool :=
  !hatInlandspension && decide (abstandMonate ≤ 12)

/-- § 74a Abs 1 Satz 1: Jahresbeitrag je zusatzversicherter Person in Cent. Satz 3 lässt ihn durch Verordnung höher festsetzen.

    @key p74a/abs1/satz1
    @key p74a/abs1/satz3 -/
def zusatzUvBeitrag (erweitert : Bool) (verordnet : Option Nat) : Nat :=
  verordnet.getD (if erweitert then 218 else 116)

/-- Jahreswerte aus den Anmerkungen (Cent) für 2017 bis 2026. -/
def jahreswert (liste : List Nat) (jahr : Nat) : Option Nat :=
  if jahr < 2017 then none else liste[jahr - 2017]?

/-- § 76 Abs 1 Z 1: Beitragsgrundlage je Tag für Selbstversicherte in der KV.

    @key p76/abs1/satz1
    @key p76/abs1/z1
    @key p76/abs1/s1
    @key p76/abs6/satz2 -/
def bglKvAllgemein (jahr : Nat) : Option Nat :=
  jahreswert [17964, 18485, 18855, 19440, 20082, 20504, 21140, 21880, 23258, 24956] jahr

/-- § 76 Abs 1 Z 2: Beitragsgrundlage je Tag der Studierenden (§ 16 Abs 2).

    @key p76/abs1/z2/satz1 -/
def bglKvStudierende (jahr : Nat) : Option Nat :=
  jahreswert [2505, 2578, 2630, 2712, 2801, 2860, 2949, 3052, 3244, 3481] jahr

/-- § 76 Abs 1 Z 3: Beitragsgrundlage je Tag für Selbstversicherte nach § 16 Abs 2a und 2b (Anm. 2, dieselben Werte wie für
    Studierende; 2013 bis 2016 nicht belegt).

    @key p76/abs1/z3 -/
def bglKvPar16Abs2a (jahr : Nat) : Option Nat := bglKvStudierende jahr

/-- Umstände der Ausnahmen nach § 76 Abs 1 Z 2. -/
structure Studium where
  einkommenUeberGrenze : Bool
  /-- Wechsel oder Überschreitung um mehr als vier Semester ohne wichtige Gründe -/
  wechselOderUeberschreitung : Bool
  schonStudiumAbsolviert : Bool
  diplomatischeAkademie : Bool
  keineErwerbstaetigkeit : Bool
  abschlussStipendium : Bool

/-- § 76 Abs 1 Z 2: Gilt statt des Studierendenbetrags der allgemeine nach Z 1? lit a oder b (nicht bei Studienabschluss-Stipendium),
    oder lit c (nicht bei Diplomatischer Akademie oder ohne Erwerbstätigkeit).

    @key p76/abs1/z2/lita
    @key p76/abs1/z2/litb
    @key p76/abs1/z2/litc
    @key p76/abs1/z2/s1/satz1
    @key p76/abs1/z2/s1/satz2 -/
def studierendeZahlenAllgemein (s : Studium) : Bool :=
  (!s.abschlussStipendium && (s.einkommenUeberGrenze || s.wechselOderUeberschreitung)) ||
  (s.schonStudiumAbsolviert && !s.diplomatischeAkademie && !s.keineErwerbstaetigkeit)

/-- § 76 Abs 2 lit c Satz 1 bis 3: Zulässige herabgesetzte Grundlage: auf Antrag, wenn gerechtfertigt; nie unter der
    Studierendengrundlage; in Sozialhilfe- und Wohlfahrtsfondsfällen gilt Z 1; bei Antrag der Gegenseite (lit b) mindestens der
    Unterhalt. Nur eine niedrigere als die nach Z 1 kommt in Betracht, darum höchstens z1. `none` bei Studierenden nach Z 2
    (Abs 4), offen bei offener Wertung.

    @key p76/abs2/satz1
    @key p76/abs2/lita
    @key p76/abs2/litb
    @key p76/abs2/litc/satz1
    @key p76/abs2/litc/satz2
    @key p76/abs2/litc/satz3
    @key p76/abs4 -/
def herabgesetzteBgl (studierendeNachZ2 : Bool) (gerechtfertigt : Wertung) (sozialhilfeOderFonds : Bool)
    (beantragt z1 z2 : Nat) (unterhaltLitB : Option Nat) : Option Nat :=
  if studierendeNachZ2 then none
  else if sozialhilfeOderFonds then some z1
  else match gerechtfertigt with
    | .ja => some (min (max (max beantragt z2) (unterhaltLitB.getD 0)) z1)
    | .nein => some z1
    | .offen => none

/-- § 76 Abs 2 lit c Satz 4: Wirkung ab Beginn der Selbstversicherung, sonst ab dem auf den Antrag folgenden Monatsersten; bis zum
    Ablauf des nächstfolgenden Kalenderjahres.

    @key p76/abs2/litc/satz4 -/
def herabsetzungZeitraum (mitAntragSelbstversicherung : Bool) (beginn antrag : Datum) : Datum × Datum :=
  let ab := if mitAntragSelbstversicherung then beginn
    else (if antrag.monat = 12 then ⟨antrag.jahr + 1, 1, 1⟩ else ⟨antrag.jahr, antrag.monat + 1, 1⟩)
  (ab, ⟨ab.jahr + 1, 12, 31⟩)

/-- § 76 Abs 3 Satz 2 lit b Satz 1: Angenommener Unterhalt: 25 vH des Dreißigfachen der Grundlage nach Z 1 (Cent je Monat).

    @key p76/abs3/litb/satz1 -/
def angenommenerUnterhalt (z1Tag : Nat) : Nat := 30 * z1Tag * 25 / 100

/-- § 76 Abs 3 Satz 2 lit a: Bei aufrechter Ehe oder Partnerschaft ohne Nachweis: keine Herabsetzung.

    @key p76/abs3/satz2
    @key p76/abs3/lita -/
def herabsetzungOhneNachweisMoeglich (eheAufrecht einkommenNachgewiesen : Bool) : Bool := !eheAufrecht || einkommenNachgewiesen

/-- § 76 Abs 6 und § 76a Abs 7: Monatliche Beitragsgrundlage, der Kalendermonat mit 30 Tagen.

    @key p76/abs6/satz1
    @key p76a/abs7/satz1
    @key p76b/abs6/satz1 -/
def monatsBgl (tagesBgl : Nat) : Nat := 30 * tagesBgl

/-- § 76a Abs 1 Satz 1 und 2: Tagesbeitragsgrundlage der Weiterversicherten: Jahressumme durch 360, bei nicht ganzjähriger
    Versicherung durch die Tage der Pflichtversicherung. Ohne Tage `none`.

    @key p76a/abs1/satz1
    @key p76a/abs1/satz2 -/
def weiterTagesBgl (jahressumme : Nat) (ganzjaehrig : Bool) (tage : Nat) : Option Rat :=
  if ganzjaehrig then some ((jahressumme : Rat) / 360)
  else if tage = 0 then none else some ((jahressumme : Rat) / tage)

/-- § 76a Abs 1 Satz 3 und Abs 2: Vervielfachung mit dem Faktor Höchstbeitragsgrundlage des Beitragsjahres durch die des
    Herkunftsjahres.

    @key p76a/abs1/satz3
    @key p76a/abs2 -/
def mitFaktor (bgl : Rat) (hbgBeitragsjahr hbgHerkunftsjahr : Nat) : Rat := bgl * hbgBeitragsjahr / hbgHerkunftsjahr

/-- § 76a Abs 3 Satz 1 und 2, Abs 7 Anm. 1: Mindestbeitragsgrundlage je Tag (Cent), Jahreswerte.

    @key p76a/abs3/satz1
    @key p76a/abs3/satz2
    @key p76a/abs7/satz2 -/
def mindestBglWeiter (jahr : Nat) : Option Nat :=
  jahreswert [2601, 2676, 2730, 2815, 2908, 2969, 3061, 3168, 3368, 3614] jahr

/-- § 76a Abs 3 und Abs 4 Satz 1: Grundlage bei Antrag auf Herabsetzung: wenn gerechtfertigt, die beantragte, höchstens die
    ermittelte; die Mindestgrundlage darf auch die ermittelte nicht unterschreiten (Abs 3). Ist die Wertung offen, steht das
    Ergebnis nur fest, wenn die ermittelte die Mindestgrundlage nicht übersteigt.

    @key p76a/abs4/satz1 -/
def herabgesetzteBglWeiter (gerechtfertigt : Wertung) (ermittelt beantragt mindest : Nat) : Option Nat :=
  match gerechtfertigt with
  | .ja => some (max (min beantragt ermittelt) mindest)
  | .nein => some (max ermittelt mindest)
  | .offen => if ermittelt ≤ mindest then some mindest else none

/-- § 76a Abs 6: Fortschreibung zum 1. Jänner: Faktor neue durch alte Höchstbeitragsgrundlage, auf Cent gerundet, höchstens die um ein
    Sechstel erhöhte Höchstbeitragsgrundlage.

    @key p76a/abs6/satz1
    @key p76a/abs6/satz2 -/
def fortschreibung (bgl hbgNeu hbgAlt : Nat) : Nat :=
  min ((bgl * hbgNeu + hbgAlt / 2) / hbgAlt) ((hbgNeu * 7 + 3) / 6)

/-- § 76b Abs 1: Ist die Tagesgrundlage der Satzung für die Unfallversicherung zulässig: mindestens der Jahreswert, höchstens die
    Höchstbeitragsgrundlage. Ohne Jahreswert `none`.

    @key p76b/abs1/satz1
    @key p76b/abs1/satz2
    @key p76b/abs6/satz2 -/
def satzungsBglUvZulaessig (jahr betrag hbgTag : Nat) : Option Bool :=
  (jahreswert [1764, 1815, 1851, 1908, 1971, 2012, 2074, 2147, 2282, 2449] jahr).map
    (fun m => decide (m ≤ betrag ∧ betrag ≤ hbgTag))

/-- § 76b Abs 3 Satz 1 und 2: Monatliche Grundlage der Selbstversicherung für Schul- und Studienzeiten: das Dreißigfache der
    Höchstbeitragsgrundlage; später entrichtet mit dem Produkt der Aufwertungszahlen.

    @key p76b/abs3/satz1
    @key p76b/abs3/satz2 -/
def bglSchulzeiten (hbgTag : Nat) (aufwertungszahlen : List Nat) : Rat :=
  aufwertungszahlen.foldl (fun (b : Rat) (z : Nat) => b * (z : Rat) / 1000) (30 * (hbgTag : Rat))

/-- § 76b Abs 3a und Abs 5a Satz 2: Bei Überschneidung höchstens bis zur monatlichen Höchstbeitragsgrundlage (zusammen mit den
    übrigen Grundlagen).

    @key p76b/abs3a/satz1
    @key p76b/abs5a/satz2 -/
def gedeckelteBgl (bgl uebrige hoechstMonat : Nat) : Nat := min bgl (hoechstMonat - uebrige)

/-- § 76b Abs 5 Satz 1 und 2: Tagesgrundlage nach § 16a: die um ein Sechstel erhöhte halbe Höchstbeitragsgrundlage; ging eine
    Pflichtversicherung voraus, die nach § 76a Abs 1.

    @key p76b/abs5/satz1
    @key p76b/abs5/satz2 -/
def bgl16a (hbgTag : Nat) (nachPflichtversicherung : Option Rat) : Rat :=
  nachPflichtversicherung.getD ((hbgTag : Rat) / 2 * 7 / 6)

/-- § 76b Abs 5a Satz 1: Monatliche Grundlage nach §§ 18a und 18b ist der Betrag nach § 44 Abs 1 Z 18.

    @key p76b/abs5a/satz1 -/
def bgl18a (betragNach44 uebrige hoechstMonat : Nat) : Nat := gedeckelteBgl betragNach44 uebrige hoechstMonat

/-- Versicherungsart für die Fälligkeit (§ 78 Abs 1 und 2). -/
inductive Art where
  | weiterversicherungPv
  | selbstversicherungKv
  | hoeherversicherungPv
  | sonstige
  deriving DecidableEq, Repr

/-- § 78 Abs 1 Satz 1 und Abs 2 Satz 2: Fälligkeit, soweit das Gesetz sie nennt: Monatsanfang bzw. spätestens 31. Dezember
    (Höherversicherung PV); sonst Satzung (`none`).

    @key p78/abs1/satz1
    @key p78/abs2/satz2 -/
def faelligFreiwillig (a : Art) (jahr monat : Nat) : Option Datum :=
  match a with
  | .weiterversicherungPv => some ⟨jahr, monat, 1⟩
  | .selbstversicherungKv => some ⟨jahr, monat, 1⟩
  | .hoeherversicherungPv => some ⟨jahr, 12, 31⟩
  | .sonstige => none

/-- § 78 Abs 5 Satz 1: Für die Familienangehörigen in der Selbstversicherung in der UV haftet auch der selbständig Erwerbstätige zur
    ungeteilten Hand mit dem Versicherten.

    @key p78/abs5/satz1 -/
def schuldnerFreiwillig (familienangehoerigeInUv : Bool) : List String :=
  if familienangehoerigeInUv then ["Versicherte Person", "selbständig Erwerbstätige"] else ["Versicherte Person"]

/-- § 79 Abs 1 Satz 1: Rückforderung freiwilliger Beiträge trotz Leistungsbezugs: Bescheinigung für die vorläufige
    Krankenversicherung im selben Zeitraum mit Selbstversicherung in der KV, oder rückwirkende Einbeziehung in die Pflichtversicherung.

    @key p79/abs1/satz1 -/
def rueckforderungTrotzLeistung (bescheinigungVorlaeufigeKv selbstversicherungKv rueckwirkendPflichtversichert : Bool) : Bool :=
  (bescheinigungVorlaeufigeKv && selbstversicherungKv) || rueckwirkendPflichtversichert

/-- § 79 Abs 1 Satz 2: Die §§ 59, 62, 64 bis 66 und 68 gelten auch für die Beiträge zur Selbstversicherung in der KV.

    @key p79/abs1/satz2 -/
def giltFuerSelbstversicherungKv (paragraph : Nat) : Bool := [59, 62, 64, 65, 66, 68].contains paragraph

/-- Erfasst: Verordnungen oder Abkommen mit Anspruch auf KV-Leistungen. -/
theorem asvg_auslandsrente73a :
    auslandsrentenBeitragspflicht .verordnung883 true = true ∧ auslandsrentenBeitragspflicht .verordnung1408 true = true ∧
    auslandsrentenBeitragspflicht .abkommenMitKv true = true ∧ auslandsrentenBeitragspflicht .keine true = false ∧
    auslandsrentenBeitragspflicht .verordnung883 false = false := by decide

/-- Zuständigkeit: Eigenpension zuerst, dann ASVG vor GSVG vor BSVG. -/
theorem asvg_zustaendig73a :
    zustaendigerTraeger (some .bsvg) [.asvg] = some .bsvg ∧ zustaendigerTraeger none [.bsvg, .gsvg] = some .gsvg ∧
    zustaendigerTraeger none [.bsvg, .asvg] = some .asvg ∧ zustaendigerTraeger none [] = none := by decide

/-- Zehn Euro noch einbehalten, ein Cent mehr vorzuschreiben. -/
theorem asvg_vormonate73a : vormonatsBeitraege 1000 = .einbehalten ∧ vormonatsBeitraege 1001 = .vorschreiben := by decide

/-- Rest vorschreiben, außer 1408/71. -/
theorem asvg_restbetrag73a :
    restVorschreibung 500 300 .verordnung883 = some 200 ∧ restVorschreibung 300 500 .abkommenMitKv = some 0 ∧
    restVorschreibung 500 300 .verordnung1408 = none ∧ vorschreibungZulaessig false 12 = true ∧
    vorschreibungZulaessig false 13 = false ∧ vorschreibungZulaessig true 1 = false := by decide

/-- 1,16 € und 2,18 €, eine Verordnung ersetzt sie. -/
theorem asvg_zusatzUv74a :
    zusatzUvBeitrag false none = 116 ∧ zusatzUvBeitrag true none = 218 ∧ zusatzUvBeitrag true (some 300) = 300 := by decide

/-- Jahreswerte und Lücken. -/
theorem asvg_bglTabellen76 :
    bglKvAllgemein 2017 = some 17964 ∧ bglKvAllgemein 2026 = some 24956 ∧ bglKvAllgemein 2027 = none ∧
    bglKvAllgemein 2016 = none ∧ bglKvStudierende 2026 = some 3481 ∧ mindestBglWeiter 2026 = some 3614 ∧
    mindestBglWeiter 2025 = some 3368 := by decide

/-- Ausnahmen: a oder b ohne Abschlussstipendium, c ohne Akademie und mit Erwerbstätigkeit. -/
theorem asvg_studierende76 :
    studierendeZahlenAllgemein ⟨false, false, false, false, false, false⟩ = false ∧
    studierendeZahlenAllgemein ⟨true, false, false, false, false, false⟩ = true ∧
    studierendeZahlenAllgemein ⟨false, true, false, false, false, false⟩ = true ∧
    studierendeZahlenAllgemein ⟨true, true, false, false, false, true⟩ = false ∧
    studierendeZahlenAllgemein ⟨false, false, true, false, false, false⟩ = true ∧
    studierendeZahlenAllgemein ⟨false, false, true, true, false, false⟩ = false ∧
    studierendeZahlenAllgemein ⟨false, false, true, false, true, false⟩ = false ∧
    studierendeZahlenAllgemein ⟨false, false, true, false, false, true⟩ = true := by decide

/-- Herabsetzung: Mindestwerte; Sozialhilfe bekommt Z 1. -/
theorem asvg_herabsetzung76 :
    herabgesetzteBgl false .ja false 1000 24956 3481 none = some 3481 ∧
    herabgesetzteBgl false .ja false 5000 24956 3481 (some 6000) = some 6000 ∧
    herabgesetzteBgl false .ja true 5000 24956 3481 none = some 24956 ∧
    herabgesetzteBgl false .nein false 5000 24956 3481 none = some 24956 ∧
    herabgesetzteBgl false .offen false 5000 24956 3481 none = none ∧
    herabgesetzteBgl true .ja false 5000 24956 3481 none = none ∧
    herabgesetzteBgl false .ja false 30000 24956 3481 none = some 24956 ∧
    herabgesetzteBgl false .ja false 5000 24956 3481 (some 30000) = some 24956 := by decide

/-- Wirkungszeitraum, auch über den Jahreswechsel. -/
theorem asvg_herabsetzungZeitraum76 :
    herabsetzungZeitraum true ⟨2026, 2, 1⟩ ⟨2026, 1, 15⟩ = (⟨2026, 2, 1⟩, ⟨2027, 12, 31⟩) ∧
    herabsetzungZeitraum false ⟨2025, 1, 1⟩ ⟨2026, 3, 15⟩ = (⟨2026, 4, 1⟩, ⟨2027, 12, 31⟩) ∧
    herabsetzungZeitraum false ⟨2025, 1, 1⟩ ⟨2026, 12, 15⟩ = (⟨2027, 1, 1⟩, ⟨2028, 12, 31⟩) := by decide

/-- 25 % von 30 Tagen; ohne Nachweis in aufrechter Ehe keine Herabsetzung. -/
theorem asvg_unterhalt76 :
    angenommenerUnterhalt 24956 = 187170 ∧ herabsetzungOhneNachweisMoeglich true false = false ∧
    herabsetzungOhneNachweisMoeglich true true = true ∧ herabsetzungOhneNachweisMoeglich false false = true ∧
    monatsBgl 24956 = 748680 := by decide

/-- Weiterversicherte: 360stel bei ganzem Jahr, sonst je Versicherungstag, mit Faktor. -/
theorem asvg_weiterBgl76a :
    weiterTagesBgl 3600000 true 100 = some 10000 ∧ weiterTagesBgl 3600000 false 180 = some 20000 ∧
    weiterTagesBgl 3600000 false 0 = none ∧ mitFaktor 10000 23100 21000 = 11000 := by decide +kernel

/-- Herabsetzung und Fortschreibung mit Deckel (ein Sechstel über der Höchstbeitragsgrundlage). -/
theorem asvg_fortschreibung76a :
    herabgesetzteBglWeiter .ja 20000 1000 3614 = some 3614 ∧ herabgesetzteBglWeiter .ja 20000 5000 3614 = some 5000 ∧
    herabgesetzteBglWeiter .ja 20000 30000 3614 = some 20000 ∧ herabgesetzteBglWeiter .nein 20000 5000 3614 = some 20000 ∧
    herabgesetzteBglWeiter .offen 20000 5000 3614 = none ∧ herabgesetzteBglWeiter .nein 1000 5000 3614 = some 3614 ∧
    herabgesetzteBglWeiter .offen 3614 5000 3614 = some 3614 ∧ fortschreibung 10000 23600 23100 = 10216 ∧
    fortschreibung 100000 23100 23100 = 26950 := by decide

/-- Selbstversicherung UV: beidseitige Grenze. -/
theorem asvg_satzungsBgl76b :
    satzungsBglUvZulaessig 2026 2449 23100 = some true ∧ satzungsBglUvZulaessig 2026 2448 23100 = some false ∧
    satzungsBglUvZulaessig 2026 23100 23100 = some true ∧ satzungsBglUvZulaessig 2026 23101 23100 = some false ∧
    satzungsBglUvZulaessig 2027 3000 23700 = none := by decide

/-- § 16a: sieben Zwölftel der Höchstbeitragsgrundlage; § 18 und Deckel. -/
theorem asvg_selbstversicherteBgl76b :
    bgl16a 23100 none = 13475 ∧ bgl16a 23100 (some 100) = 100 ∧ bglSchulzeiten 23100 [] = 693000 ∧
    bglSchulzeiten 23100 [1100] = 762300 ∧ gedeckelteBgl 500 700 1000 = 300 ∧ gedeckelteBgl 500 100 1000 = 500 ∧
    bgl18a 800 700 1000 = 300 := by decide +kernel

/-- Fälligkeit nur dort, wo das Gesetz sie nennt. -/
theorem asvg_faelligkeit78 :
    faelligFreiwillig .weiterversicherungPv 2026 5 = some ⟨2026, 5, 1⟩ ∧
    faelligFreiwillig .selbstversicherungKv 2026 5 = some ⟨2026, 5, 1⟩ ∧
    faelligFreiwillig .hoeherversicherungPv 2026 5 = some ⟨2026, 12, 31⟩ ∧ faelligFreiwillig .sonstige 2026 5 = none := by decide

/-- Haftung der selbständig Erwerbstätigen nur für Angehörige in der UV. -/
theorem asvg_haftung78 :
    schuldnerFreiwillig true = ["Versicherte Person", "selbständig Erwerbstätige"] ∧
    schuldnerFreiwillig false = ["Versicherte Person"] := by decide

/-- Rückforderung trotz Leistung und entsprechende Anwendung. -/
theorem asvg_sonstiges79 :
    rueckforderungTrotzLeistung true true false = true ∧ rueckforderungTrotzLeistung true false false = false ∧
    rueckforderungTrotzLeistung false false true = true ∧ rueckforderungTrotzLeistung false true false = false ∧
    giltFuerSelbstversicherungKv 59 = true ∧ giltFuerSelbstversicherungKv 62 = true ∧
    giltFuerSelbstversicherungKv 64 = true ∧ giltFuerSelbstversicherungKv 65 = true ∧
    giltFuerSelbstversicherungKv 66 = true ∧ giltFuerSelbstversicherungKv 68 = true ∧
    giltFuerSelbstversicherungKv 67 = false ∧ giltFuerSelbstversicherungKv 69 = false := by decide

/-- Alle Jahreswerte der Anmerkungen, 2017 bis 2026. -/
theorem asvg_jahreswerte76 :
    (List.range 10).map (fun i => bglKvAllgemein (2017 + i)) =
      [17964, 18485, 18855, 19440, 20082, 20504, 21140, 21880, 23258, 24956].map some ∧
    (List.range 10).map (fun i => bglKvStudierende (2017 + i)) =
      [2505, 2578, 2630, 2712, 2801, 2860, 2949, 3052, 3244, 3481].map some ∧
    (List.range 10).map (fun i => mindestBglWeiter (2017 + i)) =
      [2601, 2676, 2730, 2815, 2908, 2969, 3061, 3168, 3368, 3614].map some ∧
    (List.range 10).map (fun i => bglKvPar16Abs2a (2017 + i)) = (List.range 10).map (fun i => bglKvStudierende (2017 + i)) ∧
    bglKvPar16Abs2a 2016 = none ∧ bglKvPar16Abs2a 2027 = none := by decide +kernel

/-- Untergrenze der Unfallversicherung je Jahr, auf den Cent. -/
theorem asvg_satzungsMindest76b :
    [(2017, 1764), (2018, 1815), (2019, 1851), (2020, 1908), (2021, 1971), (2022, 2012), (2023, 2074), (2024, 2147),
      (2025, 2282), (2026, 2449)].map (fun (j, m) => (satzungsBglUvZulaessig j m 30000, satzungsBglUvZulaessig j (m - 1) 30000)) =
      List.replicate 10 (some true, some false) := by decide +kernel

/-- Nur BSVG; Rundung und Deckel der Fortschreibung. -/
theorem asvg_grenzen76a :
    zustaendigerTraeger none [.bsvg] = some .bsvg ∧ fortschreibung 60 1 100 = 1 ∧ fortschreibung 100 2 2 = 2 ∧
    fortschreibung 100 3 3 = 4 := by decide +kernel

end AustrianLawLean.ASVG.BeitraegeFreiwillig76
