import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.AussStrG.Rechtskraft
import AustrianLawLean.AussStrG.Verhandlung
import AustrianLawLean.AussStrG.Vertretung

/-!
# Eheangelegenheiten (§§ 93 bis 96 AußStrG)

Vertretung, Parteien, Zurücknahme des Antrags auf einvernehmliche Scheidung, Tod eines Ehegatten, Beratung und Scheidungsfolgen, Verzicht, Scheidungsbeschluss. **Ab wann:**
seit 1. Jänner 2005 (§ 199), mit Übergangsregeln: § 93 Abs 1 Satz 2 nur bei Scheidungsanträgen nach 2004 (§ 204 Abs 2), § 95 Abs 2 nur bei Verzichtserklärungen nach 2004
(§ 204 Abs 3), § 93 Abs 4 seit 1. September 2024 (§ 207r), § 95 Abs 1 bei Anträgen ab 1. Jänner 2010 (§ 207e), § 95 Abs 1a seit 1. Februar 2013 (§ 207i Abs 3), § 95 Abs 2
Satz 1 seit 14. Juli 2023 (§ 207q), § 95 Abs 3 im heutigen Wortlaut seit 1. Jänner 2020. Die Voraussetzungen der Scheidung rechnet `EheG.Scheidung`, die Aufteilung
`EheG.Aufteilung`; Rechtskraft `AussStrG.Rechtskraft` (§§ 42, 43).

**Eingetragene Partner:** Nach § 43 Abs 1 Z 2 EPG sind „§§ 93 bis 98 und 99 Außerstreitgesetz“ auf eingetragene Partner, Partnersachen oder Partnerangelegenheiten sinngemäß anzuwenden. Die Funktionen
dieses Moduls werden dafür mit den entsprechenden Angaben aufgerufen (Partner als Ehegatten, die einvernehmliche Auflösung als Scheidung im Einvernehmen); eine eigene Eingabe gibt es nicht.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 93 (`NOR40263293`), § 94 (`NOR40046722`), § 95 (`NOR40254139`),
§ 96 (`NOR40046724`). Vorfassungen, Absatz für Absatz verglichen: § 93 (`NOR40046721`, ohne Abs 4), § 95 (`NOR40046723`, `NOR40108865`, `NOR40147049`, `NOR40214646`).

EPG: Fassung RIS 23. Dezember 2026, Gesetzesnummer `20006586`: § 43 (`NOR40233249`).

Zitate:
* **§ 93 AußStrG:**
  * § 93 Abs 1 Satz 1: „In Verfahren über die Scheidung im Einvernehmen, über die Abgeltung der Mitwirkung eines Ehegatten im Erwerb des anderen sowie über die Aufteilung des ehelichen Gebrauchsvermögens und der ehelichen Ersparnisse (Eheangelegenheiten) können sich die Parteien nur durch einen Rechtsanwalt vertreten lassen.“
  * § 93 Abs 1 Satz 2: „Die Vertretung beider Parteien durch denselben Rechtsanwalt ist unzulässig.“
  * § 93 Abs 2: „Im Verfahren über die Scheidung im Einvernehmen sind nur die Ehegatten Parteien.“
  * § 93 Abs 3: „In das Verfahren nach § 98 EheG ist der Kreditgeber tunlichst erst durch die Zustellung der Entscheidung erster Instanz einzubeziehen.“
  * § 93 Abs 4: „Ist ein Recht an einer bücherlich zu übertragenden Sache Gegenstand einer Vereinbarung über die Scheidungsfolgen oder einer Entscheidung in Eheangelegenheiten, so ist für die Eintragung im Grundbuch von Amts wegen eine gesonderte Ausfertigung über diese Vereinbarung über die Scheidungsfolgen oder über diese Entscheidung in Eheangelegenheiten herzustellen.“
* **§ 94 AußStrG:**
  * § 94 Abs 1: „In Eheangelegenheiten ist mündlich zu verhandeln.“
  * § 94 Abs 2: „Erscheint im Verfahren über die Scheidung im Einvernehmen ein Antragsteller zur mündlichen Verhandlung nicht, so ist der Antrag von Amts wegen als zurückgenommen zu erklären.“
  * § 94 Abs 3 Satz 1: „Den Antrag auf Scheidung im Einvernehmen kann jeder Ehegatte bis zum Eintritt der Rechtskraft des Scheidungsbeschlusses (§ 43) zurücknehmen.“
  * § 94 Abs 3 Satz 2: „Die Zurücknahme des Antrags hat die Folge, dass ein schon ergangener Scheidungsbeschluss wirkungslos wird; dies hat das Gericht erster Instanz mit Beschluss festzustellen.“
  * § 94 Abs 3 Satz 3: „Gleiches gilt, wenn ein Ehegatte vor Eintritt der Rechtskraft des Scheidungsbeschlusses stirbt.“
* **§ 95 AußStrG:**
  * § 95 Abs 1 Satz 1: „Ist eine Partei im Verfahren über die Scheidung im Einvernehmen nicht durch einen Rechtsanwalt vertreten und hat sie keine Beratung über die gesamten Scheidungsfolgen, einschließlich der sozialversicherungsrechtlichen Folgen und der Voraussetzungen eines Ausspruchs über die Haftung für Kredite, in Anspruch genommen, so hat das Gericht auf entsprechende Beratungsangebote und allgemein auf die Nachteile hinzuweisen, die durch ungenügende Kenntnisse über diese Folgen entstehen können.“
  * § 95 Abs 1 Satz 2: „Der Partei ist Gelegenheit zur Einholung einer Beratung zu geben.“
  * § 95 Abs 1 Satz 3: „Eine neuerliche Erstreckung aus diesem Grund ist unzulässig.“
  * § 95 Abs 1 Satz 4: „Das Gericht hat die nächste Verhandlung für einen Termin tunlichst innerhalb von sechs Wochen anzuberaumen.“
  * § 95 Abs 1a: „Vor Abschluss oder Vorlage einer Regelung der Scheidungsfolgen bei Gericht haben die Parteien zu bescheinigen, dass sie sich über die spezifischen aus der Scheidung resultierenden Bedürfnisse ihrer minderjährigen Kinder bei einer geeigneten Person oder Einrichtung haben beraten lassen.“
  * § 95 Abs 2 Satz 1: „Legen die Ehegatten keine Vereinbarung vor, mit der sie die Scheidungsfolgen regeln, so hat sie das Gericht zur Schließung einer solchen anzuleiten; § 30 Abs. 2 ist anzuwenden.“
  * § 95 Abs 2 Satz 2: „Solange die Vereinbarung über die Scheidungsfolgen nicht schriftlich vorliegt, ist ein Verzicht auf die Zurücknahme des Scheidungsantrags oder auf Rechtsmittel gegen den Beschluss auf Ehescheidung wirkungslos.“
  * § 95 Abs 3 Satz 1: „Verliert ein Ehegatte durch die Scheidung offenbar den Schutz der gesetzlichen Krankenversicherung, so hat das Gericht, sofern dieser Ehegatte zustimmt und seine Sozialversicherungsnummer mitteilt, nach Rechtskraft des Beschlusses auf Scheidung den zuständigen Krankenversicherungsträger im Weg des Dachverbandes der Sozialversicherungsträger automationsunterstützt zu verständigen.“
  * § 95 Abs 3 Satz 2: „Die Verständigung hat Vor- und Familiennamen, Tag der Geburt, Anschrift sowie die Sozialversicherungsnummer des Ehegatten zu enthalten.“
  * § 95 Abs 3 Satz 3: „Der Versicherungsträger hat dem Ehegatten Informationen über die sozialversicherungsrechtlichen Folgen der Eheauflösung und die Möglichkeit der Fortsetzung des Versicherungsschutzes zu übermitteln.“
* **§ 43 EPG:**
  * § 43 Abs 1 Z 2: „§§ 93 bis 98 und 99 Außerstreitgesetz, BGBl. I Nr. 111/2003;“
* **§ 96 AußStrG:**
  * § 96 Abs 1 Satz 1: „Der Beschluss auf Scheidung hat zu enthalten:“
  * § 96 Abs 1 Z 1: „Vor- und Familiennamen, Tag und Ort der Geburt, Staatsangehörigkeit, Beruf und Wohnort der Ehegatten;“
  * § 96 Abs 1 Z 2: „den Tag der Eheschließung und die Behörde, vor der die Ehe geschlossen worden ist, samt einem Hinweis auf die diesbezügliche Eintragung im Ehebuch;“
  * § 96 Abs 1 Z 3: „auf Antrag einer Partei sonstige Angaben, die zur vollständigen Erfassung der Ehescheidung durch ausländische Personenstandsbehörden erforderlich sind.“
  * § 96 Abs 2: „Der Beschluss ist zu begründen.“
  * § 96 Abs 3: „Der Scheidungsausspruch hat die Wirkung, dass die Ehe mit Eintritt der Rechtskraft des Beschlusses aufgelöst ist.“
  * § 96 Abs 4: „Haben die Ehegatten einen Ausspruch nach § 98 EheG beantragt, so ist dieser tunlichst mit dem Beschluss auf Scheidung zu verbinden.“
  * § 96 Abs 5: „Auf Antrag ist den Parteien eine Ausfertigung des Beschlusses auf Scheidung ohne Begründung und ohne Ausspruch nach Abs. 4 auszustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz je Paragraf bis 50 Treffer, mit Text: § 93: 5, § 94: 12, § 95: 13, § 96: 0 Treffer; VfGH: keine Aufhebung der §§ 93 bis 96 gefunden.
Die meisten Treffer zu §§ 93 und 95 betreffen das Inventar des AußStrG 1854. Entscheidungstext: 1 Ob 72/19y (§ 95 Abs 1a, 2; Volltextstelle gelesen).
* § 94 Abs 3, OGH **RS0121724** (`ECLI:AT:OGH0002:2007:RS0121724`, 2Ob181/06s; 2Ob70/09x; 2009-04-29): »Auch nach § 94 Abs 3 AußStrG nF ist eine Zurücknahme des Scheidungsantrags nur bis zur formellen Rechtskraft des Scheidungsbeschlusses möglich, das Eheband selbst bleibt aber bis zum Zeitpunkt der Zustellung des Scheidungsbeschlusses - somit bis zu dem erst durch diesen Zustellakt bewirkten Eintritt der materiellen Rechtskraft - aufrecht. Wird nach Verkündung des Scheidungsbeschlusses ein Verzicht auf Rechtsmittel und auf Zurückziehung des Scheidungsantrags erklärt, ist eine Zurücknahme des Ehescheidungsantrags nicht mehr möglich.« Einordnung: im Modell berücksichtigt in `zuruecknahme94`: ein wirksamer Verzicht auf Rechtsmittel und Zurückziehung schließt die Zurücknahme aus.
* § 94 Abs 3 Satz 3, OGH **RS0041706** (`ECLI:AT:OGH0002:1954:RS0041706`, 1Ob408/54; 3Ob371/54; 2Ob362/54; 2007-02-13): »Wenn im Ehescheidungsverfahren eine Partei nach der Verkündung des Scheidungsurteiles und nach dem im Anschluß daran von den Parteien erklärten Rechtsmittelverzicht, aber vor der Zustellung der Urteilsausfertigungen stirbt, ist das Scheidungsurteil wirkungslos geworden.« Einordnung: im Modell berücksichtigt in `wirkungslosBeiTod94`: der Tod vor der (Zustellungs-)Rechtskraft macht den Beschluss wirkungslos; der Verzicht ersetzt die Zustellung nicht.
* § 94 Abs 3 Satz 2, OGH **RS0008469** (`ECLI:AT:OGH0002:1984:RS0008469`, 2Ob548/84; 6Ob80/06t; 2006-05-24): »Die Wirkungslosigkeit des Scheidungsbeschlusses tritt bei Zurücknahme des Antrages auf Ehescheidung ex lege ein, auch wenn das Gericht den Beschluß nicht ausdrücklich aufhebt. Das Bedürfnis nach Rechtssicherheit spricht nur für die Zulässigkeit und Zweckmäßigkeit eines Ausspruches des Gerichtes über die Erklärung der Zurücknahme des Scheidungsantrages, sondern auch für die Notwendigkeit eines solchen Ausspruches, der rechtsbekundende Wirkung hat und anfechtbar ist.« Einordnung: im Modell berücksichtigt in `wirkungslosBeiZuruecknahme94`: die Wirkungslosigkeit tritt kraft Gesetzes ein, der Ausspruch ist feststellend.
* § 94 Abs 3, OGH **RS0008470** (`ECLI:AT:OGH0002:1959:RS0008470`, 3Ob335/59; 8Ob381/62; 6Ob739/76; 2007-02-13): »Unter Rechtskraft im Sinne des § 79 Abs 2 der 1. DVEheG ist die formelle Rechtskraft nach § 411 ZPO zu verstehen.« Einordnung: zur 1. DVEheG: formelle Rechtskraft; in der Eingabe ‚Rechtskraft‘ enthalten.
* § 94 Abs 3, OGH **RS0008471** (`ECLI:AT:OGH0002:1979:RS0008471`, 7Ob596/79 (7Ob597/79); 7Ob743/79 (7Ob744/79); 2Ob548/84; 2007-02-13): »Unter Rechtskraft im Sinne des § 224 AußStrG ist die formelle Rechtskraft zu verstehen.« Einordnung: zu § 224 AußStrG 1854: formelle Rechtskraft.
* § 94 Abs 3, OGH **RS0106968** (`ECLI:AT:OGH0002:1996:RS0106968`, 6Ob2155/96x; 9Ob76/04y; 1Ob178/07v; 2019-04-30): »Der Scheidungsfolgenvergleich ist nicht nur Scheidungsvoraussetzung und allenfalls Exekutionstitel, sondern auch privatrechtlicher Vertrag, der die Ehegatten auch ohne Einhaltung der im § 55a Abs 2 EheG geforderten Form an die Vereinbarung privatrechtlich bindet. Die Besonderheit des Scheidungsfolgenvergleichs liegt aber darin, dass er als solcher für den Fall der Ehescheidung geschlossen wird und daher durch diese bedingt ist (so schon 5 Ob 514/88); mit Unwirksamwerden oder bei Nichtzustandekommen der einvernehmlichen Scheidung - ein Fall ist etwa die Antragsrücknahme nach § 224 AußStrG - verliert deshalb auch der Scheidungsfolgenvergleich seine Wirksamkeit.« Einordnung: gelesen: der Scheidungsfolgenvergleich verliert bei Zurücknahme seine Wirksamkeit (zum alten § 224); nicht modelliert.
* § 94, OGH **RS0041670** (`ECLI:AT:OGH0002:1988:RS0041670`, 9ObA39/88; 9ObA128/94; 4Ob1063/95; 5Ob226/02z; 5Ob262/03w; 4Ob50/06s; 6Ob80/06t; 5Ob32/08d; 6Ob177/08k; 3Ob18/12m; 1Ob36/14x; 6Ob86/14m; 5Ob171/14d; 5Ob54/15z; 8ObA10/15a; 4Ob161/15b; 10ObS143/17b; 1Ob53/20f; 5Ob88/20g; 4Ob101/22i; 10ObS54/22x; 3Ob231/22z; 7Ob177/22p; 6Ob22/24i; 1Ob96/25m; 2025-07-31): »Sämtliche in einem einheitlichen Erkenntnis zusammengefassten Entscheidungen können innerhalb der jeweils zur Verfügung stehenden längeren Rechtsmittelfrist angefochten werden (Beschluss über Richtigstellung der Parteienbezeichnung und Aufhebungsbeschluss gemäß § 519 Abs 1 Z 3 ZPO).« Einordnung: nicht einschlägig: Zivilprozess, Rechtsmittelfristen.
* § 95 Abs 1, OGH **RS0110451** (`ECLI:AT:OGH0002:1998:RS0110451`, 1Ob154/98y; 1Ob322/98d; 1Ob58/08y; 2019-04-30): »Geht es nicht um eine im Instanzenzug überprüfbare Entscheidung, sondern um einen rechtlich bedeutsamen Schritt, der gegebenenfalls nicht mehr wiederholt oder korrigiert werden kann, so ist alles vorzukehren, um die Erfolgsaussichten solcher Schritte nicht von vornherein zunichte zu machen. Werden von Organen Auskünfte falsch oder unzureichend erteilt oder wird der Rechtssuchende (vor allem die im Verfahren nicht anwaltlich vertretenen Parteien) unrichtig oder lückenhaft belehrt, so tritt Amtshaftung ein. (hier: Erteilen von Auskünften durch die Erstrichterin an eine rechtsunkundige, anwaltlich nicht vertretenen Partei im Zuge eines die Anhebung der Hauptmietzinse betreffenden Verfahrens über Förderungsmöglichkeiten aus öffentlichen Mitteln).« Einordnung: zum alten AußStrG und zur Amtshaftung: nicht modelliert.
* § 93, OGH **RS0000260** (`ECLI:AT:OGH0002:1953:RS0000260`, 1Ob138/53; 3Ob32/05k; 3Ob208/25x; 2026-01-27): »Vergleiche, die vor dem Notar als Gerichtskommissär abgeschlossen wurden, sind nicht als gerichtliche Vergleiche anzusehen und daher keine Exekutionstitel.« Einordnung: nicht einschlägig: Notarvergleich im Verlassenschaftsverfahren.

OGH 2 Ob 181/06s (13. Februar 2007, Volltext gelesen) unterscheidet: Für die Zurücknahme zählt die formelle Rechtskraft (sie tritt schon mit wirksamem Rechtsmittelverzicht beider ein), das Eheband
löst erst die Zustellung des Scheidungsbeschlusses auf; für den Tod nach Verzicht und vor Zustellung nennt die Entscheidung die frühere Rechtsprechung (Wirkungslosigkeit, RS0041706) und erklärt, an
der Rechtslage habe sich nichts geändert.

OGH 1 Ob 72/19y (30. April 2019) hält in einer Amtshaftungssache fest, dass eine Rechtsberatung über die Scheidungsfolgen keine Voraussetzung der Scheidung ist (anders als die
Elternberatung nach § 95 Abs 1a); im Modell ist der Hinweis des § 95 Abs 1 keine Voraussetzung.

## Spannungen

**Wortlautfragen.**
* § 94 Abs 3 lässt die Zurücknahme ‚bis zum Eintritt der Rechtskraft‘ zu; am Tag des Eintritts selbst gibt das Modell ‚offen‘.
* § 95 Abs 2 Satz 2 macht den Verzicht wirkungslos, solange die Vereinbarung nicht schriftlich vorliegt. Ob ein früher erklärter Verzicht wirksam wird, sobald sie vorliegt, sagt
  der Text nicht: entscheidend ist im Modell der Stand bei der Erklärung, und bei späterer Schriftform offen.
* § 95 Abs 1a ordnet keine Folge an, wenn die Bescheinigung fehlt.

## Befunde

* **Bis zur Rechtskraft kann jeder Ehegatte zurückziehen, außer bei wirksamem Verzicht (`ausstr_scheidung_zuruecknahme`).**
* **Vor der schriftlichen Vereinbarung ist der Verzicht wirkungslos (`ausstr_scheidung_verzicht`).**
* **In Eheangelegenheiten vertritt nur ein Rechtsanwalt, nicht ein Notar oder ein anderer Volljähriger (`ausstr_ehe_vertretung`).**

## Annahmen

* Zwei Zeitpunkte sind Eingaben. Für die Zurücknahme (§ 94 Abs 3 Satz 1) der Tag der **formellen** Rechtskraft (Ablauf der Rekursfrist aller oder wirksamer Rechtsmittelverzicht beider). Für den Tod
  (§ 94 Abs 3 Satz 3, Lesart nach RS0041706 und 2 Ob 181/06s) und die Auflösung (§ 96 Abs 3) der erste Tag der Wirkung nach § 43 (`AussStrG.Rechtskraft.wirktAb`), bei Verzicht also die Zustellung.
* ‚offenbar‘ (Verlust der Krankenversicherung) und ‚tunlichst‘ sind Wertungen.

## Nicht modelliert

* Die Anleitung zum Abschluss einer Vereinbarung im Einzelnen (§ 95 Abs 2) und die Informationen des Versicherungsträgers (§ 95 Abs 3 Satz 3 nur ob).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 93 bis 96 AußStrG, § 204 Abs 2 und 3, §§ 207e bis 207r, OGH RS0121724, RS0041706, RS0008469 (Eheangelegenheiten: Vertretung, Zurücknahme, Verzicht, Scheidungsbeschluss) | `ausstr_scheidung_zuruecknahme`, `ausstr_scheidung_verzicht`, `ausstr_ehe_vertretung`

namespace AustrianLawLean.AussStrG.Eheverfahren

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung (nurGeltend nurAb inkrafttreten fassungAb95a)
open AustrianLawLean.AussStrG.Fristen (wochenfrist23)

/-- Die Angelegenheit (§ 93 Abs 1 Satz 1). -/
inductive Angelegenheit93 where
  /-- Scheidung im Einvernehmen. -/
  | scheidungImEinvernehmen
  /-- Abgeltung der Mitwirkung eines Ehegatten im Erwerb des anderen. -/
  | abgeltungMitwirkung
  /-- Aufteilung des ehelichen Gebrauchsvermögens und der Ersparnisse. -/
  | aufteilung
  /-- Eine andere Angelegenheit (etwa die strittige Scheidung nach der ZPO). Partnersachen sind wie die genannten Eheangelegenheiten anzugeben (§ 43 Abs 1 Z 2 EPG). -/
  | andere
  deriving DecidableEq, Repr

/-- Wer für die Partei auftritt. -/
inductive Vertreter93 where
  /-- Die Partei selbst. -/
  | selbst
  | rechtsanwalt
  /-- Ein anderer Bevollmächtigter, auch ein Notar. -/
  | andererBevollmaechtigter
  deriving DecidableEq, Repr

/-- **§ 93 Abs 1 Satz 1:** Darf so aufgetreten werden? In Eheangelegenheiten durch einen Rechtsanwalt (‚nur‘), auch wo § 6 Abs 2 sonst einen Notar zuließe (Lesart: § 93 ist die besondere Regel und nennt
    keine Instanz); selbst, außer § 6 verlangt die Vertretung (Revisionsrekurs, `Vertretung.vertretungspflicht6`). Für andere Angelegenheiten sagt Satz 1 nichts. Die allgemeine Regel des § 4 (jede
    geeignete volljährige Person, `Vertretung.vertretungErsteInstanz`) wird dadurch verdrängt.
    * @key 20003047/p93/abs1/satz1 -/
def vertretung93 (a : Angelegenheit93) (i : AustrianLawLean.AussStrG.Vertretung.Instanz) (v : Vertreter93) : Ausgang :=
  match a with
  | .andere => .nichtGeregelt
  | _ =>
    match v with
    | .selbst => if AustrianLawLean.AussStrG.Vertretung.vertretungspflicht6 i false = .besteht then .ausgeschlossen else .besteht
    | .rechtsanwalt => .besteht
    | .andererBevollmaechtigter => .ausgeschlossen

/-- **§ 93 Abs 1 Satz 2 (§ 204 Abs 2):** Dürfen beide Parteien denselben Rechtsanwalt haben? Nein. Bei der Scheidung gilt das nur, wenn der Antrag nach 2004 eingelangt ist: vorher gilt altes Recht
    (offen), ebenso, wenn der Tag nicht bekannt ist (‚none‘). Sonst ist nichts geregelt.
    * @key 20003047/p93/abs1/satz2
    * @key 20003047/p204/abs2/satz1
    * @key 20003047/p204/abs2/satz2 -/
def doppelvertretung93 (a : Angelegenheit93) (scheidungsantragEingelangt : Option Datum) (gleicherRechtsanwalt : Bool) : Ausgang :=
  if a = .andere || !gleicherRechtsanwalt then .nichtGeregelt
  else match a with
    | .scheidungImEinvernehmen =>
      match scheidungsantragEingelangt with
      | some d => if d.lt inkrafttreten then .offen else .ausgeschlossen
      | none => .offen
    | _ => .ausgeschlossen

/-- **§ 93 Abs 2:** Ist diese Person Partei des Verfahrens über die Scheidung im Einvernehmen? Nur die Ehegatten.
    * @key 20003047/p93/abs2 -/
def partei93 (einvernehmlicheScheidung istEhegatte : Bool) : Ausgang :=
  if !einvernehmlicheScheidung then .nichtGeregelt else if istEhegatte then .besteht else .ausgeschlossen

/-- **§ 93 Abs 3:** Wird der Kreditgeber im Verfahren nach § 98 EheG richtig einbezogen? Tunlichst erst durch die Zustellung der Entscheidung erster Instanz; früher ist nicht verboten, aber nicht der Regelfall (offen).
    * @key 20003047/p93/abs3 -/
def kreditgeberEinbeziehung93 (erstDurchZustellungDerEntscheidung : Bool) : Ausgang := if erstDurchZustellungDerEntscheidung then .besteht else .offen

/-- **§ 93 Abs 4 (§ 207r):** Ist eine gesonderte Ausfertigung für das Grundbuch herzustellen? Wenn ein Recht an einer bücherlich zu übertragenden Sache Gegenstand einer Scheidungsfolgenvereinbarung oder Entscheidung ist; seit 1. September 2024.
    * @key 20003047/p93/abs4
    * @key 20003047/p207r/t1 -/
def grundbuchsausfertigung93 (tag : Datum) (buecherlichesRecht gegenstandVonVereinbarungOderEntscheidung : Bool) : Option Ausgang :=
  nurGeltend 93 4 tag (if buecherlichesRecht && gegenstandVonVereinbarungOderEntscheidung then .besteht else .nichtGeregelt)

/-- **§ 94 Abs 1:** In Eheangelegenheiten ist mündlich zu verhandeln (`Verhandlung.tagsatzung`).
    * @key 20003047/p94/abs1 -/
def verhandlung94 (zweckmaessig : Wertung) : AustrianLawLean.AussStrG.Verhandlung.Tagsatzungspflicht :=
  AustrianLawLean.AussStrG.Verhandlung.tagsatzung true zweckmaessig

/-- **§ 94 Abs 2:** Ist der Antrag auf Scheidung im Einvernehmen von Amts wegen als zurückgenommen zu erklären? Wenn ein Antragsteller zur mündlichen Verhandlung nicht erscheint.
    * @key 20003047/p94/abs2 -/
def saeumnis94 (einvernehmlicheScheidung alleAntragstellerErschienen : Bool) : Ausgang :=
  if !einvernehmlicheScheidung then .nichtGeregelt else if alleAntragstellerErschienen then .ausgeschlossen else .besteht

/-- Ein erklärter Verzicht auf Rechtsmittel und Zurückziehung. -/
structure Verzicht95 where
  erklaertAm : Datum
  /-- Tag der Erklärung als Tag des Verfahrens. -/
  tag : Tag
  vereinbarungSchriftlichBeiErklaerung : Bool
  vereinbarungSpaeterSchriftlich : Bool

/-- **§ 95 Abs 2 Satz 2 (§ 204 Abs 3):** Ist der Verzicht wirkungslos? Solange die Vereinbarung nicht schriftlich vorliegt, ja (`ausgeschlossen`); lag sie beim Erklären vor, sagt der Satz nichts; kam sie erst später, offen; Erklärungen vor 2005 nach altem Recht (offen).
    * @key 20003047/p95/abs2/satz2
    * @key 20003047/p204/abs3 -/
def verzichtWirkung95 (v : Verzicht95) : Ausgang :=
  if v.erklaertAm.lt inkrafttreten then .offen
  else if v.vereinbarungSchriftlichBeiErklaerung then .nichtGeregelt
  else if v.vereinbarungSpaeterSchriftlich then .offen
  else .ausgeschlossen

/-- **§ 94 Abs 3 Satz 1:** Kann ein Ehegatte den Antrag am Tag `tag` noch zurücknehmen? Bis zum Eintritt der **formellen** Rechtskraft (2 Ob 181/06s; ‚none‘: noch nicht eingetreten; am Tag selbst offen),
    nicht nach einem wirksamen Verzicht auf Rechtsmittel und Zurückziehung (RS0121724). Verzichten beide wirksam nur auf Rechtsmittel, ist die formelle Rechtskraft eingetreten: das geht in
    `formelleRechtskraftAm` ein.
    * @key 20003047/p94/abs3/satz1 -/
def zuruecknahme94 (formelleRechtskraftAm : Option Tag) (verzicht : Option Verzicht95) (tag : Tag) : Ausgang :=
  let grundregel : Ausgang :=
    match formelleRechtskraftAm with
    | none => .besteht
    | some r => if tag < r then .besteht else if tag = r then .offen else .ausgeschlossen
  match verzicht with
  | none => grundregel
  | some v =>
    if tag < v.tag || grundregel = .ausgeschlossen then grundregel
    else match verzichtWirkung95 v with
      | .ausgeschlossen => grundregel
      | .nichtGeregelt => .ausgeschlossen
      | _ => .offen

/-- **§ 94 Abs 3 Satz 2:** Wird ein schon ergangener Scheidungsbeschluss durch die Zurücknahme wirkungslos? Ja, kraft Gesetzes; das Gericht erster Instanz stellt es fest.
    * @key 20003047/p94/abs3/satz2 -/
def wirkungslosBeiZuruecknahme94 (wirksamZurueckgenommen beschlussErgangen : Bool) : Ausgang :=
  if wirksamZurueckgenommen && beschlussErgangen then .besteht else .nichtGeregelt

/-- **§ 94 Abs 3 Satz 3:** Wird der Beschluss wirkungslos, weil ein Ehegatte stirbt? Wenn er vor Eintritt der Rechtskraft stirbt und schon ein Beschluss ergangen ist; am Tag selbst offen. Maßgeblich ist
    hier der erste Tag der Wirkung nach § 43 (bei Verzicht die Zustellung, nicht die formelle Rechtskraft; Lesart nach RS0041706 und 2 Ob 181/06s).
    * @key 20003047/p94/abs3/satz3 -/
def wirkungslosBeiTod94 (beschlussErgangen : Bool) (wirksamAb : Option Tag) (todAm : Tag) : Ausgang :=
  if !beschlussErgangen then .nichtGeregelt
  else match wirksamAb with
    | none => .besteht
    | some r => if todAm < r then .besteht else if todAm = r then .offen else .nichtGeregelt

/-- **§ 95 Abs 1 Satz 1 (§ 207e Satz 2):** Hat das Gericht auf Beratungsangebote hinzuweisen? Bei Anträgen ab 2010, wenn die Partei weder anwaltlich vertreten ist noch eine Beratung über die gesamten Scheidungsfolgen hatte.
    * @key 20003047/p95/abs1/satz1
    * @key 20003047/p207e/t1/satz2 -/
def hinweisPflicht95 (antragEingebracht : Datum) (anwaltlichVertreten umfassendBeraten : Bool) : Option Ausgang :=
  nurGeltend 95 1 antragEingebracht (if !anwaltlichVertreten && !umfassendBeraten then .besteht else .nichtGeregelt)

/-- **§ 95 Abs 1 Satz 2 und 3:** Darf wegen der Beratung (nochmals) erstreckt werden? Eine neuerliche Erstreckung aus diesem Grund ist unzulässig. Sonst ist der Partei, die weder anwaltlich vertreten
    noch umfassend beraten ist (Satz 1), Gelegenheit zur Beratung zu geben; für andere sagt Satz 2 nichts.
    * @key 20003047/p95/abs1/satz2
    * @key 20003047/p95/abs1/satz3 -/
def erstreckungWegenBeratung95 (antragEingebracht : Datum) (anwaltlichVertreten umfassendBeraten schonEinmalErstreckt : Bool) : Option Ausgang :=
  nurGeltend 95 1 antragEingebracht
    (if schonEinmalErstreckt then .ausgeschlossen else if !anwaltlichVertreten && !umfassendBeraten then .besteht else .nichtGeregelt)

/-- **§ 95 Abs 1 Satz 4:** Liegt die nächste Verhandlung innerhalb von sechs Wochen (mit § 23)? Tunlichst: innerhalb ja, sonst offen.
    * @key 20003047/p95/abs1/satz4 -/
def naechsterTermin95 (k : Fristkalender) (verhandlung naechster : Tag) : Ausgang :=
  if naechster ≤ wochenfrist23 k verhandlung 6 then .besteht else .offen

/-- **§ 95 Abs 1a:** Müssen die Eltern bescheinigen, dass sie sich über die Bedürfnisse der minderjährigen Kinder haben beraten lassen? Vor Abschluss oder Vorlage der Regelung, wenn es minderjährige Kinder gibt.
    * @key 20003047/p95/abs1a -/
def bescheinigungPflicht95 (tag : Datum) (minderjaehrigeKinder : Bool) : Option Ausgang :=
  nurAb fassungAb95a tag (if minderjaehrigeKinder then .besteht else .nichtGeregelt)

/-- **§ 95 Abs 1a:** War die Bescheinigung vor Abschluss oder Vorlage der Regelung da (‚none‘: keine)? Am selben Tag offen.
    * @key 20003047/p95/abs1a -/
def bescheinigungVorRegelung95 (bescheinigtAm : Option Tag) (abschlussOderVorlage : Tag) : Wertung :=
  match bescheinigtAm with
  | none => .nein
  | some b => if b < abschlussOderVorlage then .ja else if b = abschlussOderVorlage then .offen else .nein

/-- **§ 95 Abs 2 Satz 1:** Hat das Gericht zur Schließung einer Vereinbarung anzuleiten? Wenn die Ehegatten keine vorlegen; dabei gilt § 30 Abs 2 (im heutigen Wortlaut seit 14. Juli 2023).
    * @key 20003047/p95/abs2/satz1 -/
def anleitung95 (tag : Datum) (vereinbarungVorgelegt : Bool) : Option Ausgang :=
  nurGeltend 95 2 tag (if vereinbarungVorgelegt then .nichtGeregelt else .besteht)

/-- Die Lage für die Verständigung der Krankenversicherung. -/
structure Verstaendigungslage95 where
  verliertSchutzOffenbar : Wertung
  zustimmung : Bool
  svNummerMitgeteilt : Bool
  scheidungRechtskraeftig : Bool

/-- **§ 95 Abs 3 Satz 1:** Hat das Gericht den Krankenversicherungsträger zu verständigen? Wenn der Schutz offenbar verloren geht, der Ehegatte zustimmt, die Nummer mitteilt und der Beschluss rechtskräftig ist.
    * @key 20003047/p95/abs3/satz1 -/
def krankenversicherungVerstaendigen95 (tag : Datum) (l : Verstaendigungslage95) : Option Ausgang :=
  nurGeltend 95 3 tag
    (match Wertung.und l.verliertSchutzOffenbar (Wertung.ofBool (l.zustimmung && l.svNummerMitgeteilt && l.scheidungRechtskraeftig)) with
     | .ja => .besteht
     | .nein => .ausgeschlossen
     | .offen => .offen)

/-- Der Inhalt der Verständigung. -/
structure Verstaendigung95 where
  namen : Bool
  geburtstag : Bool
  anschrift : Bool
  svNummer : Bool

/-- **§ 95 Abs 3 Satz 2:** Enthält die Verständigung alle Angaben?
    * @key 20003047/p95/abs3/satz2 -/
def verstaendigungVollstaendig95 (v : Verstaendigung95) : Bool := v.namen && v.geburtstag && v.anschrift && v.svNummer

/-- **§ 95 Abs 3 Satz 3:** Hat der Versicherungsträger zu informieren? Nach der Verständigung.
    * @key 20003047/p95/abs3/satz3 -/
def informationsPflicht95 (tag : Datum) (verstaendigt : Bool) : Option Ausgang :=
  nurGeltend 95 3 tag (if verstaendigt then .besteht else .nichtGeregelt)

/-- Der Inhalt des Scheidungsbeschlusses (§ 96 Abs 1). -/
structure Scheidungsbeschluss96 where
  personalienBeider : Bool
  eheschliessungMitBehoerdeUndEhebuch : Bool
  antragSonstigeAngaben : Bool
  sonstigeAngaben : Bool

/-- **§ 96 Abs 1:** Enthält der Beschluss, was er zu enthalten hat? Sonstige Angaben nur auf Antrag.
    * @key 20003047/p96/abs1 -/
def beschlussVollstaendig96 (b : Scheidungsbeschluss96) : Bool :=
  b.personalienBeider && b.eheschliessungMitBehoerdeUndEhebuch && (!b.antragSonstigeAngaben || b.sonstigeAngaben)

/-- Die Art des Beschlusses. -/
inductive Beschlussart96 where
  | aufScheidung
  | anderer
  deriving DecidableEq, Repr

/-- **§ 96 Abs 2:** Ist der Beschluss zu begründen? Der auf Scheidung immer (auch wo § 39 Abs 4 sonst die Begründung entbehrlich machte, `Beschluesse.begruendungEntbehrlich`).
    * @key 20003047/p96/abs2 -/
def begruendungPflicht96 : Beschlussart96 → Ausgang
  | .aufScheidung => .besteht
  | .anderer => .nichtGeregelt

/-- **§ 96 Abs 3 mit § 43:** Ist die Ehe am Tag `tag` aufgelöst? Mit Eintritt der Rechtskraft des Scheidungsbeschlusses (`Rechtskraft.wirktAb`, Rechtsgestaltung), vorher nicht.
    * @key 20003047/p96/abs3 -/
def eheAufgeloest96 (l : AustrianLawLean.AussStrG.Rechtskraft.Wirkungslage) (tag : Tag) : Ausgang :=
  match AustrianLawLean.AussStrG.Rechtskraft.wirktAb .rechtsgestaltung l with
  | some r => if r ≤ tag then .besteht else .ausgeschlossen
  | none => .ausgeschlossen

/-- **§ 96 Abs 4:** Ist ein beantragter Ausspruch nach § 98 EheG mit dem Scheidungsbeschluss zu verbinden? Tunlichst (Wertung).
    * @key 20003047/p96/abs4 -/
def ausspruchVerbinden96 (beantragt : Bool) (tunlich : Wertung) : Ausgang :=
  if !beantragt then .nichtGeregelt else match tunlich with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen

/-- **§ 96 Abs 5:** Ist eine Ausfertigung ohne Begründung und ohne den Ausspruch nach Abs 4 auszustellen? Auf Antrag.
    * @key 20003047/p96/abs5 -/
def kurzausfertigung96 (antrag : Bool) : Ausgang := if antrag then .besteht else .nichtGeregelt

theorem ausstr_ehe_vertretung :
    vertretung93 .scheidungImEinvernehmen .erste .selbst = .besteht ∧ vertretung93 .abgeltungMitwirkung .erste .rechtsanwalt = .besteht ∧
    vertretung93 .aufteilung .rekurs .selbst = .besteht ∧ vertretung93 .aufteilung .revisionsrekurs .selbst = .ausgeschlossen ∧
    vertretung93 .scheidungImEinvernehmen .revisionsrekurs .rechtsanwalt = .besteht ∧
    vertretung93 .aufteilung .erste .andererBevollmaechtigter = .ausgeschlossen ∧ vertretung93 .scheidungImEinvernehmen .rekurs .andererBevollmaechtigter = .ausgeschlossen ∧
    vertretung93 .andere .erste .andererBevollmaechtigter = .nichtGeregelt ∧ vertretung93 .andere .revisionsrekurs .selbst = .nichtGeregelt := by decide

/-- § 93 verdrängt die allgemeine Regel des § 4: Ein geeigneter Volljähriger darf sonst vertreten, in Eheangelegenheiten nicht. -/
theorem ausstr_ehe_vertretung_vor_paragraph4 :
    AustrianLawLean.AussStrG.Vertretung.vertretungErsteInstanz ⟨2026, 3, 1⟩ ⟨true, .ja, false⟩ = some .besteht ∧
    vertretung93 .aufteilung .erste .andererBevollmaechtigter = .ausgeschlossen := by decide

theorem ausstr_ehe_doppelvertretung :
    doppelvertretung93 .scheidungImEinvernehmen (some ⟨2005, 1, 1⟩) true = .ausgeschlossen ∧
    doppelvertretung93 .scheidungImEinvernehmen (some ⟨2004, 12, 31⟩) true = .offen ∧ doppelvertretung93 .scheidungImEinvernehmen none true = .offen ∧
    doppelvertretung93 .aufteilung none true = .ausgeschlossen ∧ doppelvertretung93 .abgeltungMitwirkung (some ⟨2004, 12, 31⟩) true = .ausgeschlossen ∧
    doppelvertretung93 .andere none true = .nichtGeregelt ∧ doppelvertretung93 .scheidungImEinvernehmen none false = .nichtGeregelt ∧
    doppelvertretung93 .aufteilung (some ⟨2026, 1, 1⟩) false = .nichtGeregelt ∧ partei93 true true = .besteht ∧ partei93 true false = .ausgeschlossen ∧
    partei93 false false = .nichtGeregelt ∧ kreditgeberEinbeziehung93 true = .besteht ∧ kreditgeberEinbeziehung93 false = .offen := by decide

theorem ausstr_ehe_grundbuch :
    grundbuchsausfertigung93 ⟨2024, 9, 1⟩ true true = some .besteht ∧ grundbuchsausfertigung93 ⟨2024, 8, 31⟩ true true = none ∧
    grundbuchsausfertigung93 ⟨2026, 3, 1⟩ true false = some .nichtGeregelt ∧ grundbuchsausfertigung93 ⟨2026, 3, 1⟩ false true = some .nichtGeregelt := by decide

theorem ausstr_ehe_muendlich : ∀ w, verhandlung94 w = .muss := by
  intro w; cases w <;> rfl

theorem ausstr_scheidung_saeumnis :
    saeumnis94 true false = .besteht ∧ saeumnis94 true true = .ausgeschlossen ∧ saeumnis94 false false = .nichtGeregelt := by decide

/-- Ein Verzicht am Tag 100, ohne oder mit schriftlicher Vereinbarung. -/
def musterVerzicht (vorher nachher : Bool) : Verzicht95 := ⟨⟨2026, 3, 1⟩, 100, vorher, nachher⟩

theorem ausstr_scheidung_verzicht :
    verzichtWirkung95 (musterVerzicht false false) = .ausgeschlossen ∧ verzichtWirkung95 (musterVerzicht true false) = .nichtGeregelt ∧
    verzichtWirkung95 (musterVerzicht false true) = .offen ∧ verzichtWirkung95 ⟨⟨2004, 12, 31⟩, 1, false, false⟩ = .offen ∧
    verzichtWirkung95 ⟨⟨2005, 1, 1⟩, 1, false, false⟩ = .ausgeschlossen := by decide

theorem ausstr_scheidung_zuruecknahme :
    zuruecknahme94 none none 100 = .besteht ∧ zuruecknahme94 (some 120) none 119 = .besteht ∧ zuruecknahme94 (some 120) none 120 = .offen ∧
    zuruecknahme94 (some 120) none 121 = .ausgeschlossen ∧ zuruecknahme94 (some 120) (some (musterVerzicht true false)) 105 = .ausgeschlossen ∧
    zuruecknahme94 (some 120) (some (musterVerzicht false false)) 105 = .besteht ∧ zuruecknahme94 (some 120) (some (musterVerzicht false true)) 105 = .offen ∧
    zuruecknahme94 (some 120) (some (musterVerzicht true false)) 99 = .besteht ∧ zuruecknahme94 (some 120) (some (musterVerzicht true false)) 100 = .ausgeschlossen ∧
    zuruecknahme94 (some 120) (some (musterVerzicht false true)) 121 = .ausgeschlossen := by decide

theorem ausstr_scheidung_wirkungslos :
    wirkungslosBeiZuruecknahme94 true true = .besteht ∧ wirkungslosBeiZuruecknahme94 false true = .nichtGeregelt ∧
    wirkungslosBeiZuruecknahme94 true false = .nichtGeregelt ∧ wirkungslosBeiTod94 true none 100 = .besteht ∧
    wirkungslosBeiTod94 true (some 100) 99 = .besteht ∧ wirkungslosBeiTod94 true (some 100) 100 = .offen ∧
    wirkungslosBeiTod94 true (some 100) 101 = .nichtGeregelt ∧ wirkungslosBeiTod94 false none 100 = .nichtGeregelt := by decide

/-- Verzicht am Tag 100 nach Verkündung, Zustellung am Tag 110 (§ 43 Abs 4): Am Tag 105 ist die Zurücknahme nicht mehr möglich, der Tod macht den Beschluss aber noch wirkungslos, und die Ehe ist noch nicht aufgelöst. -/
theorem ausstr_scheidung_formell_und_zustellung :
    zuruecknahme94 (some 100) (some (musterVerzicht true false)) 105 = .ausgeschlossen ∧ wirkungslosBeiTod94 true (some 110) 105 = .besteht ∧
    eheAufgeloest96 ⟨some 100, some 100, false, none, some 110⟩ 105 = .ausgeschlossen ∧ eheAufgeloest96 ⟨some 100, some 100, false, none, some 110⟩ 110 = .besteht := by decide

theorem ausstr_scheidung_hinweis :
    hinweisPflicht95 ⟨2026, 3, 1⟩ false false = some .besteht ∧ hinweisPflicht95 ⟨2026, 3, 1⟩ true false = some .nichtGeregelt ∧
    hinweisPflicht95 ⟨2026, 3, 1⟩ false true = some .nichtGeregelt ∧ hinweisPflicht95 ⟨2009, 12, 31⟩ false false = none ∧
    hinweisPflicht95 ⟨2010, 1, 1⟩ false false = some .besteht ∧ erstreckungWegenBeratung95 ⟨2026, 3, 1⟩ false false false = some .besteht ∧
    erstreckungWegenBeratung95 ⟨2026, 3, 1⟩ false false true = some .ausgeschlossen ∧ erstreckungWegenBeratung95 ⟨2026, 3, 1⟩ true false false = some .nichtGeregelt ∧
    erstreckungWegenBeratung95 ⟨2026, 3, 1⟩ false true false = some .nichtGeregelt ∧ erstreckungWegenBeratung95 ⟨2026, 3, 1⟩ true true true = some .ausgeschlossen ∧
    erstreckungWegenBeratung95 ⟨2009, 12, 31⟩ false false false = none ∧ erstreckungWegenBeratung95 ⟨2010, 1, 1⟩ false false false = some .besteht := by decide

/-- Sechs Wochen ab Montag, 2. März 2026, enden am 13. April; fällt das Ende auf den Ostermontag (6. April), gilt der nächste Werktag. -/
theorem ausstr_scheidung_termin :
    naechsterTermin95 kalender2026 (tagNr 2026 3 2) (tagNr 2026 4 13) = .besteht ∧ naechsterTermin95 kalender2026 (tagNr 2026 3 2) (tagNr 2026 4 14) = .offen ∧
    naechsterTermin95 kalender2026 (tagNr 2026 2 23) (tagNr 2026 4 7) = .besteht ∧ naechsterTermin95 kalender2026 (tagNr 2026 2 23) (tagNr 2026 4 8) = .offen := by decide

theorem ausstr_scheidung_elternberatung :
    bescheinigungPflicht95 ⟨2026, 3, 1⟩ true = some .besteht ∧ bescheinigungPflicht95 ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    bescheinigungPflicht95 ⟨2013, 1, 31⟩ true = none ∧ bescheinigungPflicht95 ⟨2013, 2, 1⟩ true = some .besteht ∧
    bescheinigungVorRegelung95 (some 9) 10 = .ja ∧ bescheinigungVorRegelung95 (some 10) 10 = .offen ∧ bescheinigungVorRegelung95 (some 11) 10 = .nein ∧
    bescheinigungVorRegelung95 none 10 = .nein ∧ anleitung95 ⟨2026, 3, 1⟩ false = some .besteht ∧ anleitung95 ⟨2026, 3, 1⟩ true = some .nichtGeregelt ∧
    anleitung95 ⟨2023, 7, 13⟩ false = none := by decide

theorem ausstr_scheidung_krankenversicherung :
    krankenversicherungVerstaendigen95 ⟨2026, 3, 1⟩ ⟨.ja, true, true, true⟩ = some .besteht ∧
    krankenversicherungVerstaendigen95 ⟨2026, 3, 1⟩ ⟨.ja, false, true, true⟩ = some .ausgeschlossen ∧
    krankenversicherungVerstaendigen95 ⟨2026, 3, 1⟩ ⟨.ja, true, false, true⟩ = some .ausgeschlossen ∧
    krankenversicherungVerstaendigen95 ⟨2026, 3, 1⟩ ⟨.ja, true, true, false⟩ = some .ausgeschlossen ∧
    krankenversicherungVerstaendigen95 ⟨2026, 3, 1⟩ ⟨.offen, true, true, true⟩ = some .offen ∧
    krankenversicherungVerstaendigen95 ⟨2019, 12, 31⟩ ⟨.ja, true, true, true⟩ = none ∧
    verstaendigungVollstaendig95 ⟨true, true, true, true⟩ = true ∧ verstaendigungVollstaendig95 ⟨false, true, true, true⟩ = false ∧
    verstaendigungVollstaendig95 ⟨true, false, true, true⟩ = false ∧ verstaendigungVollstaendig95 ⟨true, true, false, true⟩ = false ∧
    verstaendigungVollstaendig95 ⟨true, true, true, false⟩ = false ∧ informationsPflicht95 ⟨2026, 3, 1⟩ true = some .besteht ∧
    informationsPflicht95 ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧ informationsPflicht95 ⟨2019, 12, 31⟩ true = none ∧
    informationsPflicht95 ⟨2020, 1, 1⟩ true = some .besteht ∧ krankenversicherungVerstaendigen95 ⟨2020, 1, 1⟩ ⟨.ja, true, true, true⟩ = some .besteht := by decide

theorem ausstr_scheidung_beschluss :
    beschlussVollstaendig96 ⟨true, true, false, false⟩ = true ∧ beschlussVollstaendig96 ⟨false, true, false, false⟩ = false ∧
    beschlussVollstaendig96 ⟨true, false, false, false⟩ = false ∧ beschlussVollstaendig96 ⟨true, true, true, false⟩ = false ∧
    beschlussVollstaendig96 ⟨true, true, true, true⟩ = true ∧ begruendungPflicht96 .aufScheidung = .besteht ∧ begruendungPflicht96 .anderer = .nichtGeregelt ∧
    ausspruchVerbinden96 true .ja = .besteht ∧ ausspruchVerbinden96 true .nein = .ausgeschlossen ∧ ausspruchVerbinden96 true .offen = .offen ∧
    ausspruchVerbinden96 false .ja = .nichtGeregelt ∧ kurzausfertigung96 true = .besteht ∧ kurzausfertigung96 false = .nichtGeregelt := by decide

/-- Die Ehe ist erst mit der Rechtskraft aufgelöst, am Tag davor nicht. -/
theorem ausstr_scheidung_aufloesung :
    eheAufgeloest96 ⟨some 10, some 10, true, none, none⟩ 9 = .ausgeschlossen ∧ eheAufgeloest96 ⟨some 10, some 10, true, none, none⟩ 10 = .besteht ∧
    eheAufgeloest96 ⟨some 10, none, true, none, none⟩ 20 = .ausgeschlossen := by decide

end AustrianLawLean.AussStrG.Eheverfahren
