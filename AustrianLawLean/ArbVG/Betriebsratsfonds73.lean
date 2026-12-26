import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Betriebsratsumlage, Betriebsratsfonds und Rechnungsprüfer (§§ 73 bis 75 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`:
§ 73 (`NOR12097044`), § 74 (`NOR12097045`), § 75 (`NOR40188838`), § 169 (`NOR12112274`).

Die Fassung des § 75 bis 31. Dezember 2016 (RIS, Stichtag 1. Juni 2016) sah eine Dauer von vier Jahren vor. Übergang: § 272 Abs 30 ArbVG: § 75
Abs 2 in der Fassung BGBl. I Nr. 12/2017 ab 1. Jänner 2017, für nach dem 31. Dezember 2016 konstituierte Organe. § 62b
(`NOR12097032`) steht in `ArbVG.Fortdauer62b`.

Zitate:
* **§ 73 Abs 1 ArbVG:** „Sie darf höchstens ein halbes Prozent des Bruttoarbeitsentgelts betragen.“
* **§ 73 Abs 2 ArbVG:** „zur Beschlußfassung ist die Anwesenheit von mindestens der Hälfte der stimmberechtigten Arbeitnehmer
  erforderlich“
* **§ 74 Abs 3 ArbVG:** „Die Mittel des Betriebsratsfonds dürfen nur zu den in § 73 Abs. 1 bezeichneten Zwecken verwendet werden.“
* **§ 74 Abs 5 ArbVG:** „wenn sich nicht innerhalb eines Jahres ein funktionsfähiger Betriebsrat konstituiert“
* **§ 74 Abs 11 ArbVG:** „Erfolgt die Konstituierung eines Betriebsrates nicht spätestens sechs Monate nach Ablauf der Fristen
  gemäß § 62b“
* **§ 75 Abs 1 ArbVG:** „einen in Betrieben (Arbeitnehmergruppen) mit mehr als 20 Arbeitnehmern zwei Rechnungsprüfer“
* **§ 75 Abs 2 ArbVG:** „Die Tätigkeit der Rechnungsprüfer (Stellvertreter) dauert fünf Jahre“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (26. 12. 2026): OGH-Rechtssätze zu §§ 73 bis 75 ArbVG (Justiz), Auswahl; VwGH 0189/78 zum Rechnungsprüfer. VfGH
nicht abgefragt.

* **VwGH 0189/78** (ECLI:AT:VWGH:1979:1978000189.X01, 9. 11. 1979): »Ein einzelner Rechnungsprüfer ist als Organmitglied
  berechtigt das Einigungsamt allein unmittelbar zur Durchsetzung betriebsverfassungsrechtlicher Ansprüche gegenüber dem
  Betriebsrat anzurufen.« Die Einigungsämter gibt es nicht mehr.

* **OGH RS0051102** (ECLI:AT:OGH0002:1978:RS0051102): »Die Errichtung des Betriebsratsfonds bedarf keines besonderen Aktes, die Entstehung erfolgt vielmehr durch die Zuwendung von Leistungen (hier: Anspruch auf Verfügung über Teil der Cagnotte).«
* **OGH RS0132742** (ECLI:AT:OGH0002:2019:RS0132742): »Abseits von Verstößen gegen elementarste Grundsätze des Betriebsversammlungsrechts kann ein Arbeitgeber die Ungültigkeit des Beschlusses der Betriebsversammlung auf Einhebung einer Betriebsratsumlage dem Begehren nach § 73 Abs 2 ArbVG auf Einbehaltung und Abführung der Betriebsratsumlage an den Betriebsratsfonds nicht entgegenhalten.«
* **OGH RS0132743** (ECLI:AT:OGH0002:2019:RS0132743): »Die Rechtspersönlichkeit des Betriebsratsfonds hängt nicht von der Gültigkeit des Beschlusses auf Einhebung einer Betriebsratsumlage ab, sondern nur davon, dass ihm tatsächlich zweckgewidmetes Vermögen zugekommen ist.«
* **OGH RS0132744** (ECLI:AT:OGH0002:2019:RS0132744): »Wenn § 73 Abs 3 ArbVG den Arbeitgeber verpflichtet, die Umlagen vom Arbeitsentgelt einzubehalten und bei jeder Lohn-(Gehalts-)Auszahlung an den Betriebsratsfonds abzuführen, so stellt dies materiell-rechtlich eine besondere gesetzliche Anweisung auf Schuld dar.«
* **OGH RS0114761** (ECLI:AT:OGH0002:2001:RS0114761): »Auch Wohlfahrtsaktivitäten zugunsten in den Ruhestand getretener ehemaliger Arbeitnehmer und ihrer Angehöriger (Sterbekasse) sind dem Betriebsratsfonds zuzurechnen.«
* **OGH RS0051099** (ECLI:AT:OGH0002:1978:RS0051099): »Die zum Betriebsratsfonds gehörigen Vermögenschaften scheiden aus dem Vermögen der einzelnen Arbeitnehmer oder sonstiger dritter Personen, von denen das Vermögen stammt, aus.«
* **OGH RS0051104** (ECLI:AT:OGH0002:1978:RS0051104): »Alle Rechte und Pflichten aus Verwaltungshandlungen des Betriebsrates sind dem Betriebsratsfonds unmittelbar zuzurechnen, sodaß nur dieser durch derartige Handlungen und Entscheidungen berechtigt und verpflichtet wird.«
* **OGH RS0116939** (ECLI:AT:OGH0002:2002:RS0116939): »Die Verantwortung für die Verwaltung des Betriebsratsfonds trifft den gesamten Betriebsrat.«
* **OGH RS0116937** (ECLI:AT:OGH0002:2002:RS0116937): »Betriebsrat und Betriebsratsvorsitzender werden grundsätzlich als Organe des Betriebsratsfonds verstanden.«
* **OGH RS0112698** (ECLI:AT:OGH0002:1999:RS0112698): »Das Einsichtsrecht eines Betriebsratsmitglieds in die Gebarung des Betriebsratsfonds für Zeiten seiner Tätigkeit ist nicht dadurch erloschen, daß sein Dienstverhältnis beendet ist, sodaß die Beendigung des Dienstverhältnisses keinen tauglichen Oppositionsgrund bildet.«
* **OGH RS0051057** (ECLI:AT:OGH0002:1986:RS0051057): »Auch für Rechnungsprüfer gilt das Beschränkungsverbot und Benachteiligungsverbot des § 37 Abs 1 ArbVG; ihr auf die Kontrolle der Gebarung des Betriebsratsfonds beschränkter, mit den vielfältigen Aufgaben eines Betriebsratsmitgliedes in keiner Weise vergleichbarer Tätigkeitsbereich läßt aber eine analoge Anwendung auch des besonderen Kündigungsschutzes und Entlassungsschutzes nach §§ 120 ff ArbVG weder geboten noch zulässig erscheinen.«

## Spannungen

### Welche Amtsdauer für vor 2017 gewählte Rechnungsprüfer gilt

**Art:** Ergänzung

**Wortlaut:** § 75 Abs 2 gibt fünf Jahre; § 272 Abs 30 lässt die neue Fassung für Organe gelten, die nach dem 31. Dezember 2016
konstituiert werden. Rechnungsprüfer sind Organe (§ 40 Abs 2 Z 6; so auch VwGH 0189/78), werden aber gewählt und nicht
konstituiert.

**Rechtsprechung:** Eine Stelle dazu, was bei Rechnungsprüfern als Konstituierung gilt, wurde nicht gefunden.

**Modell:** `ArbVG.Betriebsratsfonds73.arbvgPrueferDauer` rechnet beide Lesarten (die Wahl ersetzt die Konstituierung; es gibt
keine, dann gilt die neue Fassung). Sind die Ergebnisse verschieden, ist das Ergebnis offen.

## Befunde

* **Umlage höchstens 0,5 Prozent (`arbvg_umlage_grenze`).**
* **Für Wahlen von 2013 bis 2016 ist die Amtsdauer der Rechnungsprüfer offen (`arbvg_pruefer_dauer`):** vier oder fünf Jahre.
* **Ohne Betriebsrat binnen eines Jahres ist der Fonds aufzulösen (`arbvg_fonds_aufloesung`).**

## Annahmen

* Beträge sind Cent. Aufteilungen nach Kopfzahlen rundet das Modell ab; die Rundung regelt das Gesetz nicht.
* Fristen nach § 169 ArbVG mit §§ 32, 33 AVG.

## Nicht modelliert

* Die Mehrheit für den Umlagenbeschluss folgt aus den Regeln für die Betriebsversammlung (§ 49), hier nur Antrag und Anwesenheit.
  Verfahren zur Auflösung im Einzelnen (§ 74 Abs 4, 12 und 14) nur als Pflichten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 73 bis 75 ArbVG, OGH RS0132742, RS0051102, RS0112698, VwGH 0189/78 | `arbvg_umlage_grenze`, `arbvg_fonds_aufloesung`, `arbvg_fonds_teilung`, `arbvg_pruefer_dauer`

namespace AustrianLawLean.ArbVG.Betriebsratsfonds73

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Umlage (§ 73) -/

/-- Zwecke (§ 73 Abs 1): Geschäftsführung des Betriebsrats und der Konzernvertretung, Wohlfahrtseinrichtungen und -maßnahmen. -/
inductive Zweck where
  | geschaeftsfuehrung
  | konzernvertretung
  | wohlfahrtseinrichtung
  | wohlfahrtsmassnahme
  | sonstiges
  deriving DecidableEq, Repr

/-- **Zulässiger Zweck (§ 73 Abs 1 Satz 1, § 74 Abs 3).**
@key p73/abs1/satz1
@key p74/abs3 -/
def arbvgZweckZulaessig (z : Zweck) : Bool := decide (z ≠ .sonstiges)

/-- **Höchstmaß (§ 73 Abs 1 Satz 2):** ein halbes Prozent des Bruttoarbeitsentgelts.
@key p73/abs1/satz2 -/
def arbvgUmlageZulaessig (umlageCent bruttoCent : Nat) : Bool := decide (200 * umlageCent ≤ bruttoCent)

/-- **Beschluss der Umlage (§ 73 Abs 2):** auf Antrag des Betriebsrats und bei Anwesenheit mindestens der Hälfte der stimmberechtigten
Arbeitnehmer. Die Mehrheit ist gesondert zu prüfen.
@key p73/abs2 -/
def arbvgUmlageBeschlussMoeglich (antragDesBetriebsrats : Bool) (anwesend stimmberechtigt : Nat) : Bool :=
  antragDesBetriebsrats && decide (stimmberechtigt ≤ 2 * anwesend)

/-- **Einbehalt (§ 73 Abs 3):** Der Arbeitgeber behält die Umlage vom Entgelt ein und führt sie bei jeder Auszahlung an den Fonds ab.
@key p73/abs3 -/
def arbvgEinbehalt (umlageCent ausgezahlteMale : Nat) : Nat := umlageCent * ausgezahlteMale

/-! ## Fonds (§ 74) -/

/-- **Fonds (§ 74 Abs 1):** Er entsteht mit dem Zufluss zweckgewidmeten Vermögens und hat Rechtspersönlichkeit.
@key p74/abs1 -/
def arbvgFondsEntstanden (zweckgewidmetesVermoegenCent : Nat) : Bool := decide (0 < zweckgewidmetesVermoegenCent)

/-- **Verwaltung und Vertretung (§ 74 Abs 2):** Verwaltung durch den Betriebsrat, Vertretung durch den Vorsitzenden, bei Verhinderung den
Stellvertreter.
@key p74/abs2/satz1
@key p74/abs2/satz2 -/
def arbvgFondsVertreter (vorsitzVerhindert : Bool) : String := if vorsitzVerhindert then "Stellvertretung" else "Vorsitz"

/-- **Regelung für das Fehlen (§ 74 Abs 4):** Der Beschluss umschreibt die nötige Verwaltung, die Höchstdauer und das Organ.
@key p74/abs4/satz1
@key p74/abs4/satz2 -/
def arbvgNotfallregelungVollstaendig (taetigkeit hoechstdauer organ : Bool) : Bool := taetigkeit && hoechstdauer && organ

/-- Wer den Fonds vorläufig verwaltet. -/
inductive Interim where
  | beschlossenesOrgan
  /-- Die von der Versammlung nachträglich beauftragte Person oder Personengruppe (Abs 5 Satz 2). -/
  | beauftragtePerson
  | aeltesterRechnungspruefer
  | interessenvertretung
  deriving DecidableEq, Repr

/-- **Vorläufige Verwaltung (§ 74 Abs 5):** nach dem Beschluss des Abs 4; fehlt er, kann die vom Rechnungsprüfer oder der
Interessenvertretung einberufene Versammlung eine andere Person beauftragen (`neuBeauftragt`); sonst der älteste
funktionsfähige Rechnungsprüfer, sonst die gesetzliche Interessenvertretung.
@key p74/abs5/satz1
@key p74/abs5/satz2 -/
def arbvgInterim (beschlussVorhanden neuBeauftragt pruefer : Bool) : Interim :=
  if beschlussVorhanden then .beschlossenesOrgan
  else if neuBeauftragt then .beauftragtePerson
  else if pruefer then .aeltesterRechnungspruefer else .interessenvertretung

/-- **Umfang der vorläufigen Verwaltung (§ 74 Abs 5 Satz 3):** nur laufende Angelegenheiten. Für das nach Abs 4 beschlossene Organ
gilt, was der Beschluss umschreibt (`imBeschlussUmschrieben`).
@key p74/abs5/satz3 -/
def arbvgInterimHandlungZulaessig (wer : Interim) (laufend imBeschlussUmschrieben : Bool) : Bool :=
  match wer with
  | .beschlossenesOrgan => imBeschlussUmschrieben
  | _ => laufend

/-- **Auflösung ohne Betriebsrat (§ 74 Abs 5 Satz 4):** aufzulösen, wenn sich nicht innerhalb eines Jahres ein funktionsfähiger Betriebsrat
konstituiert (Zeitraum ab `beginnFehlen`, Fristende nach § 169).
@key p74/abs5/satz4 -/
def arbvgAuflosungOhneBetriebsrat (k : Kalender) (beginnFehlen : Datum) (konstituiert : Option Datum) (heute : Datum) : Bool :=
  let ende := Datum.ofTag (fristEndeMonate k beginnFehlen 12)
  match konstituiert with
  | some t => !t.le ende
  | none => ende.lt heute

/-- **Auflösung (§ 74 Abs 7 Satz 1 und Abs 5 Satz 4):** der Betrieb wird dauernd eingestellt, oder es konstituiert sich binnen eines
Jahres ab `beginnFehlen` kein funktionsfähiger Betriebsrat (`none`: der Betriebsrat fehlt nicht).
@key p74/abs7/satz1 -/
def arbvgAufzuloesen (k : Kalender) (dauerndEingestellt : Bool) (beginnFehlen konstituiert : Option Datum) (heute : Datum) : Bool :=
  dauerndEingestellt || (match beginnFehlen with
    | some b => arbvgAuflosungOhneBetriebsrat k b konstituiert heute
    | none => false)

/-- Beschlüsse und Maßnahmen, über die zu verständigen ist. -/
inductive Meldung where
  | beschlussAbs7
  | beschlussAbs9
  | beschlussAbs10
  | massnahmeAbs8
  | massnahmeAbs11
  | sonstiges
  deriving DecidableEq, Repr

/-- **Verständigung (§ 74 Abs 12 Satz 1):** Die Interessenvertretung ist von Beschlüssen nach Abs 7, 9 und 10 und Maßnahmen nach
Abs 8 und 11 zu verständigen; zu anderem sagt der Satz nichts (`none`).
@key p74/abs12/satz1 -/
def arbvgZuVerstaendigen : Meldung → Option Bool
  | .sonstiges => none
  | _ => some true

/-- Vorgänge, deren Durchführung zu überwachen ist. -/
inductive Vorgang where
  | aufloesung
  | zusammenlegung
  | trennung
  | vermoegensteilung
  /-- Vorläufige Verwaltung; `durchInteressenvertretung`: sie führt sie selbst. -/
  | interimistischeVerwaltung (durchInteressenvertretung : Bool)
  | andererVorgang
  deriving DecidableEq, Repr

/-- **Überwachung (§ 74 Abs 12 Satz 2):** die gesetzliche Interessenvertretung überwacht Auflösung, Zusammenlegung, Trennung,
Vermögensteilung und die vorläufige Verwaltung, soweit sie diese nicht selbst führt; zu anderem sagt der Satz nichts (`none`).
@key p74/abs12/satz2 -/
def arbvgUeberwacht : Vorgang → Option Bool
  | .aufloesung | .zusammenlegung | .trennung | .vermoegensteilung => some true
  | .interimistischeVerwaltung selbst => some (!selbst)
  | .andererVorgang => none

/-- **Auflösung bei dauernder Einstellung (§ 74 Abs 7):** Nähere Regelung bei Errichtung; spätere Beschlüsse gelten, wenn sie mindestens
ein Jahr vor der Einstellung gefasst wurden oder die im letzten Jahr Ausgeschiedenen angemessen berücksichtigen (Wertung).
@key p74/abs7/satz3 -/
def arbvgSpaetererBeschlussGueltig (mindestensEinJahrVorher : Bool) (beruecksichtigtAusgeschiedene : Wertung) : Wertung :=
  oder (ofBool mindestensEinJahrVorher) beruecksichtigtAusgeschiedene

/-- Anlass einer Änderung der Fonds. -/
inductive FondsAnlass where
  /-- Ein gemeinsamer Betriebsrat folgt auf getrennte. -/
  | gemeinsamStattGetrennt
  | zusammenschlussVonBetrieben
  /-- Getrennte Betriebsräte folgen auf einen gemeinsamen. -/
  | getrenntStattGemeinsam
  deriving DecidableEq, Repr

/-- Ergebnis für die Fonds. -/
inductive Fondsform where
  | einheitlich
  | getrennt
  deriving DecidableEq, Repr

/-- **Verschmelzung und Zerfall (§ 74 Abs 8 Satz 1 bis 3).**
@key p74/abs8/satz1
@key p74/abs8/satz2
@key p74/abs8/satz3 -/
def arbvgFondsNachWahl : FondsAnlass → Fondsform
  | .gemeinsamStattGetrennt | .zusammenschlussVonBetrieben => .einheitlich
  | .getrenntStattGemeinsam => .getrennt

/-- **Teilung nach Köpfen (§ 74 Abs 8 Satz 4 und Abs 11 Satz 1):** Anteile am Vermögen nach den Beschäftigtenzahlen der Teile,
abgerundet; der letzte Teil erhält den Rest. `none`, wenn alle Teile keine Beschäftigten haben.
@key p74/abs8/satz4
@key p74/abs11/satz1 -/
def arbvgTeilung (vermoegenCent : Nat) (teile : List Nat) : Option (List Nat) :=
  let s := teile.sum
  if s = 0 then none
  else
    let vorne := teile.dropLast.map (fun t => vermoegenCent * t / s)
    some (vorne ++ [vermoegenCent - vorne.sum])

/-- **Anspruch bei rechtlicher Verselbständigung (§ 74 Abs 11 Satz 2):** erlischt, wenn der Betriebsrat nicht spätestens sechs Monate nach
Ablauf der Fristen des § 62b konstituiert ist.
@key p74/abs11/satz2 -/
def arbvgAnspruchErloschen (k : Kalender) (fristEnde62b : Datum) (konstituiert : Option Datum) (heute : Datum) : Bool :=
  let ende := Datum.ofTag (fristEndeMonate k fristEnde62b 6)
  match konstituiert with
  | some t => !t.le ende
  | none => ende.lt heute

/-- **Gemeinsamer Fonds bei getrennten Betriebsräten (§ 74 Abs 10):** durch übereinstimmende Beschlüsse der Gruppenversammlungen für beide
Gruppen, verwaltet vom Betriebsausschuss; während der Tätigkeitsdauer nicht widerrufbar.
@key p74/abs10/satz1
@key p74/abs10/satz2 -/
def arbvgGemeinsamerFonds (getrennteBetriebsraete beschlussArbeiter beschlussAngestellte : Bool) : Bool :=
  getrennteBetriebsraete && beschlussArbeiter && beschlussAngestellte

/-- Gründe, aus denen die Interessenvertretung selbst durchführt. -/
inductive Mangel where
  | keinBeschluss
  | zweckFehlt
  | undurchfuehrbar
  | keiner
  deriving DecidableEq, Repr

/-- **Bestehende Fonds beim gemeinsamen Betriebsrat (§ 74 Abs 9):** Errichten die Gruppen einen gemeinsamen Betriebsrat (§ 40 Abs 3),
regelt die zuständige Versammlung die Verwendung durch Beschluss; fehlt er, ist es ein Fall des Abs 13 (`.keinBeschluss`).
Ohne gemeinsamen Betriebsrat sagt Abs 9 nichts (`none`).
@key p74/abs9 -/
def arbvgBestehendeFonds (gemeinsamerBetriebsrat beschlossen : Bool) : Option Mangel :=
  if gemeinsamerBetriebsrat then some (if beschlossen then .keiner else .keinBeschluss) else none

/-- **Durchführung durch die Interessenvertretung (§ 74 Abs 13).**
@key p74/abs13/satz1
@key p74/abs13/z1
@key p74/abs13/z2
@key p74/abs13/z3 -/
def arbvgInteressenvertretungFuehrtDurch (m : Mangel) : Bool := decide (m ≠ .keiner)

/-- **Überschuss (§ 74 Abs 14):** für Wohlfahrtsmaßnahmen und -einrichtungen.
@key p74/abs14 -/
def arbvgUeberschussZweck (z : Zweck) : Bool := decide (z = .wohlfahrtseinrichtung ∨ z = .wohlfahrtsmassnahme)

/-! ## Rechnungsprüfer (§ 75) -/

/-- **Zahl (§ 75 Abs 1 Satz 1):** einer, bei mehr als 20 Arbeitnehmern zwei.
@key p75/abs1/satz1 -/
def arbvgPrueferZahl (arbeitnehmer : Nat) : Nat := if 20 < arbeitnehmer then 2 else 1

/-- **Wählbar (§ 75 Abs 1 Satz 2):** nicht, wer dem Betriebsrat angehört.
@key p75/abs1/satz2 -/
def arbvgPrueferWaehlbar (betriebsratsmitglied : Bool) : Bool := !betriebsratsmitglied

/-- **Gemeinsame Wahl (§ 75 Abs 3 und 4):** möglich, wenn mehr als zwei Betriebsratsmitglieder zu wählen sind und die Versammlung es bei
der Wahl des Wahlvorstands beschließt; dann führt der Wahlvorstand auch diese Wahl durch, auch mit gemeinsamem Stimmzettel.
@key p75/abs3
@key p75/abs4/satz1
@key p75/abs4/satz2
@key p75/abs4/satz4 -/
def arbvgGemeinsameWahl (mandate : Nat) (beschluss : Bool) : Bool := decide (2 < mandate) && beschluss

/-- Ende der Amtsdauer. -/
inductive Dauer where
  | bis (ende : Datum)
  /-- Je nach Lesart endet sie früher oder später. -/
  | offen (frueh spaet : Datum)
  deriving DecidableEq, Repr

/-- **Amtsdauer (§ 75 Abs 2):** fünf Jahre für ab 2017 gewählte; vier, wenn die vier Jahre schon vor 2017 abgelaufen waren; für die
dazwischen (Wahl 2013 bis 2016) offen, je nach Lesart vier oder fünf (siehe Spannungen). Die Wahl nach Abs 3 und 4 beendet früher.
Ergebnis ist der Tag, an dem die Zeit abläuft.
@key p75/abs2/satz1
@key p75/abs2/satz2 -/
def arbvgPrueferDauer (gewaehlt : Datum) (gemeinsameWahl : Option Datum) : Dauer :=
  let kappen := fun (d : Datum) =>
    match gemeinsameWahl with
    | some w => if w.lt d then w else d
    | none => d
  let vier := gewaehlt.plusJahre 4
  let fuenf := gewaehlt.plusJahre 5
  if !gewaehlt.lt ⟨2017, 1, 1⟩ then .bis (kappen fuenf)
  else if vier.lt ⟨2017, 1, 1⟩ then .bis (kappen vier)
  else if kappen vier = kappen fuenf then .bis (kappen vier)
  else .offen (kappen vier) (kappen fuenf)

/-! ## Nicht gerechnet

@nicht-modelliert p74/abs6: Zuständigkeit für die Revision, ohne Rechnung
@nicht-modelliert p74/abs7/satz2: Auftrag, bei Errichtung eine Regelung zu beschließen; fehlt sie, gilt Abs 13
@nicht-modelliert p75/abs1/satz3: Verweis auf § 58 Z 4 (Wahlverfahren)
@nicht-modelliert p75/abs1/satz4: Zeitpunkt der ersten Wahl, anlässlich des Umlagenbeschlusses
@nicht-modelliert p75/abs4/satz3: Verweis auf § 55 Abs 4
@nicht-modelliert p75/abs4/satz5: Verweis auf § 58 Z 4
-/

/-! ## Grenzfälle -/

theorem arbvg_umlage_zwecke :
    arbvgZweckZulaessig .geschaeftsfuehrung = true ∧ arbvgZweckZulaessig .konzernvertretung = true ∧
    arbvgZweckZulaessig .wohlfahrtseinrichtung = true ∧ arbvgZweckZulaessig .wohlfahrtsmassnahme = true ∧
    arbvgZweckZulaessig .sonstiges = false := by decide

theorem arbvg_umlage_grenze :
    arbvgUmlageZulaessig 1000 200000 = true ∧ arbvgUmlageZulaessig 1001 200000 = false ∧
    arbvgUmlageZulaessig 0 0 = true ∧ arbvgUmlageZulaessig 1 199 = false ∧ arbvgUmlageZulaessig 1 200 = true := by decide

theorem arbvg_umlage_beschluss :
    arbvgUmlageBeschlussMoeglich true 5 10 = true ∧ arbvgUmlageBeschlussMoeglich true 4 10 = false ∧
    arbvgUmlageBeschlussMoeglich false 10 10 = false ∧ arbvgEinbehalt 1000 3 = 3000 := by decide

theorem arbvg_fonds_organe :
    arbvgFondsEntstanden 0 = false ∧ arbvgFondsEntstanden 1 = true ∧ arbvgFondsVertreter false = "Vorsitz" ∧
    arbvgFondsVertreter true = "Stellvertretung" ∧
    arbvgNotfallregelungVollstaendig true true true = true ∧ arbvgNotfallregelungVollstaendig true true false = false ∧
    arbvgNotfallregelungVollstaendig true false true = false ∧ arbvgNotfallregelungVollstaendig false true true = false := by decide

theorem arbvg_fonds_interim :
    arbvgInterim true true false = .beschlossenesOrgan ∧ arbvgInterim false true true = .beauftragtePerson ∧
    arbvgInterim false false true = .aeltesterRechnungspruefer ∧ arbvgInterim false false false = .interessenvertretung ∧
    arbvgInterimHandlungZulaessig .aeltesterRechnungspruefer true false = true ∧
    arbvgInterimHandlungZulaessig .aeltesterRechnungspruefer false true = false ∧
    arbvgInterimHandlungZulaessig .beschlossenesOrgan false true = true ∧
    arbvgInterimHandlungZulaessig .beschlossenesOrgan true false = false := by decide

theorem arbvg_fonds_aufzuloesen :
    arbvgAufzuloesen kalender2026 true none none ⟨2026, 3, 2⟩ = true ∧
    arbvgAufzuloesen kalender2026 false none none ⟨2026, 3, 2⟩ = false ∧
    arbvgAufzuloesen kalender2026 false (some ⟨2026, 3, 2⟩) none ⟨2027, 3, 3⟩ = true ∧
    arbvgAufzuloesen kalender2026 false (some ⟨2026, 3, 2⟩) none ⟨2027, 3, 2⟩ = false := by decide +kernel

theorem arbvg_fonds_meldung_ueberwachung :
    arbvgZuVerstaendigen .beschlussAbs7 = some true ∧ arbvgZuVerstaendigen .massnahmeAbs11 = some true ∧
    arbvgZuVerstaendigen .sonstiges = none ∧ arbvgUeberwacht .aufloesung = some true ∧
    arbvgUeberwacht (.interimistischeVerwaltung false) = some true ∧
    arbvgUeberwacht (.interimistischeVerwaltung true) = some false ∧ arbvgUeberwacht .andererVorgang = none := by decide

theorem arbvg_fonds_nach_wahl :
    arbvgFondsNachWahl .gemeinsamStattGetrennt = .einheitlich ∧
    arbvgFondsNachWahl .zusammenschlussVonBetrieben = .einheitlich ∧
    arbvgFondsNachWahl .getrenntStattGemeinsam = .getrennt := by decide

theorem arbvg_fonds_aufloesung :
    arbvgAuflosungOhneBetriebsrat kalender2026 ⟨2026, 3, 2⟩ none ⟨2027, 3, 2⟩ = false ∧
    arbvgAuflosungOhneBetriebsrat kalender2026 ⟨2026, 3, 2⟩ none ⟨2027, 3, 3⟩ = true ∧
    arbvgAuflosungOhneBetriebsrat kalender2026 ⟨2026, 3, 2⟩ (some ⟨2027, 3, 2⟩) ⟨2027, 6, 1⟩ = false ∧
    arbvgAuflosungOhneBetriebsrat kalender2026 ⟨2026, 3, 2⟩ (some ⟨2027, 3, 3⟩) ⟨2027, 6, 1⟩ = true := by decide +kernel

theorem arbvg_fonds_spaeterer_beschluss :
    arbvgSpaetererBeschlussGueltig true .nein = .ja ∧ arbvgSpaetererBeschlussGueltig false .ja = .ja ∧
    arbvgSpaetererBeschlussGueltig false .nein = .nein ∧ arbvgSpaetererBeschlussGueltig false .offen = .offen := by decide

theorem arbvg_fonds_teilung :
    arbvgTeilung 1000 [3, 1] = some [750, 250] ∧ arbvgTeilung 100 [1, 2] = some [33, 67] ∧
    arbvgTeilung 100 [1, 1, 1] = some [33, 33, 34] ∧ arbvgTeilung 100 [5] = some [100] ∧
    arbvgTeilung 100 [0, 0] = none ∧ arbvgTeilung 100 [] = none := by decide

theorem arbvg_fonds_anspruch :
    arbvgAnspruchErloschen kalender2026 ⟨2026, 3, 2⟩ none ⟨2026, 9, 2⟩ = false ∧
    arbvgAnspruchErloschen kalender2026 ⟨2026, 3, 2⟩ none ⟨2026, 9, 3⟩ = true ∧
    arbvgAnspruchErloschen kalender2026 ⟨2026, 3, 2⟩ (some ⟨2026, 9, 2⟩) ⟨2027, 1, 1⟩ = false ∧
    arbvgAnspruchErloschen kalender2026 ⟨2026, 3, 2⟩ (some ⟨2026, 9, 3⟩) ⟨2027, 1, 1⟩ = true := by decide +kernel

theorem arbvg_fonds_gemeinsam :
    arbvgGemeinsamerFonds true true true = true ∧ arbvgGemeinsamerFonds true true false = false ∧
    arbvgGemeinsamerFonds true false true = false ∧ arbvgGemeinsamerFonds false true true = false := by decide

theorem arbvg_fonds_bestehende :
    arbvgBestehendeFonds true true = some .keiner ∧ arbvgBestehendeFonds true false = some .keinBeschluss ∧
    arbvgBestehendeFonds false true = none := by decide

theorem arbvg_fonds_durchfuehrung :
    arbvgInteressenvertretungFuehrtDurch .keinBeschluss = true ∧ arbvgInteressenvertretungFuehrtDurch .zweckFehlt = true ∧
    arbvgInteressenvertretungFuehrtDurch .undurchfuehrbar = true ∧ arbvgInteressenvertretungFuehrtDurch .keiner = false ∧
    arbvgUeberschussZweck .wohlfahrtsmassnahme = true ∧ arbvgUeberschussZweck .wohlfahrtseinrichtung = true ∧
    arbvgUeberschussZweck .geschaeftsfuehrung = false := by decide

theorem arbvg_pruefer_zahl :
    arbvgPrueferZahl 20 = 1 ∧ arbvgPrueferZahl 21 = 2 ∧ arbvgPrueferWaehlbar true = false ∧ arbvgPrueferWaehlbar false = true ∧
    arbvgGemeinsameWahl 2 true = false ∧ arbvgGemeinsameWahl 3 true = true ∧ arbvgGemeinsameWahl 3 false = false := by decide

theorem arbvg_pruefer_dauer :
    arbvgPrueferDauer ⟨2016, 12, 31⟩ none = .offen ⟨2020, 12, 31⟩ ⟨2021, 12, 31⟩ ∧
    arbvgPrueferDauer ⟨2013, 1, 1⟩ none = .offen ⟨2017, 1, 1⟩ ⟨2018, 1, 1⟩ ∧
    arbvgPrueferDauer ⟨2012, 12, 31⟩ none = .bis ⟨2016, 12, 31⟩ ∧
    arbvgPrueferDauer ⟨2017, 1, 1⟩ none = .bis ⟨2022, 1, 1⟩ ∧
    arbvgPrueferDauer ⟨2015, 5, 2⟩ (some ⟨2018, 5, 2⟩) = .bis ⟨2018, 5, 2⟩ ∧
    arbvgPrueferDauer ⟨2024, 5, 2⟩ (some ⟨2026, 5, 2⟩) = .bis ⟨2026, 5, 2⟩ ∧
    arbvgPrueferDauer ⟨2024, 5, 2⟩ (some ⟨2030, 5, 2⟩) = .bis ⟨2029, 5, 2⟩ := by decide +kernel

end AustrianLawLean.ArbVG.Betriebsratsfonds73
