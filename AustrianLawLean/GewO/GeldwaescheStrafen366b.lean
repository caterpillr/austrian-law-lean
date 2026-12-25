import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gewerbeordnung: Strafen zur Geldwäschevorsorge und zu Versicherungsanlageprodukten (§§ 366b, 366c, 370 Abs 1a und 1b GewO 1994)

Wer die Verdachtsmeldung unterlässt, zahlt bis zu 30 000 Euro, wer andere Pflichten zur Geldwäschevorsorge verletzt, bis zu 20 000 Euro. Bei schweren, wiederholten oder
systematischen Verstößen wird die Entscheidung bekanntgemacht und die Strafe reicht höher. Versicherungsvermittler treffen höhere Höchstbeträge. Das Modul rechnet, welcher
Höchstbetrag gilt, wann veröffentlicht wird und wann auch die juristische Person zahlt.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 366b (`NOR40272185`) und § 366c (`NOR40272186`), seit 1. November 2025 (BGBl I Nr. 66/2025);
§ 370 (`NOR40096377`), seit 27. Februar 2008. Vor diesen Tagen gibt das Modul keine Antwort.

Zitate:
* **§ 366b GewO 1994:**
  * § 366b Abs 1: „Eine Verwaltungsübertretung, die mit Geldstrafe bis zu 30 000 Euro zu bestrafen ist, begeht, wer es entgegen den Bestimmungen des § 365t unterlässt, die Geldwäschemeldestelle umgehend zu informieren oder die erforderlichen Auskünfte zu erteilen.“
  * § 366b Abs 2: „Eine Verwaltungsübertretung, die mit Geldstrafe bis zu 20 000 Euro zu bestrafen ist, begeht, wer die sonstigen Bestimmungen der §§ 365m1 bis 365z Abs. 7 betreffend Maßnahmen zur Verhinderung der Geldwäsche und Terrorismusfinanzierung sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung nicht befolgt.“
  * § 366b Abs 3 Satz 1: „Im Falle besonders schwerwiegender, wiederholter oder systematischer Verstöße oder einer Kombination davon gegen die Bestimmungen der §§ 365p, 365q, 365r, 365s, 365t, 365u, 365y und 365z Abs. 1 bis 7 betreffend Maßnahmen zur Verhinderung der Geldwäsche und Terrorismusfinanzierung sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung hat die Behörde folgende Maßnahmen zu treffen:“
  * § 366b Abs 3 Z 1: „die öffentliche Bekanntgabe der natürlichen oder juristischen Person und der Art des Verstoßes im Sinne des Abs. 5;“
  * § 366b Abs 3 Z 2: „eine Geldstrafe bis zur zweifachen Höhe der infolge des Verstoßes erzielten Gewinne, soweit sich diese beziffern lassen, oder bis zu einer Höhe von 1 Million Euro.“
  * § 366b Abs 4 Satz 1: „Im Falle von Versicherungsvermittlern (§ 365m1 Abs. 2 Z 4) beträgt abweichend von Abs. 3 Z 2:“
  * § 366b Abs 4 Z 1: „bei einer juristischen Person die Geldstrafe bis zu 5 Millionen Euro oder bis zu 10 vH des jährlichen Gesamtumsatzes gemäß dem letzten Jahresabschluss; wenn es sich bei dem Gewerbetreibenden um eine Muttergesellschaft oder die Tochtergesellschaft einer Muttergesellschaft handelt, die einen konsolidierten Abschluss nach Art. 22 der Richtlinie 2013/14/EU zur Änderung der Richtlinie 2003/41/EG über die Tätigkeiten und die Beaufsichtigung von Einrichtungen der betrieblichen Altersvorsorge, der Richtlinie 2009/65/EG zur Koordinierung der Rechts- und Verwaltungsvorschriften betreffend bestimmte Organismen für gemeinsame Anlagen in Wertpapieren (OGAW) und der Richtlinie 2011/61/EU über die Verwalter alternativer Investmentfonds im Hinblick auf übermäßigen Rückgriff auf Ratings, ABl. Nr. L 145 vom 21.05.2013 S. 1, zuletzt geändert durch die Richtlinie (EU) 2016/2341, ABl. Nr. L 354 vom 23.12.2016 S. 37 aufzustellen hat, so ist der relevante jährliche Gesamtumsatz gemäß dem letzten verfügbaren konsolidierten Jahresabschluss festzustellen;“
  * § 366b Abs 4 Z 2: „bei einer natürlichen Person die Geldstrafe bis zu 5 Millionen Euro.“
  * § 366b Abs 5 Satz 1: „Rechtskräftige Entscheidungen, mit denen eine verwaltungsrechtliche Sanktion oder Maßnahme wegen des Verstoßes gegen die Bestimmungen der §§ 365m1 bis 365z Abs. 7 betreffend Maßnahmen zur Verhinderung der Geldwäsche und Terrorismusfinanzierung sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung verhängt werden, sind von der Behörde unverzüglich, nachdem der betroffene Gewerbetreibende über diese Entscheidung unterrichtet wurde, auf ihrer Homepage zu veröffentlichen.“
  * § 366b Abs 5 Satz 2: „Dabei werden mindestens Art und Wesen des Verstoßes und die Identität der verantwortlichen Personen bekanntgemacht.“
  * § 366b Abs 5 Satz 3: „Dies gilt nicht im Fall von Entscheidungen, mit denen Maßnahmen mit Ermittlungscharakter verhängt werden.“
  * § 366b Abs 5 Satz 4: „Hält die Behörde nach einer fallbezogenen Prüfung der Verhältnismäßigkeit der Veröffentlichung der Identität oder personenbezogener Daten der verantwortlichen Person die Veröffentlichung dieser Daten für unverhältnismäßig oder gefährdet die Veröffentlichung dieser Daten die Stabilität von Finanzmärkten oder laufende Ermittlungen, so hat die Behörde wie folgt zu verfahren:“
  * § 366b Abs 5 Z 1: „sie macht die Entscheidung, mit der eine verwaltungsrechtliche Sanktion oder Maßnahme verhängt wird, erst dann bekannt, wenn die Gründe für ihre Nichtbekanntmachung weggefallen sind;“
  * § 366b Abs 5 Z 2: „sie macht die Entscheidung, mit der eine verwaltungsrechtliche Sanktion oder Maßnahme verhängt wird, auf anonymer Basis bekannt, wenn diese anonymisierte Bekanntmachung einen wirksamen Schutz der betreffenden personenbezogenen Daten gewährleistet; wird die Veröffentlichung einer verwaltungsrechtlichen Sanktion oder Maßnahme auf anonymer Basis beschlossen, so kann die Veröffentlichung der diesbezüglichen Daten um einen angemessenen Zeitraum verschoben werden, wenn davon ausgegangen wird, dass die Gründe für eine anonymisierte Veröffentlichung innerhalb dieses Zeitraums wegfallen werden oder“
  * § 366b Abs 5 Z 3: „sie sieht davon ab, die Entscheidung, mit der die verwaltungsrechtliche Sanktion oder Maßnahme verhängt wird, bekanntzumachen, wenn die Möglichkeiten nach Z 1 und 2 ihrer Ansicht nach nicht ausreichen, um zu gewährleisten, dass die Stabilität von Finanzmärkten nicht gefährdet wird, oder dass bei Maßnahmen, die als geringfügig angesehen werden, bei der Bekanntmachung der Entscheidungen die Verhältnismäßigkeit gewahrt ist.“
  * § 366b Abs 6 Satz 1: „Die Behörde hat sicherzustellen, dass jede Bekanntmachung vom Zeitpunkt ihrer Veröffentlichung an mindestens fünf Jahre lang auf ihrer Homepage zugänglich bleibt.“
  * § 366b Abs 6 Satz 2: „Enthält die Bekanntmachung jedoch personenbezogene Daten, so bleiben diese nur so lange auf der Homepage der Behörde einsehbar, wie dies nach den geltenden Datenschutzbestimmungen erforderlich ist.“
  * § 366b Abs 7 Satz 1: „Die Behörde hat bei der Festsetzung von Art und Ausmaß der verwaltungsrechtlichen Sanktionen oder Maßnahmen gemäß den vorstehenden Absätzen alle maßgeblichen Umstände zu berücksichtigen, darunter gegebenenfalls die Schwere und Dauer des Verstoßes, den Verschuldensgrad der verantwortlich gemachten natürlichen oder juristischen Person, die Finanzkraft der verantwortlich gemachten natürlichen oder juristischen Person, wie sie sich beispielsweise aus dem Gesamtumsatz der verantwortlich gemachten juristischen Person oder den Jahreseinkünften der verantwortlich gemachten natürlichen Person ablesen lässt, von der verantwortlich gemachten natürlichen oder juristischen Person durch den Verstoß erzielte Gewinne, sofern sich diese beziffern lassen, die Verluste, die Dritten durch den Verstoß entstanden sind, sofern sich diese beziffern lassen, die Bereitwilligkeit der verantwortlich gemachten natürlichen oder juristischen Person, mit der Behörde zusammenzuarbeiten sowie frühere Verstöße der verantwortlich gemachten natürlichen oder juristischen Person.“
  * § 366b Abs 7 Satz 2: „Dabei hat sie auch frühere Verurteilungen wegen § 165 StGB (Geldwäscherei), § 278a StGB (kriminelle Organisation), § 278b StGB (terroristischen Vereinigung), § 278c StGB (terroristischen Straftat) oder § 278d StGB (Terrorismusfinanzierung) oder Verurteilungen wegen vergleichbarer Straftaten in einem anderen Mitgliedstaat der EU oder einem Vertragsstaat des EWR oder in einem Drittland zu berücksichtigen.“
  * § 366b Abs 7 Satz 3: „Die Bestimmungen des Verwaltungsstrafgesetz 1991 – VStG, BGBl. Nr. 52/1991, in der jeweils geltenden Fassung, bleiben durch diesen Absatz unberührt.“
  * § 366b Abs 7a Satz 1: „Die Behörde hat vor der Festsetzung von Art und Ausmaß der verwaltungsrechtlichen Sanktionen oder Maßnahmen gemäß den vorstehenden Absätzen eine Strafregisterauskunft über die beschuldigte natürliche Person oder über die natürliche(n) Persone(n), die gemäß § 370 Abs. 1a oder Abs. 1b allein oder als Teil eines Organs der juristischen Person gehandelt haben, einzuholen.“
  * § 366b Abs 7a Satz 2: „Dies gilt auch, wenn Anhaltspunkte bestehen, die einen Eintrag in einem Strafregister eines anderen Mitgliedstaates der EU oder einem Vertragsstaat des EWR oder in einem Drittland nahelegen; in diesem Fall hat die Behörde die Landespolizeidirektion Wien um die Einholung von Strafregisterauskünften aus dem oder den betreffenden Staaten zu ersuchen.“
  * § 366b Abs 8: „Die Behörde hat die EBA über alle verwaltungsrechtlichen Sanktionen und Maßnahmen, die gemäß diesem Paragraph gegen Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) bei deren Tätigkeiten im Zusammenhang mit Lebensversicherungen und anderen Dienstleistungen mit Anlagezweck verhängt werden, sowie über alle diesbezüglichen Rechtsmittelverfahren und deren Ergebnisse zu informieren.“
* **§ 366c GewO 1994:**
  * § 366c Satz 1: „Eine Verwaltungsübertretung, die mit einer Geldstrafe gemäß Z 1 oder Z 2 zu bestrafen ist, begeht, wer beim Vertrieb von Versicherungsanlageprodukten die Bestimmungen der Art. 1 bis 9 und 12, 13 und 15 der Verordnung (EU) 2019/2088 soweit nicht eine Ausnahme nach Art. 17 dieser Verordnung besteht, der Art. 5, 6 und 7 der Verordnung (EU) 2020/852, der Delegierten Verordnungen (EU) 2021/1257, (EU) 2022/1288, (EU) 2021/2139, (EU) 2021/2178, (EU) 2023/2485, (EU) 2023/2486 und etwaiger sonstiger auf diesen Grundlagen in Verordnungsform erlassener delegierter Rechtsakte oder Durchführungsrechtsakte der Europäischen Kommission sowie der Standesregeln für Versicherungsvermittlung nicht einhält.“
  * § 366c Z 1 Satz 1: „Die Geldstrafe beträgt im Fall einer juristischen Person“
  * § 366c Z 1 lit a: „bis zum Zweifachen der infolge des Verstoßes erzielten Gewinne oder verhinderten Verluste, sofern sich diese beziffern lassen, oder“
  * § 366c Z 1 lit b: „bis zu 5 000 000 Euro oder 5 vH des jährlichen Gesamtumsatzes des Unternehmens entsprechend dem letzten Jahresabschluss; handelt es sich bei der juristischen Person um eine Muttergesellschaft oder eine Tochtergesellschaft der Muttergesellschaft, die einen konsolidierten Abschluss nach der Richtlinie 2013/14/EU zur Änderung der Richtlinie 2003/41/EG über die Tätigkeiten und die Beaufsichtigung von Einrichtungen der betrieblichen Altersvorsorge, der Richtlinie 2009/65/EG zur Koordinierung der Rechts- und Verwaltungsvorschriften betreffend bestimmte Organismen für gemeinsame Anlagen in Wertpapieren (OGAW) und der Richtlinie 2011/61/EU über die Verwalter alternativer Investmentfonds im Hinblick auf übermäßigen Rückgriff auf Ratings, ABl. Nr. L 145 vom 21.05.2013 S. 1, zuletzt geändert durch die Richtlinie (EU) 2016/2341, ABl. Nr. L 354 vom 23.12.2016 S. 37, aufzustellen hat, ist der relevante Gesamtumsatz der jährliche Gesamtumsatz, der im letzten verfügbaren konsolidierten Abschluss ausgewiesen ist, der vom Leitungsorgan der Muttergesellschaft an der Spitze gebilligt wurde.“
  * § 366c Z 2 Satz 1: „Die Geldstrafe beträgt im Fall einer natürlichen Person“
  * § 366c Z 2 lit a: „bis zum Zweifachen der infolge des Verstoßes erzielten Gewinne oder verhinderten Verluste, sofern sich diese beziffern lassen, oder“
  * § 366c Z 2 lit b: „bis zu 700 000 Euro.“
  * § 366c Schlussteil: „Umsätze, erzielte Gewinne, verhinderte Verluste sowie die sich daraus ergebenden Geldstrafen sind in Euro zu bemessen.“
* **§ 370 GewO 1994:**
  * § 370 Abs 1: „Wurde die Bestellung eines Geschäftsführers angezeigt oder genehmigt, so sind Geld- oder Verfallsstrafen gegen den Geschäftsführer zu verhängen.“
  * § 370 Abs 1a Satz 1: „Geldstrafen können auch gegen juristische Personen oder eingetragene Personengesellschaften verhängt werden, wenn es sich um Verpflichtungen handelt, die sich aus den §§ 365m bis 365z (Maßnahmen zur Verhinderung der Geldwäsche und der Terrorismusfinanzierung) ergeben, die zu ihren Gunsten von einer Person begangen wurden, die entweder allein oder als Teil eines Organs der juristischen Person oder eingetragenen Personengesellschaft gehandelt hat und eine Führungsposition innerhalb der juristischen Person oder der eingetragenen Personengesellschaft aufgrund“
  * § 370 Abs 1a Z 1: „der Befugnis zur Vertretung der juristischen Person oder der eingetragenen Personengesellschaft,“
  * § 370 Abs 1a Z 2: „der Befugnis, Entscheidungen im Namen der juristischen Person oder der eingetragenen Personengesellschaft zu treffen, oder“
  * § 370 Abs 1a Z 3: „einer Kontrollbefugnis innerhalb der juristischen Person oder der eingetragenen Personengesellschaft innehat.“
  * § 370 Abs 1b: „Juristische Personen oder eingetragene Personengesellschaften können bei Verpflichtungen, die sich aus den §§ 365m bis 365z ergeben, auch verantwortlich gemacht werden, wenn mangelnde Überwachung oder Kontrolle durch eine in Abs. 1a genannte Person die Begehung von Verstößen nach Abs. 1a zugunsten der juristischen Person oder der eingetragenen Personengesellschaft durch eine ihr unterstellte Person ermöglicht hat.“
  * § 370 Abs 2: „Verletzt der Geschäftsführer auf Grund einer besonderen Weisung des Gewerbeinhabers eine Verwaltungsvorschrift, so ist er dann nicht verantwortlich, wenn er glaubhaft zu machen vermag, dass ihm die Einhaltung dieser Verwaltungsvorschriften unzumutbar war.“
  * § 370 Abs 3: „Der Gewerbetreibende ist neben dem Geschäftsführer strafbar, wenn er die Verwaltungsübertretung wissentlich duldet oder wenn er bei der Auswahl des Geschäftsführers es an der erforderlichen Sorgfalt hat fehlen lassen.“
  * § 370 Abs 4: „Die Bestimmungen der Abs. 1 bis 3 gelten sinngemäß für den Fall der Anzeige oder der Genehmigung der Bestellung eines Filialgeschäftsführers gemäß § 47, dem nachweislich die entsprechende selbstverantwortliche Anordnungsbefugnis übertragen wurde, hinsichtlich der Betriebsstätte, für die er verantwortlich ist.“
  * § 370 Abs 5 Satz 1: „Sofern in Staatsverträgen nicht anderes bestimmt wird, sind Strafbescheide an den gewerberechtlichen Geschäftsführer, der über keinen Wohnsitz im Inland verfügt (§ 39 Abs. 2a) am Sitz des Gewerbebetriebes im Inland zuzustellen.“
  * § 370 Abs 5 Satz 2: „Ebenso ist in Fällen vorzugehen, in denen Strafbescheide mangels Vorhandenseins eines gewerberechtlichen Geschäftsführers unmittelbar an den Gewerbeinhaber beziehungsweise an dessen zur gesetzlichen Vertretung berufene Organe zuzustellen sind und diese über keinen Wohnsitz im Inland verfügen.“
  * § 370 Abs 5 Satz 3: „Den Strafbescheiden gleichgestellt sind Verfahrensanordnungen, denen kein Bescheidcharakter zukommt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Rechtssätze, abgefragt nach der Norm: § 370 50 Treffer (20 gelesen; sie betreffen Geschäftsführer, nicht die Geldwäsche-Absätze 1a und 1b). Zu §§ 366b, 366c nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 366b Abs 3 Z 2, Abs 4 und § 366c nennen mehrere Höchstbeträge mit ‚oder‘, ohne zu sagen, ob der höhere oder der niedrigere gilt. Das Modell gibt zwischen den Werten offen (`innerhalb`).
* § 366b Abs 7a schreibt ‚Persone(n)‘; gemeint ist ‚Person(en)‘. Eine Rechtsfrage ist das nicht.

## Befunde

* **§ 366b Abs 3 erfasst nicht jede Pflicht (`abs3_nicht_jede_norm`): §§ 365m1, 365n, 365n1, 365o, 365s1, 365v und 365w fehlen in seiner Aufzählung.**
* **Höhere Höchstbeträge gelten für Versicherungsvermittler (`vermittler_hoeher`).**
* **Nach § 370 Abs 1a und 1b trifft die Geldstrafe die juristische Person nur bei Pflichten zur Geldwäschevorsorge (`verband_nur_geldwaesche`).**

## Annahmen

* ‚Gewinne, soweit sie sich beziffern lassen‘: unbeziffert bleibt nur der feste Betrag.
* Ist der Jahresumsatz nicht bekannt, ist eine Strafe über 5 Millionen Euro offen.
* ‚Personen oder eingetragene Personengesellschaften‘ nach § 370 Abs 1a: Ob eine Handlung zugunsten erfolgt, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10007517/p366b/abs8: Pflicht der Behörde, die EBA zu unterrichten (Berichtswesen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 366b, 366c, 370 Abs 1a, 1b GewO (Höchstbeträge zur Geldwäschevorsorge, Bekanntmachung, juristische Personen) | `abs3_nicht_jede_norm`, `vermittler_hoeher`, `verband_nur_geldwaesche`

namespace AustrianLawLean.GewO.GeldwaescheStrafen366b

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung der §§ 366b und 366c. -/
def fassung366b : Datum := ⟨2025, 11, 1⟩
/-- Beginn der gelesenen Fassung des § 370. -/
def fassung370 : Datum := ⟨2008, 2, 27⟩

/-! ## § 366b Abs 1 bis 3: Grundrahmen und schwere Verstöße -/

/-- Die Paragrafen der Geldwäschevorsorge, auf die § 366b verweist. -/
inductive Pflichtnorm where
  | p365m1 | p365n | p365n1 | p365o | p365p | p365q | p365r | p365s | p365s1 | p365t | p365u | p365v | p365w | p365y
  /-- § 365z Abs 1 bis 7. -/
  | p365z1bis7
  deriving DecidableEq, Repr

/-- Der Verstoß gegen eine dieser Normen. -/
structure Verstoss where
  norm : Pflichtnorm
  /-- Die Meldestelle wurde nicht umgehend informiert oder die verlangte Auskunft nicht erteilt (§ 365t). -/
  meldungOderAuskunftUnterlassen : Bool
  schwerwiegend : Wertung
  wiederholt : Wertung
  systematisch : Wertung

/-- **§ 366b Abs 1 und 2:** Der Höchstbetrag in Euro: 30 000 für die unterlassene Meldung, sonst 20 000.
    * @key 10007517/p366b/abs1
    * @key 10007517/p366b/abs2 -/
def grundHoechstbetrag (tag : Datum) (v : Verstoss) : Option Nat :=
  seit fassung366b tag (if v.norm == .p365t && v.meldungOderAuskunftUnterlassen then 30000 else 20000)

/-- **§ 366b Abs 3 Satz 1:** Die aufgezählten Normen. -/
def inAbs3 : Pflichtnorm → Bool
  | .p365p | .p365q | .p365r | .p365s | .p365t | .p365u | .p365y | .p365z1bis7 => true
  | _ => false

/-- **§ 366b Abs 3 Satz 1:** Muss die Behörde die Maßnahmen des Abs 3 (Bekanntgabe und höhere Strafe) treffen? Bei schwerwiegenden, wiederholten oder systematischen Verstößen (oder einer Kombination) gegen die aufgezählten Normen.
    * @key 10007517/p366b/abs3/satz1 -/
def abs3Massnahmen (tag : Datum) (v : Verstoss) : Option Wertung :=
  seit fassung366b tag (Wertung.und (Wertung.ofBool (inAbs3 v.norm)) (Wertung.oder v.schwerwiegend (Wertung.oder v.wiederholt v.systematisch)))

/-- Ist eine Strafe innerhalb der Höchstbeträge, die der Text mit ‚oder‘ nebeneinander stellt? Bis zum kleinsten ja, über dem größten nein, dazwischen offen. -/
def innerhalb (strafe : Nat) (betraege : List Nat) : Wertung :=
  if betraege.all (fun b => decide (strafe ≤ b)) then .ja
  else if betraege.all (fun b => decide (b < strafe)) then .nein
  else .offen

/-- **§ 366b Abs 3 Z 2:** Bis zum Zweifachen des bezifferbaren Gewinns oder bis 1 Million Euro (`gewinn = none`, wenn unbezifferbar).
    * @key 10007517/p366b/abs3/z2 -/
def abs3Strafe (tag : Datum) (gewinn : Option Nat) (strafe : Nat) : Option Wertung :=
  seit fassung366b tag
    (match gewinn with
     | some g => innerhalb strafe [2 * g, 1000000]
     | none => innerhalb strafe [1000000])

/-- Wer als Versicherungsvermittler bestraft wird. -/
inductive Person where
  /-- Juristische Person mit dem Jahresumsatz, bei Mutter oder Tochter mit konsolidiertem Abschluss dem konsolidierten. -/
  | juristisch (jahresumsatz : Option Nat)
  | natuerlich
  deriving DecidableEq, Repr

/-- **§ 366b Abs 4:** Versicherungsvermittler: juristische Personen bis 5 Millionen Euro oder 10 vH des Umsatzes, natürliche bis 5 Millionen Euro.
    * @key 10007517/p366b/abs4/satz1
    * @key 10007517/p366b/abs4/z1
    * @key 10007517/p366b/abs4/z2 -/
def vermittlerStrafe (tag : Datum) (p : Person) (strafe : Nat) : Option Wertung :=
  seit fassung366b tag
    (match p with
     | .juristisch (some u) => innerhalb strafe [5000000, u / 10]
     | .juristisch none => if strafe ≤ 5000000 then .ja else .offen
     | .natuerlich => if strafe ≤ 5000000 then .ja else .nein)

/-! ## § 366b Abs 5 und 6: Bekanntmachung -/

/-- Die Entscheidung, über deren Bekanntmachung die Behörde befindet. -/
structure Entscheidung where
  rechtskraeftig : Bool
  /-- Wegen eines Verstoßes gegen die §§ 365m1 bis 365z Abs 7 oder wegen Nichtumsetzung oder Umgehung gezielter finanzieller Sanktionen. -/
  erfassterVerstoss : Bool
  /-- Maßnahme mit Ermittlungscharakter. -/
  ermittlungsmassnahme : Bool

/-- Wie die Entscheidung bekanntgemacht wird. -/
inductive Bekanntmachung where
  /-- Unverzüglich nach Unterrichtung, mit Art des Verstoßes und Identität. -/
  | mitIdentitaet
  /-- Z 1: Die Gründe für die Nichtbekanntmachung sind weggefallen; jetzt wird bekanntgemacht. -/
  | nachAufschub
  /-- Z 1 oder 2: aufschieben; anonym bekanntmachen kann die Behörde, wenn das die Daten wirksam schützt. -/
  | aufschiebenOderAnonym (anonymZulaessig : Wertung)
  /-- Nach dieser Stelle keine Bekanntmachung: nicht rechtskräftig, kein erfasster Verstoß oder Maßnahme mit Ermittlungscharakter. -/
  | keineNachDieserStelle
  | offen
  deriving DecidableEq, Repr

/-- **§ 366b Abs 5:** Welches Verfahren? Erfasst sind nur rechtskräftige Entscheidungen wegen der genannten Verstöße. Ist die Veröffentlichung der Identität unverhältnismäßig oder gefährdet sie
    die Finanzstabilität oder laufende Ermittlungen, wird nach Z 1 aufgeschoben oder nach Z 2 anonym bekanntgemacht (Z 3: `absehenZulaessig`).
    * @key 10007517/p366b/abs3/z1
    * @key 10007517/p366b/abs5/satz1
    * @key 10007517/p366b/abs5/satz2
    * @key 10007517/p366b/abs5/satz3
    * @key 10007517/p366b/abs5/satz4
    * @key 10007517/p366b/abs5/z1
    * @key 10007517/p366b/abs5/z2 -/
def bekanntmachung (tag : Datum) (e : Entscheidung) (identitaetUnverhaeltnismaessig gefaehrdetStabilitaetOderErmittlungen : Wertung) (gruendeWeggefallen : Bool)
    (anonymSchuetztWirksam : Wertung) : Option Bekanntmachung :=
  seit fassung366b tag
    (if !e.rechtskraeftig || !e.erfassterVerstoss || e.ermittlungsmassnahme then .keineNachDieserStelle
     else match Wertung.oder identitaetUnverhaeltnismaessig gefaehrdetStabilitaetOderErmittlungen with
       | .nein => .mitIdentitaet
       | .ja => if gruendeWeggefallen then .nachAufschub else .aufschiebenOderAnonym anonymSchuetztWirksam
       | .offen => .offen)

/-- **§ 366b Abs 5 Z 3:** Absehen, wenn Z 1 und 2 nicht reichen: für die Finanzstabilität oder bei geringfügigen Maßnahmen für die Verhältnismäßigkeit.
    * @key 10007517/p366b/abs5/z3 -/
def absehenZulaessig (tag : Datum) (z1z2ReichenNichtFuerStabilitaet : Wertung) (massnahmeGeringfuegig : Bool) (z1z2ReichenNichtFuerVerhaeltnismaessigkeit : Wertung) : Option Wertung :=
  seit fassung366b tag
    (Wertung.oder z1z2ReichenNichtFuerStabilitaet
      (Wertung.und (Wertung.ofBool massnahmeGeringfuegig) z1z2ReichenNichtFuerVerhaeltnismaessigkeit))

/-- **§ 366b Abs 6:** Muss die Bekanntmachung an diesem Tag noch zugänglich sein? Mindestens fünf Jahre ab der Veröffentlichung; personenbezogene Daten nur so lange, wie es der Datenschutz verlangt.
    * @key 10007517/p366b/abs6/satz1
    * @key 10007517/p366b/abs6/satz2 -/
def mussZugaenglichBleiben (tag veroeffentlicht : Datum) (personenbezogeneDaten datenschutzVerlangtEntfernen : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung366b veroeffentlicht
    (if personenbezogeneDaten && datenschutzVerlangtEntfernen then .gilt false
     else if Datum.le tag (Datum.plusJahre veroeffentlicht 5) then .gilt true
     else .nichtGeregelt)

/-! ## § 366b Abs 7 und 7a: Strafbemessung -/

/-- Umstände, die bei der Bemessung zu berücksichtigen sind. -/
inductive Umstand where
  | schwereUndDauer | verschulden | finanzkraft
  | gewinne (bezifferbar : Bool)
  | verlusteDritter (bezifferbar : Bool)
  | kooperation | fruehereVerstoesse
  /-- Frühere Verurteilung nach §§ 165, 278a bis 278d StGB oder vergleichbar in Mitgliedstaat, EWR oder Drittland. -/
  | fruehereVerurteilung
  | sonstiges (massgeblich : Wertung)
  deriving DecidableEq, Repr

/-- **§ 366b Abs 7:** Ist der Umstand zu berücksichtigen? Gewinne und Verluste nur, soweit bezifferbar; die VStG-Regeln bleiben unberührt.
    * @key 10007517/p366b/abs7/satz1
    * @key 10007517/p366b/abs7/satz2
    * @key 10007517/p366b/abs7/satz3 -/
def zuBeruecksichtigen (tag : Datum) (u : Umstand) : Option Wertung :=
  seit fassung366b tag
    (match u with
     | .gewinne b | .verlusteDritter b => Wertung.ofBool b
     | .sonstiges w => w
     | _ => .ja)

/-- Welche Strafregisterauskunft die Behörde vor der Bemessung einholt. -/
inductive Register where
  | keine
  | inland
  /-- Zusätzlich die Landespolizeidirektion Wien um ausländische Auskünfte ersuchen. -/
  | inlandUndAusland
  deriving DecidableEq, Repr

/-- **§ 366b Abs 7a:** Über die beschuldigte natürliche Person oder die nach § 370 Abs 1a oder 1b Handelnden.
    * @key 10007517/p366b/abs7a/satz1
    * @key 10007517/p366b/abs7a/satz2 -/
def strafregisterauskunft (tag : Datum) (natuerlicheBeschuldigtOderHandelnd anhaltspunkteAuslandsregister : Bool) : Option Register :=
  seit fassung366b tag
    (if !natuerlicheBeschuldigtOderHandelnd then .keine
     else if anhaltspunkteAuslandsregister then .inlandUndAusland else .inland)

/-! ## § 366c: Versicherungsanlageprodukte -/

/-- Welches Regelwerk verletzt wurde. -/
inductive Regelwerk where
  /-- Art. 1 bis 9, 12, 13, 15 der VO (EU) 2019/2088. -/
  | offenlegung2019_2088 (ausnahmeArt17 : Bool)
  | taxonomie2020_852
  | delegierteVerordnungen
  | standesregeln
  deriving DecidableEq, Repr

/-- **§ 366c Satz 1:** Beim Vertrieb von Versicherungsanlageprodukten.
    * @key 10007517/p366c/t1/satz1 -/
def uebertretung366c (tag : Datum) (vertriebVersicherungsanlageprodukte : Bool) (r : Regelwerk) : Option Bool :=
  seit fassung366b tag
    (vertriebVersicherungsanlageprodukte && (match r with | .offenlegung2019_2088 a => !a | _ => true))

/-- **§ 366c Z 1 und 2 mit Schlussteil (in Euro):** Juristische Personen bis zum Zweifachen der bezifferbaren Gewinne oder verhinderten Verluste, bis 5 Millionen oder 5 vH des Umsatzes;
    natürliche bis zum Zweifachen oder bis 700 000.
    * @key 10007517/p366c/z1/satz1
    * @key 10007517/p366c/z1/lita
    * @key 10007517/p366c/z1/litb
    * @key 10007517/p366c/z2/satz1
    * @key 10007517/p366c/z2/lita
    * @key 10007517/p366c/z2/litb
    * @key 10007517/p366c/s1 -/
def strafe366c (tag : Datum) (p : Person) (gewinnOderVerlust : Option Nat) (strafe : Nat) : Option Wertung :=
  seit fassung366b tag
    (match p, gewinnOderVerlust with
     | .juristisch (some u), some g => innerhalb strafe [2 * g, 5000000, u / 20]
     | .juristisch (some u), none => innerhalb strafe [5000000, u / 20]
     | .juristisch none, some g => if strafe ≤ 2 * g && strafe ≤ 5000000 then .ja else .offen
     | .juristisch none, none => if strafe ≤ 5000000 then .ja else .offen
     | .natuerlich, some g => innerhalb strafe [2 * g, 700000]
     | .natuerlich, none => if strafe ≤ 700000 then .ja else .nein)

/-! ## § 370 Abs 1a und 1b: juristische Personen -/

/-- Rechtsform des Unternehmens. -/
inductive Rechtsform where
  | juristischePerson | eingetragenePersonengesellschaft | andere
  deriving DecidableEq, Repr

/-- Die Führungsposition nach § 370 Abs 1a Z 1 bis 3. -/
inductive Position where
  | vertretungsbefugnis | entscheidungsbefugnis | kontrollbefugnis
  deriving DecidableEq, Repr

/-- Wie der Verstoß zustande kam. -/
structure Tat where
  rechtsform : Rechtsform
  /-- Die verletzte Pflicht ergibt sich aus den §§ 365m bis 365z. -/
  geldwaeschepflicht : Bool
  zugunstenDesVerbands : Bool
  /-- Die handelnde Führungsperson (allein oder als Teil eines Organs); `none`: eine unterstellte Person. -/
  fuehrungsposition : Option Position
  /-- Die Überwachung oder Kontrolle durch eine Führungsperson fehlte und ermöglichte das. -/
  mangelndeAufsichtErmoeglicht : Wertung

/-- **§ 370 Abs 1a und 1b:** Geldstrafen auch gegen die juristische Person oder eingetragene Personengesellschaft.
    * @key 10007517/p370/abs1a/satz1
    * @key 10007517/p370/abs1a/z1
    * @key 10007517/p370/abs1a/z2
    * @key 10007517/p370/abs1a/z3
    * @key 10007517/p370/abs1b -/
def verbandStrafbar (tag : Datum) (t : Tat) : Option Wertung :=
  seit fassung370 tag
    (if t.rechtsform == .andere || !t.geldwaeschepflicht || !t.zugunstenDesVerbands then .nein
     else match t.fuehrungsposition with
       | some _ => .ja
       | none => t.mangelndeAufsichtErmoeglicht)

/-! ## Sätze -/

/-- Muster: unterlassene Meldung, einmalig. -/
def musterMeldung : Verstoss := ⟨.p365t, true, .nein, .nein, .nein⟩

theorem grundrahmen :
    grundHoechstbetrag ⟨2026, 12, 25⟩ musterMeldung = some 30000 ∧
    grundHoechstbetrag ⟨2026, 12, 25⟩ ⟨.p365t, false, .nein, .nein, .nein⟩ = some 20000 ∧
    grundHoechstbetrag ⟨2026, 12, 25⟩ ⟨.p365y, true, .nein, .nein, .nein⟩ = some 20000 ∧
    grundHoechstbetrag ⟨2025, 10, 31⟩ musterMeldung = none := by decide

theorem abs3_nicht_jede_norm :
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365t, true, .ja, .nein, .nein⟩ = some .ja ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365y, false, .nein, .ja, .nein⟩ = some .ja ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365r, false, .nein, .nein, .ja⟩ = some .ja ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365z1bis7, false, .nein, .nein, .offen⟩ = some .offen ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ musterMeldung = some .nein ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365w, false, .ja, .ja, .ja⟩ = some .nein ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365s1, false, .ja, .ja, .ja⟩ = some .nein ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365m1, false, .ja, .ja, .ja⟩ = some .nein ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365n, false, .ja, .ja, .ja⟩ = some .nein ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365n1, false, .ja, .ja, .ja⟩ = some .nein ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365o, false, .ja, .ja, .ja⟩ = some .nein ∧
    abs3Massnahmen ⟨2026, 12, 25⟩ ⟨.p365v, false, .ja, .ja, .ja⟩ = some .nein := by decide

theorem strafe_bei_schweren_verstoessen :
    abs3Strafe ⟨2026, 12, 25⟩ (some 400000) 800000 = some .ja ∧
    abs3Strafe ⟨2026, 12, 25⟩ (some 400000) 800001 = some .offen ∧
    abs3Strafe ⟨2026, 12, 25⟩ (some 400000) 1000001 = some .nein ∧
    abs3Strafe ⟨2026, 12, 25⟩ (some 700000) 1400000 = some .offen ∧
    abs3Strafe ⟨2026, 12, 25⟩ (some 700000) 1400001 = some .nein ∧
    abs3Strafe ⟨2026, 12, 25⟩ none 1000000 = some .ja ∧
    abs3Strafe ⟨2026, 12, 25⟩ none 1000001 = some .nein := by decide

theorem vermittler_hoeher :
    vermittlerStrafe ⟨2026, 12, 25⟩ .natuerlich 5000000 = some .ja ∧
    vermittlerStrafe ⟨2026, 12, 25⟩ .natuerlich 5000001 = some .nein ∧
    vermittlerStrafe ⟨2026, 12, 25⟩ (.juristisch (some 100000000)) 10000000 = some .offen ∧
    vermittlerStrafe ⟨2026, 12, 25⟩ (.juristisch (some 100000000)) 10000001 = some .nein ∧
    vermittlerStrafe ⟨2026, 12, 25⟩ (.juristisch (some 100000000)) 5000000 = some .ja ∧
    vermittlerStrafe ⟨2026, 12, 25⟩ (.juristisch none) 5000001 = some .offen := by decide

/-- Muster: rechtskräftige Entscheidung wegen eines erfassten Verstoßes. -/
def musterEntscheidung : Entscheidung := ⟨true, true, false⟩

theorem bekanntmachung_wege :
    bekanntmachung ⟨2026, 12, 25⟩ musterEntscheidung .nein .nein false .nein = some .mitIdentitaet ∧
    bekanntmachung ⟨2026, 12, 25⟩ musterEntscheidung .ja .nein false .ja = some (.aufschiebenOderAnonym .ja) ∧
    bekanntmachung ⟨2026, 12, 25⟩ musterEntscheidung .nein .ja false .nein = some (.aufschiebenOderAnonym .nein) ∧
    bekanntmachung ⟨2026, 12, 25⟩ musterEntscheidung .ja .nein true .ja = some .nachAufschub ∧
    bekanntmachung ⟨2026, 12, 25⟩ musterEntscheidung .offen .nein false .ja = some .offen ∧
    bekanntmachung ⟨2026, 12, 25⟩ ⟨false, true, false⟩ .nein .nein false .nein = some .keineNachDieserStelle ∧
    bekanntmachung ⟨2026, 12, 25⟩ ⟨true, false, false⟩ .nein .nein false .nein = some .keineNachDieserStelle ∧
    bekanntmachung ⟨2026, 12, 25⟩ ⟨true, true, true⟩ .ja .ja false .ja = some .keineNachDieserStelle ∧
    absehenZulaessig ⟨2026, 12, 25⟩ .ja false .nein = some .ja ∧
    absehenZulaessig ⟨2026, 12, 25⟩ .nein true .ja = some .ja ∧
    absehenZulaessig ⟨2026, 12, 25⟩ .nein false .ja = some .nein := by decide

theorem fuenf_jahre_zugaenglich :
    mussZugaenglichBleiben ⟨2031, 3, 1⟩ ⟨2026, 3, 1⟩ false false = some (.gilt true) ∧
    mussZugaenglichBleiben ⟨2031, 3, 2⟩ ⟨2026, 3, 1⟩ false false = some .nichtGeregelt ∧
    mussZugaenglichBleiben ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ true true = some (.gilt false) ∧
    mussZugaenglichBleiben ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ true false = some (.gilt true) ∧
    mussZugaenglichBleiben ⟨2027, 3, 1⟩ ⟨2025, 10, 31⟩ false false = none := by decide +kernel

theorem bemessung :
    zuBeruecksichtigen ⟨2026, 12, 25⟩ (.gewinne false) = some .nein ∧
    zuBeruecksichtigen ⟨2026, 12, 25⟩ (.gewinne true) = some .ja ∧
    zuBeruecksichtigen ⟨2026, 12, 25⟩ (.verlusteDritter false) = some .nein ∧
    zuBeruecksichtigen ⟨2026, 12, 25⟩ .fruehereVerurteilung = some .ja ∧
    zuBeruecksichtigen ⟨2026, 12, 25⟩ (.sonstiges .offen) = some .offen ∧
    strafregisterauskunft ⟨2026, 12, 25⟩ true false = some .inland ∧
    strafregisterauskunft ⟨2026, 12, 25⟩ true true = some .inlandUndAusland ∧
    strafregisterauskunft ⟨2026, 12, 25⟩ false true = some .keine := by decide

theorem anlageprodukte :
    uebertretung366c ⟨2026, 12, 25⟩ true (.offenlegung2019_2088 false) = some true ∧
    uebertretung366c ⟨2026, 12, 25⟩ true (.offenlegung2019_2088 true) = some false ∧
    uebertretung366c ⟨2026, 12, 25⟩ true .standesregeln = some true ∧
    uebertretung366c ⟨2026, 12, 25⟩ false .taxonomie2020_852 = some false ∧
    strafe366c ⟨2026, 12, 25⟩ .natuerlich none 700000 = some .ja ∧
    strafe366c ⟨2026, 12, 25⟩ .natuerlich none 700001 = some .nein ∧
    strafe366c ⟨2026, 12, 25⟩ .natuerlich (some 100000) 250000 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) none 10000000 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) none 10000001 = some .nein ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) (some 1000000) 2000000 = some .ja ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch none) (some 1000000) 2000001 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch none) none 5000000 = some .ja := by decide

theorem verband_nur_geldwaesche :
    verbandStrafbar ⟨2026, 12, 25⟩ ⟨.juristischePerson, true, true, some .kontrollbefugnis, .nein⟩ = some .ja ∧
    verbandStrafbar ⟨2026, 12, 25⟩ ⟨.eingetragenePersonengesellschaft, true, true, some .vertretungsbefugnis, .nein⟩ = some .ja ∧
    verbandStrafbar ⟨2026, 12, 25⟩ ⟨.juristischePerson, true, true, none, .ja⟩ = some .ja ∧
    verbandStrafbar ⟨2026, 12, 25⟩ ⟨.juristischePerson, true, true, none, .offen⟩ = some .offen ∧
    verbandStrafbar ⟨2026, 12, 25⟩ ⟨.juristischePerson, false, true, some .entscheidungsbefugnis, .ja⟩ = some .nein ∧
    verbandStrafbar ⟨2026, 12, 25⟩ ⟨.juristischePerson, true, false, some .entscheidungsbefugnis, .ja⟩ = some .nein ∧
    verbandStrafbar ⟨2026, 12, 25⟩ ⟨.andere, true, true, some .entscheidungsbefugnis, .ja⟩ = some .nein := by decide

/-- Die Grenzbeträge von § 366b Abs 3 und 4 und § 366c, je einen Euro darüber und darunter. -/
theorem grenzbetraege :
    abs3Strafe ⟨2026, 12, 25⟩ (some 100000) 1000000 = some .offen ∧
    abs3Strafe ⟨2026, 12, 25⟩ (some 100000) 1000001 = some .nein ∧
    vermittlerStrafe ⟨2026, 12, 25⟩ (.juristisch (some 100000000)) 5000001 = some .offen ∧
    vermittlerStrafe ⟨2026, 12, 25⟩ (.juristisch none) 5000000 = some .ja ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) (some 1000000) 2000000 = some .ja ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) (some 1000000) 2000001 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) (some 1000000) 10000000 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) (some 1000000) 10000001 = some .nein ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) (some 4000000) 5000000 = some .ja ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) (some 4000000) 5000001 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 20000000)) (some 1000000) 5000000 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 20000000)) (some 1000000) 5000001 = some .nein ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) none 5000000 = some .ja ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 200000000)) none 5000001 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 20000000)) none 5000000 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch (some 20000000)) none 5000001 = some .nein ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch none) (some 1000000) 2000000 = some .ja ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch none) (some 1000000) 2000001 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch none) (some 4000000) 5000000 = some .ja ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch none) (some 4000000) 5000001 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch none) none 5000000 = some .ja ∧
    strafe366c ⟨2026, 12, 25⟩ (.juristisch none) none 5000001 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ .natuerlich (some 100000) 200000 = some .ja ∧
    strafe366c ⟨2026, 12, 25⟩ .natuerlich (some 100000) 200001 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ .natuerlich (some 100000) 700000 = some .offen ∧
    strafe366c ⟨2026, 12, 25⟩ .natuerlich (some 100000) 700001 = some .nein := by decide

/-- Jede Antwort beginnt mit der gelesenen Fassung: am Vortag keine, am Stichtag eine. -/
theorem fassungsgrenzen_366b :
    (grundHoechstbetrag ⟨2025, 10, 31⟩ musterMeldung).isNone = true ∧
    (grundHoechstbetrag ⟨2025, 11, 1⟩ musterMeldung).isSome = true ∧
    (abs3Massnahmen ⟨2025, 10, 31⟩ musterMeldung).isNone = true ∧
    (abs3Massnahmen ⟨2025, 11, 1⟩ musterMeldung).isSome = true ∧
    (abs3Strafe ⟨2025, 10, 31⟩ none 1).isNone = true ∧
    (abs3Strafe ⟨2025, 11, 1⟩ none 1).isSome = true ∧
    (vermittlerStrafe ⟨2025, 10, 31⟩ .natuerlich 1).isNone = true ∧
    (vermittlerStrafe ⟨2025, 11, 1⟩ .natuerlich 1).isSome = true ∧
    (bekanntmachung ⟨2025, 10, 31⟩ musterEntscheidung .nein .nein false .nein).isNone = true ∧
    (bekanntmachung ⟨2025, 11, 1⟩ musterEntscheidung .nein .nein false .nein).isSome = true ∧
    (absehenZulaessig ⟨2025, 10, 31⟩ .ja true .ja).isNone = true ∧
    (absehenZulaessig ⟨2025, 11, 1⟩ .ja true .ja).isSome = true ∧
    (mussZugaenglichBleiben ⟨2025, 10, 31⟩ ⟨2025, 10, 31⟩ false false).isNone = true ∧
    (mussZugaenglichBleiben ⟨2025, 11, 1⟩ ⟨2025, 11, 1⟩ false false).isSome = true ∧
    (zuBeruecksichtigen ⟨2025, 10, 31⟩ .kooperation).isNone = true ∧
    (zuBeruecksichtigen ⟨2025, 11, 1⟩ .kooperation).isSome = true ∧
    (strafregisterauskunft ⟨2025, 10, 31⟩ true true).isNone = true ∧
    (strafregisterauskunft ⟨2025, 11, 1⟩ true true).isSome = true ∧
    (uebertretung366c ⟨2025, 10, 31⟩ true .standesregeln).isNone = true ∧
    (uebertretung366c ⟨2025, 11, 1⟩ true .standesregeln).isSome = true ∧
    (strafe366c ⟨2025, 10, 31⟩ .natuerlich none 1).isNone = true ∧
    (strafe366c ⟨2025, 11, 1⟩ .natuerlich none 1).isSome = true ∧
    (verbandStrafbar ⟨2008, 2, 26⟩ ⟨.andere, true, true, none, .ja⟩).isNone = true ∧
    (verbandStrafbar ⟨2008, 2, 27⟩ ⟨.andere, true, true, none, .ja⟩).isSome = true := by decide +kernel

end AustrianLawLean.GewO.GeldwaescheStrafen366b
