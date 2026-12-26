import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Organzuständigkeit, Kompetenzübertragung, Freizeit und Bildungsfreistellung (§§ 113, 114, 116, 118 und 119 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 113
(`NOR40253113`), § 114 (`NOR40149309`), § 116 (`NOR12097091`), § 118 (`NOR40188841`), § 119 (`NOR12097094`); Vorfassung (historisch, bis
31. Dezember 2016): § 118 (`NOR12097093`). §§ 115, 117 und 120 stehen in `ArbVG.Betriebsrat` und
`ArbVG.Betriebsratsschutz`.

Zitate:
* **§ 113 Abs 1 ArbVG:** „Die der Arbeitnehmerschaft zustehenden Befugnisse werden, soweit nicht anderes bestimmt ist, durch Betriebsräte ausgeübt.“
* **§ 113 Abs 2 Satz 1 ArbVG:** „In Betrieben, in denen ein Betriebsausschuß errichtet ist, werden vom Betriebsausschuß folgende Befugnisse ausgeübt:“
* **§ 113 Abs 2 Z 3 ArbVG:** „Mitwirkung in wirtschaftlichen Angelegenheiten gemäß §§ 109 bis 112;“
* **§ 113 Abs 2 Z 4 ArbVG:** „Abschluß, Änderung und Aufhebung von Betriebsvereinbarungen, deren Geltungsbereich alle im Betriebsausschuß vertretenen Arbeitnehmergruppen erfaßt;“
* **§ 113 Abs 2 Z 5 Satz 1 ArbVG:** „soweit die Interessen aller im Betriebsausschuß vertretenen Arbeitnehmergruppen betroffen sind“
* **§ 113 Abs 2 Schlussteil ArbVG:** „Befugnisse in Angelegenheiten, die ausschließlich die Interessen einer im Betriebsausschuß nicht vertretenen Arbeitnehmergruppe betreffen, können vom Betriebsausschuß nicht ausgeübt werden.“
* **§ 113 Abs 3 ArbVG:** „In Betrieben, in denen ein gemeinsamer Betriebsrat (§ 40 Abs. 3) errichtet ist, werden von diesem sowohl die Befugnisse gemäß Abs. 1 als auch jene gemäß Abs. 2 ausgeübt.“
* **§ 113 Abs 4 Z 1 ArbVG:** „Mitwirkung in wirtschaftlichen Angelegenheiten gemäß §§ 110 bis 112;“
* **§ 113 Abs 4 Z 2 Satz 1 ArbVG:** „soweit sie nicht nur die Interessen der Arbeitnehmerschaft eines Betriebes berühren“
* **§ 113 Abs 5 Z 3 Satz 1 ArbVG:** „soweit die Interessen der Arbeitnehmer mehr als eines Unternehmens im Konzern betroffen sind und eine einheitliche Vorgangsweise, insbesondere durch Konzernrichtlinien, erfolgt:“
* **§ 113 Abs 5 Schlussteil Satz 2 ArbVG:** „Von der Konzernvertretung abgeschlossene Betriebsvereinbarungen sind für jene Unternehmen verbindlich, deren Leitungen der Vereinbarung beigetreten sind.“
* **§ 114 Abs 1 Satz 1 ArbVG:** „Der Betriebsrat und der Betriebsausschuß können dem Zentralbetriebsrat mit dessen Zustimmung die Ausübung ihrer Befugnisse für einzelne Fälle oder für bestimmte Angelegenheiten übertragen.“
* **§ 114 Abs 1 Satz 2 ArbVG:** „Die Übertragung kann jederzeit, hinsichtlich in Behandlung stehender Angelegenheiten jedoch nur aus wichtigem Grund, widerrufen werden.“
* **§ 114 Abs 2 Satz 1 ArbVG:** „In Angelegenheiten nach §§ 96, 96a und 97, die die Interessen der Arbeitnehmer mehr als eines Unternehmens betreffen und in denen eine einheitliche Vorgangsweise des Konzerns, insbesondere durch Konzernrichtlinien, erfolgt, kann der Zentralbetriebsrat der Konzernvertretung mit deren Zustimmung die Ausübung seiner eigenen und ihm übertragenen Befugnisse übertragen, soweit derartige Angelegenheiten nicht ohnedies gemäß § 113 Abs. 5 in die Zuständigkeit der Konzernvertretung fallen.“
* **§ 114 Abs 3 ArbVG:** „Die Konzernvertretung kann übertragene Befugnisse nur ausüben, wenn eine Kompetenzübertragung durch zumindest zwei Zentralbetriebsräte (Betriebsausschüsse, Betriebsräte) erfolgt ist.“
* **§ 114 Abs 4 ArbVG:** „Beschlüsse im Sinne der Abs. 1 und 2 sind dem Betriebsinhaber umgehend mitzuteilen und erlangen erst mit der Verständigung Rechtswirksamkeit.“
* **§ 116 ArbVG:** „Den Mitgliedern des Betriebsrates ist, unbeschadet einer Bildungsfreistellung nach § 118, die zur Erfüllung ihrer Obliegenheiten erforderliche Freizeit unter Fortzahlung des Entgeltes zu gewähren.“
* **§ 118 Abs 1 ArbVG:** „Jedes Mitglied des Betriebsrates hat Anspruch auf Freistellung von der Arbeitsleistung zur Teilnahme an Schulungs- und Bildungsveranstaltungen bis zum Höchstausmaß von drei Wochen und drei Arbeitstagen innerhalb einer Funktionsperiode unter Fortzahlung des Entgeltes; in Betrieben, in denen dauernd weniger als 20 Arbeitnehmer beschäftigt sind, hat jedes Mitglied des Betriebsrates Anspruch auf eine solche Freistellung gegen Entfall des Entgeltes.“
* **§ 118 Abs 2 ArbVG:** „Die Dauer der Freistellung kann in Ausnahmefällen bei Vorliegen eines Interesses an einer besonderen Ausbildung bis zu fünf Wochen ausgedehnt werden.“
* **§ 118 Abs 4 Satz 1 ArbVG:** „Der Betriebsrat hat den Betriebsinhaber mindestens vier Wochen vor Beginn des Zeitraumes, für den die Freistellung beabsichtigt ist, in Kenntnis zu setzen.“
* **§ 118 Abs 5 ArbVG:** „Betriebsratsmitglieder, die in der laufenden Funktionsperiode bereits nach § 119 freigestellt worden sind, haben während dieser Funktionsperiode keinen Anspruch auf Freistellung gemäß Abs. 1 und 2.“
* **§ 118 Abs 6 Satz 1 ArbVG:** „Rückt ein Ersatzmitglied des Betriebsrates in das Mandat eines Mitgliedes des Betriebsrates dauernd nach, so hat es nur insoweit einen Anspruch gemäß Abs. 1 und 2, als das ausgeschiedene Mitglied noch keine Bildungsfreistellung in Anspruch genommen hat.“
* **§ 118 Abs 6 Satz 2 ArbVG:** „Im Falle des Ausscheidens eines Betriebsratsmitglieds im Zuge einer Betriebsänderung hat das nachrückende Ersatzmitglied einen Anspruch jedenfalls in dem Ausmaß, als es dem Verhältnis der noch offenen zur gesamten Tätigkeitsdauer des Betriebsrats entspricht, sofern sich nicht nach dem ersten Satz ein größerer Anspruch ergibt.“
* **§ 119 Abs 1 Satz 1 ArbVG:** „In Betrieben mit mehr als zweihundert Arbeitnehmern ist neben der Bildungsfreistellung gemäß § 118 auf Antrag des Betriebsrates ein weiteres Betriebsratsmitglied für die Teilnahme an Schulungs- und Bildungsveranstaltungen bis zum Höchstausmaß eines Jahres gegen Entfall des Entgeltes von der Arbeitsleistung freizustellen.“
* **§ 119 Abs 2 ArbVG:** „In Dienstjahren, in die Zeiten einer Bildungsfreistellung gemäß Abs. 1 fallen, gebühren der Urlaub im vollen Ausmaß, das Urlaubsentgelt jedoch in dem Ausmaß, das dem um die Dauer einer Bildungsfreistellung verkürzten Dienstjahr entspricht.“
* **§ 119 Abs 4 ArbVG:** „Soweit sich Ansprüche eines Arbeitnehmers nach der Dauer der Dienstzeit richten, sind Zeiten einer Bildungsfreistellung gemäß Abs. 1, während der das Arbeitsverhältnis bestanden hat, auf die Dauer der Dienstzeit anzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz, Rechtssätze je Paragraf).

* **RS0121160** (`ECLI:AT:OGH0002:2006:RS0121160`, 8ObA52/06i; 2006-07-13): »ganz generell die Entsendung von Arbeitnehmervertretern ausschließlich zugewiesen ist« Einordnung: Entsendungen nur durch die in § 113 genannten Organe.
* **RS0051198** (`ECLI:AT:OGH0002:1991:RS0051198`, 9ObA63/91; 1991-05-29): »Für die Rechtswirksamkeit von Beschlüssen im Sinne des § 114 Abs 1 ArbVG genügt es, daß sie dem Betriebsinhaber "umgehend mitgeteilt werden".« Trägt `uebertragungWirksam`.
* **RS0132767** (`ECLI:AT:OGH0002:2018:RS0132767`, 9ObA72/18f; 2018-10-30): »Die Ausübung der Betriebsratstätigkeit hat unentgeltlich zu erfolgen.« Einordnung: kein Ausgleich für Mandatstätigkeit außerhalb der Arbeitszeit (selber Rechtssatz); `freizeit` rechnet nur die Entgeltfortzahlung in der Arbeitszeit.
* **RS0051311** (`ECLI:AT:OGH0002:1976:RS0051311`, 4Ob118/76; 1994-04-20): »Auf Gewerkschaftsveranstaltungen zur allgemeinen gewerkschaftlichen Schulung in sozialpolitische und tarifpolitische Fragen ist § 118 ArbVG und nicht § 116 ArbVG über eine Amtsfreistellung auch dann anzuwenden, wenn die vermittelten Kenntnisse zur ordnungsgemäßen Wahrnehmung der Aufgaben im Rahmen des ArbVG notwendig sind.«

## Spannungen

## Befunde

* **Ein Fall, ein Organ (`arbvg_zustaendigkeit_faelle`):** Sind die Konzernvertretung, der Zentralbetriebsrat oder der
  Betriebsausschuss zuständig, geht das jeweils höhere Organ vor; die Mitwirkung nach §§ 110 bis 112 liegt beim
  Zentralbetriebsrat, sobald einer zu errichten ist.
* **Kompetenzübertragung wirkt erst mit der Verständigung (`arbvg_uebertragung_wirksam`):** Ohne Zustimmung des Empfängers oder ohne
  Mitteilung an den Betriebsinhaber keine Wirkung.
* **Drei Wochen und drei Arbeitstage nur für neuere Betriebsräte (`arbvg_bildungsfreistellung_uebergang`):** Bei Betriebsräten mit
  Konstituierung bis Ende 2016 blieb es bei drei Wochen (§ 272 Abs 30).

**Annahmen:** Der gemeinsame Betriebsrat (§ 113 Abs 3) steht an der Stelle des Betriebsausschusses. ‚Drei Wochen‘ werden als
dreimal die Arbeitstage je Woche gerechnet (Eingabe). Die Bruchrechnung beim Nachrücken (§ 118 Abs 6 Satz 2) rundet nicht, der Text
nennt keine Rundung. Die Frist des § 118 Abs 4 ist als 28 Tage vor Beginn gerechnet (Rückwärtsfrist; fällt das Ende auf einen
freien Tag, ist die Verschiebung offen).

## Nicht modelliert

* @nicht-modelliert p113/abs2/z2: wirtschaftliche Informations- und Interventionsrechte beim Betriebsausschuss; in `Befugnis.wirtschaftsinfo108`.
* @nicht-modelliert p113/abs5/satz1: Einleitungssatz zur Zuständigkeit der Konzernvertretung.
* @nicht-modelliert p113/abs5/s1/satz2: Betriebsvereinbarungen der Konzernvertretung binden die Unternehmen, deren Leitungen beigetreten sind; Beitrittsakt ist Eingabe ohne eigene Rechenfolge.
* @nicht-modelliert p113/abs5/s1/satz1: Beratungs- und Informationsrechte richten sich an die Konzern- oder Unternehmensleitung; Adressat, keine Rechenfolge.
* @nicht-modelliert p114/abs2/satz2: Kompetenzübertragung durch Betriebsrat (Betriebsausschuss) ohne Zentralbetriebsrat; in `uebertragungAnKonzern` als Eingabe des übertragenden Organs.
* @nicht-modelliert p114/abs2/satz3: Widerruf nach Abs 1; siehe `widerrufZulaessig`.
* @nicht-modelliert p118/abs3: Anforderungen an die Schulungsveranstaltungen (Veranstalter, Inhalt); Wertung, keine Zahl.
* @nicht-modelliert p118/abs4/satz2: Einvernehmliche Festsetzung des Zeitpunkts; Verfahren.
* @nicht-modelliert p118/abs4/satz3: Gericht entscheidet im Streitfall; Zuständigkeitsregel.
* @nicht-modelliert p119/abs1/satz2: Verweis auf §§ 117 Abs 2 und 4 sowie 118 Abs 3 und 4.
* @nicht-modelliert p119/abs3: Anspruch auf sonstige Bezüge anteilig; dieselbe Bruchrechnung wie in `urlaubsentgeltAnteil`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 113, 114, 116, 118, 119 ArbVG, OGH RS0051198, RS0121160 | `arbvg_zustaendigkeit_faelle`, `arbvg_uebertragung_wirksam`, `arbvg_bildungsfreistellung_uebergang`, `arbvg_erweiterte_freistellung_grenzen`

namespace AustrianLawLean.ArbVG.Organzustaendigkeit113

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Zuständigkeit -/

/-- Befugnisgruppen des § 113. -/
inductive Befugnis where
  /-- Überwachung (§ 89). -/
  | ueberwachung89
  /-- Intervention (§ 90). -/
  | intervention90
  /-- Allgemeine Information (§ 91). -/
  | information91
  /-- Beratung (§ 92). -/
  | beratung92
  /-- Arbeitsschutz (§ 92a). -/
  | arbeitsschutz92a
  /-- Schulungs-, Bildungs- und Wohlfahrtseinrichtungen (§§ 94 und 95). -/
  | einrichtungen9495
  /-- Wirtschaftliche Information und Intervention (§ 108). -/
  | wirtschaftsinfo108
  /-- Betriebsänderungen (§ 109). -/
  | betriebsaenderung109
  /-- Mitwirkung im Aufsichtsrat (§ 110). -/
  | aufsichtsrat110
  /-- Einspruch und Wirtschaftskommission (§§ 111 und 112). -/
  | einspruch111
  /-- Betriebsvereinbarungen. -/
  | betriebsvereinbarung
  /-- Entsendungen in Verhandlungsgremien und europäische Vertretungen. -/
  | entsendungEuropa
  /-- Geplante oder in Bau befindliche Betriebsstätten (§ 89 Z 3). -/
  | geplanteBetriebsstaette
  /-- Betriebsvereinbarung nach § 97 Abs 1 Z 1b. -/
  | bv97z1b

/-- Organe der Arbeitnehmerschaft. -/
inductive Organ where
  /-- Betriebsrat (auch Gruppenbetriebsrat). -/
  | betriebsrat
  /-- Betriebsausschuss oder gemeinsamer Betriebsrat. -/
  | betriebsausschuss
  /-- Zentralbetriebsrat. -/
  | zentralbetriebsrat
  /-- Konzernvertretung. -/
  | konzernvertretung
  deriving DecidableEq

/-- Die Lage, von der die Zuständigkeit abhängt. -/
structure Lage where
  /-- Betriebsausschuss oder gemeinsamer Betriebsrat errichtet. -/
  betriebsausschuss : Bool
  /-- Zentralbetriebsrat zu errichten. -/
  zentralbetriebsrat : Bool
  /-- Konzernvertretung errichtet. -/
  konzernvertretung : Bool
  /-- Alle im Betriebsausschuss vertretenen Gruppen betroffen. -/
  alleGruppen : Bool
  /-- Ausschließlich eine im Betriebsausschuss nicht vertretene Gruppe betroffen. -/
  nurFremdeGruppe : Bool
  /-- Mehr als ein Betrieb betroffen. -/
  mehrAlsEinBetrieb : Bool
  /-- Mehr als ein Unternehmen im Konzern betroffen. -/
  mehrAlsEinUnternehmen : Bool
  /-- Einheitliche Vorgangsweise, insbesondere Konzernrichtlinien. -/
  einheitlicheVorgangsweise : Bool

/-- **§ 113 Abs 5:** Ist die Konzernvertretung zuständig?
    @key 10008329/p113/abs5/z1
    @key 10008329/p113/abs5/z2/satz1
    @key 10008329/p113/abs5/z2/lita
    @key 10008329/p113/abs5/z2/litb
    @key 10008329/p113/abs5/z2/litc
    @key 10008329/p113/abs5/z2/litd
    @key 10008329/p113/abs5/z3/satz1
    @key 10008329/p113/abs5/z3/lita
    @key 10008329/p113/abs5/z3/litb
    @key 10008329/p113/abs5/z4
    @key 10008329/p113/abs5/z5
    @key 10008329/p113/abs5/z6
    @key 10008329/p113/abs5/z7
    @key 10008329/p113/abs5/z8
    @key 10008329/p113/abs5/z9
    @key 10008329/p113/abs5/z10
    @key 10008329/p113/abs5/z11
    @key 10008329/p113/abs5/z12
    @key 10008329/p113/abs5/z13 -/
def konzernZustaendig (b : Befugnis) (l : Lage) : Bool :=
  l.konzernvertretung &&
    match b with
    | .aufsichtsrat110 | .entsendungEuropa | .geplanteBetriebsstaette => true
    | .intervention90 | .information91 | .beratung92 | .einrichtungen9495 => l.mehrAlsEinUnternehmen
    | .wirtschaftsinfo108 | .betriebsaenderung109 => l.mehrAlsEinUnternehmen && l.einheitlicheVorgangsweise
    | _ => false

/-- **§ 113 Abs 4:** Ist der Zentralbetriebsrat zuständig? Ohne Konzernvorrang.
    @key 10008329/p113/abs4/satz1
    @key 10008329/p113/abs4/z1
    @key 10008329/p113/abs4/z2/satz1
    @key 10008329/p113/abs4/z2/lita
    @key 10008329/p113/abs4/z2/litb
    @key 10008329/p113/abs4/z2/litc
    @key 10008329/p113/abs4/z2/litd
    @key 10008329/p113/abs4/z2/lite
    @key 10008329/p113/abs4/z2/litf
    @key 10008329/p113/abs4/z2/litg
    @key 10008329/p113/abs4/z3
    @key 10008329/p113/abs4/z4
    @key 10008329/p113/abs4/z5
    @key 10008329/p113/abs4/z6
    @key 10008329/p113/abs4/z7
    @key 10008329/p113/abs4/z8
    @key 10008329/p113/abs4/z9
    @key 10008329/p113/abs4/z10
    @key 10008329/p113/abs4/z11
    @key 10008329/p113/abs4/z12
    @key 10008329/p113/abs4/z13 -/
def zbrZustaendig (b : Befugnis) (l : Lage) : Bool :=
  l.zentralbetriebsrat &&
    match b with
    | .aufsichtsrat110 | .einspruch111 | .entsendungEuropa | .geplanteBetriebsstaette | .bv97z1b => true
    | .intervention90 | .information91 | .beratung92 | .arbeitsschutz92a | .einrichtungen9495 | .wirtschaftsinfo108
    | .betriebsaenderung109 => l.mehrAlsEinBetrieb
    | _ => false

/-- **§ 113 Abs 2 und 3:** Ist der Betriebsausschuss (oder gemeinsame Betriebsrat) zuständig? Nicht für Angelegenheiten, die
    ausschließlich eine dort nicht vertretene Gruppe betreffen.
    @key 10008329/p113/abs2/satz1
    @key 10008329/p113/abs2/z1
    @key 10008329/p113/abs2/z3
    @key 10008329/p113/abs2/z4
    @key 10008329/p113/abs2/z5/satz1
    @key 10008329/p113/abs2/z5/lita
    @key 10008329/p113/abs2/z5/litb
    @key 10008329/p113/abs2/z5/litc
    @key 10008329/p113/abs2/z5/litd
    @key 10008329/p113/abs2/z5/lite
    @key 10008329/p113/abs2/z6
    @key 10008329/p113/abs2/z7
    @key 10008329/p113/abs2/z8
    @key 10008329/p113/abs2/z9
    @key 10008329/p113/abs2/z10
    @key 10008329/p113/abs2/z11
    @key 10008329/p113/abs2/z12
    @key 10008329/p113/abs2/z13
    @key 10008329/p113/abs2/z14
    @key 10008329/p113/abs2/s1
    @key 10008329/p113/abs3 -/
def baZustaendig (b : Befugnis) (l : Lage) : Bool :=
  l.betriebsausschuss && !l.nurFremdeGruppe &&
    match b with
    | .beratung92 | .wirtschaftsinfo108 | .betriebsaenderung109 | .aufsichtsrat110 | .einspruch111 | .entsendungEuropa => true
    | .betriebsvereinbarung | .ueberwachung89 | .intervention90 | .information91 | .arbeitsschutz92a | .einrichtungen9495 =>
      l.alleGruppen
    | _ => false

/-- **§ 113 Abs 1 bis 5:** Zuständiges Organ: Konzernvertretung vor Zentralbetriebsrat vor Betriebsausschuss vor Betriebsrat.
    @key 10008329/p113/abs1 -/
def zustaendig (b : Befugnis) (l : Lage) : Organ :=
  if konzernZustaendig b l then .konzernvertretung
  else if zbrZustaendig b l then .zentralbetriebsrat
  else if baZustaendig b l then .betriebsausschuss
  else .betriebsrat

/-! ## Übertragung -/

/-- Beschluss einer Kompetenzübertragung. -/
structure Uebertragung where
  /-- Zustimmung des übernehmenden Organs. -/
  empfaengerStimmtZu : Bool
  /-- Dem Betriebsinhaber mitgeteilt. -/
  inhaberVerstaendigt : Bool

/-- **§ 114 Abs 1 Satz 1 und Abs 4:** Wirksam mit Zustimmung und Verständigung.
    @key 10008329/p114/abs1/satz1
    @key 10008329/p114/abs4 -/
def uebertragungWirksam (u : Uebertragung) : Bool := u.empfaengerStimmtZu && u.inhaberVerstaendigt

/-- **§ 114 Abs 2 Satz 1:** Übertragung an die Konzernvertretung nur in Angelegenheiten nach §§ 96, 96a, 97, die mehr als ein
    Unternehmen betreffen und in denen einheitlich vorgegangen wird.
    @key 10008329/p114/abs2/satz1 -/
def uebertragungAnKonzern (angelegenheit96oder97 mehrAlsEinUnternehmen einheitlich : Bool) (u : Uebertragung) : Bool :=
  angelegenheit96oder97 && mehrAlsEinUnternehmen && einheitlich && uebertragungWirksam u

/-- **§ 114 Abs 3:** Die Konzernvertretung übt übertragene Befugnisse nur aus, wenn zumindest zwei Zentralbetriebsräte (oder an ihrer
    Stelle Betriebsausschüsse, Betriebsräte) übertragen haben.
    @key 10008329/p114/abs3 -/
def konzernDarfAusueben (uebertragendeOrgane : Nat) : Bool := 2 ≤ uebertragendeOrgane

/-- **§ 114 Abs 1 Satz 2:** Widerruf jederzeit, bei Angelegenheiten in Behandlung nur aus wichtigem Grund.
    @key 10008329/p114/abs1/satz2 -/
def widerrufZulaessig (inBehandlung : Bool) (wichtigerGrund : Wertung) : Wertung :=
  if inBehandlung then wichtigerGrund else ja

/-! ## Freizeit und Bildungsfreistellung -/

/-- **§ 116:** Freizeit unter Entgeltfortzahlung, soweit erforderlich; Bildungsfreistellung bleibt daneben.
    @key 10008329/p116/t1 -/
def freizeit (erforderlich : Wertung) : Wertung := erforderlich

/-- **§ 118 Abs 1:** Höchstausmaß in Arbeitstagen je Funktionsperiode: drei Wochen und drei Arbeitstage, für Betriebsräte mit
    Konstituierung bis 31. Dezember 2016 nur drei Wochen.
    @key 10008329/p118/abs1 -/
def hoechstArbeitstage (konstituiert : Datum) (arbeitstageProWoche : Nat) : Nat :=
  if Datum.lt ⟨2016, 12, 31⟩ konstituiert then 3 * arbeitstageProWoche + 3 else 3 * arbeitstageProWoche

/-- **§ 118 Abs 2:** In Ausnahmefällen mit Interesse an besonderer Ausbildung bis fünf Wochen.
    @key 10008329/p118/abs2 -/
def hoechstArbeitstageAusnahme (besondereAusbildung : Wertung) (konstituiert : Datum) (arbeitstageProWoche : Nat) : Option Nat :=
  if besondereAusbildung == ja then some (5 * arbeitstageProWoche)
  else if besondereAusbildung == nein then some (hoechstArbeitstage konstituiert arbeitstageProWoche)
  else none

/-- **§ 118 Abs 1 Halbsatz 2:** In Betrieben mit dauernd weniger als 20 Arbeitnehmern ohne Entgelt. -/
def freistellungBezahlt (dauerndBeschaeftigte : Nat) : Bool := 20 ≤ dauerndBeschaeftigte

/-- **§ 118 Abs 4 Satz 1:** Letzter Tag der Ankündigung: vier Wochen vor Beginn des Zeitraums (Tageszahl).
    @key 10008329/p118/abs4/satz1 -/
def ankuendigungSpaetestens (beginn : Nat) : Nat := beginn - 28

/-- **§ 118 Abs 5:** Wer in der Periode schon nach § 119 freigestellt war, hat keinen Anspruch nach Abs 1 und 2.
    @key 10008329/p118/abs5 -/
def anspruchTrotzErweiterter (bereitsNach119 : Bool) : Bool := !bereitsNach119

/-- **§ 118 Abs 6:** Anspruch des nachrückenden Ersatzmitglieds, als Bruch in Arbeitstagen (Zähler, Nenner): der Rest nach dem
    Verbrauch des Vorgängers; beim Ausscheiden im Zuge einer Betriebsänderung mindestens der Anteil, der der offenen zur gesamten
    Tätigkeitsdauer entspricht.
    @key 10008329/p118/abs6/satz1
    @key 10008329/p118/abs6/satz2 -/
def nachrueckerAnspruch (gesamt verbraucht : Nat) (betriebsaenderung : Bool) (offeneTage gesamtTage : Nat) : Nat × Nat :=
  let rest := gesamt - verbraucht
  if betriebsaenderung && rest * gesamtTage < gesamt * offeneTage then (gesamt * offeneTage, gesamtTage)
  else (rest, 1)

/-- **§ 119 Abs 1:** Erweiterte Bildungsfreistellung: mehr als 200 Arbeitnehmer, auf Antrag des Betriebsrates, ein weiteres Mitglied
    bis zu einem Jahr, ohne Entgelt.
    @key 10008329/p119/abs1/satz1 -/
def erweiterteFreistellung (arbeitnehmer : Nat) (antragBr : Bool) (dauerTage : Nat) : Bool :=
  200 < arbeitnehmer && antragBr && dauerTage ≤ 366

/-- **§ 119 Abs 2:** Urlaubsentgelt im Ausmaß des um die Freistellung verkürzten Dienstjahres, als Bruch (Zähler, Nenner); der Urlaub
    selbst gebührt voll.
    @key 10008329/p119/abs2 -/
def urlaubsentgeltAnteil (jahrTage freigestelltTage : Nat) : Nat × Nat := (jahrTage - freigestelltTage, jahrTage)

/-- **§ 119 Abs 4:** Freistellungszeiten zählen auf die Dienstzeit, solange das Arbeitsverhältnis bestanden hat.
    @key 10008329/p119/abs4 -/
def dienstzeit (ohneFreistellungTage freistellungTage : Nat) : Nat := ohneFreistellungTage + freistellungTage

/-! ## Grenzfälle -/

private def lageBasis : Lage := ⟨true, true, true, true, false, true, true, true⟩

/-- **Satz (§ 113):** Aufsichtsrat bei der Konzernvertretung, Einspruch beim Zentralbetriebsrat, Überwachung bei dem
    Betriebsausschuss; ohne diese Organe beim Betriebsrat; eine fremde Gruppe allein betrifft den Betriebsrat. -/
theorem arbvg_zustaendigkeit_faelle :
    zustaendig .aufsichtsrat110 lageBasis = .konzernvertretung ∧ zustaendig .einspruch111 lageBasis = .zentralbetriebsrat ∧
    zustaendig .ueberwachung89 lageBasis = .betriebsausschuss ∧
    zustaendig .intervention90 ⟨true, true, false, true, false, false, false, false⟩ = .betriebsausschuss ∧
    zustaendig .intervention90 ⟨false, false, false, true, false, true, true, true⟩ = .betriebsrat ∧
    zustaendig .beratung92 ⟨true, false, false, false, true, false, false, false⟩ = .betriebsrat ∧
    zustaendig .betriebsaenderung109 ⟨false, true, true, false, false, true, true, false⟩ = .zentralbetriebsrat ∧
    zustaendig .betriebsaenderung109 ⟨false, true, true, false, false, true, true, true⟩ = .konzernvertretung := by decide

/-- **Satz (§ 114):** Beides nötig; an die Konzernvertretung nur mit einheitlichem Vorgehen; zwei Organe; Widerruf in Behandlung nur mit
    wichtigem Grund. -/
theorem arbvg_uebertragung_wirksam :
    uebertragungWirksam ⟨true, true⟩ = true ∧ uebertragungWirksam ⟨true, false⟩ = false ∧
    uebertragungWirksam ⟨false, true⟩ = false ∧ uebertragungAnKonzern true true false ⟨true, true⟩ = false ∧
    konzernDarfAusueben 1 = false ∧ konzernDarfAusueben 2 = true ∧ widerrufZulaessig false offen = ja ∧
    widerrufZulaessig true nein = nein := by decide

/-- **Satz (§ 118 Abs 1, Übergang):** Fünf Arbeitstage je Woche: 18 Tage ab 2017, 15 davor; ab 20 Arbeitnehmern bezahlt. -/
theorem arbvg_bildungsfreistellung_uebergang :
    hoechstArbeitstage ⟨2016, 12, 31⟩ 5 = 15 ∧ hoechstArbeitstage ⟨2017, 1, 1⟩ 5 = 18 ∧
    hoechstArbeitstageAusnahme ja ⟨2020, 1, 1⟩ 5 = some 25 ∧ hoechstArbeitstageAusnahme offen ⟨2020, 1, 1⟩ 5 = none ∧
    freistellungBezahlt 19 = false ∧ freistellungBezahlt 20 = true := by decide

/-- **Satz (§ 118 Abs 4 bis 6):** Vier Wochen vorher; Nachrücker nur den Rest, bei Betriebsänderung mindestens anteilig. -/
theorem arbvg_nachruecker_faelle :
    ankuendigungSpaetestens 100 = 72 ∧ anspruchTrotzErweiterter true = false ∧ nachrueckerAnspruch 18 10 false 100 1000 = (8, 1) ∧
    nachrueckerAnspruch 18 18 true 500 1000 = (9000, 1000) ∧ nachrueckerAnspruch 18 0 true 100 1000 = (18, 1) := by decide

/-- **Satz (§ 119):** 200 Arbeitnehmer nicht, 201 ja; ohne Antrag nicht; Urlaubsentgelt anteilig. -/
theorem arbvg_erweiterte_freistellung_grenzen :
    erweiterteFreistellung 200 true 365 = false ∧ erweiterteFreistellung 201 true 365 = true ∧
    erweiterteFreistellung 201 false 365 = false ∧ erweiterteFreistellung 201 true 367 = false ∧
    urlaubsentgeltAnteil 365 73 = (292, 365) ∧ dienstzeit 100 365 = 465 ∧ freizeit offen = offen := by decide

/-- **Satz (§§ 113, 114, 118, 119):** Ohne Zentralbetriebsrat fallen geplante Betriebsstätten und § 97 Abs 1 Z 1b nicht an den
    Betriebsausschuss; die Übertragung an die Konzernvertretung braucht alle drei Voraussetzungen; 366 Tage sind noch ein Jahr. -/
theorem arbvg_organ_weitere :
    zustaendig .bv97z1b ⟨true, false, false, true, false, false, false, false⟩ = .betriebsrat ∧
    zustaendig .geplanteBetriebsstaette ⟨true, false, false, true, false, false, false, false⟩ = .betriebsrat ∧
    uebertragungAnKonzern true true true ⟨true, true⟩ = true ∧ uebertragungAnKonzern false true true ⟨true, true⟩ = false ∧
    uebertragungAnKonzern true false true ⟨true, true⟩ = false ∧
    hoechstArbeitstageAusnahme nein ⟨2020, 1, 1⟩ 5 = some 18 ∧ erweiterteFreistellung 201 true 366 = true ∧
    nachrueckerAnspruch 18 9 true 500 1000 = (9, 1) := by decide

end AustrianLawLean.ArbVG.Organzustaendigkeit113
