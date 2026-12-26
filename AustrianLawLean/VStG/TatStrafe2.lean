import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Tat und Strafe: Inland, Schuld, Notstand, Freiheitsstrafe, Vorhaft (§§ 2, 3, 6, 12, 14, 15, 18, 19a VStG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 2 (`NOR40095481`),
§ 3 (`NOR12063085`), § 6 (`NOR12063088`), § 12 (`NOR40024043`), § 14
(`NOR40205628`), § 15 (`NOR40139119`), § 18 (`NOR12063100`), § 19a (`NOR12063102`). § 12 Abs 2 in dieser Fassung seit 1. Jänner 2002 (§ 69 Abs 10),
§ 14 Abs 1 seit 1. Jänner 2019 (§ 69 Abs 20 Z 2). § 2 Abs 3 in dieser Fassung seit der Kundmachung von BGBl. I Nr. 3/2008 (§ 69 Abs 13);
ältere Fassungen sind nicht gelesen.

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, EU-VStVG (Gesetzesnummer `20005659`): § 1 (`NOR40095454`), § 2
(`NOR40148247`), § 5 (`NOR40148248`), § 18 (`NOR40148253`).

Zitate:
* **§ 2 Abs 1 VStG:** „Sofern die Verwaltungsvorschriften nicht anderes bestimmen, sind nur die im Inland begangenen Verwaltungsübertretungen strafbar.“
* **§ 2 Abs 2 VStG:** „Eine Übertretung ist im Inland begangen, wenn der Täter im Inland gehandelt hat oder hätte handeln sollen oder wenn der zum Tatbestand gehörende Erfolg im Inland eingetreten ist.“
* **§ 2 Abs 3 VStG:** „Niemand darf wegen einer Verwaltungsübertretung an einen anderen Staat ausgeliefert werden, und eine von einer ausländischen Behörde wegen einer Verwaltungsübertretung verhängte Strafe darf im Inland nicht vollstreckt werden, es sei denn, dass in Staatsverträgen ausdrücklich anderes bestimmt ist.“
* **§ 3 Abs 1 VStG:** „Nicht strafbar ist, wer zur Zeit der Tat wegen Bewußtseinsstörung, wegen krankhafter Störung der Geistestätigkeit oder wegen Geistesschwäche unfähig war, das Unerlaubte der Tat einzusehen oder dieser Einsicht gemäß zu handeln.“
* **§ 3 Abs 2 Satz 1 VStG:** „War die Fähigkeit zur Zeit der Tat aus einem dieser Gründe in hohem Grad vermindert, so ist das als mildernder Umstand bei der Bemessung der Strafe zu berücksichtigen.“
* **§ 3 Abs 2 Satz 2 VStG:** „Das gilt aber nicht für Bewußtseinsstörungen, die auf selbst verschuldeter Trunkenheit beruhen.“
* **§ 6 VStG:** „Eine Tat ist nicht strafbar, wenn sie durch Notstand entschuldigt oder, obgleich sie dem Tatbestand einer Verwaltungsübertretung entspricht, vom Gesetz geboten oder erlaubt ist.“
* **§ 12 Abs 1 Satz 1 VStG:** „Die Mindestdauer der Freiheitsstrafe beträgt zwölf Stunden.“
* **§ 12 Abs 1 Satz 2 VStG:** „Eine Freiheitsstrafe von mehr als zwei Wochen darf nur verhängt werden, wenn dies wegen besonderer Erschwerungsgründe geboten ist.“
* **§ 12 Abs 1 Satz 3 VStG:** „Eine längere als eine sechswöchige Freiheitsstrafe darf nicht verhängt werden.“
* **§ 12 Abs 2 Satz 1 VStG:** „Darf nach § 11 eine Freiheitsstrafe nicht verhängt werden, so ist die für die Tat neben der Freiheitsstrafe angedrohte Geldstrafe zu verhängen.“
* **§ 12 Abs 2 Satz 2 VStG:** „Ist eine solche nicht vorgesehen, so ist eine Geldstrafe bis zu 2 180 Euro zu verhängen.“
* **§ 14 Abs 1 VStG:** „Geldstrafen dürfen nur insoweit eingetrieben werden, als dadurch weder der notwendige Unterhalt des Bestraften und derjenigen, zu deren Unterhalt ihn das Gesetz verpflichtet, noch die Erfüllung der Pflicht, den Schaden gutzumachen, gefährdet wird.“
* **§ 14 Abs 2 VStG:** „Mit dem Tod des Bestraften erlischt die Vollstreckbarkeit der Geldstrafe.“
* **§ 15 Satz 1 VStG:** „Geldstrafen sowie der Erlös verfallener Sachen fließen, sofern die Verwaltungsvorschriften nicht anderes bestimmen,“
* **§ 15 Z 1 VStG:** „dem Land für Zwecke der Sozialhilfe, bestehen aber Sozialhilfeverbände, dem Sozialhilfeverband, in dessen Gebiet die Strafe verhängt wurde, zu;“
* **§ 15 Z 2 VStG:** „dem Bund zu, sofern ein Bundesgesetz im Wirkungsbereich einer Landespolizeidirektion vollzogen wurde.“
* **§ 18 Satz 1 VStG:** „Verfallene Gegenstände sind, sofern in den Verwaltungsvorschriften nicht anderes bestimmt ist oder die Gegenstände nicht wegen ihrer Beschaffenheit vernichtet werden müssen, nutzbringend zu verwerten.“
* **§ 18 Satz 2 VStG:** „Nähere Vorschriften darüber können durch Verordnung getroffen werden.“
* **§ 19a Abs 1 Satz 1 VStG:** „Die verwaltungsbehördliche und eine allfällige gerichtliche Verwahrungs- oder Untersuchungshaft sind auf die zu verhängende Strafe insoweit, als sie nicht bereits auf eine andere Strafe angerechnet worden sind, anzurechnen, wenn sie der Täter“
* **§ 19a Abs 1 Z 1 VStG:** „wegen der Tat, für die er bestraft wird, oder“
* **§ 19a Abs 1 Z 2 VStG:** „sonst nach der Begehung dieser Tat wegen des Verdachtes einer Verwaltungsübertretung“
* **§ 19a Abs 1 Schlussteil VStG:** „erlitten hat.“
* **§ 19a Abs 2 VStG:** „Werden Strafen verschiedener Art verhängt, so ist die Vorhaft zunächst auf die Freiheitsstrafe anzurechnen.“
* **§ 19a Abs 3 VStG:** „Für die Anrechnung der Vorhaft auf in Geld bemessene Unrechtsfolgen ist die an deren Stelle tretende Ersatzfreiheitsstrafe maßgebend.“
* **§ 19a Abs 4 VStG:** „Eine Anrechnung gemäß Abs. 1 ist nur vorzunehmen, wenn der Behörde die anzurechnende Haft bekannt ist oder der Beschuldigte eine Anrechnung vor Erlassung des Straferkenntnisses beantragt.“
* **§ 1 EU-VStVG:** „Dieses Bundesgesetz regelt“
* **§ 1 Z 1 EU-VStVG:** „die Vollstreckung von Entscheidungen anderer Mitgliedstaaten der Europäischen Union in Österreich, soweit sie nicht im Bundesgesetz über die justizielle Zusammenarbeit in Strafsachen mit den Mitgliedstaaten der Europäischen Union (EU-JZG), BGBl. I Nr. 36/2004, geregelt ist, und“
* **§ 5 Abs 2 Z 12 EU-VStVG:** „die verhängte Geldstrafe oder Geldbuße unter 70 Euro oder dem Gegenwert dieses Betrags liegt oder“
* **§ 18 Abs 1 Satz 2 EU-VStVG:** „Auf Übertretungen, die vor diesem Datum begangen wurden, ist dieses Gesetz jedoch nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026. VwGH (je die ersten acht Treffer; §3 hat 191, §6 531, §12 23, §19a 6 Treffer); OGH (Justiz, erste zehn Treffer;
§ 3 0, § 6 4 Treffer). Nichts davon ist vollständig durchgesehen.

* **VwGH Ra 2025/02/0044** (`ECLI:AT:VWGH:2025:RA2025020044.L02`): »Schon deshalb ist die auf Ungehorsamsdelikte abstellende Vermutung des § 5 Abs. 1 VStG nicht auf die Frage der Zurechnungsfähigkeit nach § 3 VStG übertragbar«. Einordnung: zu § 3; das Modell vermutet die Zurechnungsfähigkeit nicht.
* **OGH RS0108125** (`ECLI:AT:OGH0002:1997:RS0108125`): »Es muß sich um eine unmittelbar drohende Gefahr für das Leben, die Freiheit oder das Vermögen handeln«. Einordnung: gibt die VwGH-Linie zum Notstand wieder (schwere Gefahr); `notstandNachRsp`.
* **VwGH 85/01/0172** (`ECLI:AT:VWGH:1987:1985010172.X01`): »aus schwerer unmittelbarer Gefahr einzig und allein durch Begehung einer im allgemeinen strafbaren Handlung retten kann« und »die Zwangslage nicht selbst verschuldet ist«. Einordnung: die vier Merkmale von `notstandNachRsp`; so auch VwGH 98/02/0331 (`ECLI:AT:VWGH:1998:1998020331.X02`).
* **VwGH 2001/02/0273** (`ECLI:AT:VWGH:2002:2001020273.X02`): »Ein Ausspruch, welchem Rechtsträger das Strafgeld zu zahlen ist, ist im Gesetz«. Einordnung: zu § 15; der Spruch des Straferkenntnisses bestimmt den Empfänger nicht.
* **VwGH 2010/03/0191** (`ECLI:AT:VWGH:2011:2010030191.X02`): »Das EU-VStVG 2008 betrifft sowohl die Vollstreckung von Entscheidungen anderer Mitgliedstaaten in Österreich«. Einordnung: zum Vollzug in anderen Mitgliedstaaten; `auslandsstrafeVollstreckbar`.
* **OGH RS0108126** (`ECLI:AT:OGH0002:1997:RS0108126`): »Notstand liegt vor, wenn die Verwaltungsübertretung zur Abwendung einer dem Täter unmittelbar drohenden Gefahr begangen wird«. Einordnung: zu § 6, zustimmend.
* **OGH RS0108127** (`ECLI:AT:OGH0002:1997:RS0108127`): »Der Umstand, daß jemand keine Lenkerberechtigung besitzt, jedoch auf die Benützung eines Kraftfahrzeugs angewiesen ist, rechtfertigt damit nicht auch unter dem Gesichtspunkt des behaupteten Notstands dessen rechtswidrige Lenkung«. Einordnung: Beispiel für fehlenden Notstand.
* **VwGH Ra 2023/09/0055** (`ECLI:AT:VWGH:2023:RA2023090055.L02`): »liegt nicht schon dann vor, wenn bloß eine - wenn auch schwere - Gefahr für das Vermögen oder die Möglichkeit einer wirtschaftlichen Schädigung abgewendet werden soll«. Einordnung: zum AuslBG; eine bloße Vermögensgefahr genügt also nicht schon für sich. Das Modell verlangt die Gefahr als Wertung.
* **VwGH Ra 2023/07/0016** (`ECLI:AT:VWGH:2023:RA2023070016.L01`): »dann gerechtfertigt, wenn es im Zusammenhang mit einer Versammlung gesetzt wird und zur Durchführung der Versammlung erforderlich ist«. Einordnung: Beispiel für eine gesetzliche Erlaubnis nach § 6; als Eingabe.
* **OGH RS0082266** (`ECLI:AT:OGH0002:1986:RS0082266`): »Daß die Befolgung eines Gesetzes nicht strafbar machen kann, ist ein allgemeiner Rechtsgrundsatz.« Einordnung: zum Strafrecht (§ 158 StGB), nur Vergleich.
* **VwGH 98/02/0126** (`ECLI:AT:VWGH:2000:1998020126.X02`): »Besondere Erschwernisgründe iSd § 12 Abs 1 VStG können zB schon bei Vorliegen mehrfacher gleichartiger Vorstrafen gegeben sein«. Einordnung: Beispiel für die Wertung in `dauerZulaessig`.
* **VwGH 83/10/0087** (`ECLI:AT:VWGH:1984:1983100087.X01`): »die Vorhaft auf die Geldstrafe selbst, aber auch auf die für den Uneinbringlichkeitsfall ausgesprochene Ersatzarreststrafe anzurechnen«. Einordnung: zu § 19a Abs 3 VStG 1950; so auch `angerechnetCent`.
* **VwGH 90/10/0039** (`ECLI:AT:VWGH:1992:1990100039.X08`): »Eine Festnahme nach § 35 litc VStG ist im Rahmen des Strafausspruches gem § 19a VStG zu berücksichtigen«. Einordnung: zu § 35 in alter Zählung; Zusammenhang mit der Tat als Voraussetzung.

Für §§ 2, 14, 15, 18 wurde nur die Justiz abgefragt (§ 2: ein Treffer zur Geltung der StVO für Ausländer, `ECLI:AT:OGH0002:1970:RS0073020`, für das Modell ohne Bedeutung; §§ 14, 15, 18: 0 Treffer). Gezielt beim VwGH zu § 15 (ein Treffer) und § 18 (zwölf Treffer, nur Kopfzeilen gesehen). VfGH und LVwG: für dieses Modul nicht abgefragt.

## Befunde

* **Befund:** Eine Übertretung gilt schon dann als im Inland begangen, wenn nur eines der drei Merkmale vorliegt: gehandelt,
  hätte handeln sollen oder Erfolg im Inland.
* **Befund:** Die eigene Trunkenheit nimmt nach § 3 Abs 2 die Milderung; über die Strafbarkeit selbst sagt dieser Satz nichts.

* **Befund:** Ein Strafbescheid aus einem anderen EU-Staat kann in Österreich vollstreckt werden, nach dem EU-VStVG ab 70 Euro
  (`auslandsstrafeVollstreckbar`, `eu_vollstreckung_ab_70_euro`).
* **Befund:** Freiheitsstrafe im Verwaltungsstrafrecht reicht von zwölf Stunden bis sechs Wochen; über zwei Wochen nur wegen
  besonderer Erschwerungsgründe.
* **Befund:** Die Vorhaft wird nur angerechnet, wenn die Behörde sie kennt oder sie vor dem Straferkenntnis beantragt wird.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 2 Abs 3 und EU-VStVG:** § 2 Abs 3 nennt nur Staatsverträge; das EU-VStVG, ein Bundesgesetz zur Umsetzung von Unionsrecht, geht hier
  als eigener Weg in die Rechnung ein.
* **§ 2 Abs 3, Reichweite der Ausnahme:** „es sei denn, dass in Staatsverträgen ausdrücklich anderes bestimmt ist“ ist hier auf
  Auslieferung und Vollstreckung bezogen. Wer die Ausnahme nur auf die Vollstreckung bezieht, käme bei der Auslieferung zu einem anderen Ergebnis.

* **§ 19a Abs 3, Rundung:** Wie ein Rest der Vorhaft auf eine Geldstrafe umzurechnen ist, wenn die Rechnung nicht aufgeht, sagt das Gesetz nicht.
  Der Rest wird hier als Bruch gerechnet.

## Annahmen

* Eine abweichende Verwaltungsvorschrift wird mit ihrem Ergebnis eingegeben; ohne eine solche gilt nur § 2 Abs 1 und 2.

* Dauern sind Stunden; zwei Wochen sind 336 und sechs Wochen 1008 Stunden.

## Nicht modelliert

* Die übrigen Weigerungsgründe des § 5 EU-VStVG (hier als eine Wertung), das EU-JZG (gerichtliche Entscheidungen) und die Vollstreckung selbst.
* Der Inhalt der Verwaltungsvorschriften, die vom Inlandsgrundsatz abweichen, und der Staatsverträge; Rechtfertigungsgründe
  außerhalb des VStG; der Schuldbegriff (§ 5, siehe andere Module).

* § 11 (wann eine Freiheitsstrafe überhaupt verhängt werden darf), die Ersatzfreiheitsstrafe (§ 16), die Verordnung nach § 18 Satz 2 und
  die Bestimmungen der Verwaltungsvorschriften, die von der Widmung oder der Verwertung abweichen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 6, 12, 14, 15, 18, 19a VStG, OGH RS0108125, VwGH Ra 2023/09/0055, VwGH 85/01/0172, § 5 EU-VStVG | `vstg_dauer_grenzen`, `vorhaft_nur_bekannt_oder_beantragt`, `inland_jedes_merkmal_genuegt`, `trunkenheit_keine_milderung`, `notstand_alle_merkmale`, `eu_vollstreckung_ab_70_euro`

namespace AustrianLawLean.VStG.TatStrafe2

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)
open AustrianLawLean.AVG.Fristen (Tag tagNr)

/-! ## Inland (§ 2) -/

/-- § 2 Abs 2: im Inland begangen, wenn der Täter im Inland gehandelt hat (`gehandelt`) oder hätte handeln sollen (`sollteHandeln`) oder der
    zum Tatbestand gehörende Erfolg im Inland eingetreten ist (`erfolg`).
    * @key 10005770/p2/abs2 -/
def imInland (gehandelt sollteHandeln erfolg : Wertung) : Wertung := oder gehandelt (oder sollteHandeln erfolg)

/-- § 2 Abs 1: Die Schranke des Tatorts. `vorschrift` ist das Ergebnis einer abweichenden Verwaltungsvorschrift zum Tatort; ohne eine solche
    (`none`) sind „nur die im Inland begangenen“ Übertretungen strafbar. `ja` heißt nur: Der Tatort steht der Strafe nicht entgegen; die
    übrigen Voraussetzungen bleiben daneben.
    * @key 10005770/p2/abs1 -/
def tatortSchrankeErfuellt (vorschrift : Option Wertung) (inland : Wertung) : Wertung :=
  match vorschrift with
  | some w => w
  | none => inland

/-- **§ 2 Abs 2:** Jedes der drei Merkmale genügt für sich; fehlen alle drei, ist die Tat nicht im Inland begangen. -/
theorem inland_jedes_merkmal_genuegt :
    imInland .ja .nein .nein = .ja ∧ imInland .nein .ja .nein = .ja ∧ imInland .nein .nein .ja = .ja ∧
    imInland .nein .nein .nein = .nein ∧ imInland .offen .nein .nein = .offen := by decide

/-- **§ 2 Abs 1 und 2:** Ohne abweichende Vorschrift scheitert die Strafe am Tatort nur, wenn weder dort gehandelt wurde noch gehandelt
    werden sollte noch der Erfolg eintrat; der Erfolg im Inland genügt auch bei Handeln im Ausland. -/
theorem tatortschranke_erfolg_genuegt :
    tatortSchrankeErfuellt none (imInland .nein .nein .nein) = .nein ∧ tatortSchrankeErfuellt none (imInland .nein .nein .ja) = .ja ∧
    tatortSchrankeErfuellt (some .ja) .nein = .ja := by decide

/-- § 2 Abs 3: Darf wegen einer Verwaltungsübertretung an einen anderen Staat ausgeliefert werden? `abweichung`: was ein Staatsvertrag
    ausdrücklich anderes bestimmt; ohne eine solche Bestimmung (`none`) nein.
    * @key 10005770/p2/abs3 -/
def auslieferungZulaessig (abweichung : Option Wertung) : Wertung := abweichung.getD .nein

/-- Eine Strafentscheidung aus einem anderen Mitgliedstaat der EU (§ 2 Z 1 EU-VStVG). -/
structure EuEntscheidung where
  /-- Tag, an dem die Übertretung begangen wurde. -/
  tattag : Tag
  /-- Rechtskräftige Geldstrafe oder Geldbuße einer Behörde, gegen die ein auch in Strafsachen zuständiges Gericht angerufen werden
      konnte, samt Bescheinigung. -/
  entscheidung : Wertung
  betragCent : Nat
  /-- Ein anderer Grund des § 5 Abs 1 bis 3 EU-VStVG, die Vollstreckung zu verweigern. -/
  weigerungsgrund : Wertung
  deriving DecidableEq, Repr

/-- Ab diesem Tag begangene Übertretungen erfasst das EU-VStVG (§ 18 Abs 1). -/
def euVstvgAb : Tag := tagNr 2008 3 1

/-- § 1 Z 1, § 5 Abs 2 Z 12 und § 18 Abs 1 EU-VStVG: Ist die Entscheidung eines anderen Mitgliedstaats in Österreich zu vollstrecken? -/
def euVollstreckbar (e : EuEntscheidung) : Wertung :=
  if e.tattag < euVstvgAb then .nein
  else if e.betragCent < 7000 then .nein
  else und e.entscheidung (nicht e.weigerungsgrund)

/-- § 2 Abs 3: Darf eine ausländische Strafe wegen einer Verwaltungsübertretung im Inland vollstreckt werden? `staatsvertrag`: was ein
    Staatsvertrag ausdrücklich anderes bestimmt; `eu`: die Entscheidung eines anderen EU-Staats (`none`: keine solche).
    * @key 10005770/p2/abs3 -/
def auslandsstrafeVollstreckbar (staatsvertrag : Option Wertung) (eu : Option EuEntscheidung) : Wertung :=
  oder (staatsvertrag.getD .nein) ((eu.map euVollstreckbar).getD .nein)

/-- **§ 2 Abs 3:** Ohne ausdrückliche Bestimmung im Staatsvertrag keine Auslieferung; ohne Staatsvertrag und ohne Entscheidung eines
    EU-Staats keine Vollstreckung; ein Staatsvertrag kann beides erlauben. -/
theorem vertrag_entscheidet_auslieferung_und_vollstreckung :
    auslieferungZulaessig none = .nein ∧ auslandsstrafeVollstreckbar none none = .nein ∧
    auslandsstrafeVollstreckbar (some .ja) none = .ja ∧ auslieferungZulaessig (some .ja) = .ja := by decide

/-- **EU-VStVG:** Ab 70 Euro wird die Entscheidung eines EU-Staats vollstreckt, wenn kein Weigerungsgrund vorliegt, auch ohne
    Staatsvertrag; darunter nicht; für Taten vor dem 1. März 2008 auch nicht. -/
theorem eu_vollstreckung_ab_70_euro :
    auslandsstrafeVollstreckbar none (some ⟨tagNr 2026 1 1, .ja, 7000, .nein⟩) = .ja ∧
    auslandsstrafeVollstreckbar none (some ⟨tagNr 2026 1 1, .ja, 6999, .nein⟩) = .nein ∧
    auslandsstrafeVollstreckbar none (some ⟨tagNr 2008 2 29, .ja, 7000, .nein⟩) = .nein ∧
    auslandsstrafeVollstreckbar none (some ⟨tagNr 2008 3 1, .ja, 7000, .nein⟩) = .ja ∧
    auslandsstrafeVollstreckbar none (some ⟨tagNr 2026 1 1, .offen, 7000, .nein⟩) = .offen ∧
    auslandsstrafeVollstreckbar none (some ⟨tagNr 2026 1 1, .ja, 7000, .ja⟩) = .nein := by decide

/-! ## Zurechnungsfähigkeit (§ 3) -/

/-- Die Merkmale der Tat nach § 3 Abs 1. -/
structure Zustand where
  /-- Bewusstseinsstörung zur Zeit der Tat. -/
  bewusstseinsstoerung : Wertung
  /-- Krankhafte Störung der Geistestätigkeit zur Zeit der Tat. -/
  krankhafteStoerung : Wertung
  /-- Geistesschwäche zur Zeit der Tat. -/
  geistesschwaeche : Wertung
  /-- Unfähig, das Unerlaubte der Tat einzusehen. -/
  keineEinsicht : Wertung
  /-- Unfähig, der Einsicht gemäß zu handeln. -/
  keineSteuerung : Wertung
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Nicht strafbar ist, wer aus einem der drei Gründe unfähig war, das Unerlaubte einzusehen oder danach zu handeln.
    * @key 10005770/p3/abs1 -/
def zurechnungsunfaehig (z : Zustand) : Wertung :=
  und (oder z.bewusstseinsstoerung (oder z.krankhafteStoerung z.geistesschwaeche)) (oder z.keineEinsicht z.keineSteuerung)

/-- **§ 3 Abs 1:** Es braucht einen der drei Gründe und eine der beiden Unfähigkeiten; die Unfähigkeit ohne Grund genügt nicht. -/
theorem unfaehigkeit_braucht_grund :
    zurechnungsunfaehig ⟨.nein, .ja, .nein, .nein, .ja⟩ = .ja ∧
    zurechnungsunfaehig ⟨.nein, .nein, .nein, .ja, .ja⟩ = .nein ∧
    zurechnungsunfaehig ⟨.ja, .nein, .nein, .nein, .nein⟩ = .nein := by decide

/-- Aus welchem Grund des Abs 1 die Fähigkeit in hohem Grad vermindert war. -/
inductive Grund where
  | bewusstseinsstoerung
  | krankhafteStoerung
  | geistesschwaeche
  deriving DecidableEq, Repr

/-- § 3 Abs 2: Ist die verminderte Fähigkeit ein Milderungsgrund? `hochgradig`: in hohem Grad vermindert; `trunkenheit`: die Störung beruht auf
    selbst verschuldeter Trunkenheit.
    * @key 10005770/p3/abs2/satz1
    * @key 10005770/p3/abs2/satz2 -/
def milderungWegenVerminderung (g : Grund) (hochgradig trunkenheit : Wertung) : Wertung :=
  match g with
  | .bewusstseinsstoerung => und hochgradig (nicht trunkenheit)
  | _ => hochgradig

/-- **§ 3 Abs 2 Satz 2:** Eine auf selbst verschuldeter Trunkenheit beruhende Bewusstseinsstörung mildert nicht, auch wenn die Fähigkeit in
    hohem Grad vermindert war; ohne Trunkenheit und bei den anderen Gründen mildert sie. -/
theorem trunkenheit_keine_milderung :
    milderungWegenVerminderung .bewusstseinsstoerung .ja .ja = .nein ∧ milderungWegenVerminderung .bewusstseinsstoerung .ja .nein = .ja ∧
    milderungWegenVerminderung .krankhafteStoerung .ja .ja = .ja ∧ milderungWegenVerminderung .geistesschwaeche .nein .nein = .nein := by decide

/-! ## Notstand und Rechtfertigung (§ 6) -/

/-- § 6: Eine Tat ist nicht strafbar, wenn sie durch Notstand entschuldigt oder vom Gesetz geboten oder erlaubt ist.
    * @key 10005770/p6/t1 -/
def nichtStrafbarNach6 (notstand gebotenOderErlaubt : Wertung) : Wertung := oder notstand gebotenOderErlaubt

/-- Der Notstand nach der Rechtsprechung (VwGH 85/01/0172, 98/02/0331): schwere unmittelbare Gefahr, die einzig durch die an sich strafbare
    Handlung abgewendet werden kann, und eine nicht selbst verschuldete Zwangslage. -/
def notstandNachRsp (schwereGefahr unmittelbareGefahr einzigerWeg nichtSelbstVerschuldet : Wertung) : Wertung :=
  und schwereGefahr (und unmittelbareGefahr (und einzigerWeg nichtSelbstVerschuldet))

/-- **§ 6 nach der Rechtsprechung:** Fehlt eines der vier Merkmale (schwere, unmittelbare Gefahr, einziger Weg, nicht selbst verschuldet),
    ist es kein Notstand. -/
theorem notstand_alle_merkmale :
    notstandNachRsp .ja .ja .ja .ja = .ja ∧ notstandNachRsp .nein .ja .ja .ja = .nein ∧ notstandNachRsp .ja .nein .ja .ja = .nein ∧
    notstandNachRsp .ja .ja .nein .ja = .nein ∧ notstandNachRsp .ja .ja .ja .nein = .nein ∧
    notstandNachRsp .ja .ja .ja .offen = .offen := by decide

/-- **§ 6:** Notstand oder gesetzliche Gebots- oder Erlaubnisnorm genügt für sich; fehlt beides, bleibt die Tat strafbar. -/
theorem ein_grund_genuegt_6 :
    nichtStrafbarNach6 (notstandNachRsp .ja .ja .ja .ja) .nein = .ja ∧ nichtStrafbarNach6 .nein .ja = .ja ∧ nichtStrafbarNach6 .nein .nein = .nein := by decide

/-! ## § 12: Dauer und Ersatz -/

/-- § 12 Abs 1: Ist eine Freiheitsstrafe dieser Dauer (in Stunden) zulässig? `erschwerung`: besondere Erschwerungsgründe machen mehr als zwei
    Wochen geboten. Die Dauer ist nur eine Voraussetzung (§ 11 bleibt daneben).
    * @key 10005770/p12/abs1 -/
def dauerZulaessig (stunden : Nat) (erschwerung : Wertung) : Wertung :=
  if stunden < 12 then .nein
  else if 1008 < stunden then .nein
  else if 336 < stunden then erschwerung
  else .ja

/-- **§ 12 Abs 1, Grenzen beidseitig:** 12 Stunden, 14 Tage und 42 Tage sind noch zulässig; darüber hinaus gilt jeweils das Nächste. Ohne
    Erschwerungsgründe ist schon eine Stunde über zwei Wochen unzulässig. -/
theorem vstg_dauer_grenzen :
    dauerZulaessig 11 .ja = .nein ∧ dauerZulaessig 12 .nein = .ja ∧ dauerZulaessig 336 .nein = .ja ∧ dauerZulaessig 337 .nein = .nein ∧
    dauerZulaessig 337 .ja = .ja ∧ dauerZulaessig 1008 .ja = .ja ∧ dauerZulaessig 1009 .ja = .nein ∧ dauerZulaessig 337 .offen = .offen := by
  decide

/-- Ab diesem Tag gilt der Betrag des § 12 Abs 2 in Euro (§ 69 Abs 10). -/
def ab2002 : Tag := tagNr 2002 1 1

/-- § 12 Abs 2: Darf nach § 11 keine Freiheitsstrafe verhängt werden (`freiheitsstrafeUnzulaessig`), ist die neben ihr angedrohte Geldstrafe
    zu verhängen; ist keine vorgesehen, eine Geldstrafe bis 2 180 Euro. Ergebnis: Höchstbetrag in Cent; `none`, wenn der Fall des Abs 2 nicht
    feststeht oder vor 2002 (frühere Fassung nicht gelesen).
    * @key 10005770/p12/abs2 -/
def ersatzHoechstbetragCent (tag : Tag) (freiheitsstrafeUnzulaessig : Wertung) (angedrohtHoechstCent : Option Nat) : Option Nat :=
  if tag < ab2002 then none
  else if freiheitsstrafeUnzulaessig = .ja then some (angedrohtHoechstCent.getD 218000) else none

/-- **§ 12 Abs 2:** Darf keine Freiheitsstrafe verhängt werden, sind ohne angedrohte Geldstrafe 2 180 Euro die Obergrenze; mit einer
    angedrohten gilt diese, auch wenn sie höher ist. Ist die Freiheitsstrafe zulässig oder ihre Zulässigkeit offen, ergibt Abs 2 nichts. -/
theorem ersatzgeldstrafe_hoechstens_2180 :
    ersatzHoechstbetragCent (tagNr 2026 12 26) .ja none = some 218000 ∧
    ersatzHoechstbetragCent (tagNr 2026 12 26) .ja (some 500000) = some 500000 ∧
    ersatzHoechstbetragCent (tagNr 2026 12 26) .nein none = none ∧
    ersatzHoechstbetragCent (tagNr 2026 12 26) .offen none = none ∧
    ersatzHoechstbetragCent (tagNr 2001 12 31) .ja none = none := by decide

/-! ## § 14: Eintreibung -/

/-- § 14 Abs 1: Wie viel der Geldstrafe darf eingetrieben werden? `ohneGefaehrdungCent` ist der Betrag, den man eintreiben kann, ohne den
    notwendigen Unterhalt (des Bestraften und der Unterhaltsberechtigten) oder die Schadensgutmachung zu gefährden; unbekannt ist `none`.
    Ab 1. Jänner 2019 (§ 69 Abs 20 Z 2); davor `none`.
    * @key 10005770/p14/abs1 -/
def eintreibbarCent (tag : Tag) (strafeCent : Nat) (ohneGefaehrdungCent : Option Nat) : Option Nat :=
  if tag < tagNr 2019 1 1 then none
  else ohneGefaehrdungCent.map (fun g => min strafeCent g)

/-- **§ 14 Abs 1:** „nur insoweit“: die Eintreibung reicht nie über den gefährdungsfreien Betrag und nie über die Strafe hinaus. -/
theorem eintreibung_nur_insoweit :
    eintreibbarCent (tagNr 2026 12 26) 100000 (some 40000) = some 40000 ∧
    eintreibbarCent (tagNr 2026 12 26) 30000 (some 40000) = some 30000 ∧
    eintreibbarCent (tagNr 2026 12 26) 100000 (some 0) = some 0 ∧
    eintreibbarCent (tagNr 2026 12 26) 100000 none = none ∧
    eintreibbarCent (tagNr 2018 12 31) 100000 (some 40000) = none := by decide

/-- § 14 Abs 2: Mit dem Tod des Bestraften erlischt die Vollstreckbarkeit der Geldstrafe. Lebt er, sagt dieser Absatz nichts (`none`).
    * @key 10005770/p14/abs2 -/
def vollstreckbarNachAbs2 (verstorben : Bool) : Option Bool :=
  if verstorben then some false else none

/-- **§ 14 Abs 2:** Nach dem Tod ist die Geldstrafe nicht mehr vollstreckbar. -/
theorem tod_erloescht : vollstreckbarNachAbs2 true = some false ∧ vollstreckbarNachAbs2 false = none := by decide

/-! ## § 15: Wem die Strafgelder zufließen -/

/-- Empfänger der Geldstrafen und Verfallserlöse. -/
inductive Empfaenger where
  /-- Die Verwaltungsvorschrift bestimmt selbst. -/
  | nachVorschrift
  /-- Der Bund (§ 15 Z 2). -/
  | bund
  /-- Das Land für Zwecke der Sozialhilfe (§ 15 Z 1). -/
  | land
  /-- Der Sozialhilfeverband, in dessen Gebiet die Strafe verhängt wurde (§ 15 Z 1). -/
  | sozialhilfeverband
  deriving DecidableEq, Repr

/-- § 15: `eigeneRegel`: Die Verwaltungsvorschriften bestimmen anderes. `bundesgesetzBeiLpd`: Ein Bundesgesetz wurde im Wirkungsbereich
    einer Landespolizeidirektion vollzogen. `verbaende`: Im Land bestehen Sozialhilfeverbände.
    * @key 10005770/p15 -/
def empfaenger (eigeneRegel bundesgesetzBeiLpd verbaende : Bool) : Empfaenger :=
  if eigeneRegel then .nachVorschrift
  else if bundesgesetzBeiLpd then .bund
  else if verbaende then .sozialhilfeverband else .land

/-- **§ 15:** Ohne eigene Regel fließt das Geld dem Bund zu, wenn ein Bundesgesetz bei der Polizei vollzogen wurde, sonst dem Land oder dem
    Sozialhilfeverband. -/
theorem empfaenger_faelle :
    empfaenger false true true = .bund ∧ empfaenger false false true = .sozialhilfeverband ∧ empfaenger false false false = .land ∧
    empfaenger true true true = .nachVorschrift := by decide

/-! ## § 18: Verwertung verfallener Sachen -/

/-- Was mit einem verfallenen Gegenstand geschieht. -/
inductive Verwertung where
  | nachVorschrift
  | vernichten
  | verwerten
  deriving DecidableEq, Repr

/-- § 18 Satz 1: nutzbringend verwerten, soweit die Vorschriften nichts anderes bestimmen und die Sache nicht wegen ihrer Beschaffenheit
    vernichtet werden muss.
    * @key 10005770/p18/t1/satz1
    * @nicht-modelliert 10005770/p18/t1/satz2: Verordnungsermächtigung ohne eigene Rechtsfolge -/
def verfallVerwertung (andereVorschrift mussVernichtet : Bool) : Verwertung :=
  if andereVorschrift then .nachVorschrift else if mussVernichtet then .vernichten else .verwerten

/-- **§ 18:** Regel ist die Verwertung; die Vernichtung nur, wenn die Beschaffenheit es verlangt. -/
theorem verwertung_ist_regel :
    verfallVerwertung false false = .verwerten ∧ verfallVerwertung false true = .vernichten ∧ verfallVerwertung true true = .nachVorschrift := by
  decide

/-! ## § 19a: Anrechnung der Vorhaft -/

/-- Weswegen der Täter in Haft war. -/
inductive Haftanlass where
  /-- § 19a Abs 1 Z 1: wegen der Tat, für die er bestraft wird. -/
  | dieseTat
  /-- § 19a Abs 1 Z 2: sonst nach der Begehung dieser Tat wegen des Verdachts einer Verwaltungsübertretung. -/
  | spaeterVerwaltungsverdacht
  /-- Ein anderer Anlass. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 19a Abs 1 und 4: anrechenbare Stunden der verwaltungsbehördlichen oder gerichtlichen Verwahrungs- oder Untersuchungshaft. `schonAngerechnet`:
    Stunden, die schon auf eine andere Strafe angerechnet sind; `bekannt`: der Behörde bekannt; `beantragtVorErkenntnis`: vor dem
    Straferkenntnis beantragt.
    * @key 10005770/p19a/abs1
    * @key 10005770/p19a/abs4 -/
def anrechenbar (anlass : Haftanlass) (haftStunden schonAngerechnet : Nat) (bekannt beantragtVorErkenntnis : Bool) : Nat :=
  if (bekannt || beantragtVorErkenntnis) && anlass != .anderes then haftStunden - schonAngerechnet else 0

/-- **§ 19a Abs 4:** Ohne Kenntnis der Behörde und ohne Antrag keine Anrechnung; Haft wegen einer anderen Sache zählt nie; schon
    Angerechnetes wird abgezogen. -/
theorem vorhaft_nur_bekannt_oder_beantragt :
    anrechenbar .dieseTat 24 0 false false = 0 ∧ anrechenbar .dieseTat 24 0 true false = 24 ∧ anrechenbar .dieseTat 24 0 false true = 24 ∧
    anrechenbar .spaeterVerwaltungsverdacht 24 10 true false = 14 ∧ anrechenbar .anderes 24 0 true true = 0 := by decide

/-- § 19a Abs 2: Bei Strafen verschiedener Art zuerst auf die Freiheitsstrafe. Ergebnis: (auf die Freiheitsstrafe, übrig für die
    Geldstrafe) in Stunden.
    * @key 10005770/p19a/abs2 -/
def aufteilen (vorhaft freiheitsstrafe : Nat) : Nat × Nat := (min vorhaft freiheitsstrafe, vorhaft - freiheitsstrafe)

/-- § 19a Abs 3: Bei Geld ist die Ersatzfreiheitsstrafe maßgebend. Ergebnis: angerechneter Anteil der Geldstrafe in Cent als Bruch.
    * @key 10005770/p19a/abs3 -/
def angerechnetCent (vorhaftRest ersatzStunden geldCent : Nat) : Rat :=
  (min vorhaftRest ersatzStunden * geldCent : Rat) / ersatzStunden

/-- **§ 19a Abs 2 und 3:** Erst die Freiheitsstrafe, der Rest nach dem Verhältnis zur Ersatzfreiheitsstrafe auf die Geldstrafe: Zwölf Stunden
    Rest von 48 Stunden Ersatz sind ein Viertel von 200 Euro. -/
theorem vorhaft_zuerst_freiheit :
    aufteilen 36 24 = (24, 12) ∧ aufteilen 10 24 = (10, 0) ∧ angerechnetCent 12 48 20000 = 5000 ∧ angerechnetCent 60 48 20000 = 20000 := by
  refine ⟨by decide, by decide, ?_, ?_⟩ <;> simp [angerechnetCent] <;> decide +kernel

/-- **§ 69 Abs 10 und Abs 20 Z 2:** Die gerechneten Beträge gelten ab dem 1. Jänner 2002 (§ 12 Abs 2) und ab dem 1. Jänner 2019
    (§ 14 Abs 1), jeweils schon an diesem Tag. -/
theorem stichtage_12_und_14 :
    ersatzHoechstbetragCent (tagNr 2002 1 1) .ja none = some 218000 ∧ ersatzHoechstbetragCent (tagNr 2001 12 31) .ja none = none ∧
    eintreibbarCent (tagNr 2019 1 1) 100 (some 100) = some 100 ∧ eintreibbarCent (tagNr 2018 12 31) 100 (some 100) = none := by decide

end AustrianLawLean.VStG.TatStrafe2
