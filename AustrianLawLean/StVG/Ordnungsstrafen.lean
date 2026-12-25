import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Briefverkehr

/-!
# Die Ordnungsstrafen (§§ 109 bis 115 und 117 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 109 (`NOR40281226`, seit 1. November 2026), § 110 (`NOR40106138`, seit 18. Juni 2009), § 111 (`NOR12028273`, seit 1. Jänner 1970), § 112 (`NOR40281227`, seit 1. November 2026), § 113 (`NOR40059310`, seit 1. Jänner 2005), § 114 (`NOR40281228`, seit 1. November 2026), § 115 (`NOR12028277`, seit 1. Jänner 1970), § 117 (`NOR12028279`, seit 1. Jänner 1970).
Frühere gelesene Stände: §§ 109, 112 und 114 jeweils `NOR12037133`, `NOR12037134` und `NOR12037136` (1. Jänner 1994 bis 31. Oktober 2026).
§ 114 sah bis 31. Oktober 2026 einen Hausarrest bis zu vier Wochen vor. Der Ordnungsstrafe Hausarrest hat nichts mit dem elektronisch überwachten Hausarrest (§§ 156b ff, Modul `StVG.Hausarrest`) zu tun.

Zitate:
* **§ 109 StVG:**
  * § 109 Satz 1: „Als Strafen für Ordnungswidrigkeiten kommen nur eine oder mehrere der folgenden Maßnahmen in Betracht:“
  * § 109 Z 1: „der Verweis;“
  * § 109 Z 2: „die Beschränkung oder Entziehung von Vergünstigungen;“
  * § 109 Z 3: „die Beschränkung oder Entziehung der Rechte auf Verfügung über das Hausgeld (§ 54), Fernsehempfang (§ 58), Briefverkehr (§ 87), Besuchsempfang (§ 93) oder Sprach- und Videotelefonie (§ 96a);“
  * § 109 Z 4: „die Geldbuße;“
  * § 109 Z 5: „der Hausarrest.“
* **§ 110 StVG:**
  * § 110: „Der Verweis besteht in einem nachdrücklichen Tadel, der außer im Falle einer Ordnungsstrafverfügung (§ 116a) dem Strafgefangenen vom Anstaltsleiter oder von einem von diesem beauftragten Strafvollzugsbediensteten auszusprechen ist.“
* **§ 111 StVG:**
  * § 111 Satz 1: „Vergünstigungen dürfen höchstens für die Dauer von drei Monaten beschränkt oder entzogen werden.“
  * § 111 Satz 2: „Mit dem Ablauf der Zeit der Beschränkung oder Entziehung können sie unter den sonst erforderlichen Voraussetzungen (§ 24) wieder ohne die angeordnete Beschränkung oder von neuem erworben werden.“
* **§ 112 StVG:**
  * § 112 Abs 1: „Die Strafe der Beschränkung oder zeitweiligen Entziehung des Rechtes auf Briefverkehr, Besuchsempfang oder Sprach- und Videotelefonie darf nur wegen eines Mißbrauchs dieses Rechtes verhängt werden.“
  * § 112 Abs 2 Satz 1: „Das Recht auf Fernsehempfang darf höchstens für die Dauer von acht Wochen, jenes auf Briefverkehr oder Sprach- und Videotelefonie höchstens für die Dauer von vier Wochen entzogen oder beschränkt werden.“
  * § 112 Abs 2 Satz 2: „Das Recht auf Verfügung über das Hausgeld darf höchstens für die Dauer von vier Wochen entzogen und höchstens für die Dauer von acht Wochen beschränkt werden.“
  * § 112 Abs 2 Satz 3: „Das Recht auf Besuchsempfang darf höchstens in der Weise entzogen oder beschränkt werden, daß der Strafgefangene bis zu dreimal in ununterbrochener Folge zu den sonst vorgesehenen Zeitpunkten keine oder nur bestimmte Besuche empfangen darf.“
  * § 112 Abs 3 Satz 1: „Wird das Recht eines Strafgefangenen auf Verfügung über das Hausgeld entzogen, so sind die Beträge, die ihm für die Zeit der Wirksamkeit der Entziehung als Hausgeld gutzuschreiben wären, als Rücklage gutzuschreiben.“
  * § 112 Abs 3 Satz 2: „Wird das Recht auf Verfügung über das Hausgeld nur beschränkt, so hat die Gutschreibung als Rücklage statt als Hausgeld nach Maßgabe des Ausmaßes der Beschränkung zu geschehen.“
  * § 112 Abs 4: „Das Recht auf schriftlichen Verkehr und Sprach- und Videotelefonie mit den im § 90b Abs. 4 bis 6 genannten Personen und Stellen sowie das Recht, von diesen Personen und von Vertretern der im § 90b Abs. 4 bis 6 genannten Stellen Besuche zu empfangen, bleiben von jeder Beschränkung oder Entziehung des Rechtes auf Briefverkehr, Sprach- und Videotelefonie oder Besuchsempfang unberührt.“
* **§ 113 StVG:**
  * § 113 Satz 1: „Die Geldbuße darf den Betrag von 200 Euro nicht übersteigen.“
  * § 113 Satz 2: „Sie ist vom Hausgeld in angemessenen Teilbeträgen einzubehalten.“
* **§ 114 StVG:**
  * § 114 Abs 1 Satz 1: „Die Strafe des einfachen oder strengen Hausarrestes darf nur bei Überwiegen erschwerender Umstände verhängt werden.“
  * § 114 Abs 1 Satz 2: „Der Hausarrest darf zwei Wochen nicht übersteigen.“
  * § 114 Abs 2 Satz 1: „Während der Zeit des Hausarrestes ist der Strafgefangene in einem besonderen Einzelraum anzuhalten; bei Strafgefangenen, die in Einzelhaft angehalten werden, kann in leichteren Fällen im Straferkenntnis angeordnet werden, daß sie den Hausarrest in ihrem gewöhnlichen Haftraum zu verbüßen haben.“
  * § 114 Abs 2 Satz 2: „Der Strafgefangene entbehrt während dieser Anhaltung die im § 109 Z 3 genannten Rechte und die ihm gewährten Vergünstigungen, soweit nicht einzelne dieser Rechte oder Vergünstigungen zur Erreichung des erzieherischen Strafzweckes im Straferkenntnis ausdrücklich aufrechterhalten werden.“
  * § 114 Abs 2 Satz 3: „Beim Aufenthalt im Freien ist der Strafgefangene von anderen getrennt zu halten.“
  * § 114 Abs 2 Satz 4: „Der Strafgefangene darf nur mit Arbeiten beschäftigt werden, die im Haftraum verrichtet werden können.“
  * § 114 Abs 3 Satz 1: „Wird strenger Hausarrest verhängt, so ist im Straferkenntnis für die Dauer des Hausarrestes zumindest eine der nachstehend angeführten Maßnahmen anzuordnen:“
  * § 114 Abs 3 Z 1: „Beschränkung der Zeit, in der der Haftraum künstlich beleuchtet wird;“
  * § 114 Abs 3 Z 2: „Entzug der Arbeit.“
* **§ 115 StVG:**
  * § 115 Satz 1: „Hat sich ein Strafgefangener durch eine Selbstbeschädigung oder durch eine andere Ordnungswidrigkeit vorsätzlich seiner Arbeitspflicht entzogen, so ist dem Strafgefangenen die wegen dieser Ordnungswidrigkeit im Hausarrest zugebrachte Zeit ganz oder teilweise nicht in die Strafzeit einzurechnen.“
  * § 115 Satz 2: „Hierüber hat das Vollzugsgericht auf Antrag des Anstaltsleiters zu entscheiden (§ 16 Abs. 2 Z. 6).“
* **§ 117 StVG:**
  * § 117: „Die Strafe des Hausarrestes darf nicht vollzogen werden, wenn und solange nach der Erklärung des Anstaltsarztes die Gesundheit des Strafgefangenen dadurch gefährdet würde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: RIS Justiz unter den Normen § 109 (2 Rechtssätze), § 110 bis § 112 und § 117 (0 Treffer), § 113 (2), § 114 (6) und § 115 (10). VwGH zu § 114: 9 Treffer, alle Rechtssätze gelesen; VfGH zu § 114: 1 Treffer (B178/80).

* § 114, VwGH **2006/06/0286** (`ECLI:AT:VWGH:2007:2006060286.X02`, 21. Februar 2007; nur die Rechtssätze gelesen): Der Hausarrest ist keine ‚Freiheitsstrafe‘ im Sinne des § 64 Abs 2 VStG; ein Verfahrenskostenbeitrag kommt dafür nicht in Betracht, nur bei der Geldbuße.
* § 107 und § 109, VfGH **B178/80** (Zusammenfassung gelesen): keine verfassungsrechtlichen Bedenken gegen §§ 107 Abs 1 Z 10, 109 Z 5, 114 und 121 Abs 2.
* § 111, VwGH **99/20/0261** (nur der Rechtssatz gelesen): Vergünstigungen werden nur im Ordnungsstrafverfahren entzogen.
* § 115, OGH **RS0088455** (10Os208/71 ua; nur der Rechtssatz gelesen): »§ 115 StVG ist auf den Erfolg (vorsätzliche Entziehung der Arbeitspflicht) abgestellt, weshalb die Nichteinrechnung der im Hausarrest zugebrachten Zeit nur in Betracht kommt, wenn sich ein Strafgefangener seiner Arbeitspflicht entzogen hat, sohin dann nicht, wenn er nur einen mißglückten Fluchtversuch unternommen hat oder wenn der Strafgefangene nicht arbeitsfähig ist (§ 44 Abs 1 StVG) oder wenn ein an sich arbeitsfähiger Strafgefangener wegen Mangel an Arbeit nicht beschäftigt werden kann. Nachweis eines besonders gearteten Vorsatzes, nämlich jenes, sich durch die Flucht gerade (auch) der Arbeitspflicht zu entziehen, ist nicht erforderlich.«
* § 115, OGH **RS0088421** (9Os137/86; Volltext gelesen): »Die Nichteinrechnung kommt nur dann in Betracht, wenn sich der Strafgefangene einer ihn im Tatzeitpunkt tatsächlich treffenden (speziellen) Arbeitspflicht vorsätzlich entzogen hat, er mithin im Zeitpunkt der Begehung der Ordnungswidrigkeit zur Arbeit eingeteilt war.«
* § 115, OGH **RS0088447** (15Os153/87; Volltext geholt, nur der Rechtssatz ausgewertet): Die Nichteinrechnung ist als Verschärfung des Hausarrests eine Ordnungsstrafe und nur während jener Strafzeit anzuordnen, in deren Verlauf die Ordnungswidrigkeit begangen wurde; das rechnet das Modell nicht.
* § 114, OGH **RS0087303** (9Os77/76 ua; nur der Rechtssatz gelesen): Die Zeit des Hausarrestes ist Strafzeit, solange nicht die Nichteinrechnung nach § 115 angesprochen wurde.
* § 109, OGH **RS0082328** (11Os171/75; nur der Rechtssatz gelesen): betrifft den Kostenbeitrag nach früheren Regeln; für §§ 109 bis 117 nicht einschlägig.
* § 113, OGH **RS0087536** (4Ob529/80; nur der Rechtssatz gelesen): zum früheren Höchstbetrag in Schilling; nicht einschlägig.
* § 113, OGH **RS0099293** (13Os80/96): betrifft die Vollzugsuntauglichkeit in der Untersuchungshaft; nicht einschlägig.
* § 114, OGH **RS0053111** (9Os77/76 ua; nur der Rechtssatz gelesen): Der Grundsatz der Spezialität bei Auslieferung verbietet auch die Abstrafung wegen einer nicht ausgelieferten Ordnungswidrigkeit; nicht modelliert.
* § 114, OGH **RS0088435** (11Os7/90; nur der Rechtssatz gelesen): ohne eigenen Satz, nicht ausgewertet.
* § 115, OGH **RS0087489**, **RS0087302**, **RS0088470**, **RS0088468**, **RS0088431** (nur die Rechtssätze gelesen): Zuständigkeit, mehrere Strafurteile, misslungene Flucht, Wiederergreifung und Anrechnung der Absonderung; nur der Erfolgsgedanke ist in `nichtEinrechnung` berücksichtigt.
* § 114 Abs 2 und § 109, OLG Wien **RW0000752** (22Bs120/12a; Volltext geholt, nur der Rechtssatz ausgewertet): Die Nichteinrechnung nach § 115 ist keine zweite Bestrafung im Sinne des Art 4 des 7. ZPEMRK.

## Spannungen

**Formulierungsfragen ohne erkennbare Folge:**
* § 112 Abs 2 Satz 3 nennt für den Besuch keine Wochen, sondern ‚bis zu dreimal in ununterbrochener Folge‘.
* § 114 Abs 2 Satz 2 gilt für einfachen und strengen Hausarrest; bis 31. Oktober 2026 war das Aufrechterhalten nur beim einfachen möglich.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **§ 112 Abs 4 und der Hausarrest.** § 112 Abs 4 schützt den Verkehr mit den Stellen der §§ 90b Abs 4 bis 6 vor jeder Beschränkung oder Entziehung der Rechte auf Briefverkehr, Telefonie und Besuch; § 114 Abs 2 entzieht während des Hausarrestes die in § 109 Z 3 genannten Rechte, ohne diese Ausnahme zu nennen. Ob der Schutz auch dort gilt, ist offen (`bleibtUnberuehrtImHausarrest`).

## Befunde

* **Höchstmaße (`stvgOrdnungsstrafenHoechstmasse`):** Geldbuße bis 200 Euro, Fernsehempfang bis acht, Briefverkehr und Telefonie bis vier Wochen, Besuche bis dreimal in Folge, Vergünstigungen bis drei Monate.
* **Hausarrest halbiert (`stvgHausarrestDauer`):** Seit 1. November 2026 höchstens zwei statt vier Wochen. Für ältere Taten, über die nun entschieden wird, hängt das an der Günstigkeitsfrage des § 1 Abs 2 VStG.
* **Kontakt zu Rechtsbeistand und Ämtern bleibt (`stvgGeschuetzteKontakte`):** Brief, Besuch und seit 1. November 2026 auch Telefonie mit diesen Stellen bleiben von Entziehungsstrafen unberührt.
* **Rechtsentzug nur bei Missbrauch (`stvgRechtsentzugMissbrauch`):** Bei Brief, Besuch und Telefonie nur wegen Missbrauchs gerade dieses Rechtes.

**Annahmen:** Die Anwendung der allgemeinen Bestimmungen des VStG (§ 107 Abs 4), auch des § 1 Abs 2, auf die Ordnungsstrafen ist eine Lesart. ‚Überwiegen erschwerender Umstände‘, ‚Missbrauch dieses Rechtes‘, die Günstigkeit in der Gesamtauswirkung und die Gefährdung der Gesundheit sind Wertungen. Die Dauer in Monaten und Tagen wird als gegeben genommen. Beim Katalog des § 109 ist der Tag die Begehung der Tat (eine neue Strafart wie die Entziehung der Videotelefonie wirkt nicht zurück).

## Nicht modelliert

* @nicht-modelliert p111/t1/satz2: Nach Ablauf können Vergünstigungen wieder erworben werden (§ 24); kein eigenes Merkmal.
* @nicht-modelliert p113/t1/satz2: Einbehalt der Geldbuße in angemessenen Teilbeträgen vom Hausgeld.
* @nicht-modelliert p114/abs2/satz3: Trennung beim Aufenthalt im Freien.
* Die Zuständigkeit des Vollzugsgerichts für die Nichteinrechnung (§ 16 Abs 2 Z 6) und die Verfahren dazu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 109 bis 115 und 117 StVG (Ordnungsstrafen, Höchstmaße, Hausarrest als Ordnungsstrafe) | `stvgOrdnungsstrafenHoechstmasse`, `stvgHausarrestDauer`, `stvgGeschuetzteKontakte`, `stvgRechtsentzugMissbrauch`, `stvgOrdnungsstrafenStichtage`, `stvgOrdnungsstrafenGrenzfaelle`

namespace AustrianLawLean.StVG.Ordnungsstrafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung (fassungAb novelle2026)
open AustrianLawLean.StVG.Briefverkehr (Gruppe)

def standP109 : Datum := ⟨1994, 1, 1⟩
def standP110 : Datum := ⟨2009, 6, 18⟩
def standP113 : Datum := ⟨2005, 1, 1⟩

/-- Die Rechte des § 109 Z 3 (Telefonie getrennt nach Sprache und Video). -/
inductive Recht where
  | hausgeld
  | fernsehempfang
  | briefverkehr
  | besuchsempfang
  | telefongespraeche
  | videotelefonie
  deriving DecidableEq, Repr

/-- Die Strafarten des § 109. -/
inductive Strafart where
  | verweis
  | verguenstigungen
  | rechtsentzug (recht : Recht)
  | geldbusse
  | hausarrest
  | andere
  deriving DecidableEq, Repr

/-! ## § 109 und § 110 -/

/-- § 109: Nur die genannten Strafen, eine oder mehrere. `tag` ist der Tag der Tat; die Videotelefonie ist erst seit 1. November 2026 genannt.
@key p109/t1/satz1
@key p109/z1
@key p109/z2
@key p109/z3
@key p109/z4
@key p109/z5 -/
def strafeImKatalog (tag : Datum) (s : Strafart) : Option Folge :=
  (fassungAb standP109 novelle2026 tag).map fun f =>
    match s, f with
    | .andere, _ => .ausgeschlossen
    | .rechtsentzug .videotelefonie, .alt => .ausgeschlossen
    | _, _ => .nichtAusgeschlossen

/-- § 110: Den Verweis spricht der Anstaltsleiter oder ein beauftragter Bediensteter aus, außer bei einer Ordnungsstrafverfügung.
@key p110 -/
def verweisAusspruchDurch (tag : Datum) (ordnungsstrafverfuegung anstaltsleiter beauftragter : Bool) : Option Folge :=
  (fassungAb standP110 standP110 tag).map fun _ =>
    if ordnungsstrafverfuegung then .nichtGeregelt else Folge.nurWenn (Wertung.ofBool (anstaltsleiter || beauftragter))

/-! ## §§ 111 bis 113: Höchstmaße -/

/-- § 111 Satz 1: Vergünstigungen höchstens drei Monate.
@key p111/t1/satz1 -/
def verguenstigungsEntzugZulaessig (monate : Nat) : Folge := Folge.nurWenn (Wertung.ofBool (decide (monate ≤ 3)))

/-- § 112 Abs 1: Brief, Besuch und Telefonie dürfen nur wegen eines Missbrauchs dieses Rechtes entzogen oder beschränkt werden; für Hausgeld und Fernsehen gilt das nicht.
@key p112/abs1 -/
def entzugNurBeiMissbrauch (tag : Datum) (recht : Recht) (missbrauchDiesesRechts : Wertung) : Option Folge :=
  (fassungAb standP109 novelle2026 tag).map fun f =>
    match recht, f with
    | .hausgeld, _ | .fernsehempfang, _ => .nichtGeregelt
    | .videotelefonie, .alt => .nichtGeregelt
    | _, _ => Folge.nurWenn missbrauchDiesesRechts

/-- § 112 Abs 2 Satz 1 und 2: Höchstdauer in Tagen; beim Hausgeld je nachdem, ob entzogen oder nur beschränkt wird. Der Besuch ist in Satz 3 geregelt.
@key p112/abs2/satz1
@key p112/abs2/satz2 -/
def hoechstdauerEingehalten (tag : Datum) (recht : Recht) (entzug : Bool) (tage : Nat) : Option Folge :=
  (fassungAb standP109 novelle2026 tag).map fun f =>
    let hoechstens : Option Nat := match recht, f with
      | .fernsehempfang, _ => some 56
      | .briefverkehr, _ | .telefongespraeche, _ => some 28
      | .videotelefonie, .neu => some 28
      | .hausgeld, _ => some (if entzug then 28 else 56)
      | .videotelefonie, .alt | .besuchsempfang, _ => none
    match hoechstens with
    | some n => Folge.nurWenn (Wertung.ofBool (decide (tage ≤ n)))
    | none => .nichtGeregelt

/-- § 112 Abs 2 Satz 3: Besuche höchstens dreimal in ununterbrochener Folge.
@key p112/abs2/satz3 -/
def besuchsausfaelleZulaessig (anzahlInFolge : Nat) : Folge := Folge.nurWenn (Wertung.ofBool (decide (anzahlInFolge ≤ 3)))

/-- § 112 Abs 3: Bei Entziehung des Hausgeldes wird alles als Rücklage gutgeschrieben, bei Beschränkung der beschränkte Teil.
@key p112/abs3/satz1
@key p112/abs3/satz2 -/
def alsRuecklageCent (gutzuschreibenCent : Nat) (entzogen : Bool) (beschraenkterTeilCent : Nat) : Nat :=
  if entzogen then gutzuschreibenCent else min beschraenkterTeilCent gutzuschreibenCent

/-- Art des Verkehrs, den § 112 Abs 4 schützt. -/
inductive Schutzart where
  | schriftlich
  | telefonieSprachOderVideo
  | besuch
  deriving DecidableEq, Repr

/-- § 112 Abs 4: Verkehr und Besuche mit den Stellen der §§ 90b Abs 4 bis 6 (auch deren Vertretern) bleiben unberührt; die Telefonie erst seit 1. November 2026.
@key p112/abs4 -/
def bleibtUnberuehrt (tag : Datum) (verkehr : Schutzart) (gegenueber : Gruppe) : Option Folge :=
  (fassungAb standP109 novelle2026 tag).map fun f =>
    if gegenueber = .sonstige then .nichtGeregelt
    else match verkehr, f with
      | .telefonieSprachOderVideo, .alt => .nichtGeregelt
      | _, _ => .besteht

/-- § 112 Abs 4 im Hausarrest: § 114 Abs 2 Satz 2 entzieht die Rechte des § 109 Z 3, ohne die geschützten Stellen auszunehmen. Wo § 112 Abs 4 den Verkehr sonst schützt, ist deshalb offen, ob er auch im Hausarrest bleibt (siehe Spannungen).
@key p112/abs4
@key p114/abs2/satz2 -/
def bleibtUnberuehrtImHausarrest (tag : Datum) (verkehr : Schutzart) (gegenueber : Gruppe) : Option Folge :=
  (bleibtUnberuehrt tag verkehr gegenueber).map fun
    | .besteht => .offen
    | f => f

/-- § 113 Satz 1: Geldbuße höchstens 200 Euro.
@key p113/t1/satz1 -/
def geldbusseZulaessig (tag : Datum) (cent : Nat) : Option Folge :=
  (fassungAb standP113 standP113 tag).map fun _ => Folge.nurWenn (Wertung.ofBool (decide (cent ≤ 20000)))

/-! ## § 114: Hausarrest als Ordnungsstrafe -/

/-- § 114 Abs 1 Satz 1: Nur bei Überwiegen erschwerender Umstände.
@key p114/abs1/satz1 -/
def hausarrestVerhaengbar (tag : Datum) (erschwerendeUeberwiegen : Wertung) : Option Folge :=
  (fassungAb standP109 novelle2026 tag).map fun _ => Folge.nurWenn erschwerendeUeberwiegen

/-- Höchstmaß des Hausarrestes. -/
inductive Hoechstmass where
  | tage (n : Nat)
  /-- Die Günstigkeit in der Gesamtauswirkung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 114 Abs 1 Satz 2 mit § 1 Abs 2 VStG (Lesart, § 107 Abs 4): Höchstens zwei Wochen; für eine vor dem 1. November 2026 begangene Tat, über die an einem späteren Tag entschieden wird, zwei Wochen nur, wenn das neue Recht in seiner Gesamtauswirkung günstiger ist, sonst vier.
Entscheidungen vor dem 1. November 2026: vier Wochen.
@key p114/abs1/satz2 -/
def hausarrestHoechstmass (tattag entscheidungstag : Datum) (neuesRechtGuenstiger : Wertung) : Option Hoechstmass :=
  (fassungAb standP109 novelle2026 entscheidungstag).map fun
    | .alt => .tage 28
    | .neu =>
      if !Datum.lt tattag novelle2026 then .tage 14
      else match neuesRechtGuenstiger with
        | .ja => .tage 14
        | .nein => .tage 28
        | .offen => .offen

/-- Wo der Hausarrest verbüßt wird. -/
inductive Hausarrestraum where
  | besondererEinzelraum
  | gewoehnlicherHaftraum
  deriving DecidableEq, Repr

/-- § 114 Abs 2 Satz 1: Besonderer Einzelraum; bei Einzelhaft kann in leichteren Fällen angeordnet werden, dass im gewöhnlichen Haftraum verbüßt wird.
@key p114/abs2/satz1 -/
def hausarrestRaum (inEinzelhaft leichtererFall imErkenntnisAngeordnet : Bool) : Hausarrestraum :=
  if inEinzelhaft && leichtererFall && imErkenntnisAngeordnet then .gewoehnlicherHaftraum else .besondererEinzelraum

/-- § 114 Abs 2 Satz 2: Während des Hausarrestes entfallen die Rechte des § 109 Z 3 und gewährte Vergünstigungen, soweit sie nicht im Erkenntnis ausdrücklich aufrechterhalten werden;
bis 31. Oktober 2026 nur beim einfachen Hausarrest.
@key p114/abs2/satz2 -/
def rechtEntfaelltImHausarrest (tag : Datum) (strenger ausdruecklichAufrechterhalten : Bool) : Option Folge :=
  (fassungAb standP109 novelle2026 tag).map fun f =>
    let aufrecht := ausdruecklichAufrechterhalten && (f == .neu || !strenger)
    Folge.wenn (Wertung.ofBool (!aufrecht))

/-- § 114 Abs 2 Satz 4: Nur Arbeiten, die im Haftraum verrichtet werden können.
@key p114/abs2/satz4 -/
def arbeitImHausarrestZulaessig (imHaftraumVerrichtbar : Bool) : Folge := Folge.nurWenn (Wertung.ofBool imHaftraumVerrichtbar)

/-- § 114 Abs 3: Beim strengen Hausarrest ist zumindest eine der Maßnahmen anzuordnen (Licht beschränken, Arbeit entziehen).
@key p114/abs3/satz1
@key p114/abs3/z1
@key p114/abs3/z2 -/
def strengerHausarrestAnordnungGenuegt (lichtBeschraenkt arbeitEntzogen : Bool) : Folge :=
  Folge.nurWenn (Wertung.ofBool (lichtBeschraenkt || arbeitEntzogen))

/-! ## §§ 115 und 117 -/

/-- § 115 Satz 1: Wer sich vorsätzlich durch die Ordnungswidrigkeit der Arbeitspflicht tatsächlich entzogen hat (Erfolg, RS0088455), dem wird die Zeit im Hausarrest ganz oder teilweise nicht eingerechnet.
@key p115/t1/satz1 -/
def nichtEinrechnung (arbeitspflichtTatsaechlichEntzogen vorsaetzlich : Wertung) : Folge :=
  Folge.wenn (Wertung.und arbeitspflichtTatsaechlichEntzogen vorsaetzlich)

/-- § 115 Satz 2: Darüber entscheidet das Vollzugsgericht auf Antrag des Anstaltsleiters; ohne Antrag keine Entscheidung.
@key p115/t1/satz2 -/
def vollzugsgerichtEntscheidet (antragDesAnstaltsleiters : Bool) : Folge := Folge.nurWenn (Wertung.ofBool antragDesAnstaltsleiters)

/-- § 117: Der Hausarrest darf nicht vollzogen werden, solange der Anstaltsarzt eine Gesundheitsgefährdung erklärt.
@key p117 -/
def hausarrestVollziehbar (arztErklaertGefaehrdung : Wertung) : Folge := Folge.nurWenn (Wertung.nicht arztErklaertGefaehrdung)

/-! ## Sätze -/

/-- §§ 111 bis 113: Höchstmaße an den Rändern. -/
theorem stvgOrdnungsstrafenHoechstmasse :
    geldbusseZulaessig ⟨2026, 12, 23⟩ 20000 = some .nichtAusgeschlossen ∧ geldbusseZulaessig ⟨2026, 12, 23⟩ 20001 = some .ausgeschlossen
      ∧ verguenstigungsEntzugZulaessig 3 = .nichtAusgeschlossen ∧ verguenstigungsEntzugZulaessig 4 = .ausgeschlossen
      ∧ hoechstdauerEingehalten ⟨2026, 12, 23⟩ .fernsehempfang true 56 = some .nichtAusgeschlossen
      ∧ hoechstdauerEingehalten ⟨2026, 12, 23⟩ .fernsehempfang true 57 = some .ausgeschlossen
      ∧ hoechstdauerEingehalten ⟨2026, 12, 23⟩ .briefverkehr true 29 = some .ausgeschlossen
      ∧ hoechstdauerEingehalten ⟨2026, 12, 23⟩ .hausgeld true 29 = some .ausgeschlossen
      ∧ hoechstdauerEingehalten ⟨2026, 12, 23⟩ .hausgeld false 56 = some .nichtAusgeschlossen
      ∧ hoechstdauerEingehalten ⟨2026, 12, 23⟩ .besuchsempfang true 1 = some .nichtGeregelt
      ∧ hoechstdauerEingehalten ⟨2026, 10, 31⟩ .videotelefonie true 1 = some .nichtGeregelt
      ∧ besuchsausfaelleZulaessig 3 = .nichtAusgeschlossen ∧ besuchsausfaelleZulaessig 4 = .ausgeschlossen := by
  decide

/-- § 114 Abs 1: Zwei Wochen ab 1. November 2026, für ältere Taten je nach Günstigkeit. -/
theorem stvgHausarrestDauer :
    hausarrestHoechstmass ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ .offen = some (.tage 14)
      ∧ hausarrestHoechstmass ⟨2026, 10, 31⟩ ⟨2026, 12, 1⟩ .ja = some (.tage 14)
      ∧ hausarrestHoechstmass ⟨2026, 10, 31⟩ ⟨2026, 12, 1⟩ .nein = some (.tage 28)
      ∧ hausarrestHoechstmass ⟨2026, 10, 31⟩ ⟨2026, 12, 1⟩ .offen = some .offen
      ∧ hausarrestHoechstmass ⟨2026, 9, 1⟩ ⟨2026, 10, 31⟩ .ja = some (.tage 28)
      ∧ hausarrestHoechstmass ⟨1993, 1, 1⟩ ⟨1993, 12, 31⟩ .ja = none := by
  decide

/-- § 112 Abs 4: Brief und Besuch immer, Telefonie erst ab 1. November 2026. -/
theorem stvgGeschuetzteKontakte :
    bleibtUnberuehrt ⟨2026, 11, 1⟩ .telefonieSprachOderVideo .rechtsbeistand = some .besteht
      ∧ bleibtUnberuehrt ⟨2026, 10, 31⟩ .telefonieSprachOderVideo .rechtsbeistand = some .nichtGeregelt
      ∧ bleibtUnberuehrt ⟨2026, 10, 31⟩ .schriftlich .betreuungsstelle = some .besteht
      ∧ bleibtUnberuehrt ⟨2026, 12, 23⟩ .besuch .oeffentlicheStelle = some .besteht
      ∧ bleibtUnberuehrt ⟨2026, 12, 23⟩ .besuch .sonstige = some .nichtGeregelt
      ∧ bleibtUnberuehrtImHausarrest ⟨2026, 12, 23⟩ .telefonieSprachOderVideo .rechtsbeistand = some .offen
      ∧ bleibtUnberuehrtImHausarrest ⟨2026, 12, 23⟩ .besuch .sonstige = some .nichtGeregelt
      ∧ bleibtUnberuehrtImHausarrest ⟨2026, 10, 31⟩ .telefonieSprachOderVideo .rechtsbeistand = some .nichtGeregelt := by
  decide

/-- § 112 Abs 1: Der Missbrauch ist nur bei Brief, Besuch und Telefonie Voraussetzung. -/
theorem stvgRechtsentzugMissbrauch :
    entzugNurBeiMissbrauch ⟨2026, 12, 23⟩ .besuchsempfang .nein = some .ausgeschlossen
      ∧ entzugNurBeiMissbrauch ⟨2026, 12, 23⟩ .videotelefonie .ja = some .nichtAusgeschlossen
      ∧ entzugNurBeiMissbrauch ⟨2026, 10, 31⟩ .videotelefonie .ja = some .nichtGeregelt
      ∧ entzugNurBeiMissbrauch ⟨2026, 12, 23⟩ .fernsehempfang .nein = some .nichtGeregelt := by
  decide

/-- §§ 109, 110, 112 Abs 3, 114 Abs 2 und 3, 115, 117. -/
theorem stvgOrdnungsstrafenNebenregeln :
    strafeImKatalog ⟨2026, 12, 23⟩ .geldbusse = some .nichtAusgeschlossen ∧ strafeImKatalog ⟨2026, 12, 23⟩ .andere = some .ausgeschlossen
      ∧ strafeImKatalog ⟨2026, 10, 31⟩ (.rechtsentzug .videotelefonie) = some .ausgeschlossen
      ∧ strafeImKatalog ⟨2026, 11, 1⟩ (.rechtsentzug .videotelefonie) = some .nichtAusgeschlossen
      ∧ verweisAusspruchDurch ⟨2026, 12, 23⟩ false false false = some .ausgeschlossen
      ∧ verweisAusspruchDurch ⟨2026, 12, 23⟩ true false false = some .nichtGeregelt
      ∧ alsRuecklageCent 1000 true 0 = 1000 ∧ alsRuecklageCent 1000 false 400 = 400 ∧ alsRuecklageCent 1000 false 4000 = 1000
      ∧ hausarrestVerhaengbar ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen
      ∧ hausarrestRaum true true true = .gewoehnlicherHaftraum ∧ hausarrestRaum false true true = .besondererEinzelraum
      ∧ rechtEntfaelltImHausarrest ⟨2026, 10, 31⟩ true true = some .besteht
      ∧ rechtEntfaelltImHausarrest ⟨2026, 11, 1⟩ true true = some .ausgeschlossen
      ∧ rechtEntfaelltImHausarrest ⟨2026, 10, 31⟩ false true = some .ausgeschlossen
      ∧ arbeitImHausarrestZulaessig false = .ausgeschlossen ∧ strengerHausarrestAnordnungGenuegt false false = .ausgeschlossen
      ∧ nichtEinrechnung .nein .ja = .ausgeschlossen ∧ nichtEinrechnung .ja .ja = .besteht
      ∧ vollzugsgerichtEntscheidet false = .ausgeschlossen ∧ hausarrestVollziehbar .ja = .ausgeschlossen := by
  decide +kernel

/-- Stichtage: Am Tag vor dem ältesten gelesenen Stand gibt keine Funktion eine Antwort, am ersten Tag dieses Standes schon. -/
theorem stvgOrdnungsstrafenStichtage :
    (strafeImKatalog ⟨1993, 12, 31⟩ .verweis).isNone = true ∧ (strafeImKatalog ⟨1994, 1, 1⟩ .verweis).isSome = true
      ∧ (verweisAusspruchDurch ⟨2009, 6, 17⟩ true true true).isNone = true ∧ (verweisAusspruchDurch ⟨2009, 6, 18⟩ true true true).isSome = true
      ∧ (entzugNurBeiMissbrauch ⟨1993, 12, 31⟩ .hausgeld .ja).isNone = true ∧ (entzugNurBeiMissbrauch ⟨1994, 1, 1⟩ .hausgeld .ja).isSome = true
      ∧ (hoechstdauerEingehalten ⟨1993, 12, 31⟩ .hausgeld true 0).isNone = true ∧ (hoechstdauerEingehalten ⟨1994, 1, 1⟩ .hausgeld true 0).isSome = true
      ∧ (bleibtUnberuehrt ⟨1993, 12, 31⟩ .schriftlich .oeffentlicheStelle).isNone = true ∧ (bleibtUnberuehrt ⟨1994, 1, 1⟩ .schriftlich .oeffentlicheStelle).isSome = true
      ∧ (geldbusseZulaessig ⟨2004, 12, 31⟩ 0).isNone = true ∧ (geldbusseZulaessig ⟨2005, 1, 1⟩ 0).isSome = true
      ∧ (hausarrestVerhaengbar ⟨1993, 12, 31⟩ .ja).isNone = true ∧ (hausarrestVerhaengbar ⟨1994, 1, 1⟩ .ja).isSome = true
      ∧ (rechtEntfaelltImHausarrest ⟨1993, 12, 31⟩ true true).isNone = true ∧ (rechtEntfaelltImHausarrest ⟨1994, 1, 1⟩ true true).isSome = true := by
  decide +kernel

/-- Grenzfälle der Höchstdauern, der Verweisbefugnis und des strengen Hausarrests. -/
theorem stvgOrdnungsstrafenGrenzfaelle :
    verweisAusspruchDurch ⟨2027, 1, 1⟩ false true false = some .nichtAusgeschlossen
      ∧ verweisAusspruchDurch ⟨2027, 1, 1⟩ false false true = some .nichtAusgeschlossen
      ∧ hoechstdauerEingehalten ⟨2027, 1, 1⟩ .telefongespraeche true 28 = some .nichtAusgeschlossen
      ∧ hoechstdauerEingehalten ⟨2027, 1, 1⟩ .telefongespraeche true 29 = some .ausgeschlossen
      ∧ hoechstdauerEingehalten ⟨2027, 1, 1⟩ .videotelefonie true 28 = some .nichtAusgeschlossen
      ∧ hoechstdauerEingehalten ⟨2027, 1, 1⟩ .videotelefonie true 29 = some .ausgeschlossen
      ∧ hoechstdauerEingehalten ⟨2027, 1, 1⟩ .hausgeld true 28 = some .nichtAusgeschlossen
      ∧ hoechstdauerEingehalten ⟨2027, 1, 1⟩ .hausgeld true 29 = some .ausgeschlossen
      ∧ hoechstdauerEingehalten ⟨2027, 1, 1⟩ .hausgeld false 56 = some .nichtAusgeschlossen
      ∧ hoechstdauerEingehalten ⟨2027, 1, 1⟩ .hausgeld false 57 = some .ausgeschlossen
      ∧ strengerHausarrestAnordnungGenuegt true false = .nichtAusgeschlossen
      ∧ strengerHausarrestAnordnungGenuegt false true = .nichtAusgeschlossen
      ∧ hausarrestHoechstmass ⟨1994, 1, 1⟩ ⟨1994, 1, 1⟩ .ja = some (.tage 28)
      ∧ hausarrestHoechstmass ⟨1993, 1, 1⟩ ⟨1993, 12, 31⟩ .ja = none := by
  decide +kernel

end AustrianLawLean.StVG.Ordnungsstrafen
