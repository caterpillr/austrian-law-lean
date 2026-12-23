import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener

/-!
# Aufsicht und Durchsuchung (§§ 101, 101a, 101b, 102 und 102a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 101 (`NOR40281220`), § 101a (`NOR40269752`, seit 1. September 2025), § 101b (`NOR40281252`), § 102 (`NOR40281221`), § 102a (`NOR40281222`).
Funktionen ohne Datum geben den heutigen Wortlaut wieder, der seit den genannten Ständen gleich ist.
§§ 101, 101b, 102 und 102a gelten in dieser Fassung seit 1. November 2026 (§ 181 Abs 34). Früherer gelesener Stand: § 101 `NOR40203104` (25. Mai 2018 bis 31. Oktober 2026), § 102 `NOR12038322` (1. Jänner 1997 bis 31. Oktober 2026), § 102a `NOR40114301` (1. Jänner 2010 bis 31. Oktober 2026). § 101b gab es am 31. Oktober 2026 noch nicht.

Zitate:
* **§ 101 StVG:**
  * § 101 Abs 1: „Auch außer den in diesem Bundesgesetze besonders vorgesehenen Fällen ist über die Abschließung der Strafgefangenen von der Außenwelt zu wachen.“
  * § 101 Abs 2 Satz 1: „Personen, die nicht in der Anstalt beschäftigt sind, dürfen die Anstalt außer in den in diesem Bundesgesetz besonders vorgesehenen Fällen nur mit Genehmigung des Anstaltsleiters, wenn es sich aber um einen Besuch zum Zwecke der Besichtigung der Anstalt handelt, nur mit Genehmigung des Bundesministeriums für Justiz betreten.“
  * § 101 Abs 2 Satz 2: „Die Genehmigung darf nur erteilt werden, wenn der Besuch mit den Zwecken des Strafvollzuges vereinbar ist.“
  * § 101 Abs 2 Satz 3: „Besucher, die nicht bekannt sind, müssen sich über ihre Person ausweisen.“
  * § 101 Abs 2 Satz 4: „Hievon kann jedoch abgesehen werden, wenn es sich um einen Besuch zum Zwecke der Besichtigung der Anstalt handelt und der Besucher von einer bekannten Person oder von einer Person, die sich ausweisen kann, begleitet wird.“
  * § 101 Abs 3 Satz 1: „Die Besucher haben Gegenstände, von deren Mitnahme eine Gefahr für die Sicherheit und Ordnung des Strafvollzuges zu befürchten wäre, abzugeben.“
  * § 101 Abs 3 Satz 2: „Dies gilt auch für Waffen, zu deren Tragen der Besucher wegen seines öffentlichen Dienstes verpflichtet ist.“
  * § 101 Abs 3 Satz 3: „Lichtbild- und Tonaufnahmegeräte sind abzugeben, soweit nicht das Bundesministerium für Justiz ausnahmsweise eine schriftliche Erlaubnis zur Verwendung solcher Geräte im Anstaltsbereich erteilt hat.“
  * § 101 Abs 3 Satz 4: „Eine solche Erlaubnis darf nur erteilt werden, wenn die Verwendung der Geräte mit den Zwecken des Strafvollzuges vereinbar und nach der Person des Besuchers sowie nach den mit ihm getroffenen Vereinbarungen Gewähr dafür geboten ist, daß von den Lichtbildern und Tonaufnahmen kein Gebrauch gemacht wird, der geeignet wäre, den Strafvollzug oder rechtliche Interessen der Strafgefangenen zu schädigen.“
* **§ 101a StVG:**
  * § 101a Abs 1: „Der Besitz und Betrieb von Endeinrichtungen im Sinne des § 4 Z 34 des Telekommunikationsgesetzes 2021 – TKG 2021, BGBl. I Nr. 190/2021, ist in Justizanstalten, insbesondere in den besonders zutrittsgesicherten Anstaltsbereichen (Gesperre), verboten, soweit diese nicht dienstlich oder vom Anstaltsleiter im Einzelfall zugelassen oder unbeschadet des § 101 Abs. 3 in sonstigen ausgewählten Anstaltsbereichen vom Anstaltsleiter mit Genehmigung des Bundesministeriums für Justiz gestattet sind.“
  * § 101a Abs 2 Satz 1: „Die Anstalt darf unbeschadet der Bewilligungspflicht gemäß § 28 Abs. 4 und 5 TKG 2021 technische Geräte betreiben, die“
  * § 101a Abs 2 Z 1: „das Auffinden von Endeinrichtungen ermöglichen,“
  * § 101a Abs 2 Z 2: „Endeinrichtungen zum Zweck des Auffindens aktivieren können oder“
  * § 101a Abs 2 Z 3: „Frequenzen stören oder unterdrücken, die der Herstellung oder Aufrechterhaltung unerlaubter Funkverbindungen im Anstaltsbereich dienen.“
  * § 101a Abs 2 Satz 1: „Der Antrag auf Bewilligung nach dem Telekommunikationsgesetz 2021 ist durch die Bundesministerin für Justiz zu stellen.“
* **§ 101b StVG:**
  * § 101b Abs 1 Satz 1: „Sicherheitskontrollen in Justizanstalten können unter Verwendung technischer Hilfsmittel durchgeführt werden.“
  * § 101b Abs 1 Satz 2: „Fahrzeuge, Taschen und sonstige Behältnisse, die in den Anstaltsbereich gebracht oder von dort herausgebracht werden, sind wenigstens stichprobenweise zu durchsuchen.“
  * § 101b Abs 2 Satz 1: „Die Strafvollzugsbediensteten sind zur Aufrechterhaltung der Sicherheit und Ordnung in der Anstalt ermächtigt, bei Personen, die eine Justizanstalt betreten, eine Durchsuchung der Oberbekleidung und der Gegenstände, die diese Personen bei sich haben, durchzuführen.“
  * § 101b Abs 2 Satz 2: „Bei Strafvollzugsbediensteten, Organen des öffentlichen Sicherheitsdienstes sowie den in § 4 Abs. 1 Gerichtsorganisationsgesetz, RGBl. Nr. 217/1896, in der jeweils geltenden Fassung, genannten Personen ist eine solche Durchsuchung nur zulässig, wenn die Person im begründeten Verdacht einer Verwaltungsübertretung nach § 180a steht oder auf Grund bestimmter Tatsachen anzunehmen ist, dass sie einen Gegenstand bei sich hat, von dem sonst eine Gefahr für die Sicherheit und Ordnung des Strafvollzuges ausgeht.“
  * § 101b Abs 2 Satz 3: „Für Strafgefangene gilt § 102.“
  * § 101b Abs 3: „Eine darüber hinausgehende Durchsuchung der Bekleidung, eine Besichtigung des unbekleideten Körpers einer Person sowie eine Durchsuchung von Körperöffnungen sind stets nur unter den Voraussetzungen des Abs. 2 zweiter Satz zulässig.“
  * § 101b Abs 4 Satz 1: „Personendurchsuchungen sind möglichst schonend durchzuführen.“
  * § 101b Abs 4 Satz 2: „Soweit es sich nicht um die Durchsuchung von Kleidungsstücken handelt, die nach den Umständen ohne Verletzung des Anstandes und ohne Verletzung anderer schutzwürdiger Interessen der betroffenen Person abgelegt werden können, sind Personendurchsuchungen unter Achtung der Würde der betroffenen Person von Bediensteten des Geschlechts der zu durchsuchenden Person oder einem Arzt durchzuführen.“
  * § 101b Abs 4 Satz 3: „Mit der Durchsuchung von Körperöffnungen ist stets ein Arzt, wenn möglich des Geschlechts der zu durchsuchenden Person, zu betrauen; die Durchsuchung der Mundhöhle kann jedoch auch von einem Strafvollzugsbediensteten, der für diesen Zweck besonders geschult ist, vorgenommen werden.“
  * § 101b Abs 5: „Die Anwendung unmittelbaren Zwanges zur Durchsetzung einer Durchsuchung nach den Abs. 1 bis 3 ist nur zulässig, wenn eine Gefahr für die Sicherheit und Ordnung des Strafvollzuges in der Anstalt nicht mit anderen Mitteln abgewendet werden kann.“
* **§ 102 StVG:**
  * § 102 Abs 1 Satz 1: „Es ist darüber zu wachen, daß sich die Strafgefangenen so verhalten, wie es in diesem Bundesgesetze und den darauf gegründeten Vorschriften und Verfügungen allgemein oder im Einzelfall angeordnet ist.“
  * § 102 Abs 1 Satz 2: „Insbesondere ist angemessene Vorsorge dafür zu treffen, daß sowohl die Begehung strafbarer Handlungen durch Strafgefangene als auch die Begehung strafbarer Handlungen an Strafgefangenen hintangehalten werden.“
  * § 102 Abs 2 Satz 1: „Die Strafgefangenen sind auch in der Freizeit und Ruhezeit in den ihnen zum Aufenthalt zugewiesenen Räumen unvermutet zu beobachten oder aufzusuchen.“
  * § 102 Abs 2 Satz 2: „Zu diesem Zweck können diese Räume auch während der Nachtruhe vorübergehend beleuchtet werden.“
  * § 102 Abs 2 Satz 3: „Die Strafgefangenen, ihre Sachen und die von ihnen benutzten Räume sind von Zeit zu Zeit und darüber hinaus bei begründetem Verdacht des Vorhandenseins verbotener Gegenstände zu durchsuchen.“
  * § 102 Abs 2 Satz 4: „Durchsuchungen sind möglichst schonend, Personendurchsuchungen von Bediensteten des Geschlechts des Strafgefangenen durchzuführen.“
  * § 102 Abs 2 Satz 5: „Die Besichtigung des unbekleideten Körpers ist in Anwesenheit zweier Bediensteter des Geschlechtes des Strafgefangenen und in Abwesenheit von Mitgefangenen und nicht an der Durchsuchung beteiligten Personen des anderen Geschlechtes durchzuführen.“
  * § 102 Abs 2 Satz 6: „§ 101b Abs. 4 letzter Satz gilt.“
  * § 102 Abs 2 Satz 7: „Im Falle einer Unterbrechung einer Freiheitsstrafe, eines Ausganges oder eines Verlassens der Anstalt im Rahmen des Strafvollzuges in gelockerter Form kann vor und nach Rückkehr des Strafgefangenen eine Durchsuchung im Sinne des § 101b Abs. 1 und 2 sowie die Durchsuchung der Mundhöhle durchgeführt werden.“
  * § 102 Abs 2 Satz 8: „Im Übrigen gilt § 101b Abs. 3 für die Rückkehr von Strafgefangenen sinngemäß.“
  * § 102 Abs 3: „Anstaltsschlüssel, Waffen, Munition und andere Sicherungsmittel sowie Dienstbekleidungsstücke, die nicht ausgegeben sind oder gebraucht werden, sind unter sicherem Verschluß zu halten.“
  * § 102 Abs 4: „Arbeitsgeräte, Werkstoffe und andere Gegenstände, die die Sicherheit gefährden können, sind sicher zu verwahren und dürfen Strafgefangenen nur unter Aufsicht und nicht länger als nötig überlassen werden.“
  * § 102 Abs 5: „Der Verlust eines der in den Abs. 3 und 4 genannten Gegenstände ist unverzüglich zu melden.“
* **§ 102a StVG:**
  * § 102a Satz 1: „Zur Sicherung der Ordnung in der Anstalt sind der Anstaltsleiter oder damit besonders beauftragte Strafvollzugsbedienstete dazu ermächtigt, einen Strafgefangenen stichprobenweise oder bei Verdacht geeigneten Maßnahmen zur Feststellung des Konsums eines berauschenden Mittels zu unterziehen.“
  * § 102a Satz 2: „Diese Maßnahmen haben unter Achtung des Ehrgefühls und der Menschenwürde des Strafgefangenen stattzufinden und dürfen nicht mit einem körperlichen Eingriff verbunden sein.“
  * § 102a Satz 3: „§ 101b Abs. 4 letzter Satz gilt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: RIS Justiz unter den Normen § 101, § 101a, § 101b und § 102a StVG (je 0 Treffer) und § 102 StVG (1 Rechtssatz). Bei den Verwaltungsgerichtshof-Entscheidungen zu § 103 kam die Durchsuchung mit dem folgenden Rechtssatz vor; eine eigene Abfrage des VwGH zu §§ 101 bis 102a wurde nicht gemacht.

* § 102 Abs 4, OGH **RS0124919** (1Ob44/09s; nur der Rechtssatz gelesen): »Die Auslegung, es handle sich um eine „sichere Verwahrung" potentiell die Sicherheit gefährdender Gegenstände im Sinne des § 102 Abs 4 StVG und sei der Aufsichtspflicht entsprochen, wenn nur die im Wohngruppenvollzug befindlichen Strafgefangenen erleichterten Zugang zu diesen Gegenständen haben und bei deren Benützung einer gelockerten Aufsicht unterliegen, ist vertretbar.« Lässt offen, welche Aufsicht im Einzelfall genügt.
* § 102 Abs 2, VwGH **97/20/0644** (`ECLI:AT:VWGH:1999:1997200644.X02`, 25. März 1999; nur der Rechtssatz gelesen): »Die notwendige Intensität einer Personsdurchsuchung ist an den Zwecken des § 103 Abs 1 StVG zu messen, was gegebenenfalls auch ein völliges Entkleiden rechtfertigen kann.« Zum früheren Wortlaut; die Verhältnismäßigkeit rechnet das Modell nicht.

## Spannungen

**Formulierungsfragen ohne erkennbare Folge:**
* § 102 Abs 2 Satz 8 verweist für die Rückkehr auf § 101b Abs 3, der seinerseits nur die Voraussetzungen des Abs 2 Satz 2 (Verdacht oder bestimmte Tatsachen) verlangt; die Personengruppen dieses Satzes passen für Gefangene nur sinngemäß.

## Befunde

* **Vor dem Betreten nur Oberbekleidung, außer bei Personal und Sicherheitsorganen (`stvgOberbekleidungKreise`):** Seit 1. November 2026 darf bei Besuchern die Oberbekleidung durchsucht werden; beim Personal, bei Organen des öffentlichen Sicherheitsdienstes und den Personen nach § 4 Abs 1 GOG nur bei Verdacht oder bestimmten Tatsachen.
* **Alles darüber hinaus braucht immer einen Grund (`stvgWeitergehendeDurchsuchung`):** Weitere Durchsuchung der Kleidung, die Besichtigung des unbekleideten Körpers und Körperöffnungen sind nur bei Verdacht oder bestimmten Tatsachen zulässig. Das gilt auch bei der Rückkehr von Gefangenen; nur die Mundhöhle darf bei der Rückkehr ohne Verdacht durchsucht werden.
* **Mehr Anlässe für Durchsuchungen (`stvgHaftraumDurchsuchung`):** Seit 1. November 2026 kommt zu den regelmäßigen Durchsuchungen jene bei begründetem Verdacht hinzu.
* **Unbekleidet: wer anwesend sein darf (`stvgEntbloesstBesichtigung`):** Bis 31. Oktober 2026 waren alle Personen des anderen Geschlechts auszuschließen, seit 1. November 2026 nur die nicht an der Durchsuchung beteiligten.

**Annahmen:** ‚begründeter Verdacht‘, ‚bestimmte Tatsachen‘, ‚Gefahr für die Sicherheit‘ und die Möglichkeit ‚anderer Mittel‘ sind Wertungen. Für die Zeit vor dem 1. November 2026 rechnet das Modell § 101b nicht; die damalige Durchsuchung nach § 101 Abs 4 und 5 ist nicht modelliert.

## Nicht modelliert

* @nicht-modelliert p101/abs1: allgemeine Überwachungspflicht ohne eigenes Merkmal.
* @nicht-modelliert p101/abs2/satz3: Dass sich unbekannte Besucher ausweisen müssen, rechnet `ausweispflicht` im Modul zu §§ 93 und 94 für Besucher; hier nicht wiederholt.
* @nicht-modelliert p101/abs3/satz2: Die dienstliche Pflicht zum Tragen einer Waffe befreit nicht von der Abgabe; das ergibt sich daraus, dass die Funktion dafür keine Ausnahme kennt.
* @nicht-modelliert p101/abs3/satz5: Anmerkung des RIS zur Aufhebung der Abs 4 und 5, keine Rechtsfolge.
* @nicht-modelliert p101b/abs1/satz1: Ermächtigung zum Einsatz technischer Hilfsmittel ohne eigenes Merkmal.
* @nicht-modelliert p101b/abs1/satz2: Mindestpflicht zur stichprobenweisen Durchsuchung von Fahrzeugen, Taschen und Behältnissen; der Umfang der Stichproben steht nicht im Wortlaut.
* @nicht-modelliert p101b/abs4/satz1: ‚möglichst schonend‘ ist eine Art des Vorgehens.
* @nicht-modelliert p102/abs1/satz1: allgemeine Überwachungspflicht ohne eigenes Merkmal.
* @nicht-modelliert p102/abs1/satz2: ‚angemessene Vorsorge‘ gegen strafbare Handlungen ist eine Pflicht ohne Rechtsfolge im Einzelfall.
* @nicht-modelliert p102/abs2/satz1: Beobachten und Aufsuchen in Freizeit und Ruhezeit ohne weitere Voraussetzung.
* @nicht-modelliert p102/abs5: unverzügliche Meldung eines Verlusts, ohne weiteres Merkmal.
* @nicht-modelliert p102a/t1/satz3: Verweis auf den Arztvorbehalt für Körperöffnungen (§ 101b Abs 4); Maßnahmen ohne körperlichen Eingriff.
* @nicht-modelliert p101a/abs2/satz1: Antragstellung durch die Bundesministerin; Verfahren.
* Die Verwaltungsübertretung nach § 180a selbst (Gegenstand eines anderen Pakets).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 101 bis 102a StVG (Abschließung, Durchsuchung, Mobilfunk, Suchtmitteltest) | `stvgOberbekleidungKreise`, `stvgWeitergehendeDurchsuchung`, `stvgMundhoehle`, `stvgHaftraumDurchsuchung`, `stvgEntbloesstBesichtigung`, `stvgDurchsuchungStichtage`, `stvgDurchsuchungGrenzfaelle`

namespace AustrianLawLean.StVG.Durchsuchung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung (fassungAb novelle2026)

def standP101 : Datum := ⟨2018, 5, 25⟩
def standP101a : Datum := ⟨2025, 9, 1⟩
def standP102 : Datum := ⟨1997, 1, 1⟩
def standP102a : Datum := ⟨2010, 1, 1⟩

/-! ## § 101: Abschließung, Betreten, Abgabe -/

/-- § 101 Abs 2 Satz 1: Wer nicht in der Anstalt beschäftigt ist, darf sie (außer in den besonders vorgesehenen Fällen) nur mit Genehmigung des Anstaltsleiters betreten, zur Besichtigung nur mit Genehmigung des Justizministeriums.
@key p101/abs2/satz1 -/
def betreten (tag : Datum) (inAnstaltBeschaeftigt besondersVorgesehenerFall zurBesichtigung genehmigungAnstaltsleiter genehmigungMinisterium : Bool) : Option Folge :=
  (fassungAb standP101 novelle2026 tag).map fun _ =>
    if inAnstaltBeschaeftigt || besondersVorgesehenerFall then .nichtGeregelt
    else Folge.nurWenn (Wertung.ofBool (if zurBesichtigung then genehmigungMinisterium else genehmigungAnstaltsleiter))

/-- § 101 Abs 2 Satz 2: Die Genehmigung darf nur erteilt werden, wenn der Besuch mit den Vollzugszwecken vereinbar ist.
@key p101/abs2/satz2 -/
def genehmigungZulaessig (vereinbarMitVollzugszwecken : Wertung) : Folge := Folge.nurWenn vereinbarMitVollzugszwecken

/-- § 101 Abs 2 Satz 4: Von der Ausweispflicht kann bei einer Besichtigung abgesehen werden, wenn eine bekannte oder ausweisfähige Person begleitet.
@key p101/abs2/satz4 -/
def absehenVomAusweisZulaessig (zurBesichtigung begleitetVonBekannterOderAusweisfaehiger : Bool) : Folge :=
  Folge.nurWenn (Wertung.ofBool (zurBesichtigung && begleitetVonBekannterOderAusweisfaehiger))

/-- § 101 Abs 3 Satz 1 und 3: Gegenstände, deren Mitnahme eine Gefahr befürchten lässt, sind abzugeben; Lichtbild- und Tonaufnahmegeräte, soweit keine schriftliche Erlaubnis des Justizministeriums vorliegt.
@key p101/abs3/satz1
@key p101/abs3/satz3 -/
def abzugeben (tag : Datum) (gefahrZuBefuerchten : Wertung) (aufnahmegeraet schriftlicheErlaubnis : Bool) : Option Folge :=
  (fassungAb standP101 novelle2026 tag).map fun _ =>
    Folge.wenn (Wertung.oder (Wertung.ofBool (aufnahmegeraet && !schriftlicheErlaubnis)) gefahrZuBefuerchten)

/-- § 101 Abs 3 Satz 4: Die Erlaubnis darf nur bei Vereinbarkeit mit den Vollzugszwecken und Gewähr gegen schädlichen Gebrauch erteilt werden.
@key p101/abs3/satz4 -/
def geraeteErlaubnisZulaessig (vereinbarMitVollzugszwecken gewaehrGegenSchaedlichenGebrauch : Wertung) : Folge :=
  Folge.nurWenn (Wertung.und vereinbarMitVollzugszwecken gewaehrGegenSchaedlichenGebrauch)

/-! ## § 101a: Mobilfunk -/

/-- § 101a Abs 1: Endeinrichtungen sind verboten, außer dienstlich, im Einzelfall zugelassen oder in ausgewählten Bereichen (außerhalb des Gesperres) mit Genehmigung des Ministeriums gestattet. Vor dem 1. September 2025 keine Antwort.
@key p101a/abs1 -/
def endeinrichtungVerboten (tag : Datum) (dienstlich imEinzelfallZugelassen inAusgewaehltemBereichGestattet : Bool) : Option Folge :=
  (fassungAb standP101a standP101a tag).map fun _ =>
    Folge.wenn (Wertung.ofBool (!(dienstlich || imEinzelfallZugelassen || inAusgewaehltemBereichGestattet)))

/-- § 101a Abs 2 Z 1 bis 3: Technische Geräte nur zum Auffinden, zur Aktivierung zum Auffinden oder zum Stören von Frequenzen unerlaubter Funkverbindungen; die Bewilligung nach dem TKG bleibt erforderlich und ist hier nicht Voraussetzung.
@key p101a/abs2/satz1
@key p101a/abs2/z1
@key p101a/abs2/z2
@key p101a/abs2/z3 -/
def technischesGeraetZulaessig (tag : Datum) (ermoeglichtAuffinden aktiviertZumAuffinden stoertUnerlaubteFunkverbindungen : Bool) : Option Folge :=
  (fassungAb standP101a standP101a tag).map fun _ =>
    Folge.nurWenn (Wertung.ofBool (ermoeglichtAuffinden || aktiviertZumAuffinden || stoertUnerlaubteFunkverbindungen))

/-! ## § 101b: Durchsuchung von Personen, die die Anstalt betreten -/

/-- Wer durchsucht werden soll. -/
inductive Personenkreis where
  /-- Besucher und andere Personen, die die Anstalt betreten und keiner der folgenden Gruppen angehören. -/
  | besucherUndAndere
  | vollzugsbediensteter
  | sicherheitsorgan
  /-- Personen nach § 4 Abs 1 GOG. -/
  | personNachParagraph4Gog
  /-- Ein Strafgefangener bei der Rückkehr von Unterbrechung, Ausgang oder gelockertem Vollzug (§ 102 Abs 2). -/
  | rueckkehrenderStrafgefangener
  /-- Ein Strafgefangener sonst (es gilt § 102). -/
  | strafgefangener
  deriving DecidableEq, Repr

/-- § 101b Abs 2: Durchsuchung der Oberbekleidung und der mitgeführten Gegenstände beim Betreten (§ 102 Abs 2 Satz 7 für die Rückkehr).
Beim Personal, bei Sicherheitsorganen und Personen nach § 4 Abs 1 GOG nur bei Verdacht nach § 180a oder aufgrund bestimmter Tatsachen. Vor dem 1. November 2026 keine Antwort.
@key p101b/abs2/satz1
@key p101b/abs2/satz2
@key p101b/abs2/satz3
@key p102/abs2/satz7 -/
def oberbekleidungDurchsuchbar (tag : Datum) (kreis : Personenkreis) (verdachtNachParagraph180a gefaehrlicherGegenstandAufgrundTatsachen : Wertung) : Option Folge :=
  if Datum.lt tag novelle2026 then none
  else some <| match kreis with
    | .besucherUndAndere | .rueckkehrenderStrafgefangener => .besteht
    | .vollzugsbediensteter | .sicherheitsorgan | .personNachParagraph4Gog =>
      Folge.wenn (Wertung.oder verdachtNachParagraph180a gefaehrlicherGegenstandAufgrundTatsachen)
    | .strafgefangener => .nichtGeregelt

/-- § 101b Abs 3 (bei Rückkehr über § 102 Abs 2 Satz 8): Weitergehende Durchsuchung, Besichtigung des unbekleideten Körpers und Körperöffnungen nur bei Verdacht oder bestimmten Tatsachen. Die Mundhöhle beim rückkehrenden Gefangenen ist davon ausgenommen (§ 102 Abs 2 Satz 7, `mundhoehleDurchsuchbar`).
@key p101b/abs3
@key p102/abs2/satz8 -/
def weitergehendeDurchsuchung (tag : Datum) (kreis : Personenkreis) (verdachtNachParagraph180a gefaehrlicherGegenstandAufgrundTatsachen : Wertung) : Option Folge :=
  if Datum.lt tag novelle2026 then none
  else some <| match kreis with
    | .strafgefangener => .nichtGeregelt
    | _ => Folge.nurWenn (Wertung.oder verdachtNachParagraph180a gefaehrlicherGegenstandAufgrundTatsachen)

/-- § 102 Abs 2 Satz 7, § 101b Abs 3: Durchsuchung der Mundhöhle. Vor und nach der Rückkehr von Unterbrechung, Ausgang oder gelockertem Vollzug kann sie ohne Verdacht durchgeführt werden; bei anderen Personen, die die Anstalt betreten, ist die Durchsuchung einer Körperöffnung nur bei Verdacht oder bestimmten Tatsachen zulässig.
Für Strafgefangene sonst sagen diese Sätze nichts. Wer durchsucht: `koerperoeffnungDurchsucher`. Vor dem 1. November 2026 keine Antwort.
@key p102/abs2/satz7
@key p101b/abs3 -/
def mundhoehleDurchsuchbar (tag : Datum) (kreis : Personenkreis) (verdachtNachParagraph180a gefaehrlicherGegenstandAufgrundTatsachen : Wertung) : Option Folge :=
  if Datum.lt tag novelle2026 then none
  else some <| match kreis with
    | .rueckkehrenderStrafgefangener => .besteht
    | .strafgefangener => .nichtGeregelt
    | _ => Folge.nurWenn (Wertung.oder verdachtNachParagraph180a gefaehrlicherGegenstandAufgrundTatsachen)

/-- § 101b Abs 4 Satz 2: Personendurchsuchungen nimmt ein Bediensteter des Geschlechts der zu durchsuchenden Person oder ein Arzt vor, außer bei Kleidungsstücken, die ohne Verletzung des Anstandes abgelegt werden können.
@key p101b/abs4/satz2 -/
def durchsuchendeZulaessig (tag : Datum) (kleidungOhneAnstandsverletzungAblegbar : Wertung) (gleichesGeschlecht arzt : Bool) : Option Folge :=
  if Datum.lt tag novelle2026 then none
  else some <| match kleidungOhneAnstandsverletzungAblegbar with
    | .ja => .nichtGeregelt
    | .nein => Folge.nurWenn (Wertung.ofBool (gleichesGeschlecht || arzt))
    | .offen => .offen

/-- § 101b Abs 4 Satz 3 (für Gefangene über § 102 Abs 2 Satz 6): Körperöffnungen durchsucht stets ein Arzt, die Mundhöhle kann auch ein besonders geschulter Bediensteter durchsuchen.
@key p101b/abs4/satz3
@key p102/abs2/satz6 -/
def koerperoeffnungDurchsucher (tag : Datum) (mundhoehle arzt besondersGeschulterBediensteter : Bool) : Option Folge :=
  if Datum.lt tag novelle2026 then none else some (Folge.nurWenn (Wertung.ofBool (arzt || (mundhoehle && besondersGeschulterBediensteter))))

/-- § 101b Abs 5: Zwang zur Durchsetzung nur, wenn eine Gefahr nicht mit anderen Mitteln abgewendet werden kann.
@key p101b/abs5 -/
def zwangBeiDurchsuchung (tag : Datum) (gefahrFuerSicherheit andereMittelReichen : Wertung) : Option Folge :=
  if Datum.lt tag novelle2026 then none else some (Folge.nurWenn (Wertung.und gefahrFuerSicherheit (Wertung.nicht andereMittelReichen)))

/-! ## § 102: Sicherung der Ordnung -/

/-- § 102 Abs 2 Satz 2: Zum Beobachten oder Aufsuchen können die Räume auch während der Nachtruhe vorübergehend beleuchtet werden. Anderes oder dauerndes Licht trägt dieser Satz nicht; er verbietet es aber auch nicht (nächtliche Beleuchtung als Sicherheitsmaßnahme: § 103 Abs 2 Z 2).
@key p102/abs2/satz2 -/
def nachtbeleuchtung (zumBeobachtenOderAufsuchen : Bool) (voruebergehend : Wertung) : Folge :=
  match Wertung.und (Wertung.ofBool zumBeobachtenOderAufsuchen) voruebergehend with
  | .ja => .nichtAusgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- § 102 Abs 2 Satz 3: Durchsuchung der Gefangenen, ihrer Sachen und Räume von Zeit zu Zeit; seit 1. November 2026 auch bei begründetem Verdacht auf verbotene Gegenstände.
@key p102/abs2/satz3 -/
def haftraumDurchsuchung (tag : Datum) (regelmaessig : Bool) (begruendeterVerdacht : Wertung) : Option Folge :=
  (fassungAb standP102 novelle2026 tag).map fun
    | .neu => match Wertung.oder (Wertung.ofBool regelmaessig) begruendeterVerdacht with
      | .ja => .besteht
      | .nein => .nichtGeregelt
      | .offen => .offen
    | .alt => if regelmaessig then .besteht else .nichtGeregelt

/-- § 102 Abs 2 Satz 4: Personendurchsuchungen nehmen Bedienstete des Geschlechts des Strafgefangenen vor.
@key p102/abs2/satz4 -/
def personendurchsuchungGefangener (bedienstetePassendenGeschlechts : Bool) : Folge :=
  Folge.nurWenn (Wertung.ofBool bedienstetePassendenGeschlechts)

/-- § 102 Abs 2 Satz 5: Die Besichtigung des unbekleideten Körpers nur in Anwesenheit zweier Bediensteter des Geschlechts des Gefangenen und ohne Mitgefangene;
Personen des anderen Geschlechts: früher alle, seit 1. November 2026 nur die nicht Beteiligten ausgeschlossen.
@key p102/abs2/satz5 -/
def entbloesstBesichtigung (tag : Datum) (zweiBedienstetePassendenGeschlechts mitgefangeneAnwesend andersgeschlechtigeBeteiligte andersgeschlechtigeUnbeteiligte : Bool) : Option Folge :=
  (fassungAb standP102 novelle2026 tag).map fun f =>
    let stoerend := match f with
      | .neu => andersgeschlechtigeUnbeteiligte
      | .alt => andersgeschlechtigeBeteiligte || andersgeschlechtigeUnbeteiligte
    Folge.nurWenn (Wertung.ofBool (zweiBedienstetePassendenGeschlechts && !mitgefangeneAnwesend && !stoerend))

/-- § 102 Abs 3: Nicht ausgegebene oder nicht gebrauchte Schlüssel, Waffen, Munition, Sicherungsmittel und Dienstkleidung sind unter sicherem Verschluss zu halten.
@key p102/abs3 -/
def unterVerschluss (ausgegeben gebraucht : Bool) : Folge := Folge.wenn (Wertung.ofBool (!(ausgegeben || gebraucht)))

/-- § 102 Abs 4: Gefährliche Geräte und Stoffe dürfen Gefangenen nur unter Aufsicht und nicht länger als nötig überlassen werden.
@key p102/abs4 -/
def ueberlassungZulaessig (unterAufsicht laengerAlsNoetig : Bool) : Folge := Folge.nurWenn (Wertung.ofBool (unterAufsicht && !laengerAlsNoetig))

/-! ## § 102a: Feststellung des Konsums berauschender Mittel -/

/-- § 102a Satz 1: Der Anstaltsleiter oder beauftragte Bedienstete sind stichprobenweise oder bei Verdacht zu Maßnahmen ermächtigt.
@key p102a/t1/satz1 -/
def konsumTest (tag : Datum) (anstaltsleiterOderBeauftragter stichprobe : Bool) (verdacht : Wertung) : Option Folge :=
  (fassungAb standP102a novelle2026 tag).map fun _ =>
    Folge.wenn (Wertung.und (Wertung.ofBool anstaltsleiterOderBeauftragter) (Wertung.oder (Wertung.ofBool stichprobe) verdacht))

/-- § 102a Satz 2: Die Maßnahme achtet Ehrgefühl und Menschenwürde und ist nicht mit einem körperlichen Eingriff verbunden.
@key p102a/t1/satz2 -/
def testartZulaessig (koerperlicherEingriff : Bool) (ehrgefuehlUndWuerdeGeachtet : Wertung) : Folge :=
  Folge.nurWenn (Wertung.und (Wertung.ofBool (!koerperlicherEingriff)) ehrgefuehlUndWuerdeGeachtet)

/-! ## Sätze -/

/-- § 101b Abs 2: Besucher werden an der Oberbekleidung durchsucht, das Personal nur mit Grund; vor dem 1. November 2026 gibt es keine Antwort. -/
theorem stvgOberbekleidungKreise :
    oberbekleidungDurchsuchbar ⟨2026, 11, 1⟩ .besucherUndAndere .nein .nein = some .besteht
      ∧ oberbekleidungDurchsuchbar ⟨2026, 11, 1⟩ .vollzugsbediensteter .nein .nein = some .ausgeschlossen
      ∧ oberbekleidungDurchsuchbar ⟨2026, 11, 1⟩ .sicherheitsorgan .ja .nein = some .besteht
      ∧ oberbekleidungDurchsuchbar ⟨2026, 11, 1⟩ .personNachParagraph4Gog .nein .ja = some .besteht
      ∧ oberbekleidungDurchsuchbar ⟨2026, 11, 1⟩ .strafgefangener .ja .ja = some .nichtGeregelt
      ∧ oberbekleidungDurchsuchbar ⟨2026, 11, 1⟩ .rueckkehrenderStrafgefangener .nein .nein = some .besteht
      ∧ oberbekleidungDurchsuchbar ⟨2026, 10, 31⟩ .besucherUndAndere .ja .ja = none := by
  decide

/-- § 101b Abs 3 bis 5: Darüber hinaus immer nur mit Grund; Durchsuchende, Arzt und Zwang. -/
theorem stvgWeitergehendeDurchsuchung :
    weitergehendeDurchsuchung ⟨2026, 11, 1⟩ .besucherUndAndere .nein .nein = some .ausgeschlossen
      ∧ weitergehendeDurchsuchung ⟨2026, 11, 1⟩ .besucherUndAndere .ja .nein = some .nichtAusgeschlossen
      ∧ weitergehendeDurchsuchung ⟨2026, 11, 1⟩ .rueckkehrenderStrafgefangener .nein .nein = some .ausgeschlossen
      ∧ weitergehendeDurchsuchung ⟨2026, 11, 1⟩ .strafgefangener .ja .ja = some .nichtGeregelt
      ∧ weitergehendeDurchsuchung ⟨2026, 10, 31⟩ .besucherUndAndere .ja .nein = none
      ∧ durchsuchendeZulaessig ⟨2026, 11, 1⟩ .nein false false = some .ausgeschlossen ∧ durchsuchendeZulaessig ⟨2026, 11, 1⟩ .nein false true = some .nichtAusgeschlossen
      ∧ durchsuchendeZulaessig ⟨2026, 11, 1⟩ .ja false false = some .nichtGeregelt ∧ durchsuchendeZulaessig ⟨2026, 11, 1⟩ .offen true false = some .offen
      ∧ durchsuchendeZulaessig ⟨2026, 10, 31⟩ .nein true false = none
      ∧ koerperoeffnungDurchsucher ⟨2026, 11, 1⟩ false false true = some .ausgeschlossen ∧ koerperoeffnungDurchsucher ⟨2026, 11, 1⟩ true false true = some .nichtAusgeschlossen
      ∧ koerperoeffnungDurchsucher ⟨2026, 11, 1⟩ false true false = some .nichtAusgeschlossen ∧ koerperoeffnungDurchsucher ⟨2026, 10, 31⟩ false true false = none
      ∧ zwangBeiDurchsuchung ⟨2026, 11, 1⟩ .ja .ja = some .ausgeschlossen ∧ zwangBeiDurchsuchung ⟨2026, 11, 1⟩ .ja .nein = some .nichtAusgeschlossen
      ∧ zwangBeiDurchsuchung ⟨2026, 11, 1⟩ .nein .nein = some .ausgeschlossen ∧ zwangBeiDurchsuchung ⟨2026, 10, 31⟩ .ja .nein = none := by
  decide

/-- § 102 Abs 2 Satz 7: Bei der Rückkehr darf die Mundhöhle ohne Verdacht durchsucht werden, andere Körperöffnungen nicht; bei Besuchern braucht es auch für die Mundhöhle einen Grund. -/
theorem stvgMundhoehle :
    mundhoehleDurchsuchbar ⟨2026, 11, 1⟩ .rueckkehrenderStrafgefangener .nein .nein = some .besteht
      ∧ weitergehendeDurchsuchung ⟨2026, 11, 1⟩ .rueckkehrenderStrafgefangener .nein .nein = some .ausgeschlossen
      ∧ mundhoehleDurchsuchbar ⟨2026, 11, 1⟩ .besucherUndAndere .nein .nein = some .ausgeschlossen
      ∧ mundhoehleDurchsuchbar ⟨2026, 11, 1⟩ .besucherUndAndere .ja .nein = some .nichtAusgeschlossen
      ∧ mundhoehleDurchsuchbar ⟨2026, 11, 1⟩ .vollzugsbediensteter .nein .ja = some .nichtAusgeschlossen
      ∧ mundhoehleDurchsuchbar ⟨2026, 11, 1⟩ .strafgefangener .ja .ja = some .nichtGeregelt
      ∧ mundhoehleDurchsuchbar ⟨2026, 10, 31⟩ .rueckkehrenderStrafgefangener .nein .nein = none := by
  decide

/-- § 102 Abs 2 Satz 3: Ab 1. November 2026 auch bei begründetem Verdacht; davor nur von Zeit zu Zeit. -/
theorem stvgHaftraumDurchsuchung :
    haftraumDurchsuchung ⟨2026, 11, 1⟩ false .ja = some .besteht ∧ haftraumDurchsuchung ⟨2026, 10, 31⟩ false .ja = some .nichtGeregelt
      ∧ haftraumDurchsuchung ⟨2026, 10, 31⟩ true .nein = some .besteht ∧ haftraumDurchsuchung ⟨2026, 11, 1⟩ true .nein = some .besteht
      ∧ haftraumDurchsuchung ⟨2026, 11, 1⟩ false .nein = some .nichtGeregelt ∧ haftraumDurchsuchung ⟨2026, 11, 1⟩ false .offen = some .offen
      ∧ haftraumDurchsuchung ⟨1996, 12, 31⟩ true .ja = none ∧ nachtbeleuchtung false .ja = .nichtGeregelt
      ∧ nachtbeleuchtung true .ja = .nichtAusgeschlossen ∧ nachtbeleuchtung true .nein = .nichtGeregelt ∧ nachtbeleuchtung true .offen = .offen := by
  decide

/-- § 102 Abs 2 Satz 5: Ein beteiligter Arzt anderen Geschlechts stört seit 1. November 2026 nicht mehr. -/
theorem stvgEntbloesstBesichtigung :
    entbloesstBesichtigung ⟨2026, 11, 1⟩ true false true false = some .nichtAusgeschlossen
      ∧ entbloesstBesichtigung ⟨2026, 10, 31⟩ true false true false = some .ausgeschlossen
      ∧ entbloesstBesichtigung ⟨2026, 11, 1⟩ true false false true = some .ausgeschlossen
      ∧ entbloesstBesichtigung ⟨2026, 11, 1⟩ false false false false = some .ausgeschlossen
      ∧ entbloesstBesichtigung ⟨2026, 11, 1⟩ true true false false = some .ausgeschlossen
      ∧ personendurchsuchungGefangener false = .ausgeschlossen
      ∧ unterVerschluss false false = .besteht ∧ unterVerschluss true false = .ausgeschlossen ∧ unterVerschluss false true = .ausgeschlossen
      ∧ ueberlassungZulaessig true false = .nichtAusgeschlossen ∧ ueberlassungZulaessig false false = .ausgeschlossen
      ∧ ueberlassungZulaessig true true = .ausgeschlossen := by
  decide

/-- § 101 Abs 2, 3 sowie §§ 101a und 102a: Betreten, Abgabe, Mobilfunk und Tests. -/
theorem stvgBetretenUndMobilfunk :
    betreten ⟨2026, 12, 23⟩ false false true true false = some .ausgeschlossen ∧ betreten ⟨2026, 12, 23⟩ false false false true false = some .nichtAusgeschlossen
      ∧ betreten ⟨2026, 12, 23⟩ false false true false true = some .nichtAusgeschlossen ∧ betreten ⟨2026, 12, 23⟩ true false false false false = some .nichtGeregelt
      ∧ genehmigungZulaessig .nein = .ausgeschlossen ∧ absehenVomAusweisZulaessig true false = .ausgeschlossen
      ∧ abzugeben ⟨2026, 12, 23⟩ .nein true false = some .besteht ∧ abzugeben ⟨2026, 12, 23⟩ .nein true true = some .ausgeschlossen
      ∧ abzugeben ⟨2026, 12, 23⟩ .ja false false = some .besteht ∧ geraeteErlaubnisZulaessig .ja .nein = .ausgeschlossen
      ∧ endeinrichtungVerboten ⟨2026, 12, 23⟩ false false false = some .besteht ∧ endeinrichtungVerboten ⟨2026, 12, 23⟩ false true false = some .ausgeschlossen
      ∧ endeinrichtungVerboten ⟨2025, 8, 31⟩ false false false = none ∧ technischesGeraetZulaessig ⟨2025, 9, 1⟩ false false false = some .ausgeschlossen
      ∧ technischesGeraetZulaessig ⟨2025, 8, 31⟩ true false false = none
      ∧ konsumTest ⟨2026, 12, 23⟩ true false .nein = some .ausgeschlossen ∧ konsumTest ⟨2026, 12, 23⟩ true false .ja = some .besteht
      ∧ konsumTest ⟨2026, 12, 23⟩ false true .ja = some .ausgeschlossen ∧ testartZulaessig true .ja = .ausgeschlossen
      ∧ testartZulaessig false .ja = .nichtAusgeschlossen := by
  decide

/-- Stichtage: Am Tag vor dem ältesten gelesenen Stand gibt keine Funktion eine Antwort, am ersten Tag dieses Standes schon. -/
theorem stvgDurchsuchungStichtage :
    (betreten ⟨2018, 5, 24⟩ true true true true true).isNone = true ∧ (betreten ⟨2018, 5, 25⟩ true true true true true).isSome = true
      ∧ (abzugeben ⟨2018, 5, 24⟩ .ja true true).isNone = true ∧ (abzugeben ⟨2018, 5, 25⟩ .ja true true).isSome = true
      ∧ (endeinrichtungVerboten ⟨2025, 8, 31⟩ true true true).isNone = true ∧ (endeinrichtungVerboten ⟨2025, 9, 1⟩ true true true).isSome = true
      ∧ (technischesGeraetZulaessig ⟨2025, 8, 31⟩ true true true).isNone = true ∧ (technischesGeraetZulaessig ⟨2025, 9, 1⟩ true true true).isSome = true
      ∧ (haftraumDurchsuchung ⟨1996, 12, 31⟩ true .ja).isNone = true ∧ (haftraumDurchsuchung ⟨1997, 1, 1⟩ true .ja).isSome = true
      ∧ (entbloesstBesichtigung ⟨1996, 12, 31⟩ true true true true).isNone = true ∧ (entbloesstBesichtigung ⟨1997, 1, 1⟩ true true true true).isSome = true
      ∧ (konsumTest ⟨2009, 12, 31⟩ true true .ja).isNone = true ∧ (konsumTest ⟨2010, 1, 1⟩ true true .ja).isSome = true := by
  decide +kernel

/-- Grenzfälle: Ausweis, technische Geräte, andersgeschlechtliche Anwesende vor dem 1. November 2026. -/
theorem stvgDurchsuchungGrenzfaelle :
    absehenVomAusweisZulaessig true true = .nichtAusgeschlossen
      ∧ absehenVomAusweisZulaessig false true = .ausgeschlossen
      ∧ technischesGeraetZulaessig ⟨2027, 1, 1⟩ true false false = some .nichtAusgeschlossen
      ∧ technischesGeraetZulaessig ⟨2027, 1, 1⟩ false true false = some .nichtAusgeschlossen
      ∧ technischesGeraetZulaessig ⟨2027, 1, 1⟩ false false true = some .nichtAusgeschlossen
      ∧ entbloesstBesichtigung ⟨2026, 10, 31⟩ true false false false = some .nichtAusgeschlossen
      ∧ entbloesstBesichtigung ⟨2026, 10, 31⟩ true false false true = some .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.StVG.Durchsuchung
