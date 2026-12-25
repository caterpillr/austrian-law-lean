import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gewerbeordnung: Verwaltungszusammenarbeit und Berufsgeheimnis (§§ 373i bis 373i2 GewO 1994)

Die Behörden helfen einander über die Grenzen. Zur Geldwäschebekämpfung darf die Amtshilfe nicht aus bestimmten Gründen abgelehnt werden. Wer Versicherungsvermittler beaufsichtigt,
unterliegt dem Berufsgeheimnis; vertrauliche Angaben gehen nur zusammengefasst hinaus, ausgenommen an aufgezählte Stellen und für aufgezählte Zwecke.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 373i (`NOR40177511`), seit 18. Jänner 2016; § 373i1 (`NOR40272188`),
seit 1. November 2025 (BGBl I Nr. 66/2025); § 373i2 (`NOR40224745`), seit 22. Juli 2020. Vor diesen Tagen gibt das Modul keine Antwort.

Zitate:
* **§ 373i GewO 1994:**
  * § 373i Abs 1 Satz 1: „Die Behörden haben mit den zuständigen Behörden der anderen Mitgliedstaaten der EU oder eines Vertragsstaates des EWR und der Schweizerischen Eidgenossenschaft zur Anwendung von Art. 8 und Art. 56 der Richtlinie 2005/36/EG eng zusammenzuarbeiten und diesen Behörden Amtshilfe zu leisten.“
  * § 373i Abs 1 Satz 2: „Zu diesem Zweck nutzen die zuständigen Behörden das Internal Market Information System (IMI) im Sinne der Verordnung (EU) Nr. 1024/2012 über die Verwaltungszusammenarbeit mit Hilfe des Binnenmarkt-Informationssystems und zur Aufhebung der Entscheidung 2008/49/EG der Kommission ( … IMI-Verordnung … ), ABl. Nr. L 316 vom 14.11.2012 S. 1, zuletzt geändert durch die Richtlinie 2014/67/EU, ABl. Nr. L 159 vom 28.05.2014 S. 11.“
  * § 373i Abs 1 Satz 3: „Die Vertraulichkeit der ausgetauschten Informationen ist sicherzustellen.“
  * § 373i Abs 2 Satz 1: „Die Verpflichtungen nach Abs. 1 können insbesondere den Austausch folgender Informationen betreffend diesem Bundesgesetz unterliegende Personen umfassen:“
  * § 373i Abs 2 Z 1: „Informationen über Berufsqualifikationen, Berufsbezeichnungen, die Reglementierung von Berufen und beruflichen Tätigkeiten, die Berechtigung zur Ausübung von beruflichen Tätigkeiten.“
  * § 373i Abs 2 Z 2: „Informationen über disziplinarische oder strafrechtliche Sanktionen oder sonstige schwerwiegende genau bestimmte Sachverhalte, die sich auf die ausgeübten Tätigkeiten auswirken könnten.“
  * § 373i Abs 2 Z 3 Satz 1: „Betreffend die Erbringung einer Dienstleistung“
  * § 373i Abs 2 Z 3 lit a: „alle Informationen über die Rechtmäßigkeit der Niederlassung und die gute Führung des Dienstleisters,“
  * § 373i Abs 2 Z 3 lit b: „alle Informationen, die im Falle von Beschwerden eines Dienstleistungsempfängers gegen einen Dienstleister für ein ordnungsgemäßes Beschwerdeverfahren erforderlich sind, wobei der Dienstleistungsempfänger über das Beschwerdeergebnis zu unterrichten ist, und“
  * § 373i Abs 2 Z 3 lit c: „Informationen darüber, dass keine berufsbezogenen disziplinarischen oder strafrechtlichen Sanktionen vorliegen.“
* **§ 373i1 GewO 1994:**
  * § 373i1 Abs 1: „Die Behörde hat mit den zuständigen Behörden des Mitgliedstaats, in dem der Gewerbetreibende seinen Hauptsitz hat, zusammenzuarbeiten, um eine wirksame Aufsicht in Bezug auf die Anforderungen der Geldwäsche-RL zu gewährleisten.“
  * § 373i1 Abs 2: „Der Bundesminister für Digitalisierung und Wirtschaftsstandort hat der EBA alle Informationen zur Verfügung zu stellen, die zur Durchführung ihrer Aufgaben aufgrund der Geldwäsche-RL erforderlich sind.“
  * § 373i1 Abs 3 Satz 1: „Der Informationsaustausch oder die Amtshilfe zwischen den zuständigen Behörden für die Zwecke der Bekämpfung von Geldwäsche und Terrorismusfinanzierung unterliegt weder einem Verbot noch unangemessenen oder übermäßig restriktiven Bedingungen.“
  * § 373i1 Abs 3 Satz 2: „Insbesondere darf die Behörde etwaige Amtshilfeersuchen nicht aus folgenden Gründen ablehnen:“
  * § 373i1 Abs 3 Z 1: „das Ersuchen berührt nach ihrem Dafürhalten auch steuerliche Belange;“
  * § 373i1 Abs 3 Z 2: „nationale Regelungen, die die Gewerbetreibenden zur Geheimhaltung oder Vertraulichkeit verpflichten, außer in den Fällen, in denen die einschlägigen Informationen, auf die sich das Ersuchen bezieht, durch ein Zeugnisverweigerungsrecht geschützt werden oder in denen ein Berufsgeheimnis gilt;“
  * § 373i1 Abs 3 Z 3: „in dem ersuchenden Mitgliedstaat ist eine Ermittlung, eine Untersuchung oder ein Verfahren anhängig, es sei denn, die Ermittlung, die Untersuchung oder das Verfahren würde durch die Amtshilfe beeinträchtigt;“
  * § 373i1 Abs 3 Z 4: „Art und Stellung der ersuchenden zuständigen Behörde unterscheiden sich von Art und Stellung der Behörde.“
* **§ 373i2 GewO 1994:**
  * § 373i2 Abs 1 Satz 1: „Alle Personen, die für die Behörde bei der Beaufsichtigung der Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) nach diesem Abschnitt tätig sind oder waren, und von der Behörde beauftragte Wirtschaftsprüfer und Sachverständige unterliegen dem Berufsgeheimnis.“
  * § 373i2 Abs 1 Satz 2: „Mit Ausnahme der vom Strafrecht erfassten Fälle dürfen vertrauliche Informationen, die die im ersten Satz genannten Personen in Ausübung ihrer Pflichten nach diesem Abschnitt erhalten, nur in zusammengefasster oder aggregierter Form weitergegeben werden, sodass einzelne Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) nicht identifiziert werden können.“
  * § 373i2 Abs 2 Satz 1: „Abs. 1 steht einem Informationsaustausch und einer wechselseitigen Zusammenarbeit der Behörde mit anderen Behörden in Mitgliedstaaten und Drittländern, die der Behörde entsprechende Aufgaben wahrnehmen, soweit dies für die Erfüllung der Aufgaben zur Verhinderung der Geldwäscherei und Terrorismusfinanzierung oder für andere gesetzliche Aufgaben im Rahmen der Aufsicht über den Finanzmarkt dienlich ist, nicht entgegen.“
  * § 373i2 Abs 2 Satz 2: „Dies gilt ebenso gegenüber der Europäischen Zentralbank, wenn diese im Einklang mit der Verordnung (EU) Nr. 1024/2013 zur Übertragung besonderer Aufgaben im Zusammenhang mit der Aufsicht über Kreditinstitute auf die Europäische Zentralbank, ABl. Nr. L 287 vom 29.10.2013 S. 63, tätig wird.“
  * § 373i2 Abs 3: „Der Bundesminister für Digitalisierung und Wirtschaftsstandort kann mit den anderen zuständigen Behörden, die Kredit- und Finanzinstitute gemäß der Geldwäsche-RL im Einklang mit dieser Richtlinie überwachen, und mit Unterstützung der Europäischen Aufsichtsbehörden, mit der Europäischen Zentralbank, wenn diese gemäß Art. 27 Abs. 2 der Verordnung (EU) Nr. 1024/2013 zur Übertragung besonderer Aufgaben im Zusammenhang mit der Aufsicht über Kreditinstitute auf die Europäische Zentralbank, ABl. Nr. L 287 vom 29.10.2013 S. 63 und Art. 56 Unterabsatz 1 lit. g der Richtlinie 2013/36/EU über den Zugang zur Tätigkeit von Kreditinstituten und die Beaufsichtigung von Kreditinstituten und Wertpapierfirmen, zur Änderung der Richtlinie 2002/87/EG und zur Aufhebung der Richtlinien 2006/48/EG und 2006/49/EG, ABl. Nr. L 176 vom 27.6.2013 S. 338, in der Fassung ihrer Berichtigung, ABl. Nr. L 208 vom 2.8.2013 S. 73 handelt, eine Vereinbarung über die praktischen Modalitäten für den Informationsaustausch abschließen.“
  * § 373i2 Abs 4 Satz 1: „Die Behörde darf vertrauliche Informationen, die sie im Rahmen des Informationsaustausches mit anderen Behörden erhält, nur für die folgenden Zwecke verwenden:“
  * § 373i2 Abs 4 Z 1: „in Ausübung ihrer Pflichten nach den §§ 365m bis 365z oder anderen nationalen oder europäischen Rechtsakten im Bereich der Bekämpfung der Geldwäsche und der Terrorismusfinanzierung und der Beaufsichtigung von Versicherungsvermittlern (§ 365m1 Abs. 2 Z 4), einschließlich der Verhängung von Verwaltungsstrafen,“
  * § 373i2 Abs 4 Z 2: „im Rahmen eines Verfahrens über ein Rechtsmittel gegen eine Entscheidung der Behörde, einschließlich damit zusammenhängender Gerichtsverfahren,“
  * § 373i2 Abs 4 Z 3: „im Rahmen eines Gerichtsverfahrens, das aufgrund besonderer Bestimmungen des Unionsrechts im Bereich der Geldwäsche – RL oder im Bereich der Finanzdienstleistungsaufsicht beziehungsweise Beaufsichtigung von Kredit- und Finanzinstituten eingeleitet wird.“
  * § 373i2 Abs 5 Satz 1: „Die Behörde hat bei Beaufsichtigung der Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) mit anderen zur Beaufsichtigung von Kredit- und Finanzinstituten zuständigen Behörden in anderen Mitgliedstaaten im größtmöglichen Umfang zusammenzuarbeiten.“
  * § 373i2 Abs 5 Satz 2: „Eine solche Zusammenarbeit umfasst auch die Zulässigkeit, innerhalb der Befugnisse der zuständigen Behörde, um deren Unterstützung ersucht wurde, im Namen der ersuchenden zuständigen Behörde Untersuchungen durchzuführen, und den anschließenden Austausch der im Rahmen solcher Untersuchungen gewonnen Informationen.“
  * § 373i2 Abs 6 Satz 1: „Unter Berücksichtigung der Anwendung der Bestimmungen der §§ 365m bis 365z und unter Berücksichtigung von beruflichen Verschwiegenheitsverpflichtungen kann die Behörde für die Zwecke der Verhinderung von Geldwäscherei und der Terrorismusfinanzierung Informationen betreffend Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) mit folgenden Behörden austauschen:“
  * § 373i2 Abs 6 Z 1: „die FMA;“
  * § 373i2 Abs 6 Z 2: „die zuständigen Landesbehörden im Rahmen der Aufsicht über Landesbewilligte für Glücksspielautomaten und Wettunternehmer nach Maßgabe landesrechtlicher Vorschriften;“
  * § 373i2 Abs 6 Z 3: „die Rechtsanwaltskammer im Rahmen der Aufsicht über Rechtsanwälte;“
  * § 373i2 Abs 6 Z 4: „die Notariatskammer im Rahmen der Aufsicht über Notare;“
  * § 373i2 Abs 6 Z 5: „die Kammer der Wirtschaftstreuhänder im Rahmen der Aufsicht über Wirtschaftsprüfer und Steuerberater;“
  * § 373i2 Abs 6 Z 6: „der Präsident der Wirtschaftskammer Österreich im Rahmen der Aufsicht über Bilanzbuchhalter, Buchhalter und Personalverrechner gemäß § 1 Bundesgesetz über die Bilanzbuchhaltungsberufe (Bilanzbuchhaltungsgesetz 2014 – BiBuG 2014), BGBl. I Nr. 191/2013, in der jeweils geltenden Fassung.“
  * § 373i2 Abs 6 Schlussteil: „Ebenso ist ein Austausch von Informationen mit Behörden in anderen Mitgliedstaaten oder Drittländern, die mit den in Z 1 bis 6 genannten Behörden vergleichbare Aufgaben wahrnehmen, zulässig, wenn gewährleistet ist, dass diese zumindest den Anforderungen an eine berufliche Geheimhaltungspflicht unterliegen, die jener gemäß Abs. 1 zumindest gleichwertig ist.“
  * § 373i2 Abs 7 Satz 1: „Ungeachtet des Abs. 1 und des Abs. 3 kann die Behörde Informationen mit Strafverfolgungsbehörden, den Staatsanwaltschaften und den Gerichten für strafrechtliche Zwecke und für die Zwecke der Verhinderung von Geldwäscherei und der Terrorismusfinanzierung austauschen.“
  * § 373i2 Abs 7 Satz 2: „Gemäß diesem Absatz ausgetauschte vertrauliche Informationen dürfen aber nur der Erfüllung der gesetzlichen Aufgaben der betreffenden Behörden dienen.“
  * § 373i2 Abs 7 Satz 3: „Personen, die Zugang zu diesen Informationen haben, müssen den Anforderungen an eine berufliche Geheimhaltungspflicht unterliegen, die den in Abs. 1 genannten Anforderungen mindestens gleichwertig sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 373i2 Abs 1 Satz 2 erlaubt die Weitergabe nur zusammengefasst, Abs 2, 6 und 7 lassen den Austausch in Einzelfällen zu. Das Modell liest sie als Ausnahmen.
* Der Minister heißt in §§ 373i1 und 373i2 anders (Digitalisierung und Wirtschaftsstandort) als in anderen Stellen; gemeint ist der Wirtschaftsminister.

## Befunde

* **Ein steuerlicher Bezug ist kein Grund, Amtshilfe abzulehnen (`steuerbezug_kein_grund`).**
* **Ohne Strafrecht und außerhalb des erlaubten Austauschs darf kein einzelner Vermittler erkennbar sein (`nur_zusammengefasst`).**

## Annahmen

* ‚Gewährleistet gleichwertige Geheimhaltung‘ ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10007517/p373i/abs1/satz1: Pflicht zur Zusammenarbeit (Behördenkooperation).
* @nicht-modelliert 10007517/p373i/abs1/satz2: Nutzung des IMI (Behördenkooperation).
* @nicht-modelliert 10007517/p373i/abs1/satz3: Vertraulichkeit ohne eigene Regel.
* @nicht-modelliert 10007517/p373i/abs2/satz1: Gegenstände des Austauschs, als Beispiele (‚insbesondere‘).
* @nicht-modelliert 10007517/p373i/abs2/z1: Beispiel des Austauschs.
* @nicht-modelliert 10007517/p373i/abs2/z2: Beispiel des Austauschs.
* @nicht-modelliert 10007517/p373i/abs2/z3/satz1: Beispiel des Austauschs.
* @nicht-modelliert 10007517/p373i/abs2/z3/lita: Beispiel des Austauschs.
* @nicht-modelliert 10007517/p373i/abs2/z3/litb: Beispiel des Austauschs.
* @nicht-modelliert 10007517/p373i/abs2/z3/litc: Beispiel des Austauschs.
* @nicht-modelliert 10007517/p373i1/abs1: Pflicht zur Zusammenarbeit mit der Behörde des Hauptsitzes.
* @nicht-modelliert 10007517/p373i1/abs2: Unterrichtung der EBA (Berichtswesen).
* @nicht-modelliert 10007517/p373i2/abs3: Ermächtigung zu einer Vereinbarung.
* @nicht-modelliert 10007517/p373i2/abs5/satz1: Zusammenarbeit der Behörden.
* @nicht-modelliert 10007517/p373i2/abs5/satz2: Umfang der Zusammenarbeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 373i bis 373i2 GewO (Amtshilfe, Berufsgeheimnis, Austausch) | `steuerbezug_kein_grund`, `nur_zusammengefasst`

namespace AustrianLawLean.GewO.Amtshilfe373i

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 373i1. -/
def fassung373i1 : Datum := ⟨2025, 11, 1⟩
/-- Beginn der gelesenen Fassung des § 373i2. -/
def fassung373i2 : Datum := ⟨2020, 7, 22⟩

/-! ## § 373i1 Abs 3: Amtshilfe -/

/-- Der Grund, aus dem abgelehnt werden soll. -/
inductive Ablehnungsgrund where
  | steuerlicheBelange
  /-- Geheimhaltungsregeln; `geschuetzt`: Zeugnisverweigerungsrecht oder Berufsgeheimnis. -/
  | geheimhaltung (geschuetzt : Bool)
  /-- Anhängiges Verfahren; `beeintraechtigt`: die Amtshilfe würde es beeinträchtigen. -/
  | anhaengigesVerfahren (beeintraechtigt : Bool)
  | andereArtDerBehoerde
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 373i1 Abs 3:** Darf aus diesem Grund abgelehnt werden? `gilt false` heißt nein; sonst sagt die Stelle nichts.
    * @key 10007517/p373i1/abs3/satz1
    * @key 10007517/p373i1/abs3/satz2
    * @key 10007517/p373i1/abs3/z1
    * @key 10007517/p373i1/abs3/z2
    * @key 10007517/p373i1/abs3/z3
    * @key 10007517/p373i1/abs3/z4 -/
def ablehnungZulaessig (tag : Datum) (g : Ablehnungsgrund) : Option (GewO.Aussage Bool) :=
  seit fassung373i1 tag
    (match g with
     | .steuerlicheBelange | .andereArtDerBehoerde => .gilt false
     | .geheimhaltung geschuetzt => if geschuetzt then .nichtGeregelt else .gilt false
     | .anhaengigesVerfahren beeintraechtigt => if beeintraechtigt then .nichtGeregelt else .gilt false
     | .sonstiger => .nichtGeregelt)

/-! ## § 373i2: Berufsgeheimnis und Austausch -/

/-- Wer für die Aufsicht tätig ist oder war. -/
inductive Person where
  | taetigBeiDerBehoerde | frueherTaetig | beauftragtePrueferOderSachverstaendige | andere
  deriving DecidableEq, Repr

/-- **§ 373i2 Abs 1 Satz 1:** Unterliegt die Person dem Berufsgeheimnis?
    * @key 10007517/p373i2/abs1/satz1 -/
def berufsgeheimnis (tag : Datum) (p : Person) : Option (GewO.Aussage Bool) :=
  seit fassung373i2 tag (match p with | .andere => .nichtGeregelt | _ => .gilt true)

/-- Die Weitergabe vertraulicher Angaben. -/
inductive Weitergabe where
  | zusammengefasst
  | mitErkennbaremVermittler
  deriving DecidableEq, Repr

/-- **§ 373i2 Abs 1 Satz 2:** Darf so weitergegeben werden? Außer in vom Strafrecht erfassten Fällen nur zusammengefasst.
    * @key 10007517/p373i2/abs1/satz2 -/
def weitergabeZulaessig (tag : Datum) (w : Weitergabe) (strafrechtlicherFall : Bool) : Option Bool :=
  seit fassung373i2 tag (strafrechtlicherFall || w == .zusammengefasst)

/-- **§ 373i2 Abs 2:** Steht das Geheimnis dem Austausch mit Behörden anderer Staaten oder der EZB entgegen? Nicht, soweit er für die Aufgaben dienlich ist.
    * @key 10007517/p373i2/abs2/satz1
    * @key 10007517/p373i2/abs2/satz2 -/
def geheimnisHindertNicht (tag : Datum) (dienlichFuerAufgaben entsprechendeAufgabenOderEzb : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung373i2 tag (if dienlichFuerAufgaben && entsprechendeAufgabenOderEzb then .gilt true else .nichtGeregelt)

/-- Wofür erhaltene Informationen verwendet werden sollen. -/
inductive Verwendungszweck where
  | pflichtenDerGeldwaescheUndAufsicht
  | rechtsmittelverfahren
  | unionsrechtlichesGerichtsverfahren
  | anderer
  deriving DecidableEq, Repr

/-- **§ 373i2 Abs 4:** Erhaltene vertrauliche Informationen nur für diese Zwecke.
    * @key 10007517/p373i2/abs4/satz1
    * @key 10007517/p373i2/abs4/z1
    * @key 10007517/p373i2/abs4/z2
    * @key 10007517/p373i2/abs4/z3 -/
def verwendungZulaessig (tag : Datum) (z : Verwendungszweck) : Option Bool :=
  seit fassung373i2 tag (z != .anderer)

/-- Mit wem ausgetauscht wird. -/
inductive Partner where
  | fma | landesbehoerdeGluecksspiel | rechtsanwaltskammer | notariatskammer | kammerWirtschaftstreuhaender | praesidentWko
  /-- Behörde eines anderen Staates mit vergleichbaren Aufgaben; `gleichwertigeGeheimhaltung` gewährleistet. -/
  | vergleichbareAuslandsbehoerde (gleichwertigeGeheimhaltung : Bool)
  | andere
  deriving DecidableEq, Repr

/-- **§ 373i2 Abs 6:** Darf für die Geldwäscheverhinderung ausgetauscht werden? Mit Behörden anderer Staaten ist es zulässig, wenn die gleichwertige Geheimhaltung gewährleistet ist; ohne sie
    sagt die Stelle nichts.
    * @key 10007517/p373i2/abs6/satz1
    * @key 10007517/p373i2/abs6/z1
    * @key 10007517/p373i2/abs6/z2
    * @key 10007517/p373i2/abs6/z3
    * @key 10007517/p373i2/abs6/z4
    * @key 10007517/p373i2/abs6/z5
    * @key 10007517/p373i2/abs6/z6
    * @key 10007517/p373i2/abs6/s1 -/
def austauschZulaessig (tag : Datum) (p : Partner) : Option (GewO.Aussage Bool) :=
  seit fassung373i2 tag
    (match p with
     | .andere => .nichtGeregelt
     | .vergleichbareAuslandsbehoerde g => if g then .gilt true else .nichtGeregelt
     | _ => .gilt true)

/-- Zweck eines Austauschs mit Strafverfolgung, Staatsanwaltschaft oder Gericht. -/
inductive StrafZweck where
  | strafrechtlich | geldwaescheverhinderung | anderer
  deriving DecidableEq, Repr

/-- **§ 373i2 Abs 7 Satz 1:** Austausch mit Strafverfolgung und Gerichten, ungeachtet Abs 1 und 3.
    * @key 10007517/p373i2/abs7/satz1 -/
def strafverfolgungsAustausch (tag : Datum) (z : StrafZweck) : Option (GewO.Aussage Bool) :=
  seit fassung373i2 tag (match z with | .anderer => .nichtGeregelt | _ => .gilt true)

/-- **§ 373i2 Abs 7 Satz 2 und 3:** Ausgetauschtes dient nur den gesetzlichen Aufgaben; Zugang nur mit gleichwertiger Geheimhaltung.
    * @key 10007517/p373i2/abs7/satz2
    * @key 10007517/p373i2/abs7/satz3 -/
def zugangZulaessig (tag : Datum) (dientGesetzlichenAufgaben gleichwertigeGeheimhaltungspflicht : Bool) : Option Bool :=
  seit fassung373i2 tag (dientGesetzlichenAufgaben && gleichwertigeGeheimhaltungspflicht)

/-! ## Sätze -/

theorem steuerbezug_kein_grund :
    ablehnungZulaessig ⟨2026, 12, 25⟩ .steuerlicheBelange = some (.gilt false) ∧
    ablehnungZulaessig ⟨2026, 12, 25⟩ .andereArtDerBehoerde = some (.gilt false) ∧
    ablehnungZulaessig ⟨2026, 12, 25⟩ (.geheimhaltung false) = some (.gilt false) ∧
    ablehnungZulaessig ⟨2026, 12, 25⟩ (.geheimhaltung true) = some .nichtGeregelt ∧
    ablehnungZulaessig ⟨2026, 12, 25⟩ (.anhaengigesVerfahren false) = some (.gilt false) ∧
    ablehnungZulaessig ⟨2026, 12, 25⟩ (.anhaengigesVerfahren true) = some .nichtGeregelt ∧
    ablehnungZulaessig ⟨2026, 12, 25⟩ .sonstiger = some .nichtGeregelt ∧
    ablehnungZulaessig ⟨2025, 10, 31⟩ .steuerlicheBelange = none := by decide

theorem nur_zusammengefasst :
    weitergabeZulaessig ⟨2026, 12, 25⟩ .zusammengefasst false = some true ∧
    weitergabeZulaessig ⟨2026, 12, 25⟩ .mitErkennbaremVermittler false = some false ∧
    weitergabeZulaessig ⟨2026, 12, 25⟩ .mitErkennbaremVermittler true = some true ∧
    berufsgeheimnis ⟨2026, 12, 25⟩ .frueherTaetig = some (.gilt true) ∧
    berufsgeheimnis ⟨2026, 12, 25⟩ .beauftragtePrueferOderSachverstaendige = some (.gilt true) ∧
    berufsgeheimnis ⟨2026, 12, 25⟩ .andere = some .nichtGeregelt ∧
    geheimnisHindertNicht ⟨2026, 12, 25⟩ true true = some (.gilt true) ∧
    geheimnisHindertNicht ⟨2026, 12, 25⟩ true false = some .nichtGeregelt ∧
    geheimnisHindertNicht ⟨2026, 12, 25⟩ false true = some .nichtGeregelt := by decide

theorem austausch_partner :
    austauschZulaessig ⟨2026, 12, 25⟩ .fma = some (.gilt true) ∧
    austauschZulaessig ⟨2026, 12, 25⟩ (.vergleichbareAuslandsbehoerde true) = some (.gilt true) ∧
    austauschZulaessig ⟨2026, 12, 25⟩ (.vergleichbareAuslandsbehoerde false) = some .nichtGeregelt ∧
    austauschZulaessig ⟨2026, 12, 25⟩ .andere = some .nichtGeregelt ∧
    verwendungZulaessig ⟨2026, 12, 25⟩ .rechtsmittelverfahren = some true ∧
    verwendungZulaessig ⟨2026, 12, 25⟩ .anderer = some false ∧
    strafverfolgungsAustausch ⟨2026, 12, 25⟩ .strafrechtlich = some (.gilt true) ∧
    strafverfolgungsAustausch ⟨2026, 12, 25⟩ .anderer = some .nichtGeregelt ∧
    zugangZulaessig ⟨2026, 12, 25⟩ true true = some true ∧
    zugangZulaessig ⟨2026, 12, 25⟩ true false = some false ∧
    zugangZulaessig ⟨2026, 12, 25⟩ false true = some false := by decide

/-- Jede Antwort beginnt mit der gelesenen Fassung: am Vortag keine, am Stichtag eine. -/
theorem fassungsgrenzen_373i :
    (ablehnungZulaessig ⟨2025, 10, 31⟩ .sonstiger).isNone = true ∧
    (ablehnungZulaessig ⟨2025, 11, 1⟩ .sonstiger).isSome = true ∧
    (berufsgeheimnis ⟨2020, 7, 21⟩ .andere).isNone = true ∧
    (berufsgeheimnis ⟨2020, 7, 22⟩ .andere).isSome = true ∧
    (weitergabeZulaessig ⟨2020, 7, 21⟩ .zusammengefasst false).isNone = true ∧
    (weitergabeZulaessig ⟨2020, 7, 22⟩ .zusammengefasst false).isSome = true ∧
    (geheimnisHindertNicht ⟨2020, 7, 21⟩ true true).isNone = true ∧
    (geheimnisHindertNicht ⟨2020, 7, 22⟩ true true).isSome = true ∧
    (verwendungZulaessig ⟨2020, 7, 21⟩ .anderer).isNone = true ∧
    (verwendungZulaessig ⟨2020, 7, 22⟩ .anderer).isSome = true ∧
    (austauschZulaessig ⟨2020, 7, 21⟩ .fma).isNone = true ∧
    (austauschZulaessig ⟨2020, 7, 22⟩ .fma).isSome = true ∧
    (strafverfolgungsAustausch ⟨2020, 7, 21⟩ .anderer).isNone = true ∧
    (strafverfolgungsAustausch ⟨2020, 7, 22⟩ .anderer).isSome = true ∧
    (zugangZulaessig ⟨2020, 7, 21⟩ true true).isNone = true ∧
    (zugangZulaessig ⟨2020, 7, 22⟩ true true).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Amtshilfe373i
