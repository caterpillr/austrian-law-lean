import AustrianLawLean.ASVG.Kindeseigenschaft
import AustrianLawLean.ASVG.Witwenpensionsausmass264

/-!
# Waisenpension, Abfertigung und Abfindung (§§ 265, 266 und 269 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 265 (`NOR40110546`), § 266
(`NOR12093783`), § 269 (`NOR40114494`).

Zitate:
* **§ 265 Abs 1 ASVG:** „gebührt eine Abfertigung in der Höhe des 35fachen der Witwen(Witwer-)pension, auf die sie (er) im Zeitpunkt der
  Schließung der neuen Ehe Anspruch gehabt hat, ausschließlich einer Ausgleichszulage, die in diesem Zeitpunkt gebührt hat.“
* **§ 265 Abs 2 ASVG:** „so lebt der Anspruch auf die Witwen(Witwer)pension (Abs. 1) auf Antrag wieder auf, wenn a) die Ehe nicht aus dem
  alleinigen oder überwiegenden Verschulden der in Abs. 1 bezeichneten Person aufgelöst worden ist oder b) bei Nichtigerklärung der Ehe diese
  Person als schuldlos anzusehen ist.“
* **§ 265 Abs 4 ASVG:** „Eine Anrechnung laufender Unterhaltsleistungen erfolgt nur in der Höhe eines Vierzehntels der jährlich tatsächlich
  zufließenden Unterhaltsleistung.“
* **§ 266 ASVG:** „Die Waisenpension beträgt für jedes einfach verwaiste Kind 40 vH, für jedes doppelt verwaiste Kind 60 vH einer nach dem
  verstorbenen Elternteil mit dem Hundertsatz 60 ermittelten Witwen(Witwer)pension nach § 264 Abs. 1.“
* **§ 269 Abs 1 Z 1 ASVG:** „sofern Hinterbliebenenpensionen nur mangels Erfüllung der Wartezeit (§ 236) nicht gebühren, jedoch mindestens
  ein Beitragsmonat vorliegt, die Witwe (der Witwer) oder der/die hinterbliebene eingetragene PartnerIn und zu gleichen Teilen die Kinder
  (§ 252);“
* **§ 269 Abs 2 ASVG:** „Die Abfindung beträgt im Falle des Abs. 1 Z. 1 das Sechsfache der Bemessungsgrundlage (§ 238), wenn aber weniger
  als sechs Versicherungsmonate vorliegen, die Summe der Monatsbeitragsgrundlagen (§ 242 Abs. 1) in diesen Versicherungsmonaten.“ „Im Falle
  des Abs. 1 Z. 2 beträgt die Abfindung das Dreifache der Bemessungsgrundlage (§ 238).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §265‘: 7 Treffer, alle gelesen; ‚§266‘: 1; ‚§269‘: 8, alle gelesen). VwGH und VfGH
nicht abgefragt.
* **OGH RS0084462** (`ECLI:AT:OGH0002:1990:RS0084462`): »Ein uneheliches Kind, dessen Vater nicht festgestellt ist, gilt nach dem Tode der
  Mutter als doppelt verwaistes Kind.«
* **OGH RS0085443** (`ECLI:AT:OGH0002:1995:RS0085443`): »Die wiederaufgelebte Witwenpension (Witwerpension) wird nur insoweit gewährt, wie
  der Anspruch aus der früheren Ehe die anzurechnenden Ansprüche aus der späteren Ehe übersteigt.«
* **OGH RS0108699** (`ECLI:AT:OGH0002:1997:RS0108699`): »Eine Witwenpension aus der späteren Ehe ist im Sinne des § 265 Abs 4 ASVG auf die
  wiederaufgelebte Witwenpension (aus einer früheren Ehe) anzurechnen.«
* **OGH RS0108701** (`ECLI:AT:OGH0002:1997:RS0108701`): Die anzurechnenden Einkünfte nach § 2 EStG sind ‚Nettoeinkünfte‘ (sinngemäß).
* **OGH RS0085435** (`ECLI:AT:OGH0002:1993:RS0085435`): »Bei Nichtigerklärung einer Ehe ist ein Ehegatte dann als schuldlos im Sinn des § 265
  Abs 2 lit b ASVG anzusehen, wenn ihm die Nichtigkeit nicht bekannt war.«
* **OGH RS0131967** (`ECLI:AT:OGH0002:2018:RS0131967`): »Eine Abfindung gemäß § 269 ASVG ist dann nicht zu zahlen, wenn der andere
  Vertragsstaat nach einem Abkommen über die soziale Sicherheit „unterjährige“ österreichische Versicherungszeiten zu übernehmen« (hat).
* **OGH RS0110819** (`ECLI:AT:OGH0002:1998:RS0110819`): »Unter einer bloß vorübergehenden Unterbrechung der ständigen Hausgemeinschaft im
  Sinne des § 269 Abs 1 Z 2 ASVG, die dem Abfindungsanspruch nicht entgegensteht, ist nur eine Unterbrechung für kurze Zeiträume zu
  verstehen.«

## Annahmen und Lesarten

* Beträge in Cent; rationale Ergebnisse, eine Rundung regelt der Text nicht.
* Zur mit dem Hundertsatz 60 ermittelten Pension nach § 264 Abs 1 gehören die 60 vH des besonderen Steigerungsbetrages, weil Abs 1 sie
  zuschlägt. § 264 Abs 2 bis 6a werden nicht angewendet (der Satz ist fest 60).
* Kinder und Geschwister teilen die Abfindung zu gleichen Teilen; im Fall des Abs 1 Z 1 liest das Modell ‚die Witwe … und zu gleichen
  Teilen die Kinder‘ so, dass der Ehegatte und die Kinder die Summe zu gleichen Teilen bekommen. Ob der Ehegatte die ganze Summe neben
  einem gleichen Anteil der Kinder erhält, ist nicht klar; `anteilZ1` zählt deshalb nur, wie viele teilen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 269 Abs 1 Z 1 sagt nicht klar, ob sich ‚zu gleichen Teilen‘ auch
auf den Ehegatten bezieht.

## Befunde

* **Waisenpension aus der 60er-Witwenpension** (`asvg_waisenpension_hoehe`): Ein einfach verwaistes Kind bekommt 24 vH, ein doppelt
  verwaistes 36 vH der Pension, ohne besonderen Steigerungsbetrag.
* **Unter sechs Versicherungsmonaten zählen die Beitragsgrundlagen** (`asvg_abfindung_hoehe`).

## Nicht modelliert

* @nicht-modelliert 10008147/p265/abs4/satz3: Verweis auf § 292 Abs 5 und 7 (Einkommen aus Land- und Forstwirtschaft); die Einkünfte sind
  Eingabe.
* Die Kindeseigenschaft selbst (§ 252) und der Antrag ab 18 stehen in `ASVG.Kindeseigenschaft`; wiederholt wird sie nicht.
* Die Rangfolge der Angehörigen nach § 269 Abs 1 Z 2 ist als Liste gerechnet; ‚unversorgt‘ ist Bewertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 265, 266, 269 ASVG (Abfertigung, Wiederaufleben, Waisenpension, Abfindung), OGH RS0084462, RS0085443, RS0131967 | `asvg_waisenpension_hoehe`, `asvg_abfindung_hoehe`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.HinterbliebeneAbfindung266

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 266: Waisenpension -/

/-- Verwaisung: ein Elternteil oder beide. -/
inductive Verwaisung where
  | einfach
  | doppelt
  deriving DecidableEq, Repr

/-- Doppelt verwaist ist, wessen Mutter tot ist und dessen Vater tot oder nicht festgestellt ist (RS0084462); sonst einfach. -/
def verwaisung (mutterTot vaterTot vaterFestgestellt : Bool) : Verwaisung :=
  if mutterTot && (vaterTot || !vaterFestgestellt) then .doppelt else .einfach

/-- § 266: Waisenpension je Monat in Cent. `pension`: Bemessungspension nach § 264 Abs 1 ohne besonderen Steigerungsbetrag.
    @key 10008147/p266/t1 -/
def waisenpension (pension besonderer : Rat) : Verwaisung → Rat
  | .einfach => 40 / 100 * (pension * 60 / 100 + besonderer * 60 / 100)
  | .doppelt => 60 / 100 * (pension * 60 / 100 + besonderer * 60 / 100)

theorem asvg_waisenpension_hoehe :
    waisenpension 200000 0 .einfach = 48000 ∧ waisenpension 200000 0 .doppelt = 72000 ∧ waisenpension 200000 10000 .einfach = 50400 ∧ waisenpension 200000 10000 .doppelt = 75600 ∧
    verwaisung true false false = .doppelt ∧ verwaisung true false true = .einfach ∧ verwaisung true true true = .doppelt ∧
    verwaisung false true true = .einfach := by decide +kernel

/-- Anspruch dem Grunde nach (§ 260): wie in `Kindeseigenschaft.waisenpension`; bis 18 ohne Antrag, danach mit Grund und Antrag. -/
def anspruchWaise (k : Kindeseigenschaft.Kind) (enkel antrag : Bool) (freiwilligendienst : Wertung) : Wertung :=
  Kindeseigenschaft.waisenpension k enkel antrag freiwilligendienst

theorem asvg_waisenpension_bis_wann :
    anspruchWaise (Kindeseigenschaft.ohneGrund 17) false false nein = ja ∧
    anspruchWaise (Kindeseigenschaft.ohneGrund 18) false true nein = nein ∧
    anspruchWaise (Kindeseigenschaft.lernend 26) false true nein = ja ∧
    anspruchWaise (Kindeseigenschaft.lernend 27) false true nein = nein := by decide

/-! ## § 265: Abfertigung und Wiederaufleben -/

/-- § 265 Abs 1: Abfertigung bei Wiederverehelichung in Cent: das 35fache der Witwenpension ohne Ausgleichszulage; nicht für die
    befristete Pension nach § 258 Abs 2.
    @key 10008147/p265/abs1 -/
def abfertigung (befristet : Bool) (witwenpensionOhneAusgleichszulage : Nat) : Option Nat :=
  if befristet then none else some (35 * witwenpensionOhneAusgleichszulage)

theorem asvg_abfertigung_35 : abfertigung false 100000 = some 3500000 ∧ abfertigung true 100000 = none := by decide

/-- Wie die neue Ehe endete. -/
inductive EheEnde where
  | tod
  | scheidung
  | aufhebung
  | nichtig
  deriving DecidableEq, Repr

/-- § 265 Abs 2: Lebt der Anspruch dem Grunde nach wieder auf? Auf Antrag; bei Scheidung oder Aufhebung nicht bei alleinigem oder
    überwiegendem Verschulden, bei Nichtigkeit nur, wenn die Person schuldlos ist (RS0085435: sie kannte die Nichtigkeit nicht). Der Tod des
    Ehegatten ist kein Verschuldensfall.
    @key 10008147/p265/abs2/satz1
    @key 10008147/p265/abs2/lita
    @key 10008147/p265/abs2/litb -/
def wiederaufleben (ende : EheEnde) (antrag alleinOderUeberwiegendSchuld schuldlos : Bool) : Bool :=
  antrag && match ende with
    | .tod => true
    | .scheidung | .aufhebung => !alleinOderUeberwiegendSchuld
    | .nichtig => schuldlos

theorem asvg_wiederaufleben_verschulden :
    wiederaufleben .tod true true false = true ∧ wiederaufleben .scheidung true false false = true ∧
    wiederaufleben .scheidung true true false = false ∧ wiederaufleben .aufhebung true true false = false ∧
    wiederaufleben .nichtig true false true = true ∧ wiederaufleben .nichtig true false false = false ∧
    wiederaufleben .tod false false true = false := by decide

/-- § 265 Abs 3: Beginn mit dem Monatsersten nach dem Antrag, frühestens mit dem Monatsersten nach Ablauf von zweieinhalb Jahren seit dem
    Erlöschen (Monatsnummer `jahr * 12 + monat - 1`; `erloschen` Monatsnummer des Erlöschens, `antrag` des Antrags).
    @key 10008147/p265/abs3 -/
def wiederauflebenAb (antragMonat erloschenMonat : Nat) : Nat := max (antragMonat + 1) (erloschenMonat + 31)

theorem asvg_wiederaufleben_beginn :
    wiederauflebenAb 24100 24000 = 24101 ∧ wiederauflebenAb 24010 24000 = 24031 ∧ wiederauflebenAb 24030 24000 = 24031 ∧
    wiederauflebenAb 24031 24000 = 24032 := by decide

/-- § 265 Abs 4 Satz 2 und 4: Anrechnung je Monat (Cent): laufender Unterhalt ein Vierzehntel des Jahresbetrags, bei Kapitalabfindung ein
    Vierzehntel von 4 vH des Kapitals; geht das Kapital ohne vorsätzliches Verschulden unter, entfällt sie.
    @key 10008147/p265/abs4/satz2
    @key 10008147/p265/abs4/satz4
    @key 10008147/p265/abs4/satz5 -/
def anrechnung (unterhaltImJahr kapitalabfindung einkuenfteMonat : Nat) (kapitalOhneVorsatzUntergegangen : Bool) : Rat :=
  (unterhaltImJahr : Rat) / 14 + (if kapitalOhneVorsatzUntergegangen then 0 else (kapitalabfindung : Rat) * 4 / 100 / 14) +
    (einkuenfteMonat : Rat)

/-- § 265 Abs 4 Satz 1: Die wiederaufgelebte Pension nach der Anrechnung der Unterhaltsleistungen und der Einkünfte aus den aufgelösten
    Ehen (netto, RS0108701; auch eine Witwenpension aus der späteren Ehe, RS0108699), nur soweit sie diese übersteigt (RS0085443).
    @key 10008147/p265/abs4/satz1 -/
def nachAnrechnung (pension anrechnungsbetrag : Rat) : Rat := max 0 (pension - anrechnungsbetrag)

theorem asvg_wiederaufleben_anrechnung :
    anrechnung 1400000 0 0 false = 100000 ∧ anrechnung 0 35000000 0 false = 100000 ∧ anrechnung 0 35000000 0 true = 0 ∧
    anrechnung 0 0 5000 false = 5000 ∧ nachAnrechnung 150000 100000 = 50000 ∧ nachAnrechnung 80000 100000 = 0 := by decide +kernel

/-- § 265 Abs 5: Ab wann die Anrechnung wirkt (Monatsnummer): bei schon laufenden Leistungen ab dem Wiederaufleben, sonst mit dem Beginn
    des Kalendermonats, der auf den Eintritt des Anrechnungsgrundes folgt.
    @key 10008147/p265/abs5 -/
def anrechnungAb (wiederauflebenMonat : Nat) (bereitsBezogen : Bool) (eintrittMonat : Nat) : Nat :=
  if bereitsBezogen then wiederauflebenMonat else eintrittMonat + 1

theorem asvg_anrechnung_beginn : anrechnungAb 100 true 130 = 100 ∧ anrechnungAb 100 false 130 = 131 := by decide

/-! ## § 269 und § 291: Abfindung -/

/-- Welcher Fall des § 269 Abs 1. -/
inductive Fall where
  /-- Z 1: Hinterbliebenenpension scheitert nur an der Wartezeit. -/
  | ohneWartezeit
  /-- Z 2: Wartezeit erfüllt, aber keine anspruchsberechtigten Hinterbliebenen. -/
  | ohneHinterbliebene
  deriving DecidableEq, Repr

/-- § 269 Abs 1: Welcher Fall liegt vor? `nurWartezeitFehlt`: die Pension gebührt nur deshalb nicht; `beitragsmonate`: vorhandene
    Beitragsmonate; `unterjaehrigUebernommen`: der andere Vertragsstaat übernimmt die österreichischen Zeiten (RS0131967).
    @key 10008147/p269/abs1/satz1
    @key 10008147/p269/abs1/z1
    @key 10008147/p269/abs1/z2/satz1 -/
def fall (nurWartezeitFehlt wartezeitErfuellt anspruchsberechtigteVorhanden : Bool) (beitragsmonate : Nat)
    (unterjaehrigUebernommen : Bool) : Option Fall :=
  if unterjaehrigUebernommen then none
  else if nurWartezeitFehlt && !wartezeitErfuellt && decide (1 ≤ beitragsmonate) then some .ohneWartezeit
  else if wartezeitErfuellt && !anspruchsberechtigteVorhanden then some .ohneHinterbliebene
  else none

theorem asvg_abfindung_faelle :
    fall true false true 1 false = some .ohneWartezeit ∧ fall true false true 0 false = none ∧ fall false false true 5 false = none ∧
    fall true true false 5 false = some .ohneHinterbliebene ∧ fall false true false 0 false = some .ohneHinterbliebene ∧
    fall false true true 5 false = none ∧ fall true false true 1 true = none := by decide

/-- Angehörige nach § 269 Abs 1 Z 2 in der Reihenfolge des Gesetzes. -/
inductive Angehoeriger where
  | kind
  | mutter
  | vater
  | geschwister
  deriving DecidableEq, Repr

/-- § 269 Abs 1 Z 2 Satz 1 und 2: Ständige Hausgemeinschaft (eine vorübergehende, kurze Unterbrechung schadet nicht; schulmäßige oder
    berufliche Ausbildung und Heilbehandlung bleiben außer Betracht), unversorgt und überwiegend erhalten.
    @key 10008147/p269/abs1/z2/satz2 -/
def erfuelltZ2 (hausgemeinschaft unterbrechungUnschaedlich unversorgt ueberwiegendErhalten : Bool) : Bool :=
  (hausgemeinschaft || unterbrechungUnschaedlich) && unversorgt && ueberwiegendErhalten

/-- § 269 Abs 1 Z 2 Satz 1: Wer nach der Reihenfolge zum Zug kommt, wenn die Gruppe die Voraussetzungen erfüllt (`kinder`, …).
    @key 10008147/p269/abs1/z2/satz1 -/
def reihenfolge (kinder mutter vater geschwister : Bool) : Option Angehoeriger :=
  if kinder then some .kind else if mutter then some .mutter else if vater then some .vater
  else if geschwister then some .geschwister else none

theorem asvg_abfindung_reihenfolge :
    erfuelltZ2 true false true true = true ∧ erfuelltZ2 false true true true = true ∧ erfuelltZ2 false false true true = false ∧
    erfuelltZ2 true false false true = false ∧ erfuelltZ2 true false true false = false ∧
    reihenfolge true true true true = some .kind ∧ reihenfolge false true true true = some .mutter ∧
    reihenfolge false false true true = some .vater ∧ reihenfolge false false false true = some .geschwister ∧
    reihenfolge false false false false = none := by decide

/-- § 269 Abs 2 und § 291 (Knappschaft: § 269 entsprechend): Höhe in Cent. `bemessungsgrundlage`: nach § 238; `summeGrundlagen`: Summe
    der Monatsbeitragsgrundlagen (§ 242 Abs 1) in den vorhandenen Versicherungsmonaten.
    @key 10008147/p269/abs2/satz1
    @key 10008147/p269/abs2/satz2
    @key 10008147/p291/t1 -/
def abfindungHoehe (f : Fall) (bemessungsgrundlage versicherungsmonate summeGrundlagen : Nat) : Nat :=
  match f with
  | .ohneWartezeit => if versicherungsmonate < 6 then summeGrundlagen else 6 * bemessungsgrundlage
  | .ohneHinterbliebene => 3 * bemessungsgrundlage

theorem asvg_abfindung_hoehe :
    abfindungHoehe .ohneWartezeit 200000 6 999 = 1200000 ∧ abfindungHoehe .ohneWartezeit 200000 5 999000 = 999000 ∧
    abfindungHoehe .ohneHinterbliebene 200000 5 999000 = 600000 := by decide

/-- § 269 Abs 1 Z 1 und 2 Satz 3: gleiche Teile; `teilende`: wie viele Berechtigte teilen (Ehegatte bzw. Partner und Kinder, oder Kinder
    bzw. Geschwister). Ohne Berechtigte `none`.
    @key 10008147/p269/abs1/z2/satz3 -/
def anteil (gesamt teilende : Nat) : Option Rat := if teilende = 0 then none else some ((gesamt : Rat) / teilende)

theorem asvg_abfindung_teile : anteil 1200000 3 = some 400000 ∧ anteil 1200000 0 = none := by decide +kernel

/-- § 269 Abs 3: Kein Anspruch der Witwe oder des Partners, wenn eine frühere Witwenpension nach § 265 Abs 2 (auch iVm § 259) wieder
    auflebt.
    @key 10008147/p269/abs3 -/
def ehegatteBerechtigt (f : Option Fall) (fruehererAnspruchLebtWiederAuf : Bool) : Bool := f.isSome && !fruehererAnspruchLebtWiederAuf

theorem asvg_abfindung_frueherer_anspruch : ehegatteBerechtigt (some .ohneWartezeit) true = false ∧ ehegatteBerechtigt (some .ohneWartezeit) false = true ∧
    ehegatteBerechtigt none false = false := by decide

end AustrianLawLean.ASVG.HinterbliebeneAbfindung266
