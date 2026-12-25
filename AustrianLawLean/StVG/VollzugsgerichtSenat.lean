import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.JN.Abstimmung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafvollzug: Senate des Vollzugsgerichts und fachkundige Laienrichter (§§ 18 bis 18d StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 18 (`NOR40167985`), § 18a (`NOR40281198`), davor `NOR40203095`,
§ 18b (`NOR40281199`), davor `NOR40156037`, § 18c (`NOR40281200`), seit 1. November 2026, davor `NOR40269750` ab 1. Jänner 2026, und § 18d (`NOR40269751`), seit 1. Jänner 2026.

Die Mehrheit rechnet wie in der Jurisdiktionsnorm (`JN.Abstimmung.mehrheit`); die Reihenfolge der Stimmen weicht ab und ist hier eigens geregelt.

Zitate:
* **§ 18 StVG:**
  * § 18 Abs 1 Satz 1: „Im Verfahren nach den §§ 16 Abs. 3 und 16a steht die Entscheidung einem Senat zu.“
  * § 18 Abs 1 Satz 2: „Die Senate setzen sich aus zwei Richtern, von denen einer den Vorsitz führt, und einem fachkundigen Laienrichter zusammen.“
  * § 18 Abs 3 Satz 1: „Von der Entscheidung im Beschwerdeverfahren ist ausgeschlossen“
  * § 18 Abs 3 Z 1: „ein fachkundiger Laienrichter, wenn er an der in Beschwerde gezogenen Entscheidung mitgewirkt hat;“
  * § 18 Abs 3 Z 2: „ein Mitglied des Vollzugssenates, wenn andere Gründe vorliegen, die geeignet sind, seine volle Unbefangenheit in Zweifel zu setzen.“
  * § 18 Abs 4: „Der Vorsitzende hat für jede Beschwerdesache ein Senatsmitglied zum Referenten zu bestellen, die Sitzungen des Senates nach Bedarf anzuberaumen, die zur Vorbereitung der Sitzung dienenden Verfügungen zu treffen und die Sitzungen zu leiten.“
  * § 18 Abs 5 Satz 1: „Ein Senat ist beschlussfähig, wenn alle Mitglieder anwesend sind.“
  * § 18 Abs 5 Satz 2: „Verhinderte Mitglieder des Senates sind durch die Ersatzmitglieder in der in der Geschäftsverteilung festgelegten Reihenfolge zu vertreten.“
  * § 18 Abs 6 Satz 1: „Jeder Abstimmung hat eine Beratung vorauszugehen.“
  * § 18 Abs 6 Satz 2: „Der fachkundige Laienrichter gibt seine Stimme vor den Richtern ab.“
  * § 18 Abs 6 Satz 3: „Der Vorsitzende stimmt zuletzt ab.“
  * § 18 Abs 6 Satz 4: „Das Gericht entscheidet mit der Mehrheit der Stimmen.“
  * § 18 Abs 6 Satz 5: „Eine Stimmenthaltung ist unzulässig.“
  * § 18 Abs 7: „Über die Beratung und Abstimmung ist ein Protokoll zu führen.“
  * § 18 Abs 8 Satz 1: „Der Vorsitzende kann die Beratung und Beschlussfassung über die Zurückweisung von Beschwerden durch Einholung der Zustimmung der anderen Mitglieder des Senates im Umlaufweg ersetzen, wenn keines dieser Mitglieder widerspricht.“
  * § 18 Abs 8 Satz 2: „Die Zustimmung kann nur schriftlich erteilt werden.“
* **§ 18a StVG:**
  * § 18a Abs 1 Satz 1: „Die Tätigkeit als fachkundiger Laienrichter und Ersatzlaienrichter ist eine dienstliche Aufgabe.“
  * § 18a Abs 1 Satz 2: „Die fachkundigen Laienrichter und Ersatzlaienrichter sind in Ausübung ihres Amtes unabhängig; sie haben hiebei die mit dem Richteramt verbundenen Befugnisse in vollem Umfang.“
  * § 18a Abs 2 Satz 1: „Fachkundige Laienrichter müssen österreichische Staatsbürger sein.“
  * § 18a Abs 2 Satz 2: „Sie dürfen nicht wegen einer vorsätzlich begangenen strafbaren Handlung rechtskräftig verurteilt worden sein, außer die Strafe ist getilgt.“
  * § 18a Abs 2 Satz 3: „Als fachkundige Laienrichter dürfen nur Bundesbedienstete des Dienststandes aus dem Kreis der Anstaltsleiter, deren Stellvertreter oder sonstiger erfahrener Strafvollzugsbediensteter bestellt werden.“
  * § 18a Abs 3 Satz 1: „Der Bundesminister für Justiz hat nach Einholung eines Vorschlages des Präsidenten des Oberlandesgerichts die erforderliche Anzahl von fachkundigen Laienrichtern jeweils für die Dauer von sechs Jahren zu bestellen.“
  * § 18a Abs 3 Satz 2: „Für jeden Laienrichter sind mindestens zwei Ersatzlaienrichter zu bestellen.“
  * § 18a Abs 3 Satz 3: „Der Ersatzlaienrichter hat den fachkundigen Laienrichter im Fall von dessen Verhinderung zu vertreten.“
  * § 18a Abs 4 Satz 1: „Die erste Funktionsperiode beginnt mit 1. Jänner 2014. Die fachkundigen Laienrichter sind vor Antritt ihres Amtes vom Präsidenten des Oberlandesgerichts zu beeiden.“
  * § 18a Abs 4 Satz 2: „Das Amt beginnt mit der Angelobung.“
  * § 18a Abs 4 Satz 3: „Eine Wiederbestellung ist zulässig.“
  * § 18a Abs 5 Satz 1: „Die fachkundigen Laienrichter und Ersatzlaienrichter haben dem Präsidenten des Gerichts (dem Vorsitzenden des Senates) umgehend bekanntzugeben:“
  * § 18a Abs 5 Z 1: „jeden Umstand, der sie daran hindert, einer Ladung als fachkundiger Laienrichter nachzukommen,“
  * § 18a Abs 5 Z 2: „das Eintreten einer länger dauernden Verhinderung an ihrer Amtsausübung.“
  * § 18a Abs 6: „Die von den fachkundigen Laienrichtern zur Wahrnehmung ihrer Funktion unternommenen Reisen sind nach Maßgabe der Reisegebührenvorschrift 1955, BGBl. Nr. 133, wie Dienstreisen zu vergüten, wobei als Dienstort der Dienstort der Haupttätigkeit gilt.“
* **§ 18b StVG:**
  * § 18b Abs 1: „Das Amt als fachkundiger Laienrichter oder Ersatzlaienrichter ruht während der Zeit einer (vorläufigen) Suspendierung, einstweiligen Enthebung oder Außerdienststellung sowie während eines Urlaubs von mehr als drei Monaten und der Ableistung eines Wehr-, Ausbildungs- oder Zivildienstes.“
  * § 18b Abs 2 Satz 1: „Das Amt als fachkundiger Laienrichter oder Ersatzlaienrichter endet“
  * § 18b Abs 2 Z 1: „mit Ablauf der Bestelldauer, wenn aber die Bestellung des nachfolgenden fachkundigen Laienrichters oder Ersatzlaienrichters nach diesem Zeitpunkt erfolgt, mit dem Amtsantritt des nachfolgenden fachkundigen Laienrichters oder Ersatzlaienrichters,“
  * § 18b Abs 2 Z 2: „durch Tod,“
  * § 18b Abs 2 Z 3: „mit dem Ausscheiden aus dem Dienststand,“
  * § 18b Abs 2 Z 4: „durch Amtsenthebung oder“
  * § 18b Abs 2 Z 5: „mit der rechtskräftigen Verhängung einer anderen Disziplinarstrafe als des Verweises.“
  * § 18b Abs 3 Satz 1: „Ein fachkundiger Laienrichter oder Ersatzlaienrichter ist seines Amtes zu entheben, wenn dieser“
  * § 18b Abs 3 Z 1: „eine der gesetzlichen Bestellungsvoraussetzungen verliert,“
  * § 18b Abs 3 Z 2: „auf Grund seiner gesundheitlichen Verfassung seine richterlichen Aufgaben nicht mehr erfüllen kann,“
  * § 18b Abs 3 Z 3: „die ihm obliegenden Amtspflichten als fachkundiger Laienrichter oder Ersatzlaienrichter grob verletzt oder vernachlässigt hat,“
  * § 18b Abs 3 Z 4: „ein Verhalten setzt, das mit dem Ansehen des Amtes unvereinbar ist, oder“
  * § 18b Abs 3 Z 5: „selbst um seine Amtsenthebung ersucht.“
  * § 18b Abs 4: „Über die Enthebung nach Abs. 3 Z 1, 2, 4 und 5 hat das Gericht, das im Sinne des § 90 RStDG, BGBl. Nr. 305/1961, Dienstgericht wäre, in dem nach § 93 Abs. 1 RStDG vorgesehenen Verfahren, über die Enthebung nach Abs. 3 Z 3 das Gericht, das im Sinne des § 111 RStDG Disziplinargericht wäre, in dem nach §§ 112 bis 120, 122 bis 149, 151, 152 lit. a, 153, 154, 155 Abs. 1, 157, 161 bis 165 RStDG vorgesehenen Verfahren mit der Maßgabe zu entscheiden, dass außer der Enthebung keine Strafe verhängt werden darf.“
* **§ 18c StVG:**
  * § 18c Abs 1 Satz 1: „In Verfahren nach § 16 Abs. 2 Z 12, sofern die Strafzeit mehr als drei Jahre beträgt oder bei lebenslangen Freiheitsstrafen, steht die Entscheidung einem Senat zu.“
  * § 18c Abs 1 Satz 2: „Der Senat setzt sich aus einem Richter, welcher den Vorsitz führt, und zwei fachkundigen Laienrichtern zusammen.“
  * § 18c Abs 1 Satz 3: „Der Senat entscheidet über die bedingte Entlassung und die damit zusammenhängenden Anordnungen, sofern es sich nicht ausschließlich um die Erteilung von Weisungen oder die Bestellung eines Bewährungshelfers handelt, und über den Widerruf der bedingten Entlassung.“
  * § 18c Abs 1 Satz 4: „In den übrigen Fällen sowie über eine Zurückweisung eines Antrags, welcher die zeitliche Voraussetzung (§ 46 Abs. 1 StGB) nicht erfüllt oder von einer nicht berechtigten Person eingebracht wurde (§ 152 Abs. 1), entscheidet der Vorsitzende allein.“
  * § 18c Abs 2 Satz 1: „Von der Entscheidung in Verfahren gemäß Abs. 1 ist ausgeschlossen:“
  * § 18c Abs 2 Z 1: „ein fachkundiger Laienrichter, der sich in diesem Verfahren nach § 152 Abs. 2 geäußert hat oder nach § 152a Abs. 2 gehört wurde, oder der gegenüber einer Person, die eine solche Stellungnahme abgegeben hat, weisungsgebunden ist;“
  * § 18c Abs 2 Z 2: „ein Mitglied des Senates, wenn andere Gründe vorliegen, die geeignet sind, seine volle Unbefangenheit in Zweifel zu ziehen.“
  * § 18c Abs 3: „Der Vorsitzende hat für jedes Verfahren die Sitzungen des Senates nach Bedarf anzuberaumen, die zur Vorbereitung der Sitzung dienenden Verfügungen zu treffen und die Sitzungen zu leiten.“
  * § 18c Abs 4 Satz 1: „Ein Senat ist beschlussfähig, wenn alle Mitglieder anwesend sind.“
  * § 18c Abs 4 Satz 2: „Verhinderte Mitglieder des Senates sind durch die Ersatzmitglieder in der in der Geschäftsverteilung festgelegten Reihenfolge zu vertreten.“
  * § 18c Abs 5 Satz 1: „Jeder Abstimmung hat eine Beratung vorauszugehen.“
  * § 18c Abs 5 Satz 2: „Die fachkundigen Laienrichter geben ihre Stimme vor dem Richter ab.“
  * § 18c Abs 5 Satz 3: „Das Gericht entscheidet mit der Mehrheit der Stimmen.“
  * § 18c Abs 5 Satz 4: „Eine Stimmenthaltung ist unzulässig.“
  * § 18c Abs 6 Satz 1: „Über die Beratung und Abstimmung ist ein Protokoll zu führen.“
* **§ 18d StVG:**
  * § 18d Abs 1 Satz 1: „Die Tätigkeit als fachkundiger Laienrichter gemäß Abs. 2 Z 1 ist eine dienstliche Aufgabe.“
  * § 18d Abs 1 Satz 2: „Das Amt des fachkundigen Laienrichters gemäß Abs. 2 Z 2 ist ein Ehrenamt.“
  * § 18d Abs 1 Satz 3: „Die fachkundigen Laienrichter und Ersatzlaienrichter sind in Ausübung ihres Amtes unabhängig; sie haben hiebei die mit dem Richteramt verbundenen Befugnisse in vollem Umfang.“
  * § 18d Abs 2 Satz 1: „Fachkundige Laienrichter müssen österreichische Staatsbürger sein.“
  * § 18d Abs 2 Satz 2: „Sie dürfen nicht wegen einer vorsätzlich begangenen strafbaren Handlung rechtskräftig verurteilt worden sein, außer die Strafe ist getilgt.“
  * § 18d Abs 2 Satz 3: „Als fachkundige Laienrichter sind zu bestellen:“
  * § 18d Abs 2 Z 1: „ein Bundesbediensteter des Dienststandes aus dem Kreis der Anstaltsleiter, deren Stellvertreter oder sonstiger erfahrener Strafvollzugsbediensteter sowie“
  * § 18d Abs 2 Z 2: „eine im Geschäftsfeld der Bewährungshilfe erfahrene und hauptamtlich tätige Person aus einer Dienst- und Geschäftsstelle für Bewährungshilfe oder einer Vereinigung, die mit Aufgaben der Bewährungshilfe betraut ist.“
  * § 18d Abs 3 Satz 1: „§ 18a Abs. 3, Abs. 4 zweiter bis vierter Satz und Abs. 5 sowie § 18b Abs. 4 sind anzuwenden, bei fachkundigen Laienrichtern gemäß Abs. 2 Z 1 zusätzlich auch § 18a Abs. 6 und § 18b Abs. 1 bis 3.“
  * § 18d Abs 3 Satz 2: „Für fachkundige Laienrichter gemäß Abs. 2 Z 2 gilt § 18b Abs. 1 bis 3 sinngemäß.“
  * § 18d Abs 3 Satz 3: „Die erste Funktionsperiode beginnt mit 1. Jänner 2026.“
  * § 18d Abs 4: „Fachkundige Laienrichter gemäß Abs. 2 Z 2 haben Anspruch auf Ersatz der Reise- und Aufenthaltskosten entsprechend den für Zeugen geltenden Bestimmungen des GebAG.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `StVG §18`, `§18a` bis `§18d`, keine Treffer.

## Spannungen


**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Weisungen und Bewährungshelfer seit 1. November 2026.** Bis 31. Oktober 2026 entschied der Senat auch über Anordnungen, die nur Weisungen oder die Bewährungshelferbestellung betreffen; allein entschied der Vorsitzende nur über die Zurückweisung (§ 18c Abs 7 alt). Seit 1. November 2026 entscheidet er darüber allein (`stvgSenatNurEntlassungUndWiderruf`).

## Befunde

* **Senat nach § 18c nur bei mehr als drei Jahren oder lebenslang (`stvgSenatErstUeberDreiJahre`).**
* **Die Mehrheit zählt sämtliche Stimmen, eine Enthaltung gibt es nicht (`stvgSenatZweiVonDrei`).**

**Annahme:** Ob Ersatzmitglieder eintreten, ist eine Frage der Geschäftsverteilung und nicht modelliert.

## Nicht modelliert

* Referent, Sitzungsleitung, Protokoll, Beeidigung, Vergütung der Reisen und die Verweisungen auf das RStDG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 18d StVG (Senate für Beschwerden und bedingte Entlassung, Ausschluss, Mehrheit, Laienrichter: Bestellung, Ruhen, Ende, Enthebung) | `stvgSenatErstUeberDreiJahre`, `stvgSenatNurEntlassungUndWiderruf`, `stvgSenatZweiVonDrei`

namespace AustrianLawLean.StVG.VollzugsgerichtSenat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Geltung
open AustrianLawLean.StVG.Strafzeit (Strafzeit)

/-! ## § 18: Senate in Beschwerdeverfahren -/

/-- Stellung im Senat. -/
inductive Mitglied where
  | laienrichter
  | richter
  | vorsitzender
  deriving DecidableEq, Repr

/-- Besetzung des Beschwerdesenates: Vorsitzender, ein Richter, ein fachkundiger Laienrichter.
@key p18/abs1/satz1
@key p18/abs1/satz2
@nicht-modelliert p18/abs1/satz3: Anmerkung des RIS zur Aufhebung des Abs 2 -/
def beschwerdesenat : List Mitglied := [.laienrichter, .richter, .vorsitzender]

/-- Ist ein Mitglied im Beschwerdeverfahren ausgeschlossen? Der Laienrichter, wenn er an der angefochtenen Entscheidung mitgewirkt hat; jedes Mitglied bei anderen Befangenheitsgründen.
@key p18/abs3/satz1
@key p18/abs3/z1
@key p18/abs3/z2 -/
def ausgeschlossenNachP18 (m : Mitglied) (anEntscheidungMitgewirkt : Bool) (andereBefangenheitsgruende : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (m == .laienrichter && anEntscheidungMitgewirkt)) andereBefangenheitsgruende

/-- Beschlussfähig, wenn alle Mitglieder anwesend sind.
@key p18/abs5/satz1
@nicht-modelliert p18/abs4: Aufgaben des Vorsitzenden (Referent, Sitzungsleitung)
@nicht-modelliert p18/abs5/satz2: Vertretung nach der Geschäftsverteilung -/
def beschlussfaehig (anwesend mitglieder : Nat) : Bool := anwesend == mitglieder

/-- Reihenfolge der Stimmabgabe: Laienrichter vor den Richtern, der Vorsitzende zuletzt.
@key p18/abs6/satz2
@key p18/abs6/satz3
@nicht-modelliert p18/abs6/satz1: Beratung vor der Abstimmung
@nicht-modelliert p18/abs7: Protokollpflicht -/
def stimmrang (m : Mitglied) : Nat :=
  match m with
  | .laienrichter => 0
  | .richter => 1
  | .vorsitzender => 2

/-- Entscheidung mit der Mehrheit sämtlicher Stimmen; `none`, wenn jemand sich enthält (unzulässig).
@key p18/abs6/satz4
@key p18/abs6/satz5 -/
def abstimmung (stimmen : List (Option Bool)) : Option Bool :=
  if stimmen.any (·.isNone) then none
  else some (AustrianLawLean.JN.Abstimmung.mehrheit (stimmen.countP (· == some true)) stimmen.length)

/-- Darf die Zurückweisung im Umlaufweg beschlossen werden? Nur bei Zurückweisung, ohne Widerspruch eines anderen Mitglieds und mit schriftlicher Zustimmung.
@key p18/abs8/satz1
@key p18/abs8/satz2 -/
def umlaufZulaessig (zurueckweisung einMitgliedWiderspricht zustimmungSchriftlich : Bool) : Bool :=
  zurueckweisung && !einMitgliedWiderspricht && zustimmungSchriftlich

/-! ## § 18c: Senate für die bedingte Entlassung -/

/-- Was im Verfahren nach § 16 Abs 2 Z 12 zu entscheiden ist. -/
inductive Sache where
  /-- Die bedingte Entlassung. -/
  | entlassung
  /-- Anordnungen, die ausschließlich Weisungen oder einen Bewährungshelfer betreffen. -/
  | nurWeisungenOderBewaehrungshelfer
  /-- Andere mit der Entlassung zusammenhängende Anordnungen. -/
  | sonstigeAnordnung
  /-- Widerruf der bedingten Entlassung. -/
  | widerruf
  /-- Zurückweisung eines verfrühten oder unberechtigten Antrags. -/
  | zurueckweisung
  /-- Die übrigen Fälle (etwa die Endgültigkeit). -/
  | uebriges
  deriving DecidableEq, Repr

/-- Wer in der Sache entscheidet. -/
inductive Besetzung where
  /-- Senat aus einem Richter als Vorsitzendem und zwei fachkundigen Laienrichtern. -/
  | senat
  /-- Der Vorsitzende allein. -/
  | vorsitzenderAllein
  /-- Kein Senatsfall: der Einzelrichter nach § 16 Abs 1. -/
  | einzelrichter
  /-- Nicht nach § 16: Die Zuständigkeit richtet sich nach § 179; die Besetzung rechnet das Modell dann nicht. -/
  | nachP179
  deriving DecidableEq, Repr

/-- Besetzung nach Strafzeit, Sache und Tag; `none` vor dem 1. Jänner 2026. `abweichendNachP179`: Die Zuständigkeit richtet sich abweichend nach § 179 (Vorbehalt in § 16 Abs 2 Z 12, siehe `StVG.Vollzugsgericht`);
    dann gilt nicht diese Regel (`nachP179`).
@key p18c/abs1/satz1
@key p18c/abs1/satz2
@key p18c/abs1/satz3
@key p18c/abs1/satz4 -/
def besetzung (tag : Datum) (s : Strafzeit) (lebenslang : Bool) (sache : Sache) (abweichendNachP179 : Bool) : Option Besetzung :=
  (fassung standP18c tag).map fun f =>
    if abweichendNachP179 then .nachP179
    else if !(lebenslang || s.uebersteigt 36) then .einzelrichter
    else match f, sache with
      | _, .zurueckweisung => .vorsitzenderAllein
      | .neu, .entlassung => .senat
      | .neu, .sonstigeAnordnung => .senat
      | .neu, .widerruf => .senat
      | .neu, _ => .vorsitzenderAllein
      | .alt, _ => .senat

/-- Ausschluss in den Verfahren nach § 18c: der Laienrichter, der sich nach § 152 Abs 2 geäußert hat, nach § 152a Abs 2 gehört wurde oder einer solchen Person weisungsgebunden ist; jedes Mitglied bei Befangenheitsgründen.
@key p18c/abs2/satz1
@key p18c/abs2/z1
@key p18c/abs2/z2
@nicht-modelliert p18c/abs3: Sitzungsleitung
@nicht-modelliert p18c/abs4/satz2: Vertretung nach der Geschäftsverteilung -/
def ausgeschlossenNachP18c (m : Mitglied) (hatStellungGenommen wurdeGehoert weisungsgebunden : Bool) (befangenheitsgruende : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (m == .laienrichter && (hatStellungGenommen || wurdeGehoert || weisungsgebunden))) befangenheitsgruende

/-- Der Senat nach § 18c: zwei Laienrichter geben ihre Stimme vor dem Richter ab.
@key p18c/abs4/satz1
@key p18c/abs5/satz2
@key p18c/abs5/satz3
@key p18c/abs5/satz4
@nicht-modelliert p18c/abs5/satz1: Beratung vor der Abstimmung
@nicht-modelliert p18c/abs6/satz1: Protokollpflicht
@nicht-modelliert p18c/abs6/satz2: Anmerkung des RIS -/
def entlassungssenat : List Mitglied := [.laienrichter, .laienrichter, .vorsitzender]

/-! ## §§ 18a, 18b: fachkundige Laienrichter -/

/-- Bestellungsvoraussetzungen: österreichische Staatsbürgerschaft, keine nicht getilgte Verurteilung wegen vorsätzlicher Tat, Bundesbedienstete des Dienststandes aus dem genannten Kreis.
@key p18a/abs2/satz1
@key p18a/abs2/satz2
@key p18a/abs2/satz3
@nicht-modelliert p18a/abs1/satz1: die Tätigkeit ist dienstliche Aufgabe
@nicht-modelliert p18a/abs1/satz2: Unabhängigkeit und Befugnisse -/
def bestellbar (oesterreicher vorsaetzlichVerurteilt getilgt bundesbediensteterImKreis : Bool) : Bool :=
  oesterreicher && (!vorsaetzlichVerurteilt || getilgt) && bundesbediensteterImKreis

/-- Bestelldauer sechs Jahre.
@key p18a/abs3/satz1
@key p18a/abs4/satz1
@nicht-modelliert p18a/abs3/satz3: Vertretung im Verhinderungsfall -/
def bestellungEndet (beginn : Datum) : Datum := beginn.plusJahre 6

/-- Mindestens zwei Ersatzlaienrichter je Laienrichter.
@key p18a/abs3/satz2 -/
def genugErsatz (anzahl : Nat) : Bool := decide (2 ≤ anzahl)

/-- Muss der Umstand dem Gericht umgehend bekanntgegeben werden? Jedes Ladungshindernis und jede länger dauernde Verhinderung.
@key p18a/abs5/satz1
@key p18a/abs5/z1
@key p18a/abs5/z2
@nicht-modelliert p18a/abs6: Reisevergütung nach der Reisegebührenvorschrift -/
def bekanntgabepflicht (ladungshindernis laengereVerhinderung : Bool) : Bool := ladungshindernis || laengereVerhinderung

/-- Stand des Amtes. -/
inductive Amtsstand where
  | nichtAngetreten
  | aktiv
  | ruht
  | beendet
  deriving DecidableEq, Repr

/-- Umstände, die das Amt betreffen. -/
structure Lage where
  /-- Angelobt. -/
  angelobt : Bool
  /-- Suspendiert, einstweilig enthoben oder außer Dienst gestellt. -/
  suspendiertOderAussergestellt : Bool
  /-- Urlaub von mehr als drei Monaten. -/
  urlaubUeberDreiMonate : Bool
  /-- Wehr-, Ausbildungs- oder Zivildienst. -/
  wehrOderZivildienst : Bool
  /-- Beendigungsgrund nach Abs 2 eingetreten. -/
  endeEingetreten : Bool

/-- Das Amt beginnt mit der Angelobung, ruht bei Suspendierung, langem Urlaub oder Dienst, und endet bei einem Beendigungsgrund.
@key p18a/abs4/satz2
@key p18a/abs4/satz3
@key p18b/abs1 -/
def amtsstand (l : Lage) : Amtsstand :=
  if l.endeEingetreten then .beendet
  else if !l.angelobt then .nichtAngetreten
  else if l.suspendiertOderAussergestellt || l.urlaubUeberDreiMonate || l.wehrOderZivildienst then .ruht
  else .aktiv

/-- Ende mit Ablauf der Bestelldauer; wird die Nachfolge erst danach bestellt, mit deren Amtsantritt.
@key p18b/abs2/satz1
@key p18b/abs2/z1 -/
def amtEndetNachAblauf (ablauf nachfolgebestellung nachfolgeantritt : Datum) : Datum :=
  if Datum.lt ablauf nachfolgebestellung then nachfolgeantritt else ablauf

/-- Andere Beendigungsgründe.
@key p18b/abs2/z2
@key p18b/abs2/z3
@key p18b/abs2/z4
@key p18b/abs2/z5 -/
inductive Beendigungsgrund where
  | tod
  | ausscheidenAusDemDienststand
  | amtsenthebung
  | disziplinarstrafeAusserVerweis
  deriving DecidableEq, Repr

/-- Enthebungsgründe (§ 18b Abs 3).
@key p18b/abs3/satz1
@key p18b/abs3/z1
@key p18b/abs3/z2
@key p18b/abs3/z3
@key p18b/abs3/z4
@key p18b/abs3/z5 -/
inductive Enthebungsgrund where
  | verlustDerVoraussetzungen
  | gesundheit
  | grobePflichtverletzung
  | ansehenswidrigesVerhalten
  | eigenesErsuchen
  deriving DecidableEq, Repr

/-- Welches Gericht über die Enthebung entscheidet. -/
inductive Enthebungsgericht where
  | dienstgericht
  | disziplinargericht
  deriving DecidableEq, Repr

/-- Grobe Pflichtverletzung: Disziplinargericht; alle anderen Gründe: Dienstgericht. Vor dem 1. November 2026 gab es den Grund „eigenes Ersuchen“ nicht.
@key p18b/abs4 -/
def enthebungsgericht (tag : Datum) (g : Enthebungsgrund) : Option Enthebungsgericht :=
  match fassung standP16 tag with
  | none => none
  | some f =>
    if f = .alt ∧ g = .eigenesErsuchen then none
    else some (if g = .grobePflichtverletzung then .disziplinargericht else .dienstgericht)

/-! ## § 18d: Laienrichter der Senate für die bedingte Entlassung -/

/-- Die zwei Arten der Laienrichter nach § 18d Abs 2. -/
inductive Laienrichterart where
  /-- Bundesbedienstete aus dem Strafvollzug (Z 1). -/
  | strafvollzug
  /-- Hauptamtlich in der Bewährungshilfe Tätige (Z 2). -/
  | bewaehrungshilfe
  deriving DecidableEq, Repr

/-- Bestellbar nach § 18d: Staatsbürgerschaft, Unbescholtenheit (oder Tilgung) und die Voraussetzung der Art.
@key p18d/abs1/satz3
@key p18d/abs2/satz1
@key p18d/abs2/satz2
@key p18d/abs2/satz3
@key p18d/abs2/z1
@key p18d/abs2/z2
@nicht-modelliert p18d/abs1/satz1: dienstliche Aufgabe (Z 1)
@nicht-modelliert p18d/abs1/satz2: Ehrenamt (Z 2) -/
def bestellbarNachP18d (oesterreicher vorsaetzlichVerurteilt getilgt erfuelltArtVoraussetzung : Bool) : Bool :=
  oesterreicher && (!vorsaetzlichVerurteilt || getilgt) && erfuelltArtVoraussetzung

/-- Verwiesene Bestimmungen. -/
inductive Verweisung where
  /-- Bestelldauer und Ersatz (§ 18a Abs 3). -/
  | bestellung
  /-- Beginn und Wiederbestellung (§ 18a Abs 4 Satz 2 bis 4). -/
  | amtsbeginn
  /-- Bekanntgabepflichten (§ 18a Abs 5). -/
  | bekanntgabe
  /-- Reisevergütung (§ 18a Abs 6). -/
  | reisen
  /-- Ruhen, Ende, Enthebung (§ 18b Abs 1 bis 3). -/
  | ruhenUndEnde
  /-- Zuständigkeit für die Enthebung (§ 18b Abs 4). -/
  | enthebungsverfahren
  deriving DecidableEq, Repr

/-- Gilt die Bestimmung für die Art? Die Reisevergütung nach § 18a Abs 6 nur für Z 1, alles andere für beide.
@key p18d/abs3/satz1
@key p18d/abs3/satz2 -/
def anwendbar (art : Laienrichterart) (v : Verweisung) : Bool :=
  match v, art with
  | .reisen, .bewaehrungshilfe => false
  | _, _ => true

/-- Beginn der ersten Funktionsperiode.
@key p18d/abs3/satz3 -/
def ersteFunktionsperiode : Datum := ⟨2026, 1, 1⟩

/-- Ersatz der Reise- und Aufenthaltskosten nach dem GebAG nur für die Bewährungshilfe-Laienrichter.
@key p18d/abs4 -/
def reisekostenNachGebAG (art : Laienrichterart) : Bool := art == .bewaehrungshilfe

/-! ## Sätze -/

/-- Genau drei Jahre sind kein Senatsfall, ein Tag mehr und lebenslang schon. -/
theorem stvgSenatErstUeberDreiJahre :
    besetzung ⟨2026, 11, 1⟩ ⟨36, 0⟩ false .entlassung false = some .einzelrichter ∧ besetzung ⟨2026, 11, 1⟩ ⟨36, 1⟩ false .entlassung false = some .senat
      ∧ besetzung ⟨2026, 11, 1⟩ ⟨0, 0⟩ true .widerruf false = some .senat ∧ besetzung ⟨2025, 12, 31⟩ ⟨48, 0⟩ false .entlassung false = none := by decide

/-- Weisungen allein: seit 1. November 2026 der Vorsitzende, davor der Senat; Zurückweisung immer der Vorsitzende. -/
theorem stvgSenatNurEntlassungUndWiderruf :
    besetzung ⟨2026, 11, 1⟩ ⟨48, 0⟩ false .nurWeisungenOderBewaehrungshelfer false = some .vorsitzenderAllein
      ∧ besetzung ⟨2026, 10, 31⟩ ⟨48, 0⟩ false .nurWeisungenOderBewaehrungshelfer false = some .senat
      ∧ besetzung ⟨2026, 11, 1⟩ ⟨48, 0⟩ false .sonstigeAnordnung false = some .senat
      ∧ besetzung ⟨2026, 11, 1⟩ ⟨48, 0⟩ false .uebriges false = some .vorsitzenderAllein
      ∧ besetzung ⟨2026, 10, 31⟩ ⟨48, 0⟩ false .zurueckweisung false = some .vorsitzenderAllein := by decide

/-- Zwei von drei Stimmen reichen, eine von drei nicht; eine Enthaltung ist unzulässig. -/
theorem stvgSenatZweiVonDrei :
    abstimmung [some true, some true, some false] = some true ∧ abstimmung [some true, some false, some false] = some false
      ∧ abstimmung [some true, none, some true] = none ∧ beschwerdesenat.length = 3 ∧ entlassungssenat.length = 3
      ∧ (beschwerdesenat.map stimmrang) = [0, 1, 2] ∧ beschlussfaehig 2 3 = false ∧ beschlussfaehig 3 3 = true := by decide

/-- Ausschluss, Umlauf, Bestellung, Amtsende, Enthebung. -/
theorem stvgLaienrichterBeispiele :
    ausgeschlossenNachP18 .laienrichter true .nein = .ja ∧ ausgeschlossenNachP18 .richter true .nein = .nein
      ∧ ausgeschlossenNachP18c .laienrichter false false true .nein = .ja ∧ ausgeschlossenNachP18c .vorsitzender true true true .nein = .nein
      ∧ umlaufZulaessig true false true = true ∧ umlaufZulaessig false false true = false ∧ umlaufZulaessig true true true = false
      ∧ bestellbar true true false true = false ∧ bestellbar true true true true = true ∧ genugErsatz 1 = false ∧ genugErsatz 2 = true
      ∧ bekanntgabepflicht false true = true ∧ bekanntgabepflicht false false = false
      ∧ bestellungEndet ⟨2026, 1, 1⟩ = ⟨2032, 1, 1⟩ ∧ amtEndetNachAblauf ⟨2032, 1, 1⟩ ⟨2032, 3, 1⟩ ⟨2032, 4, 1⟩ = ⟨2032, 4, 1⟩
      ∧ amtEndetNachAblauf ⟨2032, 1, 1⟩ ⟨2031, 12, 1⟩ ⟨2032, 4, 1⟩ = ⟨2032, 1, 1⟩
      ∧ amtsstand ⟨true, false, true, false, false⟩ = .ruht ∧ amtsstand ⟨false, false, false, false, false⟩ = .nichtAngetreten
      ∧ amtsstand ⟨true, false, false, false, true⟩ = .beendet ∧ amtsstand ⟨true, false, false, false, false⟩ = .aktiv := by decide

/-- Enthebung und § 18d. -/
theorem stvgEnthebungUndArten :
    enthebungsgericht ⟨2026, 11, 1⟩ .grobePflichtverletzung = some .disziplinargericht
      ∧ enthebungsgericht ⟨2026, 11, 1⟩ .eigenesErsuchen = some .dienstgericht ∧ enthebungsgericht ⟨2026, 10, 31⟩ .eigenesErsuchen = none
      ∧ anwendbar .bewaehrungshilfe .reisen = false ∧ anwendbar .bewaehrungshilfe .ruhenUndEnde = true ∧ anwendbar .strafvollzug .reisen = true
      ∧ reisekostenNachGebAG .bewaehrungshilfe = true ∧ reisekostenNachGebAG .strafvollzug = false ∧ bestellbarNachP18d false false false true = false
      ∧ ersteFunktionsperiode = ⟨2026, 1, 1⟩ := by decide

/-- Die Zusammensetzung beider Senate, der Ausschluss und die Bestellung nach § 18d. -/
theorem stvgSenatsbesetzungUndAusschluss :
    entlassungssenat = [.laienrichter, .laienrichter, .vorsitzender] ∧ beschwerdesenat = [.laienrichter, .richter, .vorsitzender]
      ∧ ausgeschlossenNachP18c .laienrichter true false false .nein = .ja ∧ ausgeschlossenNachP18c .laienrichter false true false .nein = .ja
      ∧ ausgeschlossenNachP18c .laienrichter false false false .nein = .nein ∧ ausgeschlossenNachP18c .laienrichter false false false .ja = .ja
      ∧ amtEndetNachAblauf ⟨2032, 1, 1⟩ ⟨2032, 1, 1⟩ ⟨2032, 4, 1⟩ = ⟨2032, 1, 1⟩
      ∧ bestellbarNachP18d true false false true = true ∧ bestellbarNachP18d true true false true = false
      ∧ bestellbarNachP18d true true true true = true ∧ bestellbarNachP18d true false false false = false
      ∧ bestellbarNachP18d false false false true = false := by decide

/-- Richtet sich die Zuständigkeit nach § 179, gilt die Besetzungsregel des § 18c hier nicht, auch nicht bei lebenslanger Strafe. -/
theorem stvgSenatNichtBeiP179 :
    besetzung ⟨2026, 11, 1⟩ ⟨48, 0⟩ false .widerruf true = some .nachP179 ∧ besetzung ⟨2026, 11, 1⟩ ⟨0, 0⟩ true .entlassung true = some .nachP179
      ∧ besetzung ⟨2025, 12, 31⟩ ⟨48, 0⟩ false .widerruf true = none := by decide

end AustrianLawLean.StVG.VollzugsgerichtSenat
