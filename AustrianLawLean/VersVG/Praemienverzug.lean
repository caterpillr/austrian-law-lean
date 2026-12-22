import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Prämienverzug: Erst- und Folgeprämie (§§ 38, 39 VersVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. VersVG § 38 (`NOR12037672`), § 39 (`NOR12037674`).

Zitate:
* **§ 38 Abs 1 VersVG:** „Ist die erste oder einmalige Prämie innerhalb von 14 Tagen nach dem Abschluß
  des Versicherungsvertrags und nach der Aufforderung zur Prämienzahlung nicht gezahlt, so ist der
  Versicherer, solange die Zahlung nicht bewirkt ist, berechtigt, vom Vertrag zurückzutreten. Es gilt als
  Rücktritt, wenn der Anspruch auf die Prämie nicht innerhalb dreier Monate vom Fälligkeitstag an
  gerichtlich geltend gemacht wird.“
* **§ 38 Abs 2 VersVG:** „Ist die erste oder einmalige Prämie zur Zeit des Eintritts des Versicherungsfalls
  und nach Ablauf der Frist des Abs. 1 noch nicht gezahlt, so ist der Versicherer von der Verpflichtung
  zur Leistung frei, es sei denn, daß der Versicherungsnehmer an der rechtzeitigen Zahlung der Prämie
  ohne sein Verschulden verhindert war.“
* **§ 38 Abs 3 VersVG:** „Die Aufforderung zur Prämienzahlung hat die im Abs. 1 und 2 vorgesehenen
  Rechtsfolgen nur, wenn der Versicherer den Versicherungsnehmer dabei auf diese hingewiesen hat.“
* **§ 38 Abs 4 VersVG:** „Die Nichtzahlung von Zinsen oder Kosten löst die Rechtsfolgen der Abs. 1 und 2
  nicht aus.“
* **§ 39 Abs 1 VersVG:** „Wird eine Folgeprämie nicht rechtzeitig gezahlt, so kann der Versicherer dem
  Versicherungsnehmer auf dessen Kosten schriftlich eine Zahlungsfrist von mindestens zwei Wochen
  bestimmen; zur Unterzeichnung genügt eine Nachbildung der eigenhändigen Unterschrift. Dabei sind die
  Rechtsfolgen anzugeben, die nach Abs. 2 und 3 mit dem Ablauf der Frist verbunden sind. Eine
  Fristbestimmung, ohne Beachtung dieser Vorschriften, ist unwirksam.“
* **§ 39 Abs 2 VersVG:** „Tritt der Versicherungsfall nach dem Ablauf der Frist ein und ist der
  Versicherungsnehmer zur Zeit des Eintrittes mit der Zahlung der Folgeprämie im Verzug, so ist der
  Versicherer von der Verpflichtung zur Leistung frei, es sei denn, daß der Versicherungsnehmer an der
  rechtzeitigen Zahlung ohne sein Verschulden verhindert war.“
* **§ 39 Abs 3 VersVG:** „Der Versicherer kann nach dem Ablauf der Frist das Versicherungsverhältnis ohne
  Einhaltung einer Kündigungsfrist kündigen, wenn der Versicherungsnehmer mit der Zahlung im Verzug ist.
  Die Kündigung kann bereits mit der Bestimmung der Zahlungsfrist so verbunden werden, daß sie mit
  Fristablauf wirksam wird, wenn der Versicherungsnehmer in diesem Zeitpunkt mit der Zahlung im Verzug
  ist; darauf ist der Versicherungsnehmer bei der Kündigung ausdrücklich aufmerksam zu machen. Die
  Wirkungen der Kündigung fallen fort, wenn der Versicherungsnehmer innerhalb eines Monates nach der
  Kündigung oder, falls die Kündigung mit der Fristbestimmung verbunden worden ist, innerhalb eines
  Monates nach dem Ablauf der Zahlungsfrist die Zahlung nachholt, sofern nicht der Versicherungsfall
  bereits eingetreten ist.“
* **§ 39 Abs 4 VersVG:** „Die Nichtzahlung von Zinsen oder Kosten löst die Rechtsfolgen der Abs. 1 bis 3
  nicht aus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "VersVG §39" --gericht Justiz` (75 Treffer, die ersten zehn gesichtet):
* **RS0080742** (OGH, zu § 39 Abs 1): »Die Wirkungen der Mahnung treten nur insoweit ein, als die
  Mahnung beim Adressaten wirklich eingelangt ist. Dem Versicherer obliegt der Beweis, daß der
  Versicherungsnehmer diese Mahnung erhalten und wann er sie erhalten hat.« Im Modell zählt der Tag,
  an dem die Fristbestimmung dem Versicherungsnehmer zugegangen ist (`zugang`); der Beweis ist nicht
  modelliert.
* **RS0080582** (OGH, 1Ob224/74 vom 18. Dezember 1974; zu § 38 Abs 1): »Wenn der Anspruch auf Prämie auch
  innerhalb von drei Monaten vom Fälligkeitstag an nicht gerichtlich geltend gemacht wird, wird der
  Rücktritt vom Gesetz fingiert. Der Unterlassung der Klageführung wird die Bedeutung der
  unwiderlegbaren Vermutung einer stillschweigenden Rücktrittserklärung beigemessen (SZ 25/78, SZ
  23/348).« Die Dreimonatsfrist knüpft damit am Fälligkeitstag an (so auch der Gesetzestext, Satz 2);
  das Modell folgt dem (Parameter `faelligkeit`).
* **RS0080555** (OGH, 7Ob39/81 vom 17. September 1981; zu § 38 Abs 1 Satz 2): »Die sonst unwiderlegbare
  Vermutung des Rücktritts des Versicherers vom Vertrag kann durch den Nachweis einer auch nur
  schlüssigen Vereinbarung über die Aufrechterhaltung des Vertrages widerlegt werden; vor Ablauf der
  Klagefrist kann diese Vereinbarung aber nur zum Vorteil des Versicherungsnehmers, das ist unter
  Aufrechterhaltung der Deckung, geschlossen werden. Ein einseitiges Verhalten des Versicherers kann die
  Rücktrittsvermutung nicht widerlegen.« Die Fiktion ist also nur durch eine Vereinbarung widerlegbar;
  im Modell nicht abgebildet.
* **RS0017546** (OGH, 3 Ob 348/58 vom 11. September 1958, zuletzt 4 Ob 546/92; zu § 38 Abs 1; Abfrage am
  6. Dezember 2026): »§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber
  für Verjährungsfristen und Klagsausschlußfristen. Fällt der letzte Tag der Dreimonatsfrist des § 38 Abs 1
  VersVG auf einen Sonntag oder anerkannten Feiertag, so muß die Klage spätestens am vorangegangenen
  letzten Werktag bei Gericht eingebracht werden.« Das war die Rechtsprechung bis 1965; nach den Angaben im RIS ist sie überholt: Das RIS führt
  die Entscheidungen seit 2 Ob 15/65 und auch 4 Ob 546/92 als ‚gegenteilig‘, und RS0017550 wendet § 903 letzter Satz auch auf Verjährungsfristen an
  (`Grundlagen.Fristende`). Eine Entscheidung, die das ausdrücklich für § 38 VersVG sagt, fand sich nicht; dass das Fristende der Dreimonatsfrist auf den **nächsten** Werktag rückt, ist eine Folgerung (Analogie zu den
  Verjährungsfristen des ABGB), keine entschiedene Frage. Das Modell
  folgt dieser Folgerung (`ruecktrittFiktion`); am Karfreitag ist das Ende `offen`.
* **RS0038785** (OGH, 3 Ob 503/58 vom 12. März 1959, SZ 32/35; zu § 38 Abs 1): »Fordert der Versicherer
  nach Ablauf der im § 38 Abs 1 VersVG vorgesehenen Frist die Prämie gerichtlich oder außergerichtlich
  und nimmt er die Zahlung des Versicherungsnehmers an, so kann er sich unbeschadet einer allfälligen
  Haftungsfreiheit nicht auf den Rücktritt vom Vertrag berufen.« Das entscheidet die Zahlung nach
  Fristablauf nur für den Fall, dass der Versicherer die Prämie nach Fristablauf fordert **und** die
  Zahlung annimmt; die Zahlung ohne Zutun des Versicherers und die Fiktion nach Satz 2 (statt einer
  ausdrücklichen Erklärung) sind dort nicht entschieden. Das Modell lässt die Fiktion deshalb bei einer
  späten Zahlung bestehen (Prüftag nach Fristablauf, Prämie am Tag nach Fristablauf noch offen) und
  sagt nichts zu ihrer Wirkung (siehe „Nicht modelliert“). Entscheidungstext (Abfrage 9. Dezember 2026,
  JJT_19590312_OGH0002_0030OB00503_5800000_000, SZ 32/35; die Zahlung erfolgte hier am 16. 9. 1957, zwei Tage nach der Mahnklage vom 14. 9. 1957, also nach Fristablauf): »Es ist aber ohne weiteres zulässig, nach Ablauf der dreimonatigen Frist zu vereinbaren, daß das Versicherungsverhältnis ungeachtet der genannten Bestimmung bestehen bleiben und der Rücktritt vom Vertrag aufgehoben sein soll.« Und: »Die nachträgliche gerichtliche Einklagung und Annahme der Prämie stellt eine derartige
  Vereinbarung dar.« Der OGH stützt die Wirkung also auf eine (schlüssige) Vereinbarung (§ 863 ABGB), die
  er im Einklagen und Annehmen der Prämie sieht; ob die bloße Annahme einer ohne Aufforderung gezahlten
  Prämie genügt, sagt der Text nicht.
* **7 Ob 39/81** (OGH, 17. September 1981, SZ 54/127; Entscheidungstext
  JJT_19810917_OGH0002_0070OB00039_8100000_000; zu § 38 Abs 1 Satz 2; Abfrage 9. Dezember 2026), Grundlage
  von RS0080555: Der Versicherer hatte die Erstprämie (bis 1. 12. 1979 gestundet) nicht binnen dreier Monate eingeklagt; der Versicherungsnehmer hatte am 6. 2. 1980, also innerhalb der drei Monate, die Prämie begleichen wollen. Der OGH (`ECLI:AT:OGH0002:1981:0070OB00039.81.0917.000`): »Nach der zutreffenden Ansicht des Berufungsgerichtes kann die sonst unwiderlegbare Vermutung des Rücktrittes vom Vertrag jedoch keinesfalls aus einem Verhalten des Versicherers während der dreimonatigen Klagefrist widerlegt werden (SZ 32/35).« Der Umstand, dass der Beklagte die Prämie begleichen wollte, helfe der klagenden Partei nicht, (`ECLI:AT:OGH0002:1981:0070OB00039.81.0917.000`) »wenn sie die Annahme der Leistung verweigerte und dennoch die Klage nicht rechtzeitig erhob«. Das betrifft ein Angebot innerhalb der Frist, das der Versicherer ablehnt; eine tatsächlich gezahlte Prämie (Modell: `gezahltAm`) ist dort nicht entschieden. Der Satz, dass die Vermutung „nur dann nicht anwendbar“ sei, wenn der Vertrag
  durch eine ausdrückliche oder stillschweigende Vereinbarung aufrechterhalten wurde, nennt die
  Vereinbarung als den Weg, die Fiktion zu beseitigen.
* **RS0080566** (OGH, 1Ob467/50, 1Ob280/52, 1Ob224/74; zu § 38 Abs 1 und FristenG § 1; Abfrage 9. Dezember 2026): »§ 38 Abs 1 Satz 2 VersVG behandelt einen besonders geregelten stillschweigenden Rücktritt vom
  Vertrag, bei dem schon der Unterlassung der fristgemäßen gerichtlichen Geltendmachung durch das Gesetz
  die Bedeutung einer stillschweigenden Rücktrittserklärung im Sinne des § 863 ABGB beigemessen wird.«
  Die Fiktion ist damit ein gesetzlich angeordneter stillschweigender Rücktritt.
* **RS0080545** (OGH, 7 Ob 1/84, 7 Ob 6/07v; zu § 38; Abfrage 9. Dezember 2026): § 38 regle die Folgen
  nicht rechtzeitiger Zahlung (RS0080545) »nur bei einem aufrecht bestehenden Versicherungsvertrag«; für eine bereits
  beendete Versicherung enthalte er keine Fallfrist für die Einklagung der Prämie. Das Modell setzt einen
  bestehenden Vertrag voraus (nicht geprüft).
* Suche nach Entscheidungstexten mit Stichworten wie „Erstprämie“, „Rücktrittsvermutung“, „Dauerauftrag“,
  „Einzugsermächtigung“ (Justiz, alle Jahre): Treffer nur 7 Ob 1/84, 7 Ob 39/81 und 3 Ob 503/58; keine
  Entscheidung zu einer Zahlung durch Einzug, Dauerauftrag oder Dritte nach Ablauf der drei Monate. Die
  Materialien zum Satz 2 wurden nicht gefunden: Er steht schon in § 38 VersVG 1958 (der Entscheidungstext
  3 Ob 503/58 zitiert ihn); seine Herkunft und eine Novelle, die ihn eingeführt hätte, wurden nicht
  geprüft.

## Befunde

* **Ohne Hinweis keine Rechtsfolge bei der Erstprämie** (`erst_ohne_hinweis_folgenlos`).
* **Unwirksame Fristbestimmung:** Eine Zahlungsfrist unter 14 Tagen, ohne Schriftform oder ohne Angabe
  der Rechtsfolgen löst weder Leistungsfreiheit noch Kündigung aus (`folge_unwirksame_frist_folgenlos`).
* **Rechtzeitig gezahlt, nichts passiert:** Wer die Prämie vor dem Versicherungsfall zahlt, bleibt
  gedeckt (`erst_gezahlt_deckung`, `folge_gezahlt_deckung`).
* **Rücktrittsfiktion:** Endet die Dreimonatsfrist für die Klage an einem Samstag, Sonntag oder Feiertag, genügt die Klage am
  nächsten Werktag (`fiktion_freie_tage`, Folgerung); eine rechtzeitig gezahlte Prämie löst sie nie aus (`fiktion_nicht_bei_gezahlter_praemie`).
* **Nachholen rettet nur, wenn der Versicherungsfall noch nicht eingetreten ist**
  (`nachholen_nach_versicherungsfall_wirkungslos`).

**Annahmen:** (1) Tage sind Zählungen ab dem 1. Jänner 2000 (`AVG.Fristen.Tag`); „innerhalb von
14 Tagen“ heißt, dass der letzte Zahlungstag der 14. Tag nach dem späteren der beiden Ereignisse
(Abschluss, Aufforderung) ist; der Tag des Ereignisses wird nicht mitgezählt (Anwendung des
Fristenrechts des ABGB nach § 902, hier nur als Rechenregel übernommen). (2) Zinsen und Kosten kennt das
Modell nicht; es betrachtet nur die Prämie, die Abs 4 der §§ 38 und 39 entsprechen dem. (3) Die
Monatsfristen rechnen wie `AVG.Fristen.plusMonate`.

## Nicht modelliert

* Die Beweislast für Zugang und Verschulden, das Verschulden an der Nichtzahlung („ohne sein
  Verschulden verhindert“ ist Parameter `unverschuldetVerhindert`).
* Die wirksame Fiktion des Rücktritts nach § 38 Abs 1 Satz 2 (Anspruch nicht binnen drei Monaten
  gerichtlich geltend gemacht) liefert `ruecktrittFiktion` nur, wenn der Anspruch auf die Prämie bei
  Fristablauf noch bestand (Hinweis, Frist nach Abs 1, Prämie offen); ihre Wirkung auf bestehende
  Deckung und eine Zahlung nach Ablauf der drei Monate sind nicht modelliert. Nach RS0038785 verliert
  der Versicherer, der nach Fristablauf die Prämie fordert und die Zahlung annimmt, das Recht, sich auf
  den Rücktritt zu berufen; ob das auch für die Fiktion nach Satz 2 und für eine Zahlung ohne
  Aufforderung gilt, ist offen (Issue #25, teilweise: 3 Ob 503/58 sieht den Weg in einer Vereinbarung
  nach Fristablauf, die im Einklagen und Annehmen der Prämie liegt; 7 Ob 39/81 verlangt eine
  Vereinbarung, einseitiges Verhalten des Versicherers genügt nicht; zur bloßen Annahme einer
  ungeforderten Zahlung gibt es keine gefundene Entscheidung). Das Verhältnis des Beginns der Dreimonatsfrist (Fälligkeitstag,
  RS0080582) zur 14-Tage-Frist ist im Modell so gelöst, dass die Fiktion zusätzlich ein bestehendes
  Rücktrittsrecht am Tag nach Fristablauf verlangt (Modellannahme, nicht Wortlaut).
* Das Versicherungsverhältnis nach Kündigung im Einzelnen, Teilzahlungen, Mahnspesen, Zahlungsort und
  Zahlungsart, Prämienzahlung durch Dritte, Sonderregeln für die Lebensversicherung.
* Hemmung und Unterbrechung der Dreimonatsfrist: Nach RS0080566 liegt in der unterlassenen Klage eine stillschweigende Rücktrittserklärung; ob die Regeln über
  Verjährungs- und Präklusivfristen (8 Ob 129/08s, `Grundlagen.MaterielleFrist`) darauf passen, ist nicht geprüft. `ruecktrittFiktion` unterstellt, dass keine behauptet ist. Ebenso unterstellt es, dass eine rechtzeitige Klage gehörig fortgesetzt wurde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38, 39 VersVG, OGH RS0080742 | `erst_ohne_hinweis_folgenlos`, `folge_unwirksame_frist_folgenlos`, `nachholen_nach_versicherungsfall_wirkungslos`, `fiktion_nicht_bei_gezahlter_praemie`

namespace AustrianLawLean.VersVG.Praemienverzug

open AVG.Fristen
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Fristkalender Regel argKalender ende_frueh_nie_frueher ende_frueh_le_spaet)

/-! ## Erst- oder einmalige Prämie (§ 38) -/

/-- Die Erstprämie eines Vertrags. -/
structure Erstpraemie where
  /-- Tag des Vertragsabschlusses. -/
  abschluss : Tag
  /-- Tag der Aufforderung zur Prämienzahlung. -/
  aufforderung : Tag
  /-- § 38 Abs 3: Der Versicherer hat in der Aufforderung auf die Rechtsfolgen der Abs 1 und 2
      hingewiesen. -/
  hingewiesen : Bool
  /-- Tag der Zahlung der Prämie, falls schon gezahlt. -/
  gezahltAm : Option Tag := none
  deriving DecidableEq, Repr

/-- Die Prämie ist am Tag `t` noch nicht gezahlt (die Zahlung am Tag `t` selbst zählt als gezahlt). -/
def Erstpraemie.offenAm (e : Erstpraemie) (t : Tag) : Bool :=
  match e.gezahltAm with
  | none => true
  | some z => decide (t < z)

/-- Letzter Tag der Frist des § 38 Abs 1: 14 Tage nach dem Abschluss und nach der Aufforderung, also
    14 Tage nach dem späteren der beiden Ereignisse. -/
def Erstpraemie.fristEnde (e : Erstpraemie) : Tag := max e.abschluss e.aufforderung + 14

/-- § 38 Abs 1 Satz 1 mit Abs 3: Rücktrittsrecht des Versicherers am Tag `heute`. -/
def ruecktrittsrecht (e : Erstpraemie) (heute : Tag) : Bool :=
  e.hingewiesen && decide (e.fristEnde < heute) && e.offenAm heute

/-- § 38 Abs 1 Satz 2: Als Rücktritt gilt es, wenn der **Anspruch auf die Prämie** nicht innerhalb dreier
    Monate vom Fälligkeitstag an gerichtlich geltend gemacht wird (Klage am Tag `klage`, falls schon
    erhoben; `heute` ist der Prüftag). Die Fiktion setzt voraus, dass es am Tag nach Ablauf der drei
    Monate noch einen Anspruch gab, den der Versicherer hätte einklagen können: Das Rücktrittsrecht nach
    Abs 1 Satz 1 mit dem Hinweis nach Abs 3 muss dann bestanden haben (`ruecktrittsrecht`, also Frist
    nach Abs 1 abgelaufen und Prämie noch offen). Eine vor Ablauf der drei Monate gezahlte Prämie
    löst die Fiktion daher nicht aus. Das Verschulden des Versicherungsnehmers (Abs 1 Satz 1) ist wie
    dort nicht modelliert. `ende` ist der letzte Tag der drei Monate. -/
def fiktionBeiEnde (e : Erstpraemie) (ende : Tag) (klage : Option Tag) (heute : Tag) : Bool :=
  ruecktrittsrecht e (ende + 1) &&
    (match klage with
     | none => decide (ende < heute)
     | some k => decide (ende < k))

/-- **§ 38 Abs 1 Satz 2 VersVG mit §§ 902, 903 ABGB:** Gilt es als Rücktritt, dass die Prämie nicht binnen dreier Monate ab dem
    Fälligkeitstag eingeklagt wurde (`fiktionBeiEnde`)? Fällt das Ende der drei Monate auf einen Samstag, Sonntag oder Feiertag,
    genügt die Klage am nächsten Werktag. Das ist eine Folgerung aus RS0017550 (Verjährungsfristen); die ältere Entscheidung zu
    § 38 selbst (RS0017546) ist überholt. Ist das Ende nicht geklärt (Karfreitag) und kommt es darauf an, ist die Antwort `offen`. -/
def ruecktrittFiktion (k : Fristkalender) (e : Erstpraemie) (faelligkeit : Datum) (klage : Option Tag) (heute : Tag) : Wertung :=
  let ende := Regel.zivilrecht.ende k (plusMonate faelligkeit 3).toTag
  let frueh := fiktionBeiEnde e ende.frueh klage heute
  if frueh = fiktionBeiEnde e ende.spaet klage heute then .ofBool frueh else .offen

/-- § 38 Abs 2 mit Abs 3: Der Versicherer ist leistungsfrei, wenn der Versicherungsfall am Tag `vf`
    nach Ablauf der Frist eintritt, die Prämie dann noch nicht gezahlt ist, der Hinweis erteilt wurde
    und der Versicherungsnehmer nicht ohne sein Verschulden an der rechtzeitigen Zahlung verhindert
    war (Parameter). -/
def leistungsfreiErst (e : Erstpraemie) (vf : Tag) (unverschuldetVerhindert : Bool) : Bool :=
  e.hingewiesen && decide (e.fristEnde < vf) && e.offenAm vf && !unverschuldetVerhindert

/-! ## Folgeprämie (§ 39) -/

/-- Die vom Versicherer bestimmte Zahlungsfrist nach § 39 Abs 1. -/
structure Fristbestimmung where
  /-- Schriftlich (Nachbildung der Unterschrift genügt). -/
  schriftlich : Bool
  /-- Länge der bestimmten Zahlungsfrist in Tagen. -/
  tage : Nat
  /-- Die Rechtsfolgen nach Abs 2 und 3 sind angegeben. -/
  rechtsfolgenAngegeben : Bool
  /-- Tag, an dem die Fristbestimmung dem Versicherungsnehmer zugegangen ist (OGH RS0080742). -/
  zugang : Tag
  /-- Tag der Zahlung der Folgeprämie, falls schon gezahlt. -/
  gezahltAm : Option Tag := none
  deriving DecidableEq, Repr

/-- § 39 Abs 1: Die Fristbestimmung ist wirksam: schriftlich, mindestens zwei Wochen (14 Tage),
    Rechtsfolgen angegeben. -/
def Fristbestimmung.wirksam (f : Fristbestimmung) : Bool :=
  f.schriftlich && decide (14 ≤ f.tage) && f.rechtsfolgenAngegeben

/-- Letzter Tag der Zahlungsfrist. -/
def Fristbestimmung.ablauf (f : Fristbestimmung) : Tag := f.zugang + f.tage

/-- Die Folgeprämie ist am Tag `t` noch nicht gezahlt (Verzug). -/
def Fristbestimmung.verzugAm (f : Fristbestimmung) (t : Tag) : Bool :=
  match f.gezahltAm with
  | none => true
  | some z => decide (t < z)

/-- § 39 Abs 2: Leistungsfreiheit, wenn der Versicherungsfall nach Ablauf der wirksam bestimmten Frist
    am Tag `vf` eintritt und die Prämie dann noch offen ist, es sei denn, der Versicherungsnehmer war
    ohne sein Verschulden an der Zahlung verhindert (Parameter). -/
def leistungsfreiFolge (f : Fristbestimmung) (vf : Tag) (unverschuldetVerhindert : Bool) : Bool :=
  f.wirksam && decide (f.ablauf < vf) && f.verzugAm vf && !unverschuldetVerhindert

/-- § 39 Abs 3 Satz 1: Der Versicherer kann nach Ablauf der wirksam bestimmten Frist ohne
    Kündigungsfrist kündigen, wenn der Versicherungsnehmer im Verzug ist. -/
def darfKuendigen (f : Fristbestimmung) (heute : Tag) : Bool :=
  f.wirksam && decide (f.ablauf < heute) && f.verzugAm heute

/-- § 39 Abs 3 Satz 3: Die Wirkungen der Kündigung fallen weg, wenn die Zahlung binnen eines Monats
    nach der Kündigung (bei verbundener Kündigung nach dem Ablauf der Zahlungsfrist) nachgeholt wird,
    sofern der Versicherungsfall nicht bereits eingetreten ist. `bezug` ist der Tag der Kündigung
    bzw. der Ablauf der Zahlungsfrist, `nachholung` der Tag der Nachzahlung, `vf` der Tag eines
    Versicherungsfalls, falls einer eingetreten ist. -/
def kuendigungFaelltWeg (bezug nachholung : Datum) (vf : Option Tag) : Bool :=
  decide (nachholung.toTag ≤ (plusMonate bezug 1).toTag) &&
    (match vf with
     | none => true
     | some t => decide (nachholung.toTag < t))

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel Erstprämie: Abschluss am Tag 100, Aufforderung am Tag 103, Frist bis Tag 117. Am Tag 118
    besteht das Rücktrittsrecht (mit Hinweis), am Tag 117 noch nicht, nach Zahlung nicht, ohne Hinweis
    nicht. Ein Versicherungsfall am Tag 120 ist ohne Zahlung leistungsfrei, mit unverschuldeter
    Verhinderung nicht. -/
example :
    let e : Erstpraemie := { abschluss := 100, aufforderung := 103, hingewiesen := true }
    e.fristEnde = 117 ∧
    ruecktrittsrecht e 118 = true ∧ ruecktrittsrecht e 117 = false ∧
    ruecktrittsrecht { e with gezahltAm := some 110 } 118 = false ∧
    ruecktrittsrecht { e with hingewiesen := false } 118 = false ∧
    leistungsfreiErst e 120 false = true ∧ leistungsfreiErst e 120 true = false ∧
    leistungsfreiErst { e with gezahltAm := some 119 } 120 false = false := by
  decide

/-- Beispiel Rücktrittsfiktion: Fälligkeit 1. Jänner 2026, die Klage am 1. April 2026 ist rechtzeitig,
    am 2. April 2026 zu spät. -/
example :
    let e : Erstpraemie := { abschluss := 0, aufforderung := 0, hingewiesen := true }
    ruecktrittFiktion (argKalender .offen) e ⟨2026, 1, 1⟩ (some (tagNr 2026 4 1)) 0 = .nein ∧
    ruecktrittFiktion (argKalender .offen) e ⟨2026, 1, 1⟩ (some (tagNr 2026 4 2)) 0 = .ja ∧
    ruecktrittFiktion (argKalender .offen) e ⟨2026, 1, 1⟩ none (tagNr 2026 6 1) = .ja ∧
    -- Prämie schon gezahlt: kein Anspruch, keine Fiktion
    ruecktrittFiktion (argKalender .offen) { e with gezahltAm := some 5 } ⟨2026, 1, 1⟩ none (tagNr 2026 6 1) = .nein ∧
    ruecktrittFiktion (argKalender .offen) { e with hingewiesen := false } ⟨2026, 1, 1⟩ none (tagNr 2026 6 1) = .nein := by
  decide +kernel

/-- Beispiel (Grenze der Lesart, Issue #25): Wird die Erstprämie erst nach Ablauf der drei Monate gezahlt
    (hier am 10. April 2026, ohne dass das Modell eine Aufforderung oder Annahme kennt), bleibt die
    Fiktion bestehen. Eine Zahlung am 1. April (letzter Tag der Frist) löst sie dagegen nicht aus. Die
    Zahlung am 2. April ist ein Randeffekt des Modells, keine Aussage des Gesetzes: Es prüft, ob die Prämie am
    Tag nach Fristablauf (`ende + 1`, `ruecktrittsrecht`, `offenAm`) noch offen ist, und eine Zahlung genau
    an diesem Tag gilt dort schon als erfolgt, obwohl die Frist da abgelaufen ist. Ob eine Annahme der Zahlung die Fiktion beseitigt, ist nicht modelliert (Vereinbarung
    nach 3 Ob 503/58, SZ 32/35). -/
example :
    let e : Erstpraemie := { abschluss := 0, aufforderung := 0, hingewiesen := true }
    ruecktrittFiktion (argKalender .offen) { e with gezahltAm := some (tagNr 2026 4 10) } ⟨2026, 1, 1⟩ none (tagNr 2026 6 1) = .ja ∧
    ruecktrittFiktion (argKalender .offen) { e with gezahltAm := some (tagNr 2026 4 2) } ⟨2026, 1, 1⟩ none (tagNr 2026 6 1) = .nein ∧
    ruecktrittFiktion (argKalender .offen) { e with gezahltAm := some (tagNr 2026 4 1) } ⟨2026, 1, 1⟩ none (tagNr 2026 6 1) = .nein := by
  decide +kernel

/-- Beispiel (freier Endtag): Fälligkeit 9. Februar 2027, Ende am Sonntag, 9. Mai 2027: Die Klage am Montag verhindert die Fiktion, am
    Dienstag nicht mehr; ohne Klage tritt sie am Montag noch nicht ein, am Dienstag schon. Fälligkeit 26. Dezember 2026, Ende am
    Karfreitag, 26. März 2027: Klage am Dienstag nach Ostern `offen`, am Mittwoch zu spät. -/
theorem fiktion_freie_tage :
    let e : Erstpraemie := { abschluss := 0, aufforderung := 0, hingewiesen := true }
    ruecktrittFiktion (argKalender .offen) e ⟨2027, 2, 9⟩ (some (tagNr 2027 5 10)) (tagNr 2027 6 1) = .nein ∧
    ruecktrittFiktion (argKalender .offen) e ⟨2027, 2, 9⟩ (some (tagNr 2027 5 11)) (tagNr 2027 6 1) = .ja ∧
    ruecktrittFiktion (argKalender .offen) e ⟨2027, 2, 9⟩ none (tagNr 2027 5 10) = .nein ∧
    ruecktrittFiktion (argKalender .offen) e ⟨2027, 2, 9⟩ none (tagNr 2027 5 11) = .ja ∧
    ruecktrittFiktion (argKalender .offen) e ⟨2026, 12, 26⟩ (some (tagNr 2027 3 30)) (tagNr 2027 6 1) = .offen ∧
    ruecktrittFiktion (argKalender .offen) e ⟨2026, 12, 26⟩ (some (tagNr 2027 3 31)) (tagNr 2027 6 1) = .ja := by
  decide +kernel

/-- Befund (§ 38 Abs 1 Satz 2): Wer die Prämie vor Ablauf der drei Monate gezahlt hat, gilt nicht als
    zurückgetreten, wohin auch immer das Ende an einem freien Tag rückt. -/
theorem fiktion_nicht_bei_gezahlter_praemie (kal : Fristkalender) (e : Erstpraemie) (z : Tag) (f : Datum) (k : Option Tag)
    (h : Tag) (hz : e.gezahltAm = some z) (hle : z ≤ (plusMonate f 3).toTag + 1) :
    ruecktrittFiktion kal e f k h = .nein := by
  have hf := ende_frueh_nie_frueher Regel.zivilrecht kal (plusMonate f 3).toTag
  have hs := ende_frueh_le_spaet Regel.zivilrecht kal (plusMonate f 3).toTag
  have key : ∀ t, (plusMonate f 3).toTag ≤ t → fiktionBeiEnde e t k h = false := by
    intro t ht
    have : e.offenAm (t + 1) = false := by
      simp [Erstpraemie.offenAm, hz, Nat.not_lt.2 (Nat.le_trans hle (Nat.add_le_add_right ht 1))]
    simp [fiktionBeiEnde, ruecktrittsrecht, this]
  simp [ruecktrittFiktion, key _ hf, key _ (Nat.le_trans hf hs), Wertung.ofBool]

/-- Beispiel Folgeprämie: Frist zugegangen am Tag 200, 14 Tage, schriftlich mit Rechtsfolgen; 13 Tage
    wären unwirksam. Der Versicherungsfall am Tag 220 ist leistungsfrei, Kündigung möglich; das
    Nachholen am 1. Februar rettet eine Kündigung vom 15. Jänner, wenn kein Versicherungsfall war. -/
example :
    let f : Fristbestimmung :=
      { schriftlich := true, tage := 14, rechtsfolgenAngegeben := true, zugang := 200 }
    f.wirksam = true ∧ { f with tage := 13 }.wirksam = false ∧
    leistungsfreiFolge f 220 false = true ∧ leistungsfreiFolge f 214 false = false ∧
    leistungsfreiFolge f 220 true = false ∧
    darfKuendigen f 215 = true ∧ darfKuendigen f 210 = false ∧
    kuendigungFaelltWeg ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ none = true ∧
    kuendigungFaelltWeg ⟨2026, 1, 15⟩ ⟨2026, 2, 16⟩ none = false ∧
    kuendigungFaelltWeg ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ (some (tagNr 2026 1 20)) = false := by
  decide

/-- Befund (§ 38 Abs 3): Ohne Hinweis auf die Rechtsfolgen in der Aufforderung hat der Versicherer
    weder ein Rücktrittsrecht noch Leistungsfreiheit bei der Erstprämie. -/
theorem erst_ohne_hinweis_folgenlos (e : Erstpraemie) (h : e.hingewiesen = false) (t : Tag)
    (u : Bool) : ruecktrittsrecht e t = false ∧ leistungsfreiErst e t u = false := by
  simp [ruecktrittsrecht, leistungsfreiErst, h]

/-- Befund: Ist die Erstprämie am Tag der Prüfung gezahlt, besteht kein Rücktrittsrecht und der
    Versicherungsfall an diesem Tag ist gedeckt. -/
theorem erst_gezahlt_deckung (e : Erstpraemie) (z t : Tag) (hz : e.gezahltAm = some z) (ht : z ≤ t)
    (u : Bool) : ruecktrittsrecht e t = false ∧ leistungsfreiErst e t u = false := by
  have : e.offenAm t = false := by simp [Erstpraemie.offenAm, hz, Nat.not_lt.2 ht]
  simp [ruecktrittsrecht, leistungsfreiErst, this]

/-- Befund (§ 39 Abs 1 Satz 3): Eine unwirksame Fristbestimmung (etwa kürzer als 14 Tage, nicht
    schriftlich oder ohne Angabe der Rechtsfolgen) löst weder Leistungsfreiheit noch Kündigung aus. -/
theorem folge_unwirksame_frist_folgenlos (f : Fristbestimmung) (h : f.wirksam = false) (t : Tag)
    (u : Bool) : leistungsfreiFolge f t u = false ∧ darfKuendigen f t = false := by
  simp [leistungsfreiFolge, darfKuendigen, h]

/-- Befund: Ist die Folgeprämie am Tag `t` gezahlt, tritt Leistungsfreiheit für diesen Tag nicht ein
    und eine Kündigung ist nicht möglich. -/
theorem folge_gezahlt_deckung (f : Fristbestimmung) (z t : Tag) (hz : f.gezahltAm = some z)
    (ht : z ≤ t) (u : Bool) : leistungsfreiFolge f t u = false ∧ darfKuendigen f t = false := by
  have : f.verzugAm t = false := by simp [Fristbestimmung.verzugAm, hz, Nat.not_lt.2 ht]
  simp [leistungsfreiFolge, darfKuendigen, this]

/-- Befund (§ 39 Abs 3 Satz 3): Ist der Versicherungsfall bereits vor der Nachzahlung eingetreten,
    fallen die Wirkungen der Kündigung nicht weg. -/
theorem nachholen_nach_versicherungsfall_wirkungslos (bezug nachholung : Datum) (t : Tag)
    (h : t ≤ nachholung.toTag) : kuendigungFaelltWeg bezug nachholung (some t) = false := by
  simp [kuendigungFaelltWeg, Nat.not_lt.2 h]

end AustrianLawLean.VersVG.Praemienverzug
