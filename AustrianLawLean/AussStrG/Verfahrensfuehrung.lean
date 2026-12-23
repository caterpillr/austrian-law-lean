import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung

/-!
# Verfahrensführung, Gehör, Amtswegigkeit, Säumnis (§§ 13 bis 17 AußStrG)

Fortgang, Belehrung, rechtliches Gehör, Untersuchungsgrundsatz und die Säumnisfolge des § 17.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 13 (`NOR40192604`), § 14 (`NOR40046642`), § 15 (`NOR40046643`), § 16 (`NOR40046644`), § 17 (`NOR40046645`).

Zitate:
* **§ 13 AußStrG:**
  * § 13 Abs 1 Satz 1: „Das Gericht hat von Amts wegen für den Fortgang des Verfahrens zu sorgen und dieses so zu gestalten, dass eine erschöpfende Erörterung und gründliche Beurteilung des Verfahrensgegenstands und eine möglichst kurze Verfahrensdauer gewährleistet sind.“
  * § 13 Abs 1 Satz 2: „Die Parteien haben das Gericht dabei zu unterstützen.“
  * § 13 Abs 2: „Verfahren, die eine schutzberechtigte Person betreffen, sind so zu führen, dass deren Wohl bestmöglich gewahrt wird.“
  * § 13 Abs 3: „Das Gericht hat in jeder Lage des Verfahrens auf eine einvernehmliche Regelung zwischen den Parteien hinzuwirken.“
* **§ 14 AußStrG:**
  * § 14 Satz 1: „Die Bestimmungen der Zivilprozessordnung über die Anleitungs- und Belehrungspflicht sind anzuwenden.“
  * § 14 Satz 2: „Darüber hinaus hat das Gericht die Parteien, die nicht durch einen Rechtsanwalt oder Notar vertreten sind, über die bei dem Gegenstand des Verfahrens in Betracht kommenden besonderen Vorbringen und Beweisanbote zu belehren, die der zweckentsprechenden Rechtsverfolgung oder Rechtsverteidigung dienen können, und sie zur Vornahme der sich anbietenden derartigen Verfahrenshandlungen anzuleiten.“
* **§ 15 AußStrG:**
  * § 15: „Den Parteien ist Gelegenheit zu geben, von dem Gegenstand, über den das Gericht das Verfahren von Amts wegen eingeleitet hat, den Anträgen und Vorbringen der anderen Parteien und dem Inhalt der Erhebungen Kenntnis zu erhalten und dazu Stellung zu nehmen.“
* **§ 16 AußStrG:**
  * § 16 Abs 1: „Das Gericht hat von Amts wegen dafür zu sorgen, dass alle für seine Entscheidung maßgebenden Tatsachen aufgeklärt werden, und sämtliche Hinweise auf solche Tatsachen entsprechend zu berücksichtigen.“
  * § 16 Abs 2: „Die Parteien haben vollständig und wahrheitsgemäß alle ihnen bekannten, für die Entscheidung des Gerichtes maßgebenden Tatsachen und Beweise vorzubringen beziehungsweise anzubieten und alle darauf gerichteten Fragen des Gerichtes zu beantworten.“
* **§ 17 AußStrG:**
  * § 17 Satz 1: „Das Gericht kann eine Partei unter Setzung einer angemessenen Frist auffordern, sich zum Antrag einer anderen Partei oder zum Inhalt der Erhebungen zu äußern, oder die Partei zu diesem Zweck zu einer Vernehmung oder Tagsatzung laden.“
  * § 17 Satz 2: „Lässt die Partei die Frist ungenützt verstreichen oder leistet sie der Ladung nicht Folge, so kann das Gericht annehmen, dass keine Einwendungen gegen die Angaben der anderen Partei oder gegen eine beabsichtigte Entscheidung auf der Grundlage des bekannt gegebenen Inhalts der Erhebungen bestehen.“
  * § 17 Satz 3: „Die Aufforderung zur Äußerung sowie die Ladung haben einen Hinweis auf diese Rechtsfolge zu enthalten und sind wie eine Klage zuzustellen.“
  * § 17 Satz 4: „Gegen eine solche Fristsetzung oder Ladung ist ein Rechtsmittel nicht zulässig.“

@nicht-modelliert p13/abs1/satz1: Programmsatz ohne prüfbare Folge.
@nicht-modelliert p13/abs1/satz2: Programmsatz ohne Sanktion.
@nicht-modelliert p13/abs2: Zielvorgabe (Wohl der schutzberechtigten Person).
@nicht-modelliert p14/t1/satz1: Verweis auf die Anleitungspflicht der ZPO, ohne Bestimmung.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz und VfGH, mit Text, je Paragraf die ersten 50 Treffer (Justiz) bzw. 20 (VfGH). Die Trefferlisten sind nicht vollständig gelesen, wo mehr als 50 Treffer bestehen. Rechtssätze im Wortlaut (Anfang):
* § 15, OGH **RS0006048** (`ECLI:AT:OGH0002:1978:RS0006048`, 7Ob669/78; 1Ob624/79; 1Ob542/82; 2026-10-01): »Der Grundsatz des Parteiengehörs fordert nur, dass der Partei ein Weg eröffnet werde, auf dem sie ihre Argumente für ihren Standpunkt sowie überhaupt alles vorbringen kann, was der Abwehr eines gegen sie erhobenen Anspruches dienlich sei. Rechtliches Gehör ist der Partei auch dann gegeben, wenn sie sich nur schriftlich äußern konnte oder geäußert hat.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Verfahrensfuehrung.gehoerGewahrt`.
* § 16, OGH **RS0069653** (`ECLI:AT:OGH0002:1963:RS0069653`, 5Ob212/63; 6Ob535/80; 1Ob2245/96w; 2026-10-20): »Die Pflicht des Gerichtes zur amtswegigen Prüfung des Sachverhaltes endet dort, wo ein Vorbringen der Parteien überhaupt nicht vorliegt oder trotz richterlicher Anleitung nicht so konkretisiert wird, dass eine Überprüfung möglich ist.« Einordnung: nicht modelliert: Grenze der Amtswegigkeit ohne Vorbringen.
* § 16, OGH **RS0083783** (`ECLI:AT:OGH0002:1996:RS0083783`, 5Ob151/95; 5Ob88/97w; 5Ob2334/96p; 2024-10-09): »Die Pflicht des Gerichtes zur amtswegigen Prüfung des Sachverhaltes endet dort, wo ein Vorbringen der Parteien (wegen des Neuerungsverbotes: in erster Instanz) überhaupt nicht vorliegt oder trotz richterlicher Anleitung nicht so konkretisiert wird, dass eine Überprüfung möglich ist. Die Parteien trifft in diesem Sinn zwar keine förmliche Beweislast, aber doch eine qualifizierte Behauptungspflicht.« Einordnung: nicht modelliert: qualifizierte Behauptungspflicht (MRG).
* § 17, OGH **RS0130917** (`ECLI:AT:OGH0002:2016:RS0130917`, 5Ob127/16m; 2016-08-25): »Die Forderung nach einem effektiven Schutz des rechtlichen Gehörs verbietet die Zustellung einer Aufforderung nach § 17 AußStrG nur durch Hausanschlag. Die Säumniswirkung des § 17 AußStrG kann daher nicht eintreten, wenn die Aufforderung zur Äußerung nicht allen Antragsgegnern individuell wie eine Klage zugestellt wurde.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Verfahrensfuehrung.einwendungsverzicht`.
* § 17, OGH **RS0114222** (`ECLI:AT:OGH0002:2000:RS0114222`, 1Ob16/00k; 7Ob103/06g; 6Ob187/15s; 2015-10-23): »Angesichts der Absicht des Gesetzgebers, auf eine Verfahrensbeschleunigung hinzuwirken, treten die Rechtsfolgen des § 185 Abs 3 AußStrG auch insoweit ein, als zu einzelnen relevanten Punkten eines Antrags (hier: bei einem Unterhaltserhöhungsantrag des Kindes zum behaupteten Wegfall einer weiteren Sorgepflicht des Unterhaltsverpflichteten) kein Vorbringen erstattet wird.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Verfahrensfuehrung.zugestandenerAnteil` (Anteile).
* § 17, OGH **RS0006941** (`ECLI:AT:OGH0002:1979:RS0006941`, 1Ob715/79; 3Ob554/82; 5Ob597/83; 2024-11-14): »Äußert sich der Beteiligte trotz Aufforderung nach § 185 Abs 3 AußStrG nicht, hat das tatsächliche Vorbringen des Antragstellers so weit als zugestanden zu gelten, als es nicht durch vorliegende Beweise widerlegt wird oder sonst Anhaltspunkte dafür bestehen, dass der zur Äußerung Aufgeforderte ungeachtet seines Schweigens dem Antrag entgegentritt.« Einordnung: zum wortgleichen § 185 Abs 3 AußStrG 1854, nach RS0120657 fortzuschreiben: `zugestandenerAnteil` zieht den widerlegten Teil ab.
* § 17, OGH **RS0120657** (`ECLI:AT:OGH0002:2006:RS0120657`, 9Ob36/06v; 3Ob43/07f; 6Ob224/11a; 2025-12-17): »Die Säumnisvorschrift des § 17 AußStrG gilt zwar nun allgemein im Bereich des Außerstreitgesetzes, entspricht sonst jedoch unverändert § 185 Abs 3 AußStrG aF, sodass auch die dazu ergangene Rechtsprechung fortzuschreiben ist.« Einordnung: nicht modelliert: Nachholen nur über Wiedereinsetzung (§ 21).
* § 9, OGH **RS0130167** (`ECLI:AT:OGH0002:2015:RS0130167`, 3Ob63/15h; 2015-05-20): »Die Stellung eines unbestimmten Unterhaltsbegehrens iSd § 9 Abs 1 AußStrG hat aus verfahrenstaktischer Sicht den Nachteil, dass eine „Säumnisentscheidung“ auf Basis des § 17 AußStrG nicht möglich ist. Mangels konkreten Vorbringens kann die Nichteinwendungsfiktion nämlich keine Erhebungserleichterungen schaffen.« Einordnung: im Modell berücksichtigt: ohne bestimmtes Begehren kein Anteil.

VfGH G532/2023 (Zustimmungsfiktion nach Gelegenheit zur Äußerung): Behandlung des Parteiantrags abgelehnt, keine Aufhebung.

## Befunde

* **Die Säumnisfolge ist eine Befugnis („kann“), nicht zwingend:** `besteht` heißt, das Gericht darf annehmen.
* **Ohne Zustellung wie eine Klage keine Folge (`saeumnis_grenzen`).**

## Annahmen

* Eine angemessene Frist, die nicht feststeht, lässt die Folge `offen`.
* § 16 Abs 2 kennt keine eigene Sanktion.

## Nicht modelliert

* **§ 13 Abs 1 und 2:** Programmsätze (@nicht-modelliert p13/abs1/satz1: Grundsatz, keine prüfbare Folge).
* **§ 14 Satz 1:** Verweis auf die ZPO ohne Bestimmung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13 bis 17 AußStrG, OGH RS0006048, RS0130917, RS0114222 (Gehör, Amtswegigkeit, Säumnisfolge) | `saeumnis_grenzen`, `zugestanden_beispiele`

namespace AustrianLawLean.AussStrG.Verfahrensfuehrung

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- **§ 13 Abs 3:** Hat das Gericht auf eine einvernehmliche Regelung hinzuwirken? In jeder Lage des Verfahrens. Abs 1 und 2 sind Programmsätze ohne prüfbare Folge
    (nicht modelliert). Heutige Fassung ab 1. Juli 2018.
    * @key 20003047/p13/abs3 -/
def aufEinigungHinwirken (verfahrenstag : Datum) : Option Ausgang :=
  Geltung.nurGeltend 13 verfahrenstag .besteht

/-- **§ 14 Satz 2:** Zusätzliche Belehrung über besondere Vorbringen und Beweisanbote samt Anleitung. Nur für Parteien, die nicht durch Rechtsanwalt oder Notar vertreten
    sind, und wenn die Vorbringen dienlich sein können (Wertung); Satz 1 verweist auf die ZPO, ohne eine Bestimmung zu nennen.
    * @key 20003047/p14/t1/satz2 -/
def besondereBelehrung (durchAnwaltOderNotarVertreten : Bool) (dienlich : Wertung) : Ausgang :=
  if durchAnwaltOderNotarVertreten then .nichtGeregelt
  else match dienlich with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- **§ 15:** Ist das rechtliche Gehör gewahrt? Gelegenheit zur Kenntnis und zur Stellungnahme; nach RS0006048 genügt die schriftliche Äußerungsmöglichkeit.
    * @key 20003047/p15/t1 -/
def gehoerGewahrt (kenntnisMoeglich stellungnahmeMoeglich : Bool) : Ausgang :=
  if kenntnisMoeglich && stellungnahmeMoeglich then .besteht else .ausgeschlossen

/-- Die Art der Aufforderung (§ 17 Satz 1). -/
inductive Aufforderungsart where
  /-- Aufforderung zur Äußerung mit Frist. -/
  | aeusserungsfrist
  /-- Ladung zu Vernehmung oder Tagsatzung. -/
  | ladung
  deriving DecidableEq, Repr

/-- Was nach einer Aufforderung nach § 17 vorliegt. -/
structure Saeumnislage where
  /-- Aufforderung oder Ladung. -/
  art : Aufforderungsart
  /-- Zum Antrag einer anderen Partei oder zum Inhalt der Erhebungen aufgefordert. -/
  angemesseneFrist : Wertung := .offen
  /-- Die Rechtsfolge ist in Aufforderung oder Ladung angegeben (Satz 3). -/
  hinweisErteilt : Bool
  /-- Wie eine Klage zugestellt (Satz 3). -/
  wieKlageZugestellt : Bool
  /-- Die Partei hat sich innerhalb der Frist geäußert (bzw. der Ladung Folge geleistet). -/
  geaeussert : Bool
  /-- Letzter Tag der Frist (bei der Ladung: der Tag der Tagsatzung). -/
  fristEnde : Tag
  /-- Der Tag der Beurteilung. -/
  heute : Tag
  deriving DecidableEq, Repr

/-- **§ 17 Satz 2 und 3:** Darf das Gericht annehmen, dass keine Einwendungen bestehen? Erst nach ungenütztem Verstreichen (am letzten Tag läuft die Frist noch), nur mit
    Hinweis und Zustellung wie eine Klage und angemessener Frist. Fehlt der Hinweis oder die Zustellungsform, sagt das Gesetz die Folge nicht: `offen` bei fehlendem Hinweis,
    `ausgeschlossen` bei anderer Zustellung (RS0130917: Hausanschlag genügt nicht). `besteht` heißt: Das Gericht **kann** es annehmen.
    * @key 20003047/p17/t1/satz1
    * @key 20003047/p17/t1/satz2
    * @key 20003047/p17/t1/satz3 -/
def einwendungsverzicht (s : Saeumnislage) : Ausgang :=
  if s.geaeussert || s.heute ≤ s.fristEnde || !s.wieKlageZugestellt then .ausgeschlossen
  else if !s.hinweisErteilt then .offen
  else match s.angemesseneFrist with
    | .ja => .besteht
    | .nein => .offen
    | .offen => .offen

/-- **§ 17 Satz 2 mit RS0114222, RS0130167, RS0006941:** Gilt ein Vorbringen als unbestritten? Nur soweit nicht widerlegt, nur für den nicht bestrittenen Teil und nur bei
    bestimmtem Begehren: `soweit`-Anteil als Bruchteil des Vorbringens.
    * @key 20003047/p17/t1/satz2 -/
def zugestandenerAnteil (s : Saeumnislage) (begehrenBestimmt : Bool) (nichtBestrittenerAnteil widerlegterAnteil : Nat) : Option Nat :=
  if einwendungsverzicht s = .besteht && begehrenBestimmt then some (nichtBestrittenerAnteil - widerlegterAnteil) else none

/-- **§ 17 Satz 4:** Ist gegen Fristsetzung oder Ladung ein Rechtsmittel zulässig? Nein.
    * @key 20003047/p17/t1/satz4 -/
def rechtsmittelGegenFristsetzung : Ausgang := .ausgeschlossen

/-- **§ 16 Abs 1:** Amtswegigkeit. Hat das Gericht einen Hinweis auf eine entscheidungswesentliche Tatsache zu berücksichtigen? Ja („sämtliche Hinweise“),
    wenn die Tatsache für die Entscheidung maßgebend ist (Wertung).
    * @key 20003047/p16/abs1 -/
def hinweisBeruecksichtigen (tatsacheMassgebend : Wertung) : Ausgang := Ausgang.ausWertung tatsacheMassgebend

/-- **§ 16 Abs 2:** Trifft die Partei die Pflicht, eine ihr bekannte, maßgebende Tatsache vorzubringen? (Die Sanktion regelt Abs 2 nicht.)
    * @key 20003047/p16/abs2 -/
def mitwirkungspflicht (parteiBekannt : Bool) (tatsacheMassgebend : Wertung) : Ausgang :=
  if parteiBekannt then Ausgang.ausWertung tatsacheMassgebend else .nichtGeregelt

/-- Eine Muster-Säumnislage: zugestellt, mit Hinweis, ohne Äußerung, Frist abgelaufen. -/
def musterSaeumnis : Saeumnislage :=
  { art := .aeusserungsfrist, angemesseneFrist := .ja, hinweisErteilt := true, wieKlageZugestellt := true, geaeussert := false, fristEnde := 100, heute := 101 }

theorem einigung_beispiele :
    aufEinigungHinwirken ⟨2026, 3, 1⟩ = some .besteht ∧ aufEinigungHinwirken ⟨2018, 6, 30⟩ = none := by decide

theorem belehrung_beispiele :
    besondereBelehrung false .ja = .besteht ∧ besondereBelehrung true .ja = .nichtGeregelt ∧ besondereBelehrung false .nein = .nichtGeregelt ∧
    besondereBelehrung false .offen = .offen := by decide

theorem gehoer_beispiele :
    gehoerGewahrt true true = .besteht ∧ gehoerGewahrt true false = .ausgeschlossen ∧ gehoerGewahrt false true = .ausgeschlossen := by decide

theorem saeumnis_grenzen :
    einwendungsverzicht musterSaeumnis = .besteht ∧ einwendungsverzicht { musterSaeumnis with heute := 100 } = .ausgeschlossen ∧
    einwendungsverzicht { musterSaeumnis with geaeussert := true } = .ausgeschlossen ∧
    einwendungsverzicht { musterSaeumnis with wieKlageZugestellt := false } = .ausgeschlossen ∧
    einwendungsverzicht { musterSaeumnis with hinweisErteilt := false } = .offen ∧
    einwendungsverzicht { musterSaeumnis with angemesseneFrist := .nein } = .offen ∧
    einwendungsverzicht { musterSaeumnis with angemesseneFrist := .offen } = .offen := by decide

theorem zugestanden_beispiele :
    zugestandenerAnteil musterSaeumnis true 100 0 = some 100 ∧ zugestandenerAnteil musterSaeumnis true 60 10 = some 50 ∧
    zugestandenerAnteil musterSaeumnis false 100 0 = none ∧ zugestandenerAnteil { musterSaeumnis with geaeussert := true } true 100 0 = none ∧
    rechtsmittelGegenFristsetzung = .ausgeschlossen := by decide

theorem amtswegigkeit_beispiele :
    hinweisBeruecksichtigen .ja = .besteht ∧ hinweisBeruecksichtigen .nein = .nichtGeregelt ∧ mitwirkungspflicht true .ja = .besteht ∧
    mitwirkungspflicht false .ja = .nichtGeregelt ∧ mitwirkungspflicht true .offen = .offen := by decide

end AustrianLawLean.AussStrG.Verfahrensfuehrung
