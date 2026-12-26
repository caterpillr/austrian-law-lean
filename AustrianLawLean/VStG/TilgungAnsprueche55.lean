import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumOrdnung

/-!
# Tilgung, Privatankläger, private Ansprüche und Schlussbestimmungen (§§ 55, 56, 57, 67 bis 70, Art 5 VStG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 55 (`NOR40205659`),
§ 56 (`NOR40147741`), § 57 (`NOR40147742`), § 67 (`NOR40206170`), § 68 (`NOR40261212`), § 69 (`NOR40280813`),
§ 70 (`NOR40206172`), Art 5 (`NOR40096295`). § 56 Abs 1 (Strafantrag binnen sechs Wochen) rechnet `StLSG.Tatbestaende`
mit; hier nur die Stellung des Privatanklägers (Abs 2 und 3).

Zitate:
* **§ 55 VStG:**
  * § 55 Abs 1: „Ein wegen einer Verwaltungsübertretung verhängtes Straferkenntnis zieht, sofern gesetzlich nicht anderes bestimmt ist, keinerlei Straffolgen nach sich und gilt mit Ablauf von fünf Jahren nach Eintritt der Rechtskraft als getilgt.“
  * § 55 Abs 2: „Getilgte Verwaltungsstrafen dürfen in amtlichen Auskünften für Zwecke eines Strafverfahrens nicht erwähnt und bei der Strafbemessung im Verwaltungsstrafverfahren nicht berücksichtigt werden.“
* **§ 56 VStG:**
  * § 56 Abs 2 Satz 1: „Der Privatankläger ist Partei im Sinne des AVG.“
  * § 56 Abs 2 Satz 2: „Er kann jederzeit von der Verfolgung zurücktreten.“
  * § 56 Abs 2 Satz 3: „Leistet er einer Ladung ungerechtfertigt keine Folge oder kommt er einem sonstigen das Verfahren betreffenden Auftrag der Behörde innerhalb der gesetzten Frist nicht nach, so wird angenommen, daß er von der Verfolgung zurückgetreten ist.“
  * § 56 Abs 2 Satz 4: „In diesen Fällen ist das Verfahren einzustellen.“
  * § 56 Abs 3 Satz 1: „Der Privatankläger hat das Recht, gegen die Einstellung Beschwerde beim Verwaltungsgericht zu erheben.“
* **§ 57 VStG:**
  * § 57 Abs 1: „Soweit die Behörde nach einzelnen Verwaltungsvorschriften im Straferkenntnis auch über die aus einer Verwaltungsübertretung abgeleiteten privatrechtlichen Ansprüche zu entscheiden hat, ist der Anspruchsberechtigte Partei im Sinne des AVG.“
  * § 57 Abs 2 Satz 1: „Dem Anspruchsberechtigten steht gegen die im Straferkenntnis enthaltene Entscheidung über seine privatrechtlichen Ansprüche kein Rechtsmittel zu.“
  * § 57 Abs 2 Satz 2: „Es steht ihm aber frei, diese Ansprüche, soweit sie ihm nicht im Verwaltungsstrafverfahren zuerkannt worden sind, im ordentlichen Rechtsweg geltend zu machen.“
  * § 57 Abs 3: „Der Beschuldigte kann die Entscheidung über die privatrechtlichen Ansprüche nur mit Beschwerde beim Verwaltungsgericht anfechten.“
* **§ 67 VStG:**
  * § 67: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **§ 68 VStG:**
  * § 68 Abs 1: „§ 46 Abs. 1a und § 64 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 57/2018 dienen der Umsetzung der Richtlinie 2010/64 EU über das Recht auf Dolmetschleistungen und Übersetzungen in Strafverfahren, ABl. Nr. L 280 vom 26.10.2010 S. 1.“
  * § 68 Abs 2: „§ 33 Abs. 2, § 36a, § 44b und § 46 Abs. 1a in der Fassung des Bundesgesetzes BGBl. I Nr. 57/2018 dienen der Umsetzung der Richtlinie 2012/13/EU über das Recht auf Belehrung und Unterrichtung in Strafverfahren, ABl. Nr. L 142 vom 01.06.2012 S. 1.“
* **§ 69 VStG** (Auswahl der Stichtage, die dieses Paket braucht):
  * § 69 Abs 19 Satz 1: „In der Fassung des Bundesgesetzes BGBl. I Nr. 33/2013 treten in Kraft:“
  * § 69 Abs 20 Satz 1: „Für das Inkrafttreten der durch das Bundesgesetz BGBl. I Nr. 57/2018 geänderten oder eingefügten Bestimmungen und für das Außerkrafttreten der durch das genannte Bundesgesetz aufgehobenen Bestimmungen sowie für den Übergang zur neuen Rechtslage gilt Folgendes:“
* **§ 70 VStG:**
  * § 70: „Mit der Vollziehung dieses Bundesgesetzes ist die Bundesregierung betraut.“
* **Art 5 VStG:**
  * Art 5: „Dieses Bundesgesetz wurde unter Einhaltung der Bestimmungen der Richtlinie 83/189/EWG des Rates über ein Informationsverfahren auf dem Gebiet der Normen und technischen Vorschriften in der Fassung der Richtlinien 88/182/EWG und 94/10/EWG der Europäischen Kommission notifiziert (Notifikationsnummer 2007/549/A).“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Befund:** Eine Verwaltungsstrafe ist fünf Jahre nach der Rechtskraft getilgt und darf dann nicht mehr erschweren
(`tilgung_grenze_fuenf_jahre`).

## Rechtsprechung

Abfragen am 26. Dezember 2026, je die ersten zehn Treffer: VwGH zu „VStG §55“ (73 Treffer) und „VStG §56“ (41, nicht
im Wortlaut gelesen), OGH zu „VStG §57“ (1). VfGH und LVwG nicht abgefragt.

* **VwGH 2005/02/0203 (14. 7. 2006, zur Vorfassung):** `ECLI:AT:VWGH:2006:2005020203.X02`: »Unter dem Begriff "Straferkenntnis" im § 55 Abs. 1 VstG ist die Erlassung des erstinstanzlichen Straferkenntnisses bzw. der Strafverfügung gemeint«.
* **VwGH Ra 2022/12/0030:** `ECLI:AT:VWGH:2024:RA2022120030.L01`: Getilgte Strafen dürfen bei der Strafbemessung nicht berücksichtigt werden, wohl aber »zur Beurteilung der subjektiven Tatseite« herangezogen werden.
* **VwGH Ra 2022/16/0033, Erschwerung:** `ECLI:AT:VWGH:2023:RA2022160033.L01`: Getilgte Straftaten dürfen nicht mehr »als erschwerend oder die Straftat qualifizierend gewertet werden«.
* **VwGH Ra 2022/16/0033, Tilgung im Rechtsmittelverfahren:** `ECLI:AT:VWGH:2023:RA2022160033.L02`: Der Ablauf der Tilgungsfrist gilt auch, wenn er erst »während des Berufungsverfahrens« eintritt.
* **VwGH 2011/03/0099 (Jagdkarte):** `ECLI:AT:VWGH:2013:2011030099.X03`: Die Tilgung ist »nicht etwa eingeschränkt auf Verwaltungsstrafverfahren«.
* **OGH RS0036026 (3 Ob 638/36, 1936):** `ECLI:AT:OGH0002:1936:RS0036026`: »Die Bestimmung des § 393 Abs 4 StPO gilt sinngemäß auch für den in einem Verwaltungsstrafverfahren auf den Rechtsweg verwiesenen Privatbeteiligten (Anspruchsberechtigten).«

## Annahmen

* Die Tilgung tritt mit dem Ablauf des Tages ein, der fünf Jahre nach dem Tag der Rechtskraft liegt (bloßer Zeitablauf
  ohne Verschiebung an freien Tagen).
* § 55 Abs 1 nennt das Straferkenntnis; nach VwGH 2005/02/0203 (zur Vorfassung) ist auch die Strafverfügung gemeint.
  Ob Anonym- und Organstrafverfügung erfasst sind, ist nicht beurteilt.
* Übergang: Die Fassung ‚ab Rechtskraft‘ gilt seit 1. März 2013 (§ 69 Abs 19 Z 2, BGBl. I Nr. 33/2013); davor lief die
  Frist ab der Fällung (Vorfassung des § 55), also nicht später. Für Tage vor dem 1. März 2013 und für frühere Rechtskraft
  vor Ablauf der fünf Jahre gibt es daher keine Antwort (`none`).

## Nicht modelliert

* Abweichende Tilgungsregeln anderer Gesetze (‚sofern gesetzlich nicht anderes bestimmt‘).
* Die Übergangsbestimmungen des § 69 im Einzelnen (Inkrafttretensdaten früherer Fassungen): sie bestimmen nur, ab wann
  eine Fassung galt; die Module rechnen den heutigen Stand und sagen, ab wann.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 56, 57, 67 bis 70, Art 5 VStG, VwGH zur Tilgung | `tilgung_grenze_fuenf_jahre`, `privatanklaeger_ruecktritt_beispiele`, `privatansprueche_beispiele`

namespace AustrianLawLean.VStG.TilgungAnsprueche55

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Tilgung (§ 55) -/

/-- Erster Tag der Fassung ‚ab Rechtskraft‘ (§ 69 Abs 19 Z 2). -/
def neueFassungAb : Datum := ⟨2013, 3, 1⟩

/-- § 55 Abs 1: Ist die Strafe am Tag `tag` getilgt? Ja nach Ablauf von fünf Jahren ab der Rechtskraft. `none` für Tage
    vor dem 1. März 2013 und, solange die fünf Jahre noch laufen, bei früherer Rechtskraft (alte Regel ab Fällung).
    @key 10005770/p55/abs1 -/
def getilgt (rechtskraft tag : Datum) : Option Bool :=
  if tag.toTag < neueFassungAb.toTag then none
  else if (Datum.plusJahre rechtskraft 5).toTag < tag.toTag then some true
  else if neueFassungAb.toTag ≤ rechtskraft.toTag then some false
  else none

/-- Wofür eine frühere Strafe verwendet wird. -/
inductive Verwendung where
  /-- Amtliche Auskunft für Zwecke eines Strafverfahrens. -/
  | auskunftStrafverfahren
  /-- Strafbemessung im Verwaltungsstrafverfahren. -/
  | strafbemessung
  /-- Beurteilung der subjektiven Tatseite. -/
  | subjektiveTatseite
  /-- Anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 55 Abs 2: Darf eine getilgte Strafe verwendet werden? Nicht in Auskünften für Strafverfahren und nicht bei der
    Strafbemessung; die subjektive Tatseite darf sie nach VwGH Ra 2022/12/0030 betreffen; sonst offen. Über nicht
    getilgte Strafen sagt Abs 2 nichts (`none`).
    @key 10005770/p55/abs2 -/
def verwendbar (istGetilgt : Bool) (v : Verwendung) : Option Wertung :=
  if !istGetilgt then none
  else some (match v with
    | .auskunftStrafverfahren => .nein
    | .strafbemessung => .nein
    | .subjektiveTatseite => .ja
    | .anderes => .offen)

/-- **Satz (Grenze beidseitig):** Rechtskraft am 2. März 2021: am 2. März 2026 noch nicht getilgt, am 3. März getilgt.
    Bei Rechtskraft vor dem 1. März 2013 gibt es vor Ablauf der fünf Jahre keine Antwort. -/
theorem tilgung_grenze_fuenf_jahre :
    getilgt ⟨2021, 3, 2⟩ ⟨2026, 3, 2⟩ = some false ∧ getilgt ⟨2021, 3, 2⟩ ⟨2026, 3, 3⟩ = some true ∧
    getilgt ⟨2013, 3, 1⟩ ⟨2013, 3, 1⟩ = some false ∧ getilgt ⟨2013, 2, 28⟩ ⟨2018, 2, 28⟩ = none ∧
    getilgt ⟨2013, 2, 28⟩ ⟨2018, 3, 1⟩ = some true ∧ getilgt ⟨2000, 1, 1⟩ ⟨2013, 3, 1⟩ = some true ∧
    getilgt ⟨2000, 1, 1⟩ ⟨2013, 2, 28⟩ = none ∧
    verwendbar true .strafbemessung = some .nein ∧ verwendbar true .auskunftStrafverfahren = some .nein ∧
    verwendbar true .subjektiveTatseite = some .ja ∧ verwendbar true .anderes = some .offen ∧
    verwendbar false .strafbemessung = none := by
  decide

/-! ## Privatankläger (§ 56 Abs 2 und 3) -/

-- @nicht-modelliert 10005770/p56/abs2/satz1: Parteistellung nach dem AVG ohne Voraussetzung

/-- § 56 Abs 2 Satz 2 und 3: Gilt der Privatankläger als zurückgetreten? Durch Rücktritt oder bei ungerechtfertigtem
    Fernbleiben oder nicht befolgtem Auftrag innerhalb der Frist.
    @key 10005770/p56/abs2/satz2
    @key 10005770/p56/abs2/satz3 -/
def zurueckgetreten (erklaert : Bool) (ladungNichtBefolgtUngerechtfertigt auftragNichtBefolgt : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool erklaert) (Wertung.oder ladungNichtBefolgtUngerechtfertigt auftragNichtBefolgt)

-- @nicht-modelliert 10005770/p56/abs2/satz4: Einstellung ist die Folge von `zurueckgetreten`, ohne weitere Voraussetzung

/-- § 56 Abs 3: Der Privatankläger kann gegen die Einstellung Beschwerde an das Verwaltungsgericht erheben. Über andere
    Personen sagt Abs 3 nichts (`none`).
    @key 10005770/p56/abs3/satz1
    @key 10005770/p56/abs3/satz2 -/
def beschwerdeGegenEinstellung (istPrivatanklaeger eingestellt : Bool) : Option Bool :=
  if istPrivatanklaeger then some eingestellt else none

/-- Beispiele: Rücktritt durch Erklärung oder Säumnis; ungeklärtes Fernbleiben bleibt offen. -/
theorem privatanklaeger_ruecktritt_beispiele :
    zurueckgetreten true .nein .nein = .ja ∧ zurueckgetreten false .ja .nein = .ja ∧
    zurueckgetreten false .nein .ja = .ja ∧ zurueckgetreten false .nein .nein = .nein ∧
    zurueckgetreten false .offen .nein = .offen ∧
    beschwerdeGegenEinstellung true true = some true ∧ beschwerdeGegenEinstellung true false = some false ∧
    beschwerdeGegenEinstellung false true = none := by
  decide

/-! ## Privatrechtliche Ansprüche (§ 57) -/

-- @nicht-modelliert 10005770/p57/abs1: Parteistellung, wo eine Verwaltungsvorschrift die Entscheidung zuweist, ohne weitere Voraussetzung

-- @nicht-modelliert 10005770/p57/abs2/satz1: Ausschluss eines Rechtsmittels ohne Voraussetzung

/-- § 57 Abs 2 Satz 2: Ordentlicher Rechtsweg, soweit nicht zuerkannt (Cent); `none`, wenn mehr zuerkannt wäre als
    beansprucht.
    @key 10005770/p57/abs2/satz2 -/
def rechtswegOffenCent (anspruchCent zuerkanntCent : Nat) : Option Nat :=
  if anspruchCent < zuerkanntCent then none else some (anspruchCent - zuerkanntCent)

-- @nicht-modelliert 10005770/p57/abs3: Anfechtungsweg des Beschuldigten ohne Voraussetzung

/-- Beispiele: voll zuerkannt bleibt nichts, teilweise bleibt der Rest für das Zivilgericht. -/
theorem privatansprueche_beispiele :
    rechtswegOffenCent 30000 30000 = some 0 ∧ rechtswegOffenCent 30000 10000 = some 20000 ∧
    rechtswegOffenCent 30000 30001 = none := by
  decide

/-! ## Schlussbestimmungen (§§ 67 bis 70, Art 5) -/

-- @nicht-modelliert 10005770/p67/t1: dynamische Verweisung ohne eigene Rechnung

-- @nicht-modelliert 10005770/p69/abs1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs10: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs10/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs10/satz2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs11: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs12: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs12/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs12/satz2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs13: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs13/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs13/satz2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs14: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs15: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs16: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs17: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs18: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs18/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs18/satz2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs19/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs19/z1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs19/z2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs19/z4/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs19/z4/satz2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs20: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs20/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs20/z1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs20/z2/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs20/z2/satz2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs20/z2/satz3: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs20/z3/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs20/z3/satz2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs21: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs22: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs23: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs24: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs25: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs3: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs4: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs5: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs6: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs7: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs7/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs7/satz2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs8: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs8/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs8/satz2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs8/satz3: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs9: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs9/satz1: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p69/abs9/satz2: Inkrafttretens- oder Übergangsbestimmung: sagt nur, ab wann welche Fassung gilt; die Module rechnen den heutigen Stand
-- @nicht-modelliert 10005770/p70/t1: Vollzugsklausel
-- @nicht-modelliert 10005770/p68/abs3: Umsetzungshinweis zu einer EU-Richtlinie ohne eigene Rechtsfolge
-- @nicht-modelliert 10005770/p68/abs4: Umsetzungshinweis zu einer EU-Richtlinie ohne eigene Rechtsfolge
-- @nicht-modelliert 10005770/art5/t1: Notifikationshinweis nach der Informationsverfahrensrichtlinie ohne Rechtsfolge
-- @nicht-modelliert 10005770/p68/abs1: Umsetzungshinweis zu einer EU-Richtlinie ohne eigene Rechtsfolge
-- @nicht-modelliert 10005770/p68/abs2: Umsetzungshinweis zu einer EU-Richtlinie ohne eigene Rechtsfolge

end AustrianLawLean.VStG.TilgungAnsprueche55
