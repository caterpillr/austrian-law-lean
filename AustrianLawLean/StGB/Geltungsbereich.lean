import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Geltungsbereich der österreichischen Strafgesetze, Zeit und Ort der Tat (§§ 62 bis 67 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 62 (`NOR12029605`), § 63 (`NOR12029606`), § 64 (`NOR40281262`), § 65 (`NOR12029608`), § 65a (`NOR40152317`), § 66 (`NOR12029609`), § 67 (`NOR12029610`). Die Begriffe Beamter, Amtsträger und Schiedsrichter (§ 74 Abs 1 Z 4, 4a, 4c), die § 64 Abs 1 Z 2 nennt, stehen in `StGB.Begriffsbestimmungen`; hier ist die Zuordnung zu einer Ziffer des § 64 eine Eingabe.

Zitate:
* **§ 62 StGB:** „Die österreichischen Strafgesetze gelten für alle Taten, die im Inland begangen worden sind.“
* **§ 63 StGB:** „Die österreichischen Strafgesetze gelten auch für Taten, die auf einem österreichischen Schiff oder Luftfahrzeug begangen worden sind, unabhängig davon, wo sich dieses befindet.“
* **§ 64 StGB:** „Die österreichischen Strafgesetze gelten unabhängig von den Strafgesetzen des Tatorts für folgende im Ausland begangene Taten: … Auskundschaftung eines Geschäfts- oder Betriebsgeheimnisses zugunsten des Auslands (§ 124), Hochverrat (§ 242), Vorbereitung eines Hochverrats (§ 244), staatsfeindliche Verbindungen (§ 246), Angriffe auf oberste Staatsorgane (§§ 249 bis 251), Landesverrat (§§ 252 bis 258) und strafbare Handlungen gegen das Bundesheer (§§ 259 und 260); … strafbare Handlungen, die jemand gegen einen österreichischen Beamten (§ 74 Abs. 1 Z 4), einen österreichischen Amtsträger (§ 74 Abs. 1 Z 4a) oder einen österreichischen Schiedsrichter (§ 74 Abs. 1 Z 4c) während oder wegen der Vollziehung seiner Aufgaben und die jemand als österreichischer Beamter, österreichischer Amtsträger oder österreichischer Schiedsrichter begeht; … außer dem Fall der Z 2 strafbare Verletzungen der Amtspflicht, Korruption und verwandte strafbare Handlungen (§§ 302 bis 309), wenn … der Täter zur Zeit der Tat Österreicher war oder … die Tat zugunsten eines österreichischen Amtsträgers oder österreichischen Schiedsrichters begangen wurde; … falsche Beweisaussage (§ 288) und unter Eid abgelegte oder mit einem Eid bekräftigte falsche Beweisaussage vor einer Verwaltungsbehörde (§ 289) in einem Ermittlungsverfahren nach der Strafprozessordnung oder nach der Verordnung (EU) 2017/1939 zur Durchführung einer Verstärkten Zusammenarbeit zur Errichtung der Europäischen Staatsanwaltschaft (EUStA), ABl. Nr. L 283 vom 31.10.2017 S. 1, sowie in einem Verfahren, das bei einem österreichischen Gericht oder einer österreichischen Verwaltungsbehörde anhängig ist; … Geldfälschung (§ 232), Weitergabe und Besitz nachgemachten oder verfälschten Geldes (§ 233), die nach § 232 strafbare Fälschung besonders geschützter Wertpapiere (§ 237), kriminelle Organisation (§ 278a) und die nach den §§ 28a, 31a sowie 32 Abs. 3 des Suchtmittelgesetzes strafbaren Handlungen, wenn durch die Tat österreichische Interessen verletzt worden sind oder der Täter nicht ausgeliefert werden kann; … Genitalverstümmelung (§ 85 Abs. 1 Z 2a), strafbare Handlungen gegen Leib und Leben, soweit sie in der Entnahme eines Organs ohne Einwilligung des lebenden Spenders bestehen, erpresserische Entführung (§ 102), Überlieferung an eine ausländische Macht (§ 103), Sklaverei (§ 104), Menschenhandel (§ 104a), schwere Nötigung nach § 106 Abs. 1 Z 3, Zwangsheirat (§ 106a), finanziell motivierte Organentnahmen und Vermittlungstätigkeiten (§ 110b), Handel mit oder Verwendung von unerlaubt entnommenen Organen (§ 110c), verbotene Adoptionsvermittlung (§ 194), Vergewaltigung (§ 201), geschlechtliche Nötigung (§ 202), sexueller Missbrauch einer wehrlosen oder psychisch beeinträchtigten Person (§ 205), schwerer sexueller Missbrauch von Unmündigen (§ 206), sexueller Missbrauch von Unmündigen (§ 207), bildliches sexualbezogenes Kindesmissbrauchsmaterial und bildliche sexualbezogene Darstellungen minderjähriger Personen nach § 207a Abs. 1, 1a, 2 und 2a, sexueller Missbrauch von Jugendlichen (§ 207b), Missbrauch eines Autoritätsverhältnisses nach § 212 Abs. 1, Förderung der Prostitution und pornographischer Darbietungen Minderjähriger (§ 215a), grenzüberschreitender Prostitutionshandel (§ 217), wenn … der Täter oder das Opfer Österreicher ist oder seinen gewöhnlichen Aufenthalt im Inland hat, … durch die Tat sonstige österreichische Interessen verletzt worden sind oder … der Täter zur Zeit der Tat Ausländer war, sich in Österreich aufhält und nicht ausgeliefert werden kann; … Herstellung und Verbreitung von Massenvernichtungswaffen (§ 177a), wenn der Täter Österreicher ist, in bezug auf die Entwicklung nuklearer oder radiologischer Kampfmittel jedoch nur, soweit die Tat nicht im Auftrag oder unter der Verantwortung einer Vertragspartei des Vertrages über die Nichtweiterverbreitung von Atomwaffen, BGBl. Nr. 258/1970, die Atomwaffenstaat ist, begangen worden ist; … Folter (§ 312a), Verschwindenlassen einer Person (§ 312b) und strafbare Handlungen nach dem fünfundzwanzigsten Abschnitt, wenn … der Täter oder das Opfer Österreicher ist, … durch die Tat sonstige österreichische Interessen verletzt worden sind oder … der Täter zur Zeit der Tat Ausländer war und entweder seinen gewöhnlichen Aufenthalt im Inland hat oder sich in Österreich aufhält und nicht ausgeliefert werden kann. … Luftpiraterie (§ 185), damit im Zusammenhang begangene strafbare Handlungen gegen Leib und Leben oder gegen die Freiheit und vorsätzliche Gefährdung der Sicherheit der Luftfahrt (§ 186), wenn … die strafbare Handlung gegen ein österreichisches Luftfahrzeug gerichtet ist, … das Luftfahrzeug in Österreich landet und der Täter sich noch an Bord befindet, … das Luftfahrzeug ohne Besatzung an jemanden vermietet ist, der seinen Geschäftssitz oder in Ermangelung eines solchen Sitzes seinen ständigen Aufenthalt in Österreich hat, oder … sich der Täter in Österreich aufhält und nicht ausgeliefert werden kann; … strafbare Handlungen an Bord eines Luftfahrzeugs, wenn … das Luftfahrzeug, das seinen letzten Abflugpunkt oder seinen nächsten planmäßigen Landepunkt in Österreich hat, in Österreich landet und der Täter sich noch an Bord befindet, oder … das Luftfahrzeug ohne Besatzung an jemanden vermietet ist, der seinen Geschäftssitz oder in Ermangelung eines solchen Geschäftssitzes seinen ständigen Aufenthalt in Österreich hat; … sonstige strafbare Handlungen, zu deren Verfolgung Österreich, auch wenn sie im Ausland begangen worden sind, unabhängig von den Strafgesetzen des Tatorts verpflichtet ist; … strafbare Handlungen, die ein Österreicher gegen einen Österreicher begeht, wenn beide ihren Wohnsitz oder gewöhnlichen Aufenthalt im Inland haben; … Beteiligung (§ 12) an einer strafbaren Handlung, die der unmittelbare Täter im Inland begangen hat, sowie Hehlerei (§ 164) und Geldwäscherei (§ 165) in bezug auf eine im Inland begangene Tat; … terroristische Vereinigung (§ 278b) und terroristische Straftaten (§ 278c) sowie damit im Zusammenhang begangene strafbare Handlungen nach den §§ 128 bis 131, 144 und 145 sowie 223 und 224, ferner Terrorismusfinanzierung (§ 278d), Ausbildung für terroristische Zwecke (§ 278e), Anleitung zur Begehung einer terroristischen Straftat (§ 278f), Reisen für terroristische Zwecke (§ 278g) und damit im Zusammenhang begangene strafbare Handlungen nach den §§ 223 und 224 sowie Aufforderung zu terroristischen Straftaten und Gutheißung terroristischer Straftaten (§ 282a), wenn … der Täter zur Zeit der Tat Österreicher war oder wenn er die österreichische Staatsbürgerschaft später erworben hat und zur Zeit der Einleitung des Strafverfahrens noch besitzt, … der Täter zur Zeit der Tat oder der Einleitung des Strafverfahrens seinen Wohnsitz oder gewöhnlichen Aufenthalt im Inland hatte oder hat, … die Tat zugunsten einer juristischen Person mit Sitz in Österreich begangen wurde, … die Tat gegen den Nationalrat, den Bundesrat, die Bundesversammlung, die Bundesregierung, einen Landtag, eine Landesregierung, den Verfassungsgerichtshof, den Verwaltungsgerichtshof, den Obersten Gerichtshof, sonst ein Gericht oder eine Behörde oder gegen die Bevölkerung der Republik Österreich begangen wurde, … die Tat gegen ein Organ der Europäischen Union oder eine gemäß den Verträgen zur Gründung der Europäischen Gemeinschaften oder dem Vertrag über die Europäische Union geschaffene Einrichtung mit Sitz in der Republik Österreich begangen wurde oder … der Täter zur Zeit der Tat Ausländer war, sich in Österreich aufhält und nicht ausgeliefert werden kann; … Unvertretbare Darstellung wesentlicher Informationen über bestimmte Verbände (§ 163a) und Unvertretbare Berichte von Prüfern bestimmter Verbände (§ 163b), wenn die Hauptniederlassung oder der Sitz des Verbandes im Inland liegt. … Können die im Abs. 1 genannten Strafgesetze bloß deshalb nicht angewendet werden, weil sich die Tat als eine mit strengerer Strafe bedrohte Handlung darstellt, so ist die im Ausland begangene Tat gleichwohl unabhängig von den Strafgesetzen des Tatorts nach den österreichischen Strafgesetzen zu bestrafen.“
* **§ 65 StGB:** „Für andere als die in den §§ 63 und 64 bezeichneten Taten, die im Ausland begangen worden sind, gelten, sofern die Taten auch durch die Gesetze des Tatorts mit Strafe bedroht sind, die österreichischen Strafgesetze: … wenn der Täter zur Zeit der Tat Österreicher war oder wenn er die österreichische Staatsbürgerschaft später erworben hat und zur Zeit der Einleitung des Strafverfahrens noch besitzt; … wenn der Täter zur Zeit der Tat Ausländer war, im Inland betreten wird und aus einem anderen Grund als wegen der Art oder Eigenschaft seiner Tat nicht an das Ausland ausgeliefert werden kann. … Die Strafe ist so zu bestimmen, daß der Täter in der Gesamtauswirkung nicht ungünstiger gestellt ist als nach dem Gesetz des Tatorts. … Besteht am Ort der Tat keine Strafgewalt, so genügt es, wenn die Tat nach den österreichischen Gesetzen strafbar ist. … Die Strafbarkeit entfällt jedoch: … wenn die Strafbarkeit der Tat nach den Gesetzen des Tatorts erloschen ist; … wenn der Täter von einem Gericht des Staates, in dem die Tat begangen worden ist, rechtskräftig freigesprochen oder sonst außer Verfolgung gesetzt worden ist; … wenn der Täter von einem ausländischen Gericht rechtskräftig verurteilt und die Strafe ganz vollstreckt oder, soweit sie nicht vollstreckt wurde, erlassen worden oder ihre Vollstreckbarkeit nach dem ausländischen Recht verjährt ist; … solange die Vollstreckung der vom ausländischen Gericht verhängten Strafe ganz oder teilweise ausgesetzt ist. … Nach den österreichischen Gesetzen vorgesehene vorbeugende Maßnahmen sind, wenn die Voraussetzungen hiefür zutreffen, gegen einen Österreicher auch dann anzuordnen, wenn er aus einem der Gründe des vorhergehenden Absatzes im Inland nicht bestraft werden kann.“
* **§ 65a StGB:** „Der Verfall und die Einziehung treffen auch im Inland befindliche Vermögenswerte und Gegenstände in Bezug auf Taten, die auch durch die Gesetze des Tatorts mit Strafe bedroht sind, aber nach den §§ 62 bis 65 nicht den österreichischen Strafgesetzen unterliegen.“
* **§ 66 StGB:** „Hat der Täter für die Tat, derentwegen er im Inland bestraft wird, schon im Ausland eine Strafe verbüßt, so ist sie auf die im Inland verhängte Strafe anzurechnen.“
* **§ 67 StGB:** „Eine mit Strafe bedrohte Handlung hat der Täter zu der Zeit begangen, da er gehandelt hat oder hätte handeln sollen; wann der Erfolg eintritt, ist nicht maßgebend. … Eine mit Strafe bedrohte Handlung hat der Täter an jedem Ort begangen, an dem er gehandelt hat oder hätte handeln sollen oder ein dem Tatbild entsprechender Erfolg ganz oder zum Teil eingetreten ist oder nach der Vorstellung des Täters hätte eintreten sollen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (`tools/paket_vorbereiten.py`): § 62 (33 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 63 (4), § 64 (50, mehr als zehn), § 65 (69, mehr als zehn), § 65a (0), § 66 (22, mehr als zehn), § 67 (38, mehr als zehn). Nicht abgefragt: VwGH und VfGH.
* **§ 62, OGH RS0092155** (`ECLI:AT:OGH0002:1985:RS0092155`, 2026-10-20): »Eine an mehreren Orten begangene einzige Tat - wie etwa hier: ein Dauerdelikt - ist dann, wenn wenigstens einer von diesen Tatorten im Inland liegt, im Sinn des § 67 Abs 2 StGB insgesamt als Inlandstat zu beurteilen« Im Modell `inlandstat` (ein inländischer Ort genügt).
* **§ 62, OGH RS0130929** (`ECLI:AT:OGH0002:2016:RS0130929`, 2024-01-24): »Eine Inlandstat begeht auch, wer im Inland zu einer im Ausland verübten, mit Strafe bedrohten Handlung beiträgt (§ 67 Abs 2 StGB).« Im Modell zählt der inländische Handlungsort des Beitragstäters (`beitrag_im_inland`).
* **§ 62:** RS0092073 (Territorialitätsprinzip), RS0132763 und RS0092090 (inländische Gerichtsbarkeit als objektive Bedingung der Strafbarkeit), RS0092066 und RS0130479 (Erfolgsort beim Betrug), RS0088989 (Günstigkeitsvergleich), RS0132280 (siehe § 67) gelesen.
* **§ 63:** RS0092169 (siehe § 65), RS0087120 (Flaggenprinzip), RS0092171 (Transitraum), RS0053220 (Luftraum) gelesen, nicht übernommen.
* **§ 64, OGH RS0092209** (`ECLI:AT:OGH0002:1994:RS0092209`, 2026-04-22): »Für die Verletzung österreichischer Interessen durch eine von einem Ausländer im Ausland begangene, nach § 12 SGG strafbare Handlung genügt "jeder Bezug der Tat zu Österreich"« Ebenso RS0088266, RS0092207; im Modell die Wertung `interessen`.
* **§ 64, OGH RS0109116** (`ECLI:AT:OGH0002:1998:RS0109116`, 2026-07-15): »Der gewöhnliche Aufenthalt einer Person bestimmt sich ausschließlich nach tatsächlichen Umständen ungeachtet seiner Erlaubtheit oder Freiwilligkeit.« Im Modell eine Tatsache.
* **§ 64:** RS0131654 (Idealkonkurrenz), RS0092267 (Nichtigkeitsgrund), RS0092194 (Beamter in Ausübung des Dienstes) gelesen, nicht übernommen.
* **§ 65, OGH RS0092169** (`ECLI:AT:OGH0002:1986:RS0092169`, 2020-05-08): »Der Einleitungssatz des § 65 StGB stellt auf die Anwendbarkeit der §§ 63, 64 StGB auf die individuelle (Auslandstat) Tat ab, nicht aber auf die abstrakte "strafbare Handlung"« Im Modell `katalog_ohne_bedingung_dann_65`.
* **§ 65, OGH RS0124030** (`ECLI:AT:OGH0002:2008:RS0124030`, 2026-04-21): »War der im Inland betretene Täter zur Zeit der Tat Ausländer, so wird die (stellvertretende) Strafgerichtsbarkeit gemäß § 65 Abs 1 Z 2 StGB nur dann in Anspruch genommen, wenn er aus einem anderen Grund als wegen der Art oder Eigenschaft seiner Tat nicht an das Ausland ausgeliefert werden kann.« Im Modell die Tatsache `nichtAuslieferbarAndererGrund`.
* **§ 65, OGH RS0129745** (`ECLI:AT:OGH0002:2014:RS0129745`, 2021-09-14): »Bilden in verschiedenen Staaten gesetzte Ausführungshandlungen eine tatbestandliche Handlungseinheit, genügt es, wenn die Tat nur nach einem der in Betracht kommenden Tatortgesetze mit Strafe bedroht ist« und weiter »Die dem Gesetz somit zugrunde liegende Bevorzugung strengeren Rechts schlägt auch auf die Günstigkeitsklausel nach § 65 Abs 2 StGB durch. Demnach darf der Täter bei der Bestimmung der Strafe (nur) nicht ungünstiger gestellt werden als nach dem strengeren (im Verhältnis zu ö Recht dennoch günstigeren) Tatortrecht.« Im Modell `geltung65` (ein Tatortgesetz genügt) und `hoechstmass65` (das strengere Tatortrecht).
* **§ 65, OGH RS0092423** (`ECLI:AT:OGH0002:1976:RS0092423`, 2022-06-02): »§ 65 Abs 2 StGB ist eine Strafbemessungsvorschrift für (im Inland gemäß § 65 StGB zu verfolgende) Auslandstaten« RS0092340, RS0132763, RS0092267, RS0092377, RS0121837, RS0125243 (Verfahren) gelesen.
* **§ 66, OGH RS0091205** (`ECLI:AT:OGH0002:1976:RS0091205`, 2003-08-11): »§ 66 StGB setzt eine für die Tat, deretwegen der Täter im Inland bestraft wird, im Ausland verbüßte Strafe voraus« Im Modell `anrechnung66` (nur verbüßte Tage). RS0092272, RS0096000, RS0105883, RS0090804, RS0091089, RS0091728, RS0091280, RS0086545, RS0091756 gelesen.
* **§ 67, OGH RS0091853** (`ECLI:AT:OGH0002:1981:RS0091853`, 2025-10-15): »Schon ein Zwischenerfolg wirkt tatortbegründend, umsomehr der Enderfolg.« Im Modell zählen alle Erfolgsorte.
* **§ 67, OGH RS0132280** (`ECLI:AT:OGH0002:2018:RS0132280`, 2018-12-19): »Da die abstrakte Gefahr keinen Erfolg iSd § 67 Abs 2 StGB darstellt, ist insoweit ‑ auch bei sogenannten Internetdelikten ‑ der Handlungsort der einzig mögliche Anknüpfungspunkt für die allfällige Bejahung eines inländischen Tatorts.« Im Modell ist das eine Vorgabe für die Eingabe: Bei einem abstrakten Gefährdungsdelikt sind keine Erfolgsorte (`Orte.erfolg`) einzutragen; der Code prüft die Deliktsart nicht.
* **§ 67, OGH RS0091813** (`ECLI:AT:OGH0002:1987:RS0091813`, 2025-07-24): »Ein aus mehreren Teilakten bestehendes, an sich aber einheitliches Tatgeschehen ist nach dem Recht zu beurteilen, das zur Zeit der Begehung des letzten Teilaktes in Geltung steht« Im Modell ist die Eingabe von `tatzeit` der Tag des letzten Teilakts; mehrere Teilakte bildet der Code nicht ab. RS0091802, RS0127316, RS0130479, RS0132692, RS0092066, RS0092073, RS0092090 gelesen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 65 Abs 2 verlangt, dass der Täter „in der Gesamtauswirkung nicht ungünstiger gestellt“ ist. Das Modell vergleicht nur Höchstmaße in Monaten (Annahme, `hoechstmass65`). RS0129745 spricht vom strengeren Tatortrecht bei einer tatbestandlichen Handlungseinheit mit Handlungen in verschiedenen Staaten; `hoechstmass65` nimmt das Maximum über alle übergebenen Tatorte, auch ohne Handlungseinheit und auch über Erfolgsorte (Annahme: Übertragung auf alle Fälle mit mehreren Tatorten).
* § 66 sagt nicht, wie verschiedene Strafarten anzurechnen sind; das Modell rechnet Tage gegen Tage (Annahme).

## Befunde

* **Inlandstat (`beitrag_im_inland`, `erfolgsort_im_inland`):** Ein inländischer Handlungs- oder Erfolgsort genügt; der Erfolgsort nach der Vorstellung des Täters ebenso.
* **Tatzeit (`tatzeit_erfolg_unerheblich`):** Der Erfolgstag ändert die Tatzeit nicht.
* **§ 64 (`katalog_bedingungen`):** Geldfälschung im Ausland durch einen Ausländer: ohne Bezug zu Österreich und bei möglicher Auslieferung nicht nach § 64 Z 4; mit offenem Bezug offen.
* **§ 65 (`stellvertretend`, `entfall_abs4`):** Ein Österreicher, der im Ausland eine dort strafbare Tat begeht, unterliegt den österreichischen Gesetzen; wurde er dort rechtskräftig freigesprochen, entfällt die Strafbarkeit, eine vorbeugende Maßnahme bleibt möglich.

**Annahmen:** Orte, Staatsangehörigkeit, Aufenthalt, Auslieferbarkeit, beiderseitige Strafbarkeit und die Ziffer des § 64 sind Tatsachen; die Verletzung österreichischer Interessen ist eine Wertung.

## Nicht modelliert

Mehrere Ziffern des § 64 für dieselbe Tat (etwa Z 4a und Z 9) kennt das Modell nicht; es prüft eine Ziffer je Eingabe. Leere Ortslisten gelten als „kein inländischer Ort“.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62 bis 67 StGB (Inlandstat, Flagge, Katalog des § 64, stellvertretende Strafrechtspflege, Anrechnung, Zeit und Ort der Tat), OGH RS0092155, RS0092169, RS0124030, RS0129745 | `katalog_bedingungen`, `stellvertretend`, `entfall_abs4`, `geltung_monoton`

namespace AustrianLawLean.StGB.Geltungsbereich

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## § 67: Zeit und Ort der Tat -/

/-- § 67 Abs 1: Tatzeit ist die Zeit des (letzten) Handelns oder Unterlassens (RS0091813); wann der Erfolg eintritt, ist
    nicht maßgebend.
    @key p67/abs1 -/
def tatzeit (letzterHandlungstag : Datum) (_erfolgstag : Option Datum) : Datum := letzterHandlungstag

/-- **Befund:** Der Erfolgstag ändert die Tatzeit nicht. -/
theorem tatzeit_erfolg_unerheblich (h : Datum) (e e' : Option Datum) : tatzeit h e = tatzeit h e' := rfl

/-- Orte einer Tat; `true` heißt „im Inland“. -/
structure Orte where
  /-- Orte, an denen der Täter gehandelt hat oder hätte handeln sollen -/
  handlung : List Bool
  /-- Orte, an denen ein dem Tatbild entsprechender Erfolg ganz oder zum Teil eingetreten ist (auch Zwischenerfolg) -/
  erfolg : List Bool
  /-- Orte, an denen der Erfolg nach der Vorstellung des Täters hätte eintreten sollen -/
  vorgestellt : List Bool
  deriving Repr

/-- § 67 Abs 2 mit § 62: Inlandstat, wenn einer der Tatorte im Inland liegt (RS0092155).
    @key p67/abs2, p62/t1 -/
def inlandstat (o : Orte) : Bool := o.handlung.any id || o.erfolg.any id || o.vorgestellt.any id

/-- **Befund (RS0130929):** Beitrag im Inland zu einer Auslandstat ist Inlandstat. -/
theorem beitrag_im_inland : inlandstat ⟨[true, false], [false], []⟩ = true := by decide

/-- **Befund:** Erfolg oder vorgestellter Erfolg im Inland genügt; alles im Ausland nicht. -/
theorem erfolgsort_im_inland :
    inlandstat ⟨[false], [true], []⟩ = true ∧ inlandstat ⟨[false], [], [true]⟩ = true ∧
    inlandstat ⟨[false], [false], [false]⟩ = false := by decide

/-! ## § 64: Katalog -/

/-- Ziffern des § 64 Abs 1. -/
inductive Ziffer64 where
  | z1 | z2 | z2a | z3 | z4 | z4a | z4b | z4c | z5 | z5a | z6 | z7 | z8 | z9 | z11
  deriving DecidableEq, Repr

/-- Tatsachen zum Bezug der Auslandstat zu Österreich. -/
structure Bezug where
  /-- Täter zur Zeit der Tat Österreicher -/
  taeterOesterreicher : Bool
  /-- Staatsbürgerschaft später erworben und bei Einleitung des Verfahrens noch besessen -/
  spaeterOesterreicher : Bool
  opferOesterreicher : Bool
  /-- Täter hat Wohnsitz oder gewöhnlichen Aufenthalt im Inland (RS0109116), zur Zeit der Tat oder der Einleitung -/
  taeterAufenthaltInland : Bool
  opferAufenthaltInland : Bool
  /-- Täter hält sich in Österreich auf (ist im Inland betreten) -/
  taeterImInland : Bool
  /-- Täter kann nicht ausgeliefert werden -/
  nichtAuslieferbar : Bool
  /-- Z 2: Die Tat richtet sich gegen einen österreichischen Beamten, Amtsträger oder Schiedsrichter während oder wegen der
      Vollziehung seiner Aufgaben, oder der Täter begeht sie als solcher. -/
  oesterreichischeAmtsstellung : Bool
  /-- Z 3: Die Beweisaussage betrifft ein Ermittlungsverfahren nach der StPO oder der EUStA-Verordnung oder ein Verfahren,
      das bei einem österreichischen Gericht oder einer österreichischen Verwaltungsbehörde anhängig ist. -/
  oesterreichischesVerfahren : Bool
  /-- Z 6: Österreich ist zur Verfolgung auch im Ausland begangener Taten unabhängig vom Tatortrecht verpflichtet. -/
  verfolgungspflicht : Bool
  /-- Z 2a lit b: zugunsten eines österreichischen Amtsträgers oder Schiedsrichters -/
  zugunstenAmtstraeger : Bool
  /-- Z 4b: Entwicklung nuklearer oder radiologischer Kampfmittel im Auftrag eines Atomwaffenstaats -/
  atomwaffenstaat : Bool
  /-- Z 5 lit a: gegen ein österreichisches Luftfahrzeug gerichtet -/
  oesterreichischesLuftfahrzeug : Bool
  /-- Z 5 lit b, Z 5a lit a: Luftfahrzeug landet in Österreich, Täter noch an Bord -/
  landetMitTaeter : Bool
  /-- Z 5a lit a: Das Luftfahrzeug hat seinen letzten Abflugpunkt oder nächsten planmäßigen Landepunkt in Österreich. -/
  abflugOderLandepunktInland : Bool
  /-- Z 5 lit c, Z 5a lit b: ohne Besatzung an jemanden mit Geschäftssitz oder ständigem Aufenthalt in Österreich vermietet -/
  vermietetInland : Bool
  /-- Z 8: Die unmittelbare Tat (oder Vortat) wurde im Inland begangen. -/
  vortatImInland : Bool
  /-- Z 9 lit c bis e: zugunsten einer juristischen Person mit Sitz in Österreich, gegen ein österreichisches
      Staatsorgan oder die Bevölkerung, gegen eine EU-Einrichtung mit Sitz in Österreich -/
  terrorBezug : Bool
  /-- Z 11: Hauptniederlassung oder Sitz des Verbandes im Inland -/
  verbandssitzInland : Bool
  deriving Repr

/-- § 64 Abs 1: Bedingung der Ziffer ohne den Wertungsteil (österreichische Interessen).
    @key p64/abs1/satz1, p64/abs1/z1, p64/abs1/z2, p64/abs1/z2a/satz1, p64/abs1/z2a/lita, p64/abs1/z2a/litb, p64/abs1/z3, p64/abs1/z4, p64/abs1/z4a/satz1, p64/abs1/z4a/lita, p64/abs1/z4a/litc, p64/abs1/z4b, p64/abs1/z4c/satz1, p64/abs1/z4c/lita, p64/abs1/z4c/litc, p64/abs1/z5/satz1, p64/abs1/z5/lita, p64/abs1/z5/litb, p64/abs1/z5/litc, p64/abs1/z5/litd, p64/abs1/z5a/satz1, p64/abs1/z5a/lita, p64/abs1/z5a/litb, p64/abs1/z6, p64/abs1/z7, p64/abs1/z8, p64/abs1/z9/satz1, p64/abs1/z9/lita, p64/abs1/z9/litb, p64/abs1/z9/litc, p64/abs1/z9/litd, p64/abs1/z9/lite, p64/abs1/z9/litf, p64/abs1/z11 -/
def fest64 (z : Ziffer64) (b : Bezug) : Bool :=
  let auslaenderNichtAuslieferbar := !b.taeterOesterreicher && b.taeterImInland && b.nichtAuslieferbar
  match z with
  | .z1 => true
  | .z2 => b.oesterreichischeAmtsstellung
  | .z3 => b.oesterreichischesVerfahren
  | .z6 => b.verfolgungspflicht
  | .z2a => b.taeterOesterreicher || b.zugunstenAmtstraeger
  | .z4 => b.nichtAuslieferbar
  | .z4a => b.taeterOesterreicher || b.opferOesterreicher || b.taeterAufenthaltInland || b.opferAufenthaltInland ||
      auslaenderNichtAuslieferbar
  | .z4b => b.taeterOesterreicher && !b.atomwaffenstaat
  | .z4c => b.taeterOesterreicher || b.opferOesterreicher ||
      (!b.taeterOesterreicher && (b.taeterAufenthaltInland || (b.taeterImInland && b.nichtAuslieferbar)))
  | .z5 => b.oesterreichischesLuftfahrzeug || b.landetMitTaeter || b.vermietetInland ||
      (b.taeterImInland && b.nichtAuslieferbar)
  | .z5a => (b.landetMitTaeter && b.abflugOderLandepunktInland) || b.vermietetInland
  | .z7 => b.taeterOesterreicher && b.opferOesterreicher && b.taeterAufenthaltInland && b.opferAufenthaltInland
  | .z8 => b.vortatImInland
  | .z9 => b.taeterOesterreicher || b.spaeterOesterreicher || b.taeterAufenthaltInland || b.terrorBezug ||
      auslaenderNichtAuslieferbar
  | .z11 => b.verbandssitzInland

/-- Ziffern, bei denen die Verletzung österreichischer Interessen genügt (Z 4, Z 4a lit b, Z 4c lit b).
    @key p64/abs1/z4a/litb, p64/abs1/z4c/litb -/
def interessenGenuegen : Ziffer64 → Bool
  | .z4 | .z4a | .z4c => true
  | _ => false

/-- § 64 Abs 1 und 2: Geltung nach dem Katalog. `katalog` ist die Ziffer der in Abs 1 genannten Strafbestimmung, die auf die
    Tat zuträfe. Abs 2 erweitert: Sie ist auch dann einzugeben, wenn die Bestimmung nur deshalb nicht anzuwenden ist, weil
    die Tat mit strengerer Strafe bedroht ist; die Wirkung des Abs 2 steckt also in dieser Eingabe.
    @key p64/abs2 -/
def katalog64 (katalog : Option Ziffer64) (b : Bezug) (interessen : Wertung) : Wertung :=
  match katalog with
  | none => .nein
  | some z => Wertung.oder (Wertung.ofBool (fest64 z b)) (Wertung.und (Wertung.ofBool (interessenGenuegen z)) interessen)

/-! ## § 65: stellvertretende Strafrechtspflege -/

/-- Gründe, aus denen die Strafbarkeit nach § 65 Abs 4 entfällt. -/
structure Entfall where
  /-- Z 1: Strafbarkeit nach dem Tatortrecht erloschen -/
  erloschen : Bool
  /-- Z 2: im Tatortstaat rechtskräftig freigesprochen oder sonst außer Verfolgung gesetzt -/
  freigesprochen : Bool
  /-- Z 3: im Ausland verurteilt und vollstreckt, erlassen oder Vollstreckung verjährt -/
  erledigt : Bool
  /-- Z 4: Vollstreckung der ausländischen Strafe ausgesetzt -/
  ausgesetzt : Bool
  deriving Repr

/-- § 65 Abs 4: Die Strafbarkeit entfällt.
    @key p65/abs4/satz1, p65/abs4/z1, p65/abs4/z2, p65/abs4/z3, p65/abs4/z4 -/
def Entfall.entfaellt (e : Entfall) : Bool := e.erloschen || e.freigesprochen || e.erledigt || e.ausgesetzt

/-- § 65 Abs 1 und 3: Geltung für andere Auslandstaten: beiderseitige Strafbarkeit (oder keine Strafgewalt am Tatort) und
    Österreicher (Z 1) oder im Inland betretener, aus anderem Grund nicht auslieferbarer Ausländer (Z 2, RS0124030).
    @key p65/abs1/satz1, p65/abs1/z1, p65/abs1/z2, p65/abs3 -/
def geltung65 (tatortStrafbar tatortOhneStrafgewalt : Bool) (b : Bezug) (nichtAuslieferbarAndererGrund : Bool) : Bool :=
  (tatortStrafbar || tatortOhneStrafgewalt) &&
    (b.taeterOesterreicher || b.spaeterOesterreicher ||
      (!b.taeterOesterreicher && b.taeterImInland && nichtAuslieferbarAndererGrund))

/-- § 65 Abs 2: Höchstmaß in Monaten nicht über dem Tatortrecht; bei mehreren Tatorten das strengere Tatortrecht
    (RS0129745, letzter Satz); ohne Strafgewalt am Tatort (Abs 3) das österreichische. Dass nur Höchstmaße verglichen
    werden, ist eine Annahme (siehe Wortlautfragen).
    @key p65/abs2 -/
def hoechstmass65 (oesterreich : Nat) (tatorte : List Nat) : Nat :=
  match tatorte with
  | [] => oesterreich
  | t :: ts => min oesterreich ((t :: ts).foldl max 0)

/-- § 65 Abs 5: vorbeugende Maßnahmen gegen Österreicher trotz Abs 4. Für Ausländer, deren Strafbarkeit nach Abs 4
    entfällt, sagt Abs 5 nichts (`none`).
    @key p65/abs5 -/
def massnahmeMoeglich (oesterreicher voraussetzungen : Bool) (e : Entfall) : Option Bool :=
  if !e.entfaellt || oesterreicher then some voraussetzungen else none

/-! ## Zusammenführung -/

/-- Ergebnis der Prüfung des Geltungsbereichs. -/
inductive Ergebnis where
  /-- § 62 -/
  | inlandstat
  /-- § 63 -/
  | flagge
  /-- § 64 -/
  | katalog
  /-- § 65 -/
  | stellvertretend
  /-- § 65 Abs 4: Strafbarkeit entfällt -/
  | entfaellt
  /-- Die österreichischen Strafgesetze gelten nach §§ 62 bis 65 nicht. -/
  | keineGeltung
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Eingaben zu einer Tat. -/
structure Tat where
  orte : Orte
  /-- § 63: auf einem österreichischen Schiff oder Luftfahrzeug -/
  schiffOderLuftfahrzeug : Bool
  katalog : Option Ziffer64
  bezug : Bezug
  /-- österreichische Interessen verletzt (Wertung, RS0092209) -/
  interessen : Wertung
  tatortStrafbar : Bool
  tatortOhneStrafgewalt : Bool
  nichtAuslieferbarAndererGrund : Bool
  entfall : Entfall
  deriving Repr

/-- Zusammenführung aus den Teilergebnissen. Ist der Katalog offen, bleibt das Ergebnis offen, auch wenn § 65 greifen
    würde: die Grundlage (§ 64 oder § 65) und damit § 65 Abs 2 und 4 hängen an der offenen Wertung. -/
def kombiniere (inland flagge : Bool) (k64 : Wertung) (g65 entfaellt : Bool) : Ergebnis :=
  if inland then .inlandstat
  else if flagge then .flagge
  else match k64 with
    | .ja => .katalog
    | .nein => if g65 then (if entfaellt then .entfaellt else .stellvertretend) else .keineGeltung
    | .offen => .offen

/-- §§ 62 bis 65: Gelten die österreichischen Strafgesetze für die Tat?
    @key p63/t1 -/
def geltung (t : Tat) : Ergebnis :=
  kombiniere (inlandstat t.orte) t.schiffOderLuftfahrzeug (katalog64 t.katalog t.bezug t.interessen)
    (geltung65 t.tatortStrafbar t.tatortOhneStrafgewalt t.bezug t.nichtAuslieferbarAndererGrund) t.entfall.entfaellt

/-- Hilfssatz zur Monotonie: alle Belegungen der Wertung. -/
theorem kombiniere_verfeinert (i f g e : Bool) (k k' : Wertung) (h : k = .offen ∨ k = k') :
    kombiniere i f k g e = .offen ∨ kombiniere i f k g e = kombiniere i f k' g e := by
  revert h; cases i <;> cases f <;> cases g <;> cases e <;> cases k <;> cases k' <;> decide

/-- Hilfssatz: Der Katalog ist monoton in der Wertung der Interessen. -/
theorem katalog64_verfeinert (k : Option Ziffer64) (b : Bezug) (w w' : Wertung) (h : w = .offen ∨ w = w') :
    katalog64 k b w = .offen ∨ katalog64 k b w = katalog64 k b w' := by
  cases k with
  | none => simp [katalog64]
  | some z =>
    simp only [katalog64]
    revert h
    cases fest64 z b <;> cases interessenGenuegen z <;> cases w <;> cases w' <;> decide

/-- **Satz (Monotonie):** Wer die Wertung der österreichischen Interessen entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem geltung_monoton (t : Tat) : Monoton (fun w : Wertung => geltung { t with interessen := w }) := by
  intro w w' h
  show _ = Ergebnis.offen ∨ _ = _
  simp only [geltung]
  rcases katalog64_verfeinert t.katalog t.bezug w w' h with h1 | h1
  · exact kombiniere_verfeinert _ _ _ _ _ _ (Or.inl h1)
  · exact kombiniere_verfeinert _ _ _ _ _ _ (Or.inr h1)

/-- Bezug ohne jede Verbindung zu Österreich. -/
def ohneBezug : Bezug :=
  { taeterOesterreicher := false, spaeterOesterreicher := false, opferOesterreicher := false,
    taeterAufenthaltInland := false, opferAufenthaltInland := false, taeterImInland := false, nichtAuslieferbar := false,
    oesterreichischeAmtsstellung := false, oesterreichischesVerfahren := false, verfolgungspflicht := false,
    zugunstenAmtstraeger := false, atomwaffenstaat := false, oesterreichischesLuftfahrzeug := false,
    landetMitTaeter := false, abflugOderLandepunktInland := false, vermietetInland := false, vortatImInland := false, terrorBezug := false,
    verbandssitzInland := false }

/-- Musterfall: Auslandstat eines Ausländers ohne Bezug. -/
def muster : Tat :=
  { orte := ⟨[false], [false], []⟩, schiffOderLuftfahrzeug := false, katalog := none,
    bezug := ohneBezug, interessen := .nein, tatortStrafbar := true, tatortOhneStrafgewalt := false,
    nichtAuslieferbarAndererGrund := false, entfall := ⟨false, false, false, false⟩ }

/-- **Befund (§ 64 Z 4):** Geldfälschung im Ausland durch einen Ausländer: ohne Interessen und auslieferbar keine Geltung,
    mit Interessen Geltung, mit offenen Interessen offen. -/
theorem katalog_bedingungen :
    geltung { muster with katalog := some .z4 } = .keineGeltung ∧
    geltung { muster with katalog := some .z4, interessen := .ja } = .katalog ∧
    geltung { muster with katalog := some .z4, interessen := .offen } = .offen ∧
    geltung { muster with katalog := some .z1 } = .katalog := by decide

/-- **Befund (RS0092169):** Greift die Ziffer des § 64 im Einzelfall nicht, kann § 65 greifen; ist sie offen, bleibt
    die Grundlage offen. -/
theorem katalog_ohne_bedingung_dann_65 :
    geltung { muster with katalog := some .z4, bezug := { ohneBezug with taeterOesterreicher := true } } = .stellvertretend ∧
    geltung { muster with katalog := some .z4, interessen := .offen, bezug := { ohneBezug with taeterOesterreicher := true } } =
      .offen := by decide

/-- **Befund (§ 65):** Österreicher: Geltung, wenn am Tatort strafbar; sonst nicht; Ausländer nur, wenn im Inland betreten
    und aus anderem Grund nicht auslieferbar. -/
theorem stellvertretend :
    geltung { muster with bezug := { ohneBezug with taeterOesterreicher := true } } = .stellvertretend ∧
    geltung { muster with bezug := { ohneBezug with taeterOesterreicher := true }, tatortStrafbar := false } = .keineGeltung ∧
    geltung { muster with bezug := { ohneBezug with taeterImInland := true }, nichtAuslieferbarAndererGrund := true } =
      .stellvertretend ∧
    geltung muster = .keineGeltung ∧
    geltung { muster with tatortStrafbar := false, tatortOhneStrafgewalt := true, bezug := { ohneBezug with spaeterOesterreicher := true } } =
      .stellvertretend := by decide

/-- **Befund (Abs 4 und 5):** Freispruch im Tatortstaat: Strafbarkeit entfällt; Maßnahme gegen den Österreicher bleibt
    möglich; für den Ausländer sagt Abs 5 nichts. -/
theorem entfall_abs4 :
    geltung { muster with bezug := { ohneBezug with taeterOesterreicher := true }, entfall := ⟨false, true, false, false⟩ } =
      .entfaellt ∧
    massnahmeMoeglich true true ⟨false, true, false, false⟩ = some true ∧
    massnahmeMoeglich false true ⟨false, true, false, false⟩ = none ∧
    massnahmeMoeglich false true ⟨false, false, false, false⟩ = some true ∧
    massnahmeMoeglich true false ⟨false, true, false, false⟩ = some false := by decide

/-- **Befund (Abs 2):** Höchstmaß nach dem strengsten Tatortrecht, nie über dem österreichischen. -/
theorem hoechstmass_beispiel :
    hoechstmass65 36 [12, 24] = 24 ∧ hoechstmass65 36 [60] = 36 ∧ hoechstmass65 36 [] = 36 := by decide

/-- **Befund (§§ 62, 63):** Inlandstat und Flagge gehen vor. -/
theorem inland_und_flagge :
    geltung { muster with orte := ⟨[true], [], []⟩, tatortStrafbar := false } = .inlandstat ∧
    geltung { muster with schiffOderLuftfahrzeug := true, tatortStrafbar := false } = .flagge := by decide

/-! ## § 65a, § 66 -/

/-- § 65a: Verfall und Einziehung im Inland befindlicher Werte bei Taten, die am Tatort strafbar sind, aber nach §§ 62 bis
    65 nicht den österreichischen Strafgesetzen unterliegen.
    @key p65a/t1 -/
def verfallImInland (imInland tatortStrafbar : Bool) (g : Ergebnis) : Wertung :=
  if !(imInland && tatortStrafbar) then .nein
  else match g with
    | .keineGeltung => .ja
    | .offen => .offen
    | _ => .nein

/-- § 66: Die im Ausland verbüßte Strafe ist anzurechnen (Tage; nur Verbüßtes, RS0091205).
    @key p66/t1 -/
def anrechnung66 (inlandTage verbuessteTage : Nat) : Nat := inlandTage - verbuessteTage

/-- **Befund:** § 65a nur ohne Geltung der österreichischen Strafgesetze, offen bei offener Geltung; § 66 rechnet Tag für Tag an. -/
theorem verfall_und_anrechnung :
    verfallImInland true true .keineGeltung = .ja ∧ verfallImInland true true .stellvertretend = .nein ∧
    verfallImInland true true .entfaellt = .nein ∧ verfallImInland true true .offen = .offen ∧
    verfallImInland false true .offen = .nein ∧ verfallImInland true false .keineGeltung = .nein ∧ anrechnung66 365 100 = 265 ∧ anrechnung66 30 60 = 0 := by decide

/-- **Befund (Tabelle zu § 64 Abs 1):** Je Ziffer, welche Umstände allein genügen und welche nicht. -/
theorem katalog_tabelle :
    fest64 .z2a ohneBezug = false ∧
    fest64 .z4 ohneBezug = false ∧
    fest64 .z4a ohneBezug = false ∧
    fest64 .z4b ohneBezug = false ∧
    fest64 .z4c ohneBezug = false ∧
    fest64 .z5 ohneBezug = false ∧
    fest64 .z5a ohneBezug = false ∧
    fest64 .z7 ohneBezug = false ∧
    fest64 .z8 ohneBezug = false ∧
    fest64 .z9 ohneBezug = false ∧
    fest64 .z11 ohneBezug = false ∧
    fest64 .z2a { ohneBezug with taeterOesterreicher := true } = true ∧
    fest64 .z2a { ohneBezug with zugunstenAmtstraeger := true } = true ∧
    fest64 .z4a { ohneBezug with taeterOesterreicher := true } = true ∧
    fest64 .z4a { ohneBezug with opferOesterreicher := true } = true ∧
    fest64 .z4a { ohneBezug with taeterAufenthaltInland := true } = true ∧
    fest64 .z4a { ohneBezug with opferAufenthaltInland := true } = true ∧
    fest64 .z4a { ohneBezug with taeterImInland := true, nichtAuslieferbar := true } = true ∧
    fest64 .z4a { ohneBezug with taeterImInland := true } = false ∧
    fest64 .z4a { ohneBezug with nichtAuslieferbar := true } = false ∧
    fest64 .z4b { ohneBezug with taeterOesterreicher := true } = true ∧
    fest64 .z4b { ohneBezug with atomwaffenstaat := true } = false ∧
    fest64 .z4b { ohneBezug with taeterOesterreicher := true, atomwaffenstaat := true } = false ∧
    fest64 .z4c { ohneBezug with taeterOesterreicher := true } = true ∧
    fest64 .z4c { ohneBezug with opferOesterreicher := true } = true ∧
    fest64 .z4c { ohneBezug with taeterAufenthaltInland := true } = true ∧
    fest64 .z4c { ohneBezug with taeterImInland := true, nichtAuslieferbar := true } = true ∧
    fest64 .z4c { ohneBezug with taeterImInland := true } = false ∧
    fest64 .z4c { ohneBezug with nichtAuslieferbar := true } = false ∧
    fest64 .z5 { ohneBezug with oesterreichischesLuftfahrzeug := true } = true ∧
    fest64 .z5 { ohneBezug with landetMitTaeter := true } = true ∧
    fest64 .z5 { ohneBezug with vermietetInland := true } = true ∧
    fest64 .z5 { ohneBezug with taeterImInland := true, nichtAuslieferbar := true } = true ∧
    fest64 .z5 { ohneBezug with taeterImInland := true } = false ∧
    fest64 .z5a { ohneBezug with landetMitTaeter := true } = false ∧
    fest64 .z5a { ohneBezug with abflugOderLandepunktInland := true } = false ∧
    fest64 .z5a { ohneBezug with landetMitTaeter := true, abflugOderLandepunktInland := true } = true ∧
    fest64 .z2 ohneBezug = false ∧ fest64 .z2 { ohneBezug with oesterreichischeAmtsstellung := true } = true ∧
    fest64 .z3 ohneBezug = false ∧ fest64 .z3 { ohneBezug with oesterreichischesVerfahren := true } = true ∧
    fest64 .z6 ohneBezug = false ∧ fest64 .z6 { ohneBezug with verfolgungspflicht := true } = true ∧
    fest64 .z1 ohneBezug = true ∧
    fest64 .z5a { ohneBezug with vermietetInland := true } = true ∧
    fest64 .z7 { ohneBezug with taeterOesterreicher := true, opferOesterreicher := true, taeterAufenthaltInland := true, opferAufenthaltInland := true } = true ∧
    fest64 .z7 { ohneBezug with taeterOesterreicher := true } = false ∧
    fest64 .z7 { ohneBezug with taeterOesterreicher := true, opferOesterreicher := true } = false ∧
    fest64 .z7 { ohneBezug with taeterAufenthaltInland := true, opferAufenthaltInland := true } = false ∧
    fest64 .z7 { ohneBezug with opferAufenthaltInland := true } = false ∧
    fest64 .z7 { ohneBezug with taeterOesterreicher := true, opferOesterreicher := true, taeterAufenthaltInland := true } = false ∧
    fest64 .z9 { ohneBezug with taeterOesterreicher := true } = true ∧
    fest64 .z9 { ohneBezug with spaeterOesterreicher := true } = true ∧
    fest64 .z9 { ohneBezug with taeterAufenthaltInland := true } = true ∧
    fest64 .z9 { ohneBezug with terrorBezug := true } = true ∧
    fest64 .z9 { ohneBezug with taeterImInland := true, nichtAuslieferbar := true } = true ∧
    fest64 .z9 { ohneBezug with taeterImInland := true } = false ∧
    fest64 .z9 { ohneBezug with nichtAuslieferbar := true } = false ∧
    fest64 .z9 { ohneBezug with taeterOesterreicher := true, taeterImInland := true, nichtAuslieferbar := true } = true ∧
    fest64 .z8 { ohneBezug with vortatImInland := true } = true ∧
    fest64 .z11 { ohneBezug with verbandssitzInland := true } = true := by decide

/-- **Befund (§ 65 Abs 4, Abs 1 Z 2, Abs 2):** Jeder Entfallsgrund genügt für sich; ein nicht auslieferbarer Ausländer,
    der nicht im Inland betreten wird, unterliegt § 65 nicht; ein Tatort mit Höchstmaß null zählt. -/
theorem entfall_und_z2 :
    Entfall.entfaellt ⟨true, false, false, false⟩ = true ∧ Entfall.entfaellt ⟨false, true, false, false⟩ = true ∧
    Entfall.entfaellt ⟨false, false, true, false⟩ = true ∧ Entfall.entfaellt ⟨false, false, false, true⟩ = true ∧
    Entfall.entfaellt ⟨false, false, false, false⟩ = false ∧
    geltung65 true false ohneBezug true = false ∧ geltung65 true false { ohneBezug with taeterImInland := true } false = false ∧
    geltung { muster with bezug := { ohneBezug with taeterImInland := true } } = .keineGeltung ∧
    hoechstmass65 36 [0] = 0 := by decide

/-- **Befund (Z 4, Z 4a lit b, Z 4c lit b):** Die Verletzung österreichischer Interessen genügt nur bei diesen Ziffern. -/
theorem interessen_nur_bei_z4_z4a_z4c :
    katalog64 (some .z4) ohneBezug .ja = .ja ∧ katalog64 (some .z4a) ohneBezug .ja = .ja ∧
    katalog64 (some .z4c) ohneBezug .ja = .ja ∧ katalog64 (some .z5) ohneBezug .ja = .nein ∧
    katalog64 (some .z9) ohneBezug .ja = .nein := by decide

end AustrianLawLean.StGB.Geltungsbereich
