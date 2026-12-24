import AustrianLawLean.HeimAufG.Rechtsmittel

/-!
# Neue Entscheidung und Aufhebung der Freiheitsbeschränkung (§ 18 HeimAufG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Heimaufenthaltsgesetz (HeimAufG, Gesetzesnummer `20003231`): § 18 (`NOR40050332`), unverändert seit 2005.

Zitate:
* **§ 18 Abs 1 HeimAufG:** „Vor Ablauf der gerichtlich festgesetzten Frist über die Dauer der Freiheitsbeschränkung hat das Gericht neuerlich über die Zulässigkeit der Freiheitsbeschränkung zu entscheiden, wenn dies der Bewohner, sein Vertreter oder seine Vertrauensperson beantragt.“
* **§ 18 Abs 2 HeimAufG:** „Auch eine gerichtlich für zulässig erklärte Freiheitsbeschränkung ist sofort aufzuheben, wenn deren Voraussetzungen nicht mehr vorliegen. Von der Aufhebung ist neben den in § 7 Abs. 1 und 2 genannten Personen auch das Gericht unverzüglich zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `HeimAufG §18` (Justiz): 0 Treffer; Volltextsuche der Entscheidungen nach der Wortfolge § 18 HeimAufG: 0 Treffer. VwGH und VfGH: je 0 Rechtssätze zum HeimAufG.

## Befunde

* **Antrag nur durch drei Personen (`heimaufg_neuentscheidung_drei`):** Die Leitung der Einrichtung ist hier nicht genannt; für die länger dauernde Beschränkung regelt § 19 ihr Vorgehen.
* **Die drei Wege zur Aufhebung widersprechen einander nicht: Aufschub gibt es nur in erster Instanz (`heimaufg_aufhebungsfolgen_vertraeglich`).**
* **Die gerichtliche Erlaubnis schützt nicht über den Wegfall der Voraussetzungen hinaus (`heimaufg_wegfall_sofort_aufheben`).**

**Annahmen und Lesarten:** Ein Antrag am letzten Tag der Frist liegt noch ‚vor Ablauf‘. Ob die Voraussetzungen vorliegen, beurteilt `Freiheitsbeschraenkung.zulaessigkeit` (§ 4). Das Gesetz sagt nicht, binnen welcher Zeit das Gericht entscheidet; das Modell rechnet keine Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 HeimAufG (neue Entscheidung auf Antrag, sofortige Aufhebung, Verständigung) | `heimaufg_neuentscheidung_drei`, `heimaufg_wegfall_sofort_aufheben`, `heimaufg_aufhebungsfolgen_vertraeglich`

namespace AustrianLawLean.HeimAufG.Aufhebung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.HeimAufG.Gericht (Beteiligter ersteEntscheidung)
open AustrianLawLean.HeimAufG.Rechtsmittel (folgenUnzulaessig Folge17)
open AustrianLawLean.HeimAufG.Geltung (inkrafttreten)
open AustrianLawLean.UbG.Kontrolle (folgeUnzulaessig)
open AustrianLawLean.HeimAufG.Freiheitsbeschraenkung (Sachverhalt zulaessigkeit zuVerstaendigen Empfaenger)

/-- Ergebnis eines Antrags auf neue Entscheidung. -/
inductive Neuentscheidung where
  /-- Das Gericht hat neuerlich zu entscheiden. -/
  | zuEntscheiden
  /-- Diese Person ist in § 18 Abs 1 nicht genannt. -/
  | nichtGenannt
  /-- Die festgesetzte Frist ist schon abgelaufen. -/
  | nachFristablauf
  deriving DecidableEq, Repr

/-- **§ 18 Abs 1:** Muss das Gericht neuerlich entscheiden? `antragTag` und `fristEnde` sind Tage.
    * @key 20003231/p18/abs1 -/
def neuentscheidung (wer : Beteiligter) (antragTag fristEnde : Nat) : Neuentscheidung :=
  match wer with
  | .leiter => .nichtGenannt
  | .andere => .nichtGenannt
  | _ => if antragTag ≤ fristEnde then .zuEntscheiden else .nachFristablauf

/-- Die Folge des § 18 Abs 2 Satz 1. -/
inductive Vollzug where
  /-- Sofort aufheben. -/
  | sofortAufheben
  /-- § 18 Abs 2 gebietet keine Aufhebung. -/
  | keineAufhebungNachAbs2
  deriving DecidableEq, Repr

/-- **§ 18 Abs 2 Satz 1:** Sind die Voraussetzungen weggefallen, ist sofort aufzuheben, auch wenn das Gericht die Beschränkung für zulässig erklärt hat.
    * @key 20003231/p18/abs2/satz1 -/
def nachZulaessigerklaerung (s : Sachverhalt) : Vollzug :=
  if zulaessigkeit s = .zulaessig then .keineAufhebungNachAbs2 else .sofortAufheben

/-- Wer von der Aufhebung zu verständigen ist. -/
inductive Adressat18 where
  /-- Eine Person nach § 7 Abs 1 oder 2. -/
  | nachParagraf7 (e : Empfaenger)
  /-- Das Gericht. -/
  | gericht
  deriving DecidableEq, Repr

/-- **§ 18 Abs 2 Satz 2:** Die Personen des § 7 (Leitung, Vertretung, Vertrauensperson) und das Gericht.
    * @key 20003231/p18/abs2/satz2 -/
def zuVerstaendigen18 : List Adressat18 :=
  (zuVerstaendigen .aufhebung).map .nachParagraf7 ++ [.gericht]

/-- Die drei Genannten erhalten eine neue Entscheidung, solange die Frist läuft; die Leitung nicht. -/
theorem heimaufg_neuentscheidung_drei (t e : Nat) (h : t ≤ e) :
    neuentscheidung .bewohner t e = .zuEntscheiden ∧ neuentscheidung .vertreter t e = .zuEntscheiden ∧
    neuentscheidung .vertrauensperson t e = .zuEntscheiden ∧ neuentscheidung .leiter t e = .nichtGenannt := by
  simp [neuentscheidung, h]

/-- Fehlt eine Voraussetzung des § 4, ist sofort aufzuheben. -/
theorem heimaufg_wegfall_sofort_aufheben (s : Sachverhalt) (h : zulaessigkeit s ≠ .zulaessig) :
    nachZulaessigerklaerung s = .sofortAufheben := by
  simp [nachZulaessigerklaerung, h]

/-- §§ 13, 17 Abs 3 und 18 Abs 2 bei fehlenden Voraussetzungen: Die erste Instanz erklärt für unzulässig (Aufschub nur mit Rekursanmeldung und aufschiebender Wirkung), das Rekursgericht lässt bei aufrechter Beschränkung nur Aufheben zu, und § 18 Abs 2 verlangt ebenfalls das sofortige Aufheben. Keine der drei Folgen ordnet die Fortsetzung an. -/
theorem heimaufg_aufhebungsfolgen_vertraeglich (s : Sachverhalt) (h : zulaessigkeit s ≠ .zulaessig) (a : Nat) (r b : Bool)
    (d : Datum) (hd : d.lt inkrafttreten = false) :
    ersteEntscheidung a s r b = .unzulaessig (folgeUnzulaessig r b) ∧
    (folgeUnzulaessig r b = .bleibtBisRekursentscheidung → r = true ∧ b = true) ∧
    nachZulaessigerklaerung s = .sofortAufheben ∧
    ∃ l, folgenUnzulaessig .rekursgericht d true = some l ∧ Folge17.aufheben ∈ l := by
  refine ⟨?_, ?_, heimaufg_wegfall_sofort_aufheben s h, ?_⟩
  · simp [ersteEntscheidung, h]
  · exact (UbG.Kontrolle.aufschub_nur_mit_beiden r b).1
  · exact Rechtsmittel.heimaufg_rekurs_unzulaessig_sofort d hd

/-- Alle Ausgänge: Grenztag des Fristablaufs, fehlende Gefahr, Verständigungen. -/
theorem heimaufg_aufhebung_beispiele :
    neuentscheidung .bewohner 100 100 = .zuEntscheiden ∧ neuentscheidung .bewohner 101 100 = .nachFristablauf ∧
    neuentscheidung .andere 100 100 = .nichtGenannt ∧
    nachZulaessigerklaerung Gericht.voll = .keineAufhebungNachAbs2 ∧ nachZulaessigerklaerung Gericht.ohneGefahr = .sofortAufheben ∧
    zuVerstaendigen18 = [.nachParagraf7 .leiterDerEinrichtung, .nachParagraf7 .vertreter, .nachParagraf7 .vertrauensperson, .gericht] := by
  decide

end AustrianLawLean.HeimAufG.Aufhebung
