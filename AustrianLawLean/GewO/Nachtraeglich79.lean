import AustrianLawLean.GewO.Genehmigung77
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: nachträgliche Auflagen, Sanierung und Betriebsübernahme (§§ 79 bis 79d GewO 1994)

Wird nach der Genehmigung klar, dass Nachbarn und andere nicht genug geschützt sind, schreibt die Behörde nachträglich ‚Auflagen‘ vor (Bedingungen für den Betrieb). Dieses Modul rechnet die
Verhältnismäßigkeit, die Fristen zur Umsetzung, wer den Antrag stellen darf, das Aufheben überflüssiger Auflagen und die Rechte bei einer Betriebsübernahme.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 79 (`NOR40120506`) seit 19. August 2010, § 79a (`NOR40029688`) seit 1. August 2002, § 79b (`NOR40029689`) seit 1. August 2002, § 79c (`NOR40152931`) seit 12. Juli 2013, § 79d (`NOR40281310`) seit 30. Oktober 2026. Vorfassung: § 79d (`NOR40150220`, 29. Mai 2013 bis 29. Oktober 2026).
Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

**Hinweis (Dezember 2026):** Das hier genannte Immissionsschutzgesetz – Luft ist seit 29. Dezember 2026 durch das IG-L 2027 (BGBl. I Nr. 125/2026) ersetzt. Nach dessen § 50 Abs 2 sind Verweisungen auf ersetzte Bestimmungen *auf die entsprechenden neuen Bestimmungen zu beziehen*. Der Wortlaut der GewO ist unverändert zitiert. Die Entsprechung ist offen: Maßnahmenverordnungen ergehen nun nach § 25, ein Sanierungsgebiet kennt das IG-L 2027 nicht mehr, und ein Programm nach § 9a IG-L bleibt nur nach § 55 Abs 3 in Geltung (`IGL2027.Plaene`).

Zitate:
* **§ 79 GewO** (`NOR40120506`):
  * § 79 Abs 1 Satz 1: „Ergibt sich nach Genehmigung der Anlage, daß die gemäß § 74 Abs. 2 wahrzunehmenden Interessen trotz Einhaltung der im Genehmigungsbescheid vorgeschriebenen Auflagen nicht hinreichend geschützt sind, so hat die Behörde die nach dem Stand der Technik (§ 71a) und dem Stand der medizinischen und der sonst in Betracht kommenden Wissenschaften zur Erreichung dieses Schutzes erforderlichen anderen oder zusätzlichen Auflagen (§ 77 Abs. 1) vorzuschreiben; die Auflagen haben gegebenenfalls auch die zur Erreichung dieses Schutzes erforderliche Beseitigung eingetretener Folgen von Auswirkungen der Anlage zu umfassen; die Behörde hat festzulegen, daß bestimmte Auflagen erst nach Ablauf einer angemessenen, höchstens drei Jahre, in besonders berücksichtigungswürdigen Fällen (zB bei Betriebsübernahmen) höchstens fünf Jahre, betragenden Frist eingehalten werden müssen, wenn der Inhaber der Betriebsanlage nachweist, daß ihm (zB wegen der mit der Übernahme des Betriebes verbundenen Kosten) die Einhaltung dieser Auflagen erst innerhalb dieser Frist wirtschaftlich zumutbar ist, und gegen die Fristeinräumung keine Bedenken vom Standpunkt des Schutzes der im § 74 Abs. 2 umschriebenen Interessen bestehen.“
  * § 79 Abs 1 Satz 2: „Die Behörde hat solche Auflagen nicht vorzuschreiben, wenn sie unverhältnismäßig sind, vor allem wenn der mit der Erfüllung der Auflagen verbundene Aufwand außer Verhältnis zu dem mit den Auflagen angestrebten Erfolg steht.“
  * § 79 Abs 1 Satz 3: „Dabei sind insbesondere Art, Menge und Gefährlichkeit der von der Anlage ausgehenden Emissionen und der von ihr verursachten Immissionen sowie die Nutzungsdauer und die technischen Besonderheiten der Anlage zu berücksichtigen.“
  * § 79 Abs 2 Satz 1: „Zugunsten von Personen, die erst nach Genehmigung der Betriebsanlage Nachbarn im Sinne des § 75 Abs. 2 und 3 geworden sind, sind Auflagen im Sinne des Abs. 1 nur soweit vorzuschreiben, als diese zur Vermeidung einer Gefährdung des Lebens oder der Gesundheit dieser Personen notwendig sind.“
  * § 79 Abs 2 Satz 2: „Auflagen im Sinne des Abs. 1 zur Vermeidung einer über die unmittelbare Nachbarschaft hinausreichenden beträchtlichen Belastung durch Luftschadstoffe, Lärm oder gefährliche Abfälle sind, sofern sie nicht unter den ersten Satz fallen, zugunsten solcher Personen nur dann vorzuschreiben, wenn diese Auflagen im Sinne des Abs. 1 verhältnismäßig sind.“
  * § 79 Abs 3 Satz 1: „Könnte der hinreichende Schutz der gemäß § 74 Abs. 2 wahrzunehmenden Interessen nach Abs. 1 oder 2 nur durch die Vorschreibung solcher anderer oder zusätzlicher Auflagen erreicht werden, durch die die genehmigte Betriebsanlage in ihrem Wesen verändert würde, so hat die Behörde dem Inhaber der Anlage mit Bescheid aufzutragen, zur Erreichung des hinreichenden Interessenschutzes und der Begrenzung der Emissionen von Luftschadstoffen nach dem Stand der Technik innerhalb einer dem hiefür erforderlichen Zeitaufwand angemessenen Frist ein Sanierungskonzept für die Anlage zur Genehmigung vorzulegen; für dieses Sanierungskonzept ist der Grundsatz der Verhältnismäßigkeit (Abs. 1) maßgebend.“
  * § 79 Abs 3 Satz 2: „Im Bescheid, mit dem die Sanierung genehmigt wird, hat die Behörde, erforderlichenfalls unter Vorschreibung bestimmter Auflagen, eine dem Zeitaufwand für die vorgesehenen Sanierungsmaßnahmen entsprechende Frist zur Durchführung der Sanierung festzulegen.“
  * § 79 Abs 3 Satz 3: „§ 81 Abs. 1 ist auf diese Sanierung nicht anzuwenden.“
  * § 79 Abs 4 Satz 1: „Die Behörde hat dem Inhaber einer genehmigten Betriebsanlage, die in einem Sanierungsgebiet liegt und von Anordnungen einer Verordnung gemäß § 10 des Immissionsschutzgesetzes - Luft, in der jeweils geltenden Fassung, betroffen ist, erforderlichenfalls mit Bescheid aufzutragen, zur Erfüllung dieser Anordnungen innerhalb einer dem hiefür erforderlichen Zeitaufwand angemessenen Frist ein Sanierungskonzept für die Anlage vorzulegen.“
  * § 79 Abs 4 Satz 2: „Im Bescheid, mit dem die Sanierung, erforderlichenfalls unter Vorschreibung bestimmter Auflagen, genehmigt wird, hat die Behörde dem Anlageninhaber die Durchführung der genehmigten Sanierung innerhalb der Sanierungsfrist aufzutragen, die sich aus der Verordnung gemäß § 10 IG-L oder aus dem Programm gemäß § 9a IG-L ergibt.“
  * § 79 Abs 4 Satz 3: „§ 81 Abs. 1 ist auf diese Sanierung nicht anzuwenden.“
* **§ 79a GewO** (`NOR40029688`):
  * § 79a Abs 1: „Die Behörde hat ein Verfahren gemäß § 79 Abs. 1 von Amts wegen oder nach Maßgabe des Abs. 2 auf Antrag des Bundesministers für Umwelt, Jugend und Familie oder nach Maßgabe des Abs. 3 auf Antrag eines Nachbarn einzuleiten.“
  * § 79a Abs 2: „Der Bundesminister für Umwelt, Jugend und Familie kann den Antrag gemäß Abs. 1 stellen, wenn auf Grund der ihm vorliegenden Nachbarbeschwerden oder Meßergebnisse anzunehmen ist, daß der Betrieb der Anlage zu einer über die unmittelbare Nachbarschaft hinausreichenden beträchtlichen Belastung der Umwelt durch Luftschadstoffe, Lärm oder gefährliche Abfälle führt.“
  * § 79a Abs 3: „Der Nachbar muß in seinem Antrag gemäß Abs. 1 glaubhaft machen, daß er als Nachbar vor den Auswirkungen der Betriebsanlage nicht hinreichend geschützt ist, und nachweisen, daß er bereits im Zeitpunkt der Genehmigung der Betriebsanlage oder der betreffenden Betriebsanlagenänderung Nachbar im Sinne des § 75 Abs. 2 und 3 war.“
  * § 79a Abs 4 Satz 1: „Durch die Einbringung des dem Abs. 3 entsprechenden Antrages erlangt der Nachbar Parteistellung.“
  * § 79a Abs 4 Satz 2: „Der Nachbar ist nicht gemäß § 76 Abs. 1 AVG zur Kostentragung verpflichtet, wenn auf Grund seines Antrages andere oder zusätzliche Auflagen vorgeschrieben wurden.“
* **§ 79b GewO** (`NOR40029689`):
  * § 79b Satz 1: „Ergibt sich nach der Genehmigung der Anlage, daß die gemäß § 77 Abs. 4 wahrzunehmenden Interessen trotz Einhaltung des Abfallwirtschaftskonzeptes (§ 353 Z 1 lit. c) und der im Genehmigungsbescheid vorgeschriebenen Auflagen nicht hinreichend gewahrt sind, so hat die Behörde die nach dem Stand der Technik (§ 71a) zur hinreichenden Wahrung dieser Interessen erforderlichen anderen oder zusätzlichen Auflagen im Sinne des § 77 Abs. 4 vorzuschreiben.“
  * § 79b Satz 2: „Die Behörde hat solche Auflagen nicht vorzuschreiben, wenn sie unverhältnismäßig sind, vor allem wenn der mit der Erfüllung der Auflagen verbundene Aufwand außer Verhältnis zu dem mit den Auflagen angestrebten Erfolg steht.“
* **§ 79c GewO** (`NOR40152931`):
  * § 79c Abs 1 Satz 1: „Vorgeschriebene Auflagen sind mit Bescheid aufzuheben oder abzuändern, wenn sich nach der Vorschreibung von Auflagen ergibt, dass die vorgeschriebenen Auflagen für die nach § 74 Abs. 2 wahrzunehmenden Interessen nicht erforderlich sind oder für die Wahrnehmung dieser Interessen auch mit den Inhaber der Betriebsanlage weniger belastenden Auflagen das Auslangen gefunden werden kann.“
  * § 79c Abs 1 Satz 2: „§ 77 ist sinngemäß anzuwenden, für IPPC-Anlagen ist auch § 77a sinngemäß anzuwenden.“
  * § 79c Abs 2 Satz 1: „Abweichungen vom Genehmigungsbescheid einschließlich seiner Bestandteile sind mit Bescheid zuzulassen, soweit dem nicht der Schutz der nach § 74 Abs. 2 wahrzunehmenden Interessen entgegensteht, erforderlichenfalls unter Aufhebung oder Abänderung von vorgeschriebenen Auflagen oder auch Vorschreibung zusätzlicher Auflagen.“
  * § 79c Abs 2 Satz 2: „§ 77 ist sinngemäß anzuwenden, für IPPC-Anlagen ist auch § 77a sinngemäß anzuwenden.“
  * § 79c Abs 3 Satz 1: „Die Behörde hat ein Verfahren nach Abs. 1 oder 2 auf Antrag des Inhabers der Betriebsanlage einzuleiten.“
  * § 79c Abs 3 Satz 2: „Im Antrag ist das Vorliegen der Voraussetzungen glaubhaft zu machen, andernfalls der Antrag zurückzuweisen ist.“
  * § 79c Abs 4: „Die nach diesem Bundesgesetz oder nach anderen Verwaltungsvorschriften des Bundes bei Erteilung der Genehmigung mitanzuwendenden materiellrechtlichen Genehmigungs-(Bewilligungs-)Regelungen sind in den Verfahren nach Abs. 1 oder Abs. 2 mitanzuwenden.“
* **§ 79d GewO** (`NOR40281310`):
  * § 79d Abs 1 Satz 1: „Aus Anlass einer Betriebsübernahme kann der übernehmende Inhaber der Betriebsanlage beantragen, dass ihm eine Zusammenstellung der die Genehmigung der Betriebsanlage nach diesem Bundesgesetz betreffenden Bescheide übermittelt wird.“
  * § 79d Abs 1 Satz 2: „Auf sein Verlangen sind ihm auf seine Kosten Kopien oder Ausdrucke der darin angeführten Genehmigungsbescheide einschließlich deren Bestandteile nach § 359 Abs. 2 zu übermitteln.“
  * § 79d Abs 1 Satz 3: „Der Antrag ist spätestens innerhalb von sechs Wochen nach erfolgter Betriebsübernahme zu stellen.“
  * § 79d Abs 2 Satz 1: „Innerhalb von sechs Wochen nach Übermittlung der Zusammenstellung nach Abs. 1 oder innerhalb von sechs Wochen nach erfolgter Betriebsübernahme kann der übernehmende Inhaber der Betriebsanlage beantragen, dass“
  * § 79d Abs 2 Z 1: „ein Verfahren nach § 79c Abs. 1 oder 2 durchgeführt wird,“
  * § 79d Abs 2 Z 2: „bestimmte nach § 77, § 79, § 81 Abs. 1 oder Abs. 2 Z 7 vorgeschriebene Auflagen durch Festlegung der Behörde erst nach Ablauf einer angemessenen, höchstens fünf Jahre betragenden Frist eingehalten werden müssen, wenn dem übernehmenden Inhaber der Betriebsanlage (zB wegen der mit der Übernahme des Betriebes verbundenen Kosten) die Einhaltung dieser Auflagen erst innerhalb dieser Frist wirtschaftlich zumutbar ist und gegen die Fristeinräumung keine Bedenken vom Standpunkt des Schutzes der im § 74 Abs. 2 umschriebenen Interessen bestehen.“
  * § 79d Abs 3: „Fristen nach Abs. 2 Z 2 und § 79 Abs. 1 dürfen insgesamt fünf Jahre nicht übersteigen.“
  * § 79d Abs 4: „Im Antrag ist das Vorliegen der Voraussetzungen gemäß Abs. 2 glaubhaft zu machen, andernfalls der Antrag zurückzuweisen ist.“
  * § 79d Abs 5: „Wurde ein Antrag nach Abs. 2 gestellt, so sind andere Verfahren nach diesem Bundesgesetz, bei denen die vom Antrag erfassten Auflagen oder Teile des Genehmigungsbescheides auch anzuwenden sind, bis zur Rechtskraft eines Bescheides über den Antrag nur soweit weiterzuführen, als dies zur Vermeidung einer Gefährdung des Lebens oder der Gesundheit von Personen notwendig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 nach Rechtssätzen.

VwGH, § 79 (216 Treffer, nur 10 gelesen):
* Ra 2024/04/0009, ECLI:AT:VWGH:2025:RA2024040009.L02: »Nur der konsensgemäße Betrieb einer Betriebsanlage ist einer Regelung nach § 79 Abs. 1 GewO 1994 zugänglich.« – Eingabe `konsensgemaesserBetrieb`.
* Ra 2024/04/0009, ECLI:AT:VWGH:2025:RA2024040009.L06: »so ist nach § 360 GewO 1994 (und nicht nach § 79 GewO 1994) vorzugehen«
* Ra 2026/04/0080, ECLI:AT:VWGH:2026:RA2026040080.L02: »weil sie die genehmigte Betriebsanlage in ihrem Wesen veränderten« – dafür das Sanierungskonzept (§ 79 Abs 3).

VwGH, § 79a (21 Treffer, 10 gelesen):
* Ra 2024/04/0371, ECLI:AT:VWGH:2025:RA2024040371.L01: »Gelingt die Glaubhaftmachung im Antrag nicht, erlangt der Antragsteller keine Parteistellung und ist der Antrag zurückzuweisen«
* Ra 2022/04/0005, ECLI:AT:VWGH:2022:RA2022040005.L01: »bereits zum maßgeblichen Genehmigungszeitpunkt Nachbar« – Nachweis, dass der Antragsteller schon damals Nachbar war.
* Ra 2024/04/0009, ECLI:AT:VWGH:2025:RA2024040009.L07: »erfordert ein konkretes Vorbringen«

§§ 79b bis 79d wurden nicht eigens abgefragt.

## Spannungen

**Wortlautfragen:**

* § 79a Abs 1 nennt als Antragsteller den Bundesminister für Umwelt, Jugend und Familie; dieses Ressort gibt es unter diesem Namen nicht mehr. Das Modell nennt ihn wie der Text.
* § 79d Abs 2 nennt zwei Sechswochenfristen (ab der Übermittlung der Zusammenstellung oder ab der Betriebsübernahme): Es genügt eine.
* Ob die neue Höchstfrist von fünf Jahren (seit 30. Oktober 2026) auch für vorher gestellte Anträge gilt, ordnet weder § 79d noch § 382 an; das Modell antwortet nach dem Stichtag.

## Befunde

* **Zugunsten Zugezogener schreibt die Behörde nur vor, was Leben und Gesundheit schützt, oder verhältnismäßige Auflagen gegen weit reichende Belastungen (`zugezogene_nur_gefahr`).**
* **Selbst beantragen kann nur, wer im Zeitpunkt der Genehmigung oder der betreffenden Änderung schon Nachbar war (`zugezogene_kein_antrag`).**
* **Seit 30. Oktober 2026 kann ein Übernehmer die Umsetzung bis zu fünf statt drei Jahre aufschieben lassen (`uebernahme_fuenf_statt_drei`).**
* **Eine Fristverlängerung nach § 79d und eine nach § 79 zusammen höchstens fünf Jahre (`zusammen_hoechstens_fuenf`).**

## Annahmen

* ‚Nicht hinreichend geschützt‘, ‚verhältnismäßig‘, ‚glaubhaft‘ und ‚wirtschaftlich zumutbar‘ sind Wertungen.
* Ein Antrag nach § 79d ist ein Antrag an die Behörde in einem materiellen Gesetz; am freien Tag nach Fristende bleibt die Rechtzeitigkeit offen (§ 33 Abs 2 AVG oder keine Verschiebung).

## Nicht modelliert

* Die Verordnung nach § 10 IG-L selbst (Eingabe).
* @nicht-modelliert 10007517/p79c/abs4: Ordnet an, dass die mitanzuwendenden Genehmigungsregeln des Bundes auch in diesen Verfahren gelten; welche das sind, steht anderswo, hier ist nichts zu rechnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79, 79a, 79b, 79c, 79d GewO | `zugezogene_nur_gefahr`, `zugezogene_kein_antrag`, `uebernahme_fuenf_statt_drei`, `zusammen_hoechstens_fuenf`

namespace AustrianLawLean.GewO.Nachtraeglich79

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 79. -/
def fassung79 : Datum := ⟨2010, 8, 19⟩
/-- Beginn der gelesenen Fassungen der §§ 79a und 79b. -/
def fassung79ab : Datum := ⟨2002, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 79c. -/
def fassung79c : Datum := ⟨2013, 7, 12⟩
/-- Beginn der Vorfassung des § 79d. -/
def fassung79dAlt : Datum := ⟨2013, 5, 29⟩
/-- Beginn der fünf Jahre im § 79d Abs 2 Z 2 (BGBl. I Nr. 100/2026). -/
def fassung79dNeu : Datum := ⟨2026, 10, 30⟩

/-! ## § 79 Abs 1 und 2: nachträgliche Auflagen -/

/-- **§ 79 Abs 1 Satz 1 bis 3:** Sind die Interessen trotz Einhaltung der Auflagen nicht hinreichend geschützt, sind die nötigen Auflagen vorzuschreiben, außer sie sind unverhältnismäßig.
    Art, Menge und Gefährlichkeit der Emissionen und Immissionen, Nutzungsdauer und technische Besonderheiten zählen bei der Verhältnismäßigkeit.
    * @key 10007517/p79/abs1/satz1
    * @key 10007517/p79/abs1/satz2
    Nur der konsensgemäße Betrieb ist so regelbar (VwGH Ra 2024/04/0009); eine konsenslose Änderung ist nach § 360 zu behandeln.
    * @key 10007517/p79/abs1/satz3 -/
def auflagenVorzuschreiben (tag : Datum) (trotzAuflagenNichtGeschuetzt unverhaeltnismaessig : Wertung) (konsensgemaesserBetrieb : Bool) : Option Wertung :=
  seit fassung79 tag (Wertung.und (Wertung.ofBool konsensgemaesserBetrieb) (Wertung.und trotzAuflagenNichtGeschuetzt (Wertung.nicht unverhaeltnismaessig)))

/-- **§ 79 Abs 1 Satz 1:** Die höchstens zulässige Frist zur Einhaltung in Monaten: drei Jahre, in besonders berücksichtigungswürdigen Fällen (etwa Betriebsübernahmen) fünf. -/
def hoechstfristMonate (besondersBeruecksichtigungswuerdig : Wertung) : Option Nat :=
  match besondersBeruecksichtigungswuerdig with
  | .ja => some 60
  | .nein => some 36
  | .offen => none

/-- **§ 79 Abs 1 Satz 1:** Ist eine Frist zur Einhaltung in Monaten zulässig? Der Inhaber muss die wirtschaftliche Unzumutbarkeit früherer Einhaltung nachweisen, und es dürfen keine Bedenken bestehen. -/
def einhaltungsfristZulaessig (tag : Datum) (monate : Nat) (besonders : Wertung) (zumutbarErstInFristNachgewiesen bedenken : Wertung) : Option Wertung :=
  seit fassung79 tag
    (Wertung.und (Wertung.und zumutbarErstInFristNachgewiesen (Wertung.nicht bedenken))
      (match hoechstfristMonate besonders with
       | some m => Wertung.ofBool (decide (monate ≤ m))
       | none => if monate ≤ 36 then .ja else if monate ≤ 60 then .offen else .nein))

/-- **§ 79 Abs 2 Satz 1 und 2:** Für Personen, die erst nach der Genehmigung Nachbarn geworden sind, nur soweit nötig, um eine Gefahr für Leben oder Gesundheit zu vermeiden; Auflagen gegen beträchtliche
    Belastungen durch Luftschadstoffe, Lärm oder gefährliche Abfälle über die unmittelbare Nachbarschaft hinaus sonst nur, wenn sie verhältnismäßig sind.
    * @key 10007517/p79/abs2/satz1
    * @key 10007517/p79/abs2/satz2 -/
def zugunstenZugezogener (tag : Datum) (noetigZurAbwehrVonLebensUndGesundheitsgefahr gegenWeitreichendeBelastung verhaeltnismaessig : Wertung) : Option Wertung :=
  seit fassung79 tag
    (Wertung.oder noetigZurAbwehrVonLebensUndGesundheitsgefahr (Wertung.und gegenWeitreichendeBelastung verhaeltnismaessig))

/-! ## § 79 Abs 3 und 4: Sanierungskonzept -/

/-- **§ 79 Abs 3 Satz 1:** Würde die genehmigte Anlage durch die Auflagen in ihrem Wesen verändert, hat die Behörde statt der Auflagen ein Sanierungskonzept aufzutragen; dafür gilt die Verhältnismäßigkeit.
    * @key 10007517/p79/abs3/satz1 -/
def sanierungskonzeptAuftragen (tag : Datum) (schutzNurDurchWesensaendernde unverhaeltnismaessig : Wertung) : Option Wertung :=
  seit fassung79 tag (Wertung.und schutzNurDurchWesensaendernde (Wertung.nicht unverhaeltnismaessig))

/-- **§ 79 Abs 3 Satz 2:** Der Sanierungsbescheid legt eine dem Zeitaufwand entsprechende Frist fest.
    * @key 10007517/p79/abs3/satz2 -/
def sanierungsfristImBescheid (tag : Datum) (bescheidNenntFrist : Bool) (fristEntsprichtZeitaufwand : Wertung) : Option Wertung :=
  seit fassung79 tag (Wertung.und (Wertung.ofBool bescheidNenntFrist) fristEntsprichtZeitaufwand)

/-- **§ 79 Abs 3 Satz 3 und Abs 4 Satz 3:** Auf die genehmigte Sanierung ist § 81 Abs 1 nicht anzuwenden; sonst gilt die Antwort nach § 81 Abs 1.
    * @key 10007517/p79/abs3/satz3
    * @key 10007517/p79/abs4/satz3 -/
def aenderungNach81NachSanierung (tag : Datum) (istGenehmigteSanierung : Bool) (nach81Abs1 : Wertung) : Option Wertung :=
  seit fassung79 tag (if istGenehmigteSanierung then .nein else nach81Abs1)

/-- **§ 79 Abs 4 Satz 1:** Bei Anlagen in einem Sanierungsgebiet, die von einer Verordnung nach § 10 IG-L betroffen sind, ist erforderlichenfalls ein Sanierungskonzept aufzutragen. Ab 29. Dezember 2026 gibt es das IG-L mit Sanierungsgebieten nicht mehr; ob die Pflicht weiterbesteht, ist offen (§ 50 Abs 2 IG-L 2027), außer die Anlage ist von keiner Verordnung betroffen oder ein Konzept nicht erforderlich.
    * @key 10007517/p79/abs4/satz1 -/
def sanierungskonzeptNachIgl (tag : Datum) (imSanierungsgebiet vonVerordnungBetroffen : Bool) (erforderlich : Wertung) : Option Wertung :=
  seit fassung79 tag
    (if Datum.le ⟨2026, 12, 29⟩ tag then
       (if vonVerordnungBetroffen && erforderlich != .nein then .offen else .nein)
     else Wertung.und (Wertung.ofBool (imSanierungsgebiet && vonVerordnungBetroffen)) erforderlich)

/-- **§ 79 Abs 4 Satz 2:** Die Sanierungsfrist in Monaten ergibt sich aus der Verordnung nach § 10 IG-L oder aus dem Programm nach § 9a IG-L; nennen beide Verschiedenes, bleibt es offen.
    * @key 10007517/p79/abs4/satz2 -/
def iglSanierungsfrist (tag : Datum) (ausVerordnung ausProgramm : Option Nat) : Option (Option Nat) :=
  seit fassung79 tag
    (match ausVerordnung, ausProgramm with
     | some v, some p => if v = p then some v else none
     | some v, none => some v
     | none, p => p)

/-! ## § 79a: wer das Verfahren in Gang setzt -/

/-- **§ 79a Abs 2:** Der Umweltminister kann den Antrag stellen, wenn aufgrund von Nachbarbeschwerden oder Messergebnissen anzunehmen ist, dass der Betrieb über die unmittelbare Nachbarschaft hinaus
    beträchtlich belastet.
    * @key 10007517/p79a/abs2 -/
def ministerDarfBeantragen (tag : Datum) (beschwerdenOderMessergebnisseVorliegen : Bool) (annahmeWeitreichenderBelastung : Wertung) : Option Wertung :=
  seit fassung79ab tag (Wertung.und (Wertung.ofBool beschwerdenOderMessergebnisseVorliegen) annahmeWeitreichenderBelastung)

/-- War die Person schon im Zeitpunkt der Genehmigung (der Anlage oder der betreffenden Änderung) Nachbar? Der Tag selbst zählt. -/
def nachbarImZeitpunkt (nachbarSeit zeitpunktGenehmigungOderAenderung : Datum) : Bool := Datum.le nachbarSeit zeitpunktGenehmigungOderAenderung

/-- **§ 79a Abs 3:** Der Nachbar macht glaubhaft, nicht hinreichend geschützt zu sein, und weist nach, schon im Zeitpunkt der Genehmigung der Anlage oder der betreffenden Änderung Nachbar gewesen zu sein.
    * @key 10007517/p79a/abs3 -/
def nachbarAntragZulaessig (tag : Datum) (glaubhaftNichtGeschuetzt : Wertung) (nachbarImZeitpunktDerBetreffendenGenehmigungNachgewiesen : Bool) : Option Wertung :=
  seit fassung79ab tag (Wertung.und glaubhaftNichtGeschuetzt (Wertung.ofBool nachbarImZeitpunktDerBetreffendenGenehmigungNachgewiesen))

/-- Wer ein Verfahren nach § 79 Abs 1 auslösen kann. -/
inductive Einleitung where
  | vonAmtsWegen
  | ministerantrag (antragZulaessig : Wertung)
  | nachbarantrag (antragZulaessig : Wertung)
  deriving DecidableEq, Repr

/-- **§ 79a Abs 1:** Die Behörde hat das Verfahren von Amts wegen oder auf zulässigen Antrag einzuleiten.
    * @key 10007517/p79a/abs1 -/
def verfahrenEinzuleiten (tag : Datum) : Einleitung → Option Wertung
  | e => seit fassung79ab tag
    (match e with
     | .vonAmtsWegen => .ja
     | .ministerantrag w => w
     | .nachbarantrag w => w)

/-- **§ 79a Abs 4 Satz 1:** Mit dem dem Abs 3 entsprechenden Antrag erlangt der Nachbar Parteistellung.
    * @key 10007517/p79a/abs4/satz1 -/
def parteistellungDurchAntrag (tag : Datum) (antragEingebracht : Bool) (antragZulaessig : Wertung) : Option Wertung :=
  seit fassung79ab tag (Wertung.und (Wertung.ofBool antragEingebracht) antragZulaessig)

/-- **§ 79a Abs 4 Satz 2:** Wurden auf seinen Antrag andere oder zusätzliche Auflagen vorgeschrieben, trägt der Nachbar die Kosten nach § 76 Abs 1 AVG nicht. Sonst sagt der Satz nichts.
    * @key 10007517/p79a/abs4/satz2 -/
def nachbarKostenfrei (tag : Datum) (aufSeinenAntragAuflagen : Bool) : Option Wertung :=
  seit fassung79ab tag (if aufSeinenAntragAuflagen then .ja else .offen)

/-! ## § 79b: Abfälle -/

/-- **§ 79b:** Sind die Interessen des § 77 Abs 4 (Abfälle) trotz Abfallwirtschaftskonzept und Auflagen nicht hinreichend gewahrt, sind die nötigen Auflagen vorzuschreiben, außer unverhältnismäßig.
    * @key 10007517/p79b/t1/satz1
    * @key 10007517/p79b/t1/satz2 -/
def abfallAuflagenVorzuschreiben (tag : Datum) (trotzKonzeptNichtGewahrt unverhaeltnismaessig : Wertung) : Option Wertung :=
  seit fassung79ab tag (Wertung.und trotzKonzeptNichtGewahrt (Wertung.nicht unverhaeltnismaessig))

/-! ## § 79c: Auflagen aufheben, Abweichungen zulassen -/

/-- **§ 79c Abs 1 Satz 1:** Auflagen sind aufzuheben oder abzuändern, wenn sie nicht erforderlich sind oder weniger belastende genügen.
    * @key 10007517/p79c/abs1/satz1 -/
def auflageAufheben (tag : Datum) (nichtErforderlich wenigerBelastendeGenuegen : Wertung) : Option Wertung :=
  seit fassung79c tag (Wertung.oder nichtErforderlich wenigerBelastendeGenuegen)

/-- **§ 79c Abs 2 Satz 1:** Abweichungen vom Genehmigungsbescheid sind zuzulassen, soweit die Interessen des § 74 Abs 2 nicht entgegenstehen.
    * @key 10007517/p79c/abs2/satz1 -/
def abweichungZuzulassen (tag : Datum) (schutzinteressenStehenEntgegen : Wertung) : Option Wertung :=
  seit fassung79c tag (Wertung.nicht schutzinteressenStehenEntgegen)

/-- **§ 79c Abs 1 Satz 2 und Abs 2 Satz 2:** § 77 ist sinngemäß anzuwenden, bei IPPC-Anlagen auch § 77a: Die neue Auflage oder Abweichung muss die Genehmigungsziele erfüllen.
    * @key 10007517/p79c/abs1/satz2
    * @key 10007517/p79c/abs2/satz2 -/
def neuregelungErfuellt77 (tag : Datum) (ziele : AustrianLawLean.GewO.Genehmigung77.Ziele) (ippcAnlage : Bool) (ippcAnforderungenErfuellt : Wertung) : Option Wertung :=
  seit fassung79c tag (Wertung.und ziele.erreicht (if ippcAnlage then ippcAnforderungenErfuellt else .ja))

/-- **§ 79c Abs 3 Satz 1 und 2:** Auf Antrag des Inhabers ist das Verfahren einzuleiten; ohne glaubhaft gemachte Voraussetzungen ist der Antrag zurückzuweisen.
    * @key 10007517/p79c/abs3/satz1
    * @key 10007517/p79c/abs3/satz2 -/
def antragNach79cEinleiten (tag : Datum) (antragDesInhabers : Bool) (voraussetzungenGlaubhaft : Wertung) : Option Wertung :=
  seit fassung79c tag (Wertung.und (Wertung.ofBool antragDesInhabers) voraussetzungenGlaubhaft)

/-! ## § 79d: Betriebsübernahme -/

/-- Sechs Wochen ab einem Tag (rechnerisch der letzte Tag). -/
def sechsWochenEnde (ab : Datum) : Datum := Datum.plusTage ab 42

/-- **§ 79d Abs 1:** Antrag auf Zusammenstellung der Genehmigungsbescheide binnen sechs Wochen nach der Betriebsübernahme.
    * @key 10007517/p79d/abs1/satz1
    * @key 10007517/p79d/abs1/satz3 -/
def zusammenstellungsantragRechtzeitig (tag uebernahme antrag : Datum) : Option Wertung :=
  seit fassung79dAlt tag
    (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (sechsWochenEnde uebernahme) antrag)

/-- **§ 79d Abs 1 Satz 2:** Auf Verlangen sind Kopien oder Ausdrucke der Bescheide auf Kosten des Übernehmers zu übermitteln.
    * @key 10007517/p79d/abs1/satz2 -/
def kopienAufKosten (tag : Datum) (zusammenstellungBeantragt verlangt : Bool) : Option Bool :=
  seit fassung79dAlt tag (zusammenstellungBeantragt && verlangt)

/-- **§ 79d Abs 2:** Der Antrag ist binnen sechs Wochen nach Übermittlung der Zusammenstellung oder binnen sechs Wochen nach der Betriebsübernahme möglich: eine der beiden Fristen genügt. Ohne
    Zusammenstellung zählt nur die Übernahme.
    * @key 10007517/p79d/abs2/satz1
    * @key 10007517/p79d/abs2/z1 -/
def antragNachAbs2Rechtzeitig (tag uebernahme antrag : Datum) (zusammenstellungUebermittelt : Option Datum) : Option Wertung :=
  seit fassung79dAlt tag
    (Wertung.oder
      (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (sechsWochenEnde uebernahme) antrag)
      (match zusammenstellungUebermittelt with
       | some z => AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (sechsWochenEnde z) antrag
       | none => .nein))

/-- Die Höchstfrist des § 79d Abs 2 Z 2 in Monaten am Stichtag. -/
def hoechstfristUebernahmeMonate (tag : Datum) : Nat := if Datum.le fassung79dNeu tag then 60 else 36

/-- **§ 79d Abs 2 Z 2:** Aufschub bestimmter Auflagen (§§ 77, 79, 81 Abs 1 oder Abs 2 Z 7) um höchstens fünf (bis 29. Oktober 2026 drei) Jahre, wenn frühere Einhaltung wirtschaftlich unzumutbar ist und keine
    Bedenken bestehen.
    * @key 10007517/p79d/abs2/z2 -/
def aufschubZulaessig (tag : Datum) (monate : Nat) (auflageNach77_79_81 : Bool) (zumutbarErstInFrist bedenken : Wertung) : Option Wertung :=
  seit fassung79dAlt tag
    (Wertung.und (Wertung.ofBool (auflageNach77_79_81 && decide (monate ≤ hoechstfristUebernahmeMonate tag)))
      (Wertung.und zumutbarErstInFrist (Wertung.nicht bedenken)))

/-- **§ 79d Abs 3:** Fristen nach Abs 2 Z 2 und § 79 Abs 1 zusammen höchstens fünf Jahre.
    * @key 10007517/p79d/abs3 -/
def fristenZusammenZulaessig (tag : Datum) (monate79d monate79 : Nat) : Option Bool :=
  seit fassung79dAlt tag (decide (monate79d + monate79 ≤ 60))

/-- **§ 79d Abs 4:** Ohne glaubhaft gemachte Voraussetzungen ist der Antrag zurückzuweisen.
    * @key 10007517/p79d/abs4 -/
def antragNachAbs2Zurueckzuweisen (tag : Datum) (voraussetzungenGlaubhaft : Wertung) : Option Wertung :=
  seit fassung79dAlt tag (Wertung.nicht voraussetzungenGlaubhaft)

/-- **§ 79d Abs 5:** Ist ein Antrag nach Abs 2 gestellt und noch nicht rechtskräftig erledigt, werden andere Verfahren, die dieselben Auflagen betreffen, nur so weit weitergeführt, als es zur Vermeidung einer
    Gefahr für Leben oder Gesundheit nötig ist.
    * @key 10007517/p79d/abs5 -/
def anderesVerfahrenWeiterfuehren (tag : Datum) (antragAnhaengig betrifftDieselbenAuflagen : Bool) (noetigZurGefahrenabwehr : Wertung) : Option Wertung :=
  seit fassung79dAlt tag
    (if antragAnhaengig && betrifftDieselbenAuflagen then noetigZurGefahrenabwehr else .ja)

/-! ## Sätze -/

/-- Zugezogene: nur Lebens- und Gesundheitsgefahr, oder weitreichende und verhältnismäßige Maßnahmen. -/
theorem zugezogene_nur_gefahr :
    zugunstenZugezogener ⟨2026, 1, 1⟩ .nein .nein .ja = some .nein ∧
    zugunstenZugezogener ⟨2026, 1, 1⟩ .ja .nein .nein = some .ja ∧
    zugunstenZugezogener ⟨2026, 1, 1⟩ .nein .ja .ja = some .ja := by decide

/-- Am 1. Juni 2025 zugezogen: zur Genehmigung von 2019 kein Antrag, zur Änderung von 2026 schon. -/
theorem zugezogene_kein_antrag :
    nachbarAntragZulaessig ⟨2026, 12, 25⟩ .ja (nachbarImZeitpunkt ⟨2025, 6, 1⟩ ⟨2019, 3, 4⟩) = some .nein ∧
    nachbarAntragZulaessig ⟨2026, 12, 25⟩ .ja (nachbarImZeitpunkt ⟨2025, 6, 1⟩ ⟨2026, 3, 2⟩) = some .ja ∧
    nachbarImZeitpunkt ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = true ∧ nachbarImZeitpunkt ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = false := by decide

/-- 48 Monate Aufschub: am 29. Oktober 2026 unzulässig, am 30. Oktober 2026 zulässig. -/
theorem uebernahme_fuenf_statt_drei :
    aufschubZulaessig ⟨2026, 10, 29⟩ 48 true .ja .nein = some .nein ∧
    aufschubZulaessig ⟨2026, 10, 30⟩ 48 true .ja .nein = some .ja := by decide

/-- Zusammen 60 Monate gehen, 61 nicht. -/
theorem zusammen_hoechstens_fuenf :
    fristenZusammenZulaessig ⟨2026, 11, 1⟩ 36 24 = some true ∧ fristenZusammenZulaessig ⟨2026, 11, 1⟩ 36 25 = some false := by
  decide

/-- Drei Jahre im Regelfall, fünf nur in besonders berücksichtigungswürdigen Fällen. -/
theorem drei_oder_fuenf :
    einhaltungsfristZulaessig ⟨2026, 1, 1⟩ 37 .nein .ja .nein = some .nein ∧
    einhaltungsfristZulaessig ⟨2026, 1, 1⟩ 37 .ja .ja .nein = some .ja ∧
    einhaltungsfristZulaessig ⟨2026, 1, 1⟩ 37 .offen .ja .nein = some .offen := by decide

/-! ## Grenzfälle: jede Bedingung einzeln, beide Seiten der Schwellen -/

set_option maxRecDepth 10000 in
theorem grenze_auflagen :
    let t : Datum := ⟨2010, 8, 19⟩
    let v : Datum := ⟨2010, 8, 18⟩
    auflagenVorzuschreiben t .ja .nein true = some .ja ∧
    auflagenVorzuschreiben t .ja .nein false = some .nein ∧
    auflagenVorzuschreiben t .nein .nein true = some .nein ∧
    auflagenVorzuschreiben t .ja .ja true = some .nein ∧
    auflagenVorzuschreiben v .ja .nein true = none ∧
    hoechstfristMonate .ja = some 60 ∧ hoechstfristMonate .nein = some 36 ∧ hoechstfristMonate .offen = none ∧
    einhaltungsfristZulaessig t 36 .nein .ja .nein = some .ja ∧
    einhaltungsfristZulaessig t 60 .ja .ja .nein = some .ja ∧
    einhaltungsfristZulaessig t 61 .ja .ja .nein = some .nein ∧
    einhaltungsfristZulaessig t 36 .offen .ja .nein = some .ja ∧
    einhaltungsfristZulaessig t 37 .offen .ja .nein = some .offen ∧
    einhaltungsfristZulaessig t 60 .offen .ja .nein = some .offen ∧
    einhaltungsfristZulaessig t 61 .offen .ja .nein = some .nein ∧
    einhaltungsfristZulaessig t 12 .nein .nein .nein = some .nein ∧
    einhaltungsfristZulaessig t 12 .nein .ja .ja = some .nein ∧
    einhaltungsfristZulaessig v 12 .nein .ja .nein = none ∧
    zugunstenZugezogener t .nein .ja .nein = some .nein ∧
    zugunstenZugezogener v .ja .ja .ja = none := by decide

set_option maxRecDepth 10000 in
theorem grenze_sanierung :
    let t : Datum := ⟨2010, 8, 19⟩
    let v : Datum := ⟨2010, 8, 18⟩
    sanierungskonzeptAuftragen t .ja .nein = some .ja ∧
    sanierungskonzeptAuftragen t .nein .nein = some .nein ∧
    sanierungskonzeptAuftragen t .ja .ja = some .nein ∧
    sanierungskonzeptAuftragen v .ja .nein = none ∧
    sanierungsfristImBescheid t true .ja = some .ja ∧
    sanierungsfristImBescheid t false .ja = some .nein ∧
    sanierungsfristImBescheid t true .nein = some .nein ∧
    sanierungsfristImBescheid v true .ja = none ∧
    aenderungNach81NachSanierung t true .ja = some .nein ∧
    aenderungNach81NachSanierung t false .ja = some .ja ∧
    aenderungNach81NachSanierung v false .ja = none ∧
    sanierungskonzeptNachIgl t true true .ja = some .ja ∧
    sanierungskonzeptNachIgl t false true .ja = some .nein ∧
    sanierungskonzeptNachIgl t true false .ja = some .nein ∧
    sanierungskonzeptNachIgl t true true .nein = some .nein ∧
    sanierungskonzeptNachIgl v true true .ja = none ∧
    sanierungskonzeptNachIgl ⟨2026, 12, 28⟩ false true .ja = some .nein ∧
    sanierungskonzeptNachIgl ⟨2026, 12, 29⟩ false true .ja = some .offen ∧
    sanierungskonzeptNachIgl ⟨2027, 3, 1⟩ true false .ja = some .nein ∧
    sanierungskonzeptNachIgl ⟨2027, 3, 1⟩ true true .nein = some .nein ∧
    iglSanierungsfrist t (some 3) (some 3) = some (some 3) ∧
    iglSanierungsfrist t (some 3) (some 4) = some none ∧
    iglSanierungsfrist t (some 3) none = some (some 3) ∧
    iglSanierungsfrist t none (some 4) = some (some 4) ∧
    iglSanierungsfrist t none none = some none ∧
    iglSanierungsfrist v none none = none := by decide

set_option maxRecDepth 10000 in
theorem grenze_einleitung :
    let t : Datum := ⟨2002, 8, 1⟩
    let v : Datum := ⟨2002, 7, 31⟩
    ministerDarfBeantragen t true .ja = some .ja ∧
    ministerDarfBeantragen t false .ja = some .nein ∧
    ministerDarfBeantragen t true .nein = some .nein ∧
    ministerDarfBeantragen v true .ja = none ∧
    nachbarAntragZulaessig t .ja true = some .ja ∧
    nachbarAntragZulaessig t .nein true = some .nein ∧
    nachbarAntragZulaessig v .ja true = none ∧
    verfahrenEinzuleiten t .vonAmtsWegen = some .ja ∧
    verfahrenEinzuleiten t (.ministerantrag .nein) = some .nein ∧
    verfahrenEinzuleiten t (.nachbarantrag .offen) = some .offen ∧
    verfahrenEinzuleiten v .vonAmtsWegen = none ∧
    parteistellungDurchAntrag t true .ja = some .ja ∧
    parteistellungDurchAntrag t false .ja = some .nein ∧
    parteistellungDurchAntrag t true .nein = some .nein ∧
    parteistellungDurchAntrag v true .ja = none ∧
    nachbarKostenfrei t true = some .ja ∧
    nachbarKostenfrei t false = some .offen ∧
    nachbarKostenfrei v true = none ∧
    abfallAuflagenVorzuschreiben t .ja .nein = some .ja ∧
    abfallAuflagenVorzuschreiben t .nein .nein = some .nein ∧
    abfallAuflagenVorzuschreiben t .ja .ja = some .nein ∧
    abfallAuflagenVorzuschreiben v .ja .nein = none := by decide

set_option maxRecDepth 10000 in
theorem grenze_aufhebung :
    let t : Datum := ⟨2013, 7, 12⟩
    let v : Datum := ⟨2013, 7, 11⟩
    auflageAufheben t .ja .nein = some .ja ∧
    auflageAufheben t .nein .ja = some .ja ∧
    auflageAufheben t .nein .nein = some .nein ∧
    auflageAufheben v .ja .ja = none ∧
    abweichungZuzulassen t .nein = some .ja ∧
    abweichungZuzulassen t .ja = some .nein ∧
    abweichungZuzulassen v .nein = none ∧
    neuregelungErfuellt77 t ⟨.ja, .ja⟩ false .nein = some .ja ∧
    neuregelungErfuellt77 t ⟨.ja, .ja⟩ true .nein = some .nein ∧
    neuregelungErfuellt77 t ⟨.ja, .ja⟩ true .ja = some .ja ∧
    neuregelungErfuellt77 t ⟨.nein, .ja⟩ false .ja = some .nein ∧
    neuregelungErfuellt77 v ⟨.ja, .ja⟩ false .ja = none ∧
    antragNach79cEinleiten t true .ja = some .ja ∧
    antragNach79cEinleiten t false .ja = some .nein ∧
    antragNach79cEinleiten t true .nein = some .nein ∧
    antragNach79cEinleiten v true .ja = none := by decide

set_option maxRecDepth 10000 in
theorem grenze_uebernahme :
    let t : Datum := ⟨2013, 5, 29⟩
    let v : Datum := ⟨2013, 5, 28⟩
    let u : Datum := ⟨2026, 3, 2⟩
    sechsWochenEnde u = ⟨2026, 4, 13⟩ ∧
    zusammenstellungsantragRechtzeitig t u ⟨2026, 4, 13⟩ = some .ja ∧
    zusammenstellungsantragRechtzeitig t u ⟨2026, 4, 14⟩ = some .nein ∧
    zusammenstellungsantragRechtzeitig v u u = none ∧
    kopienAufKosten t true true = some true ∧
    kopienAufKosten t false true = some false ∧
    kopienAufKosten t true false = some false ∧
    kopienAufKosten v true true = none ∧
    antragNachAbs2Rechtzeitig t u ⟨2026, 4, 13⟩ none = some .ja ∧
    antragNachAbs2Rechtzeitig t u ⟨2026, 4, 14⟩ none = some .nein ∧
    antragNachAbs2Rechtzeitig t u ⟨2026, 4, 14⟩ (some u) = some .nein ∧
    antragNachAbs2Rechtzeitig t u ⟨2026, 6, 12⟩ (some ⟨2026, 5, 1⟩) = some .ja ∧
    antragNachAbs2Rechtzeitig v u u none = none ∧
    hoechstfristUebernahmeMonate ⟨2026, 10, 29⟩ = 36 ∧ hoechstfristUebernahmeMonate ⟨2026, 10, 30⟩ = 60 ∧
    aufschubZulaessig t 36 true .ja .nein = some .ja ∧
    aufschubZulaessig t 36 false .ja .nein = some .nein ∧
    aufschubZulaessig t 36 true .nein .nein = some .nein ∧
    aufschubZulaessig t 36 true .ja .ja = some .nein ∧
    aufschubZulaessig v 12 true .ja .nein = none ∧
    fristenZusammenZulaessig v 1 1 = none ∧
    antragNachAbs2Zurueckzuweisen t .nein = some .ja ∧
    antragNachAbs2Zurueckzuweisen t .ja = some .nein ∧
    antragNachAbs2Zurueckzuweisen v .ja = none ∧
    anderesVerfahrenWeiterfuehren t true true .nein = some .nein ∧
    anderesVerfahrenWeiterfuehren t false true .nein = some .ja ∧
    anderesVerfahrenWeiterfuehren t true false .nein = some .ja ∧
    anderesVerfahrenWeiterfuehren v true true .nein = none := by decide

theorem grenze_zusammen_tag :
    fristenZusammenZulaessig ⟨2013, 5, 29⟩ 1 1 = some true := by decide

end AustrianLawLean.GewO.Nachtraeglich79
