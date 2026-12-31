import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# ASVG: Eintreibung, Insolvenz und Zwangsverwaltung, Sicherung der Beiträge (§§ 64 bis 66 ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 64 (`NOR40121000`), § 65
(`NOR40275035`), § 66 (`NOR40154288`).

Zitate:
* **§ 64 Abs 3 Satz 1 ASVG:** „Vor Ausstellung eines Rückstandsausweises ist der rückständige Betrag einzumahnen.“
* **§ 64 Abs 3 Satz 3:** „bei Postversand wird die Zustellung des Mahnschreibens am dritten Tag nach der Aufgabe zur Post vermutet.“
* **§ 64 Abs 4 Satz 2:** „Der pauschalierte Kostenersatz beträgt ein Halbes vom Hundert des einzutreibenden Betrages, mindestens
  jedoch 1,45 €.“
* **§ 65 Abs 3 Satz 2:** „ist die Anfechtung ausgeschlossen, soweit die entrichteten Beiträge sowie die dafür bestellten oder
  erworbenen Sicherheiten und Pfandrechte den Betrag von 4 000 Euro übersteigen.“

**Geltung:** § 65 Abs 3 ist seit 1. Jänner 2026 in Kraft (§ 821 ASVG, BGBl. I Nr. 107/2025); § 65 in der Fassung davor hat
keinen Abs 3. Für frühere Tage antwortet das Modell nicht.

## Rechtsprechung

Zu §§ 64 bis 66 nicht abgefragt.

## Spannungen

**Wortlaut:**
* Die Mahnfrist läuft ‚von der Zustellung an gerechnet‘; ob ein Ende an einem freien Tag rückt, sagt der Text nicht. Das Modell
  antwortet dann ‚offen‘.
* Ein halbes Hundertstel kann auf Bruchteile eines Cents führen; die Rundung ist nicht geregelt.
* § 65 Abs 2 Satz 1 spricht von Beiträgen ‚aus dem letzten Jahre‘ ohne zu sagen, ob nach Fälligkeit oder Beitragszeitraum; das
  Modell nimmt das als Wertung.

## Befunde

* **Keine Anfechtung bei ausreichendem Vermögen:** Reicht das Vermögen für die Anlaufkosten, ist nichts anfechtbar; sonst
  höchstens 4 000 Euro (`asvg_anfechtung65`).

## Annahmen

Der Tag, nach dem sich die Geltung von § 65 Abs 3 richtet, ist Eingabe; welcher Tag das im Einzelfall ist, sagt § 821 nicht.

## Nicht modelliert

Die befristete Sperre der Eintreibung und der Insolvenzanträge für März bis Mai 2020 (§ 733 Abs 3 ASVG).
Die Anfechtung selbst nach der Insolvenzordnung, die Sicherung nach §§ 232 und 233 BAO, das Zusammenfassen der Beiträge im
Ausweis und die Verteilung der eingehobenen Kostenersätze.

## Stellen

@nicht-modelliert p64/abs1: Gewährung der Eintreibung im Verwaltungsweg, Verweis auf § 3 Abs 3 VVG
@nicht-modelliert p64/abs2/satz4: Vereinfachung der Darstellung im Ausweis ohne Rechtsfolge
@nicht-modelliert p64/abs4/satz5: Verbleib der Kostenersätze beim Träger, Verrechnung (Katalog-Regel)
@nicht-modelliert p65/abs1: Verweis auf die Insolvenzordnung
@nicht-modelliert p66/t1: Verweis auf die §§ 232 und 233 BAO, deren Voraussetzungen nicht geladen sind

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64 bis 66 ASVG (Rückstandsausweis, Mahnung, Kostenersatz, Insolvenz) | `asvg_kostenersatz64`, `asvg_anfechtung65`

namespace AustrianLawLean.ASVG.Eintreibung64

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)

/-- Inhalt eines Rückstandsausweises (§ 64 Abs 2 Satz 2). -/
structure Ausweis where
  nameUndAnschrift : Bool
  rueckstaendigerBetrag : Bool
  artSamtNebengebuehren : Bool
  beitragszeitraum : Bool
  /-- Zinsen, Zuschläge oder sonstige Nebengebühren wurden vorgeschrieben -/
  zuschlaegeVorgeschrieben : Bool
  zuschlaegeAngefuehrt : Bool
  /-- Vermerk, dass kein die Vollstreckbarkeit hemmender Rechtszug offensteht -/
  vermerkKeinRechtszug : Bool

/-- § 64 Abs 2 Satz 2: Enthält der Ausweis alle Angaben? Die Zuschläge müssen nur angeführt sein, wenn sie vorgeschrieben sind.

    @key p64/abs2/satz2 -/
def ausweisVollstaendig (a : Ausweis) : Bool :=
  a.nameUndAnschrift && a.rueckstaendigerBetrag && a.artSamtNebengebuehren && a.beitragszeitraum &&
  (!a.zuschlaegeVorgeschrieben || a.zuschlaegeAngefuehrt) && a.vermerkKeinRechtszug

/-- § 64 Abs 2 Satz 1 und 3, Abs 3 Satz 1: Der vollständige Ausweis nach vorheriger Mahnung ist Exekutionstitel. Fehlt eine Angabe
    oder die Mahnung, sagt der Text die Rechtsfolge nicht (`offen`).

    @key p64/abs2/satz1
    @key p64/abs2/satz3
    @key p64/abs3/satz1 -/
def exekutionstitel (a : Ausweis) (vorherGemahnt : Bool) : Wertung :=
  if ausweisVollstaendig a && vorherGemahnt then .ja else .offen

/-- § 64 Abs 3 Satz 3: Zustelltag des Mahnschreibens bei Postversand: der nachgewiesene Tag, sonst vermutet der dritte Tag nach
    der Aufgabe.

    @key p64/abs3/satz3 -/
def zustelltag (aufgabe : Datum) (nachgewiesen : Option Datum) : Datum := nachgewiesen.getD (aufgabe.plusTage 3)

/-- § 64 Abs 3 Satz 2: Rechnerisches Ende der Mahnfrist, zwei Wochen ab Zustellung. -/
def mahnfristEnde (zustellung : Datum) : Datum := zustellung.plusTage 14

/-- § 64 Abs 3 Satz 2: Ist die Zahlung am Tag tag in der Mahnfrist? Fällt das Ende auf einen freien Tag, ist der Folgetag
    `offen`.

    @key p64/abs3/satz2 -/
def zahlungInMahnfrist (k : Fristkalender) (zustellung tag : Datum) : Wertung :=
  AustrianLawLean.Grundlagen.MaterielleFrist.inFristVerschiebungOffen k (mahnfristEnde zustellung) tag

/-- § 64 Abs 4 Satz 2: Pauschalierter Kostenersatz in Cent, ein halbes Prozent, mindestens 145 Cent. `none`, wenn Auf- und
    Abrunden auseinanderfallen.

    @key p64/abs4/satz1
    @key p64/abs4/satz2 -/
def kostenersatz (betragCent : Nat) : Option Nat :=
  let ab := max 145 (betragCent / 200)
  let auf := max 145 ((betragCent + 199) / 200)
  if ab = auf then some ab else none

/-- § 64 Abs 4 Satz 3: Für dieselbe Schuldigkeit nur einmal.

    @key p64/abs4/satz3 -/
def kostenersatzVorschreibbar (bereitsVorgeschrieben : Bool) (betragCent : Nat) : Option Nat :=
  if bereitsVorgeschrieben then some 0 else kostenersatz betragCent

/-- § 64 Abs 4 Satz 4: Anwaltskosten der Eintreibung nur, soweit sie im Rechtsmittelverfahren anfallen.

    @key p64/abs4/satz4 -/
def anwaltskostenHoechstens (gesamt imRechtsmittelverfahren : Nat) : Nat := min gesamt imRechtsmittelverfahren

/-- Gegenstand der Zwangsverwaltung oder Zwangsverpachtung (§ 65 Abs 2). -/
inductive Gegenstand where
  | betriebsliegenschaft
  | unternehmen
  deriving DecidableEq, Repr

/-- Rang rückständiger Beiträge bei Zwangsverwaltung. -/
inductive Rang where
  | vorSteuern
  | wieOeffentlicheAbgaben
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 65 Abs 2: Rang der Beiträge aus dem betroffenen Betrieb. Aus dem letzten Jahr vor Bewilligung gehen sie den Steuern vor;
    ältere werden bei der Liegenschaft wie deren öffentliche Abgaben berichtigt. Beiträge ohne Bezug zum Betrieb regelt Abs 2 nicht.

    @key p65/abs2/satz1
    @key p65/abs2/satz2 -/
def rangZwangsverwaltung (g : Gegenstand) (betriebsbezogen : Bool) (ausLetztemJahr : Wertung) : Rang :=
  if !betriebsbezogen then .nichtGeregelt
  else match ausLetztemJahr with
    | .ja => .vorSteuern
    | .nein => (match g with | .betriebsliegenschaft => .wieOeffentlicheAbgaben | .unternehmen => .nichtGeregelt)
    | .offen => .offen

/-- § 65 Abs 3 ist seit diesem Tag in Kraft. -/
def abs3Stichtag : Datum := ⟨2026, 1, 1⟩

/-- § 65 Abs 3: Höchstens so viele Cent sind nach der Insolvenzordnung anfechtbar (von betragCent an entrichteten Beiträgen und
    Sicherheiten): nichts, wenn das Vermögen die Anlaufkosten deckt, sonst höchstens 4 000 Euro. `none` vor 2026 oder wenn die
    Deckung offen ist und das Ergebnis von ihr abhängt. Ob die übrigen Anfechtungsvoraussetzungen vorliegen, ist nicht geprüft.

    @key p65/abs3/satz1
    @key p65/abs3/satz2 -/
def anfechtbarHoechstens (tag : Datum) (vermoegenDeckt : Wertung) (betragCent : Nat) : Option Nat :=
  if tag.lt abs3Stichtag then none
  else match vermoegenDeckt with
    | .ja => some 0
    | .nein => some (min betragCent 400000)
    | .offen => if betragCent = 0 then some 0 else none

/-- Ein vollständiger Musterausweis. -/
def musterAusweis : Ausweis :=
  { nameUndAnschrift := true, rueckstaendigerBetrag := true, artSamtNebengebuehren := true, beitragszeitraum := true,
    zuschlaegeVorgeschrieben := false, zuschlaegeAngefuehrt := false, vermerkKeinRechtszug := true }

/-- Jede fehlende Angabe macht den Ausweis unvollständig; Zuschläge zählen nur, wenn vorgeschrieben. -/
theorem asvg_ausweis64 :
    ausweisVollstaendig musterAusweis = true ∧
    ausweisVollstaendig { musterAusweis with nameUndAnschrift := false } = false ∧
    ausweisVollstaendig { musterAusweis with rueckstaendigerBetrag := false } = false ∧
    ausweisVollstaendig { musterAusweis with artSamtNebengebuehren := false } = false ∧
    ausweisVollstaendig { musterAusweis with beitragszeitraum := false } = false ∧
    ausweisVollstaendig { musterAusweis with vermerkKeinRechtszug := false } = false ∧
    ausweisVollstaendig { musterAusweis with zuschlaegeVorgeschrieben := true } = false ∧
    ausweisVollstaendig { musterAusweis with zuschlaegeVorgeschrieben := true, zuschlaegeAngefuehrt := true } = true := by
  decide

/-- Titel nur mit Vollständigkeit und Mahnung. -/
theorem asvg_exekutionstitel64 :
    exekutionstitel musterAusweis true = .ja ∧ exekutionstitel musterAusweis false = .offen ∧
    exekutionstitel { musterAusweis with beitragszeitraum := false } true = .offen := by decide

/-- Aufgabe am 2. März 2026, Zustellung vermutet am 5. März, Fristende 19. März (Donnerstag). -/
theorem asvg_mahnfrist64 :
    zustelltag ⟨2026, 3, 2⟩ none = ⟨2026, 3, 5⟩ ∧ zustelltag ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩) = ⟨2026, 3, 9⟩ ∧
    zahlungInMahnfrist (argKalender .offen) ⟨2026, 3, 5⟩ ⟨2026, 3, 19⟩ = .ja ∧
    zahlungInMahnfrist (argKalender .offen) ⟨2026, 3, 5⟩ ⟨2026, 3, 20⟩ = .nein ∧
    zahlungInMahnfrist (argKalender .offen) ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ = .offen := by decide +kernel

/-- Kostenersatz: bis 290 Euro der Mindestbetrag, darüber ein halbes Prozent, bei Bruchteilen keine Zahl. -/
theorem asvg_kostenersatz64 :
    kostenersatz 0 = some 145 ∧ kostenersatz 29000 = some 145 ∧ kostenersatz 29400 = some 147 ∧
    kostenersatz 29100 = none ∧ kostenersatz 100000 = some 500 ∧
    kostenersatzVorschreibbar true 100000 = some 0 ∧ kostenersatzVorschreibbar false 100000 = some 500 := by decide

/-- Anwaltskosten nie mehr als die im Rechtsmittelverfahren. -/
theorem asvg_anwaltskosten64 :
    anwaltskostenHoechstens 1000 300 = 300 ∧ anwaltskostenHoechstens 200 300 = 200 := by decide

/-- Vorrang aus dem letzten Jahr, bei der Liegenschaft auch ältere Beiträge mit Abgabenrang. -/
theorem asvg_rang65 :
    rangZwangsverwaltung .unternehmen true .ja = .vorSteuern ∧
    rangZwangsverwaltung .unternehmen true .nein = .nichtGeregelt ∧
    rangZwangsverwaltung .betriebsliegenschaft true .nein = .wieOeffentlicheAbgaben ∧
    rangZwangsverwaltung .betriebsliegenschaft false .ja = .nichtGeregelt ∧
    rangZwangsverwaltung .unternehmen true .offen = .offen := by decide

/-- Anfechtung: nichts bei Deckung, sonst bis 4 000 Euro; vor 2026 keine Antwort. -/
theorem asvg_anfechtung65 :
    anfechtbarHoechstens ⟨2026, 1, 1⟩ .ja 1000000 = some 0 ∧
    anfechtbarHoechstens ⟨2026, 1, 1⟩ .nein 1000000 = some 400000 ∧
    anfechtbarHoechstens ⟨2026, 1, 1⟩ .nein 400001 = some 400000 ∧
    anfechtbarHoechstens ⟨2026, 1, 1⟩ .nein 399999 = some 399999 ∧
    anfechtbarHoechstens ⟨2025, 12, 31⟩ .nein 1000000 = none ∧
    anfechtbarHoechstens ⟨2026, 1, 1⟩ .offen 100 = none ∧ anfechtbarHoechstens ⟨2026, 1, 1⟩ .offen 0 = some 0 := by decide

/-- Ein Cent über 1000 €: der halbe Hundertsatz ist kein voller Cent. -/
theorem asvg_kostenersatzRundung64 : kostenersatz 100001 = none := by decide +kernel

end AustrianLawLean.ASVG.Eintreibung64
