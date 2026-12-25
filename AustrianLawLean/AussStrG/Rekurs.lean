import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Rekurs (§§ 45 bis 50 AußStrG)

Zulässigkeit, Frist, Form, Beantwortung, Neuerungen und die Stattgebung durch das Erstgericht. **Ab wann:** nur, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2004 liegt (§ 203 Abs 7). Die vierzehn Tage des § 46 Abs 1 gelten nur für Verfahren ohne eigene Rekursfrist: Bei der Anerkennung ausländischer Entscheidungen über die Annahme an Kindes statt und in Eheangelegenheiten beträgt sie einen Monat, unter Umständen zwei (§ 91b Abs 4, § 98 Abs 4, `AussStrG.AuslandsAnerkennung.rekursfristAnerkennung`; über `Eigenfrist46` in `rekursRechtzeitig46` und `beantwortungsfristEnde48`), auch andere Gesetze bestimmen eigene Fristen. § 46 Abs 3 ist mit 1. Juli 2011 aufgehoben (§ 207h: Entscheidungen erster Instanz nach dem 30. Juni 2011); § 47 Abs 1 lautet seit 1. Mai 2011 neu (Entscheidungen erster Instanz nach dem 30. April 2011).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 45 (`NOR40046673`), § 46 (`NOR40124991`), § 47 (`NOR40124992`), § 48 (`NOR40046676`), § 49 (`NOR40046677`), § 50 (`NOR40046678`). Vorfassungen, Absatz für Absatz verglichen: § 46 (`NOR40046674`, bis 30. Juni 2011, mit Abs 3), § 47 (`NOR40046675`, bis 30. April 2011).

Zitate:
* **§ 45 AußStrG:**
  * § 45 Satz 1: „Beschlüsse des Gerichtes erster Instanz können mit Rekurs an das Gericht zweiter Instanz (Rekursgericht) angefochten werden.“
  * § 45 Satz 2: „Verfahrensleitende Beschlüsse sind, soweit nicht ihre selbständige Anfechtung angeordnet ist, nur mit dem Rekurs gegen die Entscheidung über die Sache anfechtbar.“
* **§ 46 AußStrG:**
  * § 46 Abs 1 Satz 1: „Die Frist für den Rekurs beträgt vierzehn Tage.“
  * § 46 Abs 1 Satz 2: „Sie beginnt mit der Zustellung der schriftlichen Ausfertigung des selbständig anfechtbaren Beschlusses.“
  * § 46 Abs 2 Satz 1: „Eine nicht aktenkundige Partei, der der Beschluss nicht zugestellt worden ist, kann einen Rekurs bis zu jenem Zeitpunkt erheben, bis zu dem eine aktenkundige Partei einen Rekurs erheben oder eine Rekursbeantwortung erstatten kann.“
  * § 46 Abs 2 Satz 2: „(Anm.: Abs. 3 aufgehoben durch BGBl. I Nr. 111/2010“
* **§ 47 AußStrG:**
  * § 47 Abs 1: „Der Rekurs ist durch Überreichung eines Schriftsatzes beim Gericht erster Instanz zu erheben; er kann nicht zu gerichtlichem Protokoll erklärt werden.“
  * § 47 Abs 2: „Der Rekurs hat neben den allgemeinen Erfordernissen eines Anbringens die Bezeichnung des Beschlusses zu enthalten, gegen den er erhoben wird.“
  * § 47 Abs 3 Satz 1: „Der Rekurs muss kein bestimmtes Begehren enthalten, aber hinreichend erkennen lassen, aus welchen Gründen sich die Partei beschwert erachtet und welche andere Entscheidung sie anstrebt (Rekursbegehren); im Zweifel gilt der Beschluss, gegen den Rekurs erhoben worden ist, als zur Gänze angefochten.“
  * § 47 Abs 3 Satz 2: „§ 9 ist nicht anzuwenden.“
* **§ 48 AußStrG:**
  * § 48 Abs 1: „Wird ein Rekurs gegen einen Beschluss erhoben, mit dem über die Sache oder über die Kosten des Verfahrens entschieden worden ist, so ist jeder anderen aktenkundigen Partei eine Gleichschrift des Rekurses zuzustellen.“
  * § 48 Abs 2 Satz 1: „Die Parteien, denen eine Gleichschrift des Rekurses zugestellt worden ist, können binnen vierzehn Tagen ab dem Zeitpunkt der Zustellung an sie beim Gericht erster Instanz eine Rekursbeantwortung anbringen; § 47 Abs. 1 ist sinngemäß anzuwenden.“
  * § 48 Abs 2 Satz 2: „Solange eine aktenkundige Partei einen Rekurs oder eine Rekursbeantwortung anbringen kann, können auch die nicht aktenkundigen Parteien eine Rekursbeantwortung anbringen.“
  * § 48 Abs 3: „Von der Einbringung der Rekursbeantwortung sind die anderen Parteien durch Zustellung einer Gleichschrift zu verständigen.“
* **§ 49 AußStrG:**
  * § 49 Abs 1: „Im Rekursverfahren neu vorgebrachte Tatsachen und angebotene Beweismittel sind soweit zu berücksichtigen, als sie nicht unangefochtene Teile des Beschlusses zum Gegenstand haben und sich aus § 55 Abs. 2 nicht anderes ergibt.“
  * § 49 Abs 2: „Tatsachen und Beweismittel, die zur Zeit des Beschlusses erster Instanz schon vorhanden waren, sind jedoch nicht zu berücksichtigen, wenn sie von der Partei schon vor der Erlassung des Beschlusses hätten vorgebracht werden können, es sei denn, die Partei kann dartun, dass es sich bei der Verspätung (Unterlassung) des Vorbringens um eine entschuldbare Fehlleistung handelt.“
  * § 49 Abs 3: „Waren die neu vorgebrachten Tatsachen zur Zeit des Beschlusses noch nicht vorhanden, so sind sie nur soweit zu berücksichtigen, als sie nicht ohne wesentlichen Nachteil zum Gegenstand eines neuen Antrags - ausgenommen einen Abänderungsantrag - gemacht werden können.“
* **§ 50 AußStrG:**
  * § 50 Abs 1 Satz 1: „Wird gegen einen Beschluss nur ein Rekurs erhoben, so kann das Gericht erster Instanz diesem selbst stattgeben, wenn er sich richtet gegen“
  * § 50 Abs 1 Z 1: „einen verfahrensleitenden Beschluss, soweit er selbständig anfechtbar ist;“
  * § 50 Abs 1 Z 2: „eine Strafverfügung;“
  * § 50 Abs 1 Z 3: „die Zurückweisung eines Rechtsmittels (§ 67);“
  * § 50 Abs 1 Z 4: „einen Beschluss, mit dem über die Sache entschieden worden ist, sofern sich ohne weitere Erhebungen auf Grund der Aktenlage ergibt, dass dieser aufzuheben und der allenfalls zugrunde liegende verfahrenseinleitende Antrag zurückzuweisen oder dass er im Sinne des Rekursbegehrens zur Gänze abzuändern ist.“
  * § 50 Abs 2: „Einen Beschluss nach Abs. 1 Z 4 darf das Gericht während des Verfahrens über eine Sache nur einmal fällen.“

Aus den Vorfassungen:
* § 46 Abs 3 AußStrG (`NOR40046674`): „Nach Ablauf der Rekursfrist können Beschlüsse angefochten werden, wenn ihre Abänderung oder Aufhebung mit keinem Nachteil für eine andere Person verbunden ist.“
* § 47 Abs 1 AußStrG (`NOR40046675`): „Der Rekurs ist durch Überreichung eines Schriftsatzes beim Gericht erster Instanz zu erheben; er kann von Parteien, die nicht durch einen Rechtsanwalt oder einen Notar vertreten sind, auch mündlich zu Protokoll erklärt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, bis zu 50 Treffer je Paragraf (§ 45: 95, davon 50, § 46: 47, § 47: 5, § 48: 15, § 49: 15, § 50: 3 Treffer). VfGH zu § 46 und § 47 abgefragt: keine Aufhebung gefunden; zur vierzehntägigen Rekursfrist im Erbrechtsverfahren vor der Einantwortung hat er in G329/2018 (12. März 2019) keine Unsachlichkeit gesehen (nur der Rechtssatz gelesen). Die Rechtssätze sind nur im Wortlaut gelesen. Viele betreffen das AußStrG 1854.
* § 45, OGH **RS0120910** (`ECLI:AT:OGH0002:2006:RS0120910`, 16Ok6/06; 1Ob250/07g; 6Ob140/08v; 2026-05-19): »Verfahrensleitende Beschlüsse sind, soweit nicht ihre selbständige Anfechtung angeordnet ist, nur mit dem Rekurs gegen die Entscheidung über die Sache anfechtbar. Die Entscheidung über Beweisanträge ist als verfahrensleitender Beschluss anzusehen. Darunter fallen die der Stoffsammlung dienenden Aufträge und Verfügungen.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Rekurs.anfechtungsweg45`; der Beweisbeschluss ist verfahrensleitend.
* § 45, OGH **RS0132172** (`ECLI:AT:OGH0002:2018:RS0132172`, 2Ob64/18b (2Ob65/18z); 2Ob206/18k; 2Ob99/19a; 2026-05-19): »Beschlüsse, die im Verfahren zur Errichtung des Inventars gefasst werden, haben grundsätzlich verfahrensleitenden Charakter und sind daher nicht selbständig anfechtbar. Ihre Richtigkeit kann in gewissen Fällen mittelbar dadurch überprüft werden, dass eine Partei nach Errichtung des Inventars einen Antrag nach § 166 Abs 2 AußStrG oder einen auf formale Mängel des Inventars (Substanzlosigkeit, fehlende Nachvollziehbarkeit, Missachtung der Rahmenbedingungen für die Bewertung) gestützten Antrag nach § 7a GKG stellt. Über solche Anträge ergehende Beschlüsse sind nach den allgemeinen Grundsätzen anfechtbar.« Einordnung: Anwendungsfall (Inventar), in `anfechtungsweg45` als verfahrensleitend ohne selbständige Anfechtung abbildbar.
* § 45, OGH **RS0007007** (`ECLI:AT:OGH0002:1951:RS0007007`, 3Ob436/51; 5Ob360/60; 6Ob128/61; 2026-07-07): »Auch im außerstreitigen Verfahren darf dieselbe Partei innerhalb der noch offenen Rechtsmittelfrist nicht mehrere Rechtsmittelschriften gegen die gleiche Entscheidung einbringen.« Einordnung: nicht modelliert: nur eine Rechtsmittelschrift.
* § 46, OGH **RS0129752** (`ECLI:AT:OGH0002:2014:RS0129752`, 6Ob164/14g; 6Ob125/15y (6Ob126/15w); 6Ob119/16t; 2025-06-25): »Die Rekursfrist wird für jede rekursberechtigte Person nach Maßgabe der jeweiligen Zustellung des Beschlusses ausgelöst.« Einordnung: im Modell berücksichtigt: die Frist läuft je Partei ab ihrer Zustellung (`AustrianLawLean.AussStrG.Rekurs.rekursfristEnde46`).
* § 46, OGH **RS0129415** (`ECLI:AT:OGH0002:2014:RS0129415`, 2Ob62/14b; 5Ob106/15x; 3Ob8/25k; 2025-01-22): »§ 46 Abs 3 AußStrG wurde durch das Budgetbegleitgesetz, BGBl I 2010/111, aufgehoben. Der Hinweis auf diese Gesetzesstelle in § 54 Abs 1 Z 1 AußStrG wurde bloß wegen eines Redaktionsversehens des Gesetzgebers nicht gestrichen (Kodek in Gitschthaler/Höllwerth, § 54 AußStrG Rz 11).« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Rekurs.nachFristAnfechtbar46` und in `AustrianLawLean.AussStrG.RekursVerfahren.zurueckweisung54`.
* § 46, OGH **RS0041670** (`ECLI:AT:OGH0002:1988:RS0041670`, 9ObA39/88; 9ObA128/94; 4Ob1063/95; 2025-07-31): »Sämtliche in einem einheitlichen Erkenntnis zusammengefassten Entscheidungen können innerhalb der jeweils zur Verfügung stehenden längeren Rechtsmittelfrist angefochten werden (Beschluss über Richtigstellung der Parteienbezeichnung und Aufhebungsbeschluss gemäß § 519 Abs 1 Z 3 ZPO).« Einordnung: nicht modelliert: mehrere Entscheidungen in einer Ausfertigung mit verschiedenen Fristen.
* § 47, OGH **RS0052784** (`ECLI:AT:OGH0002:1995:RS0052784`, 7Ob570/95; 2Ob2175/96h; 6Ob182/98b; 2026-09-29): »Im Außerstreitverfahren sind auch mit inhaltlichen Mängeln behaftete "leere" Rechtsmittel dem Verbesserungsverfahren zugänglich, wenn der Rechtsmittelwerber nicht bewusst missbräuchlich ein inhaltsleeres Rechtsmittel eingebracht hat, um durch die Verbesserungsfrist eine unzulässige Verlängerung der Rechtsmittelfrist zu erreichen.« Einordnung: nicht modelliert: Verbesserung inhaltsleerer Rechtsmittel (§ 10 in `AussStrG.Einleitung`).
* § 47, OGH **RS0127342** (`ECLI:AT:OGH0002:2011:RS0127342`, 1Ob217/11k; 2015-01-27): »Auch im Außerstreitverfahren wird durch einen Rekurs gegen den mit der Sachentscheidung verbundenen Kostenanspruch das Recht, ein Rechtsmittel in der Hauptsache zu erheben, nicht konsumiert. Der Grundsatz der Einmaligkeit der Rechtsmittelhandlung verbietet es auch bei gleich langen Rechtsmittelfristen nicht, zuerst einen Kostenrekurs zu erheben und erst später (innerhalb der Frist) die Hauptentscheidung zu bekämpfen.« Einordnung: nicht modelliert: Einmaligkeit des Rechtsmittels bei Kostenrekurs.
* § 48, OGH **RS0120614** (`ECLI:AT:OGH0002:2006:RS0120614`, 6Ob13/06i; 6Ob195/10k; 5Ob77/11a; 2026-09-15): »Das (Revisions-)Rekursverfahren gegen die Zurückweisung eines Rekurses ist einseitig.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Rekurs.zweiseitig48`.
* § 48, OGH **RS0132301** (`ECLI:AT:OGH0002:2018:RS0132301`, 16Ok5/18y; 2018-09-19): »Beim Auftrag zum Erlag eines Kostenvorschusses im Sinne des § 48 Abs 1 AußStrG handelt es sich um eine Entscheidung über die „Kosten“ des Verfahrens, sodass das Rekursverfahren zweiseitig ist.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Rekurs.zweiseitig48` (Kostenvorschuss ist ‚Kosten‘).
* § 49, OGH **RS0120290** (`ECLI:AT:OGH0002:2005:RS0120290`, 6Ob148/05s; 7Ob91/06t; 6Ob100/06h; 2024-06-26): »Der Rechtsmittelwerber hat die Zulässigkeit der Neuerungen zu behaupten und schlüssig darzulegen, dass es sich bei der Verspätung (Unterlassung) des Vorbringens um eine entschuldbare Fehlleistung handelt.« Einordnung: im Modell berücksichtigt: die entschuldbare Fehlleistung ist ein Eingang des Rekurswerbers (`AustrianLawLean.AussStrG.Rekurs.neuerungBeachtlich`).
* § 49, OGH **RS0134375** (`ECLI:AT:OGH0002:2023:RS0134375`, 4Ob53/23g; 2023-04-25): »Die Neuerungserlaubnis gilt natürlich auch, wenn eine Partei mangels Einbeziehung im Verfahren ihren Standpunkt schuldlos nicht darstellen und beweisen konnte. Eine in erster Instanz gar nicht angehörte Partei ist gerade nicht an die Ergebnisse des bisherigen Verfahrens gebunden, weil sie ja keine Gelegenheit hatte, zur Feststellung des Sachverhalts beizutragen.« Einordnung: im Modell berücksichtigt: eine nicht angehörte Partei hätte die Tatsache nicht vorbringen können (Eingabe ‚haette‘).
* § 50, OGH **RS0131603** (`ECLI:AT:OGH0002:2017:RS0131603`, 5Ob130/17d; 2018-08-31): »Die Entscheidung nach § 50 Abs 1 Z 4 AußStrG (hier iVm § 11 Abs 1a RpflG idF BGBl I 2010/111) ist funktionell ein erstinstanzlicher Beschluss, der wie jeder andere erstinstanzliche Beschluss nach den allgemeinen Bestimmungen der §§ 45 ff AußStrG der Überprüfung im Instanzenzug unterliegt. Nur für den Fall, dass das Rekursgericht den selbststattgebenden Beschluss des Erstgerichts aufhebt, ordnet § 55 Abs 4 AußStrG an, dass es zugleich über das Rechtsmittel zu entscheiden hat, das gegen die ursprüngliche Entscheidung des Erstgerichts erhoben wurde.« Einordnung: nicht modelliert: Anfechtbarkeit des Beschlusses nach § 50 Abs 1 Z 4 nach den allgemeinen Regeln.

Gelesen und ohne Beitrag zu den §§ 45 bis 50: Beschwer und Legitimation (RS0006497, RS0006641, RS0006527, RS0007047, RS0121264), Verspätung und Nichtigkeit (RS0122081, RS0062118), Sonderrechtsmittel und Fristen anderer Verfahren (RS0002105, RS0041696, RS0124995, RS0007280, RS0036324, RS0041679), Zivilprozess und AußStrG 1854 (RS0043952, RS0006674, RS0006893, RS0110773, RS0006810, RS0006783, RS0006904, RS0006928, RS0006991, RS0041226), Einzelfälle (RS0120558, RS0120860, RS0134738, RS0134217, RS0131392, RS0130161, RS0121226, RS0134606, RS0120657, RS0120735, RS0007605).

## Spannungen

**Wortlautfrage.** § 49 Abs 1 nimmt unangefochtene Teile aus, soweit sich aus § 55 Abs 2 nicht anderes ergibt: in Verfahren, die von Amts wegen eingeleitet werden können, ist die Bindung an das Begehren aufgehoben; ob damit auch Neuerungen zu unangefochtenen Teilen zu berücksichtigen sind, sagt Abs 1 nur über diesen Verweis. Das Modell gibt dann ‚offen‘, sonst nein.

## Befunde

* **Rekurs gegen verfahrensleitende Beschlüsse nur mit der Sachentscheidung (`ausstr_anfechtungsweg`).**
* **Zustellung am 10. Dezember 2026: Ende am 24. Dezember, kein freier Tag nach § 23 (`ausstr_rekursfrist_beispiele`).**
* **Neue Tatsachen nach dem Beschluss sind nur ausgeschlossen, wenn ein neuer Antrag ohne wesentlichen Nachteil möglich wäre (`ausstr_neuerung_nachher`).**

## Annahmen

* Ob die Partei etwas hätte vorbringen können, ob die Verspätung entschuldbar ist und ob ein neuer Antrag ohne Nachteil möglich wäre, sind Wertungen.
* Die Fristen rechnet `AussStrG.Fristen` (§ 23).

## Nicht modelliert

* **§ 47 Abs 3 Satz 2** (kein § 9) als bloßer Ausschluss; die übrigen Erfordernisse eines Anbringens stehen in `AussStrG.Einleitung`.
* **§ 48 Abs 3** (Verständigung).

@nicht-modelliert p48/abs3: Verständigung der anderen Parteien ist eine Verfahrenshandlung ohne prüfbare Voraussetzung.

@nicht-modelliert p47/abs3/satz2: Ausschluss der Umdeutung nach § 9, ohne Eingabe und ohne eigene Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45 bis 50 AußStrG, §§ 203 Abs 7, 207h, OGH RS0120910, RS0129415, RS0120614, RS0120290 (Rekurs: Weg, Frist, Form, Beantwortung, Neuerungen) | `ausstr_rekursfrist_beispiele`, `ausstr_neuerung_vorher`, `ausstr_selbststattgebung`

namespace AustrianLawLean.AussStrG.Rekurs

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung (standAb fassungAb Stand)
open AustrianLawLean.AussStrG.Fristen (tagesfrist23 rechtzeitigBeiPost)

/-- Die Art des Beschlusses erster Instanz für den Anfechtungsweg. -/
inductive Beschlussart45 where
  /-- Entscheidung über die Sache oder sonst kein verfahrensleitender Beschluss. -/
  | nichtVerfahrensleitend
  /-- Verfahrensleitend, selbständige Anfechtung angeordnet. -/
  | verfahrensleitendSelbstaendig
  /-- Verfahrensleitend ohne selbständige Anfechtung. -/
  | verfahrensleitend
  /-- Über die vorläufige Verbindlichkeit oder Vollstreckbarkeit (§ 44 Abs 2). -/
  | vorlaeufigkeit
  deriving DecidableEq, Repr

/-- Der Weg der Anfechtung. -/
inductive Anfechtungsweg where
  | selbstaendigerRekurs
  | erstMitSachentscheidung
  | keinRechtsmittel
  deriving DecidableEq, Repr

/-- **§ 45 (und § 44 Abs 2):** Wie wird ein Beschluss erster Instanz angefochten? Mit Rekurs an das Gericht zweiter Instanz; verfahrensleitende ohne angeordnete selbständige Anfechtung nur mit dem Rekurs gegen die
    Sachentscheidung; über die Vorläufigkeit gar nicht.
    * @key 20003047/p45/t1/satz1
    * @key 20003047/p45/t1/satz2 -/
def anfechtungsweg45 : Beschlussart45 → Anfechtungsweg
  | .nichtVerfahrensleitend | .verfahrensleitendSelbstaendig => .selbstaendigerRekurs
  | .verfahrensleitend => .erstMitSachentscheidung
  | .vorlaeufigkeit => .keinRechtsmittel

/-- **§ 46 Abs 1:** Letzter Tag der Rekursfrist: vierzehn Tage ab Zustellung der schriftlichen Ausfertigung an diese Partei, nach § 23. **Nur für Verfahren ohne eigene Rekursfrist**
    (nicht etwa bei § 91b Abs 4, § 98 Abs 4).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key 20003047/p46/abs1/satz1
    * @key 20003047/p46/abs1/satz2 -/
def rekursfristEnde46 (k : Fristkalender) (zustellung : Tag) : Tag :=
  letzterTag (fun a => tagesfrist23 k a 14) zustellung

/-- Ob das Verfahren eine eigene Rekursfrist hat (etwa § 91b Abs 4, § 98 Abs 4 oder ein anderes Gesetz). -/
inductive Eigenfrist46 where
  /-- Keine: es gelten die vierzehn Tage. -/
  | keine
  /-- Eine eigene Frist mit diesem letzten Tag (vom Modul der Sondervorschrift gerechnet). -/
  | endet (letzterTag : Tag)
  /-- Unbekannt, oder das Ende steht nicht fest. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- **§ 46 Abs 1 mit § 23:** Ist der Rekurs rechtzeitig (Postlauf nach OGH RS0006096)? Eine eigene Rekursfrist des Verfahrens geht den vierzehn Tagen vor; ist sie unbekannt, offen.
    * @key 20003047/p46/abs1/satz1
    * @key 20011087/p1/abs1 -/
def rekursRechtzeitig46 (k : Fristkalender) (eigen : Eigenfrist46) (zustellung aufgabe einlangen : Tag) (anZustaendigesGerichtAdressiert : Bool) : Wertung :=
  match eigen with
  | .keine => rechtzeitigBeiPost (rekursfristEnde46 k zustellung) aufgabe einlangen anZustaendigesGerichtAdressiert
  | .endet letzterTag => rechtzeitigBeiPost letzterTag aufgabe einlangen anZustaendigesGerichtAdressiert
  | .unbekannt => .offen

/-- Der größte der Tage einer Liste; ‚none‘, wenn die Liste leer ist oder ein Tag fehlt. -/
def spaetestes : List (Option Tag) → Option Tag
  | [] => none
  | [e] => e
  | e :: rest => match e, spaetestes rest with
    | some a, some b => some (max a b)
    | _, _ => none

/-- **§ 46 Abs 2:** Bis wann kann eine nicht aktenkundige Partei, der nicht zugestellt wurde, Rekurs erheben? Bis zum letzten Zeitpunkt, zu dem eine aktenkundige Partei einen Rekurs erheben oder eine
    Rekursbeantwortung erstatten kann. ‚enden‘ sind je aktenkundiger Partei diese letzten Tage (‚none‘: noch nicht zugestellt, die Frist läuft noch nicht); dann offen.
    * @key 20003047/p46/abs2/satz1 -/
def nichtAktenkundigBis (enden : List (Option Tag)) : Option Tag := spaetestes enden

/-- **§ 46 Abs 3 in der Fassung bis 30. Juni 2011** (§ 207h: Entscheidungen erster Instanz bis dahin): Darf nach Ablauf der Frist noch angefochten werden? Bei älteren Entscheidungen, wenn die Abänderung niemandem
    schadet; seit der Aufhebung nicht. Fehlt die Voraussetzung („wenn ihre Abänderung oder Aufhebung mit keinem Nachteil für eine andere Person verbunden ist“), ist der verspätete Rekurs ausgeschlossen und zurückzuweisen
    (§ 54 Abs 1 Z 1: „verspätet ist“). Vor 2005 offen (AußStrG 1854).
    * @key 20003047/p46/abs2/satz2
    * @key 20003047/p207h/t1/satz4 -/
def nachFristAnfechtbar46 (entscheidungErsterInstanz : Datum) (ohneNachteilFuerAndere : Wertung) : Ausgang :=
  match standAb (fassungAb 46 3) entscheidungErsterInstanz with
  | .geltendeFassung => .ausgeschlossen
  | .fruehereFassung =>
    match ohneNachteilFuerAndere with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  | .altesRecht => .offen
  | .nichtInGeltung => .offen

/-- **§ 47 Abs 1:** Darf der Rekurs zu gerichtlichem Protokoll erklärt werden? Seit 1. Mai 2011 nicht; bei älteren Entscheidungen durch eine nicht durch Rechtsanwalt oder Notar vertretene Partei. Vor 2005 offen.
    * @key 20003047/p47/abs1
    * @key 20003047/p207h/t1/satz5 -/
def protokollrekurs47 (entscheidungErsterInstanz : Datum) (durchAnwaltOderNotarVertreten : Bool) : Ausgang :=
  match standAb (fassungAb 47 1) entscheidungErsterInstanz with
  | .geltendeFassung => .ausgeschlossen
  | .fruehereFassung => if durchAnwaltOderNotarVertreten then .ausgeschlossen else .besteht
  | .altesRecht => .offen
  | .nichtInGeltung => .offen

/-- **§ 47 Abs 2 und 3 Satz 1:** Hat der Rekurs den notwendigen Inhalt? Die Bezeichnung des Beschlusses, hinreichend erkennbare Gründe und die angestrebte Entscheidung; ein bestimmtes Begehren nicht.
    * @key 20003047/p47/abs2
    * @key 20003047/p47/abs3/satz1 -/
def inhaltAusreichend47 (bezeichnetBeschluss : Bool) (gruendeErkennbar angestrebteEntscheidungErkennbar : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool bezeichnetBeschluss) (Wertung.und gruendeErkennbar angestrebteEntscheidungErkennbar)

/-- **§ 47 Abs 3 Satz 1:** Welcher Teil des Beschlusses (in Einheiten, etwa Cent oder Punkten) gilt als angefochten? Der erklärte; im Zweifel (keine Erklärung) der ganze.
    * @key 20003047/p47/abs3/satz1 -/
def angefochtenerUmfang47 (gesamt : Nat) (erklaert : Option Nat) : Nat := min gesamt (erklaert.getD gesamt)

/-- Worüber der angefochtene Beschluss entschieden hat (§ 48 Abs 1). -/
inductive Gegenstand48 where
  | sache
  | kosten
  /-- Zurückweisung eines Rekurses oder Revisionsrekurses. -/
  | zurueckweisungEinesRekurses
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 48 Abs 1:** Ist jeder anderen aktenkundigen Partei eine Gleichschrift zuzustellen (zweiseitiges Verfahren)? Bei Entscheidungen über die Sache oder die Kosten; bei einer Zurückweisung eines Rekurses
    nach OGH RS0120614 nicht; sonst sagt Abs 1 nichts.
    * @key 20003047/p48/abs1 -/
def zweiseitig48 : Gegenstand48 → Ausgang
  | .sache | .kosten => .besteht
  | .zurueckweisungEinesRekurses => .ausgeschlossen
  | .sonstiges => .nichtGeregelt

/-- **§ 48 Abs 2 Satz 1:** Letzter Tag der Rekursbeantwortung: vierzehn Tage ab Zustellung der Gleichschrift an die Partei. Hat das Verfahren eine eigene Frist (§ 91b Abs 4, § 98 Abs 4: ein oder zwei
    Monate), geht sie vor (`eigen`); ist sie unbekannt, ‚none‘.
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key 20003047/p48/abs2/satz1 -/
def beantwortungsfristEnde48 (k : Fristkalender) (eigen : Eigenfrist46) (zustellungDerGleichschrift : Tag) : Option Tag :=
  match eigen with
  | .keine => some (letzterTag (fun a => tagesfrist23 k a 14) zustellungDerGleichschrift)
  | .endet letzterTag => some letzterTag
  | .unbekannt => none

/-- Die Frist einer aktenkundigen Partei für Rekurs oder Rekursbeantwortung. -/
inductive Fristende48 where
  /-- Die Frist läuft oder lief; das ist ihr letzter Tag. -/
  | bis (letzterTag : Tag)
  /-- Die Frist hat noch nicht begonnen (noch nicht zugestellt). -/
  | nichtBegonnen
  /-- Nicht bekannt. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- Kann die Partei am Tag `tag` noch etwas anbringen? Nicht begonnen: ja (Lesart: Ein Rechtsmittel ist schon vor der Zustellung zulässig, OGH RS0041679 zum Zivilprozess). -/
def nochOffen48 (tag : Tag) : Fristende48 → Wertung
  | .bis e => Wertung.ofBool (decide (tag ≤ e))
  | .nichtBegonnen => .ja
  | .unbekannt => .offen

/-- **§ 48 Abs 2 Satz 2:** Darf eine nicht aktenkundige Partei noch eine Rekursbeantwortung anbringen? Solange eine aktenkundige Partei einen Rekurs oder eine Rekursbeantwortung anbringen kann: ja, sobald
    die Frist irgendeiner Partei noch offen ist; nein, wenn alle abgelaufen sind; sonst offen (auch ohne aktenkundige Partei).
    * @key 20003047/p48/abs2/satz2 -/
def nichtAktenkundigDarfBeantworten (fristen : List Fristende48) (tag : Tag) : Wertung :=
  match fristen with
  | [] => .offen
  | f :: rest => rest.foldl (fun w g => Wertung.oder w (nochOffen48 tag g)) (nochOffen48 tag f)

/-- Eine neu vorgebrachte Tatsache oder ein neues Beweismittel im Rekursverfahren (§ 49). -/
structure Neuerung where
  /-- Betrifft einen nicht angefochtenen Teil des Beschlusses. -/
  betrifftUnangefochtenenTeil : Bool
  /-- Das Verfahren kann von Amts wegen eingeleitet werden (§ 55 Abs 2 Satz 2). -/
  amtswegigesVerfahren : Bool
  /-- Die Tatsache oder das Beweismittel war zur Zeit des Beschlusses erster Instanz schon vorhanden. -/
  vorhandenBeiBeschluss : Bool
  /-- Die Partei hätte es vorher vorbringen können. -/
  haetteVorgebrachtWerdenKoennen : Wertung
  /-- Die Verspätung ist eine entschuldbare Fehlleistung. -/
  entschuldbar : Wertung
  /-- Ohne wesentlichen Nachteil zum Gegenstand eines neuen Antrags (nicht Abänderungsantrag) machbar. -/
  neuerAntragOhneNachteil : Wertung

/-- **§ 49:** Ist die Neuerung zu berücksichtigen? Für unangefochtene Teile nicht (in amtswegigen Verfahren offen, § 55 Abs 2); für damals schon Vorhandenes, wenn die Partei es nicht früher vorbringen konnte oder die
    Verspätung entschuldbar ist; für später Entstandenes, soweit es nicht ohne wesentlichen Nachteil in einen neuen Antrag passt.
    * @key 20003047/p49/abs1
    * @key 20003047/p49/abs2
    * @key 20003047/p49/abs3 -/
def neuerungBeachtlich (n : Neuerung) : Wertung :=
  if n.betrifftUnangefochtenenTeil && !n.amtswegigesVerfahren then .nein
  else
    let inhalt :=
      if n.vorhandenBeiBeschluss then Wertung.oder (Wertung.nicht n.haetteVorgebrachtWerdenKoennen) n.entschuldbar
      else Wertung.nicht n.neuerAntragOhneNachteil
    if n.betrifftUnangefochtenenTeil then Wertung.und inhalt .offen else inhalt

/-- Wogegen sich der einzige Rekurs richtet (§ 50 Abs 1). -/
inductive Ziel50 where
  /-- Selbständig anfechtbarer verfahrensleitender Beschluss (Z 1). -/
  | verfahrensleitendSelbstaendig
  /-- Strafverfügung (Z 2). -/
  | strafverfuegung
  /-- Zurückweisung eines Rechtsmittels, § 67 (Z 3). -/
  | zurueckweisungRechtsmittel
  /-- Sachbeschluss (Z 4). -/
  | sachbeschluss (ohneErhebungenAufzuhebenUndZurueckzuweisenOderImSinnDesBegehrensZurGaenzeAbzuaendern : Wertung)
  /-- Etwas anderes. -/
  | sonstiges

/-- **§ 50:** Darf das Erstgericht dem Rekurs selbst stattgeben? Nur, wenn nur ein Rekurs erhoben wurde und er sich gegen einen Beschluss nach Z 1 bis 3 richtet oder gegen einen Sachbeschluss, der nach der Aktenlage
    ohne weitere Erhebungen aufzuheben oder im Sinne des Begehrens abzuändern ist, und dann nur einmal je Sache (Abs 2). Die Aufzählung ist abschließend („so kann das Gericht erster Instanz diesem selbst stattgeben, wenn er sich richtet gegen“):
    sonst ist der Rekurs dem Rekursgericht vorzulegen (§ 51 Abs 1), auch beim Sachbeschluss ohne die Voraussetzung der Z 4.
    * @key 20003047/p50/abs1/satz1
    * @key 20003047/p50/abs1/z1
    * @key 20003047/p50/abs1/z2
    * @key 20003047/p50/abs1/z3
    * @key 20003047/p50/abs1/z4
    * @key 20003047/p50/abs2 -/
def selbststattgebung50 (anzahlRekurse : Nat) (z : Ziel50) (schonEinmalNachZ4 : Bool) : Ausgang :=
  if anzahlRekurse ≠ 1 then .ausgeschlossen
  else
    match z with
    | .verfahrensleitendSelbstaendig | .strafverfuegung | .zurueckweisungRechtsmittel => .besteht
    | .sachbeschluss klar =>
      if schonEinmalNachZ4 then .ausgeschlossen
      else match klar with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen
    | .sonstiges => .ausgeschlossen

theorem ausstr_anfechtungsweg :
    anfechtungsweg45 .nichtVerfahrensleitend = .selbstaendigerRekurs ∧ anfechtungsweg45 .verfahrensleitendSelbstaendig = .selbstaendigerRekurs ∧
    anfechtungsweg45 .verfahrensleitend = .erstMitSachentscheidung ∧ anfechtungsweg45 .vorlaeufigkeit = .keinRechtsmittel := by decide

theorem ausstr_rekursfrist_beispiele :
    rekursfristEnde46 kalender2026 (tagNr 2026 12 10) = tagNr 2026 12 24 ∧ rekursfristEnde46 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    rekursRechtzeitig46 kalender2026 .keine (tagNr 2026 12 10) (tagNr 2026 12 24) (tagNr 2026 12 28) true = .offen ∧
    rekursRechtzeitig46 kalender2026 .keine (tagNr 2026 12 10) (tagNr 2026 12 25) (tagNr 2026 12 28) true = .nein ∧
    rekursRechtzeitig46 kalender2026 .keine (tagNr 2026 12 10) (tagNr 2026 12 23) (tagNr 2026 12 24) false = .ja ∧
    rekursRechtzeitig46 kalender2026 (.endet (tagNr 2027 1 11)) (tagNr 2026 12 10) (tagNr 2027 1 11) (tagNr 2027 1 12) true = .offen ∧
    rekursRechtzeitig46 kalender2026 (.endet (tagNr 2027 1 11)) (tagNr 2026 12 10) (tagNr 2027 1 7) (tagNr 2027 1 8) true = .ja ∧
    rekursRechtzeitig46 kalender2026 .unbekannt (tagNr 2026 12 10) (tagNr 2026 12 11) (tagNr 2026 12 11) true = .offen := by decide

theorem ausstr_nicht_aktenkundig :
    nichtAktenkundigBis [some 10, some 30, some 20] = some 30 ∧ nichtAktenkundigBis [some 10, none] = none ∧ nichtAktenkundigBis [] = none ∧
    nichtAktenkundigBis [some 5] = some 5 := by decide

theorem ausstr_nicht_aktenkundig_beantworten :
    nichtAktenkundigDarfBeantworten [.bis 10, .bis 30] 30 = .ja ∧ nichtAktenkundigDarfBeantworten [.bis 10, .bis 30] 31 = .nein ∧
    nichtAktenkundigDarfBeantworten [.bis 100, .nichtBegonnen] 3 = .ja ∧ nichtAktenkundigDarfBeantworten [.bis 100, .unbekannt] 3 = .ja ∧
    nichtAktenkundigDarfBeantworten [.bis 2, .unbekannt] 3 = .offen ∧ nichtAktenkundigDarfBeantworten [.bis 2, .nichtBegonnen] 3 = .ja ∧
    nichtAktenkundigDarfBeantworten [.unbekannt] 3 = .offen ∧ nichtAktenkundigDarfBeantworten [] 3 = .offen := by decide

theorem ausstr_rekurs_abs3_grenzen :
    nachFristAnfechtbar46 ⟨2011, 6, 30⟩ .ja = .besteht ∧ nachFristAnfechtbar46 ⟨2011, 6, 30⟩ .nein = .ausgeschlossen ∧
    nachFristAnfechtbar46 ⟨2011, 6, 30⟩ .offen = .offen ∧ nachFristAnfechtbar46 ⟨2011, 7, 1⟩ .ja = .ausgeschlossen ∧
    nachFristAnfechtbar46 ⟨2004, 12, 31⟩ .ja = .offen := by decide

theorem ausstr_protokollrekurs :
    protokollrekurs47 ⟨2011, 4, 30⟩ false = .besteht ∧ protokollrekurs47 ⟨2011, 4, 30⟩ true = .ausgeschlossen ∧
    protokollrekurs47 ⟨2011, 5, 1⟩ false = .ausgeschlossen ∧ protokollrekurs47 ⟨2004, 12, 31⟩ false = .offen := by decide

theorem ausstr_inhalt47 :
    inhaltAusreichend47 true .ja .ja = .ja ∧ inhaltAusreichend47 false .ja .ja = .nein ∧ inhaltAusreichend47 true .offen .ja = .offen ∧
    inhaltAusreichend47 true .ja .nein = .nein ∧ angefochtenerUmfang47 100 none = 100 ∧ angefochtenerUmfang47 100 (some 40) = 40 ∧
    angefochtenerUmfang47 100 (some 140) = 100 := by decide

theorem ausstr_zweiseitig48 :
    zweiseitig48 .sache = .besteht ∧ zweiseitig48 .kosten = .besteht ∧ zweiseitig48 .zurueckweisungEinesRekurses = .ausgeschlossen ∧
    zweiseitig48 .sonstiges = .nichtGeregelt ∧ beantwortungsfristEnde48 kalender2026 .keine (tagNr 2026 12 10) = some (tagNr 2026 12 24) ∧
    beantwortungsfristEnde48 kalender2026 (.endet (tagNr 2027 1 11)) (tagNr 2026 12 10) = some (tagNr 2027 1 11) ∧
    beantwortungsfristEnde48 kalender2026 .unbekannt (tagNr 2026 12 10) = none := by decide

theorem ausstr_neuerung_unangefochten :
    neuerungBeachtlich ⟨true, false, false, .nein, .nein, .nein⟩ = .nein ∧ neuerungBeachtlich ⟨true, true, false, .nein, .nein, .nein⟩ = .offen ∧
    neuerungBeachtlich ⟨true, true, false, .nein, .nein, .ja⟩ = .nein := by decide

theorem ausstr_neuerung_vorher :
    neuerungBeachtlich ⟨false, false, true, .ja, .nein, .ja⟩ = .nein ∧ neuerungBeachtlich ⟨false, false, true, .ja, .ja, .ja⟩ = .ja ∧
    neuerungBeachtlich ⟨false, false, true, .nein, .nein, .ja⟩ = .ja ∧ neuerungBeachtlich ⟨false, false, true, .offen, .nein, .ja⟩ = .offen := by decide

theorem ausstr_neuerung_nachher :
    neuerungBeachtlich ⟨false, false, false, .ja, .nein, .ja⟩ = .nein ∧ neuerungBeachtlich ⟨false, false, false, .ja, .nein, .nein⟩ = .ja ∧
    neuerungBeachtlich ⟨false, false, false, .nein, .nein, .offen⟩ = .offen := by decide

theorem ausstr_selbststattgebung :
    selbststattgebung50 1 .strafverfuegung false = .besteht ∧ selbststattgebung50 2 .strafverfuegung false = .ausgeschlossen ∧
    selbststattgebung50 1 .verfahrensleitendSelbstaendig false = .besteht ∧ selbststattgebung50 1 .zurueckweisungRechtsmittel false = .besteht ∧
    selbststattgebung50 1 (.sachbeschluss .ja) false = .besteht ∧ selbststattgebung50 1 (.sachbeschluss .ja) true = .ausgeschlossen ∧
    selbststattgebung50 1 (.sachbeschluss .offen) false = .offen ∧ selbststattgebung50 1 (.sachbeschluss .nein) false = .ausgeschlossen ∧ selbststattgebung50 1 .sonstiges false = .ausgeschlossen := by decide

/-- **Frühjahr 2020, Rekursfrist nach § 46:** Zustellung 6. 3.: 20. 3. (vor dem Inkrafttreten abgelaufen); 7. 3. (Ende wäre 23. 3.) und 30. 4.: 15. 5.; 1. 5.: gewöhnlich 15. 5. -/
theorem rekursfrist46_fruehjahr2020 :
    rekursfristEnde46 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 6) = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) ∧
    rekursfristEnde46 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 7) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    rekursfristEnde46 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 30) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    rekursfristEnde46 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 1) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) := by decide +kernel

end AustrianLawLean.AussStrG.Rekurs
