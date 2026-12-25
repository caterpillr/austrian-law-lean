import AustrianLawLean.GewO.Holzbau149

/-!
# Gewerbeordnung: Märkte (§§ 286 bis 293 GewO 1994)

Ein Markt ist, wo regelmäßig viele Verkäufer an einem Ort zusammenkommen. Ob eine Veranstaltung ‚Flohmarkt‘ heißt, ist gleichgültig. Regelmäßige Märkte brauchen eine Verordnung der Gemeinde,
ein gelegentlicher Markt aus besonderem Anlass (Gelegenheitsmarkt) eine Bewilligung der Gemeinde. Ohne Grundlage ist der Verkauf in der Art eines Marktes verboten. Die Gemeinde erlässt die
Marktordnung. Privatrechtliche Entgelte für die Markteinrichtungen darf sie nur verlangen, wenn sie dafür keine Abgaben einhebt, und nur so hoch, wie Verzinsung und Tilgung es erfordern.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 286 (`NOR40096346`) seit 27. Februar 2008, § 287 (`NOR12082550`) seit
19. März 1994, § 288 (`NOR40168102`) seit 27. März 2015, § 289 (`NOR40096347`) seit 27. Februar 2008, §§ 290 bis 293 (`NOR12082553`, `NOR12082554`, `NOR12082555`, `NOR12082556`) seit
19. März 1994. Vor dem Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 286 GewO** (`NOR40096346`):
  * § 286 Abs 1 Satz 1: „Unter einem Markt im Sinne dieses Bundesgesetzes ist eine Veranstaltung zu verstehen, bei der auf einem örtlich bestimmten Gebiet (Marktplatz, Markthalle) zu bestimmten Markttagen und Marktzeiten Waren feilgeboten und verkauft werden.“
  * § 286 Abs 1 Satz 2: „Ein Markt darf nur auf Grund einer Verordnung der Gemeinde, in der der Markt abgehalten werden soll, stattfinden.“
  * § 286 Abs 1 Satz 3: „Jedermann hat das Recht, auf Märkten Waren nach Maßgabe der von der Gemeinde hiefür durch Verordnung bestimmten Voraussetzungen feilzubieten und zu verkaufen.“
  * § 286 Abs 2 Satz 1: „Unter einem Gelegenheitsmarkt ( … Quasimarkt … ) ist eine marktähnliche Verkaufsveranstaltung zu verstehen, die nur gelegentlich aus besonderen Anlässen abgehalten wird.“
  * § 286 Abs 2 Satz 2: „Ein Gelegenheitsmarkt darf nur auf Grund einer Bewilligung der Gemeinde, in der die Veranstaltung abgehalten werden soll, stattfinden.“
  * § 286 Abs 3: „Marktähnliche Verkaufsveranstaltungen, bei denen Land- oder Forstwirte aus ihrer eigenen Produktion Erzeugnisse, wie sie von Land- oder Forstwirten im Rahmen der Bestimmungen des § 2 Abs. 3 und 4 auf den Markt gebracht werden, feilbieten und verkaufen (Bauernmärkte), sind keine Märkte im Sinne dieses Bundesgesetzes.“
  * § 286 Abs 4: „Marktähnliche Verkaufsveranstaltungen von kurzer Dauer, die in herkömmlicher Art und Weise zu wohltätigen Zwecken veranstaltet werden, sind keine Märkte im Sinne dieses Bundesgesetzes.“
  * § 286 Abs 5: „Nicht als Märkte im Sinne dieses Bundesgesetzes sind Messen und messeähnliche Veranstaltungen zu verstehen.“
  * § 286 Abs 6: „Ein Markt oder Gelegenheitsmarkt liegt auch dann vor, wenn die Veranstaltung als Flohmarkt deklariert wird, sofern die Voraussetzungen der Abs. 1 oder 2 gegeben sind und keine Ausnahme nach den Abs. 3 bis 5 vorliegt.“
* **§ 287 GewO** (`NOR12082550`):
  * § 287 Abs 1: „Unbeschadet des § 286 Abs. 3 und Abs. 4 sind der Verkauf und das Feilbieten von Waren in der Art eines Marktes verboten, wenn hiefür keine Verordnung der Gemeinde, in der der Markt abgehalten werden soll, besteht und auch kein Gelegenheitsmarkt bewilligt ist.“
  * § 287 Abs 2: „Waren, deren marktmäßiger Verkauf aus Gründen der öffentlichen Ruhe, Ordnung und Sicherheit, des Schutzes der Gesundheit von Menschen oder der Vermeidung der Verschleppung von Krankheiten von Pflanzen oder Tieren nicht vertretbar ist, dürfen auf Märkten nicht feilgehalten werden.“
  * § 287 Abs 3: „Der Bundesminister für wirtschaftliche Angelegenheiten hat die Waren zu bezeichnen, auf die Abs. 2 anzuwenden ist.“
* **§ 288 GewO** (`NOR40168102`):
  * § 288 Abs 1: „Die §§ 286 bis 294, 368 Z 13 sowie Z 14, soweit Z 14 die §§ 286 bis 294 betrifft, gelten auch für die von den Bestimmungen dieses Bundesgesetzes ausgenommenen Tätigkeiten.“
  * § 288 Abs 2: „Personen, die im Ausland eine Erwerbstätigkeit befugt ausüben, dürfen Waren auf Märkten feilhalten und verkaufen, soweit in dieser Hinsicht Gegenseitigkeit gewährleistet ist.“
  * § 288 Abs 3: „Die Gewerbetreibenden haben beim Feilbieten und beim Verkauf der Waren auf einem Markt oder Gelegenheitsmarkt die Verständigung über die Eintragung im GISA (§ 340 Abs. 1) stets mitzuführen und auf Verlangen der behördlichen Organe vorzuweisen.“
* **§ 289 GewO** (`NOR40096347`):
  * § 289 Abs 1 Satz 1: „Eine Verordnung der Gemeinde nach § 286 Abs. 1 ist zu erlassen, wenn ein Bedarf nach der Abhaltung des Marktes angenommen werden kann und nicht zu befürchten ist, daß das öffentliche Interesse an der Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit, am Schutz der Gesundheit und am ungestörten Straßenverkehr beeinträchtigt oder daß die wirtschaftliche Lage der ansässigen Gewerbetreibenden wesentlich ungünstig beeinflußt wird.“
  * § 289 Abs 1 Satz 2: „Eine solche Verordnung darf die Ermächtigung enthalten, mit der Durchführung eines Marktes oder aller Märkte einen Dritten zu betrauen.“
  * § 289 Abs 2 Satz 1: „Eine Verordnung gemäß Abs. 1 hat jedenfalls zu enthalten:“
  * § 289 Abs 2 Z 1: „die Angabe des Gebiets innerhalb der Gemeinde, auf dem der Markt abgehalten wird;“
  * § 289 Abs 2 Z 2: „die Bestimmung der Markttage und der Marktzeiten, an denen der Markt abgehalten wird (Markttermine);“
  * § 289 Abs 2 Z 3: „die Bezeichnung der Waren oder Warengruppen, die den Hauptgegenstand des Marktverkehrs bilden.“
* **§ 290 GewO** (`NOR12082553`):
  * § 290 Abs 1: „Im Verfahren zur Erlassung einer Verordnung gemäß § 286 Abs. 1 sind die Landeskammer der gewerblichen Wirtschaft, die Kammer für Arbeiter und Angestellte und die Landwirtschaftskammer zu hören.“
  * § 290 Abs 2: „Die Gemeinde hat die Landeskammer der gewerblichen Wirtschaft, die Kammer für Arbeiter und Angestellte und die Landwirtschaftskammer zu verständigen, wenn ein vorgesehener Markt nicht abgehalten wird.“
* **§ 291 GewO** (`NOR12082554`):
  * § 291 Abs 1: „Vor der Bewilligung eines Gelegenheitsmarktes sind die Landeskammer der gewerblichen Wirtschaft, die Kammer für Arbeiter und Angestellte und die Landwirtschaftskammer zu hören.“
  * § 291 Abs 2: „Der Bescheid hat neben den im § 289 Abs. 2 angeführten Angaben auch die Gelegenheit zu bezeichnen, die den Anlaß für die Abhaltung des Marktes bildet und für ihn bestimmend ist.“
  * § 291 Abs 3: „Die Gemeinde hat die im Abs. 1 genannten Kammern von der Erteilung einer Bewilligung zur Abhaltung eines Gelegenheitsmarktes zu verständigen.“
* **§ 292 GewO** (`NOR12082555`):
  * § 292 Abs 1: „Bei der Vergabe des Marktplatzes an die Marktbesucher durch die Gemeinde ist neben der Bedachtnahme auf den auf dem Markt zur Verfügung stehenden Raum darauf zu achten, daß jede der auf dem Markt zugelassenen Waren oder Warengruppen, die einen Hauptgegenstand des Marktverkehrs bilden, in entsprechender Qualität durch eine genügende Zahl von Marktbesuchern feilgehalten wird.“
  * § 292 Abs 2 Satz 1: „Die Gemeinden dürfen von den Marktbesuchern für die Benützung der Markteinrichtungen nur dann privatrechtliche Entgelte verlangen, wenn sie hiefür keine Abgaben auf Grund des Finanz-Verfassungsgesetzes 1948, BGBl. Nr. 45, und des Finanzausgleichsgesetzes 1993, BGBl. Nr. 30, einheben.“
  * § 292 Abs 2 Satz 2: „Solche Entgelte dürfen nur als Vergütung für den überlassenen Raum, den Gebrauch von Marktständen und Gerätschaften und für andere mit der Abhaltung des Marktes verbundene Auslagen eingehoben und nicht höher bemessen werden, als es zur Verzinsung und Tilgung der für die Errichtung, die Erhaltung und den Betrieb der Markteinrichtungen aufgewendeten Beträge erforderlich ist.“
* **§ 293 GewO** (`NOR12082556`):
  * § 293 Abs 1 Satz 1: „Die Gemeinde hat hinsichtlich des Marktes oder der Märkte ihres Gebietes eine Marktordnung zu erlassen, die jedenfalls zu enthalten hat:“
  * § 293 Abs 1 Z 1: „die genaue räumliche Abgrenzung des Marktes;“
  * § 293 Abs 1 Z 2: „Bestimmungen über die Marktzeiten und Markttage (Markttermine);“
  * § 293 Abs 1 Z 3: „die gattungsmäßige Bezeichnung des Marktes und die Angabe der Haupt- und Nebengegenstände des Marktverkehrs;“
  * § 293 Abs 1 Z 4: „die Regelung betreffend die Vormerkung und die Vergabe von Marktplätzen und Markteinrichtungen;“
  * § 293 Abs 1 Z 5: „Bestimmungen über die Ausweisleistung und die Überwachung der Marktbesucher;“
  * § 293 Abs 1 Z 6: „die Regelung des Verlustes (Widerrufes) von Marktplätzen und Markteinrichtungen bei Vergabe durch Bescheid und der Untersagung der weiteren Ausübung der Markttätigkeit bei zivilrechtlicher Vergabe.“
  * § 293 Abs 2 Satz 1: „Darüber hinaus kann die Marktordnung insbesondere noch enthalten:“
  * § 293 Abs 2 Z 1: „Bestimmungen darüber, ob und inwieweit die Marktbesucher auf den Marktplätzen selbst standfeste Bauten errichten dürfen, und über die Verpflichtung, solche Bauten im Falle des Verlustes des Marktplatzes zu entfernen;“
  * § 293 Abs 2 Z 2: „Bestimmungen, die die Reinhaltung des Marktes sichern;“
  * § 293 Abs 2 Z 3: „Bestimmungen über die Tätigkeit der Markthelfer;“
  * § 293 Abs 2 Z 4: „Bestimmungen darüber, inwieweit der Ausschank von Getränken und die Verabreichung von Speisen gestattet sind.“
  * § 293 Abs 3 Satz 1: „Für einen Gelegenheitsmarkt (§ 286 Abs. 2) ist eine Marktordnung dann zu erlassen, wenn dies wegen der Eigenart, Dauer und besonderen Bedeutung dieser Veranstaltung oder im Interesse der Marktbesucher oder Käufer erforderlich ist.“
  * § 293 Abs 3 Satz 2: „In diesem Fall sind die Abs. 1 und 2 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026: VwGH zu § 286 neun Rechtssätze, zu § 289 keiner, zu § 292 zwei; VfGH zu § 286 vier Treffer, zu ‚Gelegenheitsmarkt‘ keiner. Weitere Paragrafen nicht abgefragt.
Verwendet:

* VfGH B 769/03, ECLI:AT:VFGH:2004:B769.2003: Flohmärkte und Bauernmärkte sind Sache des Gewerberechts, nicht des Veranstaltungsrechts der Länder.
* VfGH V 71/04, ECLI:AT:VFGH:2005:V71.2004: die Vergabe der Stände darf keinen geschlossenen Kreis der Vorjahresinhaber bevorzugen.
* VfGH G 329/2016, ECLI:AT:VFGH:2017:G329.2016: der Antrag, das Wort ‚insbesondere‘ in § 293 Abs 2 aufzuheben, wurde abgewiesen.
* VwGH 2011/04/0023, ECLI:AT:VWGH:2012:2011040023.X01: im Verfahren über die Bewilligung eines Gelegenheitsmarktes hat nur der Antragsteller Parteistellung.
* VwGH 98/01/0257, ECLI:AT:VWGH:2003:1998010257.X07 (zum Sicherheitspolizeigesetz): ob die Obergrenze des § 292 Abs 2 einem privaten Erwerbsinteresse der Gemeinde entgegensteht, ist zu prüfen.

## Spannungen

**Wortlautfragen:**

* § 287 Abs 1 verbietet den Verkauf in der Art eines Marktes ohne Verordnung und ohne bewilligten Gelegenheitsmarkt; Messen nimmt der Absatz nicht ausdrücklich aus. `untersagt` gibt für eine Messe offen.
* § 286 Abs 2 Satz 2 verlangt für den Gelegenheitsmarkt eine Bewilligung; § 287 Abs 1 nennt Verordnung oder Bewilligung. Gelesen als: Ein Gelegenheitsmarkt braucht die Bewilligung, eine Verordnung allein
  genügt nicht.
* § 288 Abs 2 verlangt Gegenseitigkeit für Personen, die im Ausland eine Erwerbstätigkeit befugt ausüben; für Staaten des EWR geht Unionsrecht vor (Lesart, nicht gerechnet).

## Befunde

* **Ein regelmäßiger Markt ohne Verordnung ist verboten, ein Gelegenheitsmarkt ohne Bewilligung auch (`ohne_grundlage_verboten`).**
* **Wer eine Veranstaltung Flohmarkt nennt, ändert nichts (`name_flohmarkt_zaehlt_nicht`).**
* **Privatrechtliche Entgelte neben Abgaben darf die Gemeinde nicht verlangen (`entgelt_nur_ohne_abgabe`).**

## Annahmen

* Bedarf, Beeinträchtigungen, wirtschaftliche Auswirkungen, Gegenseitigkeit, die Erforderlichkeit einer Marktordnung und die angemessene Vertretung der Warengruppen sind Wertungen.
* Messen, Bauernmärkte (§ 286 Abs 3) und Wohltätigkeitsveranstaltungen (§ 286 Abs 4) sind keine Märkte; `einordnung` unterscheidet Abs 3 und 4 nicht voneinander.

## Nicht modelliert

* @nicht-modelliert 10007517/p287/abs3: Auftrag an den Bundesminister, die Waren des Abs 2 zu bezeichnen; die Bezeichnung ist hier Eingabe.
* @nicht-modelliert 10007517/p288/abs1: Erstreckung der §§ 286 bis 294 auf die vom Gesetz ausgenommenen Tätigkeiten; nichts zu rechnen.
* @nicht-modelliert 10007517/p294/t1/satz1: Veterinärrechtliche Vorschriften bleiben unberührt; nichts zu rechnen.
* @nicht-modelliert 10007517/p294/t1/satz2: Ende des Verweises auf das III. Hauptstück (Satzteilung).
* § 295 ist entfallen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 286 bis 293 GewO, VfGH B 769/03, VfGH G 329/2016 | `ohne_grundlage_verboten`, `name_flohmarkt_zaehlt_nicht`, `entgelt_nur_ohne_abgabe`

namespace AustrianLawLean.GewO.Markt286

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 286. -/
def fassung286 : Datum := ⟨2008, 2, 27⟩
/-- Beginn der gelesenen Fassung der §§ 287 und 290 bis 293. -/
def fassungAlt : Datum := ⟨1994, 3, 19⟩
/-- Beginn der gelesenen Fassung des § 288. -/
def fassung288 : Datum := ⟨2015, 3, 27⟩
/-- Beginn der gelesenen Fassung des § 289. -/
def fassung289 : Datum := ⟨2008, 2, 27⟩

/-! ## § 286: Was ein Markt ist -/

/-- Merkmale einer Veranstaltung. `name` (Flohmarkt und dergleichen) zählt nach dem Wortlaut nicht. -/
structure Veranstaltung where
  /-- Örtlich begrenztes Zusammentreffen von Käufern und Verkäufern. -/
  oertlichBegrenzt : Bool
  /-- Mehrere Gewerbetreibende oder sonstige Personen bieten Waren feil. -/
  mehrereVerkaeufer : Bool
  /-- Regelmäßig, zu bestimmten Zeiten. -/
  regelmaessig : Bool
  /-- Nicht regelmäßig oder in größeren Zeitabschnitten, aus besonderem Anlass. -/
  ausBesonderemAnlass : Bool
  /-- Messen und messeähnliche Veranstaltungen (Abs 3 und 4). -/
  messe : Bool
  /-- Veranstaltung nach Abs 3 (Wohltätigkeit und dergleichen). -/
  nachAbs3 : Bool
  bezeichnungFlohmarkt : Bool

/-- Einordnung nach § 286. -/
inductive Einordnung where
  | markt | gelegenheitsmarkt | messe | veranstaltungNachAbs3 | keinMarkt
  deriving DecidableEq, Repr

/-- **§ 286 Abs 1, 2 und 6:** Märkte sind regelmäßige, örtlich begrenzte Zusammenkünfte mehrerer Verkäufer und Käufer; Gelegenheitsmärkte solche aus besonderem Anlass.
    * @key 10007517/p286/abs1/satz1
    * @key 10007517/p286/abs2/satz1
    * @key 10007517/p286/abs3
    * @key 10007517/p286/abs4
    * @key 10007517/p286/abs5
    * @key 10007517/p286/abs6 -/
def einordnung (tag : Datum) (v : Veranstaltung) : Option Einordnung :=
  seit fassung286 tag (
    if v.nachAbs3 then .veranstaltungNachAbs3
    else if v.messe then .messe
    else if !(v.oertlichBegrenzt && v.mehrereVerkaeufer) then .keinMarkt
    else if v.regelmaessig then .markt
    else if v.ausBesonderemAnlass then .gelegenheitsmarkt
    else .keinMarkt)

/-! ## § 287 und § 288: Grundlage und Teilnahme -/

/-- **§ 286 Abs 1 Satz 2, Abs 2 Satz 2 und § 287 Abs 1:** Ein Markt braucht die Verordnung, ein Gelegenheitsmarkt die Bewilligung; ohne Grundlage ist der Verkauf in der Art eines Marktes verboten.
    * @key 10007517/p286/abs1/satz2
    * @key 10007517/p286/abs2/satz2
    * @key 10007517/p287/abs1 -/
def untersagt (tag : Datum) (e : Einordnung) (verordnung bewilligung : Bool) : Option Wertung :=
  seit fassungAlt tag (match e with
    | .markt => .ofBool (!verordnung)
    | .gelegenheitsmarkt => .ofBool (!bewilligung)
    | .veranstaltungNachAbs3 => .nein
    | .keinMarkt => .nein
    | .messe => .offen)

/-- **§ 286 Abs 1 Satz 3 und § 287 Abs 2:** Auf Märkten aufgrund einer Verordnung dürfen die Waren feilgeboten werden, die die Marktordnung zulässt, außer sie sind aus Sicherheitsgründen verboten.
    * @key 10007517/p286/abs1/satz3
    * @key 10007517/p287/abs2 -/
def wareZulaessig (tag : Datum) (markt inMarktordnungZugelassen verbotenAusSicherheit : Bool) : Option (Option Bool) :=
  seit fassungAlt tag (if markt then some (inMarktordnungZugelassen && !verbotenAusSicherheit) else none)

/-- **§ 288 Abs 2:** Wer im Ausland befugt erwerbstätig ist, darf auf Märkten Waren feilhalten und verkaufen, soweit Gegenseitigkeit gewährleistet ist; sonst regelt der Absatz nichts.
    * @key 10007517/p288/abs2 -/
def auslaenderDuerfen (tag : Datum) (befugtImAusland : Bool) (gegenseitigkeit : Wertung) : Option (Option Wertung) :=
  seit fassung288 tag (if befugtImAusland then some gegenseitigkeit else none)

/-- **§ 288 Abs 3:** Wer eine Gewerbeberechtigung hat, muss die Verständigung aus dem GISA mitführen.
    * @key 10007517/p288/abs3 -/
def nachweisMitgefuehrt (tag : Datum) (hatGewerbeberechtigung gisaVerstaendigungMit : Bool) : Option (Option Bool) :=
  seit fassung288 tag (if hatGewerbeberechtigung then some gisaVerstaendigungMit else none)

/-! ## § 289: Verordnung der Gemeinde -/

/-- **§ 289 Abs 1 Satz 1:** Die Verordnung ist zu erlassen, wenn ein Bedarf angenommen werden kann und weder die öffentlichen Interessen beeinträchtigt noch die ansässigen Gewerbetreibenden wesentlich
    ungünstig beeinflusst werden. Bei Nein folgt aus dem Satz keine Pflicht.
    * @key 10007517/p289/abs1/satz1 -/
def verordnungZuErlassen (tag : Datum) (bedarf keineBeeintraechtigung keineUnguenstigeWirkung : Wertung) : Option Wertung :=
  seit fassung289 tag (Wertung.und bedarf (Wertung.und keineBeeintraechtigung keineUnguenstigeWirkung))

/-- **§ 289 Abs 1 Satz 2:** Mit der Durchführung darf ein Dritter nur aufgrund einer Ermächtigung in der Verordnung betraut werden.
    * @key 10007517/p289/abs1/satz2 -/
def drittbetrauungZulaessig (tag : Datum) (verordnungEnthaeltErmaechtigung : Bool) : Option Bool := seit fassung289 tag verordnungEnthaeltErmaechtigung

/-- Der Inhalt, den die Verordnung nach Abs 2 enthalten muss. -/
structure Verordnungsinhalt where
  gebiet : Bool
  markttageUndZeiten : Bool
  hauptwaren : Bool

/-- **§ 289 Abs 2:** Enthält die Verordnung das Verlangte?
    * @key 10007517/p289/abs2/satz1
    * @key 10007517/p289/abs2/z1
    * @key 10007517/p289/abs2/z2
    * @key 10007517/p289/abs2/z3 -/
def verordnungVollstaendig (tag : Datum) (v : Verordnungsinhalt) : Option Bool :=
  seit fassung289 tag (v.gebiet && v.markttageUndZeiten && v.hauptwaren)

/-! ## §§ 290 und 291: Anhörungen und Bewilligung -/

/-- **§ 290 Abs 1:** Im Verfahren zur Erlassung der Verordnung sind Wirtschaftskammer, Arbeiterkammer und Landwirtschaftskammer zu hören.
    * @key 10007517/p290/abs1 -/
def anhoerungVerordnung (tag : Datum) (wirtschaftskammer arbeiterkammer landwirtschaftskammer : Bool) : Option Bool :=
  seit fassungAlt tag (wirtschaftskammer && arbeiterkammer && landwirtschaftskammer)

/-- **§ 290 Abs 2:** Wird ein vorgesehener Markt nicht abgehalten, sind die drei Kammern zu verständigen.
    * @key 10007517/p290/abs2 -/
def verstaendigungBeiAusfall (tag : Datum) (vorgesehenerMarktEntfaellt verstaendigt : Bool) : Option (Option Bool) :=
  seit fassungAlt tag (if vorgesehenerMarktEntfaellt then some verstaendigt else none)

/-- **§ 291 Abs 1 und 3:** Vor der Bewilligung eines Gelegenheitsmarktes sind die drei Kammern zu hören; von der Erteilung sind sie zu verständigen.
    * @key 10007517/p291/abs1
    * @key 10007517/p291/abs3 -/
def verfahrenBewilligung (tag : Datum) (dreiKammernGehoert erteilt verstaendigt : Bool) : Option Bool :=
  seit fassungAlt tag (dreiKammernGehoert && (!erteilt || verstaendigt))

/-- Inhalt des Bescheids: die Angaben des § 289 Abs 2 und der Anlass. -/
structure Bewilligungsinhalt where
  verordnungsangaben : Verordnungsinhalt
  anlass : Bool

/-- **§ 291 Abs 2:** Der Bescheid muss die Angaben nach § 289 Abs 2 und die Gelegenheit enthalten, die den Anlass bildet.
    * @key 10007517/p291/abs2 -/
def bewilligungVollstaendig (tag : Datum) (b : Bewilligungsinhalt) : Option Bool :=
  seit fassungAlt tag (b.verordnungsangaben.gebiet && b.verordnungsangaben.markttageUndZeiten && b.verordnungsangaben.hauptwaren && b.anlass)

/-! ## § 292: Standplätze und Entgelte -/

/-- **§ 292 Abs 1:** Bei der Vergabe durch die Gemeinde ist auf den Raum Bedacht zu nehmen und darauf zu achten, dass jede Hauptwarengruppe in entsprechender Qualität durch genügend Marktbesucher
    feilgehalten wird.
    * @key 10007517/p292/abs1 -/
def vergabeAngemessen (tag : Datum) (raumBeruecksichtigt jedeHauptwarengruppeVertreten : Wertung) : Option Wertung :=
  seit fassungAlt tag (Wertung.und raumBeruecksichtigt jedeHauptwarengruppeVertreten)

/-- **§ 292 Abs 2:** Privatrechtliche Entgelte für die Benützung der Markteinrichtungen darf die Gemeinde nur verlangen, wenn sie dafür keine Abgaben einhebt (Satz 1), nur als Vergütung für Raum,
    Stände, Geräte und Auslagen und nicht höher, als zur Verzinsung und Tilgung der Aufwendungen für Errichtung, Erhaltung und Betrieb erforderlich (Satz 2).
    * @key 10007517/p292/abs2/satz1
    * @key 10007517/p292/abs2/satz2 -/
def entgeltZulaessig (tag : Datum) (gemeindeHebtAbgaben nurVerguetung : Bool) (entgeltCent erforderlichCent : Nat) : Option Bool :=
  seit fassungAlt tag (!gemeindeHebtAbgaben && nurVerguetung && decide (entgeltCent ≤ erforderlichCent))

/-! ## § 293: Marktordnung -/

/-- Was die Marktordnung nach Abs 1 regeln muss. -/
structure Marktordnung where
  abgrenzung : Bool
  marktzeitenUndTage : Bool
  bezeichnungUndGegenstaende : Bool
  vormerkungUndVergabe : Bool
  ausweisleistungUndUeberwachung : Bool
  verlustUndUntersagung : Bool

/-- **§ 293 Abs 1:** Enthält die Marktordnung die sechs Punkte?
    * @key 10007517/p293/abs1/satz1
    * @key 10007517/p293/abs1/z1
    * @key 10007517/p293/abs1/z2
    * @key 10007517/p293/abs1/z3
    * @key 10007517/p293/abs1/z4
    * @key 10007517/p293/abs1/z5
    * @key 10007517/p293/abs1/z6 -/
def marktordnungVollstaendig (tag : Datum) (m : Marktordnung) : Option Bool :=
  seit fassungAlt tag (m.abgrenzung && m.marktzeitenUndTage && m.bezeichnungUndGegenstaende && m.vormerkungUndVergabe && m.ausweisleistungUndUeberwachung && m.verlustUndUntersagung)

/-- Die in Abs 2 genannten zusätzlichen Inhalte; ‚insbesondere‘ lässt weitere offen. -/
inductive Zusatzinhalt where
  | standfesteBauten | reinhaltung | markthelfer | ausschankUndSpeisen | anderes
  deriving DecidableEq, Repr

/-- **§ 293 Abs 2:** Darüber hinaus kann die Marktordnung insbesondere diese Regeln enthalten.
    * @key 10007517/p293/abs2/satz1
    * @key 10007517/p293/abs2/z1
    * @key 10007517/p293/abs2/z2
    * @key 10007517/p293/abs2/z3
    * @key 10007517/p293/abs2/z4 -/
def darfEnthalten (tag : Datum) (i : Zusatzinhalt) : Option Wertung :=
  seit fassungAlt tag (match i with | .standfesteBauten | .reinhaltung | .markthelfer | .ausschankUndSpeisen => .ja | .anderes => .offen)

/-- **§ 293 Abs 1 und 3:** Für Märkte hat die Gemeinde eine Marktordnung zu erlassen; für einen Gelegenheitsmarkt, wenn Eigenart, Dauer und Bedeutung oder das Interesse der Besucher und Käufer es
    erfordern, und dann gelten die Abs 1 und 2 sinngemäß. Für andere Einordnungen sagen die Absätze nichts, für Messen offen.
    * @key 10007517/p293/abs3/satz1
    * @key 10007517/p293/abs3/satz2 -/
def marktordnungNoetig (tag : Datum) (e : Einordnung) (wegenEigenartDauerBedeutung imInteresseDerBesucher : Wertung) : Option Wertung :=
  seit fassungAlt tag (match e with
    | .markt => .ja
    | .gelegenheitsmarkt => Wertung.oder wegenEigenartDauerBedeutung imInteresseDerBesucher
    | .veranstaltungNachAbs3 => .nein
    | .keinMarkt => .nein
    | .messe => .offen)

/-! ## Sätze -/

/-- Ein wöchentlicher Verkauf mehrerer Personen auf einer Wiese. -/
def wiese : Veranstaltung := ⟨true, true, true, false, false, false, true⟩

/-- Regelmäßiger Markt ohne Verordnung: verboten, auch mit Bewilligung. Gelegenheitsmarkt ohne Bewilligung: verboten, auch mit Verordnung. -/
theorem ohne_grundlage_verboten :
    (einordnung ⟨2026, 12, 25⟩ wiese) = some .markt ∧ untersagt ⟨2026, 12, 25⟩ .markt false true = some .ja ∧
    untersagt ⟨2026, 12, 25⟩ .markt true false = some .nein ∧ untersagt ⟨2026, 12, 25⟩ .gelegenheitsmarkt true false = some .ja ∧
    untersagt ⟨2026, 12, 25⟩ .gelegenheitsmarkt false true = some .nein := by
  decide

/-- Der Name ändert nichts. -/
theorem name_flohmarkt_zaehlt_nicht (v : Veranstaltung) (tag : Datum) :
    einordnung tag { v with bezeichnungFlohmarkt := true } = einordnung tag { v with bezeichnungFlohmarkt := false } := by
  rfl

/-- Entgelt nur ohne Abgaben, nur als Vergütung und höchstens in der erforderlichen Höhe. -/
theorem entgelt_nur_ohne_abgabe :
    entgeltZulaessig ⟨2026, 12, 25⟩ false true 1000 1000 = some true ∧ entgeltZulaessig ⟨2026, 12, 25⟩ false true 1001 1000 = some false ∧
    entgeltZulaessig ⟨2026, 12, 25⟩ true true 1 1000 = some false ∧ entgeltZulaessig ⟨2026, 12, 25⟩ false false 1 1000 = some false := by
  decide

/-! ## Grenzfälle -/

theorem grenze_markt_einordnung :
    let t : Datum := ⟨2008, 2, 27⟩
    einordnung t wiese = some .markt ∧ einordnung t { wiese with regelmaessig := false, ausBesonderemAnlass := true } = some .gelegenheitsmarkt ∧
    einordnung t { wiese with regelmaessig := false } = some .keinMarkt ∧ einordnung t { wiese with oertlichBegrenzt := false } = some .keinMarkt ∧
    einordnung t { wiese with mehrereVerkaeufer := false } = some .keinMarkt ∧ einordnung t { wiese with messe := true } = some .messe ∧
    einordnung t { wiese with nachAbs3 := true } = some .veranstaltungNachAbs3 ∧ einordnung ⟨2008, 2, 26⟩ wiese = none ∧
    marktordnungNoetig t .markt .nein .nein = some .ja ∧ marktordnungNoetig t .gelegenheitsmarkt .ja .nein = some .ja ∧
    marktordnungNoetig t .gelegenheitsmarkt .nein .ja = some .ja ∧
    marktordnungNoetig t .gelegenheitsmarkt .nein .nein = some .nein ∧ marktordnungNoetig t .veranstaltungNachAbs3 .ja .ja = some .nein ∧
    marktordnungNoetig t .keinMarkt .ja .ja = some .nein ∧ marktordnungNoetig t .messe .ja .ja = some .offen ∧ marktordnungNoetig ⟨1994, 3, 18⟩ .markt .ja .ja = none ∧
    untersagt t .veranstaltungNachAbs3 false false = some .nein ∧ untersagt t .keinMarkt false false = some .nein ∧
    untersagt t .messe false false = some .offen ∧ untersagt ⟨1994, 3, 18⟩ .markt false false = none := by decide

theorem grenze_markt_teilnahme :
    let t : Datum := ⟨2015, 3, 27⟩
    let v : Datum := ⟨2015, 3, 26⟩
    wareZulaessig t true true false = some (some true) ∧ wareZulaessig t true true true = some (some false) ∧
    wareZulaessig t true false false = some (some false) ∧ wareZulaessig t false true false = some none ∧ wareZulaessig ⟨1994, 3, 18⟩ true true false = none ∧
    auslaenderDuerfen t true .ja = some (some .ja) ∧ auslaenderDuerfen t true .nein = some (some .nein) ∧ auslaenderDuerfen t false .ja = some none ∧
    auslaenderDuerfen v true .ja = none ∧
    nachweisMitgefuehrt t true true = some (some true) ∧ nachweisMitgefuehrt t true false = some (some false) ∧ nachweisMitgefuehrt t false false = some none ∧
    nachweisMitgefuehrt v true true = none := by decide

theorem grenze_markt_verfahren :
    let t : Datum := ⟨2008, 2, 27⟩
    let v : Datum := ⟨2008, 2, 26⟩
    let a : Datum := ⟨1994, 3, 18⟩
    verordnungZuErlassen t .ja .ja .ja = some .ja ∧ verordnungZuErlassen t .nein .ja .ja = some .nein ∧ verordnungZuErlassen t .ja .nein .ja = some .nein ∧
    verordnungZuErlassen t .ja .ja .nein = some .nein ∧ verordnungZuErlassen t .offen .ja .ja = some .offen ∧ verordnungZuErlassen v .ja .ja .ja = none ∧
    drittbetrauungZulaessig t true = some true ∧ drittbetrauungZulaessig t false = some false ∧ drittbetrauungZulaessig v true = none ∧
    verordnungVollstaendig t ⟨true, true, true⟩ = some true ∧ verordnungVollstaendig t ⟨false, true, true⟩ = some false ∧
    verordnungVollstaendig t ⟨true, false, true⟩ = some false ∧ verordnungVollstaendig t ⟨true, true, false⟩ = some false ∧ verordnungVollstaendig v ⟨true, true, true⟩ = none ∧
    anhoerungVerordnung t true true true = some true ∧ anhoerungVerordnung t false true true = some false ∧ anhoerungVerordnung t true false true = some false ∧
    anhoerungVerordnung t true true false = some false ∧ anhoerungVerordnung a true true true = none ∧
    verstaendigungBeiAusfall t true true = some (some true) ∧ verstaendigungBeiAusfall t true false = some (some false) ∧
    verstaendigungBeiAusfall t false false = some none ∧ verstaendigungBeiAusfall a true true = none ∧
    verfahrenBewilligung t true true true = some true ∧ verfahrenBewilligung t false true true = some false ∧ verfahrenBewilligung t true true false = some false ∧
    verfahrenBewilligung t true false false = some true ∧ verfahrenBewilligung a true true true = none ∧
    bewilligungVollstaendig t ⟨⟨true, true, true⟩, true⟩ = some true ∧ bewilligungVollstaendig t ⟨⟨false, true, true⟩, true⟩ = some false ∧
    bewilligungVollstaendig t ⟨⟨true, false, true⟩, true⟩ = some false ∧ bewilligungVollstaendig t ⟨⟨true, true, false⟩, true⟩ = some false ∧
    bewilligungVollstaendig t ⟨⟨true, true, true⟩, false⟩ = some false ∧ bewilligungVollstaendig a ⟨⟨true, true, true⟩, true⟩ = none ∧
    vergabeAngemessen t .ja .ja = some .ja ∧ vergabeAngemessen t .nein .ja = some .nein ∧ vergabeAngemessen t .ja .nein = some .nein ∧ vergabeAngemessen a .ja .ja = none ∧
    entgeltZulaessig a false true 0 0 = none := by decide

theorem grenze_marktordnung :
    let t : Datum := ⟨1994, 3, 19⟩
    let a : Datum := ⟨1994, 3, 18⟩
    let m : Marktordnung := ⟨true, true, true, true, true, true⟩
    marktordnungVollstaendig t m = some true ∧ marktordnungVollstaendig t { m with abgrenzung := false } = some false ∧
    marktordnungVollstaendig t { m with marktzeitenUndTage := false } = some false ∧ marktordnungVollstaendig t { m with bezeichnungUndGegenstaende := false } = some false ∧
    marktordnungVollstaendig t { m with vormerkungUndVergabe := false } = some false ∧
    marktordnungVollstaendig t { m with ausweisleistungUndUeberwachung := false } = some false ∧
    marktordnungVollstaendig t { m with verlustUndUntersagung := false } = some false ∧ marktordnungVollstaendig a m = none ∧
    darfEnthalten t .standfesteBauten = some .ja ∧ darfEnthalten t .reinhaltung = some .ja ∧ darfEnthalten t .markthelfer = some .ja ∧
    darfEnthalten t .ausschankUndSpeisen = some .ja ∧ darfEnthalten t .anderes = some .offen ∧ darfEnthalten a .anderes = none := by decide

/-- Am ersten Tag der Fassung von 1994 wird schon gerechnet. -/
theorem grenze_markt_beginn :
    wareZulaessig ⟨1994, 3, 19⟩ true true false = some (some true) ∧ entgeltZulaessig ⟨1994, 3, 19⟩ false true 0 0 = some true := by decide

end AustrianLawLean.GewO.Markt286
