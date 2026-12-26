import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abstandnahme, Anfechtungsschutz, Löschung, Nachsicht und Entlassung aus der Gesamtschuld (§§ 206, 211a, 235 bis 237 BAO)

Fassung: RIS 26.12.2026, BAO (Gesetzesnummer `10003940`) § 206 (`NOR40145071`), § 211a (`NOR40274684`), § 235 (`NOR40013980`), § 236 (`NOR40072308`), § 237 (`NOR40013981`). CC BY 4.0.

Fassung: Verordnung BGBl. II Nr. 435/2005 über die Unbilligkeit (Gesetzesnummer `20004463`) § 1 (`NOR40072918`), § 2 (`NOR40072919`), § 3 (`NOR40216988`).
CC BY 4.0.

**§ 2 der Verordnung:** „Eine persönliche Unbilligkeit liegt insbesondere vor, wenn die Einhebung 1. die Existenz des Abgabepflichtigen oder
seiner ihm gegenüber unterhaltsberechtigten Angehörigen gefährden würde; 2. mit außergewöhnlichen wirtschaftlichen Auswirkungen verbunden
wäre, etwa wenn die Entrichtung der Abgabenschuldigkeit trotz zumutbarer Sorgfalt nur durch Vermögensveräußerung möglich wäre und dies
einer Verschleuderung gleichkäme.“

**§ 3 der Verordnung:** „Eine sachliche Unbilligkeit liegt bei der Einhebung von Abgaben insbesondere vor, soweit die Geltendmachung des
Abgabenanspruches 1. von Rechtsauslegungen des Verfassungsgerichtshofes oder des Verwaltungsgerichtshofes abweicht, wenn im Vertrauen auf
die betreffende Rechtsprechung für die Verwirklichung des die Abgabepflicht auslösenden Sachverhaltes bedeutsame Maßnahmen gesetzt wurden;“
(Z 2 ebenso für Auskünfte der Abgabenbehörde und amtliche Veröffentlichungen in der Findok).

## Was das Modul rechnet

Ob die Behörde überhaupt ein Ermessen hat: ‚Abstandnahme‘ (§ 206), ‚Löschung‘ (§ 235), ‚Nachsicht‘ (§ 236), ‚Entlassung‘ (§ 237). Die
Unbilligkeit, die höhere Gewalt und die Aussichtslosigkeit sind Wertungen. Die Verordnung zählt ‚insbesondere‘ auf: Trifft keines der
Beispiele zu, ist die Unbilligkeit nicht verneint, sondern offen. Dazu der Anfechtungsschutz nach § 211a.

## Rechtsprechung

VwGH, abgefragt am 26. Dezember 2026 (Rechtssätze mit Text):
* **VwGH Ra 2024/15/0056** (ECLI:AT:VWGH:2026:RA2024150056.L01): »Die Unbilligkeit der Abgabeneinhebung nach der Lage des Falles ist tatbestandsmäßige Voraussetzung für die in § 236 BAO vorgesehene Ermessensentscheidung.«
* **VwGH Ra 2025/13/0136** (ECLI:AT:VWGH:2026:RA2025130136.L01): »Die Abschreibung von Abgabenschuldigkeiten durch Nachsicht setzt einen hierauf gerichteten Antrag voraus, wobei den Antragsteller eine erhöhte Mitwirkungspflicht trifft.«
* **VwGH 2011/16/0190** (ECLI:AT:VWGH:2011:2011160190.X01): »Während für die Nachsicht (§ 236 BAO) das Vorliegen der maßgeblichen Voraussetzungen bei allen Mitschuldnern gefordert wird, genügt es für eine Maßnahme nach § 237 BAO, wenn die Billigkeitsgründe lediglich in der Person des antragstellenden Gesamtschuldners gelegen sind.«
* **VwGH Ra 2025/15/0043** (ECLI:AT:VWGH:2026:RA2025150043.L03): Die Abstandnahme nach § 206 ist Ermessen; im Ermessen ist zu prüfen, ob sie einer Haftung entgegenstehen könnte.
* **VwGH Ra 2024/15/0056** (ECLI:AT:VWGH:2026:RA2024150056.L04): Maßgebend sind die Vermögens- und Einkommensverhältnisse im Zeitpunkt der Entscheidung über das Ansuchen.
* ECLI:AT:VWGH:2022:RA2020150079.L02 (Stammrechtssatz): Keine sachliche Unbilligkeit, wenn ein Fehler der Lohnsteuerberechnung mit dem
  Erstattungsantrag nach § 240 Abs 3 hätte beseitigt werden können und dieser unterlassen wurde.

## Spannungen

**Wortlautfragen:**
- § 211a sagt nicht, für welche Verfahren der Anfechtungsausschluss gilt, die vor dem 1. Jänner 2026 begonnen haben; das Modell antwortet
  für frühere Stichtage nur ‚vor dem Inkrafttreten‘.

## Befunde

* **Gerechnet** (`bao_unbilligkeit_nie_nein`) — Aus den Beispielen der Verordnung folgt nie, dass eine Einhebung nicht unbillig ist.
* **Gerechnet** (`bao_entlassung_wie_nachsicht_nur_person`) — Für die Entlassung zählt die Unbilligkeit bei der Person, die den Antrag stellt.

## Nicht modelliert

* § 211a Abs 3 (Sondermasse und Rang der Immobilienertragsteuer): Zuweisung im Insolvenzverfahren.
* Der Wortlaut von Art 9 des Bundesgesetzes BGBl. I Nr. 112/2005 (Katastrophenschäden) und das Verfahren über die Nachsicht.

@nicht-modelliert 10003940/p211a/abs3/satz1: Sondermasse im Insolvenzverfahren, Verteilung nach IO und EO.
@nicht-modelliert 10003940/p211a/abs3/satz2: Rang der Immobilienertragsteuer in der Exekutionsordnung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 206, 211a, 235 bis 237 BAO, VO BGBl. II Nr. 435/2005, Nachsicht | `bao_unbilligkeit_nie_nein`, `bao_entlassung_wie_nachsicht_nur_person`, `bao_abstandnahme_laesst_anspruch_und_haftung`, `bao_loeschung_nie_vor_faelligkeit`, `bao_anfechtung_nur_ueber_4000_euro`

namespace AustrianLawLean.BAO.Nachsicht235

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender kalender2026)

/-- Ausgang einer Maßnahme: Ermessen der Behörde, ausgeschlossen oder noch nicht beurteilbar. -/
inductive Ausgang where
  | ermessen | ausgeschlossen | offen
  deriving DecidableEq, Repr

/-- Aus den Voraussetzungen folgt Ermessen (`ja`), Ausschluss (`nein`) oder `offen`. -/
def ausWertung : Wertung → Ausgang
  | .ja => .ermessen
  | .nein => .ausgeschlossen
  | .offen => .offen

/-! ## Abstandnahme von der Festsetzung (§ 206) -/

/-- § 206 Abs 1: Die Behörde kann ganz oder teilweise Abstand nehmen, wenn ein Notstand durch höhere Gewalt vorliegt (lit a,
    Katastrophenschäden), der Anspruch mit Bestimmtheit nicht durchsetzbar sein wird (lit b) oder in gleichgelagerten Fällen der Aufwand
    außer Verhältnis zur Höhe steht (lit c). Die Gründe stehen nebeneinander.
    @key 10003940/p206/abs1/satz1, 10003940/p206/abs1/lita, 10003940/p206/abs1/litb, 10003940/p206/abs1/litc -/
def abstandnahme (hoehereGewalt nichtDurchsetzbar aufwandUnverhaeltnismaessig : Wertung) : Ausgang :=
  ausWertung (Wertung.oder hoehereGewalt (Wertung.oder nichtDurchsetzbar aufwandUnverhaeltnismaessig))

/-- Was die Abstandnahme bewirkt. -/
structure Wirkung where
  anspruchErlischt : Bool
  haftungMoeglich : Bool
  deriving DecidableEq, Repr

/-- § 206 Abs 2: Der Abgabenanspruch erlischt nicht, Haftungen können weiter geltend gemacht werden.
    @key 10003940/p206/abs2/satz1, 10003940/p206/abs2/satz2 -/
def wirkungAbstandnahme : Wirkung := ⟨false, true⟩

/-- Die Abstandnahme lässt Anspruch und Haftung bestehen. -/
theorem bao_abstandnahme_laesst_anspruch_und_haftung :
    wirkungAbstandnahme.anspruchErlischt = false ∧ wirkungAbstandnahme.haftungMoeglich = true := by
  decide

/-! ## Anfechtungsschutz (§ 211a) -/

/-- Der angefochtene Gegenstand. -/
inductive Gegenstand where
  /-- Entrichtete Umsatzsteuer (Z 1). -/
  | umsatzsteuer
  /-- Abzugssteuer des Schuldners der Leistung, die der zum Abzug Verpflichtete entrichtet (Z 2). -/
  | abzugssteuerSchuldnerDerLeistung
  /-- Pfandrechte und Sicherheiten für Abgaben der Z 1 und 2 (Z 3). -/
  | sicherheitFuerZ1Z2
  | sonstiges
  deriving DecidableEq, Repr

/-- Was angefochten werden kann. -/
inductive Anfechtbar where
  /-- Bis zu diesem Betrag (in Cent) anfechtbar, darüber ausgeschlossen. -/
  | bisCent (cent : Nat)
  /-- § 211a schließt nichts aus. -/
  | unberuehrt
  /-- Stichtag vor dem 1. Jänner 2026: § 211a gab es noch nicht. -/
  | vorInkrafttreten
  deriving DecidableEq, Repr

/-- § 211a Abs 1 und 2: Die genannten Abgaben und Sicherheiten können nach der IO nicht angefochten werden, wenn das Vermögen die
    Anlaufkosten deckt (§ 71 Abs 2 IO); sonst nur, soweit sie 4 000 Euro nicht übersteigen. In Kraft seit 1. Jänner 2026 (§ 323 Abs 90).
    @key 10003940/p211a/abs1/satz1, 10003940/p211a/abs1/z1, 10003940/p211a/abs1/z2, 10003940/p211a/abs1/z3,
      @key 10003940/p211a/abs2/satz1, 10003940/p211a/abs2/satz2 -/
def anfechtbar (stichtag : Datum) (g : Gegenstand) (vermoegenDecktAnlaufkosten : Bool) (betragCent : Nat) : Anfechtbar :=
  if stichtag.lt ⟨2026, 1, 1⟩ then .vorInkrafttreten
  else match g with
    | .sonstiges => .unberuehrt
    | _ => if vermoegenDecktAnlaufkosten then .bisCent 0 else .bisCent (min betragCent 400000)

/-- Ohne deckendes Vermögen sind höchstens 4 000 Euro anfechtbar, mit deckendem Vermögen nichts. -/
theorem bao_anfechtung_nur_ueber_4000_euro (s : Datum) (g : Gegenstand) (v : Bool) (b c : Nat)
    (h : anfechtbar s g v b = .bisCent c) : c ≤ 400000 ∧ (v = true → c = 0) := by
  unfold anfechtbar at h
  split at h
  · cases h
  · split at h
    · cases h
    · cases v
      · simp at h; subst h; exact ⟨Nat.min_le_right _ _, fun h => by cases h⟩
      · simp at h; subst h; exact ⟨by omega, fun _ => rfl⟩

/-! ## Löschung (§ 235) -/

/-- § 235 Abs 1: Von Amts wegen kann eine fällige Abgabenschuldigkeit gelöscht werden, wenn alle Einbringungsmöglichkeiten erfolglos
    versucht wurden oder Maßnahmen offenkundig aussichtslos sind und kein späterer Erfolg zu erwarten ist.
    @key 10003940/p235/abs1 -/
def loeschung (faellig : Bool) (alleErfolglosVersucht offenkundigAussichtslos keinSpaetererErfolg : Wertung) : Ausgang :=
  if !faellig then .ausgeschlossen
  else ausWertung (Wertung.und (Wertung.oder alleErfolglosVersucht offenkundigAussichtslos) keinSpaetererErfolg)

/-- Vor der Fälligkeit wird nie gelöscht. -/
theorem bao_loeschung_nie_vor_faelligkeit (a b c : Wertung) : loeschung false a b c = .ausgeschlossen := rfl

/-- Die Lage einer Abschreibung. -/
inductive Anspruchslage where
  /-- Der Abgabenanspruch ist erloschen (Abs 2). -/
  | erloschen
  /-- Nach Widerruf lebt er auf; die Zahlungsfrist beträgt einen Monat (Abs 3). -/
  | aufgelebt (zahlungsfristEnde : Nat)
  deriving DecidableEq, Repr

/-- § 235 Abs 2 und 3, § 236 Abs 3: Die Abschreibung (Löschung oder Nachsicht) bringt den Anspruch zum Erlöschen; der Widerruf nach § 294
    lässt ihn aufleben, und für die Zahlung ist eine Frist von einem Monat zu setzen (§ 108 BAO ab Bekanntgabe).
    @key 10003940/p235/abs2, 10003940/p235/abs3/satz1, 10003940/p235/abs3/satz2, 10003940/p236/abs3 -/
def nachAbschreibung (k : Kalender) (widerruf : Option Datum) : Anspruchslage :=
  match widerruf with
  | none => .erloschen
  | some w => .aufgelebt (BAO.Fristen.fristEnde k (.monate 1) w)

/-! ## Unbilligkeit und Nachsicht (§ 236, Verordnung BGBl. II Nr. 435/2005) -/

/-- § 2 der Verordnung: Beispiele persönlicher Unbilligkeit. Trifft keines zu, bleibt der Fall offen (‚insbesondere‘).
    @key 10003940/p236/abs1 -/
def unbilligPersoenlich (existenzGefaehrdet ausserordentlicheAuswirkungen : Wertung) : Wertung :=
  match Wertung.oder existenzGefaehrdet ausserordentlicheAuswirkungen with
  | .ja => .ja
  | _ => .offen

/-- § 3 der Verordnung: sachliche Unbilligkeit bei Abweichen von Rechtsprechung oder von nicht offensichtlich unrichtigen Auslegungen,
    wenn im Vertrauen darauf Maßnahmen gesetzt wurden. Sonst offen (‚insbesondere‘). -/
def unbilligSachlich (abweichungVonAuslegung vertrauensmassnahmen : Wertung) : Wertung :=
  match Wertung.und abweichungVonAuslegung vertrauensmassnahmen with
  | .ja => .ja
  | _ => .offen

/-- Die Unbilligkeit kann persönlich oder sachlich sein (§ 1 der Verordnung). -/
def unbilligAusBeispielen (existenz auswirkungen abweichung vertrauen : Wertung) : Wertung :=
  Wertung.oder (unbilligPersoenlich existenz auswirkungen) (unbilligSachlich abweichung vertrauen)

/-- Aus den Beispielen der Verordnung folgt nie, dass keine Unbilligkeit vorliegt. -/
theorem bao_unbilligkeit_nie_nein (a b c d : Wertung) : unbilligAusBeispielen a b c d ≠ .nein := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- § 236 Abs 1 und 2: Nachsicht setzt einen Antrag und eine fällige (oder bereits entrichtete) Abgabenschuldigkeit voraus; ob die
    Einhebung unbillig wäre, ist die Wertung.
    @key 10003940/p236/abs1, 10003940/p236/abs2 -/
def nachsicht (antrag faellig entrichtet : Bool) (unbillig : Wertung) : Ausgang :=
  if !antrag || !(faellig || entrichtet) then .ausgeschlossen else ausWertung unbillig

/-! ## Entlassung aus der Gesamtschuld (§ 237) -/

/-- § 237 Abs 1 Satz 1: Auf Antrag eines Gesamtschuldners kann er entlassen werden, wenn die Einhebung bei ihm unbillig wäre.
    @key 10003940/p237/abs1/satz1 -/
def entlassung (gesamtschuld antrag : Bool) (unbilligBeiDerPerson : Wertung) : Ausgang :=
  if !gesamtschuld || !antrag then .ausgeschlossen else ausWertung unbilligBeiDerPerson

/-- Die Entlassung hängt bei bestehender Gesamtschuld und Antrag allein an der Unbilligkeit bei der Person. -/
theorem bao_entlassung_wie_nachsicht_nur_person (u : Wertung) :
    entlassung true true u = nachsicht true true false u := by
  cases u <;> rfl

/-- Was die Entlassung und ihr Widerruf bewirken. -/
structure Gesamtschuldlage where
  anspruchGegenUebrige : Bool
  anspruchGegenEntlassenen : Bool
  zahlungsfristEnde : Option Nat
  deriving DecidableEq, Repr

/-- § 237 Abs 1 Satz 2 und Abs 2: Die Entlassung berührt die übrigen Gesamtschuldner nicht; nach Widerruf lebt der Anspruch auch gegen
    den Entlassenen auf, mit einer Zahlungsfrist von einem Monat.
    @key 10003940/p237/abs1/satz2, 10003940/p237/abs2/satz1, 10003940/p237/abs2/satz2 -/
def nachEntlassung (k : Kalender) (widerruf : Option Datum) : Gesamtschuldlage :=
  match widerruf with
  | none => ⟨true, false, none⟩
  | some w => ⟨true, true, some (BAO.Fristen.fristEnde k (.monate 1) w)⟩

/-! ## Beispiele -/

/-- Abstandnahme: jeder Grund für sich; ohne Beurteilung offen, mit dreimal `nein` ausgeschlossen. -/
example : abstandnahme .ja .nein .nein = .ermessen ∧ abstandnahme .nein .ja .nein = .ermessen ∧
    abstandnahme .nein .nein .ja = .ermessen ∧ abstandnahme .nein .nein .nein = .ausgeschlossen ∧
    abstandnahme .offen .nein .nein = .offen := by
  decide

/-- Anfechtung: vor 2026, sonstige Abgabe, deckendes Vermögen, ohne Vermögen 3 999,99 und 4 000,01 Euro. -/
example : anfechtbar ⟨2025, 12, 31⟩ .umsatzsteuer false 500000 = .vorInkrafttreten ∧
    anfechtbar ⟨2026, 1, 1⟩ .sonstiges false 500000 = .unberuehrt ∧
    anfechtbar ⟨2026, 1, 1⟩ .umsatzsteuer true 500000 = .bisCent 0 ∧
    anfechtbar ⟨2026, 1, 1⟩ .abzugssteuerSchuldnerDerLeistung false 399999 = .bisCent 399999 ∧
    anfechtbar ⟨2026, 1, 1⟩ .sicherheitFuerZ1Z2 false 400001 = .bisCent 400000 := by
  decide +kernel

/-- Löschung: erfolglos versucht oder aussichtslos, und kein späterer Erfolg; ohne Fälligkeit nie. -/
example : loeschung true .ja .nein .ja = .ermessen ∧ loeschung true .nein .ja .ja = .ermessen ∧
    loeschung true .nein .nein .ja = .ausgeschlossen ∧ loeschung true .ja .ja .nein = .ausgeschlossen ∧
    loeschung true .ja .ja .offen = .offen ∧ loeschung false .ja .ja .ja = .ausgeschlossen := by
  decide

/-- Nachsicht: ohne Antrag oder ohne Fälligkeit und Entrichtung nie; sonst nach der Unbilligkeit. -/
example : nachsicht false true true .ja = .ausgeschlossen ∧ nachsicht true false false .ja = .ausgeschlossen ∧
    nachsicht true false true .ja = .ermessen ∧ nachsicht true true false .nein = .ausgeschlossen ∧
    nachsicht true true false .offen = .offen ∧ entlassung false true .ja = .ausgeschlossen ∧
    entlassung true false .ja = .ausgeschlossen ∧ entlassung true true .ja = .ermessen := by
  decide

/-- Unbilligkeit aus den Beispielen: Existenzgefährdung genügt; Abweichen ohne Vertrauensmaßnahmen lässt offen. -/
example : unbilligAusBeispielen .ja .nein .nein .nein = .ja ∧ unbilligAusBeispielen .nein .ja .nein .nein = .ja ∧
    unbilligAusBeispielen .nein .nein .ja .ja = .ja ∧ unbilligAusBeispielen .nein .nein .ja .nein = .offen ∧
    unbilligAusBeispielen .nein .nein .nein .ja = .offen := by
  decide

/-- Widerruf am 4. Dezember 2026 (bekannt gegeben): Zahlungsfrist bis 4. Jänner 2027. -/
example : nachAbschreibung kalender2026 (some ⟨2026, 12, 4⟩) = .aufgelebt (AVG.Fristen.tagNr 2027 1 4) ∧
    nachAbschreibung kalender2026 none = .erloschen ∧
    (nachEntlassung kalender2026 none).anspruchGegenEntlassenen = false ∧
    (nachEntlassung kalender2026 (some ⟨2026, 12, 4⟩)).zahlungsfristEnde = some (AVG.Fristen.tagNr 2027 1 4) := by
  decide +kernel

/-- Die Entlassung lässt den Anspruch gegen die übrigen Gesamtschuldner immer bestehen. -/
example : (nachEntlassung kalender2026 none).anspruchGegenUebrige = true ∧
    nachEntlassung kalender2026 (some ⟨2026, 12, 4⟩) = ⟨true, true, some (AVG.Fristen.tagNr 2027 1 4)⟩ := by
  decide +kernel

end AustrianLawLean.BAO.Nachsicht235
