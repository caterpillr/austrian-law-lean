import AustrianLawLean.GBG.Grundbuchsfristen
import AustrianLawLean.GBG.Rangordnung
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Aufkündigung, Hypothekarklage und Streitanmerkung (GBG §§ 60, 61, 65, 67 bis 71)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 60 (`NOR12025575`), § 61 (`NOR12025576`), § 65 (`NOR12025580`), § 67 (`NOR12025582`), § 68 (`NOR12025583`), § 69 (`NOR12025584`), § 70 (`NOR12025585`), § 71 (`NOR12025586`).

Zitate:
* **§ 60 GBG:**
  * § 60 Abs 1: „Die Anmerkung einer gerichtlich oder notariell beurkundeten Aufkündigung einer Hypothekarforderung sowie die Anmerkung einer Hypothekarklage ist auf Begehren des Gläubigers vom Grundbuchsgericht zu bewilligen, wenn der, gegen den die Aufkündigung oder die Klage gerichtet ist, als Eigentümer der verpfändeten Liegenschaft eingetragen und die Anhängigkeit der Hypothekarklage ausgewiesen ist.“
  * § 60 Abs 2: „Die Anmerkung der Hypothekarklage kann auch vom Prozeßgericht sofort bewilligt werden.“
  * § 60 Abs 3: „Eine solche Anmerkung hat zur Folge, daß die Aufkündigung oder die Klage ihre Wirksamkeit auch gegen jeden späteren Eigentümer des Pfandes äußert und daß insbesondere die Exekution auf die verpfändete Liegenschaft auf Grund des über die angemerkte Klage erfolgten rechtskräftigen Urteiles oder exekutionsfähigen Vergleiches unmittelbar gegen jeden Eigentümer dieser Liegenschaft geführt werden kann.“
* **§ 61 GBG:**
  * § 61 Abs 1 Satz 1: „Wenn jemand, der durch eine Einverleibung in seinem bücherlichen Rechte verletzt erscheint, die Einverleibung aus dem Grunde der Ungültigkeit im Prozeßwege bestreitet und die Wiederherstellung des vorigen bücherlichen Standes begehrt, kann er die Anmerkung eines solchen Streites im Grundbuch entweder gleichzeitig mit der Klage oder später verlangen.“
  * § 61 Abs 1 Satz 2: „Die Anmerkung des Streites kann sowohl bei dem Prozeßgericht als auch bei dem Grundbuchsgericht angesucht werden.“
  * § 61 Abs 2: „Diese Streitanmerkung hat zur Folge, daß das über die Klage ergehende Urteil auch gegen die Personen, die erst nach dem Zeitpunkt, in dem das Gesuch um die Streitanmerkung an das Grundbuchsgericht gelangt ist, bücherliche Rechte erlangt haben, seine volle Wirksamkeit äußert.“
* **§ 65 GBG:**
  * § 65 Abs 1: „Steht der Kläger von der Klage ab oder wird er durch rechtskräftiges Erkenntnis abgewiesen oder hat er die Klage im Falle des § 63 in der vorgeschriebenen Frist nicht überreicht, so ist auf Ansuchen des Gegners die Löschung der Streitanmerkung zu verfügen.“
  * § 65 Abs 2: „Wird aber durch ein rechtskräftiges Urteil oder einen Vergleich die bestrittene Einverleibung ganz oder teilweise aufgehoben, so ist auf Ansuchen des Klägers die Vornahme der Löschung der bestrittenen Einverleibung in der in dem Urteil oder Vergleich ausgedrückten Art und Ausdehnung zu bewilligen und zugleich sowohl die Löschung der Streitanmerkung als aller der Einverleibungen und Vormerkungen anzuordnen, die hinsichtlich des zu löschenden Rechtes erst nach dem Zeitpunkt, in dem das Gesuch um die Streitanmerkung an das Grundbuchsgericht gelangt ist, angesucht worden sind.“
* **§ 67 GBG:**
  * § 67 Satz 1: „Erklärt das Strafgericht, daß die Einverleibung samt den bücherlichen Rechten, die etwa vor der im § 66 bezeichneten Anmerkung erworben worden sind, zu löschen sei, so hat das Grundbuchsgericht, wenn von der verletzten Partei das Erkenntnis hierüber mit der Bestätigung seiner Rechtskraft beigebracht wird, diese Löschung nach den Bestimmungen des § 65 in Vollzug setzen zu lassen.“
  * § 67 Satz 2: „Hat das Strafgericht dagegen zwar auf die Schuld des Angeklagten, jedoch nicht auf eine solche Löschung erkannt und die geschädigte Partei hinsichtlich der angesprochenen Löschung der Einverleibung auf den Zivilrechtsweg gewiesen, so steht der Partei für die Klage auf Löschung der Einverleibung und der oben bezeichneten bücherlichen Rechte eine Frist von sechzig Tagen nach Eintritt der Rechtskraft dieser Entscheidung zu.“
  * § 67 Satz 3: „Nach dem fruchtlosen Ablauf dieser Frist sowie wenn das Strafgericht auf die Schuld des Angeklagten nicht erkannt hat, ist die Löschung der Streitanmerkung auf Ansuchen dessen, der an der Aufrechterhaltung der Einverleibung ein Interesse hat, zu bewilligen.“
* **§ 68 GBG:**
  * § 68: „Wird die Löschung einer Streitanmerkung aus dem Grunde begehrt, weil die Klage auf Löschung nicht innerhalb der in den §§ 63, 67 bestimmten Fristen erhoben worden ist, so hat das Grundbuchsgericht, falls ihm nicht das Gegenteil bekannt ist, eine Tagsatzung auf kurze Zeit anzuordnen, bei welcher der, der die Streitanmerkung erwirkt hat, den Beweis zu liefern hat, daß die Klage rechtzeitig erhoben worden ist, widrigens die Löschung der Anmerkung zu bewilligen ist.“
* **§ 69 GBG:**
  * § 69: „Wenn ein bücherlicher Eigentümer oder Gläubiger, auf dessen Gut oder Forderung ein Recht einverleibt ist, aus dem Grunde der Verjährung auf gänzliche oder teilweise Löschung klagt, kann die Anmerkung des Streites bewilligt werden.“
* **§ 70 GBG:**
  * § 70: „Die Anmerkung des Streites kann auch dem bewilligt werden, der aus dem Grund der Ersitzung (§ 1498 ABGB.) die Zuerkennung eines dinglichen Rechtes begehrt.“
* **§ 71 GBG:**
  * § 71 Abs 1 Satz 1: „Die Streitanmerkung einer Löschungsklage wegen Verjährung (§ 69) oder einer Klage auf Zuerkennung eines dinglichen Rechtes in Folge der Ersitzung (§ 70) hat jedoch gegen dritte Personen keine Wirkung, die im Vertrauen auf das Grundbuch bücherliche Einverleibungen oder Vormerkungen vor dem Zeitpunkt erwirkt haben, in dem das Gesuch um die Streitanmerkung an das Grundbuchsgericht gelangt ist.“
  * § 71 Abs 1 Satz 2: „Das zuerkannte ersessene Recht genießt die Rangordnung vor allen Eintragungen, die erst nach der Streitanmerkung vorgenommen worden sind; alle damit im Widerspruch stehenden, nach der Streitanmerkung eingetragenen Rechte sind zu löschen.“
  * § 71 Abs 2: „Im übrigen ist nach den Bestimmungen des § 65 vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Löschungsklage gegen Dritte und die Strafanzeige stehen in `GBG.Loeschungsklage` (§§ 62 bis 64, 66).

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, höchstens zehn Treffer je Paragraph; § 61 hat 135). Zum Teil zu früheren Fassungen.

* § 60, OGH **RS0011455** (`ECLI:AT:OGH0002:1992:RS0011455`): Lesart zu `anmerkung60`: es muss eine echte Hypothekarklage sein. »Vor der Bewilligung ist aber zu prüfen, ob überhaupt eine Hypothekarklage vorliegt, also ob es sich um eine Klage handelt, mit der der Gläubiger aus der verpfändeten Sache seine Befriedigung sucht.«
* § 60, OGH **RS0011087** (`ECLI:AT:OGH0002:1993:RS0011087`): Ebenso: gültiges, einverleibtes Pfandrecht. »Die grundbücherliche Anmerkung der Hypothekarklage setzt die gerichtliche Geltendmachung der Sachhaftung gegen den Eigentümer der "verpfändeten Liegenschaft" voraus. Sie erfordert daher das Bestehen eines gültigen, gemäß § 415 Abs 1 ABGB nur durch die grundbücherliche Einverleibung zu erwerbenden Pfandrechtes.«
* § 60, OGH **RS0061032** (`ECLI:AT:OGH0002:1962:RS0061032`): Zu §§ 60, 61 (`anmerkung60`, `streitanmerkung61`): das Recht des Beklagten muss eingetragen sein. »Voraussetzung der Anmerkungen nach §§ 60 und 61 GBG 1955 ist, daß das Recht desjenigen, gegen den sich die Klage richtet, bereits im Grundbuch eingetragen ist.«
* § 60, OGH **RS0061026** (`ECLI:AT:OGH0002:1970:RS0061026`): Ebenso, nur zitiert. »Eine Klage auf Rückzahlung eines hypothekarisch nicht sichergestellten Darlehens kann auch dann grundbücherlich nicht angemerkt werden, wenn der Kläger einen Rangordnungsbescheid in Händen hat.«
* § 60, OGH **RS0113961** (`ECLI:AT:OGH0002:2000:RS0113961`): Zu § 60 Abs 2 und § 65, nur zitiert. »Die Löschung der Anmerkung der Hypothekarklage kann auch vom Prozessgericht bewilligt werden.«
* § 61, OGH **RS0060516** (`ECLI:AT:OGH0002:1989:RS0060516`): Zu § 61 Abs 1: die Anmerkung ist eine Grundbuchssache, nur zitiert. »Über den Antrag auf Bewilligung einer Streitanmerkung ist auch dann, wenn er im Zuge eines Rechtsstreites beim Prozessgericht gestellt wird, im Grundbuchsverfahren nach den Vorschriften des GBG zu entscheiden, weshalb kein Anspruch auf Kostenersatz besteht, sich die Fristen zum Rekurs und die Zulässigkeit des Revisionsrekurses nach dem GBG richten und die Erstattung einer (Revisionsbeantwortung) Rekursbeantwortung unzulässig ist.«
* § 61, OGH **RS0013135** (`ECLI:AT:OGH0002:1950:RS0013135`): Erbschaftsklage als weiterer Fall, nur zitiert. »Streitanmerkung ist bei Erbschaftsklagen zulässig (entgegen SZ 2/7).«
* § 61, OGH **RS0124445** (`ECLI:AT:OGH0002:2008:RS0124445`): Abgrenzung Rekurs und Löschungsklage, nur zitiert. »Die Abgrenzung zwischen Rekurs und Löschungsklage im GBG erfolgt danach, ob das Gericht nach der Aktenlage beziehungsweise dem Inhalt des Grundbuchs unrichtig entschieden hat oder ob die Eintragung - ohne Rücksicht auf die Aktenlage - der materiellen Rechtslage widerspricht. Im letzteren Fall steht lediglich die Löschungsklage zur Verfügung (ZBl 1926/297; RZ 1937, 224; SZ 46/56 = EvBl 1974/26). Eine bloße Verletzung von Formvorschriften wie zum Beispiel das Fehlen der Aufsandungserklärung (SZ 20/254 = EvBl 1939/141) oder das Fehlen der Anführung des Rechtsgrundes in der Urkunde (SZ 7/268) kann nur mit Rekurs und nicht mit Löschungsklage geltend gemacht werden, wenn durch sie keine Verletzung der materiellen Rechtslage herbeigeführt wurde.«
* § 61, OGH **RS0107070** (`ECLI:AT:OGH0002:1957:RS0107070`): Wann die Löschungsklage materiell zusteht, nur zitiert. »§ 61 GBG 1955 behandelt nur die Zulässigkeit der Streitanmerkung bei Löschungsklage, regelt aber nicht die materiellrechtliche Frage, wann eine Klage auf Löschung einer ungültigen Eintragung gewährt wird. Sie ist immer dann gegeben, wenn die Einverleibung aus dem Grunde der ursprünglichen Nichtigkeit oder durch nachträglichen Wegfall des Rechtstitels, auf dem sie beruht, vom Grundeigentümer angefochten wird. (Eintragung einer Konkurrenzklausel).«
* § 65, OGH **RS0060718** (`ECLI:AT:OGH0002:1987:RS0060718`): Lesart zu `urteilWirktGegen61`: auch gegen Rechte im Rang einer früheren Rangordnung, die nach der Streitanmerkung eingetragen sind. »Im Fall der Streitanmerkung wirkt ein über die Klage ergehendes Urteil oder ein hierüber geschlossener Vergleich auch gegen denjenigen, für den im Rang einer vorausgehenden Anmerkung der Rangordnung, jedoch erst nach der Streitanmerkung ein Recht eingetragen wurde.«
* § 65, OGH **RS0115567** (`ECLI:AT:OGH0002:2001:RS0115567`): Zu § 65 Abs 1: die Einwilligung des Klägers, nur zitiert. »Wenn der Kläger ausdrücklich in die Löschung der Klagsanmerkung einwilligt, ist die Klagsanmerkung zu löschen. Zum Nachweis dieser Einwilligung genügt gemäß § 52 GBG eine beweiswirkende Urkunde. Weist die betroffene Liegenschaft mittlerweile einen anderen als den Beklagten als Eigentümer auf, so ist darin kein Eintragungshindernis iSd § 84 Abs 1 Z 1 GBG und schon gar kein Vollzugshindernis iSd § 94 Abs 2 GBG zu sehen.«
* § 65, OGH **RS0060682** (`ECLI:AT:OGH0002:1961:RS0060682`): Zu § 65 Abs 1: erst nach Rechtskraft und auf Ansuchen. »Eine Anmerkung der Abweisung der Klage ist unzulässig. Im Falle der Abweisung der Klage ist die Streitanmerkung zu löschen, aber erst nach Rechtskraft des Urteiles und nur auf Ansuchen durch den Grundbuchsrichter.«
* § 65, OGH **RS0060840** (`ECLI:AT:OGH0002:1966:RS0060840`): Zur Zuständigkeit des Prozessrichters, nur zitiert. »Auch der Prozessrichter kann bei Vorliegen der Voraussetzungen dieser Gesetzesstelle die Löschung der Streitanmerkung verfügen. (Entgegengesetzt EvBl 1961/207, doch steht dort nicht die Zuständigkeitsfrage im Vordergrund, sondern a) die Unmöglichkeit der Anmerkung einer Abweisung der Klage, b) dass eine Streitanmerkung nicht von Amts wegen zu löschen ist).«
* § 67, OGH **RS0130513** (`ECLI:AT:OGH0002:2015:RS0130513`): Lesart zu `strafurteil67`: Tod des Beschuldigten wie Freispruch. »Es mag zwar zutreffen, dass der Hintergrund der Regelung des § 67 letzter Satz zweiter Fall GBG darin zu sehen ist, dass sich im Fall eines Freispruchs oder auch einer Einstellung nach § 190 StPO der strafrechtliche Vorwurf nicht hinreichend erhärtet hat. Für den Fall der Beendigung des Strafverfahrens infolge Todes des Beschuldigten kann allerdings nichts anderes gelten, erfolgt doch in diesem Fall gerade keine (weitere) Prüfung des erhobenen strafrechtlichen Vorwurfs.«
* § 70, OGH **RS0060890** (`ECLI:AT:OGH0002:1950:RS0060890`): Zu § 70 (Servitut aus Ersitzung). »Wird die Anerkennung einer Servitut aus dem Grunde der Ersitzung begehrt, so ist die Streitanmerkung nach § 70 GBG zulässig.«
* § 70, OGH **RS0111159** (`ECLI:AT:OGH0002:1998:RS0111159`): § 70 analog, nur zitiert. »Die Klage auf Einwilligung in die bücherliche Einverleibung einer durch Grundstücksteilung entstandenen offenkundigen Dienstbarkeit kann in analoger Anwendung des § 70 GBG im Grundbuch angemerkt werden.«
* § 70, OGH **RS0034721** (`ECLI:AT:OGH0002:1988:RS0034721`): Auch gegen den bücherlichen Nachmann, nur zitiert. »Die Streitanmerkung nach § 70 GBG kann auch gegen den bücherlichen Nachmann des Ersitzungsgegners erwirkt werden.«
* § 71, OGH **RS0117411** (`ECLI:AT:OGH0002:2003:RS0117411`): Lesart zu `wirktGegen71`: nur der entgeltliche Erwerb ist geschützt. »Im Vertrauen auf das Grundbuch ist nur der entgeltliche Erwerber der Liegenschaft geschützt. Wem eine Liegenschaft geschenkt wurde, der kann sich nicht darauf berufen, er hätte mangels grundbücherlicher Eintragung von einer Belastung der Liegenschaft nichts gewusst.«

Nicht übernommen: RS0060596 (Ausgedinge), RS0016506, RW0000179, RS0103692, RS0000216, RS0010404, RS0060701, RS0074232, RS0153194, RS0102898, RWZ0000249, RWZ0000248, RIN0100003, RS0108585, RS0060884, RS0060990.

**VwGH und VfGH:** abgefragt am 22. Dezember 2026: VwGH 90/16/0228 (`ECLI:AT:VWGH:1993:1990160228.X01`, Gebühr) und 89/02/0136 (`ECLI:AT:VWGH:1990:1989020136.X01`, Grundverkehr) zu § 61; nicht übernommen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 60 Abs 1 verlangt, dass die Anhängigkeit der Hypothekarklage ausgewiesen ist; bei der Aufkündigung gibt es keine anhängige Klage, dort ist sie nicht verlangt.
* § 71 Abs 1 Satz 1 schützt, wer ‚im Vertrauen auf das Grundbuch‘ erworben hat; nach RS0117411 nur beim entgeltlichen Erwerb.

## Befunde

* **Spätere Eigentümer sind gebunden (`hypothekarklage_wirkt_gegen_spaetere`).**
* **Streitanmerkung bindet später Erworbenes (`urteil_wirkt_gegen_spaetere`).**
* **Ersitzung wirkt nicht gegen Vertrauende (`ersitzung_und_vertrauen`).**

## Annahmen

* Zeitpunkte des Einlangens sind ganze Zahlen (wie `GBG.Rangordnung`), ein kleinerer Wert ist früher.
* ‚Echte Hypothekarklage‘ und das Vertrauen auf das Grundbuch sind `Wertung`en.
* Ein freies Fristende der 60 Tage (§ 67) rückt wie jedes Ende einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist (`fristGB`, Folgerung aus RS0060996).

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`klage67InFrist`, `streitanmerkung61`, `anmerkung6970`, `wirktGegen71`): 24 Mutanten, 24 gültig,
24 getötet, 0 überlebt, 0 ungültig.

## Nicht modelliert

Der Inhalt der Klage, die Zuständigkeit des Prozessgerichts im Einzelnen, die Kosten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60, 61, 65, 67 bis 71 GBG, OGH RS0011455, RS0060718, RS0117411, RS0130513 | `hypothekarklage_wirkt_gegen_spaetere`, `urteil_wirkt_gegen_spaetere`, `ersitzung_und_vertrauen`, `strafurteil_67_ausgaenge`

namespace AustrianLawLean.GBG.Streitanmerkung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen
open AustrianLawLean.GBG.Rangordnung (geht_vor)

/-- § 60 Abs 1: Welche Anmerkung wird begehrt? -/
inductive Art60 where
  /-- Anmerkung der Aufkündigung einer Hypothekarforderung. -/
  | aufkuendigung (gerichtlichOderNotariellBeurkundet : Bool)
  /-- Anmerkung der Hypothekarklage. -/
  | hypothekarklage (anhaengigkeitAusgewiesen : Bool) (echteHypothekarklage : Wertung)
  deriving DecidableEq, Repr

/-- § 60 Abs 1: Ist die Anmerkung zu bewilligen? Auf Begehren des Gläubigers, wenn der Gegner als Eigentümer der verpfändeten Liegenschaft eingetragen ist
    (nach RS0061032 muss das Recht eingetragen sein), dazu bei der Aufkündigung die Beurkundung und bei der Klage ihre ausgewiesene Anhängigkeit; die Klage
    muss die Sachhaftung geltend machen (RS0011455, RS0011087).
    @key 10001941/p60/abs1 -/
def anmerkung60 (begehrenDesGlaeubigers gegnerAlsEigentuemerEingetragen : Bool) (art : Art60) : Wertung :=
  if !begehrenDesGlaeubigers || !gegnerAlsEigentuemerEingetragen then .nein
  else match art with
    | .aufkuendigung b => .ofBool b
    | .hypothekarklage a e => if a then e else .nein

/-- § 60 Abs 2: Kann die Anmerkung der Hypothekarklage sofort beim Prozessgericht bewilligt werden? Für die Klage ja; die Aufkündigung nennt Abs 2 nicht.
    @key 10001941/p60/abs2 -/
def vomProzessgerichtBewilligbar60 (art : Art60) : Wertung :=
  match art with
  | .hypothekarklage _ _ => .ja
  | .aufkuendigung _ => .offen

/-- § 60 Abs 3: Wirkt die angemerkte Aufkündigung oder Klage gegen diesen Eigentümer? Gegen jeden späteren Eigentümer des Pfandes (Erwerb nach der
    Anmerkung, `geht_vor`); zu früheren sagt Abs 3 nichts. Die Exekution geht unmittelbar gegen ihn.
    @key 10001941/p60/abs3 -/
def wirktGegenEigentuemer60 (angemerkt : Bool) (anmerkung erwerb : Nat) : Wertung :=
  if angemerkt && geht_vor anmerkung erwerb then .ja else .offen

/-- § 61 Abs 1: Ist die Streitanmerkung zu bewilligen? Wer durch eine Einverleibung in seinem bücherlichen Recht verletzt erscheint, sie wegen Ungültigkeit im
    Prozess bestreitet und die Wiederherstellung begehrt, kann sie gleichzeitig mit der Klage oder später verlangen; bei Gericht oder Grundbuchsgericht. Ohne
    Klage nicht, und nicht, wenn das Recht dessen, gegen den sich die Klage richtet, nicht eingetragen ist (RS0061032, »§§ 60 und 61«).
    @key 10001941/p61/abs1/satz1
    @key 10001941/p61/abs1/satz2 -/
def streitanmerkung61 (verletztImBuecherlichenRecht klageWegenUngueltigkeit wiederherstellungBegehrt klageSpaetestensMitAnsuchen
    rechtDesBeklagtenEingetragen : Bool) : Wertung :=
  .ofBool (verletztImBuecherlichenRecht && klageWegenUngueltigkeit && wiederherstellungBegehrt && klageSpaetestensMitAnsuchen && rechtDesBeklagtenEingetragen)

/-- § 61 Abs 2: Wirkt das Urteil gegen den, der erst nach dem Einlangen des Gesuches um Streitanmerkung beim Grundbuchsgericht bücherliche Rechte erlangt
    hat? Ja (auch wenn er im Rang einer früheren Anmerkung eingetragen wird, RS0060718); für frühere Erwerber sagt Abs 2 nichts.
    @key 10001941/p61/abs2 -/
def urteilWirktGegen61 (gesuchStreitanmerkung erlangtAm : Nat) : Wertung :=
  if geht_vor gesuchStreitanmerkung erlangtAm then .ja else .offen

/-- Warum die Streitanmerkung gelöscht werden soll (§ 65 Abs 1). -/
inductive Loeschungsgrund65 where
  | klageZurueckgezogen
  | rechtskraeftigAbgewiesen
  | fristDesParagraph63Versaeumt
  | keiner
  deriving DecidableEq, Repr

/-- § 65 Abs 1: Ist die Löschung der Streitanmerkung zu verfügen? Auf Ansuchen des Gegners, wenn der Kläger von der Klage absteht, rechtskräftig abgewiesen wird
    oder im Fall des § 63 die Frist versäumt hat (RS0060682: erst nach Rechtskraft). Ohne Ansuchen nicht; sonst sagt Abs 1 nichts.
    @key 10001941/p65/abs1 -/
def streitanmerkungLoeschen65 (gegnerSuchtAn : Bool) (grund : Loeschungsgrund65) : Wertung :=
  if !gegnerSuchtAn then .nein else if grund = .keiner then .offen else .ja

/-- § 65 Abs 2: Ist eine Eintragung mit der Streitanmerkung zu löschen, weil die Einverleibung ganz oder teilweise aufgehoben wurde? Auf Ansuchen des Klägers
    die Eintragungen hinsichtlich des zu löschenden Rechtes, die erst nach dem Einlangen des Gesuches um die Streitanmerkung angesucht wurden.
    @key 10001941/p65/abs2 -/
def zuLoeschen65 (urteilOderVergleich klaegerSuchtAn hinsichtlichDesRechtes : Bool) (gesuchStreitanmerkung angesuchtAm : Nat) : Bool :=
  urteilOderVergleich && klaegerSuchtAn && hinsichtlichDesRechtes && geht_vor gesuchStreitanmerkung angesuchtAm

/-- § 65 Abs 2 mit dem Urteil oder Vergleich: ‚ganz oder teilweise‘: gelöscht wird in der ausgedrückten Ausdehnung.
    * Stelle § 65 Abs 2. -/
def geloeschterBetrag65 (eingetragen aufgehoben : Nat) : Nat := min eingetragen aufgehoben

/-- Was nach dem Strafurteil zu tun ist (§ 67). -/
inductive Folge67 where
  /-- Löschung nach § 65 Abs 2 auf Antrag der verletzten Partei mit Rechtskraftbestätigung. -/
  | loeschungNach65
  /-- Zivilrechtsweg: Klage binnen 60 Tagen. -/
  | klageBinnen60Tagen
  /-- Löschung der Streitanmerkung auf Ansuchen des an der Einverleibung Interessierten. -/
  | streitanmerkungLoeschen
  | offen
  deriving DecidableEq, Repr

/-- § 67 Satz 1 bis 3: Folge des Strafurteils nach der Anmerkung nach § 66. Erklärt das Strafgericht die Einverleibung zu löschen: Löschung. Schuldspruch ohne
    Löschung mit Verweisung auf den Zivilrechtsweg: Klage binnen 60 Tagen. Kein Schuldspruch (auch Tod des Beschuldigten, RS0130513): Löschung der
    Anmerkung. Schuldspruch ohne Löschung und ohne Verweisung: nicht geregelt.
    @key 10001941/p67/t1/satz1
    @key 10001941/p67/t1/satz2
    @key 10001941/p67/t1/satz3 -/
def strafurteil67 (loeschungErkannt schuldspruch aufZivilrechtswegVerwiesen : Bool) : Folge67 :=
  if loeschungErkannt then .loeschungNach65
  else if !schuldspruch then .streitanmerkungLoeschen
  else if aufZivilrechtswegVerwiesen then .klageBinnen60Tagen
  else .offen

/-- § 67 Satz 2: Ist die Klage rechtzeitig? Binnen 60 Tagen nach Rechtskraft der Entscheidung; ein freier Endtag rückt (`fristGB`, eine Folgerung aus RS0060996).
    Die Tage vom 22. März bis 30. April 2020 zählen nach § 2 1. COVID-19-JuBG nicht mit (`Grundlagen.HemmungFruehjahr2020`); gehen die Zählungen auseinander, `offen`.
    * Stelle § 67 Satz 2.
    * @key 20011087/p2/t1 -/
def klage67InFrist (rechtskraft klage : Datum) : Wertung :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.beideEnden
    (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.enden (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) rechtskraft (tageSpaeter rechtskraft 60))
    (fun e => fristGB e klage)

/-- § 68: Muss die Streitanmerkung gelöscht werden, weil die Klage nicht innerhalb der Frist der §§ 63, 67 erhoben sein soll? Ist dem Grundbuchsgericht das
    Gegenteil bekannt, keine Tagsatzung; sonst kommt es in der Tagsatzung auf den Beweis des Anmerkungswerbers an (`beweisRechtzeitig`).
    @key 10001941/p68/t1 -/
def streitanmerkungLoeschen68 (gerichtKenntGegenteil : Bool) (beweisRechtzeitig : Wertung) : Wertung :=
  if gerichtKenntGegenteil then .nein else Wertung.nicht beweisRechtzeitig

/-- Klagen, deren Anmerkung §§ 69 und 70 vorsehen, mit ihrem Tatbestand. -/
inductive Klagsgrund where
  /-- § 69: Löschung wegen Verjährung; `klaegerIstBelasteterEigentuemerOderGlaeubiger`: bücherlicher Eigentümer oder Gläubiger, auf dessen Gut oder
      Forderung das Recht einverleibt ist. -/
  | verjaehrung (klaegerIstBelasteterEigentuemerOderGlaeubiger : Bool)
  /-- § 70: Ersitzung; `zuerkennungDinglichenRechtsBegehrt`: die Klage begehrt die Zuerkennung eines dinglichen Rechtes. -/
  | ersitzung (zuerkennungDinglichenRechtsBegehrt : Bool)
  | andere
  deriving DecidableEq, Repr

/-- §§ 69, 70: Kann die Streitanmerkung bewilligt werden? Für die Löschungsklage wegen Verjährung eines Eigentümers oder Gläubigers, auf dessen Gut oder
    Forderung das Recht einverleibt ist, und für die Klage auf Zuerkennung eines dinglichen Rechtes aus Ersitzung; sonst sagen §§ 69, 70 nichts.
    @key 10001941/p69/t1
    @key 10001941/p70/t1 -/
def anmerkung6970 : Klagsgrund → Wertung
  | .verjaehrung b => if b then .ja else .offen
  | .ersitzung b => if b then .ja else .offen
  | .andere => .offen

/-- § 71 Abs 1 Satz 1: Wirkt die Streitanmerkung nach §§ 69, 70 gegen diesen Dritten? Nicht gegen den, der im Vertrauen auf das Grundbuch vor dem Einlangen
    des Gesuches erwirkt hat (nur entgeltlich, RS0117411); erworben nach dem Gesuch wirkt sie; bei gleichem Zeitpunkt und sonst offen (§ 71 schützt nur, wer
    ‚vor‘ dem Einlangen erworben hat).
    @key 10001941/p71/abs1/satz1
    @key 10001941/p71/abs2 -/
def wirktGegen71 (gesuch erwirktAm : Nat) (imVertrauenAufDasGrundbuch : Wertung) (entgeltlich : Bool) : Wertung :=
  if geht_vor gesuch erwirktAm then .ja
  else if erwirktAm = gesuch then .offen
  else if entgeltlich then Wertung.nicht imVertrauenAufDasGrundbuch
  else .offen

/-- § 71 Abs 1 Satz 2: Ist eine Eintragung nach der Zuerkennung des ersessenen Rechtes zu löschen? Ist sie erst nach der Streitanmerkung vorgenommen und steht
    sie im Widerspruch, ja; das ersessene Recht geht diesen Eintragungen im Rang vor.
    @key 10001941/p71/abs1/satz2 -/
def zuLoeschen71 (streitanmerkung eintragung : Nat) (widerspricht : Bool) : Bool := geht_vor streitanmerkung eintragung && widerspricht

/-- § 60 Abs 1 und 3: Eine beurkundete Aufkündigung oder ausgewiesene Klage wird angemerkt und wirkt gegen den späteren Eigentümer. -/
theorem hypothekarklage_wirkt_gegen_spaetere :
    anmerkung60 true true (.hypothekarklage true .ja) = .ja ∧ anmerkung60 true true (.hypothekarklage false .ja) = .nein ∧
      anmerkung60 true true (.hypothekarklage true .nein) = .nein ∧ anmerkung60 true false (.hypothekarklage true .ja) = .nein ∧
      anmerkung60 false true (.hypothekarklage true .ja) = .nein ∧ anmerkung60 true true (.aufkuendigung true) = .ja ∧
      anmerkung60 true true (.aufkuendigung false) = .nein ∧ vomProzessgerichtBewilligbar60 (.hypothekarklage true .ja) = .ja ∧
      vomProzessgerichtBewilligbar60 (.aufkuendigung true) = .offen ∧ wirktGegenEigentuemer60 true 10 11 = .ja ∧
      wirktGegenEigentuemer60 true 10 10 = .offen ∧ wirktGegenEigentuemer60 false 10 11 = .offen := by decide

/-- § 61: Streitanmerkung nur mit Klage, Urteil wirkt gegen Spätere. -/
theorem urteil_wirkt_gegen_spaetere :
    streitanmerkung61 true true true true true = .ja ∧ streitanmerkung61 true true true false true = .nein ∧
      streitanmerkung61 false true true true true = .nein ∧ streitanmerkung61 true false true true true = .nein ∧
      streitanmerkung61 true true false true true = .nein ∧ streitanmerkung61 true true true true false = .nein ∧
      urteilWirktGegen61 20 21 = .ja ∧ urteilWirktGegen61 20 20 = .offen ∧
      urteilWirktGegen61 20 19 = .offen := by decide

/-- § 65: Löschung der Anmerkung und der Folgeeintragungen. -/
theorem loeschung_nach_65 :
    streitanmerkungLoeschen65 true .klageZurueckgezogen = .ja ∧ streitanmerkungLoeschen65 true .rechtskraeftigAbgewiesen = .ja ∧
      streitanmerkungLoeschen65 true .fristDesParagraph63Versaeumt = .ja ∧ streitanmerkungLoeschen65 true .keiner = .offen ∧
      streitanmerkungLoeschen65 false .klageZurueckgezogen = .nein ∧ zuLoeschen65 true true true 20 21 = true ∧
      zuLoeschen65 true true true 20 20 = false ∧ zuLoeschen65 false true true 20 21 = false ∧
      zuLoeschen65 true false true 20 21 = false ∧ zuLoeschen65 true true false 20 21 = false ∧
      geloeschterBetrag65 100 40 = 40 ∧ geloeschterBetrag65 100 140 = 100 := by decide

/-- § 67: Die Ausgänge; die Klage am 60. Tag ist rechtzeitig, ein freier 60. Tag rückt. -/
theorem strafurteil_67_ausgaenge :
    strafurteil67 true true false = .loeschungNach65 ∧ strafurteil67 false false false = .streitanmerkungLoeschen ∧
      strafurteil67 false false true = .streitanmerkungLoeschen ∧ strafurteil67 false true true = .klageBinnen60Tagen ∧
      strafurteil67 false true false = .offen ∧ klage67InFrist ⟨2026, 3, 1⟩ ⟨2026, 4, 30⟩ = .ja ∧
      klage67InFrist ⟨2026, 3, 1⟩ ⟨2026, 5, 4⟩ = .nein ∧ klage67InFrist ⟨2026, 3, 3⟩ ⟨2026, 5, 4⟩ = .ja ∧
      klage67InFrist ⟨2026, 3, 3⟩ ⟨2026, 5, 5⟩ = .nein := by decide

/-- §§ 68 bis 70. -/
theorem tagsatzung_und_weitere_anmerkungen :
    streitanmerkungLoeschen68 true .nein = .nein ∧ streitanmerkungLoeschen68 false .nein = .ja ∧
      streitanmerkungLoeschen68 false .ja = .nein ∧ streitanmerkungLoeschen68 false .offen = .offen ∧
      anmerkung6970 (.verjaehrung true) = .ja ∧ anmerkung6970 (.verjaehrung false) = .offen ∧ anmerkung6970 (.ersitzung true) = .ja ∧
      anmerkung6970 (.ersitzung false) = .offen ∧ anmerkung6970 .andere = .offen := by decide

/-- § 71: Vertrauenserwerb vor dem Gesuch bleibt, außer bei Schenkung offen; bei gleichem Zeitpunkt offen, auch wenn das Vertrauen feststeht; spätere
    Eintragungen weichen. -/
theorem ersitzung_und_vertrauen :
    wirktGegen71 20 10 .ja true = .nein ∧ wirktGegen71 20 10 .nein true = .ja ∧ wirktGegen71 20 10 .ja false = .offen ∧
      wirktGegen71 20 30 .ja true = .ja ∧ wirktGegen71 20 20 .offen true = .offen ∧
      wirktGegen71 20 20 .ja true = .offen ∧ wirktGegen71 20 19 .ja true = .nein ∧ wirktGegen71 20 21 .ja true = .ja ∧ zuLoeschen71 20 21 true = true ∧
      zuLoeschen71 20 20 true = false ∧ zuLoeschen71 20 21 false = false := by decide

/-- Frühjahr 2020: Rechtskraft am 1. März 2020, die 60 Tage enden rechnerisch am 30. April, mit den 40 Tagen am 9. Juni. -/
theorem klage67_fruehjahr2020 : klage67InFrist ⟨2020, 3, 1⟩ ⟨2020, 6, 9⟩ = .ja ∧ klage67InFrist ⟨2020, 3, 1⟩ ⟨2020, 6, 10⟩ = .nein := by decide +kernel

end AustrianLawLean.GBG.Streitanmerkung
