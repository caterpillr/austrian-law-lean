import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Höherversicherung in der Pensionsversicherung (§§ 248 bis 250 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 248 (`NOR40043191`), § 248a
(`NOR40167626`), § 248b (`NOR12115907`), § 248c (`NOR40167627`), § 249 (`NOR40021979`), § 250 (`NOR40021980`), § 828
(`NOR40280818`).

§ 248c tritt mit Ablauf des 31. Dezember 2026 außer Kraft (BGBl. I Nr. 88/2026), gilt aber für Beiträge aus Zeiten davor
weiter. `gebuehrtBetrag` rechnet nach dem Tag der Beitragszeit.

Zitate:
* **§ 248 Abs 1 ASVG:** „Bei der Knappschaftspension gebührt der besondere Steigerungsbetrag in halber Höhe.“
* **§ 248 Abs 2 ASVG:** „Der besondere Steigerungsbetrag beträgt für Beiträge zur Höherversicherung für Versicherungszeiten aus der Zeit
  vor dem 1. Jänner 1956 monatlich 1 vH der Beiträge zur Höherversicherung.“
* **§ 248a ASVG:** „gelten als Beiträge zur Höherversicherung.“ „durch Berücksichtigung der Grundlagen dieser Beiträge zur freiwilligen
  Versicherung bei der Ermittlung der Teilgutschrift nach § 12 Abs. 1 APG das 420fache der täglichen Höchstbeitragsgrundlage im
  jeweiligen Kalenderjahr nicht überschritten wird.“
* **§ 248b ASVG:** „im Ausmaß von 5,5 vH der allgemeinen Beitragsgrundlage auf Antrag als zur Höherversicherung entrichtet.“
* **§ 248c Abs 1 ASVG:** „Wird neben dem Bezug einer Alterspension (Knappschaftsalterspension) ab dem Monatsersten nach Erreichung des
  Regelpensionsalters eine die Pflichtversicherung nach diesem Bundesgesetz oder dem GSVG oder dem BSVG begründende Erwerbstätigkeit
  ausgeübt“
* **§ 248c Abs 3 ASVG:** „Der besondere Höherversicherungsbetrag gebührt ab jenem Kalenderjahr, das dem Kalenderjahr der Aufnahme der
  Erwerbstätigkeit folgt;“

* **§ 828 Abs 2 ASVG:** „§ 248c samt Überschrift tritt mit Ablauf des 31. Dezember 2026 außer Kraft.“
* **§ 828 Abs 3 ASVG:** „§ 248c in der am 31. Dezember 2026 geltenden Fassung ist auf Beiträge, die für Zeiten vor dem
  1. Jänner 2027 geleistet werden, weiterhin anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 248 bis 250 nicht abgefragt.

## Annahmen und Lesarten

* Die Vervielfachungsfaktoren (§ 248 Abs 4, § 248c Abs 2) setzt eine Verordnung fest; sie sind Eingaben (`none` = unbekannt).
* Die Aufwertung der alten Beiträge (§ 248 Abs 2 und 3) rechnet das Modell nicht; die Eingaben sind aufgewertete Beträge.

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Geprüft am 30. Dezember 2026 mit tools/mutiere.py für das ganze Modul: 46 Mutanten, 44 gültig, 44 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition).

## Nicht modelliert

* @nicht-modelliert 10008147/p828@NOR40280818/abs1: Inkrafttreten anderer Bestimmungen, siehe `ASVG.Beitragsgrundlage`.
* @nicht-modelliert 10008147/p828@NOR40280818/abs4: Evaluierungsbericht an den Nationalrat; kein Anspruch.
* @nicht-modelliert 10008147/p248/abs1/satz2: Geltungsbereich der Abs 2 bis 5; die Regeln stehen in diesen.
* @nicht-modelliert 10008147/p248/abs2/satz1: Beträge nach den Anlagen 3 und 4 für Zeiten vor 1956, Katalog alter Beitragsklassen.
* @nicht-modelliert 10008147/p248/abs2/lita: Katalog (Anlage 3).
* @nicht-modelliert 10008147/p248/abs2/litb: Katalog (Anlage 4).
* @nicht-modelliert 10008147/p248/abs2/s1/satz1: Aufwertung alter Beiträge mit Faktoren nach § 108c, Rechenvorschrift für alte Zeiten.
* @nicht-modelliert 10008147/p248/abs3/satz1: Aufwertung nach § 108c, Rechenvorschrift für alte Zeiten.
* @nicht-modelliert 10008147/p248/abs4/satz3: Zustimmung des Hauptausschusses zur Verordnung, Organisationsnorm.
* @nicht-modelliert 10008147/p248c/abs2/satz2: Festsetzung des Faktors durch Verordnung; Faktor ist Eingabe.
* @nicht-modelliert 10008147/p249/abs1/satz1: Annahme der Höherversicherung für deckende Zeiten 1927 bis 1955, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p249/abs1/satz2: Hundertsätze für sich deckende alte Zeiten.
* @nicht-modelliert 10008147/p249/abs1/lita: Hundertsatz für alte Zeiten.
* @nicht-modelliert 10008147/p249/abs1/litb: Hundertsatz für alte Zeiten.
* @nicht-modelliert 10008147/p249/abs1/s1: Vorrang bei knappschaftlichen Zeiten, alte Zeiten.
* @nicht-modelliert 10008147/p249/abs2: Ausnahme für Beitragszeiten 1939 bis 1942.
* @nicht-modelliert 10008147/p249/abs3: Entsprechende Anwendung für Sonderzahlungen alter Zeiten.
* @nicht-modelliert 10008147/p250/abs1/satz1: Sonderrecht für Mitglieder ehemaliger Sonderversicherungsanstalten am 31. Dezember 1938/1939.
* @nicht-modelliert 10008147/p250/abs1/satz2: Gesetzeszitat (Fortsetzung des vorigen Satzes).
* @nicht-modelliert 10008147/p250/abs1/satz3: Personenkreis des Sonderrechts 1938/1939.
* @nicht-modelliert 10008147/p250/abs2/satz1: Ersatzbemessungsgrundlage alter Bescheide.
* @nicht-modelliert 10008147/p250/abs2/satz2: Anwendungsbereich dieser Grundlage.
* @nicht-modelliert 10008147/p250/abs3: Betrag für alte Beitragsklasse J.
* @nicht-modelliert 10008147/p250/abs4/satz1: Angenommene Höherversicherung für alte Beitragsklassen.
* @nicht-modelliert 10008147/p250/abs4/lita: Betrag für alte Beiträge.
* @nicht-modelliert 10008147/p250/abs4/litb: Betrag für alte Beiträge.
* @nicht-modelliert 10008147/p250/abs4/litc: Betrag für alte Beiträge.
* @nicht-modelliert 10008147/p250/abs4/s1: Aufwertung dieser Beiträge.
-/

-- Modultabelle: §§ 248 bis 250 ASVG (besonderer Steigerungsbetrag, freiwillige Beiträge, erwerbstätige Pensionsbezieher) | `asvg_freiwillige_zur_hoeherversicherung`, `asvg_besonderer_hoeherversicherungsbetrag_ab`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Hoeherversicherung248

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 248 Abs 1 bis 3: Monatlicher besonderer Steigerungsbetrag für Zeiten vor 1986 (1 vH der aufgewerteten Beiträge), in Cent mal 100;
    bei der Knappschaftspension die Hälfte. Beiträge in Cent.
    @key 10008147/p248/abs1/satz1
    @key 10008147/p248/abs1/satz3
    @key 10008147/p248/abs2/s1/satz2
    @key 10008147/p248/abs3/satz2 -/
def alterSteigerungsbetrag (beitraegeAufgewertet : Nat) (knappschaft : Bool) : Nat :=
  if knappschaft then beitraegeAufgewertet / 2 else beitraegeAufgewertet

theorem asvg_knappschaft_halb : alterSteigerungsbetrag 100000 false = 100000 ∧ alterSteigerungsbetrag 100000 true = 50000 := by decide

/-- § 248 Abs 4 und 5: Für Zeiten ab 1986 ist der Beitrag je Kalenderjahr mit dem Aufwertungsfaktor und dem verordneten Faktor zu
    vervielfachen; der monatliche Betrag ist die Summe über die Jahre. Posten: (aufgewerteter Beitrag, Faktor in Millionstel); fehlt
    ein Faktor, ist das Ergebnis unbekannt. Ergebnis in Cent mal 1 000 000.
    @key 10008147/p248/abs4/satz1
    @key 10008147/p248/abs4/satz2
    @key 10008147/p248/abs5 -/
def neuerSteigerungsbetrag : List (Nat × Option Nat) → Option Nat
  | [] => some 0
  | (b, some f) :: rest => (neuerSteigerungsbetrag rest).map (fun s => b * f + s)
  | (_, none) :: _ => none

theorem asvg_summe_der_jahre :
    neuerSteigerungsbetrag [(1000, some 5000), (2000, some 4000)] = some 13000000 ∧
    neuerSteigerungsbetrag [(1000, some 5000), (2000, none)] = none ∧ neuerSteigerungsbetrag [] = some 0 := by decide

/-- § 248a: Beiträge zur freiwilligen Versicherung für Monate nach 1938, die am Stichtag auch Pflicht- oder leistungswirksame
    Ersatzmonate sind, gelten als Höherversicherung; nicht bei Ersatzmonaten nach §§ 227a, 228a und nicht, wenn die Grundlagen in der
    Teilgutschrift des Pensionskontos das 420fache der täglichen Höchstbeitragsgrundlage nicht übersteigen.
    @key 10008147/p248a/t1/satz1
    @key 10008147/p248a/t1/satz2
    @key 10008147/p248a/z1
    @key 10008147/p248a/z2 -/
def freiwilligZurHoeherversicherung (monatNach1938 auchPflichtOderErsatzmonat ersatzmonat227a228a : Bool)
    (imPensionskontoUnter420 : Bool) : Bool :=
  monatNach1938 && auchPflichtOderErsatzmonat && !ersatzmonat227a228a && !imPensionskontoUnter420

theorem asvg_freiwillige_zur_hoeherversicherung :
    freiwilligZurHoeherversicherung true true false false = true ∧ freiwilligZurHoeherversicherung true false false false = false ∧
    freiwilligZurHoeherversicherung true true true false = false ∧ freiwilligZurHoeherversicherung true true false true = false ∧
    freiwilligZurHoeherversicherung false true false false = false := by decide

/-- § 248b: Versicherte, die wegen Stilllegung oder Einschränkung eines knappschaftlichen Betriebs am Stichtag nicht knappschaftlich
    zugehörig sind und Beiträge aus bergmännischer Arbeit entrichtet haben: auf Antrag 5,5 vH der allgemeinen Beitragsgrundlage
    (Cent mal 1000) als zur Höherversicherung entrichtet, sonst nicht.
    @key 10008147/p248b/t1 -/
def knappschaftlicheAnrechnung (ausgeschiedenWegenStillegung bergmaennisch antrag : Bool) (grundlage : Nat) : Nat :=
  if ausgeschiedenWegenStillegung && bergmaennisch && antrag then 55 * grundlage else 0

theorem asvg_knappschaft_5_5 :
    knappschaftlicheAnrechnung true true true 100000 = 5500000 ∧ knappschaftlicheAnrechnung true true false 100000 = 0 ∧
    knappschaftlicheAnrechnung false true true 100000 = 0 := by decide

/-- § 248c Abs 1: Besonderer Höherversicherungsbetrag bei Erwerbstätigkeit neben der Alterspension ab dem Monatsersten nach dem
    Regelpensionsalter, bei versicherungspflichtiger Erwerbstätigkeit oder einem Anrechnungsbetrag nach § 13 Bundesbezügegesetz (Satz 2: ist der Tag selbst ein Monatserster, gilt er; der Aufrufer prüft `abMonatserstem` so).
    § 828 Abs 2 und 3: Die Bestimmung ist mit Ablauf des 31. Dezember 2026 außer Kraft, gilt aber für Beiträge weiter, die für
    Zeiten vor dem 1. Jänner 2027 geleistet werden (`beitragszeit`: ein Tag der Zeit, für die der Beitrag geleistet wird).
    @key 10008147/p248c/abs1/satz1
    @key 10008147/p248c/abs1/satz2
    @key 10008147/p828@NOR40280818/abs2
    @key 10008147/p828@NOR40280818/abs3 -/
def gebuehrtBetrag (beitragszeit : Grundlagen.Datum)
    (alterspensionBezug abMonatserstem pflichtversicherteTaetigkeit anrechnungsbetragBezG : Bool) : Bool :=
  Grundlagen.Datum.le beitragszeit ⟨2026, 12, 31⟩ && alterspensionBezug && abMonatserstem
    && (pflichtversicherteTaetigkeit || anrechnungsbetragBezG)

theorem asvg_hoeherversicherungsbetrag_voraussetzungen :
    gebuehrtBetrag ⟨2026, 6, 1⟩ true true true false = true ∧ gebuehrtBetrag ⟨2026, 6, 1⟩ true true false true = true ∧
    gebuehrtBetrag ⟨2026, 6, 1⟩ false true true true = false ∧ gebuehrtBetrag ⟨2026, 6, 1⟩ true false true true = false ∧
    gebuehrtBetrag ⟨2026, 6, 1⟩ true true false false = false ∧
    gebuehrtBetrag ⟨2026, 12, 31⟩ true true true false = true ∧ gebuehrtBetrag ⟨2027, 1, 1⟩ true true true false = false := by decide

/-- § 248c Abs 2 (nur Beiträge für Zeiten vor 2027, § 828 Abs 3): Betrag = nach 2003 geleistete Beiträge mal Faktor (Millionstel; `none` unbekannt), in Cent mal 1 000 000.
    @key 10008147/p248c/abs2/satz1 -/
def besondererBetrag (beitraegeNach2003 : Nat) (faktor : Option Nat) : Option Nat := faktor.map (fun f => beitraegeNach2003 * f)

theorem asvg_besonderer_betrag : besondererBetrag 1000 (some 5000) = some 5000000 ∧ besondererBetrag 1000 none = none := by decide

/-- § 248c Abs 3: Der Betrag gebührt ab dem Jahr nach Aufnahme der Tätigkeit; die daraus zustehende Leistung ab dem Jahr nach der
    erstmaligen Festsetzung. `jahr` ist das Jahr der Aufnahme (Satz 1) oder der ersten Festsetzung (Satz 2).
    @key 10008147/p248c/abs3/satz1
    @key 10008147/p248c/abs3/satz2 -/
def besondererBetragAb (jahr : Nat) : Nat := jahr + 1

theorem asvg_besonderer_hoeherversicherungsbetrag_ab : besondererBetragAb 2026 = 2027 := by decide

end AustrianLawLean.ASVG.Hoeherversicherung248
