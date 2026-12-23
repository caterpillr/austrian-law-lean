import AustrianLawLean.StVG.Geltung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafvollzug: Vollzugszwecke, Außenkontakt, Behandlung und Vergünstigungen (§§ 20 bis 24 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 20 (`NOR12028180`), § 20a (`NOR40281250`), neu seit 1. November 2026,
§ 21 (`NOR12028181`), § 22 (`NOR40281201`), seit 1. November 2026, davor `NOR40106118`, und § 24 (`NOR40281202`), davor `NOR40203096`, geändert nur die Bezeichnung des Ministeriums.

Zitate:
* **§ 20 StVG:**
  * § 20 Abs 1 Satz 1: „Der Vollzug der Freiheitsstrafen soll den Verurteilten zu einer rechtschaffenen und den Erfordernissen des Gemeinschaftslebens angepaßten Lebenseinstellung verhelfen und sie abhalten, schädlichen Neigungen nachzugehen.“
  * § 20 Abs 1 Satz 2: „Der Vollzug soll außerdem den Unwert des der Verurteilung zugrunde liegenden Verhaltens aufzeigen.“
  * § 20 Abs 2: „Zur Erreichung dieser Zwecke und zur Aufrechterhaltung der Sicherheit und Ordnung in den Anstalten zum Vollzug von Freiheitsstrafen sind die Strafgefangenen nach Maßgabe der Bestimmungen dieses Bundesgesetzes und der darauf gegründeten Vorschriften von der Außenwelt abzuschließen, sonstigen Beschränkungen ihrer Lebensführung zu unterwerfen und erzieherisch zu beeinflussen.“
  * § 20 Abs 3: „Wird eine Untersuchungshaft nur deshalb nicht verhängt oder aufrechterhalten, weil sich der Beschuldigte in Strafhaft befindet, so haben die im Vollzug der Freiheitsstrafen gegenüber dem Vollzug der Untersuchungshaft vorgesehenen Lockerungen in der Abschließung des Strafgefangenen von der Außenwelt so lange und in dem Ausmaß zu entfallen, als es der Zweck der Untersuchungshaft im Einzelfall erfordert.“
* **§ 20a StVG:**
  * § 20a Abs 1: „Die Strafvollzugsbehörden können die zur Erreichung der Zwecke des Strafvollzuges erforderlichen Maßnahmen der erzieherischen, ärztlichen und therapeutischen Betreuung sowie der beruflichen Ausbildung durch Strafvollzugsbedienstete oder, soweit notwendig,auch durch andere befugte Personen oder Stellen erbringen lassen.“
  * § 20a Abs 2: „Die Strafvollzugsbehörden sind ermächtigt, die hiezu erforderlichen (§ 38 DSG) oder unbedingt erforderlichen (§ 39 DSG) personenbezogenen Daten der Strafgefangenen den durch Vertrag oder aufgrund unmittelbarer gesetzlicher Anordnung beigezogenen Personen oder Stellen zu übermitteln, welche berechtigt sind, diese Daten zur Erbringung der Betreuungsleistungen im erforderlichen Umfang zu verarbeiten.“
* **§ 21 StVG:**
  * § 21 Abs 1: „Die Strafgefangenen dürfen, soweit in diesem Bundesgesetz nichts anderes bestimmt ist, die Anstalt zum Vollzug von Freiheitsstrafen bis zu ihrer Entlassung nicht verlassen, Außenarbeiten nur unter Aufsicht verrichten und mit Personen außerhalb der Anstalt nicht verkehren.“
  * § 21 Abs 2: „Art und Ausmaß des Verkehrs zwischen den im Strafvollzug tätigen Personen, den sonst für die Anstalt tätigen Personen sowie den Bediensteten der öffentlichen Verwaltung, Unternehmern, anderen privaten Auftraggebern (§ 45 Abs. 2) und deren Bediensteten einerseits und den Strafgefangenen anderseits haben sich nach den Zwecken des Strafvollzuges zu richten.“
* **§ 22 StVG:**
  * § 22 Abs 1 Satz 1: „Die Strafgefangenen sind mit Ruhe, Ernst und Festigkeit, gerecht sowie unter Achtung ihres Ehrgefühls und der Menschenwürde zu behandeln.“
  * § 22 Abs 1 Satz 2: „Sie sind mit … Sie … und, wenn ein einzelner Strafgefangener mit seinem Familiennamen angesprochen wird, mit … Herr … oder … Frau … und mit diesem Namen anzureden.“
  * § 22 Abs 2: „Den Strafgefangenen dürfen nur nach Maßgabe der Gesetze Beschränkungen auferlegt oder Vergünstigungen und Lockerungen des Strafvollzuges gewährt werden.“
  * § 22 Abs 3 Satz 1: „Alle im Strafvollzug außerhalb eines gerichtlichen Verfahrens ergehenden Anordnungen und Entscheidungen sind, soweit im folgenden nichts anderes bestimmt wird, ohne förmliches Verfahren und ohne Erlassung eines Bescheides zu treffen; soweit es nötig scheint, ist jedoch der wesentliche Inhalt der Anordnung oder Entscheidung im Personalakt des Strafgefangenen festzuhalten.“
  * § 22 Abs 3 Satz 2: „In den Fällen der §§ 116 und 121 ist hingegen vom Anstaltsleiter oder dem damit besonders beauftragten Strafvollzugsbediensteten ein Ermittlungsverfahren durchzuführen und ein Bescheid zu erlassen.“
  * § 22 Abs 3 Satz 3: „Alle im Strafvollzug ergehenden Anordnungen und Entscheidungen einschließlich der Bescheide, jedoch mit Ausnahme der Ordnungsstrafverfügungen (§ 116a), sind den Strafgefangenen mündlich bekanntzugeben.“
  * § 22 Abs 3 Satz 4: „Kommt es vor Bekanntgabe der Entscheidung zu einer Strafvollzugsortsänderung (§ 10), kann die Entscheidung auch schriftlich ergehen.“
  * § 22 Abs 3 Satz 5: „In diesem Fall ist sie dem Strafgefangenen zuzustellen.“
  * § 22 Abs 3 Satz 6: „Das Recht, eine schriftliche Ausfertigung der Entscheidung zu verlangen, steht den Strafgefangenen nur in den Fällen der §§ 17, 116 und 121 zu.“
  * § 22 Abs 4: „Die Strafgefangenen sind erforderlichenfalls über den Inhalt und auch über den Sinn jeder in Ansehung ihrer Person getroffenen oder bevorstehenden Maßnahme zu belehren und bei der Erfüllung ihrer Pflichten anzuleiten.“
* **§ 24 StVG:**
  * § 24 Abs 1: „Einem Strafgefangenen, der erkennen läßt, daß er an der Erreichung der Zwecke des Strafvollzuges mitwirkt, sind auf sein Ansuchen geeignete Vergünstigungen zu gewähren.“
  * § 24 Abs 2: „Als Vergünstigungen dürfen nur solche Abweichungen von der in diesem Bundesgesetz bestimmten allgemeinen Art des Strafvollzuges gestattet werden, die die Zwecke dieses Vollzuges (§ 20) nicht beeinträchtigen, insbesondere solche, die die Vorbereitung des Strafgefangenen auf ein straffreies Leben in Freiheit fördern.“
  * § 24 Abs 3 Satz 1: „Über die Gewährung, Beschränkung und Entziehung von Vergünstigungen hat unbeschadet der Bestimmungen dieses Bundesgesetzes über das Verfahren bei Ordnungswidrigkeiten und bei Beschwerden der Anstaltsleiter zu entscheiden.“
  * § 24 Abs 3 Satz 2: „Andere als die im folgenden besonders angeführten Vergünstigungen dürfen nur mit Genehmigung des Bundesministeriums für Justiz gewährt werden:“
  * § 24 Abs 3 Z 2: „Benutzung eigener Sportgeräte und -bekleidung;“
  * § 24 Abs 3 Z 3: „Benutzung eigener Fernseh- oder Radioapparate sowie sonstiger technischer Geräte;“
  * § 24 Abs 3 Z 4: „Musizieren auf eigenen Instrumenten;“
  * § 24 Abs 3 Z 5: „längere Beleuchtung des Haftraumes (§ 40 Abs. 3 letzter Satz).“
  * § 24 Abs 3a Satz 1: „Der Strafgefangene hat der Anstalt aus dem Betrieb von Vergünstigungen nach Abs. 3 Z 3 entstehende, über die einfache Lebensführung hinausgehende Kosten zu ersetzen.“
  * § 24 Abs 3a Satz 2: „Der Kostenersatz hat sich an den dafür durchschnittlich anfallenden Kosten zu orientieren und ist vom Hausgeld einzubehalten.“
  * § 24 Abs 3a Satz 3: „Zur Bestreitung des Kostenersatzes dürfen die Strafgefangenen auch Eigengeld verwenden.“
  * § 24 Abs 4: „Soweit ein Strafgefangener die ihm gewährten Vergünstigungen mißbraucht oder sonst die Voraussetzungen, unter denen sie gewährt worden sind, nachträglich wieder wegfallen, sind die Vergünstigungen zu beschränken oder zu entziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `StVG §20` (4 Treffer), `§20a`, `§22`, `§24` (Justiz: keine zu §§ 20a, 22, 24), dazu VwGH zu § 22 (39 Treffer, nur die Trefferliste gelesen) und § 24 (32 Treffer), VfGH zu § 22 (1). Die VwGH-Sätze betreffen die frühere Rechtslage (bis 2013).

* **RS0087344 (OGH):** Untersuchungshaft ist nicht Strafhaft (vgl § 20); siehe `StVG.Begriffe`.
* **VwGH 97/20/0742 und 2005/06/0345:** Auf die genannten Vergünstigungen besteht bei Vorliegen der Voraussetzungen ein Rechtsanspruch.
* **VwGH 97/20/0076 (21. Jänner 1999, ECLI:AT:VWGH:1999:1997200076.X02, Volltext gelesen):** Bei Vorliegen der Voraussetzungen besteht ein Anspruch auf die in § 24 Abs 3 besonders angeführte
  Vergünstigung. Die Ansicht, es bestehe nur ein Recht auf irgendeine geeignete Vergünstigung und nicht auf eine bestimmte, ist für diese Arten unzutreffend. Ob für nicht angeführte Arten etwas anderes gilt, ließ der
  Gerichtshof offen.
* **VwGH 92/01/0040:** »Auf die Gewährung einer Vergünstigung nach § 24 StVG besteht kein Rechtsanspruch«. Laut VwGH 97/20/0076 betraf dieses Erkenntnis eine nicht angeführte Vergünstigung (hier: Zukauf von Obst).
* **VwGH 95/20/0750 (12. September 1996) und 2008/06/0013:** Wer mit einem Ansuchen ein subjektives Recht verfolgt, bekommt in einschränkender Auslegung des § 22 Abs 3 einen Bescheid, auf Verlangen schriftlich
  ausgefertigt (Anlass: Vollzugsortsänderung nach § 10 Abs 1 Z 2, frühere Rechtslage).
* **VwGH 0813/79:** Ein Anspruch besteht nur, soweit § 20 nicht entgegensteht.
* **VwGH 99/20/0261:** Ein strafweiser Entzug außerhalb des vorgesehenen Verfahrens ist nicht rechtmäßig.
* **VwGH 89/01/0048:** Ein Ausschluss vom Paketempfang ist kein Entzug einer Vergünstigung.
* **VwGH 2009/06/0220 und 2005/06/0345:** Auch DVDs sind Zubehör technischer Geräte.

## Spannungen

### Bescheid bei einem subjektiven Recht
**Art:** Höchstgericht

**Wortlaut:** § 22 Abs 3 Satz 1 StVG: „soweit im folgenden nichts anderes bestimmt wird, ohne förmliches Verfahren und ohne Erlassung eines Bescheides zu treffen“; Satz 6: „nur in den Fällen der §§ 17, 116 und 121“ (`NOR40281201`).

**Rechtsprechung:** VwGH 95/20/0750 vom 12. September 1996, wiedergegeben in VwGH 2008/06/0013: Bei einem Ansuchen, mit dem ein subjektives Recht verfolgt wird, ist eine bescheidmäßige, auf Verlangen schriftlich auszufertigende Erledigung zu fordern (einschränkende Auslegung).

**Modell:** Ob ein subjektives Recht verfolgt wird, ist Eingabe; bei Ja geben `bescheidNoetig`, `formlos` und `ausfertigungVerlangbar` „offen“ (`stvgSubjektivesRechtOffen`). Die Entscheidungen ergingen zum Rechtszug vor 2014.

## Befunde

* **Kostenersatz nur bei Vergünstigungen der Z 3, nur über die einfache Lebensführung hinaus (`stvgKostenersatzNurTechnischeGeraete`).**
* **Ohne Ansuchen keine Vergünstigung, auch bei Mitwirkung (`stvgOhneAnsuchenKeineVerguenstigung`).**
* **Ob Ansuchen oder Anordnungen formlos erledigt werden, hängt an zwei Ausnahmen (`stvgSubjektivesRechtOffen`):** an anderen Bestimmungen und an der Rechtsprechung zum subjektiven Recht.

**Annahme:** Die durchschnittlich anfallenden Kosten und ihr Anteil der einfachen Lebensführung werden als Beträge in Cent eingegeben.

## Nicht modelliert

* Die Programmsätze der §§ 20 und 22 und die Verfahren nach §§ 116 und 121 (Pakete 3 und 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20 bis 24 StVG (Lockerungen bei Strafhaft statt Untersuchungshaft, Betreuung durch Dritte, Verlassen der Anstalt, Anordnungen und Bescheide, Vergünstigungen und Kostenersatz), OGH RS0087344 | `stvgKostenersatzNurTechnischeGeraete`, `stvgOhneAnsuchenKeineVerguenstigung`, `stvgSchriftlichNurNachOrtsaenderung`

namespace AustrianLawLean.StVG.Verguenstigungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Geltung

/-! ## §§ 20 bis 21 -/

/-- Entfallen die Lockerungen der Strafhaft? Wenn die Untersuchungshaft nur wegen der Strafhaft nicht verhängt wird, soweit und solange ihr Zweck es erfordert.
@key p20/abs3
@nicht-modelliert p20/abs1/satz1: Programmsatz zu den Zwecken des Vollzuges
@nicht-modelliert p20/abs1/satz2: Programmsatz
@nicht-modelliert p20/abs2: Grundsatz der Abschließung und Beschränkung ohne eigene Rechtsfolge -/
def lockerungenEntfallen (untersuchungshaftNurWegenStrafhaft : Bool) (zweckErfordertEs : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool untersuchungshaftNurWegenStrafhaft) zweckErfordertEs

/-- Dürfen Betreuung und Ausbildung durch diese Person erbracht werden? Durch Strafvollzugsbedienstete immer, durch andere befugte nur, soweit notwendig. `none` vor dem 1. November 2026: § 20a gab es noch nicht.
@key p20a/abs1 -/
def betreuungDurch (tag : Datum) (bediensteter andereBefugtePerson : Bool) (notwendig : Wertung) : Option Wertung :=
  match fassung standP22 tag with
  | some .neu => some (if bediensteter then .ja else Wertung.und (Wertung.ofBool andereBefugtePerson) notwendig)
  | _ => none

/-- Dürfen Daten an die beigezogene Person übermittelt werden? Wenn sie durch Vertrag oder Gesetz beigezogen ist und die Daten erforderlich (§ 38 DSG) oder unbedingt erforderlich (§ 39 DSG) sind. `none` vor dem 1. November 2026: § 20a gab es noch nicht.
@key p20a/abs2 -/
def datenAnBeigezogene (tag : Datum) (beigezogen besondereDaten : Bool) (erforderlich unbedingtErforderlich : Wertung) : Option Wertung :=
  match fassung standP22 tag with
  | some .neu => some (Wertung.und (Wertung.ofBool beigezogen) (if besondereDaten then unbedingtErforderlich else erforderlich))
  | _ => none

/-- Darf die Anstalt verlassen und mit Außenstehenden verkehrt werden? `some false` ohne gesetzliche Ausnahme; `none`, wenn eine Ausnahme greift (dann gilt deren Regel).
@key p21/abs1
@nicht-modelliert p21/abs2: Art und Ausmaß des Verkehrs richten sich nach den Vollzugszwecken (Maßstab) -/
def verlassenOderVerkehr (gesetzlicheAusnahme : Bool) : Option Bool :=
  if gesetzlicheAusnahme then none else some false

/-- Außenarbeiten: ohne Ausnahme nur unter Aufsicht. -/
def aussenarbeitZulaessig (unterAufsicht gesetzlicheAusnahme : Bool) : Option Bool :=
  if gesetzlicheAusnahme then none else some unterAufsicht

/-! ## § 22 -/

/-- Anrede: mit „Sie“; wird ein einzelner mit dem Familiennamen angesprochen, mit „Herr“ oder „Frau“ und dem Namen.
@key p22/abs1/satz2
@nicht-modelliert p22/abs1/satz1: Behandlungsgrundsatz
@nicht-modelliert p22/abs2: Beschränkungen nur nach Maßgabe der Gesetze, ohne Rechenregel
@nicht-modelliert p22/abs4: Belehrung, soweit erforderlich -/
def mitHerrOderFrau (einzelner mitFamiliennamen : Bool) : Bool := einzelner && mitFamiliennamen

/-- Art der Anordnung oder Entscheidung. -/
inductive Anordnungsart where
  /-- Entscheidung über Ordnungsstrafe nach § 116. -/
  | p116
  /-- Ordnungsstrafverfügung nach § 116a. -/
  | ordnungsstrafverfuegung
  /-- Beschwerdeentscheidung nach § 121. -/
  | p121
  /-- Entscheidung nach § 17 (gerichtlich). -/
  | p17
  /-- Jede andere im Strafvollzug ergehende. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ist ein Bescheid zu erlassen? In den Fällen der §§ 116 und 121 ja. Bei anderen Anordnungen nur, soweit „im folgenden“ (oder anderswo im Gesetz) etwas anderes bestimmt ist (`anderesBestimmt`); verfolgt das Ansuchen ein
    subjektives Recht (`subjektivesRechtVerfolgt`), verlangt VwGH 95/20/0750 einen Bescheid, der Wortlaut nicht: offen. Die Entscheidung des Gerichtes nach § 17 ist kein Bescheid. `none` bei der Ordnungsstrafverfügung:
    Sie folgt dem abgekürzten Verfahren des § 116a (schriftlich mit Mindestinhalt, nachweislich auszuhändigen; nicht in diesem Modul).
@key p22/abs3/satz2 -/
def bescheidNoetig (a : Anordnungsart) (anderesBestimmt subjektivesRechtVerfolgt : Wertung) : Option Wertung :=
  match a with
  | .p116 => some .ja
  | .p121 => some .ja
  | .p17 => some .nein
  | .ordnungsstrafverfuegung => none
  | .sonstige => some (Wertung.oder anderesBestimmt (Wertung.und subjektivesRechtVerfolgt .offen))

/-- Ist ohne förmliches Verfahren und ohne Bescheid zu entscheiden? Außerhalb eines gerichtlichen Verfahrens, soweit nichts anderes bestimmt ist; der wesentliche Inhalt ist, soweit nötig, im Personalakt festzuhalten.
    `none` bei der Ordnungsstrafverfügung (§ 116a, gesondert geregelt).
@key p22/abs3/satz1 -/
def formlos (a : Anordnungsart) (anderesBestimmt subjektivesRechtVerfolgt : Wertung) : Option Wertung :=
  match a with
  | .p17 => some .nein
  | _ => (bescheidNoetig a anderesBestimmt subjektivesRechtVerfolgt).map Wertung.nicht

/-- Mündlich bekanntzugeben sind alle, außer den Ordnungsstrafverfügungen.
@key p22/abs3/satz3 -/
def muendlichBekanntzugeben (a : Anordnungsart) : Bool := a != .ordnungsstrafverfuegung

/-- Kommt es vor der Bekanntgabe zu einer Änderung des Vollzugsortes, kann schriftlich entschieden werden; dann ist zuzustellen. Seit 1. November 2026.
@key p22/abs3/satz4
@key p22/abs3/satz5 -/
def schriftlichMitZustellung (tag : Datum) (ortsaenderungVorBekanntgabe : Bool) : Option Bool :=
  (fassung standP22 tag).map fun f => f == .neu && ortsaenderungVorBekanntgabe

/-- Kann eine schriftliche Ausfertigung verlangt werden? Nach dem Wortlaut nur in den Fällen der §§ 17, 116 und 121; verfolgt ein anderes Ansuchen ein subjektives Recht, ist nach VwGH 95/20/0750 auf Verlangen schriftlich
    auszufertigen, deshalb offen.
@key p22/abs3/satz6 -/
def ausfertigungVerlangbar (a : Anordnungsart) (subjektivesRechtVerfolgt : Wertung) : Wertung :=
  match a with
  | .p17 => .ja
  | .p116 => .ja
  | .p121 => .ja
  | .ordnungsstrafverfuegung => .nein
  | .sonstige => Wertung.und subjektivesRechtVerfolgt .offen

/-! ## § 24: Vergünstigungen -/

/-- Art der Vergünstigung. -/
inductive Verguenstigungsart where
  /-- Eigene Sportgeräte und -bekleidung (Z 2). -/
  | sport
  /-- Eigene Fernseh- oder Radioapparate und technische Geräte (Z 3). -/
  | technischeGeraete
  /-- Musizieren auf eigenen Instrumenten (Z 4). -/
  | instrument
  /-- Längere Beleuchtung des Haftraumes (Z 5). -/
  | beleuchtung
  /-- Eine nicht angeführte. -/
  | andere
  deriving DecidableEq, Repr

/-- Sind geeignete Vergünstigungen zu gewähren? Wer mitwirkt, hat ansucht; sie darf die Vollzugszwecke nicht beeinträchtigen. Auf die in § 24 Abs 3 angeführte Vergünstigung besteht dann ein Anspruch (VwGH 97/20/0076);
    die Funktion rechnet die Voraussetzungen für die jeweils beantragte Art.
@key p24/abs1
@key p24/abs2 -/
def verguenstigungZuGewaehren (wirktMit : Wertung) (angesucht : Bool) (geeignet zweckeBeeintraechtigt : Wertung) : Wertung :=
  Wertung.und (Wertung.und wirktMit (Wertung.ofBool angesucht)) (Wertung.und geeignet (Wertung.nicht zweckeBeeintraechtigt))

/-- Braucht die Gewährung die Genehmigung des Bundesministeriums? Nur bei den nicht angeführten Arten; über Gewährung, Beschränkung und Entziehung entscheidet der Anstaltsleiter.
@key p24/abs3/satz1
@key p24/abs3/satz2
@key p24/abs3/z2
@key p24/abs3/z3
@key p24/abs3/z4
@key p24/abs3/z5 -/
def genehmigungDesMinisteriumsNoetig (a : Verguenstigungsart) : Bool := a == .andere

/-- Kostenersatz aus dem Betrieb technischer Geräte (Z 3): die durchschnittlichen Kosten über die einfache Lebensführung hinaus.
@key p24/abs3a/satz1
@key p24/abs3a/satz2 -/
def kostenersatzCent (a : Verguenstigungsart) (durchschnittlicheKostenCent einfacheLebensfuehrungCent : Nat) : Nat :=
  if a = .technischeGeraete then durchschnittlicheKostenCent - einfacheLebensfuehrungCent else 0

/-- Vom Hausgeld einzubehalten; der Rest darf auch aus dem Eigengeld bestritten werden.
@key p24/abs3a/satz3 -/
def einbehaltUndRest (ersatzCent hausgeldCent : Nat) : Nat × Nat := (min ersatzCent hausgeldCent, ersatzCent - hausgeldCent)

/-- Ist die Vergünstigung zu beschränken oder zu entziehen? Bei Missbrauch oder Wegfall der Voraussetzungen, im Ausmaß davon.
@key p24/abs4 -/
def beschraenkenOderEntziehen (missbrauch voraussetzungWeggefallen : Wertung) : Wertung :=
  Wertung.oder missbrauch voraussetzungWeggefallen

/-! ## Sätze -/

/-- Ohne Ansuchen nie, ohne Mitwirkung nie, bei Beeinträchtigung der Zwecke nie. -/
theorem stvgOhneAnsuchenKeineVerguenstigung (w g z : Wertung) : verguenstigungZuGewaehren w false g z = .nein := by
  cases w <;> cases g <;> cases z <;> decide

/-- Kostenersatz nur für technische Geräte; die einfache Lebensführung bleibt frei; Hausgeld zuerst. -/
theorem stvgKostenersatzNurTechnischeGeraete :
    kostenersatzCent .technischeGeraete 500 200 = 300 ∧ kostenersatzCent .sport 500 200 = 0 ∧ kostenersatzCent .technischeGeraete 100 200 = 0
      ∧ einbehaltUndRest 300 100 = (100, 200) ∧ einbehaltUndRest 300 400 = (300, 0)
      ∧ genehmigungDesMinisteriumsNoetig .technischeGeraete = false ∧ genehmigungDesMinisteriumsNoetig .andere = true := by decide

/-- Schriftlich mit Zustellung nur nach Ortsänderung vor der Bekanntgabe und erst seit 1. November 2026. -/
theorem stvgSchriftlichNurNachOrtsaenderung :
    schriftlichMitZustellung ⟨2026, 11, 1⟩ true = some true ∧ schriftlichMitZustellung ⟨2026, 11, 1⟩ false = some false
      ∧ schriftlichMitZustellung ⟨2026, 10, 31⟩ true = some false ∧ bescheidNoetig .p116 .nein .nein = some .ja ∧ bescheidNoetig .sonstige .nein .nein = some .nein
      ∧ formlos .sonstige .nein .nein = some .ja ∧ formlos .p17 .nein .nein = some .nein ∧ formlos .ordnungsstrafverfuegung .nein .nein = none
      ∧ muendlichBekanntzugeben .ordnungsstrafverfuegung = false
      ∧ muendlichBekanntzugeben .p121 = true ∧ ausfertigungVerlangbar .sonstige .nein = .nein ∧ ausfertigungVerlangbar .p17 .nein = .ja := by decide

/-- Eine andere Bestimmung macht einen Bescheid nötig; bei einem subjektiven Recht stehen Wortlaut und Rechtsprechung nebeneinander: offen; bei §§ 116 und 121 ist der Bescheid unabhängig davon nötig. -/
theorem stvgSubjektivesRechtOffen :
    bescheidNoetig .sonstige .ja .nein = some .ja ∧ formlos .sonstige .ja .nein = some .nein
      ∧ bescheidNoetig .sonstige .nein .ja = some .offen ∧ formlos .sonstige .nein .ja = some .offen
      ∧ ausfertigungVerlangbar .sonstige .ja = .offen ∧ ausfertigungVerlangbar .sonstige .offen = .offen
      ∧ bescheidNoetig .sonstige .offen .nein = some .offen ∧ bescheidNoetig .p121 .nein .nein = some .ja
      ∧ bescheidNoetig .p17 .ja .ja = some .nein ∧ formlos .p116 .nein .nein = some .nein
      ∧ formlos .p17 .ja .ja = some .nein ∧ bescheidNoetig .ordnungsstrafverfuegung .ja .ja = none
      ∧ ausfertigungVerlangbar .ordnungsstrafverfuegung .ja = .nein := by decide

/-- Lockerungen, Betreuung durch Dritte, Verlassen, Anrede, Entzug. -/
theorem stvgVollzugsalltagBeispiele :
    lockerungenEntfallen true .ja = .ja ∧ lockerungenEntfallen false .ja = .nein ∧ betreuungDurch ⟨2026, 11, 1⟩ true false .nein = some .ja
      ∧ betreuungDurch ⟨2026, 11, 1⟩ false true .nein = some .nein ∧ betreuungDurch ⟨2026, 11, 1⟩ false false .ja = some .nein
      ∧ betreuungDurch ⟨2026, 10, 31⟩ true true .ja = none ∧ betreuungDurch ⟨2026, 11, 1⟩ false true .ja = some .ja
      ∧ datenAnBeigezogene ⟨2026, 11, 1⟩ true true .ja .nein = some .nein ∧ datenAnBeigezogene ⟨2026, 10, 31⟩ true false .ja .ja = none
      ∧ verlassenOderVerkehr false = some false ∧ verlassenOderVerkehr true = none ∧ aussenarbeitZulaessig false false = some false
      ∧ aussenarbeitZulaessig true false = some true ∧ mitHerrOderFrau true true = true ∧ mitHerrOderFrau false true = false
      ∧ beschraenkenOderEntziehen .nein .ja = .ja ∧ verguenstigungZuGewaehren .ja true .ja .nein = .ja
      ∧ verguenstigungZuGewaehren .ja true .ja .ja = .nein := by decide

/-- Die Anordnungsarten mit Bescheid und mit Ausfertigung, vollständig; Ausnahmen vom Aufsichtsgebot. -/
theorem stvgAnordnungsartenVollstaendig :
    let alle : List Anordnungsart := [.p116, .ordnungsstrafverfuegung, .p121, .p17, .sonstige]
    alle.filter (fun a => bescheidNoetig a .nein .nein = some .ja) = [.p116, .p121] ∧ alle.filter (fun a => ausfertigungVerlangbar a .nein = .ja) = [.p116, .p121, .p17]
      ∧ aussenarbeitZulaessig false true = none ∧ aussenarbeitZulaessig true true = none
      ∧ datenAnBeigezogene ⟨2026, 11, 1⟩ false false .ja .ja = some .nein
      ∧ datenAnBeigezogene ⟨2026, 11, 1⟩ true false .ja .nein = some .ja := by decide

end AustrianLawLean.StVG.Verguenstigungen
