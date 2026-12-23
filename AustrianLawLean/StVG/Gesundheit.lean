import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.UbG.Voraussetzungen

/-!
# Ärztliche Betreuung, Überstellung, Verständigung und Zahnbehandlung (§§ 66 bis 68, 70 bis 73a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 66 (`NOR12028225`), § 67 (`NOR12028226`), § 68 (`NOR12028227`), § 70 (`NOR12028230`), § 71 (`NOR40033872`), § 71a (`NOR40281251`), § 72 (`NOR12028232`), § 73 (`NOR12028233`), § 73a (`NOR12028234`).
§ 71a gilt ab 1. November 2026 (§ 181 Abs 34); davor gab es ihn nicht.

Zitate:
* **§ 66 StVG:**
  * § 66 Abs 1 Satz 1: „Für die Erhaltung der körperlichen und geistigen Gesundheit der Strafgefangenen ist Sorge zu tragen.“
  * § 66 Abs 1 Satz 2: „Der Gesundheitszustand der Strafgefangenen und ihr Körpergewicht sind zu überwachen.“
  * § 66 Abs 2 Satz 1: „Die von ansteckenden Krankheiten betroffenen und von Ungeziefer befallenen Strafgefangenen sind abzusondern.“
  * § 66 Abs 2 Satz 2: „Gegenstände, die von ihnen benützt worden sind, sind zu entseuchen oder zu entwesen; ist das nicht möglich oder nicht tunlich, so sind diese Gegenstände ohne Rücksicht darauf, wem sie gehören, zu vernichten.“
  * § 66 Abs 2 Satz 3: „Räume, in denen sich solche Strafgefangene aufgehalten haben oder die von Ungeziefer befallen sind, sind zu entseuchen oder zu entwesen.“
* **§ 67 StVG:**
  * § 67: „Die Vornahme eines ärztlichen Experimentes an einem Strafgefangenen ist auch dann unzulässig, wenn der Strafgefangene dazu seine Einwilligung erteilt.“
* **§ 68 StVG:**
  * § 68 Abs 1: „Wenn ein Strafgefangener sich krank meldet, wenn er einen Unfall erlitten hat oder auf andere Weise verletzt worden ist, wenn er einen Selbstmordversuch unternommen oder sich selbst beschädigt hat oder wenn sein Aussehen oder Verhalten sonst die Annahme nahelegt, daß er körperlich oder geistig krank sei, so ist davon dem Anstaltsarzt Mitteilung zu machen.“
  * § 68 Abs 2 Satz 1: „Der Anstaltsarzt hat in diesen Fällen den Strafgefangenen zu untersuchen und dafür Sorge zu tragen, daß ihm die nötige ärztliche, gegebenenfalls fachärztliche Behandlung und Pflege zuteil wird.“
  * § 68 Abs 2 Satz 2: „Er hat ferner festzustellen, ob der Strafgefangene krank, ob er bettlägerig krank und wo er unterzubringen ist und ob und in welchem Umfang er arbeiten kann.“
* **§ 70 StVG:**
  * § 70 Satz 1: „Kann der Anstaltsarzt nicht erreicht werden, so ist in dringenden Fällen ein anderer Arzt herbeizurufen.“
  * § 70 Satz 2: „Ein anderer Arzt ist ferner zuzuziehen, wenn der Anstaltsarzt dies nach Art und Schwere des Falles für zweckmäßig hält oder wenn der Strafgefangene bei Verdacht einer ernsten Erkrankung darum ansucht und die Kosten dafür übernimmt; zur Bestreitung dieser Kosten darf der Strafgefangene auch Gelder verwenden, die ihm sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen.“
* **§ 71 StVG:**
  * § 71 Abs 1: „Kann ein kranker oder verletzter Strafgefangener in der Anstalt nicht sachgemäß behandelt werden oder geht von ihm eine anders nicht abwendbare Gefährdung für die Gesundheit anderer aus, so ist er in die nächste Anstalt zu überstellen, die über Einrichtungen verfügt, die die erforderliche Behandlung oder Absonderung gewährleisten.“
  * § 71 Abs 2 Satz 1: „Kann der Strafgefangene auch in einer anderen Anstalt nicht sachgemäß behandelt werden oder wäre sein Leben durch die Überstellung dorthin gefährdet, so ist er in eine geeignete öffentliche Krankenanstalt zu bringen und dort erforderlichenfalls auch bewachen zu lassen.“
  * § 71 Abs 2 Satz 2: „Die öffentlichen Krankenanstalten sind verpflichtet, den Strafgefangenen aufzunehmen und seine Bewachung zuzulassen.“
  * § 71 Abs 2 Satz 3: „Die für die Unterbringung in öffentlichen Krankenanstalten anfallenden Kosten trägt der Bund, gegebenenfalls nach Maßgabe einer zwischen dem Bund und den Ländern diesbezüglich abgeschlossenen Vereinbarung gemäß Artikel 15a des Bundes-Verfassungsgesetzes (B-VG) oder einer diesbezüglich mit dem jeweiligen privaten Krankenanstaltenträger abgeschlossenen Vereinbarung, bis zu dem Zeitpunkt, in dem der Strafvollzug nachträglich aufgeschoben oder beendet wird.“
  * § 71 Abs 3 Satz 1: „Im Falle der Überstellung in eine öffentliche Krankenanstalt für Psychiatrie oder eine psychiatrische Abteilung eines öffentlichen allgemeinen Krankenhauses gelten im übrigen die Bestimmungen des Unterbringungsgesetzes, BGBl. Nr. 155/1990, in der jeweils geltenden Fassung mit folgenden Maßgaben:“
  * § 71 Abs 3 Z 1: „Die Überstellung ist ohne das in den §§ 8 und 9 des Unterbringungsgesetzes vorgesehene Verfahren unmittelbar vorzunehmen.“
  * § 71 Abs 3 Z 2 Satz 1: „Die Aufnahme- und Anhaltepflicht der Krankenanstalten richtet sich nach Abs. 2 erster und zweiter Satz.“
  * § 71 Abs 3 Z 2 Satz 2: „Untergebracht werden im Sinne des Unterbringungsgesetzes darf der Strafgefangene nur bei Vorliegen der Voraussetzungen des § 3 des Unterbringungsgesetzes.“
  * § 71 Abs 3 Z 3: „Bei Prüfung der Voraussetzungen des § 3 Z 2 des Unterbringungsgesetzes ist darauf Bedacht zu nehmen, daß die ausreichende ärztliche Behandlung oder Betreuung im Sinne dieser Bestimmung im Rahmen und mit den Mitteln des allgemeinen Strafvollzuges gewährleistet sein muß.“
  * § 71 Abs 3 Z 4: „Der Wirkungskreis des Patientenanwalts umfaßt ausschließlich die sich aus der Unterbringung ergebenden Beziehungen des Strafgefangenen zur Krankenanstalt.“
* **§ 71a StVG:**
  * § 71a Satz 1: „Medizinische Maßnahmen der Rehabilitation sind in den Justizanstalten durchzuführen.“
  * § 71a Satz 2: „§ 71 Abs. 1 ist anzuwenden.“
* **§ 72 StVG:**
  * § 72 Abs 1: „Jede mit Lebensgefahr verbundene oder auch nur beschränkt anzeige- oder meldepflichtige Erkrankung oder Verletzung eines Strafgefangenen und jeder Verdacht einer solchen Erkrankung oder Verletzung sind dem Anstaltsleiter zu melden.“
  * § 72 Abs 2 Satz 1: „Ist ein Strafgefangener nicht imstande, seine Angehörigen davon zu verständigen, daß er lebensgefährlich krank oder verletzt ist, so hat diese Verständigung der Anstaltsleiter zu übernehmen.“
  * § 72 Abs 2 Satz 2: „Zu verständigen ist die Person, die der Strafgefangene bezeichnet; hat der Strafgefangene aber keine bestimmte Person bezeichnet, so ist die jeweils nächste der im folgenden genannten Personen zu verständigen, deren Aufenthalt bekannt ist: der Ehegatte des Strafgefangenen, sein ältestes volljähriges Kind, sein Vater, seine Mutter oder der nächste seiner übrigen volljährigen Angehörigen (§ 72 des Strafgesetzbuches), von gleich nahen aber der älteste.“
  * § 72 Abs 2 Satz 3: „Eine Person, die sich nicht im Inland aufhält, ist nur zu verständigen, wenn sich keine der überhaupt in Betracht kommenden Personen im Inland aufhält.“
  * § 72 Abs 2 Satz 4: „Auf verständigen Wunsch des Strafgefangenen hat der Anstaltsleiter auch andere Personen zu benachrichtigen.“
  * § 72 Abs 3: „Die Bestimmung des Abs. 2 gilt dem Sinne nach für den Fall des Ablebens eines Strafgefangenen.“
* **§ 73 StVG:**
  * § 73 Abs 1 Satz 1: „Dem Strafgefangenen ist die notwendige Zahnbehandlung zu gewähren.“
  * § 73 Abs 1 Satz 2: „Die konservierende Zahnbehandlung erfolgt in einfacher Form, soweit der Strafgefangene nicht eine besondere Ausführung auf seine Kosten begehrt.“
  * § 73 Abs 2 Satz 1: „Zahnersatz ist grundsätzlich nur auf Kosten des Strafgefangenen zu gewähren.“
  * § 73 Abs 2 Satz 2: „Soweit der Strafgefangene nicht über die entsprechenden Mittel (Abs. 3) verfügt, sind aber die Kosten des Zahnersatzes, wenn seine Herstellung oder Umarbeitung nicht ohne Gefährdung der Gesundheit des Strafgefangenen bis zur Entlassung aufgeschoben werden kann, vom Bunde zu tragen.“
  * § 73 Abs 3: „Zur Bestreitung der Kosten, die dem Strafgefangenen nach den vorstehenden Absätzen erwachsen können, darf er auch Gelder verwenden, die ihm sonst für die Verschaffung von Leistungen im Strafvollzuge nicht zur Verfügung stehen.“
* **§ 73a StVG:**
  * § 73a: „Hat der Bund infolge eines Ereignisses, das die Erkrankung oder Verletzung eines Strafgefangenen bewirkt hat, nach den Bestimmungen dieses Unterabschnitts Leistungen erbracht oder Kosten getragen und stehen dem Strafgefangenen auf Grund des Ereignisses Schadenersatzansprüche gegen einen Dritten zu, so gehen diese Ansprüche bis zur Höhe des dem Bund erwachsenden Aufwandes auf den Bund über.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (höchstens 30 je Bestimmung), VwGH (nur Rechtssätze: § 66 5, § 68 1, § 70 3, § 71 11, § 73 3, § 72 0; § 67 nicht abgefragt) und VfGH (§ 68 2; § 71 und § 72 null).
* **§§ 66 ff, OGH RS0061040:** Die ärztliche Betreuung von Untersuchungshäftlingen ist im Grundrechtsbeschwerdeverfahren nicht überprüfbar.
* **§ 66 Abs 1, VwGH 2005/06/0044:** kein subjektives Recht auf eine Vorsorgeuntersuchung nach § 132b ASVG.
* **§§ 68 und 71, OGH RS0135213:** Die Bestimmungen schützen die Strafvollzugsbediensteten nicht (Schutzzweck).
* **§ 68, VwGH 83/01/0058:** Für die ärztliche Betreuung gelten ausschließlich die Normen des StVG; auf ASVG-Bestimmungen kann man sich nicht berufen.
* **§ 71, VwGH 2010/06/0128:** Abs 1 und 2 gelten auch im Vollzug nach § 21 Abs 2 StGB; die sachgemäße Behandlung braucht eine ärztliche Beurteilung.
* **§ 71, VwGH 2009/06/0256:** Der Gefangene ist auch in der externen Krankenanstalt noch im Vollzug.
* **§ 71, OGH RS0110008:** zur Zuständigkeit des Unterbringungsgerichts bei Beschränkungen nach § 71.
* **§ 73 Abs 2, VwGH 97/20/0173:** Die nach Satz 2 getragenen Kosten sind nicht zurückzuzahlen; künftiger Verdienst zählt nicht zu den Mitteln.
* **§ 73 Abs 1, VwGH 2005/06/0042:** Eine Mundhygienebehandlung war bei durchsaniertem Gebiss nicht notwendig.

## Spannungen

**Wortlautfragen:**
* § 72 Abs 2 Satz 3: ‚Eine Person, die sich nicht im Inland aufhält‘ kann auch die bezeichnete Person sein; ob Satz 3 auch für sie gilt, sagt der Wortlaut nicht (`zuVerstaendigen` antwortet dann ‚offen‘).
* § 72 Abs 2 Satz 2: Der Wortlaut nennt den Ehegatten; nach § 43 Abs 1 Z 17 EPG gilt § 72 StVG auch für eingetragene Partner sinngemäß.
* § 71 Abs 2 Satz 3: ‚bis zu dem Zeitpunkt, in dem der Strafvollzug nachträglich aufgeschoben oder beendet wird‘: ob der Tag selbst noch mitzählt, ist offen (`kostenTraegtBund`).

## Befunde

* **Einwilligung hilft nicht (§ 67):** Ein ärztliches Experiment ist auch mit Einwilligung unzulässig; das steht so im Gesetz, eine Rechnung gibt es dafür nicht.
* **Rangfolge der Verständigung (`stvgVerstaendigungGrenzen`):** Die bezeichnete Person geht vor; sonst Ehegatte, ältestes volljähriges Kind, Vater, Mutter, dann der nächste übrige Angehörige, von gleich nahen der älteste.

**Annahmen:** ‚Nicht sachgemäß behandelt‘, ‚nicht abwendbare Gefährdung‘, ‚notwendig‘ und die ärztlichen Einschätzungen sind Wertungen oder Tatsachen. Die Nähe der übrigen Angehörigen ist als Zahl vorgegeben (kleiner heißt näher).

## Nicht modelliert

* @nicht-modelliert p67/t1: Verbot jedes ärztlichen Experiments, auch mit Einwilligung; keine weitere Voraussetzung, nichts zu berechnen
* @nicht-modelliert p66/abs1/satz1: allgemeine Sorge für die Gesundheit, Auftrag ohne Voraussetzung
* @nicht-modelliert p66/abs1/satz2: Überwachung von Gesundheitszustand und Gewicht, Auftrag ohne Voraussetzung
* @nicht-modelliert p73/abs1/satz1: notwendige Zahnbehandlung; einzige Voraussetzung ist die Notwendigkeit, nichts zu berechnen
* § 72 Abs 2: Wer Angehöriger im Sinn des § 72 StGB ist, wird hier nicht geprüft; die Liste der Personen ist Eingabe.
* § 71 Abs 3: Von den Regeln des Unterbringungsgesetzes rechnet das Modell nur die Maßgaben; für die Voraussetzungen ruft es `UbG.Voraussetzungen.pruefe`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66 bis 68, 70 bis 73a StVG (ärztliche Betreuung, Überstellung in Anstalten, Verständigung, Zahnbehandlung, Ersatzansprüche), OGH RS0061040, RS0135213 | `stvgUeberstellungGrenzen`, `stvgVerstaendigungGrenzen`, `stvgZahnersatzGrenzen`

namespace AustrianLawLean.StVG.Gesundheit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)

/-! ## §§ 66 und 67 -/

/-- § 66 Abs 2 Satz 1: Absonderung bei ansteckender Krankheit oder Ungezieferbefall.
@key p66/abs2/satz1 -/
def absonderungPflicht (ansteckendKrank vonUngezieferBefallen : Wertung) : Folge :=
  Folge.wenn (Wertung.oder ansteckendKrank vonUngezieferBefallen)

/-- Was mit benützten Gegenständen geschieht. -/
inductive Gegenstandsbehandlung where
  | entseuchenOderEntwesen
  /-- Ohne Rücksicht darauf, wem sie gehören. -/
  | vernichten
  | offen
  deriving DecidableEq, Repr

/-- § 66 Abs 2 Satz 2: Benützte Gegenstände sind zu entseuchen oder zu entwesen; ist das nicht möglich oder nicht tunlich, zu vernichten.
@key p66/abs2/satz2 -/
def benuetzteGegenstaende (entseuchungMoeglich entseuchungTunlich : Wertung) : Gegenstandsbehandlung :=
  match Wertung.und entseuchungMoeglich entseuchungTunlich with
  | .ja => .entseuchenOderEntwesen
  | .nein => .vernichten
  | .offen => .offen

/-- § 66 Abs 2 Satz 3: Räume sind zu entseuchen oder zu entwesen, wenn sich solche Gefangene darin aufgehalten haben oder sie von Ungeziefer befallen sind.
@key p66/abs2/satz3 -/
def raeumeEntseuchen (solcheGefangeneAufgehalten vonUngezieferBefallen : Wertung) : Folge :=
  Folge.wenn (Wertung.oder solcheGefangeneAufgehalten vonUngezieferBefallen)

/-! ## §§ 68 und 70: Arzt -/

/-- § 68 Abs 1 und 2: Die Fälle, in denen dem Anstaltsarzt Mitteilung zu machen ist und er untersuchen, für die nötige Behandlung sorgen und Krankheit, Unterbringung und Arbeitsfähigkeit feststellen muss.
@key p68/abs1
@key p68/abs2/satz1
@key p68/abs2/satz2 -/
def meldungUndUntersuchung (meldetSichKrank unfallOderVerletzung selbstmordversuchOderSelbstbeschaedigung : Bool)
    (aussehenOderVerhaltenLegtKrankheitNahe : Wertung) : Folge :=
  Folge.wenn (Wertung.oder (Wertung.ofBool (meldetSichKrank || unfallOderVerletzung || selbstmordversuchOderSelbstbeschaedigung))
    aussehenOderVerhaltenLegtKrankheitNahe)

/-- § 70 Satz 1: Ist der Anstaltsarzt nicht erreichbar, ist in dringenden Fällen ein anderer Arzt zu rufen.
@key p70/t1/satz1 -/
def vertretungsarztRufen (anstaltsarztErreichbar : Bool) (dringend : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool (!anstaltsarztErreichbar)) dringend)

/-- § 70 Satz 2 erster Halbsatz: Ein anderer Arzt ist zuzuziehen, wenn der Anstaltsarzt es für zweckmäßig hält oder der Gefangene bei Verdacht einer ernsten Erkrankung darum ansucht und die Kosten übernimmt. Die erlaubten Gelder regelt `StVG.FreizeitGegenstaende.darfGelderVerwenden`.
@key p70/t1/satz2 -/
def anderenArztZuziehen (anstaltsarztHaeltFuerZweckmaessig verdachtErnsteErkrankung : Wertung) (ansucht kostenUebernommen : Bool) : Folge :=
  Folge.wenn (Wertung.oder anstaltsarztHaeltFuerZweckmaessig
    (Wertung.und verdachtErnsteErkrankung (Wertung.ofBool (ansucht && kostenUebernommen))))

/-! ## § 71: Überstellung -/

/-- Wohin ein kranker oder verletzter Gefangener kommt. -/
inductive Ueberstellung where
  /-- Die Voraussetzungen des § 71 liegen nicht vor. -/
  | keine
  /-- § 71 Abs 1: die nächste Anstalt mit den nötigen Einrichtungen. -/
  | andereAnstalt
  /-- § 71 Abs 2: eine geeignete öffentliche Krankenanstalt. -/
  | oeffentlicheKrankenanstalt
  | offen
  deriving DecidableEq, Repr

/-- § 71 Abs 1 und Abs 2 Satz 1: Zuerst die Anstalt, dann die nächste geeignete Anstalt, nur wenn auch dort nicht sachgemäß behandelt werden kann oder die Überstellung das Leben gefährdet, die öffentliche Krankenanstalt.
Die Bewachung erfolgt, soweit erforderlich; die Aufnahmepflicht rechnet `krankenanstaltMussAufnehmen`.
@key p71/abs1
@key p71/abs2/satz1 -/
def ueberstellung (hierNichtSachgemaessBehandelbar nichtAbwendbareGefahrFuerAndere dortNichtSachgemaessBehandelbar ueberstellungDorthinLebensgefaehrlich : Wertung) : Ueberstellung :=
  match Wertung.oder hierNichtSachgemaessBehandelbar nichtAbwendbareGefahrFuerAndere with
  | .nein => .keine
  | .offen => .offen
  | .ja =>
    match Wertung.oder dortNichtSachgemaessBehandelbar ueberstellungDorthinLebensgefaehrlich with
    | .ja => .oeffentlicheKrankenanstalt
    | .nein => .andereAnstalt
    | .offen => .offen

/-- § 71 Abs 2 Satz 1: In der öffentlichen Krankenanstalt ist erforderlichenfalls auch zu bewachen. -/
def bewachung (inOeffentlicherKrankenanstalt : Bool) (erforderlich : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool inOeffentlicherKrankenanstalt) erforderlich)

/-- § 71 Abs 2 Satz 2, auch im Fall des Abs 3 Z 2 Satz 1: Die öffentliche Krankenanstalt muss den Gefangenen aufnehmen und die Bewachung zulassen.
@key p71/abs2/satz2
@key p71/abs3/z2/satz1 -/
def krankenanstaltMussAufnehmen (inOeffentlicheKrankenanstaltZuBringen : Bool) : Folge :=
  Folge.wenn (Wertung.ofBool inOeffentlicheKrankenanstaltZuBringen)

/-- § 71 Abs 3 Satz 1: Bei Überstellung in eine öffentliche Krankenanstalt für Psychiatrie oder eine psychiatrische Abteilung gilt im übrigen das Unterbringungsgesetz mit den Maßgaben der Z 1 bis 4.
@key p71/abs3/satz1 -/
def unterbringungsgesetzGilt (inPsychiatrie : Bool) : Folge := if inPsychiatrie then .besteht else .nichtGeregelt

/-- § 71 Abs 2 Satz 3: Der Bund trägt die Kosten der Unterbringung bis zu dem Zeitpunkt, in dem der Vollzug nachträglich aufgeschoben oder beendet wird (`none`: noch keines von beidem).
An dem Tag selbst offen. Vereinbarungen mit Ländern oder privaten Trägern sind nicht gerechnet.
@key p71/abs2/satz3 -/
def kostenTraegtBund (tag : Datum) (aufschubOderEnde : Option Datum) : Folge :=
  match aufschubOderEnde with
  | none => .besteht
  | some e => if Datum.lt tag e then .besteht else if Datum.lt e tag then .ausgeschlossen else .offen

/-- § 71 Abs 3 Z 1: Bei Überstellung in eine öffentliche Krankenanstalt für Psychiatrie oder eine psychiatrische Abteilung entfällt das Verfahren nach den §§ 8 und 9 UbG.
@key p71/abs3/z1 -/
def verfahrenNachParagraph8Und9 (inPsychiatrie : Bool) : Folge := if inPsychiatrie then .ausgeschlossen else .nichtGeregelt

/-- § 71 Abs 3 Z 2 und 3: Untergebracht werden darf nur bei den Voraussetzungen des § 3 UbG; bei Z 2 zählt, ob Behandlung oder Betreuung mit den Mitteln des allgemeinen Strafvollzugs ausreichend möglich ist
(Feld `anderweitigAusreichendBehandelbar`).
@key p71/abs3/z2/satz2
@key p71/abs3/z3 -/
def unterbringungZulaessig (s : AustrianLawLean.UbG.Voraussetzungen.Sachverhalt) : Folge :=
  if AustrianLawLean.UbG.Voraussetzungen.pruefe s = .erfuellt then .nichtAusgeschlossen else .ausgeschlossen

/-- § 71 Abs 3 Z 4: Der Wirkungskreis des Patientenanwalts umfaßt ausschließlich die Beziehungen zur Krankenanstalt, die sich aus der Unterbringung ergeben.
@key p71/abs3/z4 -/
def patientenanwaltZustaendig (beziehungZurKrankenanstalt ausDerUnterbringung : Bool) : Folge :=
  Folge.nurWenn (Wertung.ofBool (beziehungZurKrankenanstalt && ausDerUnterbringung))

/-- § 71a Satz 1: Medizinische Maßnahmen der Rehabilitation sind in den Justizanstalten durchzuführen. Gilt ab 1. November 2026; davor gab es § 71a nicht.
@key p71a/t1/satz1 -/
def rehabilitationInJustizanstalt (tag : Datum) (massnahmeDerRehabilitation : Wertung) : Folge :=
  match AustrianLawLean.StVG.Geltung.fassung AustrianLawLean.StVG.Geltung.standP1 tag with
  | some .neu => Folge.wenn massnahmeDerRehabilitation
  | some .alt => .nichtGeregelt
  | none => .offen

/-- § 71a Satz 2: § 71 Abs 1 ist anzuwenden: Kann die Maßnahme in der Anstalt nicht sachgemäß durchgeführt werden oder ginge eine anders nicht abwendbare Gefährdung anderer aus, ist in die nächste geeignete Anstalt zu überstellen. Ab 1. November 2026.
@key p71a/t1/satz2 -/
def rehabilitationUeberstellung (tag : Datum) (massnahmeDerRehabilitation hierNichtSachgemaessBehandelbar nichtAbwendbareGefahrFuerAndere : Wertung) : Folge :=
  match AustrianLawLean.StVG.Geltung.fassung AustrianLawLean.StVG.Geltung.standP1 tag with
  | some .neu => Folge.wenn (Wertung.und massnahmeDerRehabilitation (Wertung.oder hierNichtSachgemaessBehandelbar nichtAbwendbareGefahrFuerAndere))
  | some .alt => .nichtGeregelt
  | none => .offen

/-! ## § 72: Meldung und Verständigung -/

/-- § 72 Abs 1: Meldung an den Anstaltsleiter, auch bei bloßem Verdacht.
@key p72/abs1 -/
def meldungAnAnstaltsleiter (lebensgefaehrlich beschraenktOderVollAnzeigeOderMeldepflichtig verdachtDarauf : Wertung) : Folge :=
  Folge.wenn (Wertung.oder lebensgefaehrlich (Wertung.oder beschraenktOderVollAnzeigeOderMeldepflichtig verdachtDarauf))

/-- § 72 Abs 2 Satz 1 und Abs 3: Kann der Gefangene nicht selbst verständigen (oder ist er verstorben), übernimmt es der Anstaltsleiter.
@key p72/abs2/satz1
@key p72/abs3 -/
def verstaendigungDurchAnstaltsleiter (verstorben : Bool) (selbstImstande lebensgefaehrlichKrankOderVerletzt : Wertung) : Folge :=
  if verstorben then .besteht else Folge.wenn (Wertung.und (Wertung.nicht selbstImstande) lebensgefaehrlichKrankOderVerletzt)

/-- Verwandtschaft in der Reihenfolge des § 72 Abs 2 Satz 2; bei den übrigen volljährigen Angehörigen (§ 72 StGB) zählt die Nähe (kleiner heißt näher). -/
inductive Verhaeltnis where
  /-- Ehegatte; eingetragene Partner sinngemäß (§ 43 Abs 1 Z 17 EPG). -/
  | ehegatte
  | kind
  | vater
  | mutter
  | uebriger (naehe : Nat)
  deriving DecidableEq, Repr

/-- Eine in Betracht kommende Person. -/
structure Person where
  verhaeltnis : Verhaeltnis
  volljaehrig : Bool
  /-- Alter in Tagen; bei Kindern und gleich nahen Angehörigen entscheidet das höhere. -/
  alterTage : Nat
  aufenthaltBekannt : Bool
  imInland : Bool
  deriving DecidableEq, Repr

/-- Rang nach der Reihenfolge des Gesetzes. -/
def Person.rang (p : Person) : Nat :=
  match p.verhaeltnis with
  | .ehegatte => 0
  | .kind => 1
  | .vater => 2
  | .mutter => 3
  | .uebriger n => 4 + n

/-- Kinder und übrige Angehörige nur, wenn volljährig; der Aufenthalt muss bekannt sein. -/
def Person.kommtInBetracht (p : Person) : Bool :=
  p.aufenthaltBekannt && (match p.verhaeltnis with
    | .kind => p.volljaehrig
    | .uebriger _ => p.volljaehrig
    | _ => true)

/-- Ergebnis der Suche nach der zu verständigenden Person. -/
inductive Verstaendigung where
  | person (p : Person)
  /-- Zwei gleich nahe und gleich alte, oder die bezeichnete Person im Ausland, während andere im Inland sind. -/
  | offen
  /-- Niemand bezeichnet und keine der genannten Personen mit bekanntem Aufenthalt. -/
  | niemand
  deriving DecidableEq, Repr

/-- § 72 Abs 2 Satz 2 und 3: Die bezeichnete Person; sonst die nächste in der Reihenfolge, deren Aufenthalt bekannt ist, unter gleich nahen die älteste. Wer nicht im Inland ist, kommt nur in Frage, wenn keine der in Betracht kommenden Personen im Inland ist.
@key p72/abs2/satz2
@key p72/abs2/satz3 -/
def zuVerstaendigen (bezeichnet : Option Person) (andere : List Person) : Verstaendigung :=
  let kandidaten := andere.filter Person.kommtInBetracht
  match bezeichnet with
  | some p => if p.imInland || !(kandidaten.any (·.imInland)) then .person p else .offen
  | none =>
    let inland := kandidaten.filter (·.imInland)
    let pool := if inland.isEmpty then kandidaten else inland
    match pool.foldl (fun (m : Option Person) p =>
        match m with
        | none => some p
        | some q => if p.rang < q.rang || (p.rang == q.rang && q.alterTage < p.alterTage) then some p else some q) none with
    | none => .niemand
    | some b => if (pool.filter (fun p => p.rang == b.rang && p.alterTage == b.alterTage)).length > 1 then .offen else .person b

/-- § 72 Abs 2 Satz 4: Auf verständigen Wunsch des Gefangenen sind auch andere Personen zu benachrichtigen.
@key p72/abs2/satz4 -/
def weitereVerstaendigen (wunsch : Bool) (verstaendig : Wertung) : Folge := Folge.wenn (Wertung.und (Wertung.ofBool wunsch) verstaendig)

/-! ## § 73: Zahnbehandlung -/

/-- § 73 Abs 1 Satz 2: Konservierende Behandlung in einfacher Form, soweit nicht eine besondere Ausführung auf eigene Kosten begehrt wird.
@key p73/abs1/satz2 -/
def einfacheForm (besondereAusfuehrungBegehrt aufEigeneKosten : Bool) : Folge :=
  Folge.wenn (Wertung.ofBool (!(besondereAusfuehrungBegehrt && aufEigeneKosten)))

/-- Wer trägt wie viel des Zahnersatzes (in Cent). -/
inductive Kostentragung where
  /-- Eigenanteil, Anteil des Bundes, ungedeckt (dann keine Herstellung auf Kosten des Bundes). -/
  | verteilt (gefangener bund ungedeckt : Nat)
  /-- Offen, ob der Zahnersatz bis zur Entlassung aufgeschoben werden kann. -/
  | offen
  deriving DecidableEq, Repr

/-- § 73 Abs 2: Zahnersatz grundsätzlich auf eigene Kosten; soweit die Mittel nach Abs 3 nicht reichen, trägt der Bund den Rest nur, wenn die Herstellung nicht ohne Gesundheitsgefährdung bis zur Entlassung aufgeschoben werden kann.
@key p73/abs2/satz1
@key p73/abs2/satz2 -/
def zahnersatzKosten (kosten eigeneMittel : Nat) (nichtOhneGefaehrdungAufschiebbar : Wertung) : Kostentragung :=
  let eigen := min kosten eigeneMittel
  let rest := kosten - eigen
  if rest = 0 then .verteilt eigen 0 0
  else match nichtOhneGefaehrdungAufschiebbar with
    | .ja => .verteilt eigen rest 0
    | .nein => .verteilt eigen 0 rest
    | .offen => .offen

/-! ## § 73a: Ersatzansprüche -/

/-- § 73a: Schadenersatzansprüche des Gefangenen gegen einen Dritten aus dem Ereignis gehen bis zur Höhe des Aufwands auf den Bund über (Beträge in Cent).
@key p73a/t1 -/
def uebergangAufDenBund (leistungNachDiesemUnterabschnitt : Bool) (anspruchGegenDritten aufwandDesBundes : Nat) : Nat :=
  if leistungNachDiesemUnterabschnitt then min anspruchGegenDritten aufwandDesBundes else 0

/-! ## Grenzfälle -/

/-- § 71 und §§ 66, 68, 70: Reihenfolge, Kosten, Arztpflichten. -/
theorem stvgUeberstellungGrenzen :
    ueberstellung .nein .nein .ja .ja = .keine ∧ ueberstellung .ja .nein .nein .nein = .andereAnstalt
      ∧ ueberstellung .nein .ja .nein .nein = .andereAnstalt ∧ ueberstellung .ja .nein .ja .nein = .oeffentlicheKrankenanstalt
      ∧ ueberstellung .ja .nein .nein .ja = .oeffentlicheKrankenanstalt ∧ ueberstellung .offen .nein .nein .nein = .offen
      ∧ ueberstellung .ja .nein .offen .nein = .offen
      ∧ bewachung true .ja = .besteht ∧ bewachung false .ja = .ausgeschlossen ∧ bewachung true .nein = .ausgeschlossen
      ∧ kostenTraegtBund ⟨2027, 1, 1⟩ none = .besteht ∧ kostenTraegtBund ⟨2027, 1, 1⟩ (some ⟨2027, 1, 2⟩) = .besteht
      ∧ kostenTraegtBund ⟨2027, 1, 2⟩ (some ⟨2027, 1, 2⟩) = .offen ∧ kostenTraegtBund ⟨2027, 1, 3⟩ (some ⟨2027, 1, 2⟩) = .ausgeschlossen
      ∧ verfahrenNachParagraph8Und9 true = .ausgeschlossen ∧ verfahrenNachParagraph8Und9 false = .nichtGeregelt
      ∧ unterbringungZulaessig ⟨true, true, false⟩ = .nichtAusgeschlossen ∧ unterbringungZulaessig ⟨true, true, true⟩ = .ausgeschlossen
      ∧ unterbringungZulaessig ⟨false, true, false⟩ = .ausgeschlossen
      ∧ patientenanwaltZustaendig true true = .nichtAusgeschlossen ∧ patientenanwaltZustaendig true false = .ausgeschlossen
      ∧ rehabilitationInJustizanstalt ⟨2026, 10, 31⟩ .ja = .nichtGeregelt ∧ rehabilitationInJustizanstalt ⟨2026, 11, 1⟩ .ja = .besteht
      ∧ rehabilitationUeberstellung ⟨2026, 10, 31⟩ .ja .ja .nein = .nichtGeregelt ∧ rehabilitationUeberstellung ⟨2026, 11, 1⟩ .ja .ja .nein = .besteht
      ∧ rehabilitationUeberstellung ⟨2026, 11, 1⟩ .ja .nein .ja = .besteht ∧ rehabilitationUeberstellung ⟨2026, 11, 1⟩ .ja .nein .nein = .ausgeschlossen
      ∧ rehabilitationUeberstellung ⟨2026, 11, 1⟩ .nein .ja .ja = .ausgeschlossen
      ∧ krankenanstaltMussAufnehmen true = .besteht ∧ krankenanstaltMussAufnehmen false = .ausgeschlossen
      ∧ unterbringungsgesetzGilt true = .besteht ∧ unterbringungsgesetzGilt false = .nichtGeregelt
      ∧ absonderungPflicht .nein .ja = .besteht ∧ absonderungPflicht .ja .nein = .besteht ∧ absonderungPflicht .nein .nein = .ausgeschlossen
      ∧ benuetzteGegenstaende .ja .ja = .entseuchenOderEntwesen ∧ benuetzteGegenstaende .nein .ja = .vernichten
      ∧ benuetzteGegenstaende .ja .nein = .vernichten ∧ raeumeEntseuchen .ja .nein = .besteht ∧ raeumeEntseuchen .nein .ja = .besteht
      ∧ raeumeEntseuchen .nein .nein = .ausgeschlossen
      ∧ meldungUndUntersuchung true false false .nein = .besteht ∧ meldungUndUntersuchung false true false .nein = .besteht
      ∧ meldungUndUntersuchung false false true .nein = .besteht ∧ meldungUndUntersuchung false false false .ja = .besteht
      ∧ meldungUndUntersuchung false false false .nein = .ausgeschlossen
      ∧ vertretungsarztRufen false .ja = .besteht ∧ vertretungsarztRufen true .ja = .ausgeschlossen ∧ vertretungsarztRufen false .nein = .ausgeschlossen
      ∧ anderenArztZuziehen .ja .nein false false = .besteht ∧ anderenArztZuziehen .nein .ja true true = .besteht
      ∧ anderenArztZuziehen .nein .ja true false = .ausgeschlossen ∧ anderenArztZuziehen .nein .ja false true = .ausgeschlossen
      ∧ anderenArztZuziehen .nein .nein true true = .ausgeschlossen := by decide

/-- § 72: Rang, Volljährigkeit, Inland, bezeichnete Person. -/
theorem stvgVerstaendigungGrenzen :
    let ehegatte : Person := ⟨.ehegatte, true, 10000, true, true⟩
    let kind : Person := ⟨.kind, true, 8000, true, true⟩
    let juengeresKind : Person := ⟨.kind, true, 7000, true, true⟩
    let minderjaehrig : Person := ⟨.kind, false, 9000, true, true⟩
    let vater : Person := ⟨.vater, true, 20000, true, true⟩
    let ausland : Person := ⟨.ehegatte, true, 10000, true, false⟩
    zuVerstaendigen none [vater, kind, ehegatte] = .person ehegatte
      ∧ zuVerstaendigen none [vater, juengeresKind, kind] = .person kind
      ∧ zuVerstaendigen none [minderjaehrig, vater] = .person vater
      ∧ zuVerstaendigen none [ausland, vater] = .person vater
      ∧ zuVerstaendigen none [ausland] = .person ausland
      ∧ zuVerstaendigen none [kind, juengeresKind] = .person kind
      ∧ zuVerstaendigen none [ehegatte, { kind with alterTage := 30000 }] = .person ehegatte
      ∧ zuVerstaendigen none [{ vater with alterTage := 30000 }, kind] = .person kind
      ∧ zuVerstaendigen none [{ vater with verhaeltnis := .mutter, alterTage := 30000 }, vater] = .person vater
      ∧ zuVerstaendigen none [{ vater with verhaeltnis := .uebriger 0, alterTage := 30000 }, { vater with verhaeltnis := .mutter }]
          = .person { vater with verhaeltnis := .mutter }
      ∧ zuVerstaendigen none [{ vater with verhaeltnis := .uebriger 1, alterTage := 30000 }, { vater with verhaeltnis := .mutter }]
          = .person { vater with verhaeltnis := .mutter }
      ∧ zuVerstaendigen none [{ vater with verhaeltnis := .uebriger 1, alterTage := 30000 }, { vater with verhaeltnis := .uebriger 0 }]
          = .person { vater with verhaeltnis := .uebriger 0 }
      ∧ zuVerstaendigen none [kind, kind] = .offen
      ∧ zuVerstaendigen none [minderjaehrig] = .niemand
      ∧ zuVerstaendigen (some vater) [ehegatte] = .person vater
      ∧ zuVerstaendigen (some ausland) [vater] = .offen
      ∧ zuVerstaendigen (some ausland) [] = .person ausland
      ∧ meldungAnAnstaltsleiter .nein .nein .ja = .besteht ∧ meldungAnAnstaltsleiter .nein .nein .nein = .ausgeschlossen
      ∧ meldungAnAnstaltsleiter .ja .nein .nein = .besteht ∧ meldungAnAnstaltsleiter .nein .ja .nein = .besteht
      ∧ verstaendigungDurchAnstaltsleiter false .nein .ja = .besteht ∧ verstaendigungDurchAnstaltsleiter false .ja .ja = .ausgeschlossen
      ∧ verstaendigungDurchAnstaltsleiter false .nein .nein = .ausgeschlossen ∧ verstaendigungDurchAnstaltsleiter true .ja .nein = .besteht
      ∧ weitereVerstaendigen true .ja = .besteht ∧ weitereVerstaendigen false .ja = .ausgeschlossen ∧ weitereVerstaendigen true .nein = .ausgeschlossen := by decide

/-- § 73 und § 73a: Eigene Mittel, Bund nur bei nicht aufschiebbar, Übergang bis zum Aufwand. -/
theorem stvgZahnersatzGrenzen :
    zahnersatzKosten 100000 100000 .ja = .verteilt 100000 0 0 ∧ zahnersatzKosten 100000 99999 .ja = .verteilt 99999 1 0
      ∧ zahnersatzKosten 100000 0 .nein = .verteilt 0 0 100000 ∧ zahnersatzKosten 100000 40000 .offen = .offen
      ∧ einfacheForm true true = .ausgeschlossen ∧ einfacheForm true false = .besteht ∧ einfacheForm false false = .besteht
      ∧ uebergangAufDenBund true 500 300 = 300 ∧ uebergangAufDenBund true 200 300 = 200 ∧ uebergangAufDenBund false 500 300 = 0 := by decide

end AustrianLawLean.StVG.Gesundheit
