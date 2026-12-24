import AustrianLawLean.StGB.Beguenstigung
import AustrianLawLean.StGB.Verleumdung

/-!
# Begünstigung und falsche Verdächtigung bei Finanzvergehen (Artikel II, §§ 248 und 250 FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 248 `NOR12043281`, § 250 `NOR12043283`, beide unverändert seit 1. Jänner 1976. Vergleich: § 299 StGB `NOR40173734`, § 297 StGB `NOR40173733` (beide seit 2016).

Der Titel des Artikels lautet „Gerichtlich strafbare Handlungen, die keine Finanzvergehen sind“. Beide Bestimmungen ergänzen das StGB für Finanzvergehen, die nicht das Gericht, sondern die Finanzstrafbehörde ahndet.

* **§ 248 Abs 1:** „Wer einen anderen, der ein Finanzvergehen begangen hat, das von der Finanzstrafbehörde zu ahnden ist, der Verfolgung oder der Vollstreckung der Strafe absichtlich ganz oder zum Teil entzieht, ist vom Gericht mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“ **Abs 2:** § 299 Abs 2 bis 4 StGB gilt „dem Sinne nach“ (Verleiten, Angehörige und eigene Beteiligung, Abwägung).
* **§ 250 Abs 1:** „Wer einen anderen dadurch der Gefahr einer behördlichen Verfolgung aussetzt, daß er ihn eines von der Finanzstrafbehörde zu verfolgenden Finanzvergehens mit Ausnahme der Finanzordnungswidrigkeiten falsch verdächtigt, ist, wenn er weiß (§ 5 Abs. 3 StGB), daß die Verdächtigung falsch ist, vom Gericht mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“ **Abs 2:** § 297 Abs 2 StGB gilt „dem Sinne nach“ (freiwillige Beseitigung der Gefahr).

## Rechtsprechung

Abfragen am 24. Dezember 2026 nach Norm (Justiz/VwGH/VfGH): § 248 (4/0/0), § 250 (0/0/0). Alle vier Rechtssätze betreffen die Begünstigung nach § 51 in der Fassung vor 1976; dort genügte bedingter Vorsatz, heute verlangt § 248 Absicht. Entscheidungen des Bundesfinanzgerichts (Findok) sind nicht abgefragt.

* **OGH 9 Os 49/62** (zu § 51 alt): Erforderlich ist, »daß der Begünstigte tatsächlich ein gerichtlich strafbares Finanzvergehen begangen hat. Der bloße Verdacht oder die Einleitung eines Strafverfahrens allein genügt nicht. Dolus eventualis genügt.« § 248 betrifft heute gerade die nicht gerichtlich strafbaren Vergehen und verlangt Absicht; dass auch hier die Vortat tatsächlich begangen sein muss, ist im Modell eine Analogie, gestützt auf die Worte „der ein Finanzvergehen begangen hat“.
* **OGH 11 Os 89/74:** Der Begünstiger muss von der Vortat wissen, »wenn auch nicht in allen Einzelheiten«.
* **OGH 11 Os 170/72:** »Vollendet ist die Begünstigung auch dann, wenn der angestrebte Erfolg nicht auf Dauer eintritt.«

## Befunde

* **Wer die Vortat ahndet, bestimmt die Strafe des Helfers** (`helfer_rahmen_nach_vortat`): bei einer Vortat für die Finanzstrafbehörde bis zu einem Jahr oder 360 Tagessätze, bei einer für das Gericht nach § 299 StGB bis zu zwei Jahre ohne wahlweise Geldstrafe.
* **Bei der falschen Verdächtigung ist der Abstand größer** (`verdaechtigung_rahmen_nach_vortat`): § 297 StGB droht sechs Monate bis fünf Jahre an, wenn die angelastete Tat mit mehr als einem Jahr bedroht ist.
* **Wer jemanden einer Finanzordnungswidrigkeit falsch verdächtigt, fällt nicht unter § 250** (`ordnungswidrigkeit_nicht_nach_250`), wohl aber kann die Hilfe bei einer solchen Tat unter § 248 fallen (`beguenstigung_auch_bei_ordnungswidrigkeit`): § 248 nimmt sie nicht aus.

## Auslegung

* **Vortat für das Gericht:** Für sie gelten §§ 297 und 299 StGB unmittelbar; ein Finanzvergehen, das das Gericht ahndet, ist eine mit Strafe bedrohte Handlung.
* **Welche Strafe droht dem Begünstigten bei § 297 StGB:** Bei einem Finanzvergehen für das Gericht ist es die Freiheitsstrafe des Finanzstrafgesetzes (`Strafrahmen.freiheitsstrafeHoechstMonate`), Eingabe `angelastet`.
* **Vermögensrechtliche Folgen:** § 299 StGB nennt auch die Entziehung vor einer vorbeugenden Maßnahme, § 248 nur Verfolgung und Vollstreckung der Strafe. Das ist Teil der Eingabe `entzieht`.

## Zeitlicher Bereich

* Die Rechnung nach §§ 248 und 250 gilt seit 1976. Der Vergleich mit §§ 297 und 299 StGB gilt seit 2016; davor hatte § 299 StGB (`NOR40093016`) wahlweise eine Geldstrafe bis zu 360 Tagessätzen.

## Nicht modelliert

* Ob das Gericht oder die Finanzstrafbehörde die Vortat zu ahnden hat (`Zustaendigkeit`), Eingabe.
* Zuständigkeit und Verfahren: Beide Taten sind keine Finanzvergehen; das FinStrG enthält für sie keine Sonderregeln, es gilt die StPO.
* § 249 (`NOR12043282`, aufgehoben seit 1. Jänner 1976) und §§ 251, 252 (aufgehoben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 248, 250 FinStrG (Begünstigung und falsche Verdächtigung bei Finanzvergehen der Finanzstrafbehörde), §§ 297, 299 StGB, OGH 9 Os 49/62, 11 Os 89/74 | `helfer_rahmen_nach_vortat`, `verdaechtigung_rahmen_nach_vortat`, `ordnungswidrigkeit_nicht_nach_250`

namespace AustrianLawLean.FinStrG.Artikel2

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer das Finanzvergehen des anderen zu ahnden hat. -/
inductive Vortat where
  | gericht
  /-- `ordnungswidrigkeit`: Finanzordnungswidrigkeit (§§ 49 bis 51a). -/
  | finanzstrafbehoerde (ordnungswidrigkeit : Bool)
  deriving DecidableEq, Repr

/-- § 248 und § 299 StGB: Ist der Helfer strafbar? Der Tatbestand und die Gründe der Straflosigkeit (Abs 2 mit § 299 Abs 2 bis 4 StGB) sind gleich, der Rahmen nicht. -/
def beurteile248 (v : Vortat) (b : StGB.Beguenstigung.Beguenstigung) : StGB.Beguenstigung.Ergebnis :=
  match v, StGB.Beguenstigung.beurteile299 b with
  | .finanzstrafbehoerde _, .strafbar _ => .strafbar ⟨0, 12, some 360⟩
  | _, e => e

/-- § 250 und § 297 StGB: Ist die falsche Verdächtigung strafbar? -/
def beurteile250 (v : Vortat) (t : StGB.Verleumdung.Verleumdung) : StGB.Verleumdung.Ergebnis :=
  match v, StGB.Verleumdung.beurteile297 t with
  | .finanzstrafbehoerde true, _ => .keinTatbestand
  | .finanzstrafbehoerde false, .strafbar _ => .strafbar ⟨0, 12, some 360⟩
  | _, e => e

/-- Beispiele: jede Voraussetzung und jeder Grund der Straflosigkeit. -/
theorem finstrg_248_beispiele :
    let h := beurteile248 (.finanzstrafbehoerde false)
    let m := StGB.Beguenstigung.muster299
    h m = .strafbar ⟨0, 12, some 360⟩ ∧ h { m with vortat := .nein } = .keinTatbestand ∧ h { m with entzieht := .nein } = .keinTatbestand ∧ h { m with absicht := .nein } = .keinTatbestand ∧
    h { m with rolle := .verleitetAnderen } = .nichtZuBestrafen .verleitung ∧ h { m with angehoerigen := .ja } = .nichtZuBestrafen .angehoerigeOderBeteiligung ∧ h { m with nachteilAbwenden := .ja, folgenSchwerer := .ja } = .nichtZuBestrafen .abwaegung ∧
    h { m with angehoerigen := .offen } = .offen := by
  decide

/-- **Befund:** Dieselbe Hilfe, je nachdem, wer die Vortat ahndet. -/
theorem helfer_rahmen_nach_vortat :
    beurteile248 (.finanzstrafbehoerde false) StGB.Beguenstigung.muster299 = .strafbar ⟨0, 12, some 360⟩ ∧ beurteile248 .gericht StGB.Beguenstigung.muster299 = .strafbar ⟨0, 24, none⟩ := by
  decide

/-- **Befund:** Auch die Hilfe bei einer Finanzordnungswidrigkeit ist erfasst. -/
theorem beguenstigung_auch_bei_ordnungswidrigkeit : beurteile248 (.finanzstrafbehoerde true) StGB.Beguenstigung.muster299 = .strafbar ⟨0, 12, some 360⟩ := by
  decide

/-- Beispiele: jede Voraussetzung und die Beseitigung der Gefahr, bevor eine Behörde etwas unternommen hat. -/
theorem finstrg_250_beispiele :
    let f := beurteile250 (.finanzstrafbehoerde false)
    let m := { StGB.Verleumdung.muster297 with angelastet := .keine }
    f m = .strafbar ⟨0, 12, some 360⟩ ∧ f { m with falschVerdaechtigt := .nein } = .keinTatbestand ∧ f { m with gefahrKonkret := .nein } = .keinTatbestand ∧ f { m with wissentlich := .nein } = .keinTatbestand ∧ f { m with wissentlich := .offen } = .offen ∧
    f { m with gefahrBeseitigt := true, freiwillig := .ja } = .nichtZuBestrafen ∧ f { m with gefahrBeseitigt := true, freiwillig := .ja, behoerdeSchonTaetig := true } = .strafbar ⟨0, 12, some 360⟩ := by
  decide

/-- **Befund:** Falsche Verdächtigung wegen einer Hinterziehung. Gehört sie vor die Finanzstrafbehörde: bis ein Jahr oder 360 Tagessätze; gehört sie vor das Gericht (bis vier Jahre Freiheitsstrafe): sechs Monate bis fünf Jahre. -/
theorem verdaechtigung_rahmen_nach_vortat :
    let m := { StGB.Verleumdung.muster297 with angelastet := .monate 48 }
    beurteile250 (.finanzstrafbehoerde false) m = .strafbar ⟨0, 12, some 360⟩ ∧ beurteile250 .gericht m = .strafbar ⟨6, 60, none⟩ := by
  decide

/-- **Satz:** Die falsche Verdächtigung wegen einer Finanzordnungswidrigkeit ist nie nach § 250 strafbar. -/
theorem ordnungswidrigkeit_nicht_nach_250 (t : StGB.Verleumdung.Verleumdung) : beurteile250 (.finanzstrafbehoerde true) t = .keinTatbestand := rfl

end AustrianLawLean.FinStrG.Artikel2
