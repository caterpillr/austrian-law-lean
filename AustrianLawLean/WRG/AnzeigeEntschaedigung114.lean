import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VwGG.Revisionsfrist

/-!
# Anzeigeverfahren, Amtsbeschwerde und Entschädigung (§§ 114, 115, 116, 117 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 114 (`NOR40127573`), § 115 (`NOR40127574`), § 116 (`NOR40151477`), § 117 (`NOR40151478`).

Zitate:
* **§ 114 WRG:**
  * § 114 Abs 1 Satz 1: „Bewilligungspflichtige Maßnahmen, für die nach diesem Bundesgesetz oder seinen Verordnungen das Anzeigeverfahren vorgesehen ist, sind der Behörde drei Monate vor Inangriffnahme anzuzeigen.“
  * § 114 Abs 1 Satz 2: „Dabei sind die erforderlichen Projektsunterlagen (§ 103) unter Angabe einer drei Jahre nicht überschreitenden Bauvollendungsfrist anzuschließen.“
  * § 114 Abs 2: „Unbeschadet anderer Bestimmungen dieses Bundesgesetzes kann der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft durch Verordnung, sofern es die wasserwirtschaftlichen Verhältnisse zulassen und öffentliche Interessen (§ 105) nicht entgegenstehen, die Anwendung des Anzeigeverfahrens vorschreiben.“
  * § 114 Abs 3 Satz 1: „Die Bewilligung gilt im angegebenen Umfang als erteilt, wenn die Behörde nicht innerhalb von drei Monaten ab Einlangen der Anzeige schriftlich mitteilt, daß die Durchführung eines Bewilligungsverfahrens erforderlich ist.“
  * § 114 Abs 3 Satz 2: „Ein Bewilligungsverfahren ist insbesondere dann durchzuführen, wenn auf Grund der vorliegenden Unterlagen sowie unter Berücksichtigung der bestehenden wasserwirtschaftlichen Verhältnisse eine Beeinträchtigung fremder Rechte oder öffentlicher Interessen zu erwarten ist.“
  * § 114 Abs 3 Satz 3: „Teilt die Behörde dem Anzeigenden schon vor Ablauf der Frist schriftlich mit, dass die Durchführung eines Bewilligungsverfahrens nicht beabsichtigt ist, darf mit der Ausführung der Anlage ab diesem Zeitpunkt begonnen werden.“
  * § 114 Abs 4 Satz 1: „Auf eine Bewilligung nach Abs. 3 finden alle Bestimmungen dieses Gesetzes Anwendung, die sich auf die wasserrechtliche Bewilligung der Maßnahme beziehen.“
  * § 114 Abs 4 Satz 2: „Solche Bewilligungen sind mit 15 Jahren ab Einbringung der Anzeige befristet.“
  * § 114 Abs 4 Satz 3: „Bei anzeigepflichtigen Vorhaben entfällt die Überprüfung der Behörde gem. § 121 Abs. 1.“
  * § 114 Abs 4 Satz 4: „Auf anzeigepflichtige Vorhaben findet – sofern in einem allfälligen Bewilligungsbescheid keine anderen Regelungen getroffen werden – die Überprüfung der Ausführung der Anlage entsprechend § 121 Abs. 4 statt.“
* **§ 115 WRG:**
  * § 115 Satz 1: „Auf nachfolgende Sachverhalte, bei denen keine Änderung der Art und des Maßes der Wasserbenutzung bewirkt wird, ist das Anzeigeverfahren gemäß § 114 mit der Maßgabe anzuwenden, dass die Bewilligungsdauer der des Wasserrechtes entspricht:“
  * § 115 Z 1: „die Änderung oder Erweiterung von Kanalisationsanlagen im Sinne des § 32 Abs. 2;“
  * § 115 Z 2: „die Änderung oder Erweiterung von Trink- und Nutzwasserversorgungsanlagen im Sinne der §§ 9 und 10;“
  * § 115 Z 3: „Zweckänderungen gemäß § 21 Abs. 4;“
  * § 115 Z 4: „technische Maßnahmen zur Erhöhung der Engpassleistung oder zur sonstigen Effizienzsteigerung an bestehenden Anlagen, die keine Auswirkung auf die Restwasserstrecke, die Unterliegerstrecke oder das Stauziel haben.“
  * § 115 Schlussteil: „Maßnahmen gemäß Z 3 und 4, die innerhalb oder außerhalb des prioritären Sanierungsgebietes durchgeführt werden, dürfen künftige Sanierungsmaßnahmen zur Erreichung der Zielsetzungen des nationalen Gewässerbewirtschaftungsplanes nicht erschweren.“
* **§ 116 WRG:**
  * § 116 Abs 1 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann innerhalb der gemäß § 7 Abs. 4 Z 5 VwGVG festgelegten Frist Beschwerde an das Verwaltungsgericht erheben gegen Bescheide,“
  * § 116 Abs 1 Z 1: „mit denen gemäß § 12a Abs. 3 Ausnahmen vom Stand der Technik zugestanden wurden;“
  * § 116 Abs 1 Z 2: „mit denen gemäß § 33b Abs. 10 weniger strenge Regelungen zugelassen wurden;“
  * § 116 Abs 1 Z 3: „zu denen das wasserwirtschaftliche Planungsorgan im Verfahren zur Bescheiderlassung in einer begründeten negativen Stellungname aufgezeigt hat, dass ein Widerspruch zum Nationalen Gewässerbewirtschaftungsplan (Maßnahmenprogramm) sowie zu auf diesem basierenden Regional- oder Sanierungsprogrammen (§ 55g) gegeben ist, in Verfahren, in denen dem wasserwirtschaftlichen Planungsorgan keine Parteistellung zukommt;“
  * § 116 Abs 1 Z 4: „mit denen – trotz Vorliegens einer negativen Stellungname des wasserwirtschaftlichen Planungsorganes – ein Abweichen vom Verschlechterungsverbot zugestanden wurde (§ 104a), in Verfahren, in denen dem wasserwirtschaftlichen Planungsorgan keine Parteistellung zukommt.“
  * § 116 Abs 1 Schlussteil Satz 1: „Bescheide, in denen über Angelegenheiten der Z 1 bis 4 abgesprochen wurde, sind binnen zwei Wochen nach deren Erlassung von der Verwaltungsbehörde unter Anschluss der Entscheidungsunterlagen dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft zuzustellen.“
  * § 116 Abs 1 Schlussteil Satz 2: „Weiters kann der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft zur Wahrung einer einheitlichen Handhabung der Bestimmungen dieses Bundesgesetzes sowie der Einhaltung unionsrechtlicher Vorschriften und zwischenstaatlicher Vereinbarungen von der Verwaltungsbehörde die Zustellung eines auf der Grundlage dieses Bundesgesetzes getroffenen Bescheides von grundsätzlicher Bedeutung binnen drei Monaten ab Erlassung verlangen und innerhalb der gemäß § 7 Abs. 4 Z 5 VwGVG festgelegten Frist Beschwerde an das Verwaltungsgericht erheben.“
  * § 116 Abs 2 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann gegen eine auf der Grundlage dieses Bundesgesetzes getroffene Entscheidung des Verwaltungsgerichts innerhalb der gemäß § 26 Abs. 1 Z 5 VwGG festgelegten Frist Revision an den Verwaltungsgerichtshof erheben.“
  * § 116 Abs 2 Satz 2: „Entscheidungen in Angelegenheiten des Abs. 1 Z 1 bis 4 sind dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft vom Verwaltungsgericht spätestens zwei Wochen nach deren Erlassung zuzustellen.“
  * § 116 Abs 2 Satz 3: „In allen anderen Fällen kann der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft von einem Verwaltungsgericht binnen drei Monaten ab Erlassung einer auf der Grundlage dieses Bundesgesetzes getroffenen Entscheidung deren Zustellung verlangen.“
* **§ 117 WRG:**
  * § 117 Abs 1 Satz 1: „Über die Pflicht zur Leistung von Entschädigungen, Ersätzen, Beiträgen und Kosten, die entweder in diesem Bundesgesetz oder in den für die Pflege und Abwehr bestimmter Gewässer geltenden Sondervorschriften vorgesehen sind, entscheidet, sofern dieses Bundesgesetz (§ 26) oder die betreffende Sondervorschrift nichts anderes bestimmt, die Wasserrechtsbehörde.“
  * § 117 Abs 1 Satz 2: „In der Entscheidung ist auszusprechen, ob, in welcher Form (Sach- oder Geldleistung), auf welche Art, in welcher Höhe und innerhalb welcher Frist die Leistung zu erbringen ist.“
  * § 117 Abs 1 Satz 3: „Gebotenenfalls können auch wiederkehrende Leistungen und die Sicherstellung künftiger Leistungen vorgesehen sowie die Nachprüfung und anderweitige Festlegung nach bestimmten Zeiträumen vorbehalten werden.“
  * § 117 Abs 2 Satz 1: „Bei Ansuchen um Verleihung einer wasserrechtlichen Bewilligung oder um Einräumung eines Zwangsrechtes sind die im Abs. 1 bezeichneten Leistungen in der Regel schon in dem über das Ansuchen ergehenden Bescheide festzusetzen und nur, wenn dies nicht möglich ist, binnen angemessener, ein Jahr nicht überschreitender Frist durch Nachtragsbescheid zu bestimmen.“
  * § 117 Abs 2 Satz 2: „Diesem Nachtragsbescheide kann eine eigene mündliche Verhandlung (§ 107) vorangehen.“
  * § 117 Abs 3 Satz 1: „Eine Partei, der eine Entschädigung unter Vorbehalt der Nachprüfung zuerkannt wurde, kann jederzeit – also auch ohne Rücksicht auf im Sinne des Abs. 1 bestimmte Zeiträume – eine Nachprüfung zwecks allfälliger Neufestsetzung der Entschädigung verlangen.“
  * § 117 Abs 3 Satz 2: „Für den Kostenersatz findet in diesem Falle § 123 Abs. 2 Anwendung.“
  * § 117 Abs 4 Satz 1: „Gegen Entscheidungen der Wasserrechtsbehörde nach Abs. 1 ist eine Beschwerde an das Verwaltungsgericht nicht zulässig.“
  * § 117 Abs 4 Satz 2: „Die Entscheidung tritt außer Kraft, soweit vor Ablauf von zwei Monaten nach Zustellung des Bescheides die gerichtliche Entscheidung beantragt wird.“
  * § 117 Abs 4 Satz 3: „Der Antrag auf gerichtliche Entscheidung kann ohne Zustimmung des Antragsgegners nicht zurückgenommen werden.“
  * § 117 Abs 4 Satz 4: „Bei Zurücknahme des Antrages gilt mangels anderweitiger Vereinbarungen die wasserrechtsbehördlich festgelegte Leistung als vereinbart.“
  * § 117 Abs 4 Satz 5: „Hat nur der durch die Einräumung eines Zwangsrechtes Begünstigte das Gericht angerufen, so darf das Gericht die Entschädigung nicht höher festsetzen, als sie im Bescheid der Verwaltungsbehörde festgesetzt war; hat nur der Enteignete das Gericht angerufen, so darf es die Entschädigung nicht niedriger festsetzen.“
  * § 117 Abs 4 Satz 6: „Dies gilt sinngemäß für die Festsetzung von Ersätzen, Beiträgen und Kosten.“
  * § 117 Abs 5: „Der durch die Einräumung eines Zwangsrechtes Begünstigte kann das Gericht nicht anrufen, wenn er die wasserrechtsbehördlich festgesetzte Leistung erbracht hat, ohne sich spätestens gleichzeitig ausdrücklich die Anrufung des Gerichtes vorbehalten zu haben.“
  * § 117 Abs 6 Satz 1: „Zuständig ist jenes Landesgericht, in dessen Sprengel sich der Gegenstand der Enteignung oder Belastung oder der für die Festlegung von Ersätzen, Beiträgen und Kosten maßgebliche Gegenstand befindet.“
  * § 117 Abs 6 Satz 2: „Auf Verfahren betreffend die Pflicht zur Leistung von Entschädigungen, Ersätzen und Beiträgen finden die Bestimmungen des Eisenbahn-Enteignungsentschädigungsgesetzes, BGBl. Nr. 71/1954 in der geltenden Fassung, sinngemäße Anwendung.“
  * § 117 Abs 6 Satz 3: „In Verfahren betreffend die Pflicht zur Leistung von Kosten (§§ 31 Abs. 3 und 4 und 138 Abs. 3 und 4) sind die allgemeinen Bestimmungen über das gerichtliche Verfahren in Rechtsangelegenheiten außer Streitsachen anzuwenden.“
  * § 117 Abs 7: „Soweit Angelegenheiten des Abs. 1 in Übereinkommen (§ 111 Abs. 3) geregelt werden, hat über die Auslegung und Rechtswirkungen eines solchen Übereinkommens das Gericht (Abs. 6) zu entscheiden.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 im RIS (Justiz und VwGH, Normsuche; VfGH und LVwG nicht); gelesen:
* VwGH 2013/07/0199 (`ECLI:AT:VWGH:2015:2013070199.X01`): Das Anzeigeverfahren gibt es nur, wo das WRG oder eine Verordnung es vorsieht.
* VwGH 2013/07/0199 (`ECLI:AT:VWGH:2015:2013070199.X02`): Die Bewilligungsfiktion tritt nicht ein, wenn das Vorhaben nicht dem Anzeigeverfahren, sondern dem ordentlichen Bewilligungsverfahren unterliegt.
* VwGH Ro 2017/07/0003 (`ECLI:AT:VWGH:2017:RO2017070003.J01`): Ist eine Beeinträchtigung fremder Rechte zu erwarten, kippt das Anzeigeverfahren in ein normales Bewilligungsverfahren.
* VwGH Ro 2021/07/0003 (`ECLI:AT:VWGH:2021:RO2021070003.J01`): Die Revision des Bundesministers läuft sechs Wochen ab Zustellung, sonst ab Kenntnis.
* VwGH 2010/07/0104 (`ECLI:AT:VWGH:2012:2010070104.X01`): Auch die Abweisung eines Entschädigungsantrags ist eine Entscheidung nach § 117 Abs 1; dagegen geht nur der Gerichtsweg.
* OGH RS0106183 (`ECLI:AT:OGH0002:1996:RS0106183`): »Ist in einem Gesetz für die Entscheidung über einen Anspruch die sukzessive Kompetenz von Verwaltungsbehörden und Gerichten vorgesehen, so ist die für die Anrufung des Gerichtes bestimmte Frist - sofern sich aus diesem Gesetz nichts Gegenteiliges ergibt - eine verfahrensrechtliche Frist.«
* OGH RS0108328 (`ECLI:AT:OGH0002:1997:RS0108328`): »beurteilt der erkennende Senat nur die Frist des § 117 Abs 4 WRG als eine verfahrensrechtliche Frist.«
* OGH RS0122231 (`ECLI:AT:OGH0002:2007:RS0122231`) und RS0132699 (`ECLI:AT:OGH0002:2019:RS0132699`): wann die Zweimonatsfrist beginnt, wenn zugleich der Eingriff bekämpft wird.

Die älteren OGH-Rechtssätze zu §§ 114, 115 (RS0082398, RS0082432, RS0045980) betreffen die 1990 aufgehobenen bevorzugten Wasserbauten und sind nicht anzuwenden.

## Spannungen

### bmBeschwerdeEnde
**Art:** veralteter Verweis in § 116 Abs 1
§ 116 Abs 1 Satz 1 und Satz 2 verweisen auf die Frist nach § 7 Abs 4 Z 5 VwGVG. Seit 1. Jänner 2019 hat § 7 Abs 4 VwGVG keine Z 5 mehr; die Regel für das befugte Organ steht in Z 4. Das Modell rechnet nach Z 4. Fehlerseite in `site/fehler/`.

**Wortlautfragen ohne eigenen Rechtssatz:**
* § 114 Abs 3 Satz 1 nennt drei Monate ab Einlangen für die Mitteilung der Behörde; ob das Ende auf einen freien Tag verschoben wird, ist nicht entschieden (VwGH, Suche am 26. Dezember 2026: 0 Treffer). Das Modell nennt beide Lesarten (`offen` dazwischen).
* § 116 Abs 1 Z 3 und 4: »Stellungname« (auch im Bundesgesetzblatt so).

## Annahmen

* Daten vor der gelesenen Fassung (§ 114: 31. März 2011; § 117: 2006; Verwaltungsgerichte: 2014) geben `offen` oder `none`.
* Mitteilungen der Behörde mit einem Tag nach dem Stichtag sind unmögliche Angaben (`offen`). Die Revisionsfrist des Ministeriums wird ohne die Sonderregeln des Frühjahrs 2020 gerechnet.
* Fällt ein Fristfenster in den Zeitraum der COVID-19-Sonderregeln (22. März bis 30. April 2020), wird gerechnet oder `offen` gesagt, wie bei der jeweiligen Funktion angegeben.
* Die Gerichtsfrist nach § 117 Abs 4 ist verfahrensrechtlich (OGH); § 126 Abs 2 ZPO verschiebt das Ende, der Postlauf zählt nicht (§ 89 GOG, Eingang ist der Tag der Aufgabe).

## Befunde

* **Befund in Alltagssprache (`wrg_anzeige_fiktion`):** Hört man drei Monate nach der Anzeige nichts, gilt die Bewilligung bei einem anzeigepflichtigen Vorhaben als erteilt; auf andere Vorhaben trifft das nicht zu.
* **Befund in Alltagssprache (`wrg_entschaedigung_gericht`):** Wer mit der Entschädigungshöhe der Behörde nicht einverstanden ist, muss binnen zwei Monaten ab Zustellung das Gericht anrufen, nicht das Verwaltungsgericht.
* **Befund in Alltagssprache (`wrg_entschaedigung_verbot_verschlechterung`):** Ruft nur eine Seite das Gericht an, kann die Entschädigung zu ihren Lasten nicht verändert werden.

## Nicht modelliert

Verordnungsermächtigungen, die Zustellung an das Ministerium, der Gerichtssprengel und Kostenersatz bei der Nachprüfung.

@nicht-modelliert 10010290/p114/abs2: Verordnungsermächtigung
@nicht-modelliert 10010290/p114/abs4/satz1: Gleichstellung mit der Bewilligung, ohne eigene Bedingung
@nicht-modelliert 10010290/p116/abs1/s1/satz1: Zustellpflicht der Behörde an das Ministerium, Verfahrensanordnung
@nicht-modelliert 10010290/p116/abs2/satz2: Zustellpflicht des Verwaltungsgerichts
@nicht-modelliert 10010290/p117/abs1/satz2: Inhalt der Entscheidung, Katalog
@nicht-modelliert 10010290/p117/abs1/satz3: wiederkehrende Leistungen und Sicherstellung, Ermessen
@nicht-modelliert 10010290/p117/abs2/satz2: Verhandlung zum Nachtragsbescheid, Ermessen
@nicht-modelliert 10010290/p117/abs3/satz2: Verweis auf § 123 Abs 2 (Kosten)
@nicht-modelliert 10010290/p117/abs4/satz6: sinngemäße Geltung für Ersätze, Beiträge, Kosten
@nicht-modelliert 10010290/p117/abs6/satz1: örtlich zuständiges Landesgericht

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 114 bis 117 WRG: Anzeige, Amtsbeschwerde, Entschädigung und Gericht | `wrg_anzeige_fiktion`, `wrg_entschaedigung_gericht`, `wrg_entschaedigung_verbot_verschlechterung`

set_option autoImplicit false

namespace AustrianLawLean.WRG.AnzeigeEntschaedigung114

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag Kalender tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- **§ 114 Abs 1 Satz 1:** Anzeige mindestens drei Monate vor Inangriffnahme.
    @key p114/abs1/satz1 -/
def anzeigeRechtzeitigVorBeginn (anzeige beginn : Datum) : Bool := Datum.le (anzeige.plusMonate 3) beginn

/-- **§ 114 Abs 1 Satz 2:** Die angegebene Bauvollendungsfrist darf drei Jahre nicht überschreiten.
    @key p114/abs1/satz2 -/
def bauvollendungsfristInGrenze (monate : Nat) : Bool := decide (monate ≤ 36)

/-- **Satz (Anzeige):** -/
theorem wrg_anzeige_vorlauf :
    anzeigeRechtzeitigVorBeginn ⟨2026, 3, 5⟩ ⟨2026, 6, 5⟩ = true ∧ anzeigeRechtzeitigVorBeginn ⟨2026, 3, 5⟩ ⟨2026, 6, 4⟩ = false ∧
    bauvollendungsfristInGrenze 36 = true ∧ bauvollendungsfristInGrenze 37 = false := by decide +kernel

/-- Stand eines Anzeigeverfahrens. -/
inductive Stand114 where
  /-- Kein anzeigepflichtiges Vorhaben: § 114 gibt keine Fiktion. -/
  | nichtAnzeigeverfahren
  /-- Die Behörde hat fristgerecht schriftlich ein Bewilligungsverfahren verlangt. -/
  | bewilligungsverfahrenNoetig
  /-- Mitteilung, dass kein Verfahren beabsichtigt ist: Die Ausführung darf beginnen. -/
  | beginnErlaubt
  /-- Frist ohne Mitteilung abgelaufen: Die Bewilligung gilt als erteilt. -/
  | bewilligtFiktiv
  | wartet
  | offen
  deriving DecidableEq, Repr

/-- Der rechnerische und der auf einen Werktag verschobene letzte Tag der drei Monate. -/
def frist114 (k : Fristkalender) (einlangen : Datum) : Tag × Tag :=
  let e := (einlangen.plusMonate 3).toTag
  (e, Regel.avg33.verschiebe k false e)

/-- **§ 114 Abs 3 Satz 1 und 3:** Mitteilung `noetig` (Verfahren erforderlich) und `verzicht` (kein Verfahren beabsichtigt), beide nur schriftlich und als
    Tag. Vor dem 31. März 2011 (gelesene Fassung), bei unmöglichen Daten (Mitteilung vor dem Einlangen oder nach `heute`) und bei einem Fenster in den
    Zeitraum der COVID-19-Sonderregeln: `offen`.
    @key p114/abs3/satz1
    @key p114/abs3/satz3 -/
def stand114 (k : Fristkalender) (vorgesehen : Wertung) (einlangen : Datum) (noetig verzicht : Option Tag) (heute : Tag) : Stand114 :=
  match vorgesehen with
  | .nein => .nichtAnzeigeverfahren
  | .offen => .offen
  | .ja =>
    if Datum.lt einlangen ⟨2011, 3, 31⟩ then .offen
    else
      let f := frist114 k einlangen
      let a := einlangen.toTag
      if a ≤ tagNr 2020 4 30 && tagNr 2020 3 22 ≤ f.2 then .offen
      else
        match noetig with
        | some d =>
          if d < a || heute < d then .offen
          else if d ≤ f.1 then .bewilligungsverfahrenNoetig
          else if d ≤ f.2 then .offen
          else .bewilligtFiktiv
        | none =>
          match verzicht with
          | some v =>
            if v < a || heute < v then .offen
            else if v ≤ f.1 then .beginnErlaubt
            else if f.2 < heute then .bewilligtFiktiv else .wartet
          | none => if f.2 < heute then .bewilligtFiktiv else if heute ≤ f.1 then .wartet else .offen

/-- **§ 114 Abs 3 Satz 2:** Ein Bewilligungsverfahren ist insbesondere bei zu erwartender Beeinträchtigung fremder Rechte oder öffentlicher Interessen zu führen;
    sonst bleibt es `offen` (die Aufzählung ist nicht abschließend).
    @key p114/abs3/satz2 -/
def bewilligungsverfahrenNoetig (fremdeRechteBeeintraechtigt oeffentlicheBeeintraechtigt : Wertung) : Wertung :=
  match oder fremdeRechteBeeintraechtigt oeffentlicheBeeintraechtigt with
  | .ja => .ja
  | _ => .offen

open AustrianLawLean.Grundlagen.Fristende (kalender2026)

/-- **Satz (Fiktion):** Anzeige am 2. März 2026, Fristende 2. Juni 2026 (Dienstag). Ohne Mitteilung gilt die Bewilligung am 3. Juni als erteilt; ein nicht
    anzeigepflichtiges Vorhaben nie. -/
theorem wrg_anzeige_fiktion :
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ none none (tagNr 2026 6 2) = .wartet ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ none none (tagNr 2026 6 3) = .bewilligtFiktiv ∧
    stand114 kalender2026 .nein ⟨2026, 3, 2⟩ none none (tagNr 2026 6 3) = .nichtAnzeigeverfahren ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ (some (tagNr 2026 6 2)) none (tagNr 2026 6 3) = .bewilligungsverfahrenNoetig ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ (some (tagNr 2026 6 3)) none (tagNr 2026 6 4) = .bewilligtFiktiv ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ none (some (tagNr 2026 4 1)) (tagNr 2026 4 2) = .beginnErlaubt ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ (some (tagNr 2026 3 1)) none (tagNr 2026 4 2) = .offen ∧
    stand114 kalender2026 .ja ⟨1999, 3, 2⟩ none none (tagNr 2026 4 2) = .offen ∧
    bewilligungsverfahrenNoetig .nein .nein = .offen ∧ bewilligungsverfahrenNoetig .ja .nein = .ja := by decide +kernel

/-- **§ 114 Abs 4 Satz 2 und § 115:** Befristung der fiktiven Bewilligung: 15 Jahre ab Einbringung der Anzeige; in den Fällen des § 115 die Dauer des
    Wasserrechtes.
    @key p114/abs4/satz2
    @key p115/t1/satz1 -/
def befristungBis (einbringung : Datum) (fall115 : Wertung) (wasserrechtBis : Option Datum) : Option Datum :=
  match fall115 with
  | .nein => some (einbringung.plusJahre 15)
  | .ja => wasserrechtBis
  | .offen => none

/-- Überprüfung der Ausführung bei anzeigepflichtigen Vorhaben. -/
inductive Ueberpruefung114 where
  /-- Entsprechend § 121 Abs 4; die Überprüfung nach § 121 Abs 1 entfällt. -/
  | nachParagraph121Abs4
  /-- Der Bewilligungsbescheid regelt etwas anderes. -/
  | wieImBescheid
  | offen
  deriving DecidableEq, Repr

/-- **§ 114 Abs 4 Satz 3 und 4:**
    @key p114/abs4/satz3
    @key p114/abs4/satz4 -/
def ueberpruefung114 (bescheidRegeltAnderes : Wertung) : Ueberpruefung114 :=
  match bescheidRegeltAnderes with
  | .nein => .nachParagraph121Abs4
  | .ja => .wieImBescheid
  | .offen => .offen

/-- **Satz (Befristung und Überprüfung):** -/
theorem wrg_befristung_114 :
    befristungBis ⟨2026, 3, 2⟩ .nein none = some ⟨2041, 3, 2⟩ ∧ befristungBis ⟨2026, 3, 2⟩ .ja (some ⟨2050, 1, 1⟩) = some ⟨2050, 1, 1⟩ ∧
    befristungBis ⟨2026, 3, 2⟩ .offen none = none ∧ ueberpruefung114 .nein = .nachParagraph121Abs4 := by decide +kernel

/-- Die Änderungen des § 115. -/
inductive Aenderung115 where
  | kanalisation
  | wasserversorgung
  | zweckaenderung
  /-- Z 4: Effizienzsteigerung oder höhere Engpassleistung; mit den Auswirkungen auf Restwasserstrecke, Unterlieger und Stauziel. -/
  | effizienz (restwasserstrecke unterliegerstrecke stauziel : Wertung)
  | sonstige

/-- **§ 115 Satz 1 und Z 1 bis 4:** Gilt das Anzeigeverfahren nach § 115? Art und Maß der Wasserbenutzung dürfen sich nicht ändern.
    @key p115/z1
    @key p115/z2
    @key p115/z3
    @key p115/z4 -/
def faelltUnter115 (a : Aenderung115) (artOderMassGeaendert : Wertung) : Wertung :=
  und (nicht artOderMassGeaendert)
    (match a with
     | .kanalisation => .ja
     | .wasserversorgung => .ja
     | .zweckaenderung => .ja
     | .effizienz r u s => und (nicht r) (und (nicht u) (nicht s))
     | .sonstige => .nein)

/-- **§ 115 Schlussteil:** Maßnahmen nach Z 3 und 4 dürfen künftige Sanierungsmaßnahmen des Nationalen Gewässerbewirtschaftungsplans nicht erschweren.
    `ja`: Der Schlussteil ist verletzt.
    @key p115/s1 -/
def verletztSanierungsvorbehalt (a : Aenderung115) (erschwertSanierung : Wertung) : Wertung :=
  match a with
  | .zweckaenderung => erschwertSanierung
  | .effizienz _ _ _ => erschwertSanierung
  | _ => .nein

/-- **Satz (§ 115):** -/
theorem wrg_115 :
    faelltUnter115 .kanalisation .nein = .ja ∧ faelltUnter115 .kanalisation .ja = .nein ∧
    faelltUnter115 (.effizienz .nein .nein .nein) .nein = .ja ∧ faelltUnter115 (.effizienz .ja .nein .nein) .nein = .nein ∧
    faelltUnter115 (.effizienz .nein .offen .nein) .nein = .offen ∧ faelltUnter115 .sonstige .nein = .nein ∧
    verletztSanierungsvorbehalt .zweckaenderung .ja = .ja ∧ verletztSanierungsvorbehalt .kanalisation .ja = .nein := by decide

/-- **§ 116 Abs 1 Z 1 bis 4:** Gibt es eine Amtsbeschwerde des Bundesministers nach Abs 1 Z 1 bis 4? Z 3 und 4 nur ohne Parteistellung des Planungsorgans.
    @key p116/abs1/satz1
    @key p116/abs1/z1
    @key p116/abs1/z2
    @key p116/abs1/z3
    @key p116/abs1/z4 -/
def bmBeschwerdeGegenstand (ausnahmeStandDerTechnik12a3 wenigerStreng33b10 negativWiderspruchNGP abweichenTrotzNegativ planungsorganPartei : Wertung) :
    Wertung :=
  oder ausnahmeStandDerTechnik12a3 (oder wenigerStreng33b10 (und (nicht planungsorganPartei) (oder negativWiderspruchNGP abweichenTrotzNegativ)))

/-- **Satz (Amtsbeschwerde):** Mit Parteistellung des Planungsorgans zählen Z 3 und 4 nicht. -/
theorem wrg_amtsbeschwerde :
    bmBeschwerdeGegenstand .ja .nein .nein .nein .ja = .ja ∧ bmBeschwerdeGegenstand .nein .nein .ja .nein .ja = .nein ∧
    bmBeschwerdeGegenstand .nein .nein .nein .ja .nein = .ja ∧ bmBeschwerdeGegenstand .nein .nein .nein .nein .nein = .nein := by decide

/-- Ende der Beschwerdefrist des Bundesministers. -/
inductive Ende116 where
  | am (tag : Tag)
  /-- Nicht entschieden: Zustellung vor 2014 oder die Frist berührt die Sonderregeln des Frühjahrs 2020. -/
  | offen
  | nichtBegonnen
  deriving DecidableEq, Repr

/-- **§ 116 Abs 1 Satz 1:** Ende der Beschwerdefrist des Bundesministers: vier Wochen ab Zustellung, sonst Kenntnis (§ 7 Abs 4 Z 4 VwGVG, früher Z 5). -/
def bmBeschwerdeEnde (k : Kalender) (zustellung kenntnis : Option Tag) : Ende116 :=
  match AustrianLawLean.VwGVG.Beschwerde.fristbeginn (.z4 zustellung kenntnis) with
  | none => .nichtBegonnen
  | some t =>
    if t < tagNr 2014 1 1 then .offen
    else
      let e := AustrianLawLean.VwGVG.Beschwerde.beschwerdefristEnde k .bescheid t
      if t ≤ tagNr 2020 4 30 && tagNr 2020 3 22 ≤ e then .offen else .am e

/-- **§ 116 Abs 1 Schlussteil Satz 2:** Zustellung verlangen kann der Bundesminister zur Wahrung einer einheitlichen Handhabung oder der Einhaltung
    unionsrechtlicher Vorschriften und Staatsverträge, von einem Bescheid von grundsätzlicher Bedeutung, binnen drei Monaten ab Erlassung
    (`zustellverlangenRechtzeitig`); danach läuft die Beschwerdefrist (`bmBeschwerdeEnde`).
    @key p116/abs1/s1/satz2 -/
def zustellverlangenZulaessig (zumZweck grundsaetzlicheBedeutung rechtzeitig : Wertung) : Wertung :=
  und zumZweck (und grundsaetzlicheBedeutung rechtzeitig)

/-- **Satz (Zustellverlangen):** Zweck, Bedeutung und Frist sind alle nötig. -/
theorem wrg_zustellverlangen_alle :
    zustellverlangenZulaessig .ja .ja .ja = .ja ∧ zustellverlangenZulaessig .nein .ja .ja = .nein ∧
    zustellverlangenZulaessig .ja .nein .ja = .nein ∧ zustellverlangenZulaessig .ja .ja .nein = .nein ∧
    zustellverlangenZulaessig .offen .ja .ja = .offen := by decide

/-- **§ 116 Abs 2 Satz 1:** Ende der Revisionsfrist: sechs Wochen ab Zustellung, sonst Kenntnis (§ 26 Abs 1 Z 5 VwGG).
    @key p116/abs2/satz1 -/
def bmRevisionsEnde (k : Kalender) (zustellung kenntnis : Option Tag) : Option Tag :=
  match AustrianLawLean.VwGG.Revisionsfrist.grundbeginn (.sonstiger .ja) { zustellung := zustellung, verkuendung := none, kenntnis := kenntnis } with
  | .am t => if t < tagNr 2014 1 1 then none else some (AustrianLawLean.VwGG.Revisionsfrist.fristende k t)
  | _ => none

/-- **§ 116 Abs 1 Schlussteil Satz 2 und Abs 2 Satz 3:** Das Zustellverlangen binnen drei Monaten ab Erlassung. Ein Verlangen vor der Erlassung, eine
    Erlassung vor 2014 und ein Ende an einem freien Tag sind `offen`.
    @key p116/abs2/satz3 -/
def zustellverlangenRechtzeitig (k : Fristkalender) (erlassen verlangt : Datum) : Wertung :=
  if Datum.lt verlangt erlassen || Datum.lt erlassen ⟨2014, 1, 1⟩ then .offen
  else if Datum.le verlangt (erlassen.plusMonate 3) then .ja
  else if verlangt.toTag ≤ Regel.avg33.verschiebe k false (erlassen.plusMonate 3).toTag then .offen
  else .nein

open AustrianLawLean.AVG.Fristen (kalender2026)

/-- **Satz (Fristen des Ministeriums):** Zustellung am 5. März 2026: Beschwerde bis 2. April, Revision bis 16. April 2026. -/
theorem wrg_fristen_ministerium :
    bmBeschwerdeEnde kalender2026 (some (tagNr 2026 3 5)) none = .am (tagNr 2026 4 2) ∧
    bmRevisionsEnde kalender2026 (some (tagNr 2026 3 5)) none = some (tagNr 2026 4 16) ∧
    bmBeschwerdeEnde kalender2026 none none = .nichtBegonnen ∧
    zustellverlangenRechtzeitig AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧
    zustellverlangenRechtzeitig AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein := by decide +kernel

/-- **§ 117 Abs 1 Satz 1:** Entscheidet die Wasserrechtsbehörde? Nur wenn die Leistung im WRG oder in Sondervorschriften vorgesehen ist und weder § 26 noch
    die Sondervorschrift anderes bestimmt.
    @key p117/abs1/satz1 -/
def wasserrechtsbehoerdeEntscheidet (vorgesehen p26OderSondervorschriftAnders : Wertung) : Wertung :=
  und vorgesehen (nicht p26OderSondervorschriftAnders)

/-- **§ 117 Abs 2 Satz 1:** Die Frist für den Nachtragsbescheid muss angemessen sein und darf ein Jahr nicht überschreiten.
    @key p117/abs2/satz1 -/
def nachtragsfristZulaessig (angemessen : Wertung) (monate : Nat) : Wertung := und angemessen (ofBool (decide (monate ≤ 12)))

/-- **§ 117 Abs 3 Satz 1:** Nachprüfung jederzeit verlangbar, wenn der Partei eine Entschädigung unter Vorbehalt der Nachprüfung zuerkannt wurde.
    @key p117/abs3/satz1 -/
def nachpruefungVerlangbar (zuerkannt unterVorbehalt : Wertung) : Wertung := und zuerkannt unterVorbehalt

/-- **§ 117 Abs 4 Satz 1:** Gegen Entscheidungen nach Abs 1 keine Beschwerde an das Verwaltungsgericht. Sonst sagt der Absatz nichts (`offen`).
    @key p117/abs4/satz1 -/
def beschwerdeAnVwgAusgeschlossen (entscheidungNachAbs1 : Wertung) : Wertung :=
  match entscheidungNachAbs1 with
  | .ja => .ja
  | _ => .offen

/-- **§ 117 Abs 4 Satz 2:** Antrag auf gerichtliche Entscheidung binnen zwei Monaten ab Zustellung (verfahrensrechtlich, § 126 Abs 2 ZPO). Die
    Entscheidung der Behörde tritt nur außer Kraft, soweit der Antrag sie bekämpft. Läuft die Frist in den Zeitraum der COVID-19-Sonderregeln, werden Hemmung
    und Unterbrechung gerechnet; dazwischen `offen`.
    @key p117/abs4/satz2 -/
def gerichtRechtzeitig (k : Fristkalender) (zustellung : Datum) (antrag : Tag) : Wertung :=
  if Datum.lt zustellung ⟨2006, 1, 1⟩ then .offen
  else
    let a := zustellung.toTag
    let ende := Regel.zpo126.verschiebe k false (zustellung.plusMonate 2).toTag
    if antrag < a then .offen
    else if a < tagNr 2020 4 30 && tagNr 2020 3 22 ≤ ende then
      let hemmung := (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zpo126 k zustellung (·.plusMonate 2)).spaet
      let unterbrechung := Regel.zpo126.verschiebe k false (Datum.toTag ⟨2020, 7, 1⟩)
      if antrag ≤ ende then .ja else if antrag ≤ max hemmung unterbrechung then .offen else .nein
    else ofBool (decide (antrag ≤ ende))

open AustrianLawLean.Grundlagen.Fristende (kalender2026)

/-- **Satz (Gerichtsfrist):** Zustellung am 5. März 2026: 5. Mai rechtzeitig, 6. Mai nicht. Zustellung am 8. März 2026: Das Ende fällt auf den Freitag, 8. Mai. -/
theorem wrg_entschaedigung_gericht :
    gerichtRechtzeitig kalender2026 ⟨2026, 3, 5⟩ (tagNr 2026 5 5) = .ja ∧
    gerichtRechtzeitig kalender2026 ⟨2026, 3, 5⟩ (tagNr 2026 5 6) = .nein ∧
    gerichtRechtzeitig kalender2026 ⟨2026, 3, 5⟩ (tagNr 2026 3 4) = .offen ∧
    gerichtRechtzeitig kalender2026 ⟨1999, 3, 5⟩ (tagNr 2026 5 5) = .offen ∧
    wasserrechtsbehoerdeEntscheidet .ja .nein = .ja ∧ beschwerdeAnVwgAusgeschlossen .ja = .ja ∧
    nachtragsfristZulaessig .ja 12 = .ja ∧ nachtragsfristZulaessig .ja 13 = .nein ∧ nachtragsfristZulaessig .offen 6 = .offen ∧
    nachpruefungVerlangbar .ja .ja = .ja := by decide +kernel

/-- Was nach der Zurücknahme des Antrags gilt. -/
inductive Ruecknahme where
  /-- Ohne Zustimmung des Antragsgegners nicht zurücknehmbar. -/
  | unwirksam
  /-- Die behördlich festgelegte Leistung gilt als vereinbart. -/
  | bescheidLeistungVereinbart
  | andereVereinbarung
  | offen
  deriving DecidableEq, Repr

/-- **§ 117 Abs 4 Satz 3 und 4:**
    @key p117/abs4/satz3
    @key p117/abs4/satz4 -/
def ruecknahme (zustimmungAntragsgegner andereVereinbarung : Wertung) : Ruecknahme :=
  match zustimmungAntragsgegner, andereVereinbarung with
  | .nein, _ => .unwirksam
  | .offen, _ => .offen
  | .ja, .nein => .bescheidLeistungVereinbart
  | .ja, .ja => .andereVereinbarung
  | .ja, .offen => .offen

/-- Wer das Gericht angerufen hat. -/
inductive Anrufer where
  | beguenstigter
  | enteigneter
  | beide
  deriving DecidableEq, Repr

/-- **§ 117 Abs 4 Satz 5:** Darf das Gericht die Entschädigung `gericht` festsetzen, wenn der Bescheid `bescheid` vorsah (in Cent)?
    @key p117/abs4/satz5 -/
def gerichtlicheHoeheZulaessig : Anrufer → Nat → Nat → Bool
  | .beguenstigter, bescheid, gericht => decide (gericht ≤ bescheid)
  | .enteigneter, bescheid, gericht => decide (bescheid ≤ gericht)
  | .beide, _, _ => true

/-- **Satz (Verbot der Verschlechterung):** In beide Richtungen. -/
theorem wrg_entschaedigung_verbot_verschlechterung :
    gerichtlicheHoeheZulaessig .beguenstigter 100 101 = false ∧ gerichtlicheHoeheZulaessig .beguenstigter 100 100 = true ∧
    gerichtlicheHoeheZulaessig .enteigneter 100 99 = false ∧ gerichtlicheHoeheZulaessig .enteigneter 100 100 = true ∧
    gerichtlicheHoeheZulaessig .beide 100 5 = true ∧ ruecknahme .nein .nein = .unwirksam ∧ ruecknahme .ja .nein = .bescheidLeistungVereinbart ∧
    ruecknahme .ja .ja = .andereVereinbarung ∧ ruecknahme .offen .nein = .offen := by decide

/-- **§ 117 Abs 5:** Der Begünstigte kann das Gericht nicht anrufen, wenn er geleistet hat, ohne sich spätestens gleichzeitig die Anrufung ausdrücklich
    vorzubehalten.
    @key p117/abs5 -/
def beguenstigterVerwirkt (geleistet vorbehaltSpaetestensGleichzeitig : Wertung) : Wertung := und geleistet (nicht vorbehaltSpaetestensGleichzeitig)

/-- Nach welcher Verfahrensordnung das Gericht vorgeht (§ 117 Abs 6). -/
inductive Gerichtsverfahren where
  | eisbEG
  | ausserStreit
  /-- Satz 2 und 3 nennen diese Leistung nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Art der Leistung, über die das Gericht entscheidet. -/
inductive Leistung117 where
  | entschaedigung
  | ersatz
  | beitrag
  /-- Kosten nach §§ 31 Abs 3 und 4 oder 138 Abs 3 und 4. -/
  | kostenNach31Oder138
  | sonstigeKosten
  deriving DecidableEq, Repr

/-- **§ 117 Abs 6 Satz 2 und 3:** Entschädigungen, Ersätze und Beiträge: sinngemäß EisbEG; Kosten nach §§ 31 Abs 3 und 4, 138 Abs 3 und 4:
    Außerstreitgesetz; andere Kosten: nicht geregelt.
    @key p117/abs6/satz2
    @key p117/abs6/satz3 -/
def gerichtsverfahren : Leistung117 → Gerichtsverfahren
  | .entschaedigung | .ersatz | .beitrag => .eisbEG
  | .kostenNach31Oder138 => .ausserStreit
  | .sonstigeKosten => .nichtGeregelt

/-- **§ 117 Abs 7:** Über die Auslegung eines Übereinkommens über Angelegenheiten des Abs 1 entscheidet das Gericht.
    @key p117/abs7 -/
def gerichtEntscheidetUebereinkommen (uebereinkommenNach111 regeltAbs1 : Wertung) : Wertung := und uebereinkommenNach111 regeltAbs1

/-- **Satz (Verwirkung und Verfahren):** -/
theorem wrg_117_verwirkung :
    beguenstigterVerwirkt .ja .nein = .ja ∧ beguenstigterVerwirkt .ja .ja = .nein ∧ beguenstigterVerwirkt .nein .nein = .nein ∧
    gerichtsverfahren .kostenNach31Oder138 = .ausserStreit ∧ gerichtsverfahren .entschaedigung = .eisbEG ∧ gerichtsverfahren .ersatz = .eisbEG ∧
    gerichtsverfahren .beitrag = .eisbEG ∧ gerichtsverfahren .sonstigeKosten = .nichtGeregelt ∧ gerichtEntscheidetUebereinkommen .ja .ja = .ja ∧
    gerichtEntscheidetUebereinkommen .ja .nein = .nein := by decide

/-- **Satz (Gerichtsfrist, COVID-19):** Endet die Frist vor dem 22. März 2020, gilt nur das gewöhnliche Ende; sonst ist zwischen dem gewöhnlichen Ende und dem
    spätesten Ende aus Hemmung oder Unterbrechung `offen`. Ab einer Zustellung am 30. April 2020 läuft die Frist gewöhnlich. -/
theorem wrg_gericht_frist_covid :
    gerichtRechtzeitig kalender2026 ⟨2020, 1, 20⟩ (tagNr 2020 3 20) = .ja ∧ gerichtRechtzeitig kalender2026 ⟨2020, 1, 20⟩ (tagNr 2020 3 23) = .nein ∧
    gerichtRechtzeitig kalender2026 ⟨2020, 1, 22⟩ (tagNr 2020 3 23) = .ja ∧ gerichtRechtzeitig kalender2026 ⟨2020, 1, 22⟩ (tagNr 2020 3 24) = .offen ∧
    gerichtRechtzeitig kalender2026 ⟨2020, 3, 5⟩ (tagNr 2020 5 5) = .ja ∧ gerichtRechtzeitig kalender2026 ⟨2020, 3, 5⟩ (tagNr 2020 5 6) = .offen ∧
    gerichtRechtzeitig kalender2026 ⟨2020, 3, 5⟩ (tagNr 2020 7 1) = .offen ∧ gerichtRechtzeitig kalender2026 ⟨2020, 3, 5⟩ (tagNr 2020 7 2) = .nein ∧
    gerichtRechtzeitig kalender2026 ⟨2020, 4, 29⟩ (tagNr 2020 6 29) = .ja ∧ gerichtRechtzeitig kalender2026 ⟨2020, 4, 29⟩ (tagNr 2020 6 30) = .offen ∧
    gerichtRechtzeitig kalender2026 ⟨2020, 4, 30⟩ (tagNr 2020 6 30) = .ja ∧ gerichtRechtzeitig kalender2026 ⟨2020, 4, 30⟩ (tagNr 2020 7 1) = .nein := by
  decide +kernel

/-- **Satz (Ränder der Gerichtsfrist und der Ministeriumsfristen):** Zustellungen vor 2006 sind `offen`, der Antrag am Zustelltag zählt; das Ministerium rechnet
    ab Kenntnis, wenn keine Zustellung erfolgt, und nicht vor 2014. -/
theorem wrg_fristen_raender :
    gerichtRechtzeitig kalender2026 ⟨2006, 1, 1⟩ (tagNr 2006 3 1) = .ja ∧ gerichtRechtzeitig kalender2026 ⟨2006, 1, 1⟩ (tagNr 2006 3 2) = .nein ∧
    gerichtRechtzeitig kalender2026 ⟨2005, 12, 31⟩ (tagNr 2006 3 1) = .offen ∧ gerichtRechtzeitig kalender2026 ⟨2026, 3, 5⟩ (tagNr 2026 3 5) = .ja ∧
    bmBeschwerdeEnde AustrianLawLean.AVG.Fristen.kalender2026 none (some (tagNr 2026 3 5)) = .am (tagNr 2026 4 2) ∧
    bmBeschwerdeEnde AustrianLawLean.AVG.Fristen.kalender2026 (some (tagNr 2013 12 31)) none = .offen ∧
    bmBeschwerdeEnde AustrianLawLean.AVG.Fristen.kalender2026 (some (tagNr 2020 2 20)) none = .am (tagNr 2020 3 19) ∧
    bmBeschwerdeEnde AustrianLawLean.AVG.Fristen.kalender2026 (some (tagNr 2020 2 24)) none = .offen ∧
    bmBeschwerdeEnde AustrianLawLean.AVG.Fristen.kalender2026 (some (tagNr 2020 4 30)) none = .offen ∧
    bmBeschwerdeEnde AustrianLawLean.AVG.Fristen.kalender2026 (some (tagNr 2020 5 1)) none = .am (tagNr 2020 5 29) ∧
    bmRevisionsEnde AustrianLawLean.AVG.Fristen.kalender2026 (some (tagNr 2013 12 31)) none = none := by decide +kernel

/-- **Satz (Wahrheitstafeln zu § 117):** Ohne vorgesehene Leistung oder bei abweichender Regel entscheidet die Behörde nicht nach Abs 1; ohne Vorbehalt keine
    Nachprüfung; außerhalb des Abs 1 sagt Abs 4 nichts. -/
theorem wrg_117_wahrheitstafeln :
    wasserrechtsbehoerdeEntscheidet .ja .ja = .nein ∧ wasserrechtsbehoerdeEntscheidet .nein .nein = .nein ∧
    nachpruefungVerlangbar .ja .nein = .nein ∧ nachpruefungVerlangbar .nein .ja = .nein ∧ beschwerdeAnVwgAusgeschlossen .nein = .offen := by decide

open AustrianLawLean.Grundlagen.Fristende (kalender2026) in
/-- **Satz (Ränder des Anzeigeverfahrens):** Fassungsbeginn 31. März 2011, Zeitraum der COVID-19-Sonderregeln, Mitteilung und Verzicht am ersten und letzten
    Tag der drei Monate. -/
theorem wrg_anzeige_raender :
    stand114 kalender2026 .ja ⟨2011, 3, 30⟩ none none (tagNr 2011 8 1) = .offen ∧
    stand114 kalender2026 .ja ⟨2011, 3, 31⟩ none none (tagNr 2011 8 1) = .bewilligtFiktiv ∧
    stand114 kalender2026 .ja ⟨2020, 4, 30⟩ none none (tagNr 2020 9 1) = .offen ∧
    stand114 kalender2026 .ja ⟨2020, 5, 1⟩ none none (tagNr 2020 9 1) = .bewilligtFiktiv ∧
    stand114 kalender2026 .ja ⟨2019, 12, 19⟩ none none (tagNr 2020 9 1) = .bewilligtFiktiv ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ (some (tagNr 2026 3 2)) none (tagNr 2026 6 3) = .bewilligungsverfahrenNoetig ∧
    stand114 kalender2026 .ja ⟨2026, 3, 7⟩ (some (tagNr 2026 6 7)) none (tagNr 2026 6 9) = .bewilligungsverfahrenNoetig ∧
    stand114 kalender2026 .ja ⟨2026, 3, 7⟩ (some (tagNr 2026 6 8)) none (tagNr 2026 6 9) = .offen ∧
    stand114 kalender2026 .ja ⟨2026, 3, 7⟩ (some (tagNr 2026 6 9)) none (tagNr 2026 6 10) = .bewilligtFiktiv ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ none (some (tagNr 2026 3 2)) (tagNr 2026 3 2) = .beginnErlaubt ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ none (some (tagNr 2026 6 2)) (tagNr 2026 6 2) = .beginnErlaubt ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ none (some (tagNr 2026 4 10)) (tagNr 2026 4 2) = .offen ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ none (some (tagNr 2026 6 5)) (tagNr 2026 6 2) = .offen ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ none (some (tagNr 2026 6 3)) (tagNr 2026 6 2) = .offen ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ (some (tagNr 2026 6 3)) none (tagNr 2026 6 1) = .offen ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ (some (tagNr 2026 6 1)) none (tagNr 2026 6 1) = .bewilligungsverfahrenNoetig ∧
    stand114 kalender2026 .ja ⟨2026, 3, 2⟩ none (some (tagNr 2026 6 3)) (tagNr 2026 6 4) = .bewilligtFiktiv ∧
    stand114 kalender2026 .ja ⟨2026, 3, 7⟩ none (some (tagNr 2026 6 8)) (tagNr 2026 6 8) = .wartet ∧
    stand114 kalender2026 .ja ⟨2019, 12, 30⟩ none none (tagNr 2020 9 1) = .offen := by decide +kernel

open AustrianLawLean.Grundlagen.Fristende (kalender2026) in
/-- **Satz (Ränder des Zustellverlangens und der Ministerfristen):** -/
theorem wrg_zustellverlangen_raender :
    zustellverlangenRechtzeitig kalender2026 ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = .ja ∧
    zustellverlangenRechtzeitig kalender2026 ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = .offen ∧
    zustellverlangenRechtzeitig kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen ∧
    zustellverlangenRechtzeitig kalender2026 ⟨2026, 3, 7⟩ ⟨2026, 6, 8⟩ = .offen ∧
    zustellverlangenRechtzeitig kalender2026 ⟨2026, 3, 7⟩ ⟨2026, 6, 9⟩ = .nein ∧
    bmBeschwerdeEnde AustrianLawLean.AVG.Fristen.kalender2026 (some (tagNr 2014 1 1)) none = .am (tagNr 2014 1 29) ∧
    bmRevisionsEnde AustrianLawLean.AVG.Fristen.kalender2026 (some (tagNr 2014 1 1)) none = some (tagNr 2014 2 12) := by decide +kernel

/-- **Satz (§§ 114 und 115, übrige Fälle):** -/
theorem wrg_115_uebrige :
    ueberpruefung114 .ja = .wieImBescheid ∧ ueberpruefung114 .offen = .offen ∧
    faelltUnter115 .wasserversorgung .nein = .ja ∧ faelltUnter115 .zweckaenderung .nein = .ja := by decide

end AustrianLawLean.WRG.AnzeigeEntschaedigung114
