import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.SeeversicherungTotalverlust
import AustrianLawLean.UGB.ErsatzHoeheHoechstbetrag

/-!
# Seeversicherung: Teilschaden an Gütern, Fracht, Gewinn und Bodmerei (§§ 875 bis 881 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 875 (`NOR12022412`), § 876 (`NOR12022413`), § 877 (`NOR12022414`), § 878 (`NOR12022415`), § 879 (`NOR12022416`), § 880 (`NOR12022417`), § 881 (`NOR12022418`).

Weiter zitiert: § 658 (`NOR12022193`), § 792 (`NOR12022329`), § 793 (`NOR40070080`), § 800 (`NOR12022337`), § 860 (`NOR12022397`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Fünfter Titel ‚Umfang des Schadens‘. Laut RIS in Kraft seit 1. März 1939 (§ 875 seit 1. Jänner 1940); je eine gespeicherte Fassung. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG).

Die Bodmerei (§§ 679 bis 699) ist außer Kraft seit Ablauf des 31. Dezember 2006; der Verweis läuft insoweit leer, eine eigene Fehlerseite wird dazu nicht geführt.

Fälle zu §§ 875, 879 Abs 1 und 860 vor 1940 beantwortet das Modul nicht. Die Versicherungssumme wirkt nur über die Funktion zu § 792 (§ 881). `ersatz881` wendet die Grenze von drei Prozent nicht an: Für besondere Havereien ist ein Schaden bis drei Prozent nach § 845 nicht zu ersetzen (`SeeversicherungAbrechnung.ueberschreitetFranchise`).

Zitate:
* **§ 875 UGB:**
  * § 875 Abs 1 Satz 1: „Bei Gütern, die beschädigt im Bestimmungshafen ankommen, ist durch Vergleichung des Bruttowertes, den sie daselbst im beschädigten Zustande haben, mit dem Bruttowerte, welchen sie dort im unbeschädigten Zustande haben würden, zu ermitteln, wieviele Prozente des Wertes der Güter verloren sind.“
  * § 875 Abs 1 Satz 2: „Ebenso viele Prozente des Versicherungswertes sind als der Betrag des Schadens anzusehen.“
  * § 875 Abs 2 Satz 1: „Die Ermittelung des Wertes, welchen die Güter im beschädigten Zustande haben, erfolgt durch öffentlichen Verkauf oder, wenn der Versicherer einwilligt, durch Abschätzung.“
  * § 875 Abs 2 Satz 2: „Der Wert, welchen die Güter im unbeschädigten Zustande haben würden, bestimmt sich nach § 658, Abs. 1.“
  * § 875 Abs 3: „Der Versicherer hat außerdem die Besichtigungs-, Abschätzungs- und Verkaufskosten zu tragen.“
* **§ 876 UGB:**
  * § 876: „Geht ein Teil der Güter auf der Reise verloren, so besteht der Schaden in ebensovielen Prozenten des Versicherungswerts, als Prozente des Wertes der Güter verloren gegangen sind.“
* **§ 877 UGB:**
  * § 877 Abs 1: „Sind Güter auf der Reise infolge eines Unfalls verkauft worden, so besteht der Schaden in dem Unterschiede zwischen dem nach Abzug der Fracht, der Zölle und Verkaufskosten sich ergebenden Reinerlöse der Güter und deren Versicherungswerte.“
  * § 877 Abs 2: „Die übernommene Gefahr endet für den Versicherer erst mit dem Verkaufe der Güter; auch haftet der Versicherer für den Eingang des Kaufpreises.“
  * § 877 Abs 3: „Die Vorschriften der §§ 834 bis 838 bleiben unberührt.“
* **§ 878 UGB:**
  * § 878 Abs 1: „Bei einem teilweisen Verluste der Fracht besteht der Schaden in demjenigen Teile der bedungenen oder in deren Ermangelung der üblichen Fracht, welcher verlorengegangen ist.“
  * § 878 Abs 2: „Ist die Fracht taxiert und die Taxe nach § 793, Abs. 4, in bezug auf einen von dem Versicherer zu ersetzenden Schaden maßgebend, so besteht der Schaden in ebensovielen Prozenten der Taxe, als Prozente der bedungenen oder üblichen Fracht verloren sind.“
* **§ 879 UGB:**
  * § 879 Abs 1: „Bei einem imaginären Gewinn oder einer Provision, die von der Ankunft der Güter erwartet werden, besteht der Schaden, wenn die Güter in beschädigtem Zustand ankommen, in ebensovielen Prozenten des als Gewinn oder Provision versicherten Betrags, als der nach § 875 zu ermittelnde Schaden an den Gütern Prozente des Versicherungswerts der letzteren beträgt.“
  * § 879 Abs 2: „Erreicht ein Teil der Güter den Bestimmungshafen nicht, so besteht der Schaden in ebensovielen Prozenten des als Gewinn oder Provision versicherten Betrags, als der Wert des in dem Bestimmungshafen nicht angelangten Teiles der Güter Prozente des Wertes aller Güter beträgt.“
  * § 879 Abs 3: „Sind bei der Versicherung des imaginären Gewinns in Ansehung des nicht angelangten Teiles der Güter die Voraussetzungen des § 860 vorhanden, so kommt von dem Schaden der im § 860 bezeichnete Überschuß in Abzug.“
* **§ 880 UGB:**
  * § 880: „Bei Bodmerei- oder Havereigeldern besteht im Falle eines teilweisen Verlustes der Schaden in dem Ausfalle, welcher sich darauf gründet, daß der Gegenstand, der verbodmet oder für den die Havereigelder vorgeschossen oder verausgabt sind, zur Deckung der Bodmerei- oder Havereigelder infolge späterer Unfälle nicht mehr genügt.“
* **§ 881 UGB:**
  * § 881: „Der Versicherer hat den nach den §§ 872 bis 880 zu berechnenden Schaden vollständig zu vergüten, wenn zum vollen Werte versichert war, jedoch unbeschadet der Vorschrift des § 800; war nicht zum vollen Werte versichert, so hat er nach Maßgabe des § 792 nur einen verhältnismäßigen Teil dieses Schadens zu vergüten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS, Justiz, Rechtssätze): ‚UGB §N‘ und ‚HGB §N‘ je für die §§ 850 bis 884: keine Treffer. Wortsuchen in Justiz, VwGH und VfGH, je in Rechtssätzen und Entscheidungstexten (Trefferzahlen Justiz, Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 und 2, ‚Transportversicherung‘ 33 und 120, ‚Totalverlust‘ 9 und 159, ‚Abandon‘ 4 und 2, ‚Strandung‘ 0 und 6, ‚Verschollenheit‘ 6 und 32, ‚Teilschaden‘ 9 und 91, ‚Seeschiff UND Versicherer‘ 0 und 1; VwGH: ‚Totalverlust‘ 2 und 45, ‚Transportversicherung‘ 0 und 12, ‚Verschollenheit‘ 1 und 1, ‚Teilschaden‘ 0 und 1, sonst 0; VfGH: ‚Totalverlust‘ 0 und 4, ‚Transportversicherung‘ 0 und 2, ‚Verschollenheit‘ 1 und 4, sonst 0. Gelesen wurden nur die unten genannten Fundstellen, die übrigen Treffer nicht. Zu den §§ 850 bis 884 wurde darin keine Entscheidung gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 875 Abs 1 und §§ 876, 878, 879 sagen nicht, wie gerundet wird; das Modell gibt beide Grenzen.
* § 875 Abs 2 sagt nicht, welcher Wert gilt, wenn Verkauf und Abschätzung verschiedene Beträge ergeben; dann keine Zahl.
* § 875 Abs 2 Satz 2 verweist auf § 658 Abs 1; dass auch dessen Abzug ersparter Kosten auf den Bruttowert angewendet wird, sagt § 875 nicht.
* § 881 (‚unbeschadet der Vorschrift des § 800‘): Das Modell mindert zuerst den Schaden um den ersparten Teil und nimmt dann den Anteil, weil § 881 bei Unterversicherung nur einen Anteil ‚dieses Schadens‘ gibt, und § 800 sagt, für den ersparten Teil werde nicht ersetzt.
* § 877 Abs 1: Sind die Kosten höher als der Erlös, rechnet das Modell mit einem Reinerlös von null, der Schaden ist nie höher als der Versicherungswert.

## Befunde

* **Befund:** Beschädigte Güter am Ziel: Man vergleicht den Wert heil und beschädigt; um so viele Prozent ist der Versicherungswert beschädigt. Verlorene Teile und Notverkäufe werden ebenso in Prozent gerechnet (`beschaedigung_875`, `verlust_verkauf_876_877`).
* **Befund:** Fracht: der verlorene Teil, bei besonders vereinbarter Taxe (festgelegter Summe) derselbe Prozentsatz; erhoffter Gewinn und Provision leiden im selben Verhältnis wie die Güter (`fracht_878`, `gewinn_879`).
* **Befund:** Der Versicherer zahlt den berechneten Schaden voll nur bei voller Versicherung, sonst anteilig; nie mehr als Schaden, Summe oder Wert (`anschluss_881`, `ersatz_881_deckel`). Kleine Schäden bis drei Prozent sind nach § 845 nicht zu ersetzen; diese Grenze rechnet `ersatz881` nicht mit.

## Nicht modelliert

* @nicht-modelliert 10001702/p877/abs3: Vorbehalt (die §§ 834 bis 838 bleiben unberührt); er ändert keine Rechnung dieses Paragraphen.
* Die Kosten, die neben dem Schaden nach § 840 Abs 2 voll ersetzt werden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 875 bis 881 UGB (Seeversicherung: Teilschaden an Gütern, Fracht, Gewinn, Bodmerei- und Havereigelder, Anteil bei Unterversicherung) | `beschaedigung_875`, `fracht_878`, `gewinn_879`, `ersatz_881_deckel`

namespace AustrianLawLean.UGB.SeeversicherungTeilschadenGut

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.SeeversicherungEntschaedigung (Police Spanne entschaedigung versicherungswert)
open AustrianLawLean.UGB.SeeversicherungWert (Deckung800)
open AustrianLawLean.UGB.SeeversicherungTotalverlust (Anlass860 ab860 abzug800Cent ueberschuss860Cent)
open AustrianLawLean.UGB.ErsatzHoeheHoechstbetrag (Zeit658 zeit658)

/-- `betrag` mal `teil` durch `ganzes`, abgerundet und aufgerundet (eine Rundungsregel fehlt); mehr als das Ganze zählt nicht. -/
def anteilig (betrag teil ganzes : Nat) : Spanne :=
  ⟨betrag * min teil ganzes / ganzes, (betrag * min teil ganzes + ganzes - 1) / ganzes⟩

/-! ## Güter (§§ 875 bis 877) -/

/-- § 875 gilt in der gelesenen Fassung seit 1. Jänner 1940. -/
def ab875 (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨1940, 1, 1⟩

/-- § 875 Abs 1: Kommen Güter beschädigt am Bestimmungshafen an, zeigt der Vergleich des Bruttowerts beschädigt und unbeschädigt, wie viele Prozent verloren sind; ebenso viele Prozent des Versicherungswerts sind der Schaden. ‚none‘: unbeschädigter Wert null oder vor 1940.

@key 10001702/p875/abs1/satz1
@key 10001702/p875/abs1/satz2 -/
def schaden875 (stichtag : Datum) (unbeschaedigtCent beschaedigtCent versicherungswertCent : Nat) : Option Spanne :=
  if ab875 stichtag && unbeschaedigtCent != 0 then
    some (anteilig versicherungswertCent (unbeschaedigtCent - beschaedigtCent) unbeschaedigtCent)
  else none

/-- § 875 Abs 2 Satz 1: Der beschädigte Wert kommt aus öffentlichem Verkauf oder, wenn der Versicherer einwilligt, aus Abschätzung. ‚none‘: nichts Verwertbares oder beide Wege ergeben verschiedene Werte und es steht nicht fest, welcher gilt.

@key 10001702/p875/abs2/satz1 -/
def ermittlung875 (stichtag : Datum) (verkaufCent schaetzungCent : Option Nat) (versichererWilligtEin : Wertung) : Option Nat :=
  if ab875 stichtag then
    match versichererWilligtEin, verkaufCent, schaetzungCent with
    | .nein, v, _ => v
    | _, some v, some s => if v = s then some v else none
    | .ja, none, s => s
    | .ja, v, none => v
    | .offen, v, none => v
    | .offen, none, some _ => none
  else none

/-- § 875 Abs 2 Satz 2: Der unbeschädigte Wert richtet sich nach § 658 Abs 1: der Zeitpunkt ist der Beginn der Löschung, wird nicht gelöscht die Ankunft (Ort: der Bestimmungsort).

@key 10001702/p875/abs2/satz2 -/
def wertUnbeschaedigt875 (stichtag : Datum) (entloescht : Wertung) (wertBeiLoeschungCent wertBeiAnkunftCent : Option Nat) :
    Option Nat :=
  if ab875 stichtag then
    match zeit658 .bestimmungsortErreicht entloescht with
    | .beginnLoeschung => wertBeiLoeschungCent
    | .ankunft => wertBeiAnkunftCent
    | .offen => if wertBeiLoeschungCent = wertBeiAnkunftCent then wertBeiLoeschungCent else none
  else none

/-- Der Ersatz nach § 875: Schaden und daneben die Kosten. -/
structure Ersatz875 where
  schaden : Option Spanne
  /-- ‚none‘: vor 1940, die damalige Fassung ist nicht gelesen. -/
  kostenCent : Option Nat
  deriving DecidableEq, Repr

/-- § 875 Abs 3: Außerdem trägt der Versicherer die Kosten der Besichtigung, der Abschätzung und des Verkaufs.

@key 10001702/p875/abs3 -/
def ersatz875 (stichtag : Datum) (unbeschaedigtCent beschaedigtCent versicherungswertCent besichtigungCent abschaetzungCent
    verkaufCent : Nat) : Ersatz875 :=
  ⟨schaden875 stichtag unbeschaedigtCent beschaedigtCent versicherungswertCent,
    if ab875 stichtag then some (besichtigungCent + abschaetzungCent + verkaufCent) else none⟩

/-- § 876: Geht ein Teil der Güter auf der Reise verloren, ist der Schaden derselbe Prozentsatz des Versicherungswerts wie der verlorene Teil am Güterwert. ‚none‘: Güterwert null.

@key 10001702/p876/t1 -/
def schaden876 (gueterWertCent verlorenWertCent versicherungswertCent : Nat) : Option Spanne :=
  if gueterWertCent = 0 then none else some (anteilig versicherungswertCent verlorenWertCent gueterWertCent)

/-- § 877 Abs 1: Werden Güter auf der Reise infolge eines Unfalls verkauft, ist der Schaden der Versicherungswert weniger den Reinerlös (Erlös ohne Fracht, Zölle und Verkaufskosten), nie über dem Versicherungswert. ‚none‘: nicht infolge eines Unfalls oder offen.

@key 10001702/p877/abs1 -/
def schaden877Cent (infolgeUnfall : Wertung) (erloesCent frachtCent zoelleCent verkaufskostenCent versicherungswertCent : Nat) :
    Option Nat :=
  if infolgeUnfall = .ja then
    some (versicherungswertCent - (erloesCent - (frachtCent + zoelleCent + verkaufskostenCent)))
  else none

/-! ## Fracht (§ 878) -/

/-- § 878 Abs 1 und 2: Bei teilweisem Verlust der Fracht ist der Schaden der verlorene Teil der bedungenen, sonst der üblichen Fracht. Ist die Fracht taxiert und die Taxe nach § 793 Abs 4 (besondere Abrede) maßgebend, gilt derselbe Prozentsatz der Taxe (nach Herabsetzung, § 793 Abs 2). ‚none‘: keine Fracht oder die Taxe steht nicht fest.

@key 10001702/p878/abs1
@key 10001702/p878/abs2 -/
def schaden878 (police : Police) (besondersBedungen : Bool) (bedungeneFrachtCent : Option Nat) (ueblicheFrachtCent verlorenCent : Nat) :
    Option Spanne :=
  let fracht := bedungeneFrachtCent.getD ueblicheFrachtCent
  if fracht = 0 then none
  else if besondersBedungen && police.taxeCent.isSome && !police.vorlaeufig then
    (versicherungswert police).map fun t => anteilig t verlorenCent fracht
  else some ⟨min verlorenCent fracht, min verlorenCent fracht⟩

/-! ## Imaginärer Gewinn und Provision (§ 879) -/

/-- § 879 Abs 1: Kommen die Güter beschädigt an, ist der Schaden am versicherten Gewinn oder an der Provision derselbe Prozentsatz wie der Güterschaden nach § 875 am Versicherungswert, also der Wertverlust am Bruttowert. ‚none‘: wie bei § 875.

@key 10001702/p879/abs1 -/
def gewinnSchadenBeschaedigt879 (stichtag : Datum) (gewinnCent unbeschaedigtCent beschaedigtCent : Nat) : Option Spanne :=
  if ab875 stichtag && unbeschaedigtCent != 0 then
    some (anteilig gewinnCent (unbeschaedigtCent - beschaedigtCent) unbeschaedigtCent)
  else none

/-- § 879 Abs 2: Erreicht ein Teil der Güter den Bestimmungshafen nicht, ist der Schaden derselbe Prozentsatz wie der Wert des nicht angekommenen Teils am Wert aller Güter. ‚none‘: Güterwert null.

@key 10001702/p879/abs2 -/
def gewinnSchadenFehlend879 (gewinnCent gesamtWertCent fehlenderWertCent : Nat) : Option Spanne :=
  if gesamtWertCent = 0 then none else some (anteilig gewinnCent fehlenderWertCent gesamtWertCent)

/-- § 879 Abs 3: Liegen beim nicht angekommenen Teil die Voraussetzungen des § 860 vor, wird dessen Überschuss vom Schaden abgezogen; nie unter null. Bei anderem Anlass bleibt der Schaden. `teilVersicherungswertCent` ist der Versicherungswert des nicht angelangten Teils (§ 860), nicht sein Wert nach § 879 Abs 2; der Erlös oder die Vergütung ist der für diesen Teil. Der Absatz spricht nur vom imaginären Gewinn; für die Provision ist die Funktion nicht aufzurufen.

@key 10001702/p879/abs3 -/
def nachAbzug860_879 (stichtag : Datum) (schaden : Spanne) (anlass : Anlass860)
    (erloesOderVerguetungCent teilVersicherungswertCent : Nat) :
    Option Spanne :=
  if ab860 stichtag then
    let u := (ueberschuss860Cent stichtag anlass erloesOderVerguetungCent teilVersicherungswertCent).getD 0
    some ⟨schaden.untereCent - u, schaden.obereCent - u⟩
  else none

/-! ## Bodmerei- und Havereigelder (§ 880) -/

/-- § 880: Bei teilweisem Verlust ist der Schaden der Ausfall, weil der verpfändete oder mit Havereigeld belastete Gegenstand durch spätere Unfälle zur Deckung nicht mehr reicht. ‚none‘: nicht infolge späterer Unfälle, oder nichts mehr da (dann Totalverlust, § 857).

@key 10001702/p880/t1 -/
def schaden880Cent (infolgeSpaetererUnfaelle : Wertung) (gelderCent deckungCent : Nat) : Option Nat :=
  if infolgeSpaetererUnfaelle = .ja && deckungCent != 0 then some (gelderCent - deckungCent) else none

/-! ## Anschluss an die Versicherungssumme (§ 881) -/

/-- § 881: Der nach den §§ 872 bis 880 berechnete Schaden wird bei voller Versicherung ganz ersetzt, abzüglich dessen, was nach § 800 nicht ersetzt wird; bei Unterversicherung nur verhältnismäßig (§ 792). Lesart: Der Abzug nach § 800 mindert den Schaden, erst dann folgt der Anteil. Die Grenze von drei Prozent für besondere Havereien (§ 845) ist hier nicht angewendet; ein Schaden bis dahin wird nach § 845 nicht ersetzt.

@key 10001702/p881/t1 -/
def ersatz881 (summeCent wertCent schadenCent : Nat) (deckung : Deckung800) (mitversicherteKostenCent erspartCent : Nat) : Spanne :=
  entschaedigung summeCent wertCent (schadenCent - abzug800Cent deckung mitversicherteKostenCent erspartCent)

/-! ## Sätze -/

/-- **Befund (§ 875):** Unbeschädigt 10 000, beschädigt 6 000, Versicherungswert 8 000: 40 Prozent, also 3 200. -/
theorem beschaedigung_875 :
    schaden875 ⟨2026, 1, 1⟩ 10000 6000 8000 = some ⟨3200, 3200⟩ ∧
      schaden875 ⟨2026, 1, 1⟩ 3000 2000 1000 = some ⟨333, 334⟩ ∧
      schaden875 ⟨2026, 1, 1⟩ 10000 12000 8000 = some ⟨0, 0⟩ ∧
      schaden875 ⟨2026, 1, 1⟩ 0 0 8000 = none ∧
      schaden875 ⟨1940, 1, 1⟩ 10000 6000 8000 = some ⟨3200, 3200⟩ ∧
      schaden875 ⟨1939, 12, 31⟩ 10000 6000 8000 = none ∧
      ersatz875 ⟨2026, 1, 1⟩ 10000 6000 8000 100 200 300 = ⟨some ⟨3200, 3200⟩, some 600⟩ ∧
      ersatz875 ⟨1939, 12, 31⟩ 10000 6000 8000 100 200 300 = ⟨none, none⟩ := by decide

/-- **Befund (§ 875 Abs 2):** Abschätzung nur mit Einwilligung; der unbeschädigte Wert zum Beginn der Löschung oder bei Ankunft. -/
theorem ermittlung_875 :
    ermittlung875 ⟨2026, 1, 1⟩ (some 500) (some 600) .nein = some 500 ∧
      ermittlung875 ⟨2026, 1, 1⟩ (some 500) (some 600) .ja = none ∧
      ermittlung875 ⟨2026, 1, 1⟩ (some 500) (some 500) .ja = some 500 ∧
      ermittlung875 ⟨2026, 1, 1⟩ none (some 600) .ja = some 600 ∧
      ermittlung875 ⟨2026, 1, 1⟩ none (some 600) .nein = none ∧
      ermittlung875 ⟨2026, 1, 1⟩ none (some 600) .offen = none ∧
      ermittlung875 ⟨2026, 1, 1⟩ (some 500) none .offen = some 500 ∧
      ermittlung875 ⟨2026, 1, 1⟩ (some 500) none .ja = some 500 ∧
      ermittlung875 ⟨1939, 12, 31⟩ (some 500) none .nein = none ∧
      wertUnbeschaedigt875 ⟨2026, 1, 1⟩ .ja (some 900) (some 800) = some 900 ∧
      wertUnbeschaedigt875 ⟨2026, 1, 1⟩ .nein (some 900) (some 800) = some 800 ∧
      wertUnbeschaedigt875 ⟨2026, 1, 1⟩ .offen (some 900) (some 800) = none ∧
      wertUnbeschaedigt875 ⟨2026, 1, 1⟩ .offen (some 900) (some 900) = some 900 ∧
      wertUnbeschaedigt875 ⟨1939, 12, 31⟩ .ja (some 900) (some 800) = none := by decide

/-- **Befund (§§ 876, 877):** Ein Viertel verloren ist ein Viertel des Versicherungswerts; beim Notverkauf Wert weniger Reinerlös. -/
theorem verlust_verkauf_876_877 :
    schaden876 1000 250 800 = some ⟨200, 200⟩ ∧ schaden876 1000 2000 800 = some ⟨800, 800⟩ ∧ schaden876 0 0 800 = none ∧
      schaden877Cent .ja 6000 500 300 200 10000 = some 5000 ∧ schaden877Cent .ja 100 500 300 200 10000 = some 10000 ∧
      schaden877Cent .ja 20000 0 0 0 10000 = some 0 ∧ schaden877Cent .offen 6000 0 0 0 10000 = none := by decide

/-- Muster: Fracht taxiert mit 12 000, wahrer Wert 10 000. -/
def frachtPolice : Police := ⟨10000, some 12000, false, 10000, ⟨false, .offen, none⟩⟩

/-- **Befund (§ 878):** Ohne Abrede der verlorene Teil der Fracht; mit Abrede derselbe Prozentsatz der Taxe. -/
theorem fracht_878 :
    schaden878 frachtPolice false (some 10000) 9000 2500 = some ⟨2500, 2500⟩ ∧
      schaden878 frachtPolice true (some 10000) 9000 2500 = some ⟨3000, 3000⟩ ∧
      schaden878 frachtPolice false none 8000 9000 = some ⟨8000, 8000⟩ ∧
      schaden878 { frachtPolice with vorlaeufig := true } true (some 10000) 9000 2500 = some ⟨2500, 2500⟩ ∧
      schaden878 { frachtPolice with herabsetzung := ⟨true, .ja, none⟩ } true (some 10000) 9000 2500 = none ∧
      schaden878 frachtPolice false (some 0) 9000 2500 = none := by decide

/-- **Befund (§ 879):** Der Gewinn leidet im selben Verhältnis wie die Güter; ein Überschuss nach § 860 wird abgezogen. -/
theorem gewinn_879 :
    anteilig 1 1 3 = ⟨0, 1⟩ ∧ gewinnSchadenBeschaedigt879 ⟨2026, 1, 1⟩ 2000 0 0 = none ∧
      gewinnSchadenBeschaedigt879 ⟨2026, 1, 1⟩ 2000 1 0 = some ⟨2000, 2000⟩ ∧
    gewinnSchadenBeschaedigt879 ⟨2026, 1, 1⟩ 2000 10000 6000 = some ⟨800, 800⟩ ∧
      gewinnSchadenBeschaedigt879 ⟨1939, 12, 31⟩ 2000 10000 6000 = none ∧
      gewinnSchadenFehlend879 2000 10000 2500 = some ⟨500, 500⟩ ∧ gewinnSchadenFehlend879 2000 0 0 = none ∧
      nachAbzug860_879 ⟨2026, 1, 1⟩ ⟨500, 500⟩ .guenstigVerkauft 2700 2500 = some ⟨300, 300⟩ ∧
      nachAbzug860_879 ⟨2026, 1, 1⟩ ⟨500, 500⟩ .guenstigVerkauft 3500 2500 = some ⟨0, 0⟩ ∧
      nachAbzug860_879 ⟨2026, 1, 1⟩ ⟨500, 500⟩ .sonstiger 3500 2500 = some ⟨500, 500⟩ ∧
      nachAbzug860_879 ⟨1939, 12, 31⟩ ⟨500, 500⟩ .guenstigVerkauft 2700 2500 = none := by decide

/-- **Befund (§ 880):** Der Ausfall; ohne Rest ist es Totalverlust. -/
theorem ausfall_880 :
    schaden880Cent .ja 10000 7000 = some 3000 ∧ schaden880Cent .ja 10000 12000 = some 0 ∧ schaden880Cent .ja 10000 0 = none ∧
      schaden880Cent .nein 10000 7000 = none := by decide

/-- **Befund (§ 881):** Wert 100 000, Summe 80 000, Schaden 50 000, erspart 10 000: erst § 800, dann der Anteil, also 32 000. -/
theorem anschluss_881 :
    ersatz881 8000000 10000000 5000000 .ausruestungOderHeuer 1000000 1000000 = ⟨3200000, 3200000⟩ ∧
      ersatz881 10000000 10000000 5000000 .ausruestungOderHeuer 1000000 1000000 = ⟨4000000, 4000000⟩ ∧
      ersatz881 8000000 10000000 5000000 .sonstige 1000000 1000000 = ⟨4000000, 4000000⟩ := by decide

/-- **Befund (§§ 858, 881):** Ist der Schaden so hoch wie der Versicherungswert, liegt `ersatz881` in der Spanne von `zahlung858Cent`, mit derselben oberen Grenze. -/
theorem total_in_spanne_858_881 (s w k e : Nat) (d : Deckung800) :
    (AustrianLawLean.UGB.SeeversicherungTotalverlust.zahlung858Cent s w d k e).untereCent ≤ (ersatz881 s w w d k e).untereCent ∧
      (ersatz881 s w w d k e).obereCent =
        (AustrianLawLean.UGB.SeeversicherungTotalverlust.zahlung858Cent s w d k e).obereCent := by
  refine ⟨?_, rfl⟩
  show min s w - abzug800Cent d k e ≤ min (w - abzug800Cent d k e) w * min s w / w
  by_cases hw : w = 0
  · subst hw; simp
  generalize abzug800Cent d k e = a
  rw [Nat.min_eq_left (Nat.sub_le w a)]
  apply (Nat.le_div_iff_mul_le (Nat.pos_of_ne_zero hw)).2
  rw [Nat.sub_mul, Nat.sub_mul, Nat.mul_comm w (min s w)]
  have : a * min s w ≤ a * w := Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
  omega

/-- **Befund (§ 881):** Nie mehr als Schaden, Versicherungssumme und Wert. -/
theorem ersatz_881_deckel (s w d k e : Nat) (dk : Deckung800) :
    (ersatz881 s w d dk k e).obereCent ≤ d ∧ (ersatz881 s w d dk k e).obereCent ≤ s ∧ (ersatz881 s w d dk k e).obereCent ≤ w := by
  have h := AustrianLawLean.UGB.SeeversicherungEntschaedigung.nie_mehr_als_schaden_summe_wert s w
    (d - abzug800Cent dk k e)
  exact ⟨Nat.le_trans h.1 (Nat.sub_le _ _), h.2.1, h.2.2⟩

end AustrianLawLean.UGB.SeeversicherungTeilschadenGut
