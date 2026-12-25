import AustrianLawLean.GewO.Genehmigungspflicht74
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: Verordnungen für Anlagen, wiederkehrende Prüfung und Arbeiten außerhalb (§§ 82, 82b, 82c und 84 GewO 1994)

Eine Verordnung kann für ganze Arten von Betriebsanlagen Regeln festlegen. Wer eine genehmigte Anlage hat, muss sie regelmäßig prüfen lassen (oder selbst prüfen), ob sie noch dem Bescheid entspricht.
Außerhalb der Anlage kann die Behörde Vorkehrungen auftragen. Dieses Modul rechnet die Prüffristen, wer prüfen darf, was mit der Prüfbescheinigung geschieht und wann Ausnahmen von Verordnungen zulässig sind.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 82 (`NOR40212621`) und § 82b (`NOR40212622`) seit 29. Dezember 2018, § 82c (`NOR40281320`) seit 30. Oktober 2026, § 84 (`NOR12082347`) seit 19. März 1994. Vorfassung von § 82b (`NOR40152938`, bis 28. Dezember 2018): eine EMAS- oder ISO-14001-Prüfung höchstens drei Jahre alt genügte.
Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 82 GewO** (`NOR40212621`):
  * § 82 Abs 1 Satz 1: „Der Bundesminister für Wirtschaft, Familie und Jugend kann im Einvernehmen mit dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft durch Verordnung für genehmigungspflichtige Arten von Anlagen die nach dem Stand der Technik (§ 71a) und dem Stand der medizinischen und der sonst in Betracht kommenden Wissenschaften zum Schutz der im § 74 Abs. 2 umschriebenen Interessen und zur Vermeidung von Belastungen der Umwelt (§ 69a) sowie die zur Anpassung an neue oder geänderte BVT-Schlussfolgerungen erforderlichen näheren Vorschriften über die Bauart, die Betriebsweise, die Ausstattung oder das zulässige Ausmaß der Emissionen von Anlagen oder Anlagenteilen erlassen.“
  * § 82 Abs 1 Satz 2: „Für bereits genehmigte Anlagen sind in einer solchen Verordnung abweichende Bestimmungen oder Ausnahmen von den nicht unter den nächsten Satz fallenden Verordnungsbestimmungen festzulegen, wenn sie nach dem Stand der Technik und dem Stand der medizinischen und der sonst in Betracht kommenden Wissenschaften wegen der Unverhältnismäßigkeit zwischen dem Aufwand zur Erfüllung der betreffenden Verordnungsbestimmungen und dem dadurch erreichbaren Nutzen für die zu schützenden Interessen sachlich gerechtfertigt sind; bei IPPC-Anlagen muss jedenfalls den Vorgaben des § 77b und des § 81b Abs. 4 entsprochen werden.“
  * § 82 Abs 1 Satz 3: „Betreffen Verordnungsbestimmungen solche Maßnahmen zur Vermeidung einer Gefahr für das Leben oder die Gesundheit der im § 74 Abs. 2 Z 1 genannten Personen, wie sie ohne Regelung in der Verordnung mit Bescheid gemäß § 79 vorgeschrieben werden müssten, so dürfen in der Verordnung keine von diesen entsprechend zu bezeichnenden Verordnungsbestimmungen abweichenden Bestimmungen oder Ausnahmen festgelegt werden.“
  * § 82 Abs 2: „Weist der Inhaber einer bereits genehmigten Betriebsanlage nach, daß seine Anlage wegen der verwendeten Maschinen und Geräte, wegen ihrer Betriebsweise, wegen ihrer Ausstattung oder aus sonstigen Gründen (wie wegen besonderer örtlicher Gegebenheiten) von den in einer Verordnung gemäß Abs. 1 für bestehende Anlagen festgelegten abweichenden Bestimmungen oder Ausnahmen nicht erfaßt wird, so ist die erforderliche Anpassung der Anlage an die Verordnung mit Bescheid aufzutragen; hiebei sind Abweichungen oder Ausnahmen von der Verordnung unter den Voraussetzungen des Abs. 1 zweiter Satz festzulegen.“
  * § 82 Abs 3 Satz 1: „Von den Bestimmungen einer Verordnung gemäß Abs. 1 abweichende Maßnahmen dürfen von Amts wegen mit Bescheid aufgetragen oder auf Antrag mit Bescheid zugelassen werden, wenn hiedurch der gleiche Schutz erreicht wird.“
  * § 82 Abs 3 Satz 2: „Abweichungen von einer Verordnung gemäß Abs. 1 dürfen auf Antrag mit Bescheid ferner zugelassen werden, wenn durch geeignete Maßnahmen, wie Einrichtungen, Verfahren oder Betriebsweisen, sichergestellt ist, daß der gleiche Schutz erreicht ist, wie er bei Einhaltung einer Verordnung nach Abs. 1 ohne solche Maßnahmen zu erwarten ist.“
  * § 82 Abs 3a Satz 1: „In einer Verordnung gemäß Abs. 1 kann vorgesehen werden, dass Inhaber von Betriebsanlagen an Stelle der Erfüllung der Anforderungen nach Abs. 1 die Emissionen nach Maßgabe eines betrieblichen Reduktionsplans verringern dürfen und dass dieser Reduktionsplan der bescheidmäßigen Genehmigung durch die Behörde bedarf; wenn der Reduktionsplan erfüllt ist, muss eine gleichwertige Verringerung der Emissionen erreicht sein wie bei der Erfüllung der entsprechenden Anforderungen der Verordnung.“
  * § 82 Abs 3a Satz 2: „In der Verordnung können auch nähere Anforderungen an die Reduktionspläne sowie darüber, wie der Inhaber der Betriebsanlage die Erfüllung der vorgeschriebenen Reduktionspläne nachzuweisen hat, festgelegt werden.“
  * § 82 Abs 4: „Wird im Einzelfall durch die Einhaltung der Bestimmungen einer Verordnung gemäß Abs. 1 der mit dieser Verordnung angestrebte Schutz nicht gewährleistet, so sind zur Erreichung dieses Schutzes auch über die Bestimmungen der Verordnung hinausgehende Auflagen vorzuschreiben.“
  * § 82 Abs 5 Satz 1: „Für die Erfüllung der nicht unter Abs. 1 dritter Satz fallenden Bestimmungen einer Verordnung gemäß Abs. 1 darf auf Antrag mit Bescheid eine angemessene, höchstens fünf Jahre betragende Frist eingeräumt werden, wenn die Erfüllung dieser Verordnungsbestimmungen für den Betriebsinhaber erst innerhalb dieser Frist wirtschaftlich zumutbar ist.“
  * § 82 Abs 5 Satz 2: „Auf IPPC-Anlagen ist § 77b Abs. 3 sinngemäß anzuwenden.“
* **§ 82b GewO** (`NOR40212622`):
  * § 82b Abs 1 Satz 1: „Der Inhaber einer genehmigten Betriebsanlage hat diese regelmäßig wiederkehrend zu prüfen oder prüfen zu lassen, ob sie dem Genehmigungsbescheid und den sonst für die Anlage geltenden gewerberechtlichen Vorschriften entspricht; die Prüfung hat sich erforderlichenfalls auch darauf zu erstrecken, ob die Betriebsanlage dem Abschnitt 8a betreffend die Beherrschung der Gefahren bei schweren Unfällen unterliegt, und auch die gemäß § 356b mit anzuwendenden Bestimmungen zu umfassen.“
  * § 82b Abs 1 Satz 2: „Sofern im Genehmigungsbescheid oder in den genannten sonstigen Vorschriften nicht anderes bestimmt ist, betragen die Fristen für die wiederkehrenden Prüfungen sechs Jahre für die unter § 359b fallenden Anlagen und fünf Jahre für sonstige genehmigte Anlagen.“
  * § 82b Abs 1 Satz 3: „Über jede wiederkehrende Prüfung ist eine Prüfbescheinigung zu erstellen, der eine vollständige Dokumentation der Prüfung anzuschließen ist, aus der insbesondere der Umfang und der Inhalt der Prüfung hervorgeht; diese Dokumentation bildet einen notwendigen Bestandteil der Prüfbescheinigung.“
  * § 82b Abs 2 Satz 1: „Die wiederkehrenden Prüfungen gemäß Abs.1 sind von“
  * § 82b Abs 2 Z 1: „Akkreditierten Stellen im Rahmen des fachlichen Umfangs ihrer Akkreditierung,“
  * § 82b Abs 2 Z 2: „staatlich autorisierten Anstalten,“
  * § 82b Abs 2 Z 3: „Ziviltechnikern oder Gewerbetreibenden, jeweils im Rahmen ihrer Befugnisse,“
  * § 82b Abs 2 Z 4: „dem Inhaber der Betriebsanlage, sofern er geeignet und fachkundig ist, oder“
  * § 82b Abs 2 Z 5: „sonstigen geeigneten und fachkundigen Betriebsangehörigen“
  * § 82b Abs 2 Schlussteil Satz 1: „durchzuführen.“
  * § 82b Abs 2 Schlussteil Satz 2: „Als geeignet und fachkundig sind Personen anzusehen, wenn sie nach ihrem Bildungsgang und ihrer bisherigen Tätigkeit die für die jeweilige Prüfung notwendigen fachlichen Kenntnisse und Erfahrungen besitzen und auch die Gewähr für eine gewissenhafte Durchführung der Prüfungsarbeiten bieten.“
  * § 82b Abs 3: „Die Prüfbescheinigung ist, sofern im Genehmigungsbescheid oder in den sonst für die Anlage geltenden gewerberechtlichen Vorschriften nicht anderes bestimmt ist, vom Anlageninhaber bis zum Vorliegen der nächsten Prüfbescheinigung in der Anlage zur jederzeitigen Einsicht der Behörde aufzubewahren; er hat die Prüfbescheinigung der Behörde auf Aufforderung innerhalb der von der Behörde zu bestimmenden angemessenen Frist zu übermitteln.“
  * § 82b Abs 4 Satz 1: „Werden im Rahmen der Prüfung Mängel oder Abweichungen vom konsensgemäßen Zustand festgestellt, hat die Prüfbescheinigung entsprechende Vorschläge samt angemessenen Fristen für die Behebung der Mängel oder für die Beseitigung der Abweichungen zu enthalten.“
  * § 82b Abs 4 Satz 2: „Der Inhaber der Anlage hat in diesem Fall unverzüglich eine Ausfertigung dieser Prüfbescheinigung sowie eine diesbezügliche Darstellung der getroffenen und zu treffenden Maßnahmen der zuständigen Behörde zu übermitteln.“
  * § 82b Abs 5: „Gemäß Abs. 4 angezeigte Mängel oder Abweichungen, für die in der Prüfbescheinigung Vorschläge zur Behebung der Mängel oder zur Beseitigung der Abweichungen vom konsensgemäßen Zustand innerhalb einer angemessenen Frist enthalten sind, bilden keine Verwaltungsübertretungen im Sinne des § 366 Abs. 1 Z 3 oder gemäß § 367 Z 25, sofern die Voraussetzungen für eine Maßnahme gemäß § 360 Abs. 4 nicht vorliegen und die Behebung oder die Beseitigung innerhalb der angemessenen Frist der Behörde nachgewiesen werden.“
  * § 82b Abs 6: „Anlageninhaber, deren Betrieb in ein Register gemäß § 15 des Umweltmanagementgesetzes – UMG, BGBl. I Nr. 96/2001, in der jeweils geltenden Fassung, eingetragen ist, sind zu einer wiederkehrenden Prüfung im Sinne der Abs. 1 bis 5 nicht verpflichtet.“
* **§ 82c GewO** (`NOR40281320`):
  * § 82c: „Sofern der Inhaber einer gewerblichen Betriebsanlage auf Grundlage dieses Bundesgesetzes oder auf Grundlage gemäß diesem Bundesgesetz erlassener Verordnungen oder auf Grundlage gemäß diesem Bundesgesetz erlassener Bescheide verpflichtet ist, betreffend die Errichtung oder den Betrieb einer gewerblichen Betriebsanlage Unterlagen (beispielsweise Überprüfungsbefunde oder andere Dokumentationen) zu erstellen und an Ort und Stelle zur jederzeitigen Einsichtnahme durch die Behörde bereit zu halten, müssen diese Unterlagen nicht an Ort und Stelle bereitgehalten werden, wenn die Behörde auf amtswegiges Ersuchen diese Unterlagen vom Inhaber schriftlich übermittelt erhalten hat.“
* **§ 84 GewO** (`NOR12082347`):
  * § 84: „Werden gewerbliche Arbeiten außerhalb der Betriebsanlage (§ 74 Abs. 1) ausgeführt, so hat die Behörde erforderlichenfalls von Amts wegen dem Gewerbetreibenden die für die Ausführung dieser Arbeiten notwendigen Vorkehrungen zur Vorbeugung gegen oder zur Abstellung von Gefährdungen von Menschen oder unzumutbaren Belästigungen der Nachbarn mit Bescheid aufzutragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 nach Rechtssätzen.

VwGH, § 82b (8 Treffer, alle gelesen):
* Ra 2019/04/0124, ECLI:AT:VWGH:2022:RA2019040124.L05: »dass die Prüfbefunde bzw. die Prüfbescheinigung in der Betriebsanlage bloß vorhanden sind« – das genügt nicht; Eingabe `fuerBehoerdeVerfuegbar`.
* Ra 2020/04/0029, ECLI:AT:VWGH:2020:RA2020040029.L03: »ist § 368 GewO 1994 heranzuziehen« – Strafbarkeit, hier nicht gerechnet.
* Ra 2017/04/0048, ECLI:AT:VWGH:2017:RA2017040048.L02: »Nachbarn kommt in einem allfälligen Verfahren nach § 82b GewO 1994 somit keine Parteistellung zu.«

§§ 82, 82c und 84 wurden nicht abgefragt. Zum Beginn der ersten Prüffrist war in diesen Rechtssätzen nichts zu finden.

## Spannungen

**Wortlautfragen:**

* § 82b Abs 1 sagt nicht, wann die Frist für die erste Prüfung beginnt. Das Modell verlangt den Beginn als Eingabe; ohne frühere Prüfbescheinigung gibt es ‚offen‘.
* § 82 Abs 2 zweiter Halbsatz verweist auf die Voraussetzungen des Abs 1 zweiter Satz (Unverhältnismäßigkeit), nicht auf die Gefahr für Leben und Gesundheit nach dessen drittem Satz; das Modell lässt Gefahrenvorschriften
  auch bei Abs 2 außen vor (Lesart).

## Befunde

* **Die Prüffrist ist sechs Jahre für Anlagen im vereinfachten Verfahren (§ 359b), sonst fünf (`sechs_oder_fuenf`).**
* **Wer im Register des Umweltmanagementgesetzes steht, muss nicht wiederkehrend prüfen (`register_befreit`).**
* **Seit 30. Oktober 2026 müssen Unterlagen nicht mehr vor Ort liegen, wenn die Behörde sie auf amtswegiges Ersuchen schriftlich bekommen hat (`uebermittelt_statt_vor_ort`).**

## Annahmen

* Ob eine Person geeignet und fachkundig ist, ist eine Wertung aus Bildungsgang, Tätigkeit und Gewissenhaftigkeit.
* ‚Fünf‘ bzw. ‚sechs Jahre‘ werden vom Tag der letzten Prüfbescheinigung gerechnet (Lesart); fällt das Ende auf einen freien Tag, bleibt dieser Zeitraum offen.

## Nicht modelliert

* Die Ermächtigung selbst und die Verordnungen nach § 82 Abs 1 (nicht gelesen).
* @nicht-modelliert 10007517/p82/abs1/satz1: Ermächtigung zur Verordnung; rechnet nichts.
* @nicht-modelliert 10007517/p82/abs3a/satz2: Ermächtigt nur zu näheren Anforderungen an Reduktionspläne.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 82, 82b, 82c, 84 GewO | `sechs_oder_fuenf`, `register_befreit`, `uebermittelt_statt_vor_ort`

namespace AustrianLawLean.GewO.Pruefung82b

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Beginn der gelesenen Fassungen der §§ 82 und 82b. -/
def fassung2018 : Datum := ⟨2018, 12, 29⟩
/-- Beginn des § 82c (BGBl. I Nr. 100/2026). -/
def fassung82c : Datum := ⟨2026, 10, 30⟩
/-- Beginn der gelesenen Fassung des § 84. -/
def fassung84 : Datum := ⟨1994, 3, 19⟩

/-! ## § 82: Verordnungen und Abweichungen -/

/-- **§ 82 Abs 1 Satz 2:** Für bereits genehmigte Anlagen sind Abweichungen oder Ausnahmen festzulegen, wenn sie wegen Unverhältnismäßigkeit von Aufwand und Nutzen sachlich gerechtfertigt sind; nicht für Bestimmungen des
    Satzes 3, und bei IPPC-Anlagen nur im Rahmen der §§ 77b und 81b Abs 4.
    * @key 10007517/p82/abs1/satz2 -/
def abweichungFuerBestehendeFestzulegen (tag : Datum) (unverhaeltnismaessig : Wertung) (gefahrenbestimmungNachSatz3 ippcAnlage entspricht77bUnd81bAbs4 : Bool) : Option Wertung :=
  seit fassung2018 tag
    (if gefahrenbestimmungNachSatz3 || (ippcAnlage && !entspricht77bUnd81bAbs4) then .nein else unverhaeltnismaessig)

/-- **§ 82 Abs 1 Satz 3:** Von Bestimmungen zur Vermeidung einer Gefahr für Leben oder Gesundheit, die sonst mit Bescheid nach § 79 vorzuschreiben wären (entsprechend bezeichnet), darf die Verordnung nicht abweichen.
    * @key 10007517/p82/abs1/satz3 -/
def abweichungInVerordnungVerboten (tag : Datum) (gefahrLebenGesundheit sonstNach79vorzuschreiben bezeichnet : Bool) : Option Bool :=
  seit fassung2018 tag (gefahrLebenGesundheit && sonstNach79vorzuschreiben && bezeichnet)

/-- **§ 82 Abs 2:** Weist der Inhaber nach, dass die allgemeinen Abweichungen für seine Anlage nicht greifen, ist die Anpassung mit Bescheid aufzutragen und die Abweichung unter Abs 1 Satz 2 festzulegen.
    * @key 10007517/p82/abs2 -/
def anpassungMitBescheid (tag : Datum) (bestehendeAnlage : Bool) (vonAllgemeinenAbweichungenNichtErfasst : Wertung) : Option Wertung :=
  seit fassung2018 tag (Wertung.und (Wertung.ofBool bestehendeAnlage) vonAllgemeinenAbweichungenNichtErfasst)

/-- Wer die Abweichung nach Abs 3 veranlasst. -/
inductive Veranlasser where
  | vonAmtsWegen
  | aufAntrag
  deriving DecidableEq, Repr

/-- **§ 82 Abs 3:** Abweichende Maßnahmen von Amts wegen oder auf Antrag bei gleichem Schutz; auf Antrag auch dann, wenn geeignete Maßnahmen den gleichen Schutz sichern wie die Verordnung ohne sie.
    * @key 10007517/p82/abs3/satz1
    * @key 10007517/p82/abs3/satz2 -/
def abweichungImEinzelfall (tag : Datum) (v : Veranlasser) (gleicherSchutz : Wertung) (durchGeeigneteMassnahmenGleicherSchutz : Wertung) : Option Wertung :=
  seit fassung2018 tag
    (match v with
     | .vonAmtsWegen => gleicherSchutz
     | .aufAntrag => Wertung.oder gleicherSchutz durchGeeigneteMassnahmenGleicherSchutz)

/-- **§ 82 Abs 3a:** Ein Reduktionsplan an Stelle der Verordnungsanforderungen wirkt nur, wenn die Verordnung ihn vorsieht, die Behörde ihn genehmigt hat und er eine gleichwertige Verringerung erreicht.
    * @key 10007517/p82/abs3a/satz1 -/
def reduktionsplanErsetzt (tag : Datum) (verordnungSiehtVor behoerdlichGenehmigt : Bool) (gleichwertigeVerringerung : Wertung) : Option Wertung :=
  seit fassung2018 tag (Wertung.und (Wertung.ofBool (verordnungSiehtVor && behoerdlichGenehmigt)) gleichwertigeVerringerung)

/-- **§ 82 Abs 4:** Wird der Schutz im Einzelfall nicht erreicht, sind weitergehende Auflagen vorzuschreiben.
    * @key 10007517/p82/abs4 -/
def weitergehendeAuflagenVorzuschreiben (tag : Datum) (verordnungEingehalten : Bool) (schutzGewaehrleistet : Wertung) : Option Wertung :=
  seit fassung2018 tag (Wertung.und (Wertung.ofBool verordnungEingehalten) (Wertung.nicht schutzGewaehrleistet))

/-- **§ 82 Abs 5:** Auf Antrag eine angemessene Frist von höchstens fünf Jahren, nicht für Gefahrenbestimmungen nach Abs 1 Satz 3 und nur, wenn die Erfüllung erst innerhalb der Frist wirtschaftlich zumutbar ist. Bei
    IPPC-Anlagen gilt § 77b Abs 3 sinngemäß.
    * @key 10007517/p82/abs5/satz1
    * @key 10007517/p82/abs5/satz2 -/
def erfuellungsfristZulaessig (tag : Datum) (antrag gefahrenbestimmung : Bool) (jahre : Nat) (erstInDerFristZumutbar : Wertung) (ippcAnlage : Bool) (voraussetzungen77bAbs3 : Wertung) : Option Wertung :=
  seit fassung2018 tag
    (Wertung.und (Wertung.ofBool (antrag && !gefahrenbestimmung && decide (jahre ≤ 5)))
      (Wertung.und erstInDerFristZumutbar (if ippcAnlage then voraussetzungen77bAbs3 else .ja)))

/-! ## § 82b: wiederkehrende Prüfung -/

/-- Die Art der Anlage für die Frist. -/
inductive Anlagenart where
  /-- Anlage im vereinfachten Verfahren nach § 359b. -/
  | vereinfacht359b
  | sonstigeGenehmigte
  deriving DecidableEq, Repr

/-- **§ 82b Abs 1 Satz 2:** Ohne abweichende Bestimmung im Bescheid oder in den Vorschriften: sechs Jahre für § 359b-Anlagen, sonst fünf.
    * @key 10007517/p82b/abs1/satz2 -/
def pruefabstandJahre (tag : Datum) (a : Anlagenart) (abweichendBestimmt : Option Nat) : Option Nat :=
  seit fassung2018 tag
    (match abweichendBestimmt with
     | some j => j
     | none => match a with
       | .vereinfacht359b => 6
       | .sonstigeGenehmigte => 5)

/-- **§ 82b Abs 1 Satz 1:** Nur genehmigte Anlagen; eingetragene Register-Betriebe nach Abs 6 nicht. Die Prüfung erfasst den Genehmigungsbescheid und die sonst geltenden gewerberechtlichen Vorschriften, erforderlichenfalls
    auch Abschnitt 8a und die nach § 356b mit anzuwendenden Bestimmungen.
    * @key 10007517/p82b/abs1/satz1
    * @key 10007517/p82b/abs6 -/
def pruefpflichtig (tag : Datum) (genehmigt imUmgRegisterEingetragen : Bool) : Option Bool :=
  seit fassung2018 tag (genehmigt && !imUmgRegisterEingetragen)

/-- **§ 82b Abs 1:** Ist die nächste Prüfung am Tag `naechste` rechtzeitig? Gerechnet ab der letzten Bescheinigung; ohne frühere Bescheinigung ist der Beginn nicht geregelt. -/
def naechstePruefungRechtzeitig (tag : Datum) (letzteBescheinigung : Option Datum) (naechste : Datum) (a : Anlagenart) (abweichend : Option Nat) : Option Wertung :=
  seit fassung2018 tag
    (match letzteBescheinigung, pruefabstandJahre tag a abweichend with
     | some l, some j => rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre l j) naechste
     | _, _ => .offen)

/-- **§ 82b Abs 1 Satz 3:** Zur Prüfbescheinigung gehört die vollständige Dokumentation (Umfang und Inhalt); ohne sie ist sie unvollständig.
    * @key 10007517/p82b/abs1/satz3 -/
def bescheinigungVollstaendig (tag : Datum) (erstellt dokumentationUmfangUndInhalt : Bool) : Option Bool :=
  seit fassung2018 tag (erstellt && dokumentationUmfangUndInhalt)

/-- Wer prüft. -/
inductive Pruefer where
  | akkreditierteStelle (imUmfangDerAkkreditierung : Bool)
  | staatlichAutorisierteAnstalt
  | ziviltechnikerOderGewerbetreibender (imRahmenDerBefugnis : Bool)
  | inhaber (geeignetUndFachkundig : Wertung)
  | betriebsangehoeriger (geeignetUndFachkundig : Wertung)
  deriving DecidableEq, Repr

/-- **§ 82b Abs 2 Schlussteil Satz 2:** Geeignet und fachkundig ist, wer nach Bildungsgang und Tätigkeit die Kenntnisse und Erfahrungen besitzt und Gewähr für gewissenhafte Durchführung bietet.
    * @key 10007517/p82b/abs2/s1/satz2 -/
def geeignetUndFachkundig (kenntnisse gewaehrGewissenhaft : Wertung) : Wertung :=
  Wertung.und kenntnisse gewaehrGewissenhaft

/-- **§ 82b Abs 2:** Darf die Person die wiederkehrende Prüfung durchführen?
    * @key 10007517/p82b/abs2/satz1
    * @key 10007517/p82b/abs2/z1
    * @key 10007517/p82b/abs2/z2
    * @key 10007517/p82b/abs2/z3
    * @key 10007517/p82b/abs2/z4
    * @key 10007517/p82b/abs2/z5
    * @key 10007517/p82b/abs2/s1/satz1 -/
def darfPruefen (tag : Datum) (p : Pruefer) : Option Wertung :=
  seit fassung2018 tag
    (match p with
     | .akkreditierteStelle u => Wertung.ofBool u
     | .staatlichAutorisierteAnstalt => .ja
     | .ziviltechnikerOderGewerbetreibender b => Wertung.ofBool b
     | .inhaber g => g
     | .betriebsangehoeriger g => g)

/-- **§ 82c:** Die Pflicht, Unterlagen vor Ort zur Einsicht bereitzuhalten, entfällt, wenn die Behörde sie auf amtswegiges Ersuchen schriftlich vom Inhaber übermittelt bekommen hat.
    * @key 10007517/p82c/t1 -/
def bereithaltungVorOrtNoetig (tag : Datum) (pflichtZurBereithaltung aufAmtswegigesErsuchenSchriftlichUebermittelt : Bool) : Bool :=
  pflichtZurBereithaltung && !(Datum.le fassung82c tag && aufAmtswegigesErsuchenSchriftlichUebermittelt)

/-- **§ 82b Abs 3:** Die Bescheinigung ist in der Anlage bis zur nächsten zur jederzeitigen Einsicht aufzubewahren, sofern nichts anderes bestimmt ist; bloßes Vorhandensein, ohne dass sie der Behörde zur Verfügung
    steht, genügt nicht (VwGH). Ist anderes bestimmt, ist offen, ob das eingehalten ist. Nach § 82c muss eine auf Ersuchen übermittelte Bescheinigung nicht mehr in der Anlage liegen.
    * @key 10007517/p82b/abs3 -/
def aufbewahrungOrdnungsgemaess (tag : Datum) (inDerAnlage fuerBehoerdeVerfuegbar naechsteBescheinigungLiegtVor anderesBestimmt aufAmtswegigesErsuchenSchriftlichUebermittelt : Bool) : Option Wertung :=
  seit fassung2018 tag
    (if anderesBestimmt then .offen
     else Wertung.ofBool (naechsteBescheinigungLiegtVor || !bereithaltungVorOrtNoetig tag true aufAmtswegigesErsuchenSchriftlichUebermittelt || (inDerAnlage && fuerBehoerdeVerfuegbar)))

/-- **§ 82b Abs 3 zweiter Halbsatz:** Auf Aufforderung innerhalb der von der Behörde bestimmten angemessenen Frist übermitteln. -/
def uebermittlungRechtzeitig (tag : Datum) (aufgefordert : Bool) (fristEnde uebermittelt : Datum) : Option Wertung :=
  seit fassung2018 tag (if aufgefordert then rechtzeitigMitOderOhneVerschiebung fristEnde uebermittelt else .ja)

/-- **§ 82b Abs 4:** Bei Mängeln oder Abweichungen: Vorschläge samt angemessenen Fristen in der Bescheinigung, unverzüglich eine Ausfertigung mit Darstellung der Maßnahmen an die Behörde.
    * @key 10007517/p82b/abs4/satz1
    * @key 10007517/p82b/abs4/satz2 -/
def maengelUebermittlungOrdnungsgemaess (tag : Datum) (maengelFestgestellt vorschlaegeMitFrist darstellungDerMassnahmen : Bool) (unverzueglich : Wertung) : Option Wertung :=
  seit fassung2018 tag
    (if maengelFestgestellt then Wertung.und (Wertung.ofBool (vorschlaegeMitFrist && darstellungDerMassnahmen)) unverzueglich else .ja)

/-- **§ 82b Abs 5:** Die angezeigten Mängel sind keine Verwaltungsübertretung nach § 366 Abs 1 Z 3 oder § 367 Z 25, wenn die Voraussetzungen des § 360 Abs 4 nicht vorliegen und die Behebung in der Frist nachgewiesen wird.
    * @key 10007517/p82b/abs5 -/
def straffreiNach82b (tag : Datum) (angezeigtMitVorschlaegenUndFrist : Bool) (voraussetzungen360Abs4 behebungInDerFristNachgewiesen : Wertung) : Option Wertung :=
  seit fassung2018 tag
    (Wertung.und (Wertung.ofBool angezeigtMitVorschlaegenUndFrist) (Wertung.und (Wertung.nicht voraussetzungen360Abs4) behebungInDerFristNachgewiesen))

/-! ## § 84: Arbeiten außerhalb der Anlage -/

/-- **§ 84:** Werden Arbeiten außerhalb der Betriebsanlage ausgeführt, trägt die Behörde erforderlichenfalls von Amts wegen die nötigen Vorkehrungen gegen Gefährdungen oder unzumutbare Belästigungen auf.
    * @key 10007517/p84/t1 -/
def vorkehrungenAufzutragen (tag : Datum) (ausserhalbDerBetriebsanlage : Bool) (erforderlichGegenGefaehrdungOderBelaestigung : Wertung) : Option Wertung :=
  seit fassung84 tag (Wertung.und (Wertung.ofBool ausserhalbDerBetriebsanlage) erforderlichGegenGefaehrdungOderBelaestigung)

/-! ## Sätze -/

/-- Sechs Jahre im vereinfachten Verfahren, fünf sonst. -/
theorem sechs_oder_fuenf :
    pruefabstandJahre ⟨2026, 1, 1⟩ .vereinfacht359b none = some 6 ∧ pruefabstandJahre ⟨2026, 1, 1⟩ .sonstigeGenehmigte none = some 5 := by decide

/-- Fünf Jahre nach der letzten Bescheinigung: rechtzeitig; ein Tag nach dem freien Zeitraum: nicht. -/
theorem fuenf_jahre_genau :
    naechstePruefungRechtzeitig ⟨2026, 3, 2⟩ (some ⟨2021, 3, 2⟩) ⟨2026, 3, 2⟩ .sonstigeGenehmigte none = some .ja ∧
    naechstePruefungRechtzeitig ⟨2026, 3, 9⟩ (some ⟨2021, 3, 2⟩) ⟨2026, 3, 9⟩ .sonstigeGenehmigte none = some .nein ∧
    naechstePruefungRechtzeitig ⟨2026, 3, 2⟩ none ⟨2026, 3, 2⟩ .sonstigeGenehmigte none = some .offen := by decide

/-- Eingetragene Betriebe prüfen nicht wiederkehrend. -/
theorem register_befreit : pruefpflichtig ⟨2026, 1, 1⟩ true true = some false ∧ pruefpflichtig ⟨2026, 1, 1⟩ true false = some true := by decide

/-- Übermittelte Unterlagen ersetzen die Bereithaltung vor Ort erst seit dem 30. Oktober 2026. -/
theorem uebermittelt_statt_vor_ort :
    bereithaltungVorOrtNoetig ⟨2026, 10, 30⟩ true true = false ∧ bereithaltungVorOrtNoetig ⟨2026, 10, 29⟩ true true = true := by decide

/-- Wo § 82c die Bereithaltung vor Ort aufhebt, sagt die Aufbewahrungsfrage nie ‚nicht ordnungsgemäß‘. -/
theorem aufbewahrung_widerspricht_nicht_82c (tag : Datum) (a v n o u : Bool) (h : bereithaltungVorOrtNoetig tag true u = false) :
    aufbewahrungOrdnungsgemaess tag a v n o u ≠ some .nein := by
  unfold aufbewahrungOrdnungsgemaess seit
  rw [h]
  cases n <;> cases o <;> split <;> simp [Wertung.ofBool]

/-! ## Grenzfälle: jede Bedingung einzeln, beide Seiten der Schwellen -/

set_option maxRecDepth 4000 in
theorem grenze_verordnung :
    let t : Datum := ⟨2018, 12, 29⟩
    let v : Datum := ⟨2018, 12, 28⟩
    abweichungFuerBestehendeFestzulegen t .ja false false false = some .ja ∧
    abweichungFuerBestehendeFestzulegen t .nein false false false = some .nein ∧
    abweichungFuerBestehendeFestzulegen t .ja true false false = some .nein ∧
    abweichungFuerBestehendeFestzulegen t .ja false true false = some .nein ∧
    abweichungFuerBestehendeFestzulegen t .ja false true true = some .ja ∧
    abweichungFuerBestehendeFestzulegen v .ja false false false = none ∧
    abweichungInVerordnungVerboten t true true true = some true ∧
    abweichungInVerordnungVerboten t false true true = some false ∧
    abweichungInVerordnungVerboten t true false true = some false ∧
    abweichungInVerordnungVerboten t true true false = some false ∧
    abweichungInVerordnungVerboten v true true true = none ∧
    anpassungMitBescheid t true .ja = some .ja ∧
    anpassungMitBescheid t false .ja = some .nein ∧
    anpassungMitBescheid t true .nein = some .nein ∧
    anpassungMitBescheid v true .ja = none ∧
    abweichungImEinzelfall t .vonAmtsWegen .ja .nein = some .ja ∧
    abweichungImEinzelfall t .vonAmtsWegen .nein .ja = some .nein ∧
    abweichungImEinzelfall t .aufAntrag .nein .ja = some .ja ∧
    abweichungImEinzelfall t .aufAntrag .ja .nein = some .ja ∧
    abweichungImEinzelfall t .aufAntrag .nein .nein = some .nein ∧
    abweichungImEinzelfall v .aufAntrag .ja .ja = none ∧
    reduktionsplanErsetzt t true true .ja = some .ja ∧
    reduktionsplanErsetzt t false true .ja = some .nein ∧
    reduktionsplanErsetzt t true false .ja = some .nein ∧
    reduktionsplanErsetzt t true true .nein = some .nein ∧
    reduktionsplanErsetzt v true true .ja = none ∧
    weitergehendeAuflagenVorzuschreiben t true .nein = some .ja ∧
    weitergehendeAuflagenVorzuschreiben t true .ja = some .nein ∧
    weitergehendeAuflagenVorzuschreiben t false .nein = some .nein ∧
    weitergehendeAuflagenVorzuschreiben v true .nein = none ∧
    erfuellungsfristZulaessig t true false 5 .ja false .nein = some .ja ∧
    erfuellungsfristZulaessig t true false 6 .ja false .nein = some .nein ∧
    erfuellungsfristZulaessig t false false 5 .ja false .ja = some .nein ∧
    erfuellungsfristZulaessig t true true 5 .ja false .ja = some .nein ∧
    erfuellungsfristZulaessig t true false 5 .nein false .ja = some .nein ∧
    erfuellungsfristZulaessig t true false 5 .ja true .nein = some .nein ∧
    erfuellungsfristZulaessig t true false 5 .ja true .ja = some .ja ∧
    erfuellungsfristZulaessig v true false 5 .ja false .ja = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_pruefer :
    let t : Datum := ⟨2018, 12, 29⟩
    let v : Datum := ⟨2018, 12, 28⟩
    geeignetUndFachkundig .ja .ja = .ja ∧
    geeignetUndFachkundig .nein .ja = .nein ∧
    geeignetUndFachkundig .ja .nein = .nein ∧
    darfPruefen t (.akkreditierteStelle true) = some .ja ∧
    darfPruefen t (.akkreditierteStelle false) = some .nein ∧
    darfPruefen t .staatlichAutorisierteAnstalt = some .ja ∧
    darfPruefen t (.ziviltechnikerOderGewerbetreibender true) = some .ja ∧
    darfPruefen t (.ziviltechnikerOderGewerbetreibender false) = some .nein ∧
    darfPruefen t (.inhaber .nein) = some .nein ∧
    darfPruefen t (.betriebsangehoeriger .ja) = some .ja ∧
    darfPruefen v .staatlichAutorisierteAnstalt = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_bescheinigung :
    let t : Datum := ⟨2018, 12, 29⟩
    let v : Datum := ⟨2018, 12, 28⟩
    let e : Datum := ⟨2026, 3, 2⟩
    pruefabstandJahre t .vereinfacht359b (some 2) = some 2 ∧
    pruefabstandJahre v .vereinfacht359b none = none ∧
    pruefpflichtig t false false = some false ∧
    pruefpflichtig v true false = none ∧
    naechstePruefungRechtzeitig v (some e) e .sonstigeGenehmigte none = none ∧
    bescheinigungVollstaendig t true true = some true ∧
    bescheinigungVollstaendig t false true = some false ∧
    bescheinigungVollstaendig t true false = some false ∧
    bescheinigungVollstaendig v true true = none ∧
    aufbewahrungOrdnungsgemaess t true true false false false = some .ja ∧
    aufbewahrungOrdnungsgemaess t false true false false false = some .nein ∧
    aufbewahrungOrdnungsgemaess t true false false false false = some .nein ∧
    aufbewahrungOrdnungsgemaess t false false true false false = some .ja ∧
    aufbewahrungOrdnungsgemaess t false false false true false = some .offen ∧
    aufbewahrungOrdnungsgemaess ⟨2026, 10, 30⟩ false false false false true = some .ja ∧
    aufbewahrungOrdnungsgemaess ⟨2026, 10, 29⟩ false false false false true = some .nein ∧
    aufbewahrungOrdnungsgemaess v true true false false false = none ∧
    uebermittlungRechtzeitig t true e e = some .ja ∧
    uebermittlungRechtzeitig t true e ⟨2026, 3, 3⟩ = some .nein ∧
    uebermittlungRechtzeitig t false e ⟨2026, 3, 3⟩ = some .ja ∧
    uebermittlungRechtzeitig v true e e = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_maengel :
    let t : Datum := ⟨2018, 12, 29⟩
    let v : Datum := ⟨2018, 12, 28⟩
    maengelUebermittlungOrdnungsgemaess t true true true .ja = some .ja ∧
    maengelUebermittlungOrdnungsgemaess t true false true .ja = some .nein ∧
    maengelUebermittlungOrdnungsgemaess t true true false .ja = some .nein ∧
    maengelUebermittlungOrdnungsgemaess t true true true .nein = some .nein ∧
    maengelUebermittlungOrdnungsgemaess t false false false .nein = some .ja ∧
    maengelUebermittlungOrdnungsgemaess v true true true .ja = none ∧
    straffreiNach82b t true .nein .ja = some .ja ∧
    straffreiNach82b t false .nein .ja = some .nein ∧
    straffreiNach82b t true .ja .ja = some .nein ∧
    straffreiNach82b t true .nein .nein = some .nein ∧
    straffreiNach82b v true .nein .ja = none ∧
    vorkehrungenAufzutragen ⟨1994, 3, 19⟩ true .ja = some .ja ∧
    vorkehrungenAufzutragen ⟨1994, 3, 19⟩ false .ja = some .nein ∧
    vorkehrungenAufzutragen ⟨1994, 3, 19⟩ true .nein = some .nein ∧
    vorkehrungenAufzutragen ⟨1994, 3, 18⟩ true .ja = none ∧
    bereithaltungVorOrtNoetig ⟨2026, 10, 30⟩ false false = false ∧
    bereithaltungVorOrtNoetig ⟨2026, 10, 30⟩ true false = true := by decide

end AustrianLawLean.GewO.Pruefung82b
