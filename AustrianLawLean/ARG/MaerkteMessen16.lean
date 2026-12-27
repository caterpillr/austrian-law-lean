import AustrianLawLean.OeZG.Geltung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Märkte, Messen und Verkauf an Bahnhöfen und Flughäfen (§§ 16 bis 18 ARG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, Arbeitsruhegesetz (ARG, Gesetzesnummer `10008541`): § 16 (`NOR40022361`),
§ 17 (`NOR40196096`), § 18 (`NOR40081020`).

Zitate:
* **§ 16 ARG:** „Finden Märkte oder marktähnliche Veranstaltungen [§§ 286 bis 294 der Gewerbeordnung 1994 (GewO 1994), BGBl. Nr. 194] auf Grund gewerberechtlicher Bewilligung während der Wochenend- oder Feiertagsruhe statt, so ist die Beschäftigung von Arbeitnehmern nur im örtlich und zeitlich bewilligten Rahmen dieser Veranstaltung und im unbedingt notwendigen Ausmaß zulässig.“
* **§ 17 ARG:**
  * § 17 Abs 1 Satz 1: „Werden Messen oder messeähnliche Veranstaltungen durchgeführt, dürfen Arbeitnehmer auch während der Wochenend- und Feiertagsruhe mit Arbeiten beschäftigt werden, die“
  * § 17 Abs 1 Z 1: „innerhalb der letzten zwei Wochen vor Beginn zur Vorbereitung der Veranstaltung, wie zum Aufbau der Ausstellungseinrichtung und zur Anlieferung des Messegutes,“
  * § 17 Abs 1 Z 2: „zur Durchführung der Veranstaltung,“
  * § 17 Abs 1 Z 3: „zur Betreuung und Beratung der Besucher,“
  * § 17 Abs 1 Z 4: „zur Erfüllung der Aufgaben als Beauftragter der beruflich berührten Besucherkreise oder“
  * § 17 Abs 1 Z 5: „für den Abbau und Abtransport des Messegutes, der Ausstellungseinrichtungen und sonstigen Abschlußarbeiten“
  * § 17 Abs 1 Schlussteil Satz 1: „notwendig sind.“
  * § 17 Abs 1 Schlussteil Satz 2: „In den Fällen der Z 1, 4 und 5 ist die Beschäftigung von Arbeitnehmern während der Wochenend- und Feiertagsruhe jedoch nur dann zulässig, wenn diese Arbeiten nicht durch zumutbare organisatorische Maßnahmen außerhalb der Ruhezeiten möglich sind.“
  * § 17 Abs 1 Schlussteil Satz 3: „In den Fällen der Z 2 und 3 ist die Beschäftigung von Arbeitnehmern während der Wochenend- und Feiertagsruhe – unbeschadet der notwendigen Vor- und Abschlußarbeiten – nur in der Zeit zwischen 9 Uhr und 18 Uhr, während der Sommerzeit gemäß dem Zeitzählungsgesetz, BGBl. Nr. 78/1976, wahlweise auch in der Zeit zwischen 10 Uhr und 19 Uhr zulässig.“
  * § 17 Abs 2: „Werbe- und Verkaufsveranstaltungen gelten als Messen oder messeähnliche Veranstaltungen, wenn sie die Voraussetzungen der Abs. 3 bis 6 erfüllen.“
  * § 17 Abs 3: „Als Messe im Sinne des Abs. 1 ist eine zeitlich begrenzte, im allgemeinen regelmäßig wiederkehrende Veranstaltung zu verstehen, in deren Rahmen eine Vielzahl von Ausstellern ein umfassendes Angebot eines oder mehrerer Wirtschaftszweige ausstellt und überwiegend nach Muster vor allem an gewerbliche Wiederverkäufer, gewerbliche Verbraucher oder Großabnehmer vertreibt (Fachmesse).“
  * § 17 Abs 4: „Als Messe im Sinne des Abs. 1 ist auch eine im allgemeinen regelmäßig wiederkehrende, jedoch höchstens zweimal im Jahr stattfindende Veranstaltung in der Dauer von mindestens drei und höchstens zehn aufeinanderfolgenden Tagen anzusehen, in deren Rahmen eine Vielzahl von Ausstellern ein umfassendes Angebot eines oder mehrerer Wirtschaftszweige ausstellt und sowohl an gewerbliche Wiederverkäufer, gewerbliche Verbraucher oder Großabnehmer als auch an Letztverbraucher vertreibt (Publikumsmesse).“
  * § 17 Abs 5: „Als messeähnliche Veranstaltungen im Sinne des Abs. 1 gelten auch Veranstaltungen, die nur einmal oder jedenfalls ohne Regelmäßigkeit durchgeführt werden oder die die wirtschaftliche Leistungsfähigkeit von bestimmten Gewerbezweigen oder Regionen darstellen sollen (Handwerksausstellungen, Leistungsschauen und dergleichen), bei welchen der Informationszweck gegenüber der Absicht des Warenvertriebes überwiegt.“
  * § 17 Abs 6 Satz 1: „Als Messen oder messeähnliche Veranstaltungen gelten Veranstaltungen jedoch nur dann, wenn infolge der großen Zahl der Aussteller und Besucher die Organisation der Durchführung von den Ausstellern nicht selbst bewältigt werden kann und die Veranstaltungen außerhalb jener Betriebsstätten durchgeführt werden, in denen der normale Geschäftsbetrieb der Aussteller stattfindet.“
  * § 17 Abs 6 Satz 2 (Vermerk im RIS): „(Anm.: Abs. 7 aufgehoben durch Art. 4 Z 4, BGBl. I Nr. 126/2017)“
* **§ 18 ARG:**
  * § 18 Abs 1 Satz 1: „Für den Verkauf von Lebensmitteln, Reiseandenken und notwendigem Reisebedarf (Reiselektüre, Schreibmaterialien, Blumen, Reise-Toiletteartikel, Filme und dergleichen) und Artikeln des Trafiksortiments dürfen Arbeitnehmer auch während der Wochenend- und Feiertagsruhe in Verkaufsstellen in Bahnhöfen und Autobusbahnhöfen, auf Flughäfen und an Schiffslandeplätzen beschäftigt werden.“
  * § 18 Abs 1 Satz 2: „Die dem Verkauf dieser Waren gewidmete Fläche darf pro Verkaufsstelle 80 Quadratmeter nicht übersteigen, soweit nicht auf Grund einer Verordnung gemäß § 7 Z 1 des Öffnungszeitengesetzes 2003 oder auf Grund des § 12 Abs. 3 letzter Satz des Öffnungszeitengesetzes 2003 ein größeres Ausmaß zulässig ist.“
  * § 18 Abs 1 Satz 3: „Als Verkaufsstelle im Sinne dieser Bestimmung ist eine Verkaufsstelle nur dann anzusehen, wenn sie ausschließlich durch die betreffende Verkehrseinrichtung zugänglich ist.“
  * § 18 Abs 2: „Für den Verkauf des Sortiments von Zollfreiläden auf Flughäfen dürfen Arbeitnehmer auch während der Wochenend- und Feiertagsruhe beschäftigt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz, Norm ‚ARG §16‘: 0 Treffer, ‚ARG §17‘: 7 Treffer, ‚ARG §18‘: 1 Treffer (alle gelesen); VwGH, Norm
‚ARG §18‘: 0 Treffer. Die Treffer zu § 17 stammen aus der früheren Zählung der Absätze.

* **RS0114528** (`ECLI:AT:OGH0002:2000:RS0114528`, zu § 18): »Beim Reisebedarf ist die Ausnahme noch weiter eingeschränkt, indem nur der notwendige
  Reisebedarf außerhalb der gesetzlichen Öffnungszeiten verkauft werden darf.« Was im Einzelfall notwendiger Reisebedarf ist, gibt der Aufrufer mit
  der Ware an.

## Spannungen

**Wortlautfragen.**
* § 17 Abs 5: ‚bei welchen der Informationszweck gegenüber der Absicht des Warenvertriebes überwiegt‘ kann sich auf beide Arten von
  Veranstaltungen beziehen oder nur auf Leistungsschauen. Überwiegt der Informationszweck nicht, antwortet das Modell bei einer einmaligen
  Veranstaltung mit `offen`, bei einer regelmäßigen Leistungsschau mit `nein`.
* § 17 Abs 1 Schlussteil Satz 3 nennt 9 bis 18 Uhr und in der Sommerzeit ‚wahlweise auch‘ 10 bis 19 Uhr. Das Modell prüft, ob die Arbeit in eines
  der beiden Fenster ganz passt.
* § 18 Abs 1 Satz 2 und § 7 Z 1 ÖZG nennen dieselbe Fläche von 80 m²; das Modell rechnet mit `OeZG.Geltung.bahnhofSonderregel`.

## Befunde

* **Markt nur im bewilligten Rahmen (`arg_markt`):** Ort und Zeit der Bewilligung und das unbedingt nötige Ausmaß.
* **Messen haben eigene Uhrzeiten (`arg_messe_zeiten`):** Verkauf und Beratung nur von 9 bis 18 Uhr (Sommerzeit auch 10 bis 19 Uhr), Vor- und
  Abschlussarbeiten auch davor und danach.
* **Bahnhofsläden (`arg_bahnhof`):** Lebensmittel, Andenken, Reisebedarf und Trafikwaren auf höchstens 80 Quadratmetern (oder mehr per
  Verordnung), nur wenn man ausschließlich über den Bahnhof hineinkommt; Zollfreiläden auf Flughäfen ohne Flächengrenze.

**Annahmen:** Ob eine Arbeit notwendig oder außerhalb der Ruhezeit organisierbar ist, sind Beurteilungen im Einzelfall.

**Annahme:** Die Funktionen ohne Stichtag (etwa `verkaufOk`, `uhrzeitOk`) rechnen die gelesene Fassung.

## Nicht modelliert

* @nicht-modelliert p17/abs6/satz2: Der RIS-Vermerk zum aufgehobenen Abs 7.
* Ob eine Veranstaltung gewerberechtlich bewilligt ist (GewO), und die Öffnungszeiten selbst (§§ 22 ff ARG, `OeZG`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16 bis 18 ARG, OGH RS0114528 | `arg_markt`, `arg_messe_zeiten`, `arg_bahnhof`

set_option autoImplicit false

namespace AustrianLawLean.ARG.MaerkteMessen16

open Grundlagen.Wertung (Wertung)

/-! ## § 16: Märkte -/

/-- § 16: Darf beim bewilligten Markt während der Ruhe beschäftigt werden? Die Veranstaltung ist bewilligt, die Arbeit liegt im örtlich und
    zeitlich bewilligten Rahmen und geht nicht über das unbedingt Notwendige hinaus.
    @key p16/t1 -/
def marktOk (bewilligt imBewilligtenRahmen : Bool) (unbedingtNotwendig : Wertung) : Wertung :=
  .und (.ofBool (bewilligt && imBewilligtenRahmen)) unbedingtNotwendig

/-! ## § 17: Messen -/

/-- Die Veranstaltungsarten der Abs 3 bis 5. -/
inductive Art where
  /-- Abs 3: Fachmesse. -/
  | fachmesse (zeitlichBegrenzt regelmaessig umfassendesAngebot ueberwiegendNachMusterAnGewerbliche : Wertung)
  /-- Abs 4: Publikumsmesse; `malImJahr`: wie oft im Jahr, `tage`: aufeinanderfolgende Tage. -/
  | publikumsmesse (regelmaessig umfassendesAngebot anGewerblicheUndLetztverbraucher : Wertung) (malImJahr tage : Nat)
  /-- Abs 5: messeähnliche Veranstaltung. -/
  | messeaehnlich (einmaligOderUnregelmaessig leistungsschau informationUeberwiegt : Bool)
  deriving DecidableEq, Repr

/-- § 17 Abs 3 bis 5: Erfüllt die Veranstaltung eine der Arten?
    @key p17/abs3
    @key p17/abs4
    @key p17/abs5 -/
def Art.erfuellt : Art → Wertung
  | .fachmesse a b c d => .und a (.und b (.und c d))
  | .publikumsmesse r u v mal tage => .und r (.und u (.und v (.ofBool (decide (mal ≤ 2 ∧ 3 ≤ tage ∧ tage ≤ 10)))))
  | .messeaehnlich e l i =>
    if i then .ofBool (e || l) else if e then .offen else .nein

/-- § 17 Abs 2 und 6: Messe oder messeähnliche Veranstaltung im Sinn des Abs 1: eine Art der Abs 3 bis 5, die Organisation kann von den
    Ausstellern wegen der großen Zahl nicht selbst bewältigt werden, und sie findet außerhalb ihrer Betriebsstätten statt. Auch Werbe- und
    Verkaufsveranstaltungen (Abs 2) müssen das erfüllen.
    @key p17/abs2
    @key p17/abs6/satz1 -/
def istMesse (art : Art) (organisationNurZentral ausserhalbDerBetriebsstaetten : Wertung) : Wertung :=
  .und art.erfuellt (.und organisationNurZentral ausserhalbDerBetriebsstaetten)

/-- Die Arbeiten der Z 1 bis 5. -/
inductive Arbeit where
  /-- Z 1: Vorbereitung; `tageVorBeginn`: Tage vor Beginn der Veranstaltung. -/
  | vorbereitung (tageVorBeginn : Nat) (nichtAusserhalbMoeglich : Wertung)
  /-- Z 2 und 3: Durchführung, Betreuung und Beratung; Beginn und Ende in Minuten ab 0 Uhr. -/
  | durchfuehrung (beginn ende : Nat) (sommerzeit : Bool) (notwendigeVorOderAbschlussarbeit : Bool)
  /-- Z 4: Beauftragter der Besucherkreise. -/
  | beauftragter (nichtAusserhalbMoeglich : Wertung)
  /-- Z 5: Abbau, Abtransport, sonstige Abschlussarbeiten. -/
  | abbau (nichtAusserhalbMoeglich : Wertung)
  deriving DecidableEq, Repr

/-- § 17 Abs 1 Schlussteil Satz 3: Liegt die Arbeit in der erlaubten Uhrzeit: 9 bis 18 Uhr, in der Sommerzeit wahlweise 10 bis 19 Uhr?
    @key p17/abs1/s1/satz3 -/
def uhrzeitOk (beginn ende : Nat) (sommerzeit : Bool) : Bool :=
  (decide (9 * 60 ≤ beginn) && decide (ende ≤ 18 * 60)) || (sommerzeit && decide (10 * 60 ≤ beginn) && decide (ende ≤ 19 * 60))

/-- § 17 Abs 1 Z 1 bis 5 mit Schlussteil Satz 2 und 3: Sind die Bedingungen der jeweiligen Ziffer erfüllt?
    @key p17/abs1/z1
    @key p17/abs1/z2
    @key p17/abs1/z3
    @key p17/abs1/z4
    @key p17/abs1/z5
    @key p17/abs1/s1/satz2 -/
def Arbeit.zeitOk : Arbeit → Wertung
  | .vorbereitung t n => .und (.ofBool (decide (t ≤ 14))) n
  | .durchfuehrung b e s v => .ofBool (uhrzeitOk b e s || v)
  | .beauftragter n => n
  | .abbau n => n

/-- § 17 Abs 1: Darf bei der Veranstaltung mit der Arbeit beschäftigt werden? Messe, Arbeit nach Z 1 bis 5 und notwendig.
    @key p17/abs1/satz1
    @key p17/abs1/s1/satz1 -/
def messeArbeitOk (art : Art) (organisationNurZentral ausserhalbDerBetriebsstaetten : Wertung) (arbeit : Arbeit)
    (notwendig : Wertung) : Wertung :=
  .und (istMesse art organisationNurZentral ausserhalbDerBetriebsstaetten) (.und arbeit.zeitOk notwendig)

/-! ## § 18: Bahnhöfe, Flughäfen, Schiffslandeplätze -/

/-- Verkehrseinrichtungen des § 18 Abs 1. -/
inductive Ort where
  | bahnhof
  | autobusbahnhof
  | flughafen
  | schiffslandeplatz
  | anderswo
  deriving DecidableEq, Repr

/-- Waren. -/
inductive Ware where
  | lebensmittel
  | reiseandenken
  | notwendigerReisebedarf
  | trafiksortiment
  /-- Sortiment der Zollfreiläden auf Flughäfen (Abs 2). -/
  | zollfreiSortiment
  | sonstige
  deriving DecidableEq, Repr

/-- § 18 Abs 1 und 2: Darf in der Wochenend- und Feiertagsruhe mit dem Verkauf dieser Ware beschäftigt werden? `flaeche`: dem Verkauf der Waren
    gewidmete Fläche in Quadratmetern; `verordnung`: größere Fläche auf Grund § 7 Z 1 oder § 12 Abs 3 ÖZG; `nurUeberVerkehrseinrichtung`: die
    Verkaufsstelle ist ausschließlich durch die Verkehrseinrichtung zugänglich. `nein` heißt: § 18 erlaubt sie nicht.
    @key p18/abs1/satz1
    @key p18/abs1/satz2
    @key p18/abs1/satz3
    @key p18/abs2 -/
def verkaufOk (ort : Ort) (ware : Ware) (flaeche : Nat) (verordnung : Option Nat) (nurUeberVerkehrseinrichtung : Bool) : Bool :=
  match ware with
  | .zollfreiSortiment => decide (ort = .flughafen)
  | .sonstige => false
  | _ => decide (ort ≠ .anderswo) && OeZG.Geltung.bahnhofSonderregel flaeche verordnung nurUeberVerkehrseinrichtung

/-! ## Sätze -/

/-- Befund (§ 16): Nur bewilligt, nur im Rahmen und nur das unbedingt Notwendige. -/
theorem arg_markt :
    marktOk true true .ja = .ja ∧ marktOk false true .ja = .nein ∧ marktOk true false .ja = .nein ∧ marktOk true true .nein = .nein ∧
    marktOk true true .offen = .offen := by
  decide

/-- Befund (§ 17 Abs 4 und 5): Publikumsmesse mit drei bis zehn Tagen, höchstens zweimal im Jahr; bei messeähnlichen Veranstaltungen zählt der
    Informationszweck. -/
theorem arg_messe_arten :
    (Art.publikumsmesse .ja .ja .ja 2 3).erfuellt = .ja ∧ (Art.publikumsmesse .ja .ja .ja 2 10).erfuellt = .ja ∧
    (Art.publikumsmesse .ja .ja .ja 2 2).erfuellt = .nein ∧ (Art.publikumsmesse .ja .ja .ja 2 11).erfuellt = .nein ∧
    (Art.publikumsmesse .ja .ja .ja 3 5).erfuellt = .nein ∧ (Art.fachmesse .ja .ja .ja .ja).erfuellt = .ja ∧
    (Art.fachmesse .ja .nein .ja .ja).erfuellt = .nein ∧ (Art.messeaehnlich true false true).erfuellt = .ja ∧
    (Art.messeaehnlich false true true).erfuellt = .ja ∧ (Art.messeaehnlich false false true).erfuellt = .nein ∧
    (Art.messeaehnlich true false false).erfuellt = .offen ∧ (Art.messeaehnlich false true false).erfuellt = .nein ∧
    istMesse (.fachmesse .ja .ja .ja .ja) .nein .ja = .nein ∧ istMesse (.fachmesse .ja .ja .ja .ja) .ja .nein = .nein := by
  decide

/-- Befund (§ 17 Abs 1): 9 bis 18 Uhr; in der Sommerzeit auch 10 bis 19 Uhr, aber nicht 9 bis 19 Uhr. Die Vorbereitung nur in den letzten zwei
    Wochen. -/
theorem arg_messe_zeiten :
    uhrzeitOk (9 * 60) (18 * 60) false = true ∧ uhrzeitOk (9 * 60) (18 * 60 + 1) false = false ∧
    uhrzeitOk (10 * 60) (19 * 60) true = true ∧ uhrzeitOk (10 * 60) (19 * 60) false = false ∧ uhrzeitOk (9 * 60) (19 * 60) true = false ∧
    (Arbeit.vorbereitung 14 .ja).zeitOk = .ja ∧ (Arbeit.vorbereitung 15 .ja).zeitOk = .nein ∧ (Arbeit.vorbereitung 14 .nein).zeitOk = .nein ∧
    (Arbeit.durchfuehrung (7 * 60) (9 * 60) false true).zeitOk = .ja ∧ (Arbeit.durchfuehrung (7 * 60) (9 * 60) false false).zeitOk = .nein ∧
    messeArbeitOk (.fachmesse .ja .ja .ja .ja) .ja .ja (.abbau .ja) .ja = .ja ∧
    messeArbeitOk (.fachmesse .ja .ja .ja .ja) .ja .ja (.abbau .ja) .nein = .nein ∧
    messeArbeitOk (.fachmesse .ja .ja .ja .ja) .ja .ja (.beauftragter .nein) .ja = .nein := by
  decide

/-- Befund (§ 18): Grenzfälle der Fläche, des Zugangs, der Ware und des Ortes. -/
theorem arg_bahnhof :
    verkaufOk .bahnhof .lebensmittel 80 none true = true ∧ verkaufOk .bahnhof .lebensmittel 81 none true = false ∧
    verkaufOk .bahnhof .lebensmittel 120 (some 150) true = true ∧ verkaufOk .bahnhof .lebensmittel 60 none false = false ∧
    verkaufOk .anderswo .lebensmittel 60 none true = false ∧ verkaufOk .flughafen .zollfreiSortiment 500 none false = true ∧
    verkaufOk .bahnhof .zollfreiSortiment 50 none true = false ∧ verkaufOk .bahnhof .sonstige 50 none true = false ∧
    verkaufOk .schiffslandeplatz .trafiksortiment 50 none true = true ∧ verkaufOk .autobusbahnhof .reiseandenken 50 none true = true := by
  decide

/-- Befund (Grenzfälle § 17): die Uhrzeiten auf die Minute; bei der Fachmesse müssen alle vier Merkmale vorliegen. -/
theorem arg_uhrzeit_grenzen :
    uhrzeitOk (9 * 60 - 1) (18 * 60) false = false ∧ uhrzeitOk (10 * 60 - 1) (19 * 60) true = false ∧
    uhrzeitOk (10 * 60) (19 * 60 + 1) true = false ∧ (Art.fachmesse .ja .ja .ja .nein).erfuellt = .nein ∧
    (Art.fachmesse .ja .ja .nein .ja).erfuellt = .nein := by
  decide

end AustrianLawLean.ARG.MaerkteMessen16
