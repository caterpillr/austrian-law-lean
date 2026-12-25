import AustrianLawLean.AerzteG.Heilbehandlung
import AustrianLawLean.ABGB.Erbunwuerdigkeit

/-!
# Strafgesetzbuch — Behandlung ohne Einwilligung (§ 110) und Vermögensdelikte in der Familie (§ 166)

Beide Delikte werden nur auf Verlangen der betroffenen Person verfolgt. § 110 schützt die Selbstbestimmung bei der Behandlung;
§ 166 mildert die Strafe für bestimmte Vermögensdelikte unter nahen Angehörigen. Das Modul rechnet, ob eine Ausnahme greift, welche
Strafdrohung gilt und wann verfolgt wird.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 110
(`NOR12029653`) (seit 1. Jänner 1975), § 166 (`NOR40177266`) (seit 1. Jänner 2016). Für frühere Taten antwortet das Modul zu § 166
nicht.

Zitate:
* **§ 110 Abs 1 StGB:** „Wer einen anderen ohne dessen Einwilligung, wenn auch nach den Regeln der medizinischen Wissenschaft, behandelt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 110 Abs 3 StGB:** „Der Täter ist nur auf Verlangen des eigenmächtig Behandelten zu verfolgen.“
* **§ 166 Abs 1 Satz 1 StGB:** „… ist mit Freiheitsstrafe bis zu drei Monaten oder mit Geldstrafe bis zu 180 Tagessätzen, wenn die Tat jedoch sonst mit einer Freiheitsstrafe bedroht wäre, die drei Jahre erreicht oder übersteigt, mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 166 Abs 1 Satz 2 StGB:** „Ein Vormund, Kurator oder Sachwalter, der zum Nachteil desjenigen handelt, für den er bestellt worden ist, wird jedoch nicht begünstigt.“
* **§ 166 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer sich an der Tat bloß zum Vorteil eines anderen beteiligt (§ 12), der zum Verletzten in einer der genannten Beziehungen steht.“
* **§ 166 Abs 3 StGB:** „Der Täter ist nur auf Verlangen des Verletzten zu verfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 25. Dezember 2026: ‚StGB § 110‘ 2 Treffer, ‚StGB § 166‘ 47 Treffer (die ersten zehn gelesen). Nicht
abgefragt: VwGH, VfGH.

* **OGH RS0120300** (`ECLI:AT:OGH0002:2005:RS0120300`): »Die mangelnde Aufklärung über den Operateur bewirkt die Unwirksamkeit der Einwilligung in die Operation« (Aufklärung als Eingabe)
* **OGH RS0093203** (`ECLI:AT:OGH0002:1984:RS0093203`): »können darunter wissenschaftliche oder experimentelle Versuche an Menschen, die keiner derartigen Behandlung des Betroffenen dienen, nicht verstanden werden.«
* **OGH RS0135387** (`ECLI:AT:OGH0002:2025:RS0135387`): »Ein gesetzlicher Erwachsenenvertreter fällt mangels Bestellung in keine der in § 166 Abs 1 zweiter Satz StGB genannten Kategorien« (in `beguenstigt166` als Lage ohne Satz 2)
* **OGH RS0094490** (`ECLI:AT:OGH0002:1980:RS0094490`): »Damit ein Betrug nach § 166 StGB privilegiert ist, muß nur der Geschädigte, nicht auch der Getäuschte Familienangehöriger sein.«
* **OGH RS0093206** (`ECLI:AT:OGH0002:1986:RS0093206`): »Für die Anwendbarkeit des § 166 StGB kommt es nicht auf das Angehörigenverhältnis zum Besitzer oder Gewahrsamsträger der beschädigten Sache, sondern zum Eigentümer an.«
* **OGH RS0094991** (`ECLI:AT:OGH0002:1982:RS0094991`): »Ein Handeln zum Nachteil des Nachlasses nach einem Angehörigen wird von der Privilegierung des § 166 StGB ebensowenig umfaßt« (die Beziehung zum Verletzten ist Eingabe)
* **OGH RS0132178** (`ECLI:AT:OGH0002:2018:RS0132178`): »findet im äußersten Wortsinn des § 166 StGB keine Deckung.« (keine Ausnahme für Scheinehen zum Zweck der Tat; die ältere Gegenposition RS0110751 ist damit überholt)

## Spannungen

Keine Spannung zwischen Wortlaut und den gelesenen Rechtssätzen festgestellt.

**Wortlautfragen:**

* **Verweigerte Einwilligung und Gefahr im Verzug (§ 110 Abs 2).** Abs 2 spricht von der Annahme, die Einwilligung wegen des Aufschubs
  nicht einzuholen. Was gilt, wenn die Person vorher abgelehnt hat (etwa durch Patientenverfügung), sagt der Text nicht;
  `pruefung110` gibt dann `offen`.
* **Beteiligte und Satz 2 (§ 166 Abs 2).** Ob ein Vormund, der bloß zum Vorteil eines Angehörigen mitwirkt, begünstigt ist, ergibt sich
  aus Satz 2 (er handelt selbst zum Nachteil der Person, für die er bestellt ist); `beguenstigt166` begünstigt ihn nicht.

## Befunde

* **Die Strafdrohung hängt an der Grenze von drei Jahren (`drohung_grenze_drei_jahre`).** Darunter drei Monate, ab drei Jahren sechs.
* **§ 166 ist nur für die aufgezählten Delikte da (`ausnahmen_des_katalogs`).** Raub und Körperverletzung stehen nicht darin; bei
  Diebstahl und beim Jagdeingriff sind die schweren Fälle ausgenommen.
* **Dieselbe Antwort wie im Erbrecht (`stimmt_mit_erbunwuerdigkeit`).** Die Obergrenze der Freiheitsstrafe deckt sich mit dem
  Ergebnis im Modul zur Erbunwürdigkeit.

## Annahmen

* Ob die Person aufgeklärt wurde, ob eine Gefahr bestand und ob das Verhalten ein ‚Verlangen‘ ist, ist Eingabe.
* Ob jemand Angehöriger oder in Hausgemeinschaft ist, wird als Beziehung vorgegeben.

## Nicht modelliert

* @nicht-modelliert p110/abs3: Die Verfolgung nur auf Verlangen rechnet `AustrianLawLean.AerzteG.Heilbehandlung.verfolgbar`.
* Die Patientenverfügung und die Vertretung nicht entscheidungsfähiger Personen (§ 173 ABGB und Erwachsenenschutzrecht).
* Ob die aufgezählten Grunddelikte selbst erfüllt sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 110, 166 StGB, OGH RS0135387, RS0132178, RS0094490 | `drohung_grenze_drei_jahre`, `ausnahmen_des_katalogs`, `stimmt_mit_erbunwuerdigkeit`

namespace AustrianLawLean.StGB.AntragsdelikteFamilie

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AerzteG.Heilbehandlung (Behandlung Ergebnis pruefung)
open AustrianLawLean.ABGB.Erbunwuerdigkeit (FamilienkreisBeziehung strafrahmenImFamilienkreis166)
open AustrianLawLean.StGB.AllgemeinerTeil (Strafdrohung)

/-! ## § 110: Behandlung ohne Einwilligung -/

/-- Ergebnis mit dem Fall der vorher abgelehnten Behandlung. -/
inductive Ergebnis110 where
  | wirksameEinwilligung
  | straflos
  | eigenmaechtig
  | offen
  deriving DecidableEq, Repr

/-- § 110 Abs 1 und 2 mit der vorher erklärten Ablehnung: ohne Ablehnung das Ergebnis aus dem Modul zum Ärztegesetz; hat die
    Person abgelehnt, ist eine Ausnahme nach Abs 2 offen.
    @key p110/abs1, p110/abs2 -/
def pruefung110 (b : Behandlung) (abgelehnt : Wertung) : Ergebnis110 :=
  match pruefung b with
  | .eigenmaechtig => .eigenmaechtig
  | .wirksameEinwilligung =>
    match abgelehnt with
    | .nein => .wirksameEinwilligung
    | _ => .offen
  | .straflosNachAbs2 =>
    match abgelehnt with
    | .nein => .straflos
    | _ => .offen

/-! ## § 166: Vermögensdelikte in der Familie -/

/-- Die aufgezählten Delikte; `schwererFallAusgenommen` steht für die ausgenommenen Fälle beim Diebstahl und beim Jagd- oder
    Fischereieingriff. -/
inductive Delikt166 where
  | sachbeschaedigung
  | datenbeschaedigung
  | computersystemStoerung
  | diebstahl (schwererFallAusgenommen : Bool)
  | energieentziehung
  | veruntreuung
  | unterschlagung
  | dauerndeSachentziehung
  | jagdFischereiEingriff (schwererFallAusgenommen : Bool)
  | betrug
  | computerbetrug
  | untreue
  | geschenkannahmeMachthaber
  /-- Hehlerei nach § 164 Abs 1 bis 4. -/
  | hehlereiAbs1bis4
  /-- Eines der Delikte an unbaren Zahlungsmitteln (Fälschung, Annahme, Vorbereitung, Entfremdung, Ausspähen). -/
  | unbareZahlungsmittel
  /-- Jedes andere Delikt, auch Raub und Körperverletzung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 166 Abs 1 Satz 1: Steht das Delikt in der Aufzählung? -/
def Delikt166.erfasst : Delikt166 → Bool
  | .diebstahl a => !a
  | .jagdFischereiEingriff a => !a
  | .andere => false
  | _ => true

/-- Die Lage der handelnden Person. -/
structure Lage where
  /-- Die Beziehung der handelnden Person zur verletzten Person. -/
  eigeneBeziehung : FamilienkreisBeziehung
  /-- § 166 Abs 2: Sie beteiligt sich bloß zum Vorteil eines anderen; dessen Beziehung zur verletzten Person. -/
  blossZumVorteilEines : Option FamilienkreisBeziehung
  /-- Sie ist als Vormund, Kurator oder Sachwalter für die verletzte Person bestellt (Satz 2). -/
  bestellterVertreter : Bool

/-- Ist die Beziehung eine der im Gesetz genannten? -/
def nahe : FamilienkreisBeziehung → Bool
  | .naherAngehoeriger => true
  | .andererAngehoeriger hausgemeinschaft => hausgemeinschaft
  | .keinAngehoeriger => false

/-- § 166 Abs 1 und 2: Ist die handelnde Person begünstigt?
    @key p166/abs1/satz2, p166/abs2 -/
def beguenstigt166 (l : Lage) : Bool :=
  !l.bestellterVertreter &&
    (nahe l.eigeneBeziehung || (l.blossZumVorteilEines.map nahe).getD false)

/-- Höchststrafe: Monate Freiheitsstrafe und Tagessätze. -/
structure Drohung where
  monate : Nat
  tagessaetze : Nat
  deriving DecidableEq, Repr

/-- Fassungsbeginn des § 166 in dieser Lesung. -/
def ab166 : Datum := ⟨2016, 1, 1⟩

/-- § 166 Abs 1 Satz 1: die mildere Strafdrohung; `sonstMonate` ist die Höchstfreiheitsstrafe, mit der die Tat ohne § 166
    bedroht wäre (`none` bei lebenslang). `none` als Ergebnis: § 166 ändert die Strafdrohung nicht oder das Modul antwortet
    nicht (vor 2016).
    @key p166/abs1/satz1 -/
def strafdrohung166 (tatzeit : Datum) (d : Delikt166) (l : Lage) (sonstMonate : Option Nat) : Option Drohung :=
  if tatzeit.toTag < ab166.toTag || !d.erfasst || !beguenstigt166 l then none
  else if sonstMonate.all (36 ≤ ·) then some ⟨6, 360⟩ else some ⟨3, 180⟩

/-- § 166 Abs 3: Verfolgt wird nur auf Verlangen des Verletzten, wenn die handelnde Person begünstigt ist; sonst regelt Abs 3
    die Verfolgung nicht.
    @key p166/abs3 -/
def verfolgung166 (d : Delikt166) (l : Lage) (verlangt : Wertung) : Wertung :=
  if d.erfasst && beguenstigt166 l then verlangt else .offen

/-- Beispiel: Kind, Elternteil oder Geschwister ohne Vertretung. -/
def nahLage : Lage := ⟨.naherAngehoeriger, none, false⟩

/-- **Befund (Grenze drei Jahre):** 35 Monate ergeben drei Monate, 36 Monate und lebenslang sechs. -/
theorem drohung_grenze_drei_jahre :
    strafdrohung166 ⟨2026, 12, 25⟩ .betrug nahLage (some 35) = some ⟨3, 180⟩ ∧
    strafdrohung166 ⟨2026, 12, 25⟩ .betrug nahLage (some 36) = some ⟨6, 360⟩ ∧
    strafdrohung166 ⟨2026, 12, 25⟩ .betrug nahLage none = some ⟨6, 360⟩ ∧
    strafdrohung166 ⟨2015, 12, 31⟩ .betrug nahLage (some 36) = none ∧
    strafdrohung166 ⟨2016, 1, 1⟩ .betrug nahLage (some 6) = some ⟨3, 180⟩ := by
  decide

/-- **Befund (Katalog):** Ausgenommene schwere Fälle und andere Delikte werden nicht gemildert. -/
theorem ausnahmen_des_katalogs :
    Delikt166.erfasst (.diebstahl false) = true ∧ Delikt166.erfasst (.diebstahl true) = false ∧
    Delikt166.erfasst (.jagdFischereiEingriff false) = true ∧ Delikt166.erfasst (.jagdFischereiEingriff true) = false ∧
    Delikt166.erfasst .andere = false ∧ Delikt166.erfasst .unbareZahlungsmittel = true ∧
    strafdrohung166 ⟨2026, 1, 1⟩ (.diebstahl true) nahLage (some 120) = none := by
  decide

/-- **Befund (Personen):** Nahe Angehörige auch ohne Hausgemeinschaft, andere nur mit; bestellte Vertreter nie; wer bloß für einen
    Angehörigen des Verletzten mitwirkt, ist ebenso begünstigt. -/
theorem personen_beispiele :
    beguenstigt166 nahLage = true ∧
    beguenstigt166 ⟨.andererAngehoeriger true, none, false⟩ = true ∧
    beguenstigt166 ⟨.andererAngehoeriger false, none, false⟩ = false ∧
    beguenstigt166 ⟨.keinAngehoeriger, none, false⟩ = false ∧
    beguenstigt166 ⟨.naherAngehoeriger, none, true⟩ = false ∧
    beguenstigt166 ⟨.keinAngehoeriger, some .naherAngehoeriger, false⟩ = true ∧
    beguenstigt166 ⟨.keinAngehoeriger, some .naherAngehoeriger, true⟩ = false ∧
    beguenstigt166 ⟨.keinAngehoeriger, some (.andererAngehoeriger false), false⟩ = false := by
  decide

/-- **Befund (Verfolgung):** Nur auf Verlangen; ist niemand begünstigt, sagt Abs 3 nichts. -/
theorem verfolgung_nur_auf_verlangen :
    verfolgung166 .betrug nahLage .ja = .ja ∧ verfolgung166 .betrug nahLage .nein = .nein ∧
    verfolgung166 .betrug ⟨.keinAngehoeriger, none, false⟩ .nein = .offen ∧
    verfolgung166 .andere nahLage .nein = .offen := by
  decide

/-- **Befund (Abgleich Erbunwürdigkeit):** Für eine Freiheitsstrafe stimmt die Höchstmonatszahl mit dem Modul zur Erbunwürdigkeit
    überein. -/
theorem stimmt_mit_erbunwuerdigkeit (min max : Nat) :
    strafrahmenImFamilienkreis166 (.freiheitsstrafeMonate min max) true .naherAngehoeriger false
      = .freiheitsstrafeMonate 0 ((strafdrohung166 ⟨2026, 12, 25⟩ .betrug nahLage (some max)).map (·.monate) |>.getD 0) := by
  have h : ¬ (Datum.toTag ⟨2026, 12, 25⟩ < ab166.toTag) := by decide
  by_cases hm : 36 ≤ max <;>
    simp [strafrahmenImFamilienkreis166, strafdrohung166, Delikt166.erfasst, beguenstigt166, nahe, nahLage, h, hm]

/-- **Befund (§ 110):** Ohne Ablehnung das Ergebnis aus dem Ärztegesetz; mit Ablehnung offen. -/
theorem behandlung_beispiele :
    pruefung110 ⟨true, true, false, false, false⟩ .nein = .wirksameEinwilligung ∧
    pruefung110 ⟨true, true, false, false, false⟩ .ja = .offen ∧
    pruefung110 ⟨false, false, true, true, false⟩ .nein = .straflos ∧
    pruefung110 ⟨false, false, true, true, false⟩ .ja = .offen ∧
    pruefung110 ⟨false, false, false, false, false⟩ .nein = .eigenmaechtig ∧
    pruefung110 ⟨false, false, false, false, false⟩ .ja = .eigenmaechtig := by
  decide

end AustrianLawLean.StGB.AntragsdelikteFamilie
