import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MRG.HauptUntermiete

/-!
# Erhaltung und nützliche Verbesserungen (§§ 14a, 14b WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 14a (`NOR40216874`), § 14b (`NOR40177538`).

Zitate:
* **§ 14a WGG:**
  * § 14a Abs 1 Satz 1: „Bei der Überlassung des Gebrauchs einer Wohnung oder eines Geschäftsraumes aus dem Titel eines Miet- oder sonstigen Nutzungsvertrages hat die Bauvereinigung nach Maßgabe der rechtlichen, wirtschaftlichen und technischen Gegebenheiten und Möglichkeiten dafür zu sorgen, dass die Baulichkeit, die vermieteten oder zur Nutzung überlassenen Wohnungen oder Geschäftsräume und die der gemeinsamen Benützung der Bewohner der Baulichkeit dienenden Anlagen im jeweils ortsüblichen Standard erhalten und erhebliche Gefahren für die Gesundheit der Bewohner beseitigt werden.“
  * § 14a Abs 1 Satz 2: „Weitergehende Ansprüche nach § 1096 ABGB – sofern sich nicht aus den dem Mieter in § 8 Abs. 1 MRG aufgetragenen Pflichten Gegenteiliges ergibt – bleiben unberührt und können im Vorhinein nicht abbedungen werden.“
  * § 14a Abs 2 Satz 1: „Die Erhaltung im Sinn des Abs. 1 umfasst:“
  * § 14a Abs 2 Z 1: „die Arbeiten, die zur Erhaltung der allgemeinen Teile der Baulichkeit erforderlich sind,“
  * § 14a Abs 2 Z 2 Satz 1: „die Arbeiten, die erforderlich sind, um einen zu vermietenden Miet- oder sonstigen Nutzungsgegenstand in brauchbarem Zustand zu übergeben; dazu zählen auch die erstmalige Herstellung eines Klosetts im Inneren, einer zeitgemäßen Badegelegenheit oder ebensolchen Wärmeversorgung.“
  * § 14a Abs 2 Z 2 Satz 2: „Weiters zählen dazu auch Maßnahmen, welche bei einer funktionstüchtigen, jedoch mindestens 25 Jahre alten Wärmeversorgungsanlage oder sanitären Anlage eine den Erfordernissen der Haushaltsführung dienende Umgestaltung in normaler und dem jeweiligen Stand der Technik entsprechender Ausstattung bewirken,“
  * § 14a Abs 2 Z 2a: „die Arbeiten im Miet- oder sonstigen Nutzungsgegenstand, die zur Behebung von ernsten Schäden der Baulichkeit oder zur Beseitigung einer vom Miet- oder sonstigen Nutzungsgegenstand ausgehenden erheblichen Gesundheitsgefährdung erforderlich sind,“
  * § 14a Abs 2 Z 2b Satz 1: „in Wohnungen die Arbeiten, die während der Dauer der Mietverhältnisse erforderlich sind, um die Miet- oder sonstigen Nutzungsgegenstände, ihre Ausstattung, die für sie bestimmten Einrichtungen und die mitvermieteten Einrichtungsgegenstände im vereinbarten Zustand zu erhalten, also sie zu reparieren oder – im Fall der Unwirtschaftlichkeit einer Reparatur – zu erneuern.“
  * § 14a Abs 2 Z 2b Satz 2: „Davon ausgenommen sind jene Maßnahmen, die nach § 8 Abs. 1 MRG dem Mieter obliegen.“
  * § 14a Abs 2 Z 2b Satz 3: „Überdies obliegen der Ersatz von Beleuchtungsmitteln, die Vornahme von Bagatellreparaturen sowie die Erhaltung von Malerei und Tapeten nicht der Bauvereinigung.“
  * § 14a Abs 2 Z 2b Satz 4: „Die Beseitigung normaler Abnützungen der sonstigen Innenflächen des Miet- oder sonstigen Nutzungsgegenstandes (wie insbesondere Bodenbelag und Verfliesung) obliegt der Bauvereinigung nur dann, wenn deren Brauchbarkeit wesentlich beeinträchtigt ist,“
  * § 14a Abs 2 Z 3: „die Arbeiten, die – allenfalls auch an in den Mietgegenständen liegenden Teilen der Anlagen – zur Aufrechterhaltung des Betriebes von bestehenden, der gemeinsamen Benützung der Bewohner dienenden Anlagen, wie im Besonderen von zentralen Wärmeversorgungsanlagen, Personenaufzügen oder zentralen Waschküchen, erforderlich sind, es sei denn, dass alle Mieter oder sonstigen Nutzungsberechtigten der Baulichkeit für die gesamte Dauer ihres Miet- oder sonstigen Nutzungsvertrages auf die Benützung der Anlage verzichten; ist die Erhaltung einer bestehenden Anlage unter Bedachtnahme auf die Kosten der Errichtung und des Betriebes einer vergleichbaren neuen Anlage wirtschaftlich nicht vertretbar, so ist anstelle der Erhaltung der bestehenden Anlage eine vergleichbare neue Anlage zu errichten,“
  * § 14a Abs 2 Z 4: „die Neueinführungen oder Umgestaltungen, die kraft öffentlich-rechtlicher Verpflichtungen vorzunehmen sind, wie etwa der Anschluss an eine Wasserleitung oder an eine Kanalisierung, die Installation von geeigneten Schutzvorrichtungen für die Energieversorgung oder von Geräten zur Feststellung des individuellen Energieverbrauchs,“
  * § 14a Abs 2 Z 5: „nach Maßgabe des § 23 die Installation von technisch geeigneten Gemeinschaftseinrichtungen zur Erzeugung und Versorgung mit erneuerbarer Energie, zur Senkung des Energieverbrauchs oder die der Senkung des Energieverbrauchs sonst dienenden Ausgestaltungen der Baulichkeit, von einzelnen Teilen der Baulichkeit oder von einzelnen Mietgegenständen, wenn und insoweit die hiefür erforderlichen Kosten in einem wirtschaftlich vernünftigen Verhältnis zum allgemeinen Erhaltungszustand der Baulichkeit und, sofern es sich um Maßnahmen zur Senkung des Energieverbrauchs handelt, den zu erwartenden Einsparungen stehen,“
  * § 14a Abs 2 Z 5a: „nach Maßgabe des § 23 die Herstellung der Leitungsinfrastruktur (Schutzrohre für Elektrokabel) für die Errichtung von Ladepunkten für Elektrofahrzeuge, sofern die erforderlichen Kosten in einem wirtschaftlich vernünftigen Verhältnis zum allgemeinen Erhaltungszustand der Baulichkeit stehen,“
  * § 14a Abs 2 Z 6: „bei Vorliegen einer nach § 16 Abs. 7 zulässigen Vereinbarung die Installation und die Miete von technisch geeigneten Messvorrichtungen zur Verbrauchsermittlung im Sinn dieser Bestimmung,“
  * § 14a Abs 2 Z 7: „bei Gewährung einer öffentlichen Förderung – und unter Bedachtnahme auf die Betriebs- und Instandhaltungskosten – die Durchführung behinderten-, kinder- oder altengerechter Maßnahmen an allgemeinen Teilen der Baulichkeit.“
  * § 14a Abs 3 Satz 1: „Die Kosten von Erhaltungsarbeiten sind durch die gemäß § 14 Abs. 1 Z 5 eingehobenen Beträge und die ihnen zuzuführenden sonstigen Einnahmen und Mehrerträge zu decken.“
  * § 14a Abs 3 Satz 2: „Reichen diese Beträge zur Deckung der Kosten nicht aus, so gilt § 14 Abs. 2 bis 5.“
  * § 14a Abs 3 Satz 3: „Arbeiten, die kraft eines öffentlich-rechtlichen Auftrags vorzunehmen sind oder die der Behebung von der Sicherheit von Personen oder Sachen gefährdeten Baugebrechen dienen, sowie die zur Aufrechterhaltung des Betriebes von bestehenden Wasserleitungs-, Lichtleitungs-, Gasleitungs-, Beheizungs- (einschließlich der zentralen Wärmeversorgungsanlagen), Kanalisations- und sanitären Anlagen erforderlichen Arbeiten sind vorweg durchzuführen.“
* **§ 14b WGG:**
  * § 14b Abs 1: „Die Bauvereinigung hat nützliche Verbesserungen der Baulichkeit oder einzelner Miet- und sonstiger Nutzungsgegenstände nach Maßgabe der rechtlichen, wirtschaftlichen und technischen Gegebenheiten und Möglichkeiten durchzuführen, soweit dies im Hinblick auf den allgemeinen Erhaltungszustand der Baulichkeit zweckmäßig ist; hierbei ist nützlichen Verbesserungen der Baulichkeit gegenüber nützlichen Verbesserungen einzelner Miet- oder sonstiger Nutzungsgegenstände der Vorrang einzuräumen.“
  * § 14b Abs 2 Satz 1: „Nützliche Verbesserungen der Baulichkeit sind von der Bauvereinigung durchzuführen,“
  * § 14b Abs 2 Z 1: „wenn Erhaltungsarbeiten nicht erforderlich sind oder sichergestellt ist, dass damit auch die erforderlichen Erhaltungsarbeiten in einem Zug durchgeführt werden oder“
  * § 14b Abs 2 Z 2: „wenn und soweit sich die Bauvereinigung und die Mehrheit der Mieter oder sonstigen Nutzungsberechtigten – berechnet nach der Anzahl der im Zeitpunkt der Vereinbarung vermieteten Wohnungen und Geschäftsräume – der Baulichkeit über ihre Durchführung und den durch die nicht verbrauchten Erhaltungs- und Verbesserungsbeiträge nicht gedeckten Teil der Kosten schriftlich einigen sowie überdies sichergestellt ist, dass die übrigen Mieter oder sonstigen Nutzungsberechtigten der Baulichkeit durch die Verbesserungsarbeit finanziell nicht belastet und auch sonst nicht übermäßig beeinträchtigt werden.“
  * § 14b Abs 3: „Nützliche Verbesserungen im Inneren einer Wohnung oder eines Geschäftsraumes bedürfen der Zustimmung des Mieters oder sonstigen Nutzungsberechtigten der von der Verbesserung betroffenen Wohnung (des Geschäftsraumes).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Übergangsrecht: § 39 Abs 25 Satz 1 zählt eine vor dem 1. Juli 2000 entstandene Hausbesorgerdienstwohnung, solange sie benützt wird, zu den allgemeinen Teilen im Sinne des § 14a Abs 2 Z 1; das Modell nimmt „allgemeiner Teil“ als Eingabe. Sonst nennt § 39 die §§ 14a und 14b nicht.

§ 14a folgt § 3 MRG (im Projekt nicht modelliert), § 14b dem § 4 MRG (`MRG.HauptUntermiete`); gemeinsam ist der Mehrheitsbegriff (`MRG.HauptUntermiete.mehrheit`). Anders als § 4 Abs 3 Z 1 MRG verlangt § 14b Abs 2 Z 1 keine Deckung aus Reserven.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §14a“ (10 Treffer), „WGG §14b“ (0 Treffer; damit ist nicht geprüft, ob Entscheidungen § 14b anders zitieren). VwGH und VfGH nicht abgefragt.

Gerechnet:
* Zur Abdingbarkeit, OGH **RS0106158** (`ECLI:AT:OGH0002:1996:RS0106158`, 7Ob2170/96k; 2018-12-13): »kann die Instandhaltungspflicht des Vermieters nach den §§ 14a und 14c WGG nicht abbedungen werden.« (`vorabverzichtWirksam`, `LesartAbdingbarkeit`. Der Rechtssatz von 1996 erging vor der heutigen Fassung des § 14a, siehe Spannungen.)
* OGH **RS0021233** (`ECLI:AT:OGH0002:1986:RS0021233`, 3Ob633/85; 2026-01-27): »die Pflicht des Bestandgebers zur laufenden Instandhaltung abdingbar und auf den Bestandnehmer überwälzbar« (Lesart `LesartAbdingbarkeit.rechtsprechung`.)
* OGH **RS0124630** (`ECLI:AT:OGH0002:2009:RS0124630`, 5Ob17/09z; 2025-08-13): »steht ihm - sofern er den Defekt der bei Übergabe des Mietobjekts noch funktionierenden Therme nicht verschuldet hat - für die Dauer und in dem Maß der durch den Heizungsausfall eingetretenen Unbrauchbarkeit des Mietobjekts der Mietzinsminderungsanspruch nach § 1096 Abs 1 Satz 2 ABGB zu.« (`minderungNachRS0124630`; zur früheren Fassung ohne Erneuerungspflicht.)
* OGH **RS0133641** (`ECLI:AT:OGH0002:2021:RS0133641`, 5Ob161/20t; 2021-03-18): »liegt nur dann vor, wenn sie in qualitativer Hinsicht weder eine spezielle Ausbildung noch die umfassende Kenntnis einschlägiger Vorschriften und/oder besondere Fertigkeiten erfordert oder aber, wenn sie von einem Mieter mit durchschnittlichen Kenntnissen und Fertigkeiten selbst vorgenommen werden kann und der Aufwand an Zeit, Kosten und Mühe nur gering ist.« (`bagatellreparaturMoeglich`; der Rechtssatz führt die Bagatellreparatur unter Z 2a, die geltende Fassung in Z 2b Satz 3.)

Zur Spannung (siehe unten): OGH **RS0124632** (`ECLI:AT:OGH0002:2009:RS0124632`, 5Ob17/09z; 2025-08-13): »§ 14a WGG ist, weil gleichlautend, wie § 3 MRG zu behandeln.«

Nicht übernommen:
* OGH **RS0105720** und **RS0105718**: Betriebskosten und Rückstellung nach § 14 Abs 1 Z 5 und 7, nicht §§ 14a, 14b.
* OGH **RS0106157**: keine Analogie zu § 3 Abs 2 MRG und § 14a Abs 2 auf nicht von § 8 Abs 1 MRG umfasste Arbeiten; Aussage über Analogie, keine Rechenregel, und vor den geltenden Z 2a und 2b ergangen.
* LG **RWE0000027**, **RES0000109** (zweite Instanz): Therme und Boiler nach § 1096 ABGB, § 3 MRG; die tragende Aussage steht in RS0106158.

## Spannungen

### Weitergehende Ansprüche nach § 1096 ABGB
**Art:** Einschränkung

**Wortlaut:** § 14a Abs 1 Satz 2 „Weitergehende Ansprüche nach § 1096 ABGB – sofern sich nicht aus den dem Mieter in § 8 Abs. 1 MRG aufgetragenen Pflichten Gegenteiliges ergibt – bleiben unberührt und können im Vorhinein nicht abbedungen werden.“ (`NOR40216874`)

**Rechtsprechung:** OGH 7Ob2170/96k, RS0106158: »Bei derart geschützten Mietverhältnissen bleibt § 1096 ABGB und damit auch die Abdingbarkeit der Erhaltungspflicht des Vermieters nur soweit unberührt, als diese nicht die in § 14a Abs 2 WGG angeführten Arbeiten zum Gegenstand hat.« RS0124632 schließt die subsidiäre Geltung des § 1096 Abs 1 erster Satz ABGB hinsichtlich der Erhaltung für § 3 MRG aus und überträgt das auf § 14a.

**Fassung:** RS0106158 (1996) und die Aussage zur Therme stammen aus der Zeit vor der Wohnrechtsnovelle 2006 (BGBl. I Nr. 124). In der bis 30. September 2006 geltenden Fassung (`NOR40008344`) stand statt des heutigen Satz 2 nur „Im übrigen bleibt § 1096 ABGB unberührt.“; das Verbot, im Vorhinein abzubedingen, gab es damals noch nicht.

**Modell:** führt beide Lesarten als Eingabe (`vorabverzicht_lesarten`); ohne Lesart offen.

**Wortlautfragen:**
* § 14a Abs 2 Z 2 Satz 2 sagt „dazu zählen“ und „funktionstüchtigen, jedoch mindestens 25 Jahre alten“; das Modell rechnet am Jahrestag als erreicht.
* § 14a Abs 2 Z 5 („wenn und insoweit“) ergibt einen Teilbetrag, Z 5a („sofern“) ganz oder gar nicht.
* § 14b Abs 2 sagt ‚sind durchzuführen, wenn‘: hinreichend; fehlen beide Ziffern, sagt das Modell nichts.

## Befunde

* **Übergabearbeiten (Z 2):** Die erstmalige Herstellung eines Klosetts oder Bads zählt ohne weitere Prüfung der Brauchbarkeit (`ziffern14a_beispiele`).
* **Ausschlüsse (`z2b_beispiele`):** Beleuchtungsmittel, Bagatellreparaturen, Malerei und Tapeten obliegen nicht der Bauvereinigung.
* **Energiemaßnahmen (`z5_teilbetraege`, `z5_nie_ueber_kosten`):** Der Anteil übersteigt nie die Kosten.

**Annahmen:** Beträge in Cent. Maßgaben, ortsüblicher Standard, erhebliche Gefahr, Erforderlichkeit, Angemessenheit, wirtschaftliche Vertretbarkeit und die Voraussetzungen des § 23 sind Wertungen. Die Mehrheit nach § 14b Abs 2 Z 2 ist mehr als die Hälfte (wie im MRG). Die Frage, ob die Mietverhältnisse dauern, ist Eingabe.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 153 Mutanten, 145 gültig, 133 getötet, 12 überlebt, 8 ungültig. Alle Überlebenden vertauschen Argumente symmetrischer Verknüpfungen (und, oder, Summe) und sind gleichwertig.

## Nicht modelliert

* Die Berechnung der erhöhten Beiträge nach § 14 Abs 2 bis 5 (`WGG.Entgelt` führt sie nicht) und die Verteilung der Kosten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14a, 14b WGG, OGH RS0106158, RS0021233, RS0124630, RS0133641 | `vorabverzicht_lesarten`, `z2b_beispiele`, `z5_nie_ueber_kosten`, `vorweg_beispiele`, `z2_einigung_beispiele`

namespace AustrianLawLean.WGG.ErhaltungVerbesserung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.MRG.HauptUntermiete (mehrheit)

/-! ## § 14a Abs 1: Erhaltungspflicht und § 1096 ABGB -/

/-- § 14a Abs 1 Satz 1: Besteht die Pflicht zur Erhaltung? „nach Maßgabe der … Gegebenheiten und Möglichkeiten“ und nur bei Überlassung
    auf Grund eines Miet- oder Nutzungsvertrags: Erhaltung im ortsüblichen Standard oder Beseitigung erheblicher Gesundheitsgefahren.
    Ohne Überlassung sagt der Satz nichts.

    @key p14a/abs1/satz1 -/
def erhaltungspflicht (ueberlassung : Bool) (massgabe standardErhaltungNoetig erheblicheGefahr : Wertung) : Wertung :=
  if ueberlassung then Wertung.und massgabe (Wertung.oder standardErhaltungNoetig erheblicheGefahr) else .offen

/-- Lesarten zum Verhältnis von § 14a Abs 1 Satz 2 und der älteren Rechtsprechung zur Abdingbarkeit. -/
inductive LesartAbdingbarkeit where
  /-- Wortlaut: weitergehende Ansprüche nach § 1096 ABGB können im Vorhinein nicht abbedungen werden. -/
  | wortlaut
  /-- RS0106158, RS0021233: außerhalb der Arbeiten des Abs 2 ist § 1096 ABGB abdingbar. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 14a Abs 1 Satz 2 mit RS0106158: Ist ein vorheriger Verzicht (Überwälzung auf den Mieter) wirksam? Für Arbeiten des Abs 2 nicht; ergibt
    sich Gegenteiliges aus den Pflichten des § 8 Abs 1 MRG, sagt der Satz nichts; sonst Lesart.

    @key p14a/abs1/satz2 -/
def vorabverzichtWirksam (arbeitNachAbs2 gegenteilAusMieterpflicht : Bool) (l : Option LesartAbdingbarkeit) : Wertung :=
  if arbeitNachAbs2 then .nein
  else if gegenteilAusMieterpflicht then .offen
  else match l with
    | some .wortlaut => .nein
    | some .rechtsprechung => .ja
    | none => .offen

/-- RS0124630: Kein Anspruch auf Austausch der Therme, aber Mietzinsminderung nach § 1096 Abs 1 Satz 2 ABGB, wenn den Mieter keine
    Erneuerungspflicht trifft und er den Defekt der bei Übergabe funktionierenden Therme nicht verschuldet hat (zur früheren Fassung;
    hinreichende Bedingung). -/
def minderungNachRS0124630 (mieterErneuerungspflichtig verschuldet beiUebergabeFunktionierend : Bool) : Wertung :=
  if !mieterErneuerungspflichtig && !verschuldet && beiUebergabeFunktionierend then .ja else .offen

/-! ## § 14a Abs 2: Umfang der Erhaltung -/

/-- § 14a Abs 2: die Ziffern. -/
inductive Ziffer where
  | z1
  | z2
  | z2a
  | z2b
  | z3
  | z4
  | z5
  | z5a
  | z6
  | z7
  deriving DecidableEq, Repr

/-- § 14a Abs 2 Z 1: Arbeiten zur Erhaltung der allgemeinen Teile.

    @key p14a/abs2/satz1 p14a/abs2/z1 -/
def fallZ1 (allgemeinerTeil : Bool) (erforderlich : Wertung) : Wertung := Wertung.und (Wertung.ofBool allgemeinerTeil) erforderlich

/-- § 14a Abs 2 Z 2 Satz 1: Arbeiten, um einen zu vermietenden Gegenstand brauchbar zu übergeben; dazu zählt die erstmalige Herstellung
    eines Klosetts im Inneren, einer zeitgemäßen Badegelegenheit oder Wärmeversorgung.

    @key p14a/abs2/z2/satz1 -/
def fallZ2Uebergabe (zuVermieten : Bool) (brauchbarkeitErforderlich : Wertung) (erstmaligeHerstellung : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool zuVermieten) (Wertung.oder brauchbarkeitErforderlich (Wertung.ofBool erstmaligeHerstellung))

/-- § 14a Abs 2 Z 2 Satz 2: Umgestaltung einer funktionstüchtigen, „mindestens 25 Jahre alten“ Wärmeversorgungs- oder sanitären Anlage, die
    den Erfordernissen der Haushaltsführung dient und dem Stand der Technik entspricht. Ob sie dient, ist Wertung. Wird die Altersgrenze oder
    die Funktionstüchtigkeit verfehlt, ist der Fall nicht diesem Satz unterstellt.

    @key p14a/abs2/z2/satz2 -/
def fallZ2Erneuerung (zuVermieten funktionstuechtig : Bool) (errichtet stichtag : Datum) (dientInNormalerAusstattung : Wertung) : Wertung :=
  if zuVermieten && funktionstuechtig && Datum.le (Datum.plusJahre errichtet 25) stichtag then dientInNormalerAusstattung else .nein

/-- § 14a Abs 2 Z 2a: Arbeiten im Gegenstand zur Behebung ernster Schäden der Baulichkeit oder zur Beseitigung einer vom Gegenstand
    ausgehenden erheblichen Gesundheitsgefährdung.

    @key p14a/abs2/z2a -/
def fallZ2a (imGegenstand : Bool) (ernsterSchaden gefaehrdung erforderlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool imGegenstand) (Wertung.und (Wertung.oder ernsterSchaden gefaehrdung) erforderlich)

/-- § 14a Abs 2 Z 2b Satz 3 und 4: Art der Maßnahme. -/
inductive Massnahmenart where
  | beleuchtungsmittel
  | bagatellreparatur
  | malereiUndTapeten
  /-- Beseitigung normaler Abnützungen der sonstigen Innenflächen (etwa Bodenbelag, Verfliesung). -/
  | normaleAbnuetzungInnenflaechen
  | sonstige
  deriving DecidableEq, Repr

/-- § 14a Abs 2 Z 2b: die Lage. -/
structure Wohnungsarbeit where
  inWohnung : Bool
  waehrendMietverhaeltnis : Bool
  erforderlichFuerVereinbartenZustand : Wertung
  obliegtNach8Abs1MRGDemMieter : Wertung
  art : Massnahmenart
  brauchbarkeitWesentlichBeeintraechtigt : Wertung

/-- § 14a Abs 2 Z 2b: wem die Arbeit obliegt. -/
inductive Zustaendigkeit where
  | bauvereinigung
  | nichtBauvereinigung
  /-- Z 2b sagt für diesen Fall nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 14a Abs 2 Z 2b: zuerst die Ausschlüsse der Sätze 3, 2 und 4 („nur dann“), dann Satz 1. Feststehende Ausschlüsse schlagen offene
    Merkmale.

    @key p14a/abs2/z2b/satz1-4 -/
def fallZ2b (a : Wohnungsarbeit) : Zustaendigkeit :=
  if !a.inWohnung || !a.waehrendMietverhaeltnis then .nichtGeregelt
  else if a.art == .beleuchtungsmittel || a.art == .bagatellreparatur || a.art == .malereiUndTapeten then .nichtBauvereinigung
  else if a.obliegtNach8Abs1MRGDemMieter == .ja then .nichtBauvereinigung
  else if a.art == .normaleAbnuetzungInnenflaechen && a.brauchbarkeitWesentlichBeeintraechtigt == .nein then .nichtBauvereinigung
  else
    let kern := Wertung.und a.erforderlichFuerVereinbartenZustand (Wertung.nicht a.obliegtNach8Abs1MRGDemMieter)
    let voll := if a.art == .normaleAbnuetzungInnenflaechen then Wertung.und kern a.brauchbarkeitWesentlichBeeintraechtigt else kern
    match voll with
    | .ja => .bauvereinigung
    | .offen => .offen
    | .nein => .nichtGeregelt

/-- RS0133641: Bagatellreparatur „nur dann“, wenn (a) keine besondere Ausbildung oder Fertigkeit nötig ist oder (b) ein durchschnittlicher
    Mieter sie selbst vornehmen kann und der Aufwand gering ist: notwendige Bedingung, daher sonst offen. -/
def bagatellreparaturMoeglich (keineFachkenntnis selbstDurchfuehrbar aufwandGering : Wertung) : Wertung :=
  if Wertung.oder keineFachkenntnis (Wertung.und selbstDurchfuehrbar aufwandGering) = .nein then .nein else .offen

/-- § 14a Abs 2 Z 3: Ergebnis zum Betrieb bestehender gemeinsamer Anlagen. -/
inductive Anlagenfolge where
  | erhalten
  | durchNeueErsetzen
  /-- Alle verzichten auf die Benützung: Die Arbeiten sind keine Erhaltung nach Z 3. -/
  | verzichtet
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 14a Abs 2 Z 3: Arbeiten zum Betrieb bestehender gemeinsamer Anlagen, außer alle verzichten für die gesamte Vertragsdauer; ist die
    Erhaltung wirtschaftlich nicht vertretbar, ist eine vergleichbare neue Anlage zu errichten.

    @key p14a/abs2/z3 -/
def fallZ3 (zurAufrechterhaltungErforderlich : Wertung) (alleVerzichtenFuerGesamteDauer : Bool)
    (erhaltungNichtVertretbar : Wertung) : Anlagenfolge :=
  if alleVerzichtenFuerGesamteDauer then .verzichtet
  else match zurAufrechterhaltungErforderlich with
    | .nein => .nichtGeregelt
    | .offen => .offen
    | .ja =>
      match erhaltungNichtVertretbar with
      | .ja => .durchNeueErsetzen
      | .nein => .erhalten
      | .offen => .offen

/-- § 14a Abs 2 Z 4: Neueinführungen oder Umgestaltungen kraft öffentlich-rechtlicher Verpflichtung.

    @key p14a/abs2/z4 -/
def fallZ4 (kraftOeffentlicherVerpflichtung neueinfuehrungOderUmgestaltung : Bool) : Wertung :=
  Wertung.ofBool (kraftOeffentlicherVerpflichtung && neueinfuehrungOderUmgestaltung)

/-- § 14a Abs 2 Z 5: die zwei Arten: „technisch geeigneten Gemeinschaftseinrichtungen“ oder die der Senkung des Energieverbrauchs sonst
    dienende Ausgestaltung der Baulichkeit, von Teilen oder einzelnen Mietgegenständen. -/
inductive Energieart where
  | gemeinschaftseinrichtung
  | sonstigeAusgestaltung
  deriving DecidableEq, Repr

/-- § 14a Abs 2 Z 5: die Energiemaßnahme. -/
structure Energiemassnahme where
  nach23 : Wertung
  art : Energieart
  /-- Nur bei Gemeinschaftseinrichtungen verlangt. -/
  technischGeeignet : Wertung
  /-- Maßnahme zur Senkung des Energieverbrauchs (dann zählen auch die Einsparungen). -/
  senktVerbrauch : Bool
  kostenCent : Nat
  /-- Kostenteil in wirtschaftlich vernünftigem Verhältnis zum Erhaltungszustand (Cent; `none`: nicht beurteilt). -/
  vertretbarZustandCent : Option Nat
  /-- Kostenteil in vernünftigem Verhältnis zu den erwarteten Einsparungen. -/
  vertretbarEinsparungCent : Option Nat

/-- § 14a Abs 2 Z 5: „wenn und insoweit“: der Kostenteil in Cent, der unter Z 5 fällt (`none`: nicht beurteilbar).

    @key p14a/abs2/z5 -/
def anteilZ5 (m : Energiemassnahme) : Option Nat :=
  match Wertung.und m.nach23 (if m.art = .gemeinschaftseinrichtung then m.technischGeeignet else .ja) with
  | .nein => some 0
  | .offen => none
  | .ja =>
    m.vertretbarZustandCent.bind fun z =>
      if m.senktVerbrauch then m.vertretbarEinsparungCent.map fun e => min m.kostenCent (min z e)
      else some (min m.kostenCent z)

/-- § 14a Abs 2 Z 5a: Leitungsinfrastruktur für Ladepunkte, „sofern“ die Kosten in vernünftigem Verhältnis stehen (ganz oder gar nicht).

    @key p14a/abs2/z5a -/
def fallZ5a (nach23 kostenVerhaeltnis : Wertung) : Wertung := Wertung.und nach23 kostenVerhaeltnis

/-- § 14a Abs 2 Z 6: Installation und Miete von Messvorrichtungen bei zulässiger Vereinbarung nach § 16 Abs 7.

    @key p14a/abs2/z6 -/
def fallZ6 (vereinbarungNach16Abs7Zulaessig technischGeeignet : Wertung) : Wertung :=
  Wertung.und vereinbarungNach16Abs7Zulaessig technischGeeignet

/-- § 14a Abs 2 Z 7: behinderten-, kinder- oder altengerechte Maßnahmen an allgemeinen Teilen bei öffentlicher Förderung und unter Bedachtnahme
    auf Betriebs- und Instandhaltungskosten.

    @key p14a/abs2/z7 -/
def fallZ7 (gefoerdert gerecht allgemeinerTeil : Bool) (bedachtnahmeAufKosten : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (gefoerdert && gerecht && allgemeinerTeil)) bedachtnahmeAufKosten

/-! ## § 14a Abs 3: Deckung und vorweg durchzuführende Arbeiten -/

/-- § 14a Abs 3 Satz 1 und 2: der nicht durch Beiträge und Einnahmen gedeckte Teil der Kosten; dafür gilt § 14 Abs 2 bis 5.

    @key p14a/abs3/satz1 p14a/abs3/satz2 -/
def ungedeckteKosten (kostenCent beitraegeCent einnahmenCent : Nat) : Nat := kostenCent - (beitraegeCent + einnahmenCent)

/-- § 14a Abs 3 Satz 2: Reichen die Beträge nicht aus, gilt § 14 Abs 2 bis 5. -/
def abs2bis5Anwendbar (kostenCent beitraegeCent einnahmenCent : Nat) : Bool := 0 < ungedeckteKosten kostenCent beitraegeCent einnahmenCent

/-- § 14a Abs 3 Satz 3: die genannten Anlagen. -/
inductive Anlagenart where
  | wasserleitung
  | lichtleitung
  | gasleitung
  | beheizung
  | kanalisation
  | sanitaer
  | andere
  deriving DecidableEq, Repr

/-- § 14a Abs 3 Satz 3: eine Arbeit. -/
structure Vorwegarbeit where
  oeffentlichRechtlicherAuftrag : Bool
  /-- Behebung eines die Sicherheit von Personen oder Sachen gefährdenden Baugebrechens. -/
  sicherheitsgefaehrdendesBaugebrechen : Wertung
  /-- Zur Aufrechterhaltung des Betriebes dieser bestehenden Anlage erforderlich (`none`: nicht dafür). -/
  betriebsanlage : Option Anlagenart

/-- § 14a Abs 3 Satz 3: vorweg durchzuführen: Auftrag, sicherheitsgefährdendes Baugebrechen oder Betrieb einer genannten Anlage
    (Personenaufzüge und Waschküchen sind nicht genannt).

    @key p14a/abs3/satz3 -/
def vorweg (a : Vorwegarbeit) : Wertung :=
  Wertung.oder (Wertung.ofBool a.oeffentlichRechtlicherAuftrag)
    (Wertung.oder a.sicherheitsgefaehrdendesBaugebrechen (Wertung.ofBool (a.betriebsanlage.any (· != .andere))))

/-! ## § 14b: Nützliche Verbesserungen -/

/-- § 14b: Gegenstand der Verbesserung. -/
inductive Verbesserungsziel where
  | baulichkeit
  | einzelnerGegenstand
  deriving DecidableEq, Repr

/-- § 14b Abs 1: Pflicht dem Grunde nach: „nach Maßgabe der … Gegebenheiten“ und soweit nach dem Erhaltungszustand zweckmäßig.

    @key p14b/abs1 -/
def verbesserungspflicht (massgabe zweckmaessig : Wertung) : Wertung := Wertung.und massgabe zweckmaessig

/-- § 14b Abs 1 Halbsatz 2: Verbesserungen der Baulichkeit haben Vorrang vor denen einzelner Gegenstände. -/
def hatVorrang (a b : Verbesserungsziel) : Bool := a == .baulichkeit && b == .einzelnerGegenstand

/-- § 14b Abs 2: die Lage. -/
structure Verbesserungslage where
  ziel : Verbesserungsziel
  erhaltungNichtErforderlich : Bool
  erhaltungInEinemZugGesichert : Bool
  einigungSchriftlich : Bool
  zustimmendeObjekte : Nat
  vermieteteObjekteBeiVereinbarung : Nat
  uebrigeFinanziellNichtBelastet : Bool
  uebrigeNichtUebermaessigBeeintraechtigt : Wertung

/-- § 14b Abs 2 Z 1: keine Erhaltungsarbeiten nötig oder in einem Zug gesichert. -/
def abs2Z1 (l : Verbesserungslage) : Bool := l.erhaltungNichtErforderlich || l.erhaltungInEinemZugGesichert

/-- § 14b Abs 2 Z 2: schriftliche Einigung der Bauvereinigung mit der Mehrheit nach der Anzahl der vermieteten Objekte und Schutz der übrigen.
    Die Mehrheit rechnet wie im MRG (`MRG.HauptUntermiete.mehrheit`).

    @key p14b/abs2/z2 -/
def abs2Z2 (l : Verbesserungslage) : Wertung :=
  Wertung.und
    (Wertung.ofBool (mehrheit l.zustimmendeObjekte l.vermieteteObjekteBeiVereinbarung && l.einigungSchriftlich && l.uebrigeFinanziellNichtBelastet))
    l.uebrigeNichtUebermaessigBeeintraechtigt

/-- § 14b Abs 2: Ergebnis. -/
inductive Durchfuehrungspflicht where
  | durchzufuehren
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 14b Abs 2 (‚sind … durchzuführen, wenn‘): hinreichend; die Grundvoraussetzungen des Abs 1 gelten mit. Für Verbesserungen einzelner
    Gegenstände sagt Abs 2 nichts.

    @key p14b/abs2/satz1 p14b/abs2/z1 -/
def durchfuehrungspflicht (grundpflicht : Wertung) (l : Verbesserungslage) : Durchfuehrungspflicht :=
  if l.ziel == .einzelnerGegenstand then .nichtGeregelt
  else match Wertung.und grundpflicht (Wertung.oder (Wertung.ofBool (abs2Z1 l)) (abs2Z2 l)) with
    | .ja => .durchzufuehren
    | .offen => .offen
    | .nein => .nichtGeregelt

/-- § 14b Abs 2 Z 2 („wenn und soweit“): der Kostenumfang in Cent, für den die Pflicht nach `durchfuehrungspflicht` besteht (`none`: sie
    steht nicht fest, etwa bei einzelnen Gegenständen oder offener Grundpflicht).

    @key p14b/abs2/z2 -/
def pflichtumfang (grundpflicht : Wertung) (l : Verbesserungslage) (kostenCent vereinbarterUmfangCent : Nat) : Option Nat :=
  if durchfuehrungspflicht grundpflicht l != .durchzufuehren then none
  else if abs2Z1 l then some kostenCent
  else some (min kostenCent vereinbarterUmfangCent)

/-- § 14b Abs 3: Verbesserungen im Inneren brauchen die Zustimmung des Nutzers; für andere sagt der Absatz nichts.

    @key p14b/abs3 -/
def zustimmungDesNutzers (imInneren : Bool) : Wertung := if imInneren then .ja else .offen

/-! ## Sätze -/

/-- § 14a Abs 1 Satz 1: erst Überlassung, dann Maßgabe; Gefahr oder Standard. -/
theorem erhaltungspflicht_beispiele :
    erhaltungspflicht true .ja .ja .nein = .ja ∧ erhaltungspflicht true .ja .nein .ja = .ja ∧ erhaltungspflicht true .nein .ja .ja = .nein ∧
    erhaltungspflicht true .ja .nein .nein = .nein ∧ erhaltungspflicht false .ja .ja .ja = .offen := by decide

/-- Vorheriger Verzicht: für Arbeiten des Abs 2 nie; sonst entscheidet die Lesart. -/
theorem vorabverzicht_lesarten :
    (∀ g l, vorabverzichtWirksam true g l = .nein) ∧ vorabverzichtWirksam false false (some .wortlaut) = .nein ∧
    vorabverzichtWirksam false false (some .rechtsprechung) = .ja ∧ vorabverzichtWirksam false false none = .offen ∧
    vorabverzichtWirksam false true (some .rechtsprechung) = .offen := by
  refine ⟨fun g l => rfl, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Minderung nach RS0124630 nur unter allen drei Merkmalen; sonst sagt der Rechtssatz nichts. -/
theorem minderung_therme_beispiele :
    minderungNachRS0124630 false false true = .ja ∧ minderungNachRS0124630 true false true = .offen ∧
    minderungNachRS0124630 false true true = .offen ∧ minderungNachRS0124630 false false false = .offen := by decide

/-- Z 1, Z 2 Satz 1, Z 2a, Z 4, Z 5a, Z 6 und Z 7: jedes Merkmal. -/
theorem ziffern14a_beispiele :
    fallZ1 true .ja = .ja ∧ fallZ1 false .ja = .nein ∧ fallZ1 true .offen = .offen ∧
    fallZ2Uebergabe true .nein true = .ja ∧ fallZ2Uebergabe true .ja false = .ja ∧ fallZ2Uebergabe false .ja true = .nein ∧
    fallZ2Uebergabe true .nein false = .nein ∧
    fallZ2a true .ja .nein .ja = .ja ∧ fallZ2a true .nein .ja .ja = .ja ∧ fallZ2a false .ja .ja .ja = .nein ∧ fallZ2a true .nein .nein .ja = .nein ∧
    fallZ4 true true = .ja ∧ fallZ4 false true = .nein ∧ fallZ4 true false = .nein ∧
    fallZ5a .ja .ja = .ja ∧ fallZ5a .ja .nein = .nein ∧ fallZ5a .nein .ja = .nein ∧
    fallZ6 .ja .ja = .ja ∧ fallZ6 .nein .ja = .nein ∧ fallZ6 .ja .nein = .nein ∧
    fallZ7 true true true .ja = .ja ∧ fallZ7 false true true .ja = .nein ∧ fallZ7 true false true .ja = .nein ∧
    fallZ7 true true false .ja = .nein ∧ fallZ7 true true true .offen = .offen := by decide

/-- Die 25-Jahres-Grenze beidseitig: am Jahrestag erfasst, am Tag davor nicht; defekte Anlagen fallen nicht unter diesen Satz. -/
theorem alter_25_jahre :
    fallZ2Erneuerung true true ⟨2000, 6, 15⟩ ⟨2025, 6, 15⟩ .ja = .ja ∧
    fallZ2Erneuerung true true ⟨2000, 6, 15⟩ ⟨2025, 6, 14⟩ .ja = .nein ∧
    fallZ2Erneuerung true false ⟨2000, 6, 15⟩ ⟨2025, 6, 15⟩ .ja = .nein ∧
    fallZ2Erneuerung false true ⟨2000, 6, 15⟩ ⟨2025, 6, 15⟩ .ja = .nein ∧
    fallZ2Erneuerung true true ⟨2000, 6, 15⟩ ⟨2025, 6, 15⟩ .offen = .offen := by decide +kernel

/-- Beispiel einer Reparatur, die der Bauvereinigung obliegt. -/
def beispielArbeit : Wohnungsarbeit :=
  { inWohnung := true, waehrendMietverhaeltnis := true, erforderlichFuerVereinbartenZustand := .ja, obliegtNach8Abs1MRGDemMieter := .nein,
    art := .sonstige, brauchbarkeitWesentlichBeeintraechtigt := .nein }

/-- Z 2b: die vier Sätze einzeln. -/
theorem z2b_beispiele :
    fallZ2b beispielArbeit = .bauvereinigung ∧
    fallZ2b { beispielArbeit with inWohnung := false } = .nichtGeregelt ∧
    fallZ2b { beispielArbeit with waehrendMietverhaeltnis := false } = .nichtGeregelt ∧
    fallZ2b { beispielArbeit with art := .beleuchtungsmittel } = .nichtBauvereinigung ∧
    fallZ2b { beispielArbeit with art := .bagatellreparatur } = .nichtBauvereinigung ∧
    fallZ2b { beispielArbeit with art := .malereiUndTapeten } = .nichtBauvereinigung ∧
    fallZ2b { beispielArbeit with obliegtNach8Abs1MRGDemMieter := .ja } = .nichtBauvereinigung ∧
    fallZ2b { beispielArbeit with obliegtNach8Abs1MRGDemMieter := .offen } = .offen ∧
    fallZ2b { beispielArbeit with art := .normaleAbnuetzungInnenflaechen } = .nichtBauvereinigung ∧
    fallZ2b { beispielArbeit with art := .normaleAbnuetzungInnenflaechen, brauchbarkeitWesentlichBeeintraechtigt := .ja } = .bauvereinigung ∧
    fallZ2b { beispielArbeit with art := .normaleAbnuetzungInnenflaechen, brauchbarkeitWesentlichBeeintraechtigt := .offen } = .offen ∧
    fallZ2b { beispielArbeit with erforderlichFuerVereinbartenZustand := .nein } = .nichtGeregelt ∧
    fallZ2b { beispielArbeit with erforderlichFuerVereinbartenZustand := .offen } = .offen := by decide

/-- Bagatellreparatur: beide Alternativen verneint schließt aus, sonst offen. -/
theorem bagatell_beispiele :
    bagatellreparaturMoeglich .nein .nein .ja = .nein ∧ bagatellreparaturMoeglich .nein .ja .nein = .nein ∧
    bagatellreparaturMoeglich .nein .ja .ja = .offen ∧ bagatellreparaturMoeglich .ja .nein .nein = .offen ∧
    bagatellreparaturMoeglich .offen .nein .nein = .offen := by decide

/-- Z 3: Verzicht schlägt alles, sonst erhalten oder ersetzen. -/
theorem anlage14a_z3_beispiele :
    (∀ e n, fallZ3 e true n = .verzichtet) ∧ fallZ3 .ja false .nein = .erhalten ∧ fallZ3 .ja false .ja = .durchNeueErsetzen ∧
    fallZ3 .ja false .offen = .offen ∧ fallZ3 .offen false .nein = .offen ∧ fallZ3 .nein false .ja = .nichtGeregelt := by
  refine ⟨fun _ _ => rfl, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Beispiel einer Verbrauchssenkung um 1.000 Cent Kosten. -/
def beispielEnergie : Energiemassnahme :=
  { nach23 := .ja, art := .gemeinschaftseinrichtung, technischGeeignet := .ja, senktVerbrauch := true, kostenCent := 1000,
    vertretbarZustandCent := some 800, vertretbarEinsparungCent := some 500 }

/-- „insoweit“: der engere Maßstab begrenzt; ohne Senkung zählen die Einsparungen nicht. -/
theorem z5_teilbetraege :
    anteilZ5 beispielEnergie = some 500 ∧ anteilZ5 { beispielEnergie with senktVerbrauch := false } = some 800 ∧
    anteilZ5 { beispielEnergie with vertretbarZustandCent := some 2000, vertretbarEinsparungCent := some 3000 } = some 1000 ∧
    anteilZ5 { beispielEnergie with vertretbarEinsparungCent := none } = none ∧
    anteilZ5 { beispielEnergie with vertretbarZustandCent := none } = none ∧
    anteilZ5 { beispielEnergie with nach23 := .nein } = some 0 ∧ anteilZ5 { beispielEnergie with technischGeeignet := .offen } = none ∧
    anteilZ5 { beispielEnergie with technischGeeignet := .nein } = some 0 ∧
    anteilZ5 { beispielEnergie with art := .sonstigeAusgestaltung, technischGeeignet := .nein } = some 500 := by decide

/-- Der Anteil übersteigt nie die Kosten. -/
theorem z5_nie_ueber_kosten (m : Energiemassnahme) (a : Nat) (h : anteilZ5 m = some a) : a ≤ m.kostenCent := by
  unfold anteilZ5 at h
  split at h
  · cases h; exact Nat.zero_le _
  · cases h
  · cases hz : m.vertretbarZustandCent with
    | none => simp [hz] at h
    | some z =>
      simp [hz] at h
      split at h
      · cases he : m.vertretbarEinsparungCent with
        | none => simp [he] at h
        | some e =>
          simp [he] at h
          omega
      · cases h; omega

/-- Deckung: ein Cent ungedeckt löst § 14 Abs 2 bis 5 aus. -/
theorem deckung_grenze :
    abs2bis5Anwendbar 100 60 40 = false ∧ abs2bis5Anwendbar 101 60 40 = true ∧ ungedeckteKosten 150 60 40 = 50 ∧
    ungedeckteKosten 80 60 40 = 0 := by decide

/-- Beispiel einer nicht vorrangigen Arbeit. -/
def beispielVorweg : Vorwegarbeit := { oeffentlichRechtlicherAuftrag := false, sicherheitsgefaehrdendesBaugebrechen := .nein, betriebsanlage := none }

/-- Vorweg: jeder Grund allein; eine andere Anlage zählt nicht. -/
theorem vorweg_beispiele :
    vorweg beispielVorweg = .nein ∧ vorweg { beispielVorweg with oeffentlichRechtlicherAuftrag := true } = .ja ∧
    vorweg { beispielVorweg with sicherheitsgefaehrdendesBaugebrechen := .ja } = .ja ∧
    vorweg { beispielVorweg with sicherheitsgefaehrdendesBaugebrechen := .offen } = .offen ∧
    vorweg { beispielVorweg with betriebsanlage := some .wasserleitung } = .ja ∧
    vorweg { beispielVorweg with betriebsanlage := some .sanitaer } = .ja ∧
    vorweg { beispielVorweg with betriebsanlage := some .andere } = .nein := by decide

/-- Beispiel: Erhaltungsarbeiten sind nötig und nicht gesichert, die Mehrheit ist sich einig. -/
def beispielVerbesserung : Verbesserungslage :=
  { ziel := .baulichkeit, erhaltungNichtErforderlich := false, erhaltungInEinemZugGesichert := false, einigungSchriftlich := true,
    zustimmendeObjekte := 6, vermieteteObjekteBeiVereinbarung := 10, uebrigeFinanziellNichtBelastet := true,
    uebrigeNichtUebermaessigBeeintraechtigt := .ja }

/-- Die Mehrheit beidseitig, Schriftform, Schutz der übrigen. -/
theorem z2_einigung_beispiele :
    abs2Z2 beispielVerbesserung = .ja ∧ abs2Z2 { beispielVerbesserung with zustimmendeObjekte := 5 } = .nein ∧
    abs2Z2 { beispielVerbesserung with einigungSchriftlich := false } = .nein ∧
    abs2Z2 { beispielVerbesserung with uebrigeFinanziellNichtBelastet := false } = .nein ∧
    abs2Z2 { beispielVerbesserung with uebrigeNichtUebermaessigBeeintraechtigt := .offen } = .offen := by decide

/-- Z 1 genügt ohne Einigung; fehlen beide, sagt Abs 2 nichts; einzelne Gegenstände regelt er nicht. -/
theorem verbesserung_durchfuehrung_beispiele :
    durchfuehrungspflicht .ja beispielVerbesserung = .durchzufuehren ∧
    durchfuehrungspflicht .ja { beispielVerbesserung with zustimmendeObjekte := 0, erhaltungInEinemZugGesichert := true } = .durchzufuehren ∧
    durchfuehrungspflicht .ja { beispielVerbesserung with zustimmendeObjekte := 0 } = .nichtGeregelt ∧
    durchfuehrungspflicht .nein beispielVerbesserung = .nichtGeregelt ∧
    durchfuehrungspflicht .offen beispielVerbesserung = .offen ∧
    durchfuehrungspflicht .ja { beispielVerbesserung with ziel := .einzelnerGegenstand } = .nichtGeregelt ∧
    verbesserungspflicht .ja .ja = .ja ∧ verbesserungspflicht .ja .nein = .nein ∧ verbesserungspflicht .nein .ja = .nein := by decide

/-- „soweit“: nur der vereinbarte Teil; nach Z 1 alles. -/
theorem pflichtumfang_beispiele :
    pflichtumfang .ja beispielVerbesserung 1000 400 = some 400 ∧ pflichtumfang .ja beispielVerbesserung 1000 2000 = some 1000 ∧
    pflichtumfang .ja { beispielVerbesserung with erhaltungNichtErforderlich := true } 1000 400 = some 1000 ∧
    pflichtumfang .ja { beispielVerbesserung with zustimmendeObjekte := 5 } 1000 400 = none ∧
    pflichtumfang .offen beispielVerbesserung 1000 400 = none ∧ pflichtumfang .nein beispielVerbesserung 1000 400 = none ∧
    pflichtumfang .ja { beispielVerbesserung with ziel := .einzelnerGegenstand } 1000 400 = none ∧
    zustimmungDesNutzers true = .ja ∧ zustimmungDesNutzers false = .offen ∧
    hatVorrang .baulichkeit .einzelnerGegenstand = true ∧ hatVorrang .einzelnerGegenstand .baulichkeit = false ∧
    hatVorrang .baulichkeit .baulichkeit = false := by decide

end AustrianLawLean.WGG.ErhaltungVerbesserung
