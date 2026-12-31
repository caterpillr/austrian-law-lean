import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# GSVG: Schlussbestimmungen, erster Teil: Verträge, Inkrafttreten und Besitzstände (§§ 251 bis 306)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 251 (`NOR12098762`),
§ 252 (`NOR12098763`), § 253 (`NOR12098764`), § 253a (`NOR12098765`), § 254 (`NOR40122588`), § 254a (`NOR40151897`),
§ 255 (`NOR12098767`), § 256 (`NOR12116076`), § 257 (`NOR12116077`), § 258 (`NOR12116078`), § 259 (`NOR40027141`), § 260 (`NOR40043359`),
§ 261 (`NOR12116081`), § 262 (`NOR12116082`), § 263 (`NOR12116083`), § 264 (`NOR12116084`), § 265 (`NOR12116085`),
§ 266 (`NOR40022494`), § 267 (`NOR12116087`), § 268 (`NOR12116088`), § 269 (`NOR40015886`), § 270 (`NOR12116090`),
§ 271 (`NOR12116132`), § 272 (`NOR12116092`), § 275 (`NOR12116096`), § 277 (`NOR12117014`), § 278 (`NOR12117015`),
§ 279 (`NOR40022498`), § 280 (`NOR40023272`), § 282 (`NOR12117789`), § 283 (`NOR40003615`), § 284 (`NOR40262243`),
§ 285 (`NOR40011973`), § 287 (`NOR40015879`), § 288 (`NOR40061383`), § 289 (`NOR40015889`), § 289a (`NOR40022500`),
§ 290 (`NOR40022037`), § 292 (`NOR40034706`), § 293 (`NOR40023273`), § 294 (`NOR40055177`), § 295 (`NOR40038780`),
§ 296 (`NOR40038781`), § 296a (`NOR40050035`), § 297 (`NOR40043363`), § 299 (`NOR40043365`), § 300 (`NOR40050037`),
§ 301 (`NOR40050038`), § 302 (`NOR40050455`), § 303 (`NOR40050456`), § 304 (`NOR40053818`), § 305 (`NOR40055179`),
§ 306 (`NOR40251090`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Ergänzend gelesen: § 298 Abs 3 GSVG, `NOR40196050`.

Die meisten dieser Bestimmungen ordnen Inkrafttreten an oder sind abgelaufen (Einmalzahlungen, Zulagen, Anpassungen). Was
noch wirken kann, ist gerechnet: der Besitzstand von Angehörigen, Kinderzuschuss und Funktionärspensionen, die Anrechnung
alter Ersatzzeiten nach Jahrgang, die Beitragserstattung bei alten Stichtagen, die Witwenpension nach Todesfällen ab Juni 2004
und Schulmonate für die Wartezeit auf Leistungen bei Todesfällen.

Zitate:
* **§ 257 Abs 2 GSVG:** „bleibt auch über das Ende der Angehörigeneigenschaft aufrecht, solange die Voraussetzungen für einen
  am 31. August 1992 bestandenen Leistungsanspruch gegeben sind.“
* **§ 259 Abs 11 GSVG:** „dass der Kinderzuschuss ab 1. Jänner 2002 mindestens 29,07 € beträgt.“
* **§ 260 Abs 6a GSVG:** „einen Pensionssicherungsbeitrag in der Höhe von 3,3% zu leisten.“
* **§ 304 GSVG:** „auf Versicherungsfälle des Todes anzuwenden, die nach dem 1. Juni 2004 eingetreten sind.“
* **§ 306 Abs 7 GSVG:** „weiterhin als Versicherungsmonate für die Erfüllung der Wartezeit für Leistungen aus dem
  Versicherungsfall des Todes zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt (außer §§ 259, 273, 276, 298 und 306, siehe `GSVG.UebergangAlter` und `GSVG.UebergangPflicht`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 270 Abs 1 Satz 2 lässt für Geburten vor dem 1. Juli 1997 §§ 4 Abs 2 Z 7, 116a Abs 5 Z 1 und Abs 6 und 122 Abs 2 Z 2 in der
  Fassung vom 30. Juni 1997 weiter gelten; § 116a wurde danach mehrfach geändert. Ob die spätere Fassung das überlagert, ist
  offen und hier nicht gerechnet; `GSVG.PvZeiten` kennt den Geburtstag des Kindes dafür nicht.
* § 304 tritt mit 1. Juli 2004 in Kraft, gilt aber für Todesfälle nach dem 1. Juni 2004.

## Befunde

* **Ersatzzeiten ohne Beiträge nach Jahrgang (`anrechnung_266`):** Schul- und Studienmonate zählten ohne Nachkauf bei Männern nur
  bis zum Jahrgang 1941 und bei Frauen bis 1946, und je jünger, desto weniger.
* **Kinderzuschuss mindestens 29,07 Euro (`kinderzuschuss_259_beispiele`):** Wer den Zuschuss seit 1993 weiterbezieht, bekommt ab
  2002 mindestens diesen Betrag, solange die Voraussetzungen bestehen.

## Annahmen

* Die Voraussetzungen der alten Ansprüche (‚solange die Voraussetzungen gegeben sind‘) sind Eingaben.
* § 266 Abs 7 nennt Sechstel des Ausmaßes; das Ergebnis ist die Zahl der Sechstel.
* Mutationsprüfung: `<` statt `≤` beim Grenzjahrgang in `sechstel266` ist gleichwertig (die nächste Stufe gibt dort auch 6).

## Nicht modelliert

@nicht-modelliert p251: Verträge mit Ärzten und Vertragspartnern von 1978 gelten als Verträge dieses Gesetzes
@nicht-modelliert p252: Erhöhungen der Einheitswerte nach dem Abgabenänderungsgesetz 1976 für Zeiträume ab 1979, durch spätere Feststellungen überholt
@nicht-modelliert p253: Außerkrafttreten der früheren Versicherungsgesetze
@nicht-modelliert p253a: Verweise gelten in der jeweils geltenden Fassung, wenn nichts anderes bestimmt ist; die Module geben die Fassung je Verweis an (§ 194 auf 2013)
@nicht-modelliert p254: Zuständigkeit für die Vollziehung, ohne Folge für Versicherte
@nicht-modelliert p254a: Aufgabe in unmittelbarer Bundesverwaltung, ohne Folge für Versicherte
@nicht-modelliert p255: Inkrafttreten 1979 und Vorbereitungsmaßnahmen
@nicht-modelliert p256/abs1: Inkrafttreten der 18. Novelle
@nicht-modelliert p256/abs2-3: Weiterversicherung und Beiträge nach altem Recht nur bis 1992
@nicht-modelliert p256/abs4-7: Inkrafttreten und Anwendung der Neuregelungen nach Stichtag 1990 und 1991
@nicht-modelliert p257/abs1: Inkrafttreten
@nicht-modelliert p257/abs3-4: § 128 Abs 2 Z 1 je nach dem 18. Geburtstag des Kindes bis 1992; diese Kinder sind älter als die Altersgrenzen der Waisenpension, ein Fortbezug wegen Erwerbsunfähigkeit wäre nach den damaligen Fassungen zu prüfen, die nicht gelesen sind
@nicht-modelliert p258: Inkrafttreten
@nicht-modelliert p260/abs1: Inkrafttreten der 20. Novelle
@nicht-modelliert p260/abs2: Übergang der Verwaltungskörper 1993 und 1994
@nicht-modelliert p260/abs3-6: Anwartschaften früherer Funktionäre nach § 197 Abs 5 in der Fassung 1993, die nicht gelesen ist
@nicht-modelliert p260/abs7-8: Bundesbeiträge zu Liegenschaften und Umbauten
@nicht-modelliert p261: Inkrafttreten
@nicht-modelliert p262: Inkrafttreten und Anwendung des § 145 auf Todesfälle mit Stichtag ab 1995; § 145 ist seither neu gefasst
@nicht-modelliert p263: Inkrafttreten und Anwendung auf Stichtage nach Juni 1995
@nicht-modelliert p264: Inkrafttreten
@nicht-modelliert p265: Inkrafttreten
@nicht-modelliert p266/abs1: Inkrafttreten
@nicht-modelliert p266/abs2-3: Vorschusszahlungen an Pensionsbezieher vom Dezember 1996
@nicht-modelliert p266/abs4: Anwendung bei Unterbringungen ab Juli 1996
@nicht-modelliert p266/abs5-6: Nachkauf von Ersatzzeiten mit Anträgen bis 1996; Teilbeträge und Fristen der damaligen Verfahren
@nicht-modelliert p266/abs8: Verordnungsermächtigung
@nicht-modelliert p266/abs9: Ersatz der 450 Versicherungsmonate im § 131, der mit 30. Juni 2004 außer Kraft ist (§ 298 Abs 2 Z 2)
@nicht-modelliert p266/abs10: Erstattung bei pensionsfreien Dienstverhältnissen vor Juli 1996; überlagert von § 294 Abs 4, der § 172 Abs 3 neu auch auf frühere Aufnahmen anwendet
@nicht-modelliert p266/abs11: Anpassungsfaktor 1997
@nicht-modelliert p266/abs12-15: zusätzliche Ausgleichszulage 1997
@nicht-modelliert p266/abs17: Aufwand der Zulage trägt der Bund
@nicht-modelliert p266/abs18-19: Berechnung der Pension für 1996 ältere Versicherte und Stichtage 1996
@nicht-modelliert p266/abs21: § 131c Abs 1 alt für Arbeitslosengeld vor 1996, vorzeitige Alterspension bei Arbeitslosigkeit ist abgeschafft
@nicht-modelliert p267: Inkrafttreten der 21. Novelle, Bescheide zu § 134 Abs 2 und Beiträge 1995
@nicht-modelliert p268: Inkrafttreten
@nicht-modelliert p269/abs1-2: Inkrafttreten
@nicht-modelliert p269/abs4: Ausführungsgesetze der Länder bis 1997
@nicht-modelliert p269/abs5: Krankenanstaltenverträge 1997 gelten fort als Verträge nach dem ASVG
@nicht-modelliert p269/abs6-7: Abrechnung von Anstaltspflege vor 1997 und Zusatzbeiträge 1997 bis 2000
@nicht-modelliert p270/abs1: Inkrafttreten; für Geburten vor Juli 1997 gelten §§ 4 Abs 2 Z 7, 116a Abs 5 Z 1 und Abs 6 und 122 Abs 2 Z 2 in der früheren Fassung, die nicht gelesen ist
@nicht-modelliert p270/abs2: Inkrafttreten
@nicht-modelliert p271: Inkrafttreten; bei Bezügebegrenzung gelten die Landesregeln den Bundesregeln gleich
@nicht-modelliert p272: Inkrafttreten
@nicht-modelliert p275: Inkrafttreten
@nicht-modelliert p277: zusätzliche Ausgleichszulage Jänner 1999
@nicht-modelliert p278: besondere Pensionszulage Juni 1999
@nicht-modelliert p279: Inkrafttreten
@nicht-modelliert p280/abs1-2: Inkrafttreten
@nicht-modelliert p280/abs3: § 46 alt nur für Klagen und Anträge vor Oktober 1999
@nicht-modelliert p282: Inkrafttreten
@nicht-modelliert p283: Pensionsanpassung 2000 mit Staffel nach dem Gesamtpensionseinkommen
@nicht-modelliert p284/abs1-2: Inkrafttreten
@nicht-modelliert p284/abs3-5: Weitergeltung für Erwerbsunfähigkeitspensionen mit Stichtag vor Juli 2000 und Anträge vom Mai 2000
@nicht-modelliert p284/abs6-7: Neubestellung der Versicherungsvertreter und Amtsdauer bis 2005
@nicht-modelliert p285: Inkrafttreten
@nicht-modelliert p287: Inkrafttreten; Antrag zur Weiterversicherung mit Pflege bis Ende 2001 abgelaufen
@nicht-modelliert p288/abs1-2: Inkrafttreten
@nicht-modelliert p288/abs4-5: Behandlungsbeitrag und Verpflegskosten 2001
@nicht-modelliert p289: zusätzliche Ausgleichszulage Februar 2001
@nicht-modelliert p289a: Inkrafttreten
@nicht-modelliert p290/abs1-2: Inkrafttreten
@nicht-modelliert p290/abs3: Umrechnung gespeicherter Schillingbeträge 2002
@nicht-modelliert p290/abs4: die Verordnung über Jungholz und Mittelberg gilt als Bundesgesetz weiter, mit 7,04 Schilling je D-Mark; die Verordnung ist nicht gelesen, Folge: Beitragsmonate dort brauchen diesen Kurs bei der Bemessung
@nicht-modelliert p292: Teilzeitbeihilfe für Geburten 2000 und 2001
@nicht-modelliert p293: Inkrafttreten und Gebühren nach 2001
@nicht-modelliert p294/abs1-2: Inkrafttreten
@nicht-modelliert p294/abs3: Barzahlungen ab 2002 gelten als verlangt, wenn schon vorher bar gezahlt wurde
@nicht-modelliert p294/abs4: § 172 Abs 3 gilt auch für Aufnahmen vor 2002, Rechtskraft steht nicht entgegen; wirkt auf `GSVG.PvUeberweisung`, das keinen Aufnahmetag braucht
@nicht-modelliert p294/abs5: Verträge über psychotherapeutische Leistungen bleiben gültig
@nicht-modelliert p294/abs6-7: alte Fassungen bis zum Inkrafttreten der Satzung, die inzwischen gilt (nicht geprüft)
@nicht-modelliert p295: Inkrafttreten, Übergang bis zur Satzung, Pflege-Weiterversicherung mit Antrag bis August 2003 und Teilzeitbeihilfe 2000 und 2001
@nicht-modelliert p296: Inkrafttreten
@nicht-modelliert p296a: Inkrafttreten
@nicht-modelliert p297: Inkrafttreten und Prozentsätze für 2004
@nicht-modelliert p299: Inkrafttreten
@nicht-modelliert p300: Inkrafttreten
@nicht-modelliert p301/abs1-2: Inkrafttreten
@nicht-modelliert p301/abs4-5: Bestellungen von Versicherungsvertretern ab 2004
@nicht-modelliert p302: Einmalzahlung 2004
@nicht-modelliert p303: Ersatzanspruch eines Landes wegen der Einmalzahlung 2004
@nicht-modelliert p305: Inkrafttreten

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 251 bis 306 GSVG | `anrechnung_266`, `kinderzuschuss_259_beispiele`, `witwen_304_grenze`

namespace AustrianLawLean.GSVG.UebergangLeistung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 257 Abs 2: Bleibt der Krankenversicherungsanspruch für Personen, die am 31. August 1992 Angehörige waren und es nach der
    Novelle nicht mehr sind? Nur solange die Voraussetzungen des damals bestandenen Anspruchs gegeben sind; `none` für
    andere Personen.
    @key p257/abs2 -/
def angehoerigeAnspruch (angehoerig1992 nichtMehrNachNovelle voraussetzungen : Bool) : Option Bool :=
  if angehoerig1992 && nichtMehrNachNovelle then some voraussetzungen else none

/-- § 259 Abs 11: der am 30. Juni 1993 bestandene Kinderzuschuss besteht, solange die Voraussetzungen gegeben sind, ab 2002
    mindestens 29,07 Euro; `none`, wenn er nicht bestand oder die Voraussetzungen wegfielen.
    @key p259/abs11/satz1
    @key p259/abs11/satz2 -/
def kinderzuschuss259 (bestand1993 voraussetzungen : Bool) (betragCent : Nat) (tag : Datum) : Option Nat :=
  if bestand1993 && voraussetzungen then
    some (if tag.lt ⟨2002, 1, 1⟩ then betragCent else max 2907 betragCent)
  else none

/-- Wer den Beitrag nach § 260 Abs 6a leistet. -/
inductive Zahler where
  /-- Bezieher einer Pension nach § 197 Abs 5 in der Fassung 1993 (3,3 vH der Leistung). -/
  | pensionsbezieher
  /-- Funktionäre nach § 260 Abs 3 (8 vH der Funktionsgebühr). -/
  | funktionaer
  deriving DecidableEq, Repr

/-- § 260 Abs 6a: Beitrag in Tausendstel Cent ab 1. Jänner 2004; davor nichts.
    @key p260/abs6a/satz1
    @key p260/abs6a/satz2 -/
def sicherungsbeitrag260 (z : Zahler) (betragCent : Nat) (tag : Datum) : Option Nat :=
  if tag.lt ⟨2004, 1, 1⟩ then none
  else some (match z with | .pensionsbezieher => betragCent * 33 | .funktionaer => betragCent * 80)

/-- § 260 Abs 6a Satz 2 zweiter Halbsatz: Macht der Träger von der Ermächtigung zur Entschädigung keinen Gebrauch, sind die
    Beiträge auf Antrag zu erstatten; sonst sagt der Satz nichts.
    @key p260/abs6a/satz2 -/
def beitragErstattung260 (entschaedigungGeleistet antrag : Bool) : Wertung :=
  if !entschaedigungGeleistet && antrag then ja else offen

/-- § 266 Abs 7: Sechstel, mit denen die Zeiten des § 116 Abs 7 ohne Beiträge anspruchswirksam bleiben; `none` für Jahrgänge,
    die die Bestimmung nicht nennt (Männer ab 1942, Frauen ab 1947).
    @key p266/abs7/satz1
    @key p266/abs7/z1
    @key p266/abs7/z2 -/
def sechstel266 (maennlich : Bool) (jahrgang : Nat) : Option Nat :=
  let grenze := if maennlich then 1936 else 1941
  if jahrgang ≤ grenze then some 6
  else if jahrgang ≤ grenze + 5 then some (6 - (jahrgang - grenze))
  else none

/-- § 298 Abs 3 Satz 1 und 2: Beitragserstattung nach § 33a; vor 2004 liegende Stichtage nur auf Antrag.
    @key p298/abs3/satz1
    @key p298/abs3/satz2 -/
def erstattung33a (stichtag : Datum) (antrag : Bool) : Bool := !stichtag.lt ⟨2004, 1, 1⟩ || antrag

/-- § 301 Abs 3: Der Antrag auf Verminderung der Beitragsgrundlage um Sanierungsgewinne ist erstmals für 2004 möglich.
    @key p301/abs3 -/
def sanierungsgewinnAb2004 (beitragsjahr : Nat) : Bool := decide (2004 ≤ beitragsjahr)

/-- § 304: § 145 Abs 2 bis 6a in der Fassung BGBl. I Nr. 78/2004 gilt für Todesfälle nach dem 1. Juni 2004.
    @key p304 -/
def witwenNeu304 (tod : Datum) : Bool := Datum.lt ⟨2004, 6, 1⟩ tod

/-- § 306 Abs 7: Zählt ein nach 2004 gelegener Monat des Besuches einer Bildungseinrichtung für die Wartezeit bei Leistungen
    aus dem Versicherungsfall des Todes? Für frühere Monate und andere Versicherungsfälle gibt diese Stelle keine Antwort.
    @key p306/abs7 -/
def schulmonatTodesfall (monat : Datum) (versicherungsfallTod : Bool) : Wertung :=
  if Datum.lt ⟨2004, 12, 31⟩ monat && versicherungsfallTod then ja else offen

/-! ## Sätze -/

theorem angehoerige_257 :
    angehoerigeAnspruch true true true = some true ∧ angehoerigeAnspruch true true false = some false ∧
    angehoerigeAnspruch false true true = none ∧ angehoerigeAnspruch true false true = none := by decide

/-- Kinderzuschuss vor und ab 2002, mit Ober- und Untergrenze. -/
theorem kinderzuschuss_259_beispiele :
    kinderzuschuss259 true true 2000 ⟨2001, 12, 31⟩ = some 2000 ∧ kinderzuschuss259 true true 2000 ⟨2002, 1, 1⟩ = some 2907 ∧
    kinderzuschuss259 true true 3000 ⟨2026, 1, 1⟩ = some 3000 ∧ kinderzuschuss259 false true 2000 ⟨2026, 1, 1⟩ = none ∧
    kinderzuschuss259 true false 2000 ⟨2026, 1, 1⟩ = none := by decide

theorem sicherungsbeitrag_260 :
    sicherungsbeitrag260 .pensionsbezieher 100000 ⟨2003, 12, 31⟩ = none ∧
    sicherungsbeitrag260 .pensionsbezieher 100000 ⟨2004, 1, 1⟩ = some 3300000 ∧
    sicherungsbeitrag260 .funktionaer 100000 ⟨2004, 1, 1⟩ = some 8000000 ∧
    beitragErstattung260 false true = ja ∧ beitragErstattung260 true true = offen ∧
    beitragErstattung260 false false = offen := by decide

/-- § 266 Abs 7 beidseitig jeder Stufe. -/
theorem anrechnung_266 :
    sechstel266 true 1936 = some 6 ∧ sechstel266 true 1937 = some 5 ∧ sechstel266 true 1938 = some 4 ∧
    sechstel266 true 1939 = some 3 ∧ sechstel266 true 1940 = some 2 ∧ sechstel266 true 1941 = some 1 ∧
    sechstel266 true 1942 = none ∧ sechstel266 false 1941 = some 6 ∧ sechstel266 false 1942 = some 5 ∧
    sechstel266 false 1946 = some 1 ∧ sechstel266 false 1947 = none := by decide

theorem erstattung_33a_grenze :
    erstattung33a ⟨2004, 1, 1⟩ false = true ∧ erstattung33a ⟨2003, 12, 31⟩ false = false ∧
    erstattung33a ⟨2003, 12, 31⟩ true = true := by decide

theorem sanierung_grenze : sanierungsgewinnAb2004 2003 = false ∧ sanierungsgewinnAb2004 2004 = true := by decide

theorem witwen_304_grenze : witwenNeu304 ⟨2004, 6, 1⟩ = false ∧ witwenNeu304 ⟨2004, 6, 2⟩ = true := by decide

theorem schulmonat_306 :
    schulmonatTodesfall ⟨2005, 1, 1⟩ true = ja ∧ schulmonatTodesfall ⟨2004, 12, 31⟩ true = offen ∧
    schulmonatTodesfall ⟨2005, 1, 1⟩ false = offen := by decide

end AustrianLawLean.GSVG.UebergangLeistung
