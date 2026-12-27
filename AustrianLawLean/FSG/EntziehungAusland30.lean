import AustrianLawLean.FSG.EntziehungEnde27

/-!
# Entziehung bei ausländischen Führerscheinen (§ 30 FSG)

Ohne Wohnsitz in Österreich gibt es ein Lenkverbot, mit Wohnsitz wird die ausländische Lenkberechtigung entzogen; danach braucht es einen österreichischen Führerschein.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 30 (`NOR40216165`) FSG, Gesetzesnummer `10012723`. Gerechnet wird Abs 1 ab dem 19. Jänner 2013 (gelesene Fassung an diesem Tag wortgleich) und Abs 2 ab dem 1. September 2019 (§ 43 Abs 27 FSG); davor ist die Antwort `offen`.

§ 30 Abs 1 FSG: „Dem Besitzer einer ausländischen EWR- oder Nicht-EWR-Lenkberechtigung, der keinen Wohnsitz (§ 5 Abs. 1 Z 1) in Österreich hat, ist das Recht, von seiner Lenkberechtigung Gebrauch zu machen, abzuerkennen, wenn Gründe für die Entziehung der Lenkberechtigung vorliegen.“

§ 30 Abs 2 FSG (Satz 4): „Im Fall einer Nicht-EWR-Lenkberechtigung ist auf Antrag eine österreichische Lenkberechtigung gemäß § 23 zu erteilen; wenn die Entziehungsdauer länger als 18 Monate war, ist in beiden Fällen eine österreichische Lenkberechtigung nach Ablegung einer praktischen Fahrprüfung zu erteilen.“

§ 30 Abs 2 FSG (Satz 8): „Eine Entziehung der Lenkberechtigung eines anderen EWR-Staates oder eines Nicht-EWR-Staates ist auszusprechen, wenn eine Person eine Lenkberechtigung in diesem Staat zu einem Zeitpunkt erworben hat, zu dem die Person ihren Wohnsitz (§ 5 Abs. 1 Z 1) in Österreich und nicht im Ausstellungsstaat des Führerscheines hatte.“

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG §30“ (43 Rechtssätze, Titel gesichtet, die genannten gelesen). Rechtsprechung des EuGH zur Anerkennung ausländischer Führerscheine wurde nicht gelesen.

* VwGH 6. 7. 2020, Ra 2018/11/0122 (ECLI:AT:VWGH:2020:RA2018110122.L07): Ob entzogen oder ein Lenkverbot ausgesprochen wird, hängt am Wohnsitz im Sinn der Richtlinie 2006/126/EG.
* VwGH 27. 5. 2014, Ra 2014/11/0002 (ECLI:AT:VWGH:2014:RA2014110002.L01): Die Entziehung einer ausländischen Berechtigung nach Satz 6 und 7 ist nicht mehr zulässig, wenn die österreichische schon erloschen ist.
* VwGH 27. 5. 2014, 2013/11/0068 (ECLI:AT:VWGH:2014:2013110068.X01): Erwerb und Entziehung müssen während der aufrechten österreichischen Entziehung liegen.
* VwGH 7. 7. 2015, Ra 2015/11/0028 (ECLI:AT:VWGH:2015:RA2015110028.L02): Zur gegenseitigen Anerkennung von Führerscheinen und zum Wohnsitz bei der Ausstellung (EuGH C-467/10, Akyüz, dort zitiert).

## Befunde

**Befund:** Der Wohnsitz entscheidet zwischen Lenkverbot und Entziehung (`fsg_wohnsitz_entscheidet`). Wer während eines österreichischen Entzugs hier wohnend und ohne Wohnsitz im anderen Staat dort einen Führerschein macht, für den gibt das Gesetz zwei Anordnungen, und ihr Verhältnis ist offen (`fsg_erwerb_trotz_entzug`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Satz 8 ordnet eine Entziehung an, nennt aber keine Dauer. Ob und wie die unionsrechtliche Anerkennung das begrenzt, ist hier nicht geprüft.
* Treffen die Voraussetzungen von Satz 6 und 7 (Erwerb während des österreichischen Entzugs: Dauer bis zum Ende) und von Satz 8 (kein Wohnsitz im Ausstellungsstaat: ohne Dauer) zusammen, sagt der Text nicht, was gilt; die VwGH-Suche in den Rechtssätzen zu § 30 ergab nichts dazu.

## Annahmen

* Funktionen ohne Datum gelten für den heutigen Text (27. Dezember 2026); frühere Fassungen prüfen sie nicht.
* **Lesart § 30 Abs 1 Satz 3:** ‚Bis zum Ablauf der festgesetzten Frist oder bis zur Ausreise‘ lesen wir als: bis zum früheren der beiden Ereignisse.
* Ob Gründe für die Entziehung vorliegen, ist eine Wertung nach §§ 7, 24 und 25.

## Nicht modelliert

* @nicht-modelliert 10012723/p30/abs1/satz4: Mitteilung an die Ausstellungsbehörde ‚sofern dies möglich ist‘.
* @nicht-modelliert 10012723/p30/abs2/satz2: Sachverhaltsdarstellung an die Ausstellungsbehörde.
* @nicht-modelliert 10012723/p30/abs2/satz5: Übermittlung des ausländischen Führerscheins nach Ausstellung des österreichischen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 30 FSG (ausländische Führerscheine: Lenkverbot, Entziehung, danach österreichischer Führerschein) | `fsg_wohnsitz_entscheidet`, `fsg_neuer_fuehrerschein`, `fsg_erwerb_trotz_entzug`

set_option autoImplicit false

namespace AustrianLawLean.FSG.EntziehungAusland30

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag ist § 30 Abs 1 in der gelesenen Form gerechnet. -/
def stand2013 : Datum := ⟨2013, 1, 19⟩
/-- § 43 Abs 27 FSG: § 30 Abs 2 in der Fassung BGBl. I Nr. 76/2019. -/
def stand2019 : Datum := ⟨2019, 9, 1⟩

inductive Massnahme where
  /-- Keine Gründe für eine Entziehung. -/
  | keine
  /-- Lenkverbot (Aberkennung) unter Anwendung der §§ 24 Abs 1, 25, 26 und 29. -/
  | lenkverbot
  /-- Entziehung unter Anwendung der §§ 24 bis 29. -/
  | entziehung
  | offen
  deriving DecidableEq, Repr

/-- § 30 Abs 1 Satz 1 und 2, Abs 2 Satz 1: Ohne Wohnsitz in Österreich Lenkverbot, mit Wohnsitz Entziehung, wenn Gründe für die Entziehung vorliegen. Das Lenkverbot (Abs 1) ist ab dem 19. Jänner 2013, die Entziehung (Abs 2) ab dem 1. September 2019 gerechnet.
    * @key 10012723/p30/abs1/satz1
    * @key 10012723/p30/abs1/satz2
    * @key 10012723/p30/abs2/satz1 -/
def massnahme (tag : Datum) (wohnsitzInOesterreich gruende : Wertung) : Massnahme :=
  if tag.lt stand2013 then .offen
  else match gruende with
    | .nein => .keine
    | .offen => .offen
    | .ja => match wohnsitzInOesterreich with
      | .ja => if tag.lt stand2019 then .offen else .entziehung
      | .nein => .lenkverbot
      | .offen => .offen

theorem fsg_wohnsitz_entscheidet :
    massnahme ⟨2026, 1, 1⟩ .nein .ja = .lenkverbot ∧ massnahme ⟨2026, 1, 1⟩ .ja .ja = .entziehung ∧ massnahme ⟨2026, 1, 1⟩ .ja .nein = .keine ∧
    massnahme ⟨2026, 1, 1⟩ .ja .offen = .offen ∧ massnahme ⟨2026, 1, 1⟩ .offen .ja = .offen ∧ massnahme ⟨2019, 8, 31⟩ .ja .ja = .offen ∧
    massnahme ⟨2019, 8, 31⟩ .nein .ja = .lenkverbot ∧ massnahme ⟨2015, 1, 1⟩ .nein .ja = .lenkverbot ∧ massnahme ⟨2013, 1, 18⟩ .nein .ja = .offen ∧
    massnahme ⟨2013, 1, 19⟩ .nein .ja = .lenkverbot ∧ massnahme ⟨2013, 1, 18⟩ .ja .nein = .offen := by
  decide

/-- § 30 Abs 1 Satz 3: Der abgenommene Führerschein wird bis zum Ablauf der Frist oder bis zur Ausreise zurückbehalten. **Lesart** des ‚oder‘: bis zum früheren der beiden.
    * @key 10012723/p30/abs1/satz3 -/
def zurueckbehaltenBis (fristEnde : Datum) (ausreise : Option Datum) : Datum :=
  match ausreise with
  | some a => if a.lt fristEnde then a else fristEnde
  | none => fristEnde

theorem fsg_zurueckbehalten :
    zurueckbehaltenBis ⟨2026, 6, 1⟩ none = ⟨2026, 6, 1⟩ ∧ zurueckbehaltenBis ⟨2026, 6, 1⟩ (some ⟨2026, 2, 1⟩) = ⟨2026, 2, 1⟩ ∧
    zurueckbehaltenBis ⟨2026, 6, 1⟩ (some ⟨2026, 7, 1⟩) = ⟨2026, 6, 1⟩ := by
  decide

inductive Neu where
  /-- EWR: Antrag auf Erteilung einer österreichischen Lenkberechtigung. -/
  | antragOesterreichisch
  /-- Nicht-EWR: Erteilung auf Antrag nach § 23. -/
  | antragNachParagraf23
  /-- Dauer länger als 18 Monate: österreichische Lenkberechtigung nach praktischer Fahrprüfung. -/
  | mitPraktischerPruefung
  | offen
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Satz 3 und 4: Was nach Ablauf der Entziehungsdauer zu tun ist. Vorausgesetzt ist, dass nach Abs 2 entzogen wurde (Wohnsitz in Österreich) und die Dauer abgelaufen ist.
    * @key 10012723/p30/abs2/satz3
    * @key 10012723/p30/abs2/satz4 -/
def neuerFuehrerschein (tag : Datum) (ewr : Bool) (dauerUeber18 : Wertung) : Neu :=
  if tag.lt stand2019 then .offen
  else match dauerUeber18 with
    | .ja => .mitPraktischerPruefung
    | .offen => .offen
    | .nein => if ewr then .antragOesterreichisch else .antragNachParagraf23

theorem fsg_neuer_fuehrerschein :
    neuerFuehrerschein ⟨2026, 1, 1⟩ true .nein = .antragOesterreichisch ∧ neuerFuehrerschein ⟨2026, 1, 1⟩ false .nein = .antragNachParagraf23 ∧
    neuerFuehrerschein ⟨2026, 1, 1⟩ true .ja = .mitPraktischerPruefung ∧ neuerFuehrerschein ⟨2026, 1, 1⟩ false .ja = .mitPraktischerPruefung ∧
    neuerFuehrerschein ⟨2026, 1, 1⟩ true .offen = .offen ∧ neuerFuehrerschein ⟨2019, 8, 31⟩ true .nein = .offen := by
  decide

/-- Wie der ausländische Führerschein erworben wurde. -/
structure Erwerb where
  wohnsitzBeimErwerbInOesterreich : Bool
  wohnsitzBeimErwerbImAusstellungsstaat : Bool
  /-- Beim Erwerb war die österreichische Lenkberechtigung wegen mangelnder Verkehrszuverlässigkeit entzogen. -/
  waehrendEntzug : Bool

inductive Folge where
  /-- Satz 6 und 7: entziehen, bis die österreichische Entziehungsdauer endet. -/
  | entziehungBisEnde
  /-- Satz 8: entziehen, ohne genannte Dauer. -/
  | entziehungOhneDauer
  /-- Diese Sätze greifen nicht; das heißt nicht, dass der Führerschein gilt. -/
  | keineNachDiesenSaetzen
  | offen
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Satz 6 bis 8: während eines österreichischen Entzugs erworbener oder ohne Wohnsitz im Ausstellungsstaat erworbener ausländischer Führerschein. Treffen Satz 6 und 7 mit Satz 8 zusammen (Wohnsitz hier und nicht im Ausstellungsstaat, während des Entzugs), ist `offen`: Wie die Sätze zueinander stehen, sagt der Text nicht. `entzugVorbei` sagt, dass die österreichische
    Entziehung schon abgelaufen oder erloschen ist: Dann greifen Satz 6 und 7 nicht mehr (VwGH Ra 2014/11/0002).
    * @key 10012723/p30/abs2/satz6
    * @key 10012723/p30/abs2/satz7
    * @key 10012723/p30/abs2/satz8 -/
def erwerbsfolge (tag : Datum) (e : Erwerb) (entzugVorbei : Bool) : Folge :=
  if tag.lt stand2019 then .offen
  else if e.wohnsitzBeimErwerbInOesterreich && !e.wohnsitzBeimErwerbImAusstellungsstaat then
    (if e.waehrendEntzug && !entzugVorbei then .offen else .entziehungOhneDauer)
  else if e.wohnsitzBeimErwerbInOesterreich && e.waehrendEntzug && !entzugVorbei then .entziehungBisEnde
  else .keineNachDiesenSaetzen

theorem fsg_erwerb_trotz_entzug :
    erwerbsfolge ⟨2026, 1, 1⟩ ⟨true, true, true⟩ false = .entziehungBisEnde ∧ erwerbsfolge ⟨2026, 1, 1⟩ ⟨true, true, true⟩ true = .keineNachDiesenSaetzen ∧
    erwerbsfolge ⟨2026, 1, 1⟩ ⟨true, false, false⟩ true = .entziehungOhneDauer ∧ erwerbsfolge ⟨2026, 1, 1⟩ ⟨true, false, true⟩ false = .offen ∧
    erwerbsfolge ⟨2026, 1, 1⟩ ⟨true, false, true⟩ true = .entziehungOhneDauer ∧ erwerbsfolge ⟨2026, 1, 1⟩ ⟨true, false, false⟩ false = .entziehungOhneDauer ∧
    erwerbsfolge ⟨2026, 1, 1⟩ ⟨true, true, false⟩ false = .keineNachDiesenSaetzen ∧
    erwerbsfolge ⟨2026, 1, 1⟩ ⟨false, false, true⟩ false = .keineNachDiesenSaetzen ∧ erwerbsfolge ⟨2019, 8, 31⟩ ⟨true, false, false⟩ false = .offen := by
  decide

/-- Am 1. September 2019 gilt die gerechnete Fassung, am Tag davor ist sie nicht gerechnet. -/
theorem fsg_ausland_stichtag :
    massnahme ⟨2019, 9, 1⟩ .ja .ja = .entziehung ∧ massnahme ⟨2019, 8, 31⟩ .ja .ja = .offen ∧
    neuerFuehrerschein ⟨2019, 9, 1⟩ true .nein = .antragOesterreichisch ∧ erwerbsfolge ⟨2019, 9, 1⟩ ⟨false, true, false⟩ false = .keineNachDiesenSaetzen := by
  decide

end AustrianLawLean.FSG.EntziehungAusland30
