import AustrianLawLean.GewO.Vorwarnung373j
import AustrianLawLean.GewO.Holzbau149
import AustrianLawLean.Grundlagen.Datum

/-!
# Gewerbeordnung: welches Recht in offenen Verfahren gilt (§§ 379 Abs 1 bis 7 und 382 GewO 1994, Übergangsartikel)

Ändert sich das Gesetz, während ein Antrag bei der Behörde liegt, ist zu klären, ob noch das alte oder schon das neue Recht gilt. Meist gilt für ‚anhängige‘ (also noch offene) Verfahren das alte Recht. Bei
Strafen gibt es eine Günstigkeitsregel: Das neue, härtere Recht trifft nicht rückwirkend.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 379 (`NOR40212636`) seit 29. Dezember 2018, § 382 (`NOR40281317`) seit 30. Oktober 2026, Art. 3
(`NOR12160914`) aus BGBl. I Nr. 63/1997 seit 1. Juli 1997, Art. 79 (`NOR40113056`) aus BGBl. I Nr. 111/2010 seit 31. Dezember 2009. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort; vor 2000 rechnet es keine Tage.

Zitate:
* **§ 379 GewO** (`NOR40212636`):
  * § 379 Abs 1: „Im Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 42/2008 anhängige Verfahren betreffend Betriebsanlagen sind nach den bisherigen Vorschriften zu Ende zu führen.“
  * § 379 Abs 2: „Im Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 85/2012 anhängige Verfahren gemäß § 18 Abs. 6 GewO 1994 sind nach den bisherigen Vorschriften zu Ende zu führen.“
  * § 379 Abs 3: „Im Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 85/2012 anhängige Entziehungsverfahren, die auf Sachverhalten beruhen, die nach der neuen Rechtslage einen Endigungstatbestand gemäß § 85 Z 2 bilden, sind nach den bisherigen Vorschriften zu Ende zu führen.“
  * § 379 Abs 4: „Im Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 85/2012 anhängige Verfahren gemäß den §§ 373c, 373d und 373e sind nach den bisherigen Vorschriften zu Ende zu führen.“
  * § 379 Abs 5: „§ 356 Abs. 1, § 356a Abs. 1 und§ 359b Abs. 1 in der Fassung des BGBl. I Nr. 85/2012 sind auf im Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 85/2012 noch nicht abgeschlossene Verfahren nicht anzuwenden.“
  * § 379 Abs 6: „Im Zeitpunkt des gemäß § 382 Abs. 79 bestimmten Inkrafttretens des Bundesgesetzes BGBl. I Nr. 155/2015 anhängige Verfahren gemäß den §§ 373a, 373c, 373d und 373e sind nach den bisherigen Vorschriften zu Ende zu führen.“
  * § 379 Abs 7: „Im Zeitpunkt des gemäß § 382 Abs. 85 bestimmten Inkrafttretens des Bundesgesetzes BGBl. I Nr. 94/2017 anhängige Verfahren betreffend die Anmeldung von in § 94 Z 1, 12, 17, 44, 53, 57, und 60 in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2016 genannten Gewerben und betreffend die Anmeldung von in § 162 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 94/2017 genannten Gewerben sind nach den bisherigen Vorschriften zu Ende zu führen.“
* **§ 382 GewO** (`NOR40281317`):
  * § 382 Abs 13 Satz 2: „Für zu diesem Zeitpunkt noch nicht abgeschlossene Verfahren betreffend Betriebsanlagen verbleibt es bei der bisherigen Rechtslage.“
  * § 382 Abs 25: „§ 2 Abs. 5, Abs. 8 und Abs. 12, § 77a Abs. 1 Z 1, § 356b Abs. 1 letzter Satz, § 359 Abs. 3 und § 359b Abs. 1 Z 2, in der Fassung des Bundesgesetzes BGBl. I Nr. 85/2005, treten mit dem der Kundmachung des Bundesgesetzes BGBl. I Nr. 85/2005 folgenden Monatsersten in Kraft; § 359b Abs. 1 Z 2, in der Fassung des Bundesgesetzes BGBl. I Nr. 85/2005, ist auf im Zeitpunkt seines In-Kraft-Tretens noch nicht abgeschlossene Verfahren betreffend Betriebsanlagen nicht anzuwenden.“
  * § 382 Abs 26: „§ 77a Abs. 1 und Abs. 5, § 81a Z 1, § 81b Abs. 2 und Abs. 4, § 353a, § 356a, § 356b Abs. 7 und die Anlage 3 zu diesem Bundesgesetz, in der Fassung des Bundesgesetzes BGBl. I Nr. 85/2005, treten mit 25. Juni 2005 in Kraft; diese Bestimmungen sind auf nach dem 24. Juni 2005 eingeleitete Verfahren anzuwenden.“
  * § 382 Abs 46 Schlussteil: „Für Vertragsabschlüsse vor Inkrafttreten des Bundesgesetzes BGBl. I Nr. 28/2010 bleiben die in Z 1 und Z 2 genannten Bestimmungen jedoch weiterhin gültig.“
  * § 382 Abs 73: „Mit dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 18/2015 gelten Verweise in anderen Bundesgesetzen auf das Gewerberegister als Verweise auf das GISA.“
  * § 382 Abs 94 Satz 2: „Auf zum Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 96/2017 noch nicht abgeschlossene Verfahren betreffend Betriebsanlagen ist § 356b Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 96/2017 nicht anzuwenden; für diese Verfahren ist die vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 96/2017 geltende Rechtslage weiterhin anzuwenden.“
  * § 382 Abs 94 Satz 3: „Auf zum Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 96/2017 bereits abgeschlossene strafbare Tätigkeiten oder strafbares Verhalten, das zu diesem Zeitpunkt bereits aufgehört hat, ist § 371c in der Fassung des Bundesgesetzes BGBl. I Nr. 96/2017 nicht anzuwenden, wenn zum Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 96/2017 betreffend diese Tätigkeiten oder dieses Verhalten bereits eine Verfolgungshandlung gesetzt worden ist.“
  * § 382 Abs 113 Satz 2: „§ 338 Abs. 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 204/2022 ist auf Verfahren anzuwenden, die ab dem Zeitpunkt des Inkrafttretens dieses Bundesgesetzes anhängig werden.“
  * § 382 Abs 113 Satz 3: „Verfahren, die zu diesem Zeitpunkt bereits anhängig sind, sind von der Bezirksverwaltungsbehörde als zuständiger Behörde fortzuführen.“
* **Art. 3 (BGBl. I Nr. 63/1997)** (`NOR12160914`):
  * Art 3 Abs 2: „Art. I Z 4 (§ 77 Abs. 5 bis 8), Art. I Z 6 (§ 79 Abs. 1 erster Satz hinsichtlich der Vorschreibung von Auflagen zur Beseitigung eingetretener Folgen von Auswirkungen der Anlage), Art. I Z 10 (§ 81 Abs. 2 Z 9 und Abs. 3), Art. I Z 10a (§ 82a Abs. 4), Art. I Z 14.2 (§ 353 Z 2 lit. b), Art. I Z 14.3 (§ 353 Z 3), Art. I Z 15 (§ 356 Abs. 1 vorletzter Satz letzter Teilsatz und letzter Satz), Art. I Z 16 (§ 356b und § 356c), Art. I Z 18 (§ 359b Abs. 1, 4, 5 und 6), Art. I Z 18a (§ 360 Abs. 1 zweiter Satz) und Art. I Z 18b (§ 360 Abs. 3 erster Satz) sind auf im Zeitpunkt des Inkrafttretens des Art. I noch nicht abgeschlossene Verfahren betreffend Betriebsanlagen nicht anzuwenden.“
  * Art 3 Abs 3: „Für Auflassungen, die vor dem Zeitpunkt des Inkrafttretens des Art. I erfolgt sind, gilt nicht Art. I Z 12 (§ 83), sondern § 83 GewO 1994 in der Fassung vor dem Inkrafttreten des Art. I.“
  * Art 3 Abs 4: „Eine Verordnung gemäß Art. I Z 18 (§ 359b Abs. 7) ist auf Betriebsanlagen, für die das vereinfachte Verfahren im Zeitpunkt des Inkrafttretens der Verordnung noch nicht abgeschlossen ist, nicht anzuwenden.“
* **Art. 79 (BGBl. I Nr. 111/2010)** (`NOR40113056`):
  * Art 79 Abs 2 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 79 Abs 2 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1 und 61 StGB vorzugehen.“

Die Aufzählung in § 382 (Inkrafttreten je Fassung und Novelle), die Vollzugsklauseln des § 381, die Umsetzungshinweise der Anlage 1, der Art. 1, 5 und 25, des Art. 79 Abs 1 und des § 382 Abs 11, 21, 23, 28, 30, 33, 40,
48, 53, 65, 76, 82, 88, 95, 99, 106, 119 und 121 sowie die Verordnungsermächtigungen werden nur genannt. Die Anlagen 7 und 8 zählen nicht abschließende Risikofaktoren der Geldwäscheprävention auf, die
Folge steht in §§ 365r und 365s. Anlage 9 ist Lehrstoff (Katalog).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen ‚GewO 1994 § 379‘ (2 Treffer) und ‚§ 382‘ (7 Treffer, nur Rechtssätze); im Volltext gelesen VwGH Ra 2014/04/0014.

* ECLI:AT:VWGH:2015:RA2014040014.L00 (18. Februar 2015, Ra 2014/04/0014): § 359b galt »auf Grund der Übergangs- bzw. Inkrafttretensbestimmungen des § 379 Abs. 5 und des § 382 Abs. 55« in der alten Fassung weiter.
* ECLI:AT:VWGH:1995:1995040217.X01 (19. Dezember 1995, 95/04/0217): betrifft § 379 Abs 3 in einer früheren Fassung, nicht die heutige Regel.

Die übrigen Treffer zu § 382 betreffen die Anzeige nach §§ 81, 345, das Übergangsrecht der Berufsanerkennung (§ 373a) und § 382 Abs 10, nicht die hier gerechneten Sätze.

## Spannungen

**Wortlautfragen:**

* § 379 Abs 6 und 7 verweisen auf den ‚gemäß § 382 Abs. 79‘ bzw. ‚Abs. 85‘ bestimmten Zeitpunkt, § 382 Abs 79 auf den ‚im Abs. 72 genannten Zeitpunkt‘; nach der Neuzählung durch BGBl. I Nr. 150/2024 stehen die gemeinten
  Regeln heute in Abs 84, 90 und 77 (siehe die Fehlerseite zu den Verweisen in § 382).
* § 382 Abs 100 ‚und in der Fassung‘ und § 381 Abs 5 ‚§ § 84n‘ stehen so auch im Bundesgesetzblatt.

## Befunde

* **Für zum Stichtag anhängige Verfahren des § 379 gilt das bisherige Recht (`anhaengig_altes_recht`).**
* **Die neue Verfallsregel wird nicht auf abgeschlossenes, schon verfolgtes Verhalten angewendet (`guenstigkeit_p371c`).**

## Annahmen

* Der Stichtag der jeweiligen Novelle steckt in der Eingabe ‚damals anhängig‘.
* Bei Strafsachen ist ‚in erster Instanz gefällt‘ und die Aufhebung eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 10007517/p381: Zuständigkeit der Bundesministerinnen und Bundesminister (Vollzug); keine Rechtsfolge für Betroffene.
* @nicht-modelliert 10007517/p382: Inkrafttretensregeln je Fassung, weitgehend Aufzählungen; modelliert sind nur die eigenen Regeln für offene Verfahren und Verträge.
* @nicht-modelliert 10007517/art3/abs1: Inkrafttreten mit der zugehörigen Verordnung.
* @nicht-modelliert 10007517/art3/abs5: Vollziehungsklausel.
* @nicht-modelliert 10007517/art3/abs6: Vollziehungsklausel.
* @nicht-modelliert 10007517/art79/abs1: Aufzählung der geänderten Gesetze.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 379 Abs 1 bis 7, 381, 382 GewO, Art. 3 (BGBl. I Nr. 63/1997), Art. 79 (BGBl. I Nr. 111/2010) | `anhaengig_altes_recht`, `guenstigkeit_p371c`, `neue_bestimmungen_ab_25_juni`

namespace AustrianLawLean.GewO.AnhaengigeVerfahren379

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Holzbau149 (Befugnis Schranke)

/-- Beginn der gelesenen Fassung des § 379. -/
def fassung379 : Datum := ⟨2018, 12, 29⟩
/-- Beginn der gelesenen Fassung des § 382. -/
def fassung382 : Datum := ⟨2026, 10, 30⟩
/-- Beginn der gelesenen Fassung des Art. 3 (1997); vor 2000 rechnet das Modul nicht. -/
def fassungArt3 : Datum := ⟨2000, 1, 1⟩
/-- Beginn der gelesenen Fassung des Art. 79. -/
def fassungArt79 : Datum := ⟨2009, 12, 31⟩

/-- Welches Recht in dem Verfahren anzuwenden ist. -/
inductive Rechtslage where
  | bisherige
  /-- Die genannte neue Fassung. -/
  | neue
  | nichtGeregeltHier
  deriving DecidableEq, Repr

/-- Die Verfahren des § 379 Abs 1 bis 4, 6 und 7. -/
inductive Verfahrensart where
  /-- Betriebsanlagenverfahren, 42/2008. -/
  | betriebsanlage2008
  /-- § 18 Abs 6, 85/2012. -/
  | befaehigung18Abs6
  /-- Entziehung auf Sachverhalten, die neu ein Endigungstatbestand nach § 85 Z 2 sind, 85/2012. -/
  | entziehungNachNeuemEndigungsgrund
  /-- §§ 373c, 373d, 373e, 85/2012. -/
  | anerkennung373cde2012
  /-- §§ 373a, 373c, 373d, 373e, 155/2015. -/
  | verfahren373acde2015
  /-- Anmeldung der genannten Gewerbe, 94/2017. -/
  | anmeldung2017

/-- **§ 379 Abs 1 bis 4, 6 und 7:** Zum jeweiligen Stichtag anhängige Verfahren sind nach den bisherigen Vorschriften zu Ende zu führen.
    * @key 10007517/p379/abs1
    * @key 10007517/p379/abs2
    * @key 10007517/p379/abs3
    * @key 10007517/p379/abs4
    * @key 10007517/p379/abs6
    * @key 10007517/p379/abs7 -/
def altesRechtInAnhaengigemVerfahren (tag : Datum) (_art : Verfahrensart) (damalsAnhaengig : Bool) : Option Rechtslage :=
  seit fassung379 tag (if damalsAnhaengig then .bisherige else .nichtGeregeltHier)

/-- **§ 379 Abs 5:** § 356 Abs 1, § 356a Abs 1 und § 359b Abs 1 neu sind auf damals offene Verfahren nicht anzuwenden.
    * @key 10007517/p379/abs5 -/
def neueP356Und359bAnzuwenden (tag : Datum) (beimInkrafttretenOffen : Bool) : Option (Aussage Bool) :=
  seit fassung379 tag (if beimInkrafttretenOffen then .gilt false else .nichtGeregelt)

/-- **§ 382 Abs 13 Satz 2:** Für beim Inkrafttreten noch nicht abgeschlossene Betriebsanlagenverfahren nach dem Verwaltungsreformgesetz 2001 bleibt es bei der bisherigen Rechtslage.
    * @key 10007517/p382/abs13/satz2 -/
def altverfahren2002 (tag : Datum) (betriebsanlagenverfahrenOffen : Bool) : Option Rechtslage :=
  seit fassung382 tag (if betriebsanlagenverfahrenOffen then .bisherige else .nichtGeregeltHier)

/-- **§ 382 Abs 25:** § 359b Abs 1 Z 2 (BGBl. I Nr. 85/2005) ist auf damals offene Betriebsanlagenverfahren nicht anzuwenden.
    * @key 10007517/p382/abs25 -/
def p359bAbs1Z2Anzuwenden (tag : Datum) (verfahrenBeimInkrafttretenOffen : Bool) : Option (Aussage Bool) :=
  seit fassung382 tag (if verfahrenBeimInkrafttretenOffen then .gilt false else .nichtGeregelt)

/-- **§ 382 Abs 26:** Die IPPC-Änderungen 2005 gelten für nach dem 24. Juni 2005 eingeleitete Verfahren.
    * @key 10007517/p382/abs26 -/
def ippcRecht2005 (tag : Datum) (verfahrenEingeleitet : Datum) : Option (Aussage Bool) :=
  seit fassung382 tag (if Datum.le ⟨2005, 6, 25⟩ verfahrenEingeleitet then .gilt true else .nichtGeregelt)

/-- **§ 382 Abs 94 Satz 2:** § 356b Abs 1 (BGBl. I Nr. 96/2017) ist auf damals offene Betriebsanlagenverfahren nicht anzuwenden, das bisherige Recht gilt weiter.
    * @key 10007517/p382/abs94/satz2 -/
def altverfahren2017 (tag : Datum) (betriebsanlagenverfahrenOffen : Bool) : Option Rechtslage :=
  seit fassung382 tag (if betriebsanlagenverfahrenOffen then .bisherige else .nichtGeregeltHier)

/-- Ob die neue Verfallsregel des § 371c anzuwenden ist. -/
inductive Verfallsanwendung where
  | nichtAnzuwenden
  /-- Diese Stelle schließt die Anwendung nicht aus. -/
  | ausDieserStelleNichtAusgeschlossen
  deriving DecidableEq, Repr

/-- **§ 382 Abs 94 Satz 3:** § 371c ist auf schon abgeschlossene oder aufgehörte strafbare Tätigkeiten nicht anzuwenden, wenn zum Inkrafttreten schon eine Verfolgungshandlung gesetzt war.
    * @key 10007517/p382/abs94/satz3 -/
def paragraph371cAufAltverhalten (tag : Datum) (verhaltenBeimInkrafttretenAbgeschlossenOderAufgehoert verfolgungshandlungSchonGesetzt : Bool) : Option Verfallsanwendung :=
  seit fassung382 tag (if verhaltenBeimInkrafttretenAbgeschlossenOderAufgehoert && verfolgungshandlungSchonGesetzt then .nichtAnzuwenden else .ausDieserStelleNichtAusgeschlossen)

/-- **§ 382 Abs 113 Satz 2 und 3:** § 338 Abs 9 gilt für ab Inkrafttreten anhängig werdende Verfahren; schon anhängige führt die Bezirksverwaltungsbehörde fort.
    * @key 10007517/p382/abs113/satz2
    * @key 10007517/p382/abs113/satz3 -/
def zustaendigkeitIn338Abs9 (tag : Datum) (beimInkrafttretenSchonAnhaengig : Bool) : Option (Aussage String) :=
  seit fassung382 tag (.gilt (if beimInkrafttretenSchonAnhaengig then "Fortführung durch die Bezirksverwaltungsbehörde" else "§ 338 Abs 9 neu"))

/-- **§ 382 Abs 46 Schlussteil:** Für vor BGBl. I Nr. 28/2010 geschlossene Verträge bleiben die in Abs 46 Z 1 und 2 genannten Bestimmungen weiter gültig.
    * @key 10007517/p382/abs46/s1 -/
def altvertragsRecht (tag : Datum) (vertragVorBgbl28_2010 : Bool) : Option Rechtslage :=
  seit fassung382 tag (if vertragVorBgbl28_2010 then .bisherige else .neue)

/-- **§ 382 Abs 73:** Mit dem Inkrafttreten von BGBl. I Nr. 18/2015 gelten Verweise in anderen Bundesgesetzen auf das Gewerberegister als Verweise auf das GISA.
    * @key 10007517/p382/abs73 -/
def verweisAufGewerberegister (tag : Datum) (verweisAufGewerberegisterInBundesgesetz : Bool) : Option (Aussage String) :=
  seit fassung382 tag (if verweisAufGewerberegisterInBundesgesetz then .gilt "GISA" else .nichtGeregelt)

/-- **Art. 3 Abs 2 (BGBl. I Nr. 63/1997):** Die aufgezählten neuen Betriebsanlagenbestimmungen sind auf damals offene Verfahren nicht anzuwenden.
    * @key 10007517/art3/abs2 -/
def betriebsanlagenNovelle1997 (tag : Datum) (verfahrenBeimInkrafttretenOffen : Bool) : Option (Aussage Bool) :=
  seit fassungArt3 tag (if verfahrenBeimInkrafttretenOffen then .gilt false else .nichtGeregelt)

/-- **Art. 3 Abs 3:** Für vor dem Inkrafttreten erfolgte Auflassungen gilt § 83 in der alten Fassung.
    * @key 10007517/art3/abs3 -/
def auflassungsRecht (tag : Datum) (aufgelassenVorInkrafttreten : Bool) : Option Rechtslage :=
  seit fassungArt3 tag (if aufgelassenVorInkrafttreten then .bisherige else .neue)

/-- **Art. 3 Abs 4:** Die Verordnung nach § 359b Abs 7 ist auf beim Inkrafttreten der Verordnung offene vereinfachte Verfahren nicht anzuwenden.
    * @key 10007517/art3/abs4 -/
def verordnungNach359bAbs7Anzuwenden (tag : Datum) (vereinfachtesVerfahrenBeimInkrafttretenOffen : Bool) : Option (Aussage Bool) :=
  seit fassungArt3 tag (if vereinfachtesVerfahrenBeimInkrafttretenOffen then .gilt false else .nichtGeregelt)

/-- **Art. 79 Abs 2 (BGBl. I Nr. 111/2010):** Die geänderten Strafbestimmungen sind nicht anzuwenden, wenn das Urteil erster Instanz vor dem Inkrafttreten gefällt wurde; nach Aufhebung eines Urteils ist nach §§ 1 und 61 StGB
    vorzugehen.
    * @key 10007517/art79/abs2/satz1
    * @key 10007517/art79/abs2/satz2 -/
def neueStrafbestimmung (tag : Datum) (urteilErsterInstanzVorInkrafttreten urteilAufgehoben : Bool) : Option (Aussage String) :=
  seit fassungArt79 tag (if urteilErsterInstanzVorInkrafttreten then
    (if urteilAufgehoben then .gilt "Günstigkeitsvergleich nach §§ 1 und 61 StGB" else .gilt "neue Strafbestimmung nicht anwenden")
    else .nichtGeregelt)

/-! ## Sätze -/

/-- Offene Verfahren bleiben beim bisherigen Recht. -/
theorem anhaengig_altes_recht (art : Verfahrensart) :
    altesRechtInAnhaengigemVerfahren ⟨2026, 12, 25⟩ art true = some .bisherige ∧
    altesRechtInAnhaengigemVerfahren ⟨2026, 12, 25⟩ art false = some .nichtGeregeltHier := by
  cases art <;> decide

/-- Verfallsregel und Zuständigkeit je nach Verfahrensstand. -/
theorem guenstigkeit_p371c :
    paragraph371cAufAltverhalten ⟨2026, 12, 25⟩ true true = some .nichtAnzuwenden ∧
    paragraph371cAufAltverhalten ⟨2026, 12, 25⟩ true false = some .ausDieserStelleNichtAusgeschlossen ∧
    paragraph371cAufAltverhalten ⟨2026, 12, 25⟩ false true = some .ausDieserStelleNichtAusgeschlossen ∧
    neueStrafbestimmung ⟨2026, 12, 25⟩ true false = some (.gilt "neue Strafbestimmung nicht anwenden") ∧
    neueStrafbestimmung ⟨2026, 12, 25⟩ true true = some (.gilt "Günstigkeitsvergleich nach §§ 1 und 61 StGB") ∧
    neueStrafbestimmung ⟨2026, 12, 25⟩ false false = some .nichtGeregelt := by decide

/-- Die IPPC-Regeln 2005 greifen ab dem 25. Juni 2005. -/
theorem neue_bestimmungen_ab_25_juni :
    ippcRecht2005 ⟨2026, 12, 25⟩ ⟨2005, 6, 25⟩ = some (.gilt true) ∧ ippcRecht2005 ⟨2026, 12, 25⟩ ⟨2005, 6, 24⟩ = some .nichtGeregelt ∧
    auflassungsRecht ⟨2026, 12, 25⟩ true = some .bisherige ∧ auflassungsRecht ⟨2026, 12, 25⟩ false = some .neue ∧
    altvertragsRecht ⟨2026, 12, 25⟩ true = some .bisherige ∧ altvertragsRecht ⟨2026, 12, 25⟩ false = some .neue ∧
    zustaendigkeitIn338Abs9 ⟨2026, 12, 25⟩ true = some (.gilt "Fortführung durch die Bezirksverwaltungsbehörde") ∧
    verweisAufGewerberegister ⟨2026, 12, 25⟩ false = some .nichtGeregelt := by decide

/-! ## Grenzen und Einzelfälle -/

/-- § 379, § 382, Art. 3 und Art. 79 haben je einen eigenen Fassungsbeginn. -/
theorem fassungsbeginn_uebergang :
    (altesRechtInAnhaengigemVerfahren ⟨2018, 12, 29⟩ .betriebsanlage2008 true).isSome = true ∧
    (altesRechtInAnhaengigemVerfahren ⟨2018, 12, 28⟩ .betriebsanlage2008 true).isSome = false ∧
    (neueP356Und359bAnzuwenden ⟨2018, 12, 29⟩ true).isSome = true ∧
    (neueP356Und359bAnzuwenden ⟨2018, 12, 28⟩ true).isSome = false ∧
    (altverfahren2002 ⟨2026, 10, 30⟩ true).isSome = true ∧
    (altverfahren2002 ⟨2026, 10, 29⟩ true).isSome = false ∧
    (p359bAbs1Z2Anzuwenden ⟨2026, 10, 30⟩ true).isSome = true ∧
    (p359bAbs1Z2Anzuwenden ⟨2026, 10, 29⟩ true).isSome = false ∧
    (ippcRecht2005 ⟨2026, 10, 30⟩ ⟨2006, 1, 1⟩).isSome = true ∧
    (ippcRecht2005 ⟨2026, 10, 29⟩ ⟨2006, 1, 1⟩).isSome = false ∧
    (altverfahren2017 ⟨2026, 10, 30⟩ true).isSome = true ∧
    (altverfahren2017 ⟨2026, 10, 29⟩ true).isSome = false ∧
    (paragraph371cAufAltverhalten ⟨2026, 10, 30⟩ true true).isSome = true ∧
    (paragraph371cAufAltverhalten ⟨2026, 10, 29⟩ true true).isSome = false ∧
    (zustaendigkeitIn338Abs9 ⟨2026, 10, 30⟩ true).isSome = true ∧
    (zustaendigkeitIn338Abs9 ⟨2026, 10, 29⟩ true).isSome = false ∧
    (altvertragsRecht ⟨2026, 10, 30⟩ true).isSome = true ∧
    (altvertragsRecht ⟨2026, 10, 29⟩ true).isSome = false ∧
    (verweisAufGewerberegister ⟨2026, 10, 30⟩ true).isSome = true ∧
    (verweisAufGewerberegister ⟨2026, 10, 29⟩ true).isSome = false ∧
    (betriebsanlagenNovelle1997 ⟨2000, 1, 1⟩ true).isSome = true ∧
    (betriebsanlagenNovelle1997 ⟨1999, 12, 31⟩ true).isSome = false ∧
    (auflassungsRecht ⟨2000, 1, 1⟩ true).isSome = true ∧
    (auflassungsRecht ⟨1999, 12, 31⟩ true).isSome = false ∧
    (verordnungNach359bAbs7Anzuwenden ⟨2000, 1, 1⟩ true).isSome = true ∧
    (verordnungNach359bAbs7Anzuwenden ⟨1999, 12, 31⟩ true).isSome = false ∧
    (neueStrafbestimmung ⟨2009, 12, 31⟩ true true).isSome = true ∧
    (neueStrafbestimmung ⟨2009, 12, 30⟩ true true).isSome = false := by decide

/-- Nur offene Verfahren bleiben beim alten Recht. -/
theorem faelle_anhaengige_verfahren :
    neueP356Und359bAnzuwenden ⟨2026, 12, 25⟩ true = some (.gilt false) ∧
    neueP356Und359bAnzuwenden ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    altverfahren2002 ⟨2026, 12, 25⟩ true = some .bisherige ∧
    altverfahren2002 ⟨2026, 12, 25⟩ false = some .nichtGeregeltHier ∧
    p359bAbs1Z2Anzuwenden ⟨2026, 12, 25⟩ true = some (.gilt false) ∧
    p359bAbs1Z2Anzuwenden ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    altverfahren2017 ⟨2026, 12, 25⟩ true = some .bisherige ∧
    altverfahren2017 ⟨2026, 12, 25⟩ false = some .nichtGeregeltHier ∧
    betriebsanlagenNovelle1997 ⟨2026, 12, 25⟩ true = some (.gilt false) ∧
    betriebsanlagenNovelle1997 ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    verordnungNach359bAbs7Anzuwenden ⟨2026, 12, 25⟩ true = some (.gilt false) ∧
    verordnungNach359bAbs7Anzuwenden ⟨2026, 12, 25⟩ false = some .nichtGeregelt := by decide

end AustrianLawLean.GewO.AnhaengigeVerfahren379
