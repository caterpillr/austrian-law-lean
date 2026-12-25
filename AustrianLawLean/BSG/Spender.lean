import AustrianLawLean.BSG.Einrichtung

/-!
# Blutspender: Zustimmung, Aufklärung, Eignung und Spenderausweis (§§ 8, 9, 12 BSG 1999)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Blutsicherheitsgesetz 1999 (BSG 1999), Gesetzesnummer `10011145`:
§ 8 (`NOR40066050`), § 9 (`NOR40217468`), § 12 (`NOR12143070`), § 29 (`NOR40217469`).

Frühere Fassungen, gelesen am 25. Dezember 2026: § 8 bis 5. Juli 2005 (`NOR12143066`): Abs 2 ohne den Satz über den Zweck der
Verwendung; § 9 bis 31. Juli 2019 (`NOR12143067`): Eignung nur durch einen Arzt, ohne die Ausnahme für mobile Einrichtungen.

Zitat (RIS, geltende Fassung):
* **§ 8 Abs 1 BSG 1999:** „Blut und Blutbestandteile dürfen einem Spender nur mit seiner vorherigen schriftlichen Zustimmung entnommen
  werden. Die Zustimmung zur Gewinnung hat freiwillig und ohne Zwang zu erfolgen.“
* **§ 8 Abs 2 BSG 1999:** „Vor der ersten Gewinnung von Blut oder Blutbestandteilen ist der Spender über das dabei angewendete Verfahren
  sowie über die mit einer Spende verbundenen möglichen Nebenwirkungen und Gefahren für seine Gesundheit aufzuklären. Diese Aufklärung
  ist bei wiederholt spendenden Personen einmal jährlich zu wiederholen. Der Spender ist weiters über den beabsichtigten Zweck der
  Verwendung der Spende aufzuklären.“
* **§ 9 Abs 2 BSG 1999:** „Die Beurteilung der gesundheitlichen Eignung von Spendern ist durch einen hiezu qualifizierten und zur
  selbständigen Berufsausübung in Österreich berechtigten Arzt vorzunehmen“. Abweichend davon kann in mobilen Blutspendeeinrichtungen
  „über die Zulassung zur Vollblutspende aufgrund eines standardisierten Anamnesebogens und nach den Vorgaben eines hiefür
  qualifizierten und zur selbstständigen Berufsausübung berechtigten Arztes durch hiefür qualifizierte Angehörige des gehobenen
  Dienstes für Gesundheits- und Krankenpflege entschieden werden“.
* **§ 12 Abs 3 Satz 1 BSG 1999:** „Jeder Spender darf sich nach Maßgabe von Abs. 4 nur einen Spenderausweis für die Spende von Vollblut
  oder von Blutbestandteilen ausstellen lassen.“

## Rechtsprechung

Suchweg am 25. Dezember 2026: Suchworte ‚Blutsicherheitsgesetz‘ und ‚Blutspendeeinrichtung‘ bei allen Gerichten, Norm ‚BSG 1999 § 9‘
beim `Vwgh` (keine Treffer). Keine Entscheidung zu Zustimmung, Aufklärung, Eignung oder Ausweis.

## Geltungsbeginn

§ 29 Abs 1: Anwendung auf Sachverhalte nach dem 10. März 1999. Der Satz über die Aufklärung zum Zweck (§ 8 Abs 2 Satz 3) gilt in der
Fassung ab 6. Juli 2005; die Ausnahme des § 9 Abs 2 seit 1. August 2019 (§ 29 Abs 8). Funktionen mit Stichtag geben vor dem Beginn
der gelesenen Fassung `none`.

## Befunde

* Die jährliche Wiederholung der Aufklärung lässt offen, ob zwölf Monate oder das Kalenderjahr gemeint sind; bis zum Jahrestag ist sie
  jedenfalls gewahrt, nach dem Ende des Folgejahres jedenfalls verletzt (`aufklaerung_grenze`).
* Die Pflegeperson darf in der mobilen Einrichtung nur über die Zulassung zur Vollblutspende entscheiden, nicht über andere Spenden
  (`bsg_eignung_grenze`).

## Nicht modelliert

* § 8 Abs 3 und 7 (Hinweise), Abs 5 und 6 (Privatsphäre, Datenweitergabe im Betrieb).
* § 8 Abs 4 (Gewinnverbot): `BSG/Spende.lean`.
* Die Kriterien der gesundheitlichen Eignung (§ 9 Abs 1, § 21 Z 1: Verordnung).
* § 12 Abs 3 Satz 1 (nur ein Ausweis je Spendenart) und Satz 2 (Bekanntgabe geänderter Namen und Wohnsitze) und Abs 4 Satz 3 (Hinweis auf dem Ersatzausweis).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 12 BSG 1999: Zustimmung, jährliche Aufklärung, Eignungsbeurteilung, Spenderausweis | `aufklaerung_grenze`, `bsg_eignung_grenze`

namespace AustrianLawLean.BSG.Spender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 29 Abs 1: erst Sachverhalte nach dem 10. März 1999. -/
def anwendbar (stichtag : Datum) : Bool := Datum.lt BSG.Einrichtung.anwendbarNach stichtag

/-- § 8 Abs 1: Entnahme nur mit vorheriger schriftlicher Zustimmung, freiwillig und ohne Zwang. `schriftlichVorher` ist die Tatsache,
`freiwillig` die Wertung. Geprüft wird nur die Zustimmung, nicht die übrigen Voraussetzungen der Entnahme (Aufklärung, Eignung).
`none` vor dem 11. März 1999. -/
def zustimmungGedeckt (stichtag : Datum) (schriftlichVorher : Bool) (freiwillig : Wertung) : Option Wertung :=
  if anwendbar stichtag then some (if schriftlichVorher then freiwillig else .nein) else none

/-- Was ein Spender vor der Spende erfahren hat (§ 8 Abs 2). -/
structure Aufklaerung where
  /-- Verfahren, mögliche Nebenwirkungen und Gefahren. -/
  verfahrenUndRisiken : Bool
  /-- Beabsichtigter Zweck der Verwendung. -/
  zweck : Bool
  deriving DecidableEq, Repr

/-- Beginn der Fassung von § 8 mit dem Satz über den Zweck (6. Juli 2005). -/
def zweckAb : Datum := { jahr := 2005, monat := 7, tag := 6 }

/-- § 8 Abs 2 Satz 1 und 3: ob der Inhalt der Aufklärung vollständig ist; der Zweck zählt seit dem 6. Juli 2005. `none` vor dem
11. März 1999. -/
def aufklaerungVollstaendig (stichtag : Datum) (a : Aufklaerung) : Option Bool :=
  if anwendbar stichtag then some (a.verfahrenUndRisiken && (Datum.lt stichtag zweckAb || a.zweck)) else none

/-- § 8 Abs 2 Satz 2: Bei wiederholt spendenden Personen ist die Aufklärung einmal jährlich zu wiederholen. `letzte` ist der Tag der
letzten Aufklärung. Bis zum Jahrestag `ja`, nach dem Ende des folgenden Kalenderjahres `nein`, dazwischen `offen` (zwölf Monate oder
Kalenderjahr sind zwei Lesarten). `none` vor dem 11. März 1999 und für einen Stichtag vor der letzten Aufklärung. -/
def wiederholungGewahrt (stichtag letzte : Datum) : Option Wertung :=
  if anwendbar stichtag && Datum.le letzte stichtag then
    some (if Datum.le stichtag (letzte.plusJahre 1) then .ja
      else if letzte.jahr + 1 < stichtag.jahr then .nein
      else .offen)
  else none

/-! ## Eignung (§ 9 Abs 2) -/

/-- Wer über die Eignung entscheidet und in welchem Rahmen. -/
structure Beurteilung where
  /-- Ein zur selbständigen Berufsausübung berechtigter, qualifizierter Arzt. -/
  durchArzt : Bool
  mobil : Bool
  /-- Es geht um die Zulassung zur Vollblutspende. -/
  vollblutZulassung : Bool
  /-- Qualifizierte Pflege, der die Aufgabe nach GuKG übertragen ist. -/
  pflegeUebertragen : Bool
  /-- Standardisierter Anamnesebogen und ärztliche Vorgaben. -/
  bogenUndVorgaben : Bool
  /-- Ein Zweifelsfall liegt vor. -/
  zweifelsfall : Bool
  /-- Unmittelbare Rückfrage bei einem entsprechend ausgebildeten Arzt ist möglich. -/
  rueckfrageMoeglich : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 2 Satz 2 („in Zweifelsfällen eine unmittelbare Rückfrage … möglich ist“): Die Ausnahme verlangt nach der Lesart des Modells
die Möglichkeit der Rückfrage nur im Zweifelsfall. Ob die Rückfrage allgemein möglich sein muss, ist nicht entschieden: Ohne
Möglichkeit ohne Zweifelsfall gibt das Modell `offen`. -/
def pflegeDarf (b : Beurteilung) : Wertung :=
  if b.mobil && b.vollblutZulassung && b.pflegeUebertragen && b.bogenUndVorgaben then
    if b.rueckfrageMoeglich then .ja else if b.zweifelsfall then .nein else .offen
  else .nein

/-- § 9 Abs 2: ob die Eignungsbeurteilung zulässig vorgenommen wurde. `none` vor dem 11. März 1999. -/
def beurteilungZulaessig (stichtag : Datum) (b : Beurteilung) : Option Wertung :=
  if anwendbar stichtag then
    some (if b.durchArzt then .ja
      else if Datum.lt stichtag BSG.Einrichtung.mobilAusnahmeAb then .nein
      else pflegeDarf b)
  else none

/-! ## Spenderausweis (§ 12) -/

/-- Art der Spende für den Ausweis. -/
inductive Spenderart where
  | vollblut
  | blutbestandteile
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 2: Ob ein Ausweis angefertigt werden muss. Für Blutbestandteile bei der Erstspende Pflicht; für Vollblut nur bei
wiederholt spendenden Personen möglich, nie Pflicht. -/
inductive Ausweispflicht where
  | muss
  | kann
  /-- § 12 sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 2 nach Spenderart, ob es eine Erstspende ist und ob die Person wiederholt spendet. -/
def ausweis (art : Spenderart) (erstspende wiederholt : Bool) : Ausweispflicht :=
  match art with
  | .blutbestandteile => if erstspende then .muss else .nichtGeregelt
  | .vollblut => if wiederholt then .kann else .nichtGeregelt

/-- Ein Anlass nach § 12 Abs 4 und 5. -/
inductive Anlass where
  | unleserlich
  | verlust
  | dauerausschluss
  deriving DecidableEq, Repr

/-- Was die Einrichtung mit dem Ausweis tut. -/
inductive Folge where
  /-- Alten Ausweis (sofern vorliegend) als ungültig kennzeichnen und neuen ausstellen. -/
  | neuAusstellen
  /-- Ausweis einbehalten oder auf Wunsch mit allgemeinem Ungültigkeitshinweis zurückgeben. -/
  | einbehaltenOderZurueck
  /-- Weiteren Ausweis mit Dokumentation und Hinweis anfertigen. -/
  | zweitausweis
  /-- § 12 Abs 5 gilt nur, sofern der Ausweis der Einrichtung vorliegt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 12 Abs 4 und 5: die Folge eines Anlasses; `liegtVor` heißt, der Ausweis liegt der Einrichtung vor. -/
def folge (a : Anlass) (liegtVor : Bool) : Folge :=
  match a with
  | .unleserlich => .neuAusstellen
  | .verlust => .zweitausweis
  | .dauerausschluss => if liegtVor then .einbehaltenOderZurueck else .nichtGeregelt

/-! ## Sätze -/

/-- Ohne vorherige schriftliche Zustimmung ist die Entnahme nie zulässig, mit ihr entscheidet die Freiwilligkeit. -/
theorem bsg_zustimmung_faelle :
    zustimmungGedeckt ⟨2026, 1, 1⟩ false .ja = some .nein ∧ zustimmungGedeckt ⟨2026, 1, 1⟩ true .ja = some .ja ∧
    zustimmungGedeckt ⟨2026, 1, 1⟩ true .nein = some .nein ∧ zustimmungGedeckt ⟨2026, 1, 1⟩ true .offen = some .offen ∧
    zustimmungGedeckt ⟨1999, 3, 10⟩ true .ja = none := by decide

/-- Der Zweck gehört seit dem 6. Juli 2005 zur Aufklärung, am Tag davor nicht. -/
theorem zweck_grenze :
    aufklaerungVollstaendig ⟨2005, 7, 6⟩ ⟨true, false⟩ = some false ∧
    aufklaerungVollstaendig ⟨2005, 7, 5⟩ ⟨true, false⟩ = some true ∧
    aufklaerungVollstaendig ⟨2026, 1, 1⟩ ⟨true, true⟩ = some true ∧
    aufklaerungVollstaendig ⟨2026, 1, 1⟩ ⟨false, true⟩ = some false := by decide

/-- Am Tag der letzten Aufklärung gewahrt; für einen Stichtag davor oder vor der Anwendbarkeit keine Antwort. -/
theorem bsg_wiederholung_stichtag :
    wiederholungGewahrt ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some .ja ∧ wiederholungGewahrt ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩ = none ∧
      wiederholungGewahrt ⟨1999, 3, 10⟩ ⟨1999, 1, 1⟩ = none := by
  decide

/-- Bis zum Jahrestag ja, bis Ende des Folgejahres offen, danach nein. -/
theorem aufklaerung_grenze :
    wiederholungGewahrt ⟨2026, 3, 1⟩ ⟨2025, 3, 1⟩ = some .ja ∧ wiederholungGewahrt ⟨2026, 3, 2⟩ ⟨2025, 3, 1⟩ = some .offen ∧
    wiederholungGewahrt ⟨2026, 12, 31⟩ ⟨2025, 3, 1⟩ = some .offen ∧ wiederholungGewahrt ⟨2027, 1, 1⟩ ⟨2025, 3, 1⟩ = some .nein := by
  decide

/-- Ohne Arzt und ab August 2019 entscheidet bei bloßer Zulassung zur Vollblutspende genau die mobile Ausnahme. -/
theorem eignung_durch_pflege (b : Beurteilung) (s : Datum) (hs : anwendbar s = true)
    (h : b.durchArzt = false) (h2 : Datum.lt s BSG.Einrichtung.mobilAusnahmeAb = false) :
    beurteilungZulaessig s b = some (pflegeDarf b) := by
  simp [beurteilungZulaessig, hs, h, h2]

/-- Die mobile Vollblutzulassung durch die Pflege: seit August 2019, davor nicht; ohne Rückfrage nur im Zweifelsfall verboten. -/
theorem bsg_eignung_grenze :
    beurteilungZulaessig ⟨2019, 8, 1⟩ ⟨false, true, true, true, true, true, true⟩ = some .ja ∧
    beurteilungZulaessig ⟨2019, 7, 31⟩ ⟨false, true, true, true, true, true, true⟩ = some .nein ∧
    beurteilungZulaessig ⟨2026, 1, 1⟩ ⟨false, true, true, true, true, true, false⟩ = some .nein ∧
    beurteilungZulaessig ⟨2026, 1, 1⟩ ⟨false, true, true, true, true, false, false⟩ = some .offen ∧
    beurteilungZulaessig ⟨2026, 1, 1⟩ ⟨false, false, true, true, true, false, true⟩ = some .nein ∧
    beurteilungZulaessig ⟨2026, 1, 1⟩ ⟨false, true, false, true, true, false, true⟩ = some .nein ∧
    beurteilungZulaessig ⟨2026, 1, 1⟩ ⟨true, false, false, false, false, true, false⟩ = some .ja := by decide

/-- Der Ausweis: Pflicht nur bei der Erstspende von Blutbestandteilen, bei wiederholter Vollblutspende möglich. -/
theorem ausweis_faelle :
    ausweis .blutbestandteile true false = .muss ∧ ausweis .blutbestandteile false true = .nichtGeregelt ∧
    ausweis .vollblut false true = .kann ∧ ausweis .vollblut true false = .nichtGeregelt := by decide

/-- Bei Dauerausschluss regelt § 12 Abs 5 nur den vorliegenden Ausweis. -/
theorem bsg_folge_faelle :
    folge .dauerausschluss true = .einbehaltenOderZurueck ∧ folge .dauerausschluss false = .nichtGeregelt ∧
    folge .unleserlich false = .neuAusstellen ∧ folge .verlust true = .zweitausweis := by decide

end AustrianLawLean.BSG.Spender
