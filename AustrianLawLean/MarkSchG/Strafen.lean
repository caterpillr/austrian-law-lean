import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Marke: strafbare Kennzeichenverletzungen (§§ 60 bis 60c MSchG 1970)

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 60 (`NOR40071370`), § 60a (`NOR40152732`), § 60b (`NOR12041101`), § 60c (`NOR40024991`).

Ergänzend gelesen (RIS, geltende Fassung vom 31. Dezember 2026): StGB (Gesetzesnummer `10002296`): § 5 (`NOR12029546`), § 7 (`NOR12029548`), § 57 (`NOR40166555`), § 58 (`NOR40234378`), § 70 (`NOR40173609`). StPO (Gesetzesnummer `10002326`): § 71 (`NOR40267165`).

Zitate:
* **§ 60 Abs 1 MSchG:** „Wer im geschäftlichen Verkehr eine Marke verletzt, ist vom Gericht mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“ „Wer die Tat gewerbsmäßig begeht, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 60 Abs 3 MSchG:** „Der Inhaber oder Leiter eines Unternehmens ist zu bestrafen, wenn er eine im Betrieb des Unternehmens von einem Bediensteten oder Beauftragten begangene Verletzung nach Abs. 1 oder 2 nicht verhindert.“
* **§ 60 Abs 5 MSchG:** „Die in den Abs. 1 und 2 bezeichneten Strafbestimmungen sind auf Bedienstete oder Beauftragte nicht anzuwenden, die die Handlung im Auftrag ihres Dienstgebers oder Auftraggebers vorgenommen haben, sofern ihnen wegen ihrer wirtschaftlichen Abhängigkeit nicht zugemutet werden konnte, die Vornahme dieser Handlung abzulehnen.“
* **§ 60a MSchG:** „Die im § 60 bezeichneten Vergehen werden nur auf Verlangen des Verletzten verfolgt.“ „Die Gerichtsbarkeit in Strafsachen nach diesem Abschnitt steht dem Landesgericht für Strafsachen Wien zu.“
* **§ 71 Abs 4 Satz 2 StPO:** „Zur Anklage nicht berechtigt ist, wer ausdrücklich darauf verzichtet oder die Begehung der strafbaren Handlung verziehen hat.“
* **§ 5 Abs 1 StGB:** „dazu genügt es, daß der Täter diese Verwirklichung ernstlich für möglich hält und sich mit ihr abfindet“.
* **§ 60c MSchG:** „Wer den Vorschriften einer auf Grund des § 9 erlassenen Verordnung zuwiderhandelt, wird von der Bezirksverwaltungsbehörde mit Geld bis zu 72 € oder mit Arrest bis zu einem Monat bestraft.“

Quelle aller Zitate: RIS, CC BY 4.0.

## Geltung

§ 60a Abs 2 gilt für Privatanklagen ab 1. Jänner 2014 (§ 77c Abs 3); früher offen. § 60 Abs 4 gilt seit 1. Jänner 2006 (§ 81 Abs 8). Der Tatzeitpunkt ist keine Eingabe: Die Funktionen rechnen die heutige Fassung, für frühere Taten ist der Günstigkeitsvergleich (§ 61 StGB) nicht gerechnet.

## Rechtsprechung

Abfrage `ris.py judikatur "MSchG §60" --gericht Justiz` (ein Rechtssatz, RS0120884, zur Einfuhr im Zollverfahren); 13Os39/06v im Volltext gelesen: Freispruch, weil Waren im externen Versand- oder Zolllagerverfahren nicht „eingeführt“ sind. §§ 60a bis 60c: je 0 Treffer unter der Norm.

**Annahmen:** (1) Strafbar ist nur Vorsatz (§ 7 Abs 1 StGB; § 60 sagt nichts anderes); Vorsatz liegt schon vor, wenn man die Verletzung ernstlich für möglich hält und sich damit abfindet (§ 5 Abs 1 StGB). (2) Gewerbsmäßigkeit (§ 70 StGB: Absicht fortlaufenden Einkommens von monatlich mehr als 400 Euro und ein Merkmal der Ziffern) ist eine Wertung. (3) Die Verjährungsfrist folgt aus § 57 Abs 3 StGB nach der Strafdrohung; § 58 Abs 4 StGB: das Fehlen des Verlangens hemmt nicht.

## Nicht modelliert

* Verbandsverantwortlichkeit (VbVG), Zusammenspiel mit § 60 Abs 4, Beteiligung und Versuch.
* Die Verlängerungen der Verjährung nach § 58 StGB (etwa während eines Verfahrens oder bei einer neuen Tat); `Tat.verjaehrung` gibt nur die Frist nach § 57 Abs 3.
* Verordnungen nach § 9: Eine Suche im RIS (Bundesrecht, Fassung 31. Dezember 2026) fand keine; die Strafe nach § 60c ist ohne ihren Inhalt gerechnet.
* Frist der Privatanklage: § 71 Abs 3 StPO kennt für Markenverletzungen keine eigene (die Sechs-Wochen-Frist betrifft Ausforschungen nach §§ 111, 113, 115 StGB).
* @nicht-modelliert 10002180/p60a/abs3/satz1: Verweisung auf das 17. Hauptstück der StPO für Ansprüche nach § 53 im Strafverfahren, Verfahrensrecht
* @nicht-modelliert 10002180/p60a/abs3/satz2: Berufung beider Teile gegen den Zuspruch, für jede Partei gleich
* @nicht-modelliert 10002180/p60b/t1/satz1: sinngemäße Anwendung von § 52, § 119 Abs 2 und § 149 PatG; die Funktionen stehen in `MarkSchG.Ansprueche`, die Voraussetzungen im Strafverfahren sind nicht gerechnet
* @nicht-modelliert 10002180/p60b/t1/satz2: sinngemäße Anwendung von § 57 (Vorfragen), siehe `MarkSchG.Durchsetzung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60, 60a, 60c MSchG 1970, §§ 7, 57 StGB | `marke_strafbarkeit_beispiele`, `marke_strafrahmen_beispiele`, `marke_strafverjaehrung`, `marke_privatanklage_beispiele`

namespace AustrianLawLean.MarkSchG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn)

/-- Was verletzt wird (§ 60 Abs 1 und 2). -/
inductive Angriff where
  /-- Eine Marke (Abs 1). -/
  | marke (verletzt : Wertung)
  /-- Name, Firma, besondere Unternehmensbezeichnung oder ähnliches Zeichen zur Kennzeichnung von Waren oder Dienstleistungen
      gemäß § 10a (Abs 2). -/
  | kennzeichen (unbefugtBenutzt verwechslungsgeeignet : Wertung)
  deriving DecidableEq, Repr

/-- § 60 Abs 1 und 2: Liegt der äußere Tatbestand im geschäftlichen Verkehr vor? -/
def Angriff.tatbestand : Angriff → Wertung
  | .marke v => v
  | .kennzeichen u v => und u v

/-- Die Tat eines Einzelnen. -/
structure Tat where
  angriff : Angriff
  imGeschaeftlichenVerkehr : Wertung
  vorsaetzlich : Wertung
  /-- § 70 StGB. -/
  gewerbsmaessig : Wertung
  /-- § 60 Abs 5: als Bediensteter oder Beauftragter im Auftrag gehandelt. -/
  imAuftrag : Wertung
  /-- § 60 Abs 5: wegen wirtschaftlicher Abhängigkeit war das Ablehnen nicht zumutbar. -/
  ablehnungUnzumutbar : Wertung
  deriving DecidableEq, Repr

/-- § 60 Abs 5: abhängig Handelnde, für die die Strafbestimmungen nicht gelten. -/
def Tat.ausgenommen (t : Tat) : Wertung := und t.imAuftrag t.ablehnungUnzumutbar

/-- § 60 Abs 1, 2 und 5: Ist die Tat strafbar?
    @key 10002180/p60/abs1/satz1
    @key 10002180/p60/abs2
    @key 10002180/p60/abs5 -/
def Tat.strafbar (t : Tat) : Wertung :=
  und t.angriff.tatbestand (und t.imGeschaeftlichenVerkehr (und t.vorsaetzlich (nicht t.ausgenommen)))

/-- Höchststrafe. -/
inductive Hoechststrafe where
  | keine
  /-- Geldstrafe bis zu so vielen Tagessätzen (mindestens zwei, § 19 Abs 1 StGB). -/
  | geldstrafe (tagessaetze : Nat)
  /-- Freiheitsstrafe bis zu so vielen Monaten. -/
  | freiheitsstrafe (monate : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 60 Abs 1: Geldstrafe bis 360 Tagessätze, bei Gewerbsmäßigkeit Freiheitsstrafe bis zwei Jahre.
    @key 10002180/p60/abs1/satz2 -/
def Tat.hoechststrafe (t : Tat) : Hoechststrafe :=
  match t.strafbar, t.gewerbsmaessig with
  | .nein, _ => .keine
  | .ja, .nein => .geldstrafe 360
  | .ja, .ja => .freiheitsstrafe 24
  | _, _ => .offen

/-- § 57 StGB nach der Strafdrohung des § 60: Verjährungsfrist der Strafbarkeit. -/
def Tat.verjaehrung (t : Tat) : Option StGB.AllgemeinerTeil.Verjaehrung :=
  match t.hoechststrafe with
  | .geldstrafe _ => StGB.AllgemeinerTeil.verjaehrungsfrist false .nurGeldstrafe
  | .freiheitsstrafe m => StGB.AllgemeinerTeil.verjaehrungsfrist false (.freiheitsstrafeMonate 0 m)
  | _ => none

/-- § 60 Abs 3: Wird der Inhaber oder Leiter bestraft? Verletzung nach Abs 1 oder 2 durch Bedienstete oder Beauftragte im Betrieb, die er
    vorsätzlich nicht verhindert.
    @key 10002180/p60/abs3 -/
def leiterStrafbar (verletzungImBetriebDurchHilfsperson nichtVerhindert vorsaetzlich : Wertung) : Wertung :=
  und verletzungImBetriebDurchHilfsperson (und nichtVerhindert vorsaetzlich)

/-- § 60 Abs 4: Ist der Inhaber eine juristische Person (oder ein anderes Rechtssubjekt, das keine natürliche Person ist), ist Abs 3 auf die
    Organe anzuwenden, „wenn sie sich einer solchen Unterlassung schuldig gemacht haben“: Die Verletzung im Betrieb, das Nichtverhindern und
    der Vorsatz sind dieselben wie bei `leiterStrafbar`. `nichtAusDieser`: Abs 4 trifft die Person nicht; als Leiter nach Abs 3 kann sie
    trotzdem strafbar sein.
    @key 10002180/p60/abs4 -/
def organStrafbar (inhaberNichtNatuerlich istOrgan : Bool) (verletzungImBetriebDurchHilfsperson nichtVerhindert vorsaetzlich : Wertung) :
    Anspruchsfolge :=
  if !(inhaberNichtNatuerlich && istOrgan) then .nichtAusDieser
  else folgtWenn (leiterStrafbar verletzungImBetriebDurchHilfsperson nichtVerhindert vorsaetzlich)

/-- § 60a Abs 1 mit § 71 StPO: Ist die Verfolgung ausgeschlossen? Verfolgt wird nur auf Verlangen des Verletzten (Privatanklage, die der
    Verletzte selbst erheben muss; die Staatsanwaltschaft ermittelt nicht), und nicht berechtigt ist, wer ausdrücklich darauf verzichtet oder
    die Tat verziehen hat (§ 71 Abs 4 Satz 2 StPO). `nichtAusDieser`: diese Gründe stehen nicht entgegen; damit ist nicht gesagt, dass die
    Anklage durchgeht (Tatbestand, Verjährung).
    @key 10002180/p60a/abs1 -/
def verfolgungAusgeschlossen (verlangenDesVerletzten verzichtet verziehen : Bool) : Anspruchsfolge :=
  if !verlangenDesVerletzten || verzichtet || verziehen then .ausgeschlossen else .nichtAusDieser

/-- § 60a Abs 2: Zuständig ist das Landesgericht für Strafsachen Wien (Privatanklagen ab 2014).
    @key 10002180/p60a/abs2 -/
def straflandesgerichtWien (privatanklage : Datum) : Wertung := if Datum.lt privatanklage ⟨2014, 1, 1⟩ then .offen else .ja

/-- Verwaltungsstrafe nach § 60c. -/
structure Verwaltungsstrafe where
  /-- Höchste Geldstrafe in Cent. -/
  geldBisCent : Nat
  /-- Höchster Arrest in Monaten. -/
  arrestBisMonate : Nat
  /-- Beides nebeneinander. -/
  nebeneinander : Wertung
  /-- Verfall der betreffenden Waren. -/
  warenVerfallen : Bool
  deriving DecidableEq, Repr

/-- § 60c: Wer einer Verordnung nach § 9 zuwiderhandelt: Geld bis 72 € oder Arrest bis ein Monat, bei erschwerenden Umständen auch beides;
    bei Verurteilung stets Verfall der Waren. `none`: kein Zuwiderhandeln.
    @key 10002180/p60c/t1/satz1
    @key 10002180/p60c/t1/satz2
    @key 10002180/p60c/t1/satz3 -/
def verwaltungsstrafe (zuwidergehandelt : Bool) (erschwerend : Wertung) : Option Verwaltungsstrafe :=
  if zuwidergehandelt then some ⟨7200, 1, erschwerend, true⟩ else none

/-! ## Sätze -/

/-- Eine vorsätzliche Verletzung im Geschäft ist strafbar; privat oder ohne Vorsatz nicht; wer nur auf Auftrag handelt und nicht ablehnen
    konnte, auch nicht. -/
def ware : Tat := ⟨.marke .ja, .ja, .ja, .nein, .nein, .nein⟩

theorem marke_strafbarkeit_beispiele :
    ware.strafbar = .ja ∧ ({ ware with vorsaetzlich := .nein } : Tat).strafbar = .nein ∧
    ({ ware with imGeschaeftlichenVerkehr := .nein } : Tat).strafbar = .nein ∧ ({ ware with angriff := .marke .offen } : Tat).strafbar = .offen ∧
    ({ ware with imAuftrag := .ja, ablehnungUnzumutbar := .ja } : Tat).strafbar = .nein ∧
    ({ ware with imAuftrag := .ja } : Tat).strafbar = .ja ∧
    ({ ware with angriff := .kennzeichen .ja .ja } : Tat).strafbar = .ja ∧ ({ ware with angriff := .kennzeichen .ja .nein } : Tat).strafbar = .nein ∧
    leiterStrafbar .ja .ja .ja = .ja ∧ leiterStrafbar .ja .ja .nein = .nein ∧ leiterStrafbar .ja .nein .ja = .nein ∧
    leiterStrafbar .nein .ja .ja = .nein ∧ leiterStrafbar .offen .ja .ja = .offen ∧
    organStrafbar true true .ja .ja .ja = .besteht ∧ organStrafbar false true .ja .ja .ja = .nichtAusDieser ∧
    organStrafbar true false .ja .ja .ja = .nichtAusDieser ∧ organStrafbar true true .nein .ja .ja = .nichtAusDieser ∧
    organStrafbar true true .ja .nein .ja = .nichtAusDieser ∧ organStrafbar true true .ja .ja .nein = .nichtAusDieser ∧
    organStrafbar true true .ja .ja .offen = .offen := by decide

theorem marke_strafrahmen_beispiele :
    ware.hoechststrafe = .geldstrafe 360 ∧ ({ ware with gewerbsmaessig := .ja } : Tat).hoechststrafe = .freiheitsstrafe 24 ∧
    ({ ware with gewerbsmaessig := .offen } : Tat).hoechststrafe = .offen ∧ ({ ware with vorsaetzlich := .nein } : Tat).hoechststrafe = .keine ∧
    ({ ware with vorsaetzlich := .offen } : Tat).hoechststrafe = .offen := by decide

/-- Die Strafbarkeit verjährt ohne Gewerbsmäßigkeit in einem Jahr, gewerbsmäßig in fünf. -/
theorem marke_strafverjaehrung :
    ware.verjaehrung = some (.jahre 1) ∧ ({ ware with gewerbsmaessig := .ja } : Tat).verjaehrung = some (.jahre 5) ∧
    ({ ware with vorsaetzlich := .nein } : Tat).verjaehrung = none := by decide

theorem marke_privatanklage_beispiele :
    verfolgungAusgeschlossen true false false = .nichtAusDieser ∧ verfolgungAusgeschlossen false false false = .ausgeschlossen ∧
    verfolgungAusgeschlossen true true false = .ausgeschlossen ∧ verfolgungAusgeschlossen true false true = .ausgeschlossen ∧ straflandesgerichtWien ⟨2014, 1, 1⟩ = .ja ∧
    straflandesgerichtWien ⟨2013, 12, 31⟩ = .offen ∧ verwaltungsstrafe false .ja = none ∧
    verwaltungsstrafe true .nein = some ⟨7200, 1, .nein, true⟩ := by decide +kernel

end AustrianLawLean.MarkSchG.Strafen
