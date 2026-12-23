import AustrianLawLean.JGG.Schuldspruch
import AustrianLawLean.JGG.Strafdrohung
import AustrianLawLean.StVG.BedingteEntlassung

/-!
# Bedingte Entlassung, Entlassungskonferenz und Unterbringung bei Jugendstraftaten (§§ 17, 17a, 17b, 17c JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 17 (`NOR40093671`), § 17a (`NOR40177417`), § 17b (`NOR40254240`), § 17c (`NOR40271306`). § 46 StGB siehe `StVG.BedingteEntlassung`.

Zitate:
* **§ 17 JGG 1988** (`NOR40093671`):
  * § 17: „Für die bedingte Entlassung aus einer wegen einer Jugendstraftat verhängten Freiheitsstrafe gilt § 46 Abs. 1 bis 5 StGB mit der Maßgabe, daß die mindestens zu verbüßende Strafzeit jeweils einen Monat beträgt und daß außer Betracht bleibt, ob es der Vollstreckung der Strafe bedarf, um der Begehung strafbarer Handlungen durch andere entgegenzuwirken.“
* **§ 17a JGG 1988** (`NOR40177417`):
  * § 17a Abs 1 Satz 1: „Verbüßt ein wegen einer Jugendstraftat Verurteilter die Freiheitsstrafe, so kann im Rahmen der Vorbereitung der bedingten Entlassung (§§ 144, 145 Abs. 2 StVG) der Anstaltsleiter einen Leiter einer Geschäftsstelle für Bewährungshilfe mit der Ausrichtung einer Sozialnetzkonferenz (§ 29e BewHG) betrauen, um die Voraussetzungen einer bedingten Entlassung (§ 17, § 46 StGB) zu beurteilen und jene Maßnahmen festzulegen, die dazu dienen, den Verurteilten von der Begehung strafbarer Handlungen abzuhalten.“
  * § 17a Abs 1 Satz 2: „Dem Kinder- und Jugendhilfeträger ist Gelegenheit zur Mitwirkung im Rahmen seiner gesetzlichen Aufgaben zu geben.“
  * § 17a Abs 2: „Eine Entlassungskonferenz ist von den Stellen, die auch einen Antrag auf bedingte Entlassung stellen können (§ 152 Abs. 1 StVG), so rechtzeitig anzuregen, dass eine Entlassung nach Verbüßung der Hälfte der Freiheitsstrafe, spätestens aber nach zwei Dritteln, möglich wird.“
  * § 17a Abs 3: „Entlassungskonferenzen bedürfen der Zustimmung des Verurteilten.“
* **§ 17b JGG 1988** (`NOR40254240`):
  * § 17b Satz 1: „Der Prüfung, ob die strafrechtliche Unterbringung nach § 21 StGB aufrechtzuerhalten ist, muss jedenfalls ein Gutachten eines kinder- und jugendpsychiatrischen Sachverständigen, vorzugsweise eines solchen, der auch für das Fachgebiet psychiatrische Kriminalprognostik eingetragen ist, zugrunde liegen.“
  * § 17b Satz 2: „Steht ein Sachverständiger der Kinder- und Jugendpsychiatrie nicht oder nicht rechtzeitig zur Verfügung, so kann ein Sachverständiger der klinischen Psychologie des Kindes- und Jugendalters bestellt werden.“
* **§ 17c JGG 1988** (`NOR40271306`):
  * § 17c Abs 1 Satz 1: „Dauert die strafrechtliche Unterbringung nach § 21 StGB wegen einer Jugendstraftat bereits zehn Jahre, hat der Anstaltsleiter, im Fall der Unterbringung in einer öffentlichen Krankenanstalt (§ 158 Abs. 4, § 167a Abs. 1 StVG) deren Leiter, eine Fallkonferenz einzuberufen und zu dieser jedenfalls den behandelnden Psychiater oder betreuenden Psychologen, den Leiter oder einen von diesem namhaft gemachten Vertreter einer Geschäftsstelle für Bewährungshilfe sowie Vertreter einer oder mehrerer für die Nachbetreuung in Betracht kommender Einrichtungen beizuziehen.“
  * § 17c Abs 1 Satz 2: „Mit Zustimmung des Untergebrachten können ferner Angehörige (§ 72 StGB) beigezogen werden.“
  * § 17c Abs 1 Satz 3: „In der Fallkonferenz ist abzuklären, welche konkreten Maßnahmen festgelegt werden können, die jene Gefahr, der die strafrechtliche Unterbringung entgegenwirken soll (§ 21 StGB), soweit hintanhalten oder verringern, dass eine künftige bedingte Entlassung möglich wird.“
  * § 17c Abs 1 Satz 4: „Die Teilnehmer einer Fallkonferenz sind ermächtigt, einander personenbezogene Daten zu übermitteln, soweit dies für die Zwecke der Fallkonferenz erforderlich ist.“
  * § 17c Abs 1 Satz 5: „Die Teilnehmer sind zur vertraulichen Behandlung der Daten verpflichtet; darüber sind sie zu informieren.“
  * § 17c Abs 1 Satz 6: „Der Anstaltsleiter oder der Leiter der Krankenanstalt hat dem Vollzugsgericht über das Ergebnis der Fallkonferenz zu berichten.“
  * § 17c Abs 2: „So lange der Untergebrachte noch nicht entlassen wurde, ist eine solche Fallkonferenz in der Folge jedenfalls alle drei Jahre einzuberufen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0134413** (15Os61/23v): Generalpräventive Gründe sind bei der bedingten Entlassung Jugendlicher und junger Erwachsener ausgeschlossen.
* **OGH RS0086916**: betrifft die alte Übergangsregel zu § 17 (nicht modelliert).

## Spannungen

* § 17 spricht von § 46 Abs 1 bis 5 StGB. Die Mindestzeit von drei Monaten in Abs 1 wird durch einen Monat ersetzt; welcher Tag „einen Monat“ verbüßt ist, rechnet das Modell wie `StVG.BedingteEntlassung.dreiMonateTage` mit `Datum.plusMonate`.
* § 17c nennt eine Dauer von zehn Jahren und dann alle drei Jahre. Am Jahrestag selbst antwortet `fallkonferenzFaellig17c` `offen`.
* § 17b ist vom Wortlaut nicht auf Jugendstraftaten beschränkt; das Modell bezieht ihn nach der Überschrift und dem Zusammenhang darauf.

## Annahmen

* `alterBeiTat` in vollendeten Jahren. Für junge Erwachsene gelten §§ 17 und 17a ab 1. Jänner 2016, § 17b nur vom 1. September 2023 bis 17. April 2024, § 17c ab 1. September 2023 (§ 19 Abs 2). Außerhalb des persönlichen Bereichs `nichtGeregelt`: dann gelten die allgemeinen Bestimmungen (§ 46 StGB: `StVG.BedingteEntlassung.pruefe`).

## Nicht modelliert

* Die Prognose selbst; die Konferenzen als Verfahren; die Fassungen vor den genannten Tagen (§ 17 vor 2008 verweist auf § 46 Abs 1 bis 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 17a, 17b, 17c JGG 1988, § 46 StGB, OGH RS0134413 | `jggEntlassung_ein_monat`, `jggFallkonferenz_grenze`

namespace AustrianLawLean.JGG.Vollzug

open Grundlagen Grundlagen.Wertung AustrianLawLean.StVG.Strafzeit AustrianLawLean.StVG.BedingteEntlassung
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.JGG.Geltung AustrianLawLean.JGG.Strafdrohung

/-! ## § 17: Bedingte Entlassung -/

/-- § 17: Die Mindestzeit von einem Monat in Tagen ab Antritt. -/
def einMonatTage (antritt : Datum) : Nat := Datum.toTag (antritt.plusMonate 1) - Datum.toTag antritt

/-- § 17: Ist die zeitliche Voraussetzung der bedingten Entlassung am Tag `t` erreicht (Hälfte, mindestens ein Monat)? -/
def zeitErreicht17 (v : Vollzug) (t : Tag) : Bool :=
  haelfteErreicht v.zuVerbuessen (v.verbuesst t) && decide (einMonatTage v.antritt ≤ v.verbuesst t)

/-- § 17 mit § 46 Abs 1 StGB: Prüfung der bedingten Entlassung für eine Jugendstraftat (oder Tat vor 21). Es zählt nur, ob die Entlassung spezialpräventiv nicht schlechter ist; Generalprävention bleibt außer Betracht (RS0134413) und ist darum keine Eingabe. `none`: Entscheidung vor dem 1. Jänner 2008.
    @key p17 -/
def pruefe17 (alterBeiTat : Nat) (entscheidung : Datum) (v : Vollzug) (t : Tag) (spezialpraevention : Bool) : Option (Jgg Ergebnis) :=
  if !gilt .bgbl93_2007 entscheidung then none
  else some (Jgg.aus (bereich19 .p17 alterBeiTat entscheidung) (if !zeitErreicht17 v t then .zeitNichtErreicht
    else if spezialpraevention then .bedingtNachzusehen else .prognoseNichtGuenstig))

/-- **Beispiel (§ 17):** Antritt 1. März 2024, Prüfung am 1. Mai: Bei sechs Monaten ist die Hälfte (drei Monate) noch nicht erreicht, bei vier Monaten schon; nach § 46 StGB wäre es bei vier Monaten noch zu früh. -/
theorem jggEntlassung_ein_monat :
    zeitErreicht17 { antritt := ⟨2024, 3, 1⟩, strafzeit := { monate := 6 } } (Datum.toTag ⟨2024, 5, 1⟩) = false ∧
    zeitErreicht17 { antritt := ⟨2024, 3, 1⟩, strafzeit := { monate := 4 } } (Datum.toTag ⟨2024, 5, 1⟩) = true ∧
    stufe { antritt := ⟨2024, 3, 1⟩, strafzeit := { monate := 4 } } (Datum.toTag ⟨2024, 5, 1⟩) = .nochNicht := by
  decide

/-! ## § 17a: Entlassungskonferenz -/

/-- § 17a Abs 1 und 3: Darf eine Sozialnetzkonferenz zur Vorbereitung der Entlassung ausgerichtet werden? Nur mit Zustimmung des Verurteilten. `none`: vor dem 1. Jänner 2016.
    @key p17a/abs1/satz1, p17a/abs3 -/
def entlassungskonferenz17a (alterBeiTat : Nat) (tag : Datum) (zustimmungDesVerurteilten : Bool) : Option (Jgg Bool) :=
  if !gilt .bgbl154_2015 tag then none
  else some (Jgg.aus (bereich19 .p17a alterBeiTat tag) zustimmungDesVerurteilten)

/- @nicht-modelliert p17a/abs1/satz2: Gelegenheit zur Mitwirkung des Kinder- und Jugendhilfeträgers; Verfahrensrecht ohne eigene Entscheidung. -/
/- @nicht-modelliert p17a/abs2: Zielvorgabe zum Zeitpunkt der Anregung (Entlassung nach der Hälfte, spätestens zwei Dritteln); keine prüfbare Frist. -/

/-! ## § 17b: Gutachten -/

/-- Fachrichtung der oder des Sachverständigen. -/
inductive Sachverstaendiger where
  | kinderUndJugendpsychiatrie
  | klinischePsychologieKindesUndJugendalter
  | andere
  deriving DecidableEq, Repr

/-- Trägt das Gutachten? Kinder- und Jugendpsychiatrie ja; klinische Psychologie nur, wenn ein Psychiater nicht oder nicht rechtzeitig verfügbar ist (§ 17b und § 32 Abs 5). -/
def sachverstaendigerWert (s : Sachverstaendiger) (psychiaterNichtRechtzeitigVerfuegbar : Wertung) : Wertung :=
  match s with
  | .kinderUndJugendpsychiatrie => .ja
  | .klinischePsychologieKindesUndJugendalter => psychiaterNichtRechtzeitigVerfuegbar
  | .andere => .nein

/-- § 17b: Trägt das Gutachten die Prüfung der Aufrechterhaltung der Unterbringung? `none`: Prüfung vor dem 1. September 2023.
    @key p17b/t1/satz1, p17b/t1/satz2 -/
def gutachtenGenuegt17b (alterBeiTat : Nat) (tag : Datum) (s : Sachverstaendiger) (psychiaterNichtRechtzeitigVerfuegbar : Wertung) : Option (Jgg Wertung) :=
  if !gilt .massnahmen2023 tag then none
  else some (Jgg.aus (bereich19 .p17b alterBeiTat tag) (sachverstaendigerWert s psychiaterNichtRechtzeitigVerfuegbar))

/-! ## § 17c: Fallkonferenz -/

/-- Fälligkeit zum Jahrestag: davor nein, am Jahrestag offen, danach ja. -/
def nachJahrestag (ab heute : Datum) : Wertung :=
  if heute.lt ab then .nein else if ab.lt heute then .ja else .offen

/-- § 17c Abs 1 Satz 1 und Abs 2: Ist (bei nicht entlassenem Untergebrachten) eine Fallkonferenz fällig? Zehn Jahre Unterbringung wegen einer Jugendstraftat (oder Tat vor 21, § 19 Abs 2), dann jedenfalls alle drei Jahre nach der letzten. `none`: vor dem 1. September 2023.
    @key p17c/abs1/satz1, p17c/abs2 -/
def fallkonferenzFaellig17c (alterBeiTat : Nat) (unterbringungSeit : Datum) (letzte : Option Datum) (entlassen : Bool) (heute : Datum) : Option (Jgg Wertung) :=
  if !gilt .massnahmen2023 heute then none
  else some (Jgg.aus (bereich19 .p17c alterBeiTat heute) (if entlassen then .nein
    else Wertung.und (nachJahrestag (unterbringungSeit.plusJahre 10) heute)
      (match letzte with | none => .ja | some l => nachJahrestag (l.plusJahre 3) heute)))

/-- **Satz (§ 17c):** Grenze bei zehn Jahren; die Wiederholung nach drei Jahren. -/
theorem jggFallkonferenz_grenze :
    fallkonferenzFaellig17c 17 ⟨2015, 3, 1⟩ none false ⟨2025, 2, 28⟩ = some (.geregelt .nein) ∧
    fallkonferenzFaellig17c 17 ⟨2015, 3, 1⟩ none false ⟨2025, 3, 1⟩ = some (.geregelt .offen) ∧
    fallkonferenzFaellig17c 17 ⟨2015, 3, 1⟩ none false ⟨2025, 3, 2⟩ = some (.geregelt .ja) ∧
    fallkonferenzFaellig17c 17 ⟨2015, 3, 1⟩ (some ⟨2025, 4, 1⟩) false ⟨2028, 3, 31⟩ = some (.geregelt .nein) ∧
    fallkonferenzFaellig17c 17 ⟨2015, 3, 1⟩ (some ⟨2025, 4, 1⟩) false ⟨2028, 4, 2⟩ = some (.geregelt .ja) ∧
    fallkonferenzFaellig17c 17 ⟨2015, 3, 1⟩ none true ⟨2027, 1, 1⟩ = some (.geregelt .nein) ∧
    fallkonferenzFaellig17c 30 ⟨2015, 3, 1⟩ none false ⟨2027, 1, 1⟩ = some .nichtGeregelt := by
  decide

/-- Wer die Fallkonferenz einberuft. -/
inductive Einberufer where
  | anstaltsleiter | leiterDerKrankenanstalt
  deriving DecidableEq, Repr

/-- § 17c Abs 1 Satz 1: Der Leiter der öffentlichen Krankenanstalt bei Unterbringung dort, sonst der Anstaltsleiter. -/
def einberufer17c (inOeffentlicherKrankenanstalt : Bool) : Einberufer :=
  if inOeffentlicherKrankenanstalt then .leiterDerKrankenanstalt else .anstaltsleiter

/- @nicht-modelliert p17c/abs1/satz2: Angehörige (§ 72 StGB) können mit Zustimmung des Untergebrachten beigezogen werden; die Regel gäbe nur diese Zustimmung zurück. -/
/- @nicht-modelliert p17c/abs1/satz3: Zweck der Fallkonferenz (Maßnahmen zur Verringerung der Gefahr); keine Entscheidungsregel. -/
/- @nicht-modelliert p17c/abs1/satz4: Ermächtigung zur Datenübermittlung, datenschutzrechtliche Befugnis. -/
/- @nicht-modelliert p17c/abs1/satz5: Vertraulichkeits- und Informationspflicht zu den Daten. -/
/- @nicht-modelliert p17c/abs1/satz6: Berichtspflicht an das Vollzugsgericht. -/

/-! ## Weitere Randfälle -/

/-- **Sätze (§ 17):** Ein Monat ab 1. März sind 31 Tage, mit Antritt 1. März 2024 ist die Hälfte von zwei Monaten nach 31 Tagen erreicht. -/
theorem jggMonat17 :
    einMonatTage ⟨2024, 3, 1⟩ = 31 ∧
    zeitErreicht17 { antritt := ⟨2024, 3, 1⟩, strafzeit := { monate := 2 } } (Datum.toTag ⟨2024, 4, 1⟩) = true ∧
    zeitErreicht17 { antritt := ⟨2024, 3, 1⟩, strafzeit := { monate := 2 } } (Datum.toTag ⟨2024, 3, 31⟩) = false := by
  decide

/-- **Sätze (§§ 17, 19 Abs 2):** Persönliche Geltung und Ergebnisse der Entlassungsprüfung. -/
theorem jggEntlassung_tabelle :
    pruefe17 17 ⟨2007, 12, 31⟩ { antritt := ⟨2024, 3, 1⟩, strafzeit := { monate := 4 } } 0 true = none ∧
    pruefe17 25 ⟨2024, 6, 1⟩ { antritt := ⟨2024, 3, 1⟩, strafzeit := { monate := 4 } } 0 true = some .nichtGeregelt ∧
    pruefe17 17 ⟨2024, 6, 1⟩ { antritt := ⟨2024, 3, 1⟩, strafzeit := { monate := 4 } } (Datum.toTag ⟨2024, 4, 1⟩) true = some (.geregelt .zeitNichtErreicht) ∧
    pruefe17 17 ⟨2024, 6, 1⟩ { antritt := ⟨2024, 3, 1⟩, strafzeit := { monate := 4 } } (Datum.toTag ⟨2024, 5, 1⟩) true = some (.geregelt .bedingtNachzusehen) ∧
    pruefe17 19 ⟨2024, 6, 1⟩ { antritt := ⟨2024, 3, 1⟩, strafzeit := { monate := 4 } } (Datum.toTag ⟨2024, 5, 1⟩) false = some (.geregelt .prognoseNichtGuenstig) := by
  decide

/-- **Sätze (§§ 17a, 17b, 17c):** -/
theorem jggKonferenz_tabelle :
    entlassungskonferenz17a 17 ⟨2015, 12, 31⟩ true = none ∧ entlassungskonferenz17a 17 ⟨2016, 1, 1⟩ true = some (.geregelt true) ∧
    entlassungskonferenz17a 17 ⟨2024, 1, 1⟩ false = some (.geregelt false) ∧ entlassungskonferenz17a 25 ⟨2024, 1, 1⟩ true = some .nichtGeregelt ∧
    gutachtenGenuegt17b 17 ⟨2023, 8, 31⟩ .kinderUndJugendpsychiatrie .nein = none ∧
    gutachtenGenuegt17b 17 ⟨2023, 9, 1⟩ .kinderUndJugendpsychiatrie .nein = some (.geregelt .ja) ∧
    gutachtenGenuegt17b 17 ⟨2024, 1, 1⟩ .andere .ja = some (.geregelt .nein) ∧
    gutachtenGenuegt17b 19 ⟨2024, 4, 17⟩ .andere .ja = some (.geregelt .nein) ∧
    gutachtenGenuegt17b 19 ⟨2024, 4, 18⟩ .andere .ja = some .nichtGeregelt ∧
    einberufer17c true = .leiterDerKrankenanstalt ∧ einberufer17c false = .anstaltsleiter := by
  decide

end AustrianLawLean.JGG.Vollzug
