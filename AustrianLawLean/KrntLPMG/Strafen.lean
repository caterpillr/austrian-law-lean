import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Landes-Pflanzenschutzmittelgesetz: Strafbestimmungen (§ 13 Abs 1, 2, 2a und 2b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, K-LPG (Gesetzesnummer `10000134`). Dokumentnummer des § 13 `LKT40013314` (Fassung seit
18. Oktober 2019). § 12d (Umwelthaftung, auf die Abs 2a verweist) gilt in der Fassung seit 1. Jänner 2026 (`LKT40020560`);
ob diese Änderung den Verweis berührt, ist nicht geprüft.

Zitate (wörtlich):
* **§ 13 Abs 1 lit b:** „entgegen § 5 Abs. 1 Pflanzenschutzmittel verwendet, gegen die Verpflichtungen nach §§ 12 Abs. 2 und 12b verstößt oder Maßnahmen nicht duldet oder Maßnahmen nach § 12a nicht oder nicht fristgerecht nachkommt;“
* **§ 13 Abs 1 lit e, Schlussteil:** „soweit sich diese auf die Verwendung von Pflanzenschutzmitteln in den Angelegenheiten der Gesetzgebung des Landes beziehen, verstößt.“
* **§ 13 Abs 2:** „Verwaltungsübertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde im Falle der lit. b mit einer Geldstrafe bis zu 3500,- Euro, im Wiederholungsfall bis 7000,- Euro, in den sonstigen Fällen mit einer Geldstrafe bis 2500,- Euro zu bestrafen.“
* **§ 13 Abs 2b:** „Verwaltungsübertretungen gemäß Abs. 2a sind von der Bezirksverwaltungsbehörde im Falle der lit. a mit einer Geldstrafe bis zu 15.000,– Euro und in den Fällen der lit. b bis e mit einer Geldstrafe bis zu 35.000,– Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung seit 18. Oktober 2019 (`LKT40013314`) enthält die Beträge. Für Taten vor diesem Tag gilt eine frühere Fassung
(nicht modelliert); `hoechstbetrag1Am` gibt dafür `none` aus. Lit e des Abs 1 gilt nach Anlage 1 erst seit 14. Dezember 2019.

## Rechtsprechung

Abgefragt am 29. 12. 2026 im RIS (Norm ‚Kärntner Landes-Pflanzenschutzmittelgesetz‘): keine Entscheidung mit Rechtssatz.

## Befunde

* **Schlussteil nur bei lit e (`Tat1.ausgang`), Lesart:** Der Satz am Ende des Abs 1 („soweit … in den Angelegenheiten der Gesetzgebung
  des Landes“) hängt grammatisch an lit e: „diese“ sind dort die unmittelbar anwendbaren Bestimmungen, „verstößt“ ist das Prädikat.
  Er steht aber am Ende der ganzen Aufzählung und kann auch auf alle Punkte bezogen werden. Das Modell folgt dem Satzbau. Die andere Lesart würde auch für lit a bis d
  die Zuständigkeit verlangen; dann wäre das Ergebnis für diese Punkte `offen`, wo die Zuständigkeit offen ist.
* **Der Wiederholungsfall nur bei lit b (`strafe_wiederholung_nur_b`):** Abs 2 nennt ihn nur für den Fall der lit b; die Beträge der
  übrigen Punkte bleiben gleich.
* **Was ein Wiederholungsfall ist, sagt das Gesetz nicht.** Die Tatsache ist Eingabe des Aufrufers.
* **Beträge sind Obergrenzen („bis zu“).** Eine Mindeststrafe nennt das Gesetz nicht.
* **Umwelthaftung (Abs 2a und 2b):** lit a höchstens 15.000 Euro, lit b bis e höchstens 35.000 Euro. Hier gibt es keinen
  Wiederholungsfall.

## Nicht modelliert

* **Anwendungsbereich (§ 2 K-LPG):** Ob das Gesetz für die Verwendung gilt, wird vorausgesetzt.
* **Die Tatbestände des Abs 1 lit a bis e** im Einzelnen (etwa lit a aa: Verstoß gegen §§ 5, 6 Abs 1 und 10 und §§ 7 bis 10;
  lit a cc: unrichtige Erklärung nach § 6 Abs 5). Ob eine Tat darunter fällt, ist Sache der Abschnitte davor.
* **Versuch (Abs 3):** strafbar bei §§ 5 Abs 1 und 2, § 6 Abs 1 und § 12b; nicht modelliert.
* **Verfall (Abs 6):** Pflanzenschutzmittel nach § 17 VStG; nicht modelliert.
* **Mitteilungspflicht der Bezirksverwaltungsbehörde (Abs 7):** nicht modelliert.
* **Verfolgungsverjährung:** Es gilt das Verwaltungsstrafgesetz 1991 (§ 31 Abs 1 VStG: Verfolgung nur, wenn binnen eines Jahres eine
  Verfolgungshandlung vorgenommen wird). Die Frist wird hier nicht gerechnet.
* **Strafbemessung und Ersatzfreiheitsstrafe** (VStG): nicht im Gesetz selbst; nicht modelliert.

## Ausprobieren

Die Beispiele zeigen die Beträge in Cent und die drei Ausgänge (keine Landesstrafe, offen, Höchstbetrag).
-/

namespace AustrianLawLean.KrntLPMG.Strafen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Die Punkte des § 13 Abs 1 lit a bis e. -/
inductive Punkt where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Die Punkte des § 13 Abs 2a lit a bis e (Umwelthaftung nach dem B-UHG). -/
inductive Umwelt where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent nach § 13 Abs 2. Nur lit b kennt den Wiederholungsfall (3.500 auf 7.000 Euro).

@key 10000134/p13/abs1
@key 10000134/p13/abs2
@nicht-modelliert 10000134/p13/abs3: Versuchsstrafbarkeit ohne eigenen Strafrahmen
@nicht-modelliert 10000134/p13/abs4: entfallen
@nicht-modelliert 10000134/p13/abs5: entfallen
@nicht-modelliert 10000134/p13/abs6: Verfall kann erklärt werden: Ermessen nach § 17 VStG
@nicht-modelliert 10000134/p13/abs7: Informationspflicht der Behörden an die Landesregierung -/
def hoechstbetrag1 (p : Punkt) (wiederholt : Bool) : Nat :=
  match p with
  | .b => if wiederholt then 700000 else 350000
  | _ => 250000

/-- Höchstbetrag der Geldstrafe in Cent nach § 13 Abs 2b: lit a 15.000 Euro, lit b bis e 35.000 Euro.

@key 10000134/p13/abs2a
@key 10000134/p13/abs2b -/
def hoechstbetragUmwelt : Umwelt → Nat
  | .a => 1500000
  | _ => 3500000

/-- Geltungsbeginn der Fassung von § 13 (RIS `LKT40013314`, seit 18. 10. 2019). -/
def geltungsbeginn : Datum := ⟨2019, 10, 18⟩

/-- Lit e des Abs 1 (Verstöße gegen unmittelbar anwendbare EU-Bestimmungen) tritt nach Anlage 1 erst am 14. 12. 2019 in Kraft. -/
def geltungsbeginnE : Datum := ⟨2019, 12, 14⟩

/-- Höchstbetrag am Tag `stichtag`: vor dem Geltungsbeginn des Punktes nichts (`none`). -/
def hoechstbetrag1Am (stichtag : Datum) (p : Punkt) (wiederholt : Bool) : Option Nat :=
  let ab := match p with
    | .e => geltungsbeginnE
    | _ => geltungsbeginn
  if Datum.le ab stichtag then some (hoechstbetrag1 p wiederholt) else none

/-- Ausgang einer Tat nach § 13 Abs 1: keine Landesstrafe, offen, oder ein Höchstbetrag in Cent. -/
inductive Ausgang where
  | keinLandesrecht
  | offen
  | hoechstens (cent : Nat)
  deriving DecidableEq, Repr

/-- Tatsachen zu einer Tat nach § 13 Abs 1. Die Landeszuständigkeit (Schlussteil) ist eine Wertung. -/
structure Tat1 where
  /-- Der Punkt des Abs 1 (lit a bis e). -/
  punkt : Punkt
  /-- Die Verwendung betrifft die Angelegenheiten der Landesgesetzgebung (Schlussteil; das Modell liest ihn nur bei lit e). -/
  landesgesetzgebung : Wertung
  /-- Wiederholungsfall (Tatsache, Eingabe; das Gesetz definiert ihn nicht). -/
  wiederholt : Bool

/-- Der Ausgang. Lit a bis d haben eigene Verben und sind nicht an die Landeszuständigkeit gebunden. Nur lit e trägt
    den Satz „soweit … Gesetzgebung des Landes beziehen“: `ja` gibt den Höchstbetrag, `nein` heißt: dieses Gesetz straft
    die Tat nicht, `offen` bleibt offen. -/
def Tat1.ausgang (t : Tat1) : Ausgang :=
  if t.punkt ≠ .e then .hoechstens (hoechstbetrag1 t.punkt t.wiederholt)
  else match t.landesgesetzgebung with
    | .nein => .keinLandesrecht
    | .offen => .offen
    | .ja => .hoechstens (hoechstbetrag1 t.punkt t.wiederholt)

/-- Die Wiederholung erhöht nur den Betrag des lit b. -/
theorem strafe_wiederholung_nur_b (p : Punkt) (h : p ≠ .b) :
    hoechstbetrag1 p true = hoechstbetrag1 p false := by
  cases p <;> first | rfl | exact absurd rfl h

/-- Keine Tat nach § 13 Abs 2 kostet mehr als 7.000 Euro (in Cent 700.000). -/
theorem strafe_hoechstens_7000 (p : Punkt) (w : Bool) :
    hoechstbetrag1 p w ≤ 700000 := by
  cases p <;> cases w <;> decide

/-- Der niedrigste Betrag der Umwelthaftung ist lit a. -/
theorem umwelt_a_niedrigster (u : Umwelt) :
    hoechstbetragUmwelt .a ≤ hoechstbetragUmwelt u := by
  cases u <;> decide

/-- Am Tag vor dem Geltungsbeginn gibt das Modell keinen Betrag aus. -/
theorem strafe_kaernten_vor_geltungsbeginn (p : Punkt) (w : Bool) :
    hoechstbetrag1Am ⟨2019, 10, 17⟩ p w = none := by
  cases p <;> unfold hoechstbetrag1Am geltungsbeginn geltungsbeginnE <;> rfl

/-- Lit e gilt erst ab 14. 12. 2019: am 13. 12. 2019 nichts, lit a schon. -/
example : hoechstbetrag1Am ⟨2019, 12, 13⟩ .e false = none ∧ hoechstbetrag1Am ⟨2019, 12, 13⟩ .a false = some 250000 := by
  decide

/-- Beispiel: lit b ohne Wiederholung 3.500 Euro. -/
example : hoechstbetrag1 .b false = 350000 := rfl

/-- Beispiel: lit b im Wiederholungsfall 7.000 Euro. -/
example : hoechstbetrag1 .b true = 700000 := rfl

/-- Beispiel: lit a ohne Wiederholung 2.500 Euro (Wiederholung ändert nichts). -/
example : hoechstbetrag1 .a true = 250000 := rfl

/-- Beispiel: Umwelthaftung lit a 15.000 Euro, lit e 35.000 Euro. -/
example : hoechstbetragUmwelt .a = 1500000 ∧ hoechstbetragUmwelt .e = 3500000 := by
  decide

/-- Beispiel: die Landeszuständigkeit ist gegeben: lit b, höchstens 3.500 Euro. -/
example : Tat1.ausgang ⟨.b, .ja, false⟩ = .hoechstens 350000 := rfl

/-- Beispiel: lit e, keine Landesgesetzgebung: keine Landesstrafe. -/
example : Tat1.ausgang ⟨.e, .nein, false⟩ = .keinLandesrecht := rfl

/-- Beispiel: lit e, Zuständigkeit offen: kein Betrag wird genannt. -/
example : Tat1.ausgang ⟨.e, .offen, true⟩ = .offen := rfl

/-- Beispiel: lit c hängt nach dem Satzbau nicht an der Landeszuständigkeit. -/
example : Tat1.ausgang ⟨.c, .nein, false⟩ = .hoechstens 250000 := rfl

end AustrianLawLean.KrntLPMG.Strafen
