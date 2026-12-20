import AustrianLawLean.StPO.Protokollierung
import AustrianLawLean.StPO.EinspruchRechtsverletzung
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Erkundigungen und Vernehmungen (§§ 151, 152, 153 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 151 (`NOR40050610`), § 152 (`NOR40050611`), § 153 (`NOR40124602`).

Das Modul rechnet, **was eine Erkundigung und was eine Vernehmung ist** (§ 151), **wozu Erkundigungen dienen, wann ihr Umgehen der Vernehmungsbestimmungen nichtig ist, was die Kriminalpolizei bei Erkundigungen tun muss und was sie nicht erzwingen darf** (§ 152) sowie **wozu Vernehmungen dienen, wie vorzuladen ist, was die Ladung enthalten muss, wann vorgeführt werden darf und wann unter Verwendung technischer Einrichtungen zu vernehmen ist** (§ 153). Es bindet sich an `StPO.Protokollierung` (§ 95, Amtsvermerk) und `StPO.EinspruchRechtsverletzung` (§ 106). Die Zeugenvorschriften der §§ 154 bis 159 stehen in `StPO.ZeugenAussagepflichtBefreiung`.

Zitate:
* **§ 151 StPO:**
  * § 151 Satz 1: „Im Sinne dieses Gesetzes ist“
  * § 151 Z 1: „Erkundigung … das Verlangen von Auskunft und das Entgegennehmen einer Mitteilung von einer Person,“
  * § 151 Z 2: „Vernehmung … das Befragen von Personen nach förmlicher Information über ihre Stellung und ihre Rechte im Verfahren.“
* **§ 152 StPO:**
  * § 152 Abs 1: „Erkundigungen dienen der Aufklärung einer Straftat und der Vorbereitung einer Beweisaufnahme; die Bestimmungen über die Vernehmung des Beschuldigten und von Zeugen dürfen durch Erkundigungen bei sonstiger Nichtigkeit nicht umgangen werden.“
  * § 152 Abs 2 Satz 1: „Soweit die Kriminalpolizei nicht verdeckt ermittelt, hat sie bei Erkundigungen auf ihre amtliche Stellung hinzuweisen, wenn diese nicht aus den Umständen offensichtlich ist.“
  * § 152 Abs 2 Satz 2: „Die Auskunft erfolgt freiwillig und darf nicht erzwungen werden, soweit sie nicht auf Grund einer gesetzlichen Verpflichtung zu erteilen ist.“
  * § 152 Abs 3: „Auskünfte und sonstige Umstände, die durch Erkundigungen erlangt wurden und für das Verfahren von Bedeutung sein können, sind in einem Amtsvermerk festzuhalten.“
* **§ 153 StPO:**
  * § 153 Abs 1: „Vernehmungen dienen der Aufklärung einer Straftat und der Beweisaufnahme.“
  * § 153 Abs 2 Satz 1: „Eine Person, die vernommen werden soll, ist in der Regel schriftlich vorzuladen.“
  * § 153 Abs 2 Satz 2: „Die Ladung muss den Gegenstand des Verfahrens und der Vernehmung sowie den Ort, den Tag und die Stunde ihres Beginns enthalten.“
  * § 153 Abs 2 Satz 3: „Der Beschuldigte und das Opfer sind darin über ihre wesentlichen Rechte im Verfahren (§§ 50 und 70) zu informieren, soweit dies nicht bereits zuvor geschehen ist.“
  * § 153 Abs 2 Satz 4: „Jedermann ist verpflichtet, eine solche Ladung zu befolgen und kann im Fall seines ungerechtfertigten Ausbleibens vorgeführt werden, wenn dies in der Ladung ausdrücklich angedroht wurde.“
  * § 153 Abs 3 Satz 1: „Die Staatsanwaltschaft, in den Fällen der §§ 104, 105 und 107 das Gericht, kann die Vorführung des Beschuldigten zur sofortigen Vernehmung anordnen, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass der Beschuldigte sich andernfalls dem Verfahren entziehen oder Beweismittel beeinträchtigen werde.“
  * § 153 Abs 3 Satz 2: „Wenn eine solche Anordnung wegen Gefahr im Verzug nicht eingeholt werden kann oder wenn der Beschuldigte auf frischer Tat betreten oder unmittelbar danach glaubwürdig der Tatbegehung beschuldigt wird oder mit Gegenständen betreten wird, die auf seine Beteiligung an der Tat hinweisen, kann die Kriminalpolizei ihn von sich aus vorführen.“
  * § 153 Abs 4: „Ist der Aufenthaltsort eines Zeugen oder Beschuldigten außerhalb des Sprengels der zuständigen Staatsanwaltschaft oder des zuständigen Gerichts gelegen, so ist die unmittelbare Vernehmung am Sitz der Staatsanwaltschaft oder des Gerichts, in deren oder dessen Sprengel sich der Zeuge oder der Beschuldigte befindet, unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung durchzuführen, es sei denn, dass es unter Berücksichtigung der Verfahrensökonomie zweckmäßiger oder sonst aus besonderen Gründen erforderlich ist, den Zeugen oder Beschuldigten vor die zuständige Staatsanwaltschaft oder vor das zuständige Gericht zu laden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 151: 50 Treffer, § 152: 156 Treffer, § 153: 49 Treffer). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: § 151 (40 Rechtssätze nicht abgefragt), § 152 (146 Rechtssätze nicht abgefragt), § 153 (39 Rechtssätze nicht abgefragt). Mehr als die Hälfte der gespeicherten Rechtssätze nennt die frühere Zählung der Zeugenvorschriften (§ 151 alt = heute § 155, § 152 alt = heute § 156 und § 157, § 153 alt = heute § 158); sie stehen bei den heutigen Paragraphen in `StPO.ZeugenAussagepflichtBefreiung`.
* § 151, OGH **RS0129599** (`ECLI:AT:OGH0002:2013:RS0129599`, 17Os9/13x; 2025-02-25): »Wird eine Person nach fömlicher Information über ihre Stellung und ihre Rechte im Verfahren befragt, stellt dieser Vorgang gemäß der Legaldefinition des § 151 Z 2 StPO jedenfalls eine Vernehmung dar. Sinn und Schutzzweck des § 152 Abs 1 StPO (der darin normierten Nichtigkeitssanktion) liegen insbesondere darin, als Beschuldigte in Betracht kommende Personen über ihre Rechte nicht im Unklaren zu lassen.« Wird eine Person nach förmlicher Information über ihre Stellung und ihre Rechte im Verfahren befragt, ist das nach der Legaldefinition jedenfalls eine Vernehmung (`vernehmungNachInformation`); der Schutzzweck des § 152 Abs 1 (Nichtigkeit) ist, als Beschuldigte in Betracht kommende Personen über ihre Rechte nicht im Unklaren zu lassen.
* § 152, OGH **RS0130417** (`ECLI:AT:OGH0002:2015:RS0130417`, 15Os112/15g; 2017-01-26): »Die Bestimmungen über Beweisaufnahmen nach der StPO stellen Verhaltensanordnungen an die verantwortlichen Organwalter dar. Erkundigungen (und andere Beweisaufnahmen im Ermittlungsverfahren) sind unter diesem Blickwinkel erst dann nichtig, wenn dem verantwortlichen Organwalter jene Tatsachengrundlage offenbar wird, auf die die Rechtsbegriffe der betreffenden Vorschrift abstellen.« Beweisaufnahmen und damit Erkundigungen sind erst dann nichtig, wenn dem verantwortlichen Organwalter jene Tatsachengrundlage offenbar wird, auf die die Rechtsbegriffe der Vorschrift abstellen (Lesart über die Eingabe ‚Rechtssatz einschränkend‘ in `umgehungsnichtigkeit`; Spannung zum Wortlaut ‚bei sonstiger Nichtigkeit‘).
* § 153, OLG Graz **RG0000078** (`ECLI:AT:OLG0639:2012:RG0000078`, 10Bs440/11y; 2012-03-15): »Die Ladung des Beschuldigten unter Androhung der Vorführung für den Fall ungerechtfertigten Nichterscheinens durch die Kriminalpolizei über Anordnung der Staatsanwaltschaft stellt eine Zwangsmaßnahme nach der Strafprozessordnung dar, gegen die der Einspruch wegen Rechtsverletzung nach § 106 Abs 1 Z 2 StPO zulässig ist.« Die Ladung des Beschuldigten unter Androhung der Vorführung durch die Kriminalpolizei auf Anordnung der Staatsanwaltschaft ist eine Zwangsmaßnahme; der Einspruch nach § 106 Abs 1 Z 2 steht offen (`einspruchGegenLadungMitAndrohung`, Satz `ladung_mit_androhung_einspruch`).
* § 153, OLG Graz **RG0000079** (`ECLI:AT:OLG0639:2012:RG0000079`, 10Bs440/11y; 2012-03-15): »Der Beschuldigte im Ermittlungsverfahren hat kein subjektives Recht, von Staatsanwaltschaft oder Gericht angeordnete Ladungen der Kriminalpolizei oder Ladungen der Staatsanwaltschaft und des Gerichts ungerechtfertigt nicht zu befolgen; wohl aber steht es ihm im Rahmen seiner Vernehmung jederzeit frei, auszusagen oder die Aussage zu verweigern.« Der Beschuldigte im Ermittlungsverfahren hat kein subjektives Recht, angeordnete Ladungen ungerechtfertigt nicht zu befolgen; frei steht es ihm, bei der Vernehmung auszusagen oder die Aussage zu verweigern (`subjektivesRechtAufNichtbefolgen`, `ladungBefolgenPflicht`; der zweite Teil des Rechtssatzes ist nicht gerechnet, siehe dort).
Gelesen und nicht übernommen (frühere Zählung, bei § 155 bis § 158 in `StPO.ZeugenAussagepflichtBefreiung` geführt oder dort als nicht übernommen): zu § 151 RS0098015, RS0097903, RS0053564, RS0097871, RS0054660, RS0097877, RS0112986, RS0097791 und RS0097797; zu § 152 RS0117928, RS0113610, RS0113818, RS0097509, RS0111315, RS0118084, RS0121050, RS0112987 und RS0097865; zu § 153 RS0097400, RS0097908, RS0096345, RS0117955, RS0098017, RS0097678, RS0097927 und RS0097615. 40 weitere Rechtssätze zu § 151, 146 zu § 152 und 39 zu § 153 sind nicht abgefragt.

## Spannungen

**Spannung zwischen Wortlaut und Rechtssatz (RS0130417, § 152 Abs 1 Satz 2):** Der Text sagt: Die Vernehmungsbestimmungen dürfen durch Erkundigungen ‚bei sonstiger Nichtigkeit nicht umgangen werden‘. Der Rechtssatz RS0130417 macht die Nichtigkeit von der Tatsachengrundlage abhängig, die dem Organwalter offenbar wird. Das Modell führt beide Sichten: Der Wortlaut knüpft die Nichtigkeit an die Umgehung, der Rechtssatz zusätzlich an das Offenbarwerden (`umgehungsnichtigkeit`, Lesart über die Eingabe Eingabe ‚Rechtssatz einschränkend‘: `nein` Wortlaut, `ja` Rechtssatz, `offen` bleibt `offen`, wenn die Sichten abweichen).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Verlangen von Auskunft und … Entgegennehmen einer Mitteilung‘ (§ 151 Z 1) und ‚Befragen … nach förmlicher Information‘ (Z 2):** Das Modell verlangt beide Teile (‚und‘); fehlt einer, sagt die Definition nichts. Was als Erkundigung und was als Vernehmung zu bewerten ist, hängt von der förmlichen Information ab (RS0129599).
* **‚Soweit … nicht verdeckt ermittelt‘ und ‚wenn diese nicht aus den Umständen offensichtlich ist‘ (§ 152 Abs 2 Satz 1):** Die Pflicht zum Hinweis ist hier hinreichend begründet; fehlt eine Voraussetzung, sagt der Satz nichts (kein Umkehrschluss auf ein Verbot des Hinweises). ‚Offensichtlich‘ ist eine Wertung (Eingabe).
* **‚Freiwillig … nicht erzwungen werden, soweit nicht auf Grund einer gesetzlichen Verpflichtung‘ (§ 152 Abs 2 Satz 2):** Das Verbot der Erzwingung gilt, wenn keine gesetzliche Verpflichtung zur Auskunft besteht (`ausgeschlossen`); besteht eine, sagt der Satz nichts darüber, ob und wie sie durchsetzbar ist (`nichtGeregelt`).
* **‚In der Regel schriftlich‘ (§ 153 Abs 2 Satz 1):** Eine Regel ohne genannte Ausnahme; das Modell nimmt das Vorliegen eines Ausnahmegrundes als Wertung (`nein`: schriftlich vorzuladen; `ja`: nichts geregelt; `offen`: bleibt offen).
* **‚Jedermann ist verpflichtet … kann … vorgeführt werden, wenn dies in der Ladung ausdrücklich angedroht wurde‘ (§ 153 Abs 2 Satz 4):** Die Androhung ist hinreichend, nicht als ‚nur‘ formuliert; das Modell rechnet die Befugnis zur Vorführung bei ungerechtfertigtem Ausbleiben und Androhung (`besteht`), sonst ‚nicht geregelt‘ (kein Umkehrschluss). Ob jemand gerechtfertigt ausgeblieben ist, ist eine Wertung.
* **‚Wenn eine solche Anordnung … nicht eingeholt werden kann‘ (§ 153 Abs 3 Satz 2):** Ob die Kriminalpolizei bei der Vorführung von sich aus auch die Voraussetzung des Satzes 1 (Entziehen, Beeinträchtigung von Beweismitteln) beachten muss, sagt der Text nicht; das Modell rechnet die in Satz 2 genannten Fälle (Gefahr im Verzug, frische Tat, glaubwürdige Beschuldigung, Betreten mit Gegenständen) als hinreichend.
* **‚Es sei denn, dass es … zweckmäßiger … ist‘ (§ 153 Abs 4):** Die Ausnahme ist eine Wertung der Verfahrensökonomie oder besonderer Gründe (Eingabe).

## Befunde

* **Definitionen (`erkundigung_vernehmung_beispiele`):** Beide Teile der Definition sind nötig; wer nach förmlicher Information befragt wird, wird vernommen.
* **Erkundigungen (`erkundigung_beispiele`, `umgehung_nichtigkeit_beispiele`):** Hinweis auf die amtliche Stellung (außer bei verdeckter Ermittlung oder Offensichtlichkeit), keine Erzwingung ohne gesetzliche Pflicht, Amtsvermerk; Nichtigkeit bei Umgehung nach Wortlaut und nach Rechtssatz.
* **Vernehmung und Ladung (`vernehmung_beispiele_151`, `ladung_beispiele_151`, `ladung_mit_androhung_einspruch`):** Vorladung schriftlich in der Regel, Inhalt der Ladung (Mängelliste), Information von Beschuldigtem und Opfer, Pflicht zum Befolgen, Vorführung nur bei Androhung; Einspruch bei Androhung (RG0000078).
* **Vorführung und Videovernehmung (`vorfuehrung_beispiele`, `videovernehmung_beispiele`):** Anordnung durch Staatsanwaltschaft oder Gericht bei Entziehen oder Beeinträchtigung von Beweismitteln, Kriminalpolizei bei Gefahr im Verzug oder frischer Tat; Vernehmung unter Verwendung technischer Einrichtungen, wenn der Aufenthaltsort außerhalb des Sprengels liegt, außer bei Zweckmäßigkeit der Ladung.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Amtsvermerk (§ 95) ist in `StPO.Protokollierung` gerechnet (Brücke `amtsvermerk_wie_95`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-06.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 55 Mutanten, 52 gültig, 49 getötet, 3 überlebt, 3 ungültig. Die 3 Überlebenden vertauschen nur die Operanden oder die Klammerung von `Wertung.und` oder `Wertung.oder` (gleichwertig). Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten oder der Satz ist eine Brücke): `amtsvermerk_wie_95`, `vernehmung_beispiele_151`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder mit Grund ausgenommen:

* @nicht-modelliert p153/abs1: Zweckbestimmung (‚Vernehmungen dienen der Aufklärung einer Straftat und der Beweisaufnahme‘): beschreibt die Funktion der Vernehmung, nennt weder Voraussetzung noch Rechtsfolge; die Abgrenzung der Vernehmung ist § 151 Z 2 (`istVernehmung`). Der erste Halbsatz des § 152 Abs 1 (Zweck der Erkundigungen) ist ebenso eine bloße Zweckbestimmung; Rechenregel ist dort nur die Nichtigkeit (`umgehungsnichtigkeit`).

Nicht abgebildet sind innerhalb der Stellen der Inhalt der Rechte nach §§ 50 und 70 (nur die Pflicht zur Information in der Ladung) und die Gründe der Zuständigkeit des Gerichts nach §§ 104, 105 und 107 (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 151, 152, 153 StPO, OGH RS0129599, RS0130417, OLG Graz RG0000078, RG0000079 | `erkundigung_vernehmung_beispiele`, `erkundigung_beispiele`, `umgehung_nichtigkeit_beispiele`, `amtsvermerk_wie_95`, `vernehmung_beispiele_151`, `ladung_beispiele_151`, `ladung_mit_androhung_einspruch`, `vorfuehrung_beispiele`, `videovernehmung_beispiele`

namespace AustrianLawLean.StPO.ErkundigungenVernehmungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.EinspruchRechtsverletzung (Einspruchslage)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 151: Definitionen -/

/-- § 151 Z 1: ‚Erkundigung‘ ist das Verlangen von Auskunft und das Entgegennehmen einer Mitteilung von einer Person (`besteht`, wenn beide Teile vorliegen); sonst sagt die Definition nichts (`nichtGeregelt`).
    * @key p151/t1/satz1
    * @key p151/z1 -/
def istErkundigung (verlangenVonAuskunft entgegennehmenEinerMitteilung : Bool) : Ausgang :=
  if verlangenVonAuskunft && entgegennehmenEinerMitteilung then .besteht else .nichtGeregelt

/-- § 151 Z 2: ‚Vernehmung‘ ist das Befragen von Personen nach förmlicher Information über ihre Stellung und ihre Rechte im Verfahren (`besteht`, wenn beide Teile vorliegen); sonst sagt die Definition nichts (`nichtGeregelt`).
    Nach RS0129599 ist ein Vorgang, bei dem eine Person nach förmlicher Information befragt wird, ‚jedenfalls‘ eine Vernehmung: Das ist die Definition selbst (keine weitere Rechenregel).
    * @key p151/t1/satz1
    * @key p151/z2 -/
def istVernehmung (befragenVonPersonen foermlicheInformationUeberStellungUndRechte : Bool) : Ausgang :=
  if befragenVonPersonen && foermlicheInformationUeberStellungUndRechte then .besteht else .nichtGeregelt

/-! ## § 152: Erkundigungen -/

/-- § 152 Abs 1 Satz 2 (‚bei sonstiger Nichtigkeit‘): Dürfen die Vernehmungsbestimmungen durch Erkundigungen nicht umgangen werden, ist die Erkundigung bei Umgehung nichtig (`besteht`: Nichtigkeit als Rechtsfolge; hinreichende Bedingung, sonst `nichtGeregelt`).
    **Lesart (Spannung):** Nach dem Wortlaut genügt die Umgehung (Eingabe ‚Rechtssatz einschränkend‘ `nein`); nach RS0130417 ist die Erkundigung erst nichtig, wenn dem Organwalter die Tatsachengrundlage offenbar wird (`ja`: Umgehung und Offenbarwerden). Weichen die Sichten ab (`offen`), bleibt das Ergebnis `offen`, außer beide führen zur Nichtigkeit.
    * @key p152/abs1 -/
def umgehungsnichtigkeit (rechtssatzEinschraenkend umgehungDerVernehmungsbestimmungen tatsachengrundlageOffenbar : Wertung) : Ausgang :=
  match rechtssatzEinschraenkend with
  | .nein => vonWertungHinreichend umgehungDerVernehmungsbestimmungen
  | .ja => vonWertungHinreichend (Wertung.und umgehungDerVernehmungsbestimmungen tatsachengrundlageOffenbar)
  | .offen =>
      if Wertung.und umgehungDerVernehmungsbestimmungen tatsachengrundlageOffenbar = .ja then .besteht
      else if umgehungDerVernehmungsbestimmungen = .nein then .nichtGeregelt else .offen

/-- § 152 Abs 2 Satz 1: Soweit die Kriminalpolizei nicht verdeckt ermittelt, hat sie bei Erkundigungen auf ihre amtliche Stellung hinzuweisen, wenn diese nicht aus den Umständen offensichtlich ist (hinreichende Bedingung der Pflicht, `besteht`); ermittelt sie verdeckt oder ist die Stellung offensichtlich, sagt der Satz nichts (`nichtGeregelt`); offene Offensichtlichkeit bleibt `offen`. Für andere Stellen sagt der Satz nichts.
    * @key p152/abs2/satz1 -/
def hinweisAufAmtlicheStellung (s : Stelle) (verdeckteErmittlung : Bool) (stellungAusUmstaendenOffensichtlich : Wertung) : Ausgang :=
  match s with
  | .kriminalpolizei => if verdeckteErmittlung then .nichtGeregelt else vonWertungHinreichend (Wertung.nicht stellungAusUmstaendenOffensichtlich)
  | _ => .nichtGeregelt

/-- § 152 Abs 2 Satz 2: Die Auskunft erfolgt freiwillig und darf nicht erzwungen werden, soweit sie nicht auf Grund einer gesetzlichen Verpflichtung zu erteilen ist: Ohne gesetzliche Verpflichtung ist die Erzwingung ausgeschlossen (`ausgeschlossen`); mit ihr sagt der Satz nichts (`nichtGeregelt`).
    * @key p152/abs2/satz2 -/
def erzwingungDerAuskunft (gesetzlicheVerpflichtungZurAuskunft : Bool) : Ausgang :=
  if gesetzlicheVerpflichtungZurAuskunft then .nichtGeregelt else .ausgeschlossen

/-- § 152 Abs 3: Auskünfte und sonstige Umstände, die durch Erkundigungen erlangt wurden und für das Verfahren von Bedeutung sein können, sind in einem Amtsvermerk (§ 95) festzuhalten (hinreichende Bedingung der Pflicht, `besteht`; sonst `nichtGeregelt`); offene Bedeutung bleibt `offen`. Der Vermerk selbst wird nach `Protokollierung.vermerkMaengel` gerechnet.
    * @key p152/abs3 -/
def amtsvermerkFestzuhalten (vonBedeutungFuerDasVerfahren : Wertung) : Ausgang :=
  vonWertungHinreichend vonBedeutungFuerDasVerfahren

/-! ## § 153: Vernehmungen -/

/-- § 153 Abs 2 Satz 1: Eine Person, die vernommen werden soll, ist in der Regel schriftlich vorzuladen: Ohne Ausnahmegrund besteht die Pflicht (`besteht`); mit einem Ausnahmegrund sagt der Satz nichts (`nichtGeregelt`); bei offenem Ausnahmegrund bleibt das Ergebnis `offen`.
    * @key p153/abs2/satz1 -/
def schriftlichVorzuladen (ausnahmegrundVorhanden : Wertung) : Ausgang :=
  match ausnahmegrundVorhanden with
  | .nein => .besteht
  | .ja => .nichtGeregelt
  | .offen => .offen

/-- Was an einer Ladung fehlen kann (§ 153 Abs 2 Satz 2). -/
inductive Ladungsmangel where
  | gegenstandDesVerfahrens
  | gegenstandDerVernehmung
  | ort
  | tag
  | stunde
  deriving DecidableEq, Repr

/-- § 153 Abs 2 Satz 2: Die Ladung muss den Gegenstand des Verfahrens und der Vernehmung sowie den Ort, den Tag und die Stunde ihres Beginns enthalten. Die Funktion zählt auf, was fehlt; eine Rechtsfolge nennt der Satz nicht.
    * @key p153/abs2/satz2 -/
def ladungsMaengel (gegenstandDesVerfahrens gegenstandDerVernehmung ort tag stunde : Bool) : List Ladungsmangel :=
  (if gegenstandDesVerfahrens then [] else [.gegenstandDesVerfahrens]) ++ (if gegenstandDerVernehmung then [] else [.gegenstandDerVernehmung]) ++
  (if ort then [] else [.ort]) ++ (if tag then [] else [.tag]) ++ (if stunde then [] else [.stunde])

/-- Wer geladen wird: Beschuldigter, Opfer oder jemand anderer. -/
inductive Geladener where
  | beschuldigter
  | opfer
  | andere
  deriving DecidableEq, Repr

/-- § 153 Abs 2 Satz 3: Der Beschuldigte und das Opfer sind in der Ladung über ihre wesentlichen Rechte im Verfahren (§§ 50 und 70) zu informieren, soweit dies nicht bereits zuvor geschehen ist (`besteht`); ist es schon geschehen und für andere Personen sagt der Satz nichts (`nichtGeregelt`).
    * @key p153/abs2/satz3 -/
def informationUeberRechteInDerLadung (g : Geladener) (bereitsZuvorInformiert : Bool) : Ausgang :=
  match g with
  | .andere => .nichtGeregelt
  | _ => if bereitsZuvorInformiert then .nichtGeregelt else .besteht

/-- § 153 Abs 2 Satz 4 (erster Teil): Jedermann ist verpflichtet, eine solche Ladung (Satz 1 bis 3) zu befolgen (`besteht`, wenn eine Ladung nach Abs 2 ergangen ist); ohne Ladung sagt der Satz nichts (`nichtGeregelt`).
    * @key p153/abs2/satz4 -/
def ladungBefolgenPflicht (ladungNachAbs2Ergangen : Bool) : Ausgang :=
  if ladungNachAbs2Ergangen then .besteht else .nichtGeregelt

/-- RG0000079 (erster Teil, zu § 153 Abs 2 Satz 4; OLG Graz, 2. Instanz): Der Beschuldigte im Ermittlungsverfahren hat kein subjektives Recht, angeordnete Ladungen „ungerechtfertigt“ nicht zu befolgen (`ausgeschlossen`, wenn er Beschuldigter ist und das Nichtbefolgen ungerechtfertigt wäre); für andere Geladene und für gerechtfertigtes Ausbleiben sagt der Rechtssatz nichts (`nichtGeregelt`). Der zweite Teil des Rechtssatzes (jederzeit frei, auszusagen oder die Aussage zu verweigern) ist hier nicht gerechnet: Er wiederholt § 164 Abs 1 Satz 3 und § 7 Abs 2 und hätte keine Eingabe.
    * Rechtsprechung zu § 153 Abs 2 Satz 4 (OLG Graz RG0000079). -/
def subjektivesRechtAufNichtbefolgen (g : Geladener) (nichtBefolgenUngerechtfertigt : Bool) : Ausgang :=
  match g with
  | .beschuldigter => if nichtBefolgenUngerechtfertigt then .ausgeschlossen else .nichtGeregelt
  | .opfer | .andere => .nichtGeregelt

/-- § 153 Abs 2 Satz 4 (zweiter Teil): Im Fall des ungerechtfertigten Ausbleibens kann vorgeführt werden, wenn dies in der Ladung ausdrücklich angedroht wurde (hinreichende Bedingung der Befugnis, `besteht`); fehlt die Androhung, sagt der Satz nichts (`nichtGeregelt`); ob das Ausbleiben ungerechtfertigt war, ist eine Wertung (`offen` bleibt `offen`).
    * @key p153/abs2/satz4 -/
def vorfuehrungWegenAusbleibens (ausbleibenUngerechtfertigt : Wertung) (vorfuehrungInDerLadungAngedroht : Bool) : Ausgang :=
  if vorfuehrungInDerLadungAngedroht then vonWertungHinreichend ausbleibenUngerechtfertigt else .nichtGeregelt

/-- § 153 Abs 3 Satz 1: Wer die Vorführung des Beschuldigten zur sofortigen Vernehmung anordnet: die Staatsanwaltschaft, in den Fällen der §§ 104, 105 und 107 das Gericht. -/
def anordnendeStelleFuerVorfuehrung (fallDer104Und105Und107 : Bool) : Stelle :=
  if fallDer104Und105Und107 then .gericht else .staatsanwaltschaft

/-- § 153 Abs 3 Satz 1: Die zuständige Stelle kann die Vorführung des Beschuldigten zur sofortigen Vernehmung anordnen, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass er sich andernfalls dem Verfahren entziehen oder Beweismittel beeinträchtigen werde (hinreichende Bedingung der Befugnis, `besteht`; keine der Annahmen `ja` ergibt `nichtGeregelt`); für eine andere Stelle sagt der Satz nichts (`nichtGeregelt`).
    * @key p153/abs3/satz1 -/
def vorfuehrungAnordenbar (s : Stelle) (fallDer104Und105Und107 : Bool) (entziehenAnzunehmen beeintraechtigungVonBeweismittelnAnzunehmen : Wertung) : Ausgang :=
  if s = anordnendeStelleFuerVorfuehrung fallDer104Und105Und107 then vonWertungHinreichend (Wertung.oder entziehenAnzunehmen beeintraechtigungVonBeweismittelnAnzunehmen)
  else .nichtGeregelt

/-- § 153 Abs 3 Satz 2: Wenn eine solche Anordnung wegen Gefahr im Verzug nicht eingeholt werden kann oder wenn der Beschuldigte auf frischer Tat betreten oder unmittelbar danach glaubwürdig der Tatbegehung beschuldigt wird oder mit Gegenständen betreten wird, die auf seine Beteiligung an der Tat hinweisen, kann die Kriminalpolizei ihn von sich aus vorführen (hinreichende Bedingung der Befugnis, `besteht`); für andere Stellen und ohne einen dieser Fälle sagt der Satz nichts (`nichtGeregelt`).
    * @key p153/abs3/satz2 -/
def vorfuehrungDurchKriminalpolizei (s : Stelle) (anordnungWegenGefahrImVerzugNichtEinzuholen aufFrischerTatBetreten unmittelbarDanachGlaubwuerdigBeschuldigt mitHinweisendenGegenstaendenBetreten : Wertung) : Ausgang :=
  match s with
  | .kriminalpolizei =>
      vonWertungHinreichend (Wertung.oder anordnungWegenGefahrImVerzugNichtEinzuholen
        (Wertung.oder aufFrischerTatBetreten (Wertung.oder unmittelbarDanachGlaubwuerdigBeschuldigt mitHinweisendenGegenstaendenBetreten)))
  | _ => .nichtGeregelt

/-- § 153 Abs 4: Liegt der Aufenthaltsort eines Zeugen oder Beschuldigten außerhalb des Sprengels der zuständigen Staatsanwaltschaft oder des zuständigen Gerichts, ist die unmittelbare Vernehmung am Sitz der Staatsanwaltschaft oder des Gerichts, in deren Sprengel er sich befindet, unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung durchzuführen (`besteht`), es sei denn, es ist unter Berücksichtigung der Verfahrensökonomie zweckmäßiger oder sonst aus besonderen Gründen erforderlich, ihn vor die zuständige Staatsanwaltschaft oder das zuständige Gericht zu laden (dann `nichtGeregelt`, die Pflicht entfällt; offen bleibt `offen`). Innerhalb des Sprengels sagt der Absatz nichts.
    * @key p153/abs4 -/
def vernehmungPerVideo (aufenthaltsortAusserhalbDesSprengels : Bool) (ladungZweckmaessigerOderErforderlich : Wertung) : Ausgang :=
  if aufenthaltsortAusserhalbDesSprengels then
    match ladungZweckmaessigerOderErforderlich with
    | .nein => .besteht
    | .ja => .nichtGeregelt
    | .offen => .offen
  else .nichtGeregelt

/-! ## Sätze -/

/-- Beispiele zu § 151: Erkundigung braucht Verlangen und Entgegennehmen; Vernehmung braucht Befragen und förmliche Information. -/
theorem erkundigung_vernehmung_beispiele :
    istErkundigung true true = .besteht ∧ istErkundigung true false = .nichtGeregelt ∧ istErkundigung false true = .nichtGeregelt ∧
    istVernehmung true true = .besteht ∧ istVernehmung true false = .nichtGeregelt ∧ istVernehmung false true = .nichtGeregelt := by
  decide

/-- Beispiele zu § 152: Hinweis auf die amtliche Stellung (nicht bei verdeckter Ermittlung, nicht bei Offensichtlichkeit, nicht für andere Stellen), keine Erzwingung ohne gesetzliche Verpflichtung, Amtsvermerk. -/
theorem erkundigung_beispiele :
    hinweisAufAmtlicheStellung .kriminalpolizei false .nein = .besteht ∧ hinweisAufAmtlicheStellung .kriminalpolizei false .ja = .nichtGeregelt ∧
    hinweisAufAmtlicheStellung .kriminalpolizei true .nein = .nichtGeregelt ∧ hinweisAufAmtlicheStellung .kriminalpolizei false .offen = .offen ∧
    hinweisAufAmtlicheStellung .staatsanwaltschaft false .nein = .nichtGeregelt ∧
    erzwingungDerAuskunft false = .ausgeschlossen ∧ erzwingungDerAuskunft true = .nichtGeregelt ∧
    amtsvermerkFestzuhalten .ja = .besteht ∧ amtsvermerkFestzuhalten .nein = .nichtGeregelt ∧ amtsvermerkFestzuhalten .offen = .offen := by
  decide

/-- Beispiele zur Nichtigkeit bei Umgehung (§ 152 Abs 1 Satz 2): Nach dem Wortlaut genügt die Umgehung, nach RS0130417 muss die Tatsachengrundlage offenbar sein; weichen die Sichten ab, bleibt das Ergebnis offen. -/
theorem umgehung_nichtigkeit_beispiele :
    umgehungsnichtigkeit .nein .ja .nein = .besteht ∧ umgehungsnichtigkeit .ja .ja .nein = .nichtGeregelt ∧ umgehungsnichtigkeit .ja .ja .ja = .besteht ∧
    umgehungsnichtigkeit .offen .ja .nein = .offen ∧ umgehungsnichtigkeit .offen .ja .ja = .besteht ∧ umgehungsnichtigkeit .offen .nein .ja = .nichtGeregelt ∧
    umgehungsnichtigkeit .nein .nein .ja = .nichtGeregelt ∧ umgehungsnichtigkeit .nein .offen .ja = .offen ∧ umgehungsnichtigkeit .ja .offen .nein = .nichtGeregelt := by
  decide

/-- Brücke zu § 95 (`Protokollierung.vermerkMaengel`): Ist ein Amtsvermerk nach § 152 Abs 3 festzuhalten, richtet sich seine Beschaffenheit nach § 95; ein schriftlicher, nachvollziehbarer und vom aufnehmenden Organ unterfertigter Vermerk hat keinen Mangel. -/
theorem amtsvermerk_wie_95 :
    amtsvermerkFestzuhalten .ja = .besteht ∧ AustrianLawLean.StPO.Protokollierung.vermerkMaengel ⟨true, true, true⟩ = [] ∧
    AustrianLawLean.StPO.Protokollierung.vermerkMaengel ⟨false, true, true⟩ = [.nichtSchriftlich] := by
  decide

/-- Beispiele zu § 153 Abs 2: schriftliche Ladung in der Regel, Mängelliste, Information von Beschuldigtem und Opfer, Pflicht zum Befolgen, Vorführung nur bei Androhung. -/
theorem vernehmung_beispiele_151 :
    schriftlichVorzuladen .nein = .besteht ∧ schriftlichVorzuladen .ja = .nichtGeregelt ∧ schriftlichVorzuladen .offen = .offen := by
  decide

theorem ladung_beispiele_151 :
    ladungsMaengel true true true true true = [] ∧ ladungsMaengel false true true true true = [.gegenstandDesVerfahrens] ∧
    ladungsMaengel true false true true true = [.gegenstandDerVernehmung] ∧ ladungsMaengel true true false false false = [.ort, .tag, .stunde] ∧
    informationUeberRechteInDerLadung .beschuldigter false = .besteht ∧ informationUeberRechteInDerLadung .opfer false = .besteht ∧
    informationUeberRechteInDerLadung .beschuldigter true = .nichtGeregelt ∧ informationUeberRechteInDerLadung .andere false = .nichtGeregelt ∧
    ladungBefolgenPflicht true = .besteht ∧ ladungBefolgenPflicht false = .nichtGeregelt ∧
    vorfuehrungWegenAusbleibens .ja true = .besteht ∧ vorfuehrungWegenAusbleibens .ja false = .nichtGeregelt ∧
    vorfuehrungWegenAusbleibens .nein true = .nichtGeregelt ∧ vorfuehrungWegenAusbleibens .offen true = .offen := by
  decide

/-- Brücke zu § 106 Abs 1 Z 2 (`EinspruchRechtsverletzung.einspruchsrecht`) und die Rechtsfolge aus RG0000078: Die Ladung des Beschuldigten unter Androhung der Vorführung für den Fall ungerechtfertigten Nichterscheinens durch die Kriminalpolizei über Anordnung der Staatsanwaltschaft ist eine Zwangsmaßnahme, also hoheitliche Befugnisausübung; wer behauptet, sie sei unter Verletzung der StPO angeordnet oder durchgeführt worden, hat den Einspruch (`besteht`). Fehlt die Anordnung der Staatsanwaltschaft oder die Androhung, sagt der Rechtssatz nichts (`nichtGeregelt`: aus seinem Fehlen folgt weder eine Zwangsmaßnahme noch ihr Gegenteil); ohne Behauptung entsteht kein Einspruchsrecht (`nichtGeregelt`).
    * Rechtsprechung zu § 153 Abs 2 Satz 4 (OLG Graz RG0000078). -/
def einspruchGegenLadungMitAndrohung (durchKriminalpolizeiAufAnordnungDerStaatsanwaltschaft ladungMitAndrohungDerVorfuehrung behauptetRechtswidrigeLadung : Bool) : Ausgang :=
  if durchKriminalpolizeiAufAnordnungDerStaatsanwaltschaft && ladungMitAndrohungDerVorfuehrung then
    AustrianLawLean.StPO.EinspruchRechtsverletzung.einspruchsrecht ⟨false, behauptetRechtswidrigeLadung, true⟩
  else .nichtGeregelt

/-- Beispiele zu RG0000078 und RG0000079: Die Ladung unter Androhung der Vorführung auf Anordnung der Staatsanwaltschaft ist eine Zwangsmaßnahme mit Einspruchsrecht bei behaupteter Rechtswidrigkeit; ohne Anordnung, ohne Androhung oder ohne Behauptung folgt daraus nichts. Der Beschuldigte hat kein subjektives Recht, ungerechtfertigt nicht zu erscheinen. -/
theorem ladung_mit_androhung_einspruch :
    einspruchGegenLadungMitAndrohung true true true = .besteht ∧ einspruchGegenLadungMitAndrohung true true false = .nichtGeregelt ∧
    einspruchGegenLadungMitAndrohung false true true = .nichtGeregelt ∧ einspruchGegenLadungMitAndrohung true false true = .nichtGeregelt ∧
    subjektivesRechtAufNichtbefolgen .beschuldigter true = .ausgeschlossen ∧ subjektivesRechtAufNichtbefolgen .beschuldigter false = .nichtGeregelt ∧
    subjektivesRechtAufNichtbefolgen .opfer true = .nichtGeregelt := by
  decide

/-- Beispiele zu § 153 Abs 3: Zuständige Stelle, Befugnis der Staatsanwaltschaft und des Gerichts bei Entziehen oder Beeinträchtigung, Befugnis der Kriminalpolizei bei Gefahr im Verzug und den Fällen der frischen Tat. -/
theorem vorfuehrung_beispiele :
    anordnendeStelleFuerVorfuehrung false = .staatsanwaltschaft ∧ anordnendeStelleFuerVorfuehrung true = .gericht ∧
    vorfuehrungAnordenbar .staatsanwaltschaft false .ja .nein = .besteht ∧ vorfuehrungAnordenbar .staatsanwaltschaft false .nein .ja = .besteht ∧
    vorfuehrungAnordenbar .staatsanwaltschaft false .nein .nein = .nichtGeregelt ∧ vorfuehrungAnordenbar .staatsanwaltschaft true .ja .nein = .nichtGeregelt ∧
    vorfuehrungAnordenbar .gericht true .ja .nein = .besteht ∧ vorfuehrungAnordenbar .gericht false .ja .nein = .nichtGeregelt ∧
    vorfuehrungAnordenbar .staatsanwaltschaft false .offen .nein = .offen ∧
    vorfuehrungDurchKriminalpolizei .kriminalpolizei .ja .nein .nein .nein = .besteht ∧ vorfuehrungDurchKriminalpolizei .kriminalpolizei .nein .ja .nein .nein = .besteht ∧
    vorfuehrungDurchKriminalpolizei .kriminalpolizei .nein .nein .ja .nein = .besteht ∧ vorfuehrungDurchKriminalpolizei .kriminalpolizei .nein .nein .nein .ja = .besteht ∧
    vorfuehrungDurchKriminalpolizei .kriminalpolizei .nein .nein .nein .nein = .nichtGeregelt ∧ vorfuehrungDurchKriminalpolizei .staatsanwaltschaft .ja .nein .nein .nein = .nichtGeregelt ∧
    vorfuehrungDurchKriminalpolizei .kriminalpolizei .offen .nein .nein .nein = .offen := by
  decide

/-- Beispiele zu § 153 Abs 4: Außerhalb des Sprengels per Video, außer wenn die Ladung zweckmäßiger oder erforderlich ist. -/
theorem videovernehmung_beispiele :
    vernehmungPerVideo true .nein = .besteht ∧ vernehmungPerVideo true .ja = .nichtGeregelt ∧ vernehmungPerVideo true .offen = .offen ∧
    vernehmungPerVideo false .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ErkundigungenVernehmungen
