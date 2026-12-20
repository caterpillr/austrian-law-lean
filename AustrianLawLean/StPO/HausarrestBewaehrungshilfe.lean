import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.Grundlagen.Datum

/-!
# Hausarrest und vorläufige Bewährungshilfe (§§ 173a, 179 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 173a (`NOR40120416`), § 179 (`NOR40050638`).

Das Modul rechnet, **wer den Hausarrest beantragen kann** und **unter welchen Voraussetzungen seine Anordnung zulässig ist** (§ 173a Abs 1), **was für Haftverhandlungen und Beschlüsse gilt**, **wann die
Unterkunft verlassen werden darf** (Abs 2), **wer was nach der Stattgabe zu veranlassen hat** (Abs 3), **wann der Hausarrest zu widerrufen ist** (Abs 4), **wie der Strafantritt nach Rechtskraft eingeleitet wird**
(Abs 5, mit `StVG.Strafzeit.antrittsfristEnde`) und, in § 179, **wann vorläufige Bewährungshilfe anzuordnen ist**, wem das mitzuteilen ist und **wann sie endet**. Die Untersuchungshaft selbst
rechnet `StPO.Haft`; die Haftverhandlung, in der über den Antrag zu entscheiden ist, `StPO.Haftverhandlung` (§ 176).

Zitate:
* **§ 173a StPO:**
  * § 173a Abs 1 Satz 1: „Auf Antrag der Staatsanwaltschaft oder des Beschuldigten kann die Untersuchungshaft als Hausarrest fortgesetzt werden, der in der Unterkunft zu vollziehen ist, in welcher der Beschuldigte seinen inländischen Wohnsitz begründet hat.“
  * § 173a Abs 1 Satz 2: „Die Anordnung des Hausarrests ist zulässig, wenn die Untersuchungshaft nicht gegen gelindere Mittel (§ 173 Abs. 5) aufgehoben, der Zweck der Anhaltung (§ 182 Abs. 1) aber auch durch diese Art des Vollzugs der Untersuchungshaft erreicht werden kann, weil sich der Beschuldigte in geordneten Lebensverhältnissen befindet und er zustimmt, sich durch geeignete Mittel der elektronischen Aufsicht (§ 156b Abs. 1 und 2 StVG) überwachen zu lassen.“
  * § 173a Abs 1 Satz 3: „Im Übrigen gelten die Bestimmungen über die Fortsetzung, Aufhebung und Höchstdauer der Untersuchungshaft mit der Maßgabe sinngemäß, dass ab Anordnung des Hausarrests Haftverhandlungen von Amts wegen nicht mehr stattfinden und der Beschluss über die Fortsetzung oder Aufhebung der Untersuchungshaft ohne vorangegangene mündliche Verhandlung schriftlich ergehen kann.“
  * § 173a Abs 2 Satz 1: „Über einen Antrag nach Abs. 1 ist in einer Haftverhandlung zu entscheiden (§ 176 Abs. 1).“
  * § 173a Abs 2 Satz 2: „Gegebenenfalls hat das Gericht sogleich nach Antragstellung vorläufige Bewährungshilfe nach § 179 anzuordnen und die Bewährungshilfe zu beauftragen, dem Gericht spätestens in der Haftverhandlung über die Lebensverhältnisse des Beschuldigten und seine sozialen Bindungen, einschließlich der Möglichkeit, einer Beschäftigung oder Ausbildung ohne Gefährdung der Haftzwecke nachzugehen, sowie über die mit dem Beschuldigten vereinbarten Bedingungen für den Vollzug des Hausarrests zu berichten, deren Einhaltung der Beschuldigte in der Haftverhandlung durch Gelöbnis zu bekräftigen hat.“
  * § 173a Abs 2 Satz 3: „Das Verlassen der Unterkunft ist außer zur Erreichung des Arbeits- oder Ausbildungsplatzes, zur Beschaffung des notwendigen Lebensbedarfs und zur Inanspruchnahme notwendiger medizinischer Hilfe auf der jeweils kürzesten Wegstrecke nicht zulässig.“
  * § 173a Abs 3: „Wird dem Antrag Folge gegeben, so hat die Staatsanwaltschaft die Kriminalpolizei und die Sicherheitsbehörde des Ortes, an dem der Hausarrest vollzogen wird, zu verständigen und die Justizanstalt zu beauftragen, den Beschuldigten nach Einrichtung der zur elektronischen Aufsicht erforderlichen technischen Mittel in den Hausarrest zu überstellen.“
  * § 173a Abs 4 Satz 1: „Das Gericht hat den Hausarrest zu widerrufen und den weiteren Vollzug der Untersuchungshaft in der Justizanstalt anzuordnen, wenn der Beschuldigte erklärt, seine Zustimmung zu widerrufen.“
  * § 173a Abs 4 Satz 2: „Gleiches gilt auf Antrag der Staatsanwaltschaft, wenn der Beschuldigte seinem Gelöbnis zuwider die Bedingungen nicht einhält oder wenn sonst hervorkommt, dass die Haftzwecke durch den Hausarrest nicht erreicht werden können.“
  * § 173a Abs 4 Satz 3: „Mit der Durchführung der Überstellung ist die Kriminalpolizei zu beauftragen.“
  * § 173a Abs 5: „Wird der Hausarrest nicht nach Abs. 4 widerrufen, so gilt für den Fall der Rechtskraft des Urteils § 3 Abs. 2 StVG sinngemäß.“
* **§ 179 StPO:**
  * § 179 Abs 1: „Vorläufige Bewährungshilfe ist anzuordnen, wenn der Beschuldigte dem zustimmt und es geboten scheint, dadurch seine Bemühungen um eine Lebensführung und Einstellung, die ihn in Zukunft von der Begehung strafbarer Handlungen abhalten werde, zu fördern.“
  * § 179 Abs 2: „Hat der Beschuldigte einen gesetzlichen Vertreter, so ist diesem die Anordnung der vorläufigen Bewährungshilfe mitzuteilen.“
  * § 179 Abs 3 Satz 1: „Die vorläufige Bewährungshilfe endet spätestens mit rechtskräftiger Beendigung des Strafverfahrens.“
  * § 179 Abs 3 Satz 2: „Im Übrigen gelten die Bestimmungen über die Bewährungshilfe dem Sinne nach.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 173a: 1 Treffer (gelesen), § 179: 31 Treffer (10 gelesen). Nicht abgefragt: VwGH und VfGH.

* **OGH RS0126401** (`ECLI:AT:OGH0002:2010:RS0126401`, 15Os165/10v; 2026-10-21; zu § 173a): »Beim elektronisch überwachten Hausarrest nach § 173a StPO handelt es sich um eine besondere Form des Vollzugs der Untersuchungshaft, somit nicht um eine Alternative zu jener. Demgemäß kann zwar eine Fortsetzung der Untersuchungshaft als Hausarrest mit Grundrechtsbeschwerde beim Obersten Gerichtshof bekämpft werden, nicht jedoch die Ablehnung des Begehrens, die Untersuchungshaft in Form des Hausarrests fortzusetzen. Hinsichtlich der Bedingungen des Vollzugs von Freiheitsentzug ist nämlich ein Grundrechtsschutz durch den Obersten Gerichtshof nicht vorgesehen.«
  Gerechnet in `grundrechtsbeschwerdeGegen`: Die Fortsetzung der Untersuchungshaft als Hausarrest ist mit Grundrechtsbeschwerde bekämpfbar, die Ablehnung eines Antrags auf Hausarrest nicht (der Rechtssatz sagt ‚nicht jedoch‘, daher `ausgeschlossen`). Dass der Hausarrest eine besondere Form des Vollzugs der Untersuchungshaft und keine Alternative zu ihr ist, bestimmt zugleich die Brücke der sinngemäßen Geltung (`bestimmungenGeltenSinngemaess`).

Gelesen und nicht übernommen: Die Rechtssätze zu § 179 (10 gelesen) nennen die Bestimmung in der früheren Zählung (der frühere § 179 ist der heutige § 174): RS0118185, RS0116421, RS0120817, RS0121606, RS0109708, RS0061094, RS0097630, RS0122394, RS0097624, RS0097639 (alle OGH). Sie betreffen die Verhängung der Untersuchungshaft (Begründung des Haftbeschlusses, bestimmte Tatsachen, Haftfrist, Grundrechtsbeschwerde) und gehören zu `StPO.Haft`, nicht zur vorläufigen Bewährungshilfe. Zur vorläufigen Bewährungshilfe nach heutigem § 179 sind im RIS (Justiz, Norm ‚StPO §179‘) keine Rechtssätze erfasst.

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Grenze zu `StVG` (Lesart, Folgearbeit):** § 173a Abs 5 verweist sinngemäß auf § 3 Abs 2 StVG. `strafantrittsfristEnde` ruft dafür `StVG.Strafzeit.antrittsfristEnde` auf, und diese Definition führt nur ein Fristende (Lesart: ein Monat mit Klemmregel ab der Zustellung, ohne Hinausschieben bei Samstag, Sonntag oder Feiertag; die Lesart ist im StVG-Modul benannt). Das Modul hat dazu keine zweite Lesart und keine Frist mit zwei Enden; ob die sinngemäße Anwendung des § 3 Abs 2 StVG ein Hinausschieben kennt, ist offen. Das Ergebnis ist deshalb nur die Lesart ‚ohne Hinausschieben‘. Folgearbeit liegt im StVG-Modul (zwei Enden mit Kalender), nicht hier.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Zulässig, wenn‘ (§ 173a Abs 1 Satz 2):** hinreichende Bedingung für die Zulässigkeit, kein ‚nur‘; sind die Voraussetzungen nicht erfüllt, sagt der Satz nichts (`nichtGeregelt`).
* **‚Weil‘ (§ 173a Abs 1 Satz 2):** ‚Weil sich der Beschuldigte in geordneten Lebensverhältnissen befindet und er zustimmt‘ nennt den Grund der Erreichbarkeit des Zwecks, nicht eine zusätzliche Voraussetzung; das Modell rechnet die vier Teile (nicht gegen gelindere Mittel aufgehoben, Zweck erreichbar, geordnete Lebensverhältnisse, Zustimmung) nebeneinander und die Erreichbarkeit als eigene Wertung.
* **‚Außer … nicht zulässig‘ (§ 173a Abs 2 Satz 3):** Die drei Ausnahmen sind abschließend (Verbot mit Ausnahmen); ‚notwendig‘ beim Lebensbedarf und bei der medizinischen Hilfe ist eine Wertung (Eingabe).
* **‚Auf Antrag‘ (§ 173a Abs 1 Satz 1) und Satz 2:** Satz 2 nennt als Voraussetzungen der Zulässigkeit nur vier Teile, nicht den Antrag. Das Modell rechnet den Antrag als fünften Teil mit (Lesart: ‚auf Antrag … kann fortgesetzt werden‘ in Satz 1 verlangt ihn); er ist ein Feld der Lage des Hausarrests (Voreinstellung offen), und das Beispiel `hausarrest_anordnung_beispiele` zeigt den Unterschied (ohne Antrag nicht geregelt). Wer den Wortlaut des Satzes 2 allein für maßgebend hält, setzt den Antrag auf ja.
* **‚In der Unterkunft zu vollziehen, in welcher der Beschuldigte seinen inländischen Wohnsitz begründet hat‘ (§ 173a Abs 1 Satz 1):** Der Hausarrest ist an einem bestimmten Ort zu vollziehen (`hausarrestVollzugsort`). Der Text sagt nicht, ob die Anordnung ohne inländischen Wohnsitz unzulässig ist (kein ‚nur‘); das Modell lässt die Zulässigkeit unberührt und rechnet nur den Ort (andere Unterkunft: nicht geregelt).
* **‚Gegebenenfalls‘ (§ 173a Abs 2 Satz 2):** Die sofortige Anordnung der vorläufigen Bewährungshilfe gilt, wenn die Voraussetzungen des § 179 Abs 1 vorliegen (Brücke `bewaehrungshilfeBeiAntrag`).
* **‚Dem Sinne nach‘ (§ 179 Abs 3 Satz 2):** Die Bestimmungen des Bewährungshilfegesetzes gelten ‚dem Sinne nach‘; das Modell rechnet nur die Anordnung (Abs 1), die Mitteilung (Abs 2) und das Ende (Abs 3 Satz 1).

## Befunde

* **Anordnung (`hausarrest_anordnung_beispiele`):** Antrag, nicht gegen gelindere Mittel aufgehoben, Zweck erreichbar, geordnete Lebensverhältnisse und Zustimmung ergeben `besteht`; fehlt eines, ist es `nichtGeregelt`.
* **Verlassen der Unterkunft (`verlassen_beispiele`):** Nur zu Arbeit oder Ausbildung, notwendigem Lebensbedarf oder notwendiger medizinischer Hilfe, jeweils auf der kürzesten Wegstrecke.
* **Widerruf (`hausarrest_nach_stattgabe_beispiele`):** Bei Widerruf der Zustimmung zwingend; sonst auf Antrag der Staatsanwaltschaft bei Gelöbnisbruch oder fehlender Zweckerreichung.
* **Strafantritt (`strafantritt_beispiele`):** Nach Rechtskraft ohne Widerruf Aufforderung zum Strafantritt binnen eines Monats nach Zustellung (`StVG.Strafzeit.antrittsfristEnde`, nur ein Fristende, Lesart ohne Hinausschieben; siehe Spannungen).
* **Vorläufige Bewährungshilfe (`bewaehrungshilfe_beispiele`):** Anzuordnen bei Zustimmung und Gebotenheit; Mitteilung an den gesetzlichen Vertreter; Ende spätestens mit der rechtskräftigen Beendigung.

**Annahmen:** Alle Wertungen sind Eingaben (‚geordnete Lebensverhältnisse‘, ‚Zweck erreichbar‘, ‚notwendig‘, ‚geboten‘). Die Dauer der Bewährungshilfe selbst und die Bedingungen des Vollzugs sind nicht gerechnet.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 49 Mutanten, 46 gültig, 42 getötet, 4 überlebt, 3 ungültig. Die 4 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Der Inhalt der Berichte der Bewährungshilfe und die einzelnen Bedingungen des Vollzugs (§ 173a Abs 2 Satz 2) stehen nur im Text der Definition, nicht als eigene Rechenregeln; gerechnet sind der Auftrag zu berichten, die Frist des Berichts (spätestens in der Haftverhandlung) und das Gelöbnis in der Haftverhandlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 173a, 179 StPO, OGH RS0126401 | `hausarrest_anordnung_beispiele`, `verlassen_beispiele`, `strafantritt_beispiele`, `bewaehrungshilfe_beispiele`, `hausarrest_nach_stattgabe_beispiele`

namespace AustrianLawLean.StPO.HausarrestBewaehrungshilfe

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Hilfsabbildung für Ausnahmen von einem Verbot: `ja` ergibt `besteht` (die Ausnahme greift), `nein` `ausgeschlossen` (die Ausnahme greift nicht, es bleibt beim Verbot), `offen` bleibt `offen`. -/
def vonWertungAusnahme : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-! ## § 173a Abs 1: Antrag und Anordnung -/

/-- Wer einen Antrag auf Hausarrest stellen kann. -/
inductive Antragsteller where
  | staatsanwaltschaft
  | beschuldigter
  | andere
  deriving DecidableEq, Repr

/-- § 173a Abs 1 Satz 1: Auf Antrag der Staatsanwaltschaft oder des Beschuldigten kann die Untersuchungshaft als Hausarrest fortgesetzt werden: Antragsberechtigt sind die Staatsanwaltschaft und der Beschuldigte (`besteht`); für andere sagt der Satz nichts (`nichtGeregelt`).
    * @key p173a/abs1/satz1 -/
def hausarrestAntragsberechtigt : Antragsteller → Ausgang
  | .staatsanwaltschaft => .besteht
  | .beschuldigter => .besteht
  | .andere => .nichtGeregelt

/-- Wo der Hausarrest vollzogen werden soll (§ 173a Abs 1 Satz 1): in der Unterkunft, in der der Beschuldigte seinen inländischen Wohnsitz begründet hat, in einer anderen Unterkunft oder ohne inländischen Wohnsitz. -/
inductive Vollzugsort where
  | unterkunftMitInlaendischemWohnsitz
  | andereUnterkunft
  | keinInlaendischerWohnsitz
  deriving DecidableEq, Repr

/-- § 173a Abs 1 Satz 1 zweiter Teil: Der Hausarrest ist in der Unterkunft zu vollziehen, in welcher der Beschuldigte seinen inländischen Wohnsitz begründet hat: Für diese Unterkunft `besteht` das Gebot; für eine andere Unterkunft und ohne inländischen Wohnsitz sagt der Satz nichts (`nichtGeregelt`, kein ‚nur‘).
    * @key p173a/abs1/satz1 -/
def hausarrestVollzugsort : Vollzugsort → Ausgang
  | .unterkunftMitInlaendischemWohnsitz => .besteht
  | .andereUnterkunft => .nichtGeregelt
  | .keinInlaendischerWohnsitz => .nichtGeregelt

/-- Die Lage für die Anordnung des Hausarrests nach § 173a Abs 1 Satz 2; alle Teile sind Wertungen oder Tatsachen (Voreinstellung `offen`). -/
structure Hausarrestlage where
  /-- Ein Antrag nach Abs 1 Satz 1 liegt vor. Lesart: Satz 2 nennt den Antrag nicht; er wird hier als zusätzliche Voraussetzung gerechnet, weil Satz 1 die Fortsetzung als Hausarrest ‚auf Antrag‘ vorsieht (Wertung, Voreinstellung offen). -/
  antrag : Wertung := .offen
  /-- Die Untersuchungshaft wird nicht gegen gelindere Mittel (§ 173 Abs 5) aufgehoben. -/
  nichtGegenGelindereMittelAufgehoben : Wertung := .offen
  /-- Der Zweck der Anhaltung (§ 182 Abs 1) kann auch durch diese Art des Vollzugs erreicht werden (Wertung). -/
  zweckErreichbar : Wertung := .offen
  /-- Der Beschuldigte befindet sich in geordneten Lebensverhältnissen (Wertung). -/
  geordneteLebensverhaeltnisse : Wertung := .offen
  /-- Der Beschuldigte stimmt der elektronischen Aufsicht (§ 156b Abs 1 und 2 StVG) zu (Tatsache). -/
  zustimmung : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 173a Abs 1 Satz 2: Die Anordnung des Hausarrests ist zulässig, wenn die Untersuchungshaft nicht gegen gelindere Mittel aufgehoben wird, der Zweck der Anhaltung aber auch durch diese Art des Vollzugs erreicht werden kann, weil sich der Beschuldigte in geordneten Lebensverhältnissen befindet und er zustimmt. Der Wortlaut des Satzes 2 nennt vier Teile; der Antrag (Satz 1) ist eine Lesart: Das Modell rechnet ihn als fünften Teil mit, weil Satz 1 die Fortsetzung als Hausarrest ‚auf Antrag‘ vorsieht (siehe Spannungen); fehlt er, bleibt es bei `nichtGeregelt`. Hinreichend (kein ‚nur‘): alle Teile zusammen (Kleene-„und“) ergeben `besteht`, sonst `nichtGeregelt`, bei offenem Teil `offen`.
    * @key p173a/abs1/satz2 -/
def hausarrestAnordnungZulaessig (l : Hausarrestlage) : Ausgang :=
  vonWertungHinreichend
    (Wertung.und l.antrag (Wertung.und l.nichtGegenGelindereMittelAufgehoben
      (Wertung.und l.zweckErreichbar (Wertung.und l.geordneteLebensverhaeltnisse l.zustimmung))))

/-- Was im Übrigen für den Hausarrest sinngemäß gilt: die Bestimmungen über Fortsetzung, Aufhebung und Höchstdauer der Untersuchungshaft (§ 173a Abs 1 Satz 3); alles andere ist nicht geregelt. -/
inductive Haftbestimmung where
  | fortsetzung
  | aufhebung
  | hoechstdauer
  | andere
  deriving DecidableEq, Repr

/-- § 173a Abs 1 Satz 3 (erster Teil): Im Übrigen gelten die Bestimmungen über die Fortsetzung, Aufhebung und Höchstdauer der Untersuchungshaft sinngemäß (der Hausarrest ist nach RS0126401 ‚eine besondere Form des Vollzugs der Untersuchungshaft‘); für andere Bestimmungen sagt der Satz nichts (`nichtGeregelt`).
    * @key p173a/abs1/satz3
    * Rechtsprechung zu § 173a (RS0126401). -/
def bestimmungenGeltenSinngemaess : Haftbestimmung → Ausgang
  | .fortsetzung => .besteht
  | .aufhebung => .besteht
  | .hoechstdauer => .besteht
  | .andere => .nichtGeregelt

/-- § 173a Abs 1 Satz 3 (Maßgabe): Ab Anordnung des Hausarrests finden Haftverhandlungen von Amts wegen nicht mehr statt (`ausgeschlossen`); vor der Anordnung sagt der Satz nichts (`nichtGeregelt`).
    * @key p173a/abs1/satz3 -/
def haftverhandlungVonAmtsWegen (hausarrestAngeordnet : Bool) : Ausgang :=
  if hausarrestAngeordnet then .ausgeschlossen else .nichtGeregelt

/-- § 173a Abs 1 Satz 3 (Maßgabe): Der Beschluss über die Fortsetzung oder Aufhebung der Untersuchungshaft kann ab Anordnung des Hausarrests ohne vorangegangene mündliche Verhandlung schriftlich ergehen: Befugnis (`besteht`) ab Anordnung; vorher `nichtGeregelt`.
    * @key p173a/abs1/satz3 -/
def schriftlichOhneVerhandlung (hausarrestAngeordnet : Bool) : Ausgang :=
  if hausarrestAngeordnet then .besteht else .nichtGeregelt

/-- Was gegen eine Entscheidung zum Hausarrest mit Grundrechtsbeschwerde angefochten werden soll. -/
inductive Hausarrestentscheidung where
  | fortsetzungAlsHausarrest
  | ablehnungDesHausarrests
  deriving DecidableEq, Repr

/-- RS0126401 (OGH): Die Fortsetzung der Untersuchungshaft als Hausarrest kann mit Grundrechtsbeschwerde beim OGH bekämpft werden (`besteht`), die Ablehnung des Begehrens, die Untersuchungshaft in Form des Hausarrests fortzusetzen, nicht (`ausgeschlossen`).
    * Rechtsprechung zu § 173a (RS0126401). -/
def grundrechtsbeschwerdeGegen : Hausarrestentscheidung → Ausgang
  | .fortsetzungAlsHausarrest => .besteht
  | .ablehnungDesHausarrests => .ausgeschlossen

/-! ## § 173a Abs 2 bis 5 -/

/-- § 173a Abs 2 Satz 1: Über einen Antrag nach Abs 1 ist in einer Haftverhandlung zu entscheiden (§ 176 Abs 1): Pflicht (`besteht`), wenn ein Antrag nach Abs 1 vorliegt; sonst `nichtGeregelt`.
    * @key p173a/abs2/satz1 -/
def entscheidungInHaftverhandlung (antragNachAbs1 : Bool) : Ausgang :=
  if antragNachAbs1 then .besteht else .nichtGeregelt

/-- § 179 Abs 1: Vorläufige Bewährungshilfe ist anzuordnen, wenn der Beschuldigte dem zustimmt und es geboten scheint, seine Bemühungen um eine Lebensführung zu fördern, die ihn künftig von der Begehung strafbarer Handlungen abhält. Hinreichend: beides (Kleene-„und“) ergibt `besteht`, sonst `nichtGeregelt`, bei offenem Teil `offen`.
    * @key p179/abs1 -/
def vorlaeufigeBewaehrungshilfe (zustimmung geboten : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und zustimmung geboten)

/-- § 173a Abs 2 Satz 2: Gegebenenfalls (sind die Voraussetzungen des § 179 Abs 1 erfüllt) hat das Gericht sogleich nach Antragstellung vorläufige Bewährungshilfe nach § 179 anzuordnen und die Bewährungshilfe zu beauftragen, spätestens in der Haftverhandlung über die Lebensverhältnisse und sozialen Bindungen sowie die vereinbarten Bedingungen zu berichten; der Beschuldigte hat deren Einhaltung durch Gelöbnis zu bekräftigen. Brücke zu § 179 Abs 1 (`vorlaeufigeBewaehrungshilfe`): Mit Antrag gilt dessen Ergebnis, ohne Antrag `nichtGeregelt`.
    * @key p173a/abs2/satz2 -/
def bewaehrungshilfeBeiAntrag (antragGestellt : Bool) (zustimmung geboten : Wertung) : Ausgang :=
  if antragGestellt then vorlaeufigeBewaehrungshilfe zustimmung geboten else .nichtGeregelt

/-- § 173a Abs 2 Satz 2 zweiter Teil: Das Gericht hat die Bewährungshilfe zu beauftragen, dem Gericht zu berichten (über Lebensverhältnisse, soziale Bindungen, Beschäftigung oder Ausbildung und die mit dem Beschuldigten vereinbarten Bedingungen für den Vollzug): Pflicht (`besteht`), wenn die vorläufige Bewährungshilfe nach § 179 angeordnet ist (‚und‘ verbindet den Auftrag mit der Anordnung); sonst `nichtGeregelt`.
    * @key p173a/abs2/satz2 -/
def berichtsauftragAnBewaehrungshilfe (vorlaeufigeBewaehrungshilfeAngeordnet : Bool) : Ausgang :=
  if vorlaeufigeBewaehrungshilfeAngeordnet then .besteht else .nichtGeregelt

/-- § 173a Abs 2 Satz 2 zweiter Teil, Frist: Die Bewährungshilfe hat dem Gericht spätestens in der Haftverhandlung zu berichten: Der Bericht ist rechtzeitig (`ja`), wenn er am Tag der Haftverhandlung oder früher vorliegt, sonst verspätet (`nein`). Die Tage sind Kalendertage.
    * @key p173a/abs2/satz2 -/
def berichtSpaetestensInHaftverhandlung (berichtTag haftverhandlungTag : Tag) : Wertung :=
  Wertung.ofBool (decide (berichtTag ≤ haftverhandlungTag))

/-- § 173a Abs 2 Satz 2 letzter Teil: Der Beschuldigte hat die Einhaltung der mit ihm vereinbarten Bedingungen für den Vollzug des Hausarrests in der Haftverhandlung durch Gelöbnis zu bekräftigen: Pflicht (`besteht`), wenn Bedingungen vereinbart sind und es um die Haftverhandlung geht; sonst `nichtGeregelt`. Das Gelöbnis ist Grundlage des Widerrufs nach Abs 4 Satz 2 (`widerrufAufAntrag`).
    * @key p173a/abs2/satz2 -/
def gelobnisBekraeftigungPflicht (bedingungenVereinbart inDerHaftverhandlung : Bool) : Ausgang :=
  if bedingungenVereinbart && inDerHaftverhandlung then .besteht else .nichtGeregelt

/-- Die Gründe, aus denen die Unterkunft verlassen werden darf (§ 173a Abs 2 Satz 3), oder ein anderer Grund. -/
inductive Verlassensgrund where
  | arbeitsOderAusbildungsplatz
  | notwendigerLebensbedarf
  | notwendigeMedizinischeHilfe
  | anderer
  deriving DecidableEq, Repr

/-- § 173a Abs 2 Satz 3: Das Verlassen der Unterkunft ist außer zur Erreichung des Arbeits- oder Ausbildungsplatzes, zur Beschaffung des notwendigen Lebensbedarfs und zur Inanspruchnahme notwendiger medizinischer Hilfe auf der jeweils kürzesten Wegstrecke nicht zulässig. Die drei Gründe sind abschließend (Verbot mit Ausnahmen): ein anderer Grund oder ein anderer Weg als der kürzeste ergibt `ausgeschlossen`; bei den genannten Gründen und dem kürzesten Weg `besteht`, wenn der Lebensbedarf oder die medizinische Hilfe ‚notwendig‘ ist (die Wertung der Notwendigkeit geht als Eingabe ein, `nein` ergibt `ausgeschlossen`).
    * @key p173a/abs2/satz3 -/
def verlassenZulaessig (g : Verlassensgrund) (notwendig : Wertung) (kuerzesteWegstrecke : Bool) : Ausgang :=
  if !kuerzesteWegstrecke then .ausgeschlossen
  else match g with
    | .arbeitsOderAusbildungsplatz => .besteht
    | .notwendigerLebensbedarf => vonWertungAusnahme notwendig
    | .notwendigeMedizinischeHilfe => vonWertungAusnahme notwendig
    | .anderer => .ausgeschlossen

/-- Wer nach der Stattgabe zu verständigen oder zu beauftragen ist (§ 173a Abs 3). -/
inductive Adressat where
  | kriminalpolizei
  | sicherheitsbehoerdeDesVollzugsorts
  | justizanstalt
  | andere
  deriving DecidableEq, Repr

/-- § 173a Abs 3: Wird dem Antrag Folge gegeben, so hat die Staatsanwaltschaft die Kriminalpolizei und die Sicherheitsbehörde des Ortes, an dem der Hausarrest vollzogen wird, zu verständigen und die Justizanstalt zu beauftragen, den Beschuldigten nach Einrichtung der technischen Mittel in den Hausarrest zu überstellen: Pflicht (`besteht`) gegenüber den drei genannten Adressaten bei Stattgabe; sonst `nichtGeregelt`.
    * @key p173a/abs3 -/
def pflichtDerStaatsanwaltschaft (stattgegeben : Bool) (a : Adressat) : Ausgang :=
  if stattgegeben && a ≠ .andere then .besteht else .nichtGeregelt

/-- § 173a Abs 4 Satz 1: Das Gericht hat den Hausarrest zu widerrufen und den weiteren Vollzug der Untersuchungshaft in der Justizanstalt anzuordnen, wenn der Beschuldigte erklärt, seine Zustimmung zu widerrufen: Pflicht (`besteht`) bei dieser Erklärung; sonst `nichtGeregelt`.
    * @key p173a/abs4/satz1 -/
def widerrufBeiZustimmungsentzug (zustimmungWiderrufen : Bool) : Ausgang :=
  if zustimmungWiderrufen then .besteht else .nichtGeregelt

/-- § 173a Abs 4 Satz 2: Gleiches (Widerruf) gilt auf Antrag der Staatsanwaltschaft, wenn der Beschuldigte seinem Gelöbnis zuwider die Bedingungen nicht einhält oder wenn sonst hervorkommt, dass die Haftzwecke durch den Hausarrest nicht erreicht werden können. Pflicht (`besteht`) mit Antrag und einem der beiden Gründe (Kleene-„oder“); sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p173a/abs4/satz2 -/
def widerrufAufAntrag (antragDerStaatsanwaltschaft : Bool) (gelobnisBedingungenNichtEingehalten haftzweckNichtErreichbar : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool antragDerStaatsanwaltschaft) (Wertung.oder gelobnisBedingungenNichtEingehalten haftzweckNichtErreichbar))

/-- § 173a Abs 4 Satz 3: Mit der Durchführung der Überstellung ist die Kriminalpolizei zu beauftragen (`besteht`); für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p173a/abs4/satz3 -/
def ueberstellungDurchfuehrung (s : Stelle) : Ausgang :=
  if s = .kriminalpolizei then .besteht else .nichtGeregelt

/-- § 173a Abs 5: Wird der Hausarrest nicht nach Abs 4 widerrufen, so gilt für den Fall der Rechtskraft des Urteils § 3 Abs 2 StVG sinngemäß: Der Verurteilte, der sich auf freiem Fuß befindet, ist schriftlich aufzufordern, die Strafe binnen einem Monat nach der Zustellung anzutreten (`StVG.Strafzeit.antrittsfristEnde`). Pflicht (`besteht`) bei Rechtskraft ohne Widerruf; sonst `nichtGeregelt`.
    * @key p173a/abs5 -/
def strafantrittsaufforderung (hausarrestWiderrufen urteilRechtskraeftig : Bool) : Ausgang :=
  if urteilRechtskraeftig && !hausarrestWiderrufen then .besteht else .nichtGeregelt

/-- Das Ende der Frist zum Strafantritt nach § 3 Abs 2 StVG, sinngemäß (§ 173a Abs 5): ein Monat nach der Zustellung der Aufforderung (`StVG.Strafzeit.antrittsfristEnde`; ob § 3 Abs 2 StVG die Verschiebung nach § 84 StPO kennt, sagt der Text nicht und ist dort nicht gerechnet).
    * @key p173a/abs5 -/
def strafantrittsfristEnde (zustellung : { d : Datum // d.gueltig = true }) : Tag :=
  StVG.Strafzeit.antrittsfristEnde zustellung.val

/-! ## § 179: Vorläufige Bewährungshilfe -/

/-- § 179 Abs 2: Hat der Beschuldigte einen gesetzlichen Vertreter, so ist diesem die Anordnung der vorläufigen Bewährungshilfe mitzuteilen: Pflicht (`besteht`) bei Anordnung und gesetzlichem Vertreter; sonst `nichtGeregelt`.
    * @key p179/abs2 -/
def mitteilungAnVertreter (angeordnet hatGesetzlichenVertreter : Bool) : Ausgang :=
  if angeordnet && hatGesetzlichenVertreter then .besteht else .nichtGeregelt

/-- § 179 Abs 3 Satz 1: Die vorläufige Bewährungshilfe endet spätestens mit rechtskräftiger Beendigung des Strafverfahrens: Mit der Rechtskraft ist sie beendet (`ausgeschlossen`: sie dauert nicht fort); vorher sagt der Satz nichts (`nichtGeregelt`: sie kann auch früher enden).
    * @key p179/abs3/satz1 -/
def bewaehrungshilfeDauertFort (strafverfahrenRechtskraeftigBeendet : Bool) : Ausgang :=
  if strafverfahrenRechtskraeftigBeendet then .ausgeschlossen else .nichtGeregelt

/-- § 179 Abs 3 Satz 2: Im Übrigen gelten die Bestimmungen über die Bewährungshilfe dem Sinne nach: Für jede andere Bestimmung des Bewährungshilfegesetzes besteht die sinngemäße Geltung (`besteht`), außer das Gesetz bestimmt etwas anderes (Abs 3 Satz 1, vorgehend: Ende mit Rechtskraft).
    * @key p179/abs3/satz2 -/
def uebrigeBestimmungenSinngemaess (betrifftEndeMitRechtskraft : Bool) : Ausgang :=
  if betrifftEndeMitRechtskraft then .nichtGeregelt else .besteht

/-! ## Beispiele -/

/-- Beispiele zu § 173a Abs 1: Antragsberechtigt sind die Staatsanwaltschaft und der Beschuldigte; der Hausarrest ist in der Unterkunft mit dem inländischen Wohnsitz zu vollziehen; die Anordnung braucht alle Teile (der Antrag als Lesart); fehlt einer, bleibt es bei `nichtGeregelt`, ist einer offen, bei `offen`; vom Antrag an gelten die Bestimmungen über Fortsetzung, Aufhebung und Höchstdauer, von Amts wegen finden ab Anordnung keine Haftverhandlungen mehr statt; Grundrechtsbeschwerde nur gegen die Fortsetzung als Hausarrest (RS0126401). -/
theorem hausarrest_anordnung_beispiele :
    hausarrestAntragsberechtigt .staatsanwaltschaft = .besteht ∧ hausarrestAntragsberechtigt .beschuldigter = .besteht ∧
    hausarrestAntragsberechtigt .andere = .nichtGeregelt ∧
    hausarrestVollzugsort .unterkunftMitInlaendischemWohnsitz = .besteht ∧ hausarrestVollzugsort .andereUnterkunft = .nichtGeregelt ∧
    hausarrestVollzugsort .keinInlaendischerWohnsitz = .nichtGeregelt ∧
    hausarrestAnordnungZulaessig { antrag := .ja, nichtGegenGelindereMittelAufgehoben := .ja, zweckErreichbar := .ja, geordneteLebensverhaeltnisse := .ja, zustimmung := .ja } = .besteht ∧
    hausarrestAnordnungZulaessig { antrag := .ja, nichtGegenGelindereMittelAufgehoben := .ja, zweckErreichbar := .ja, geordneteLebensverhaeltnisse := .ja, zustimmung := .nein } = .nichtGeregelt ∧
    hausarrestAnordnungZulaessig { antrag := .ja, nichtGegenGelindereMittelAufgehoben := .nein, zweckErreichbar := .ja, geordneteLebensverhaeltnisse := .ja, zustimmung := .ja } = .nichtGeregelt ∧
    hausarrestAnordnungZulaessig { antrag := .ja, nichtGegenGelindereMittelAufgehoben := .ja, zweckErreichbar := .offen, geordneteLebensverhaeltnisse := .ja, zustimmung := .ja } = .offen ∧
    hausarrestAnordnungZulaessig { antrag := .nein, nichtGegenGelindereMittelAufgehoben := .ja, zweckErreichbar := .ja, geordneteLebensverhaeltnisse := .ja, zustimmung := .ja } = .nichtGeregelt ∧
    bestimmungenGeltenSinngemaess .fortsetzung = .besteht ∧ bestimmungenGeltenSinngemaess .aufhebung = .besteht ∧
    bestimmungenGeltenSinngemaess .hoechstdauer = .besteht ∧ bestimmungenGeltenSinngemaess .andere = .nichtGeregelt ∧
    haftverhandlungVonAmtsWegen true = .ausgeschlossen ∧ haftverhandlungVonAmtsWegen false = .nichtGeregelt ∧
    schriftlichOhneVerhandlung true = .besteht ∧ schriftlichOhneVerhandlung false = .nichtGeregelt ∧
    grundrechtsbeschwerdeGegen .fortsetzungAlsHausarrest = .besteht ∧ grundrechtsbeschwerdeGegen .ablehnungDesHausarrests = .ausgeschlossen := by
  decide

/-- Beispiele zum Verlassen der Unterkunft: Arbeit oder Ausbildung auf dem kürzesten Weg ist zulässig, mit Umweg nicht; Lebensbedarf und medizinische Hilfe nur, wenn notwendig (bei offener Wertung `offen`); jeder andere Grund ist ausgeschlossen. -/
theorem verlassen_beispiele :
    verlassenZulaessig .arbeitsOderAusbildungsplatz .offen true = .besteht ∧ verlassenZulaessig .arbeitsOderAusbildungsplatz .offen false = .ausgeschlossen ∧
    verlassenZulaessig .notwendigerLebensbedarf .ja true = .besteht ∧ verlassenZulaessig .notwendigerLebensbedarf .nein true = .ausgeschlossen ∧
    verlassenZulaessig .notwendigerLebensbedarf .offen true = .offen ∧
    verlassenZulaessig .notwendigeMedizinischeHilfe .ja true = .besteht ∧ verlassenZulaessig .notwendigeMedizinischeHilfe .ja false = .ausgeschlossen ∧
    verlassenZulaessig .anderer .ja true = .ausgeschlossen := by
  decide

/-- Beispiele zu Abs 2 Satz 1 und 2, Abs 3 und 4: Entscheidung in der Haftverhandlung bei Antrag; vorläufige Bewährungshilfe sogleich nur mit Antrag und bei Zustimmung und Gebotenheit; Auftrag an die Bewährungshilfe zu berichten, spätestens am Tag der Haftverhandlung, und Gelöbnis in der Haftverhandlung; nach der Stattgabe Verständigung der Kriminalpolizei und der Sicherheitsbehörde sowie Auftrag an die Justizanstalt; Widerruf zwingend bei Entzug der Zustimmung, sonst nur mit Antrag und Grund; die Kriminalpolizei überstellt. -/
theorem hausarrest_nach_stattgabe_beispiele :
    entscheidungInHaftverhandlung true = .besteht ∧ entscheidungInHaftverhandlung false = .nichtGeregelt ∧
    bewaehrungshilfeBeiAntrag true .ja .ja = .besteht ∧ bewaehrungshilfeBeiAntrag true .ja .nein = .nichtGeregelt ∧
    bewaehrungshilfeBeiAntrag false .ja .ja = .nichtGeregelt ∧ bewaehrungshilfeBeiAntrag true .ja .offen = .offen ∧
    berichtsauftragAnBewaehrungshilfe true = .besteht ∧ berichtsauftragAnBewaehrungshilfe false = .nichtGeregelt ∧
    berichtSpaetestensInHaftverhandlung (tagNr 2026 12 15) (tagNr 2026 12 15) = .ja ∧
    berichtSpaetestensInHaftverhandlung (tagNr 2026 12 14) (tagNr 2026 12 15) = .ja ∧
    berichtSpaetestensInHaftverhandlung (tagNr 2026 12 16) (tagNr 2026 12 15) = .nein ∧
    gelobnisBekraeftigungPflicht true true = .besteht ∧ gelobnisBekraeftigungPflicht true false = .nichtGeregelt ∧
    gelobnisBekraeftigungPflicht false true = .nichtGeregelt ∧
    pflichtDerStaatsanwaltschaft true .kriminalpolizei = .besteht ∧ pflichtDerStaatsanwaltschaft true .sicherheitsbehoerdeDesVollzugsorts = .besteht ∧
    pflichtDerStaatsanwaltschaft true .justizanstalt = .besteht ∧ pflichtDerStaatsanwaltschaft true .andere = .nichtGeregelt ∧
    pflichtDerStaatsanwaltschaft false .justizanstalt = .nichtGeregelt ∧
    widerrufBeiZustimmungsentzug true = .besteht ∧ widerrufBeiZustimmungsentzug false = .nichtGeregelt ∧
    widerrufAufAntrag true .ja .nein = .besteht ∧ widerrufAufAntrag true .nein .ja = .besteht ∧ widerrufAufAntrag false .ja .ja = .nichtGeregelt ∧
    widerrufAufAntrag true .nein .nein = .nichtGeregelt ∧ widerrufAufAntrag true .nein .offen = .offen ∧
    ueberstellungDurchfuehrung .kriminalpolizei = .besteht ∧ ueberstellungDurchfuehrung .gericht = .nichtGeregelt := by
  decide

/-- Beispiele zum Strafantritt nach Abs 5: Bei Rechtskraft ohne Widerruf Aufforderung; mit Widerruf oder ohne Rechtskraft nicht geregelt; Zustellung am 15. Dezember 2026 ergibt als Frist den 15. Jänner 2027 (ein Monat). -/
theorem strafantritt_beispiele :
    strafantrittsaufforderung false true = .besteht ∧ strafantrittsaufforderung true true = .nichtGeregelt ∧ strafantrittsaufforderung false false = .nichtGeregelt ∧
    strafantrittsfristEnde ⟨⟨2026, 12, 15⟩, by decide⟩ = tagNr 2027 1 15 := by
  decide +kernel

/-- Beispiele zu § 179: Zustimmung und Gebotenheit ergeben die Anordnung; die Mitteilung an den gesetzlichen Vertreter; mit der Rechtskraft endet die Bewährungshilfe; sinngemäße Geltung im Übrigen. -/
theorem bewaehrungshilfe_beispiele :
    vorlaeufigeBewaehrungshilfe .ja .ja = .besteht ∧ vorlaeufigeBewaehrungshilfe .nein .ja = .nichtGeregelt ∧
    vorlaeufigeBewaehrungshilfe .ja .offen = .offen ∧
    mitteilungAnVertreter true true = .besteht ∧ mitteilungAnVertreter true false = .nichtGeregelt ∧ mitteilungAnVertreter false true = .nichtGeregelt ∧
    bewaehrungshilfeDauertFort true = .ausgeschlossen ∧ bewaehrungshilfeDauertFort false = .nichtGeregelt ∧
    uebrigeBestimmungenSinngemaess false = .besteht ∧ uebrigeBestimmungenSinngemaess true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.HausarrestBewaehrungshilfe
