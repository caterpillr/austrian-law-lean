import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Musikschulgesetz 2024: Gemeindebeitrag, Vertrag und Förderung von Gemeindemusikschulen (§§ 4, 6, 12 bis 16 TMG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert Tirol (Gesetzesnummer `20000980`), Stand 26. Dezember 2026: § 4 (`LTI40050603`), § 6 (`LTI40050605`),
§ 12 (`LTI40050611`), § 13 (`LTI40050612`), § 14 (`LTI40050613`), § 15 (`LTI40050614`), § 16 (`LTI40050615`), § 22 (`LTI40050621`), alle seit
1. April 2024. Quelle: Rechtsinformationssystem des Bundes (RIS), abgerufen am 26. Dezember 2026, CC BY 4.0.

Zitate:
* **§ 4 Abs 3 Satz 2 TMG 2024:** „Das Land Tirol darf einen solchen Vertrag nur abschließen, wenn die Aufbringung des Gemeindebeitrages zum Schulaufwand im Hinblick auf die finanzielle Leistungsfähigkeit der am Vertrag beteiligten Gemeinde bzw. Gemeinden auf Dauer gewährleistet ist.“
* **§ 4 Abs 4 TMG 2024:** „Der Vertrag nach Abs. 3 ist auf unbestimmte Zeit abzuschließen und darf frühestens nach einer Laufzeit von zehn Jahren kündbar sein. Die Kündigungsfrist hat mindestens fünf Jahre zu betragen. Eine Kündigung darf überdies nur schriftlich und unter Angabe des Grundes möglich sein.“
* **§ 6 Abs 1 lit c TMG 2024:** „den Ersatz von 45 v.H. des Personalaufwandes für den Leiter und die Lehrpersonen der Landesmusikschule und für das an der Landesmusikschule allenfalls erforderliche Verwaltungspersonal.“
* **§ 13 Abs 1 lit d TMG 2024:** „ein Schulgeld in gleicher Höhe wie an Landesmusikschulen zu leisten ist,“
* **§ 13 Abs 2 TMG 2024:** „Auf die Gewährung einer Förderung besteht kein Rechtsanspruch.“
* **§ 13 Abs 3 TMG 2024:** „Förderungen dürfen nur aufgrund eines schriftlichen Vertrages zwischen dem Land Tirol und der Gemeinde gewährt werden.“
* **§ 14 TMG 2024:** „Die Höhe der Förderung kann bis zu 50 v.H. des Personalaufwandes für den Leiter und die Lehrpersonen der Musikschule betragen.“

Lesarten (der Wortlaut entscheidet sie nicht):
* **„frühestens nach einer Laufzeit von zehn Jahren kündbar“ und die fünfjährige Frist:** Das Modell liest die zehn Jahre als frühesten Tag,
  an dem gekündigt werden darf; die Wirkung tritt fünf Jahre danach ein (`fruehesteWirkung`). Gegenlesart: Der Vertrag kann mit fünfjähriger
  Frist schon zum Ablauf des zehnten Jahres gekündigt werden (`fruehesteWirkungGegenlesart`). Die Ergebnisse unterscheiden sich um fünf Jahre
  (`lesarten_fuenf_jahre`).

Nicht modelliert: § 4 Abs 3 Satz 2 (Vertragsabschluss nur, wenn die Gemeinde den Beitrag auf Dauer aufbringen kann: eine Tatsache
ohne weitere Regel), § 6 Abs 1 lit a und b, Abs 2 und 3 (Sach- und Betriebsaufwand, Zuschüsse zu Instrumenten), § 13 Abs 1 lit a, c, e, f, g in
ihrem Inhalt (Eingaben), §§ 15, 16 (Ansuchen, Richtlinien), § 8 Abs 3 (Reihung nach Kriterien, die das Gesetz nicht nennt).

## Geltungsbeginn

1. April 2024 (§ 22 Abs 1); davor galt das Tiroler Musikschulgesetz LGBl Nr 44/1992, das nicht geprüft ist. Die Funktionen mit Stichtag
geben davor `none`. Gelesen: § 22.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Justiz, Vwgh, Vfgh, Lvwg; Norm ‚Musikschulgesetz 2024‘ und ‚Tiroler Musikschulgesetz‘): keine
tragenden Treffer (Vermerk in `TirMSchG/Schulgeld.lean`).

## Befunde

* **Die Gemeinde ersetzt 45 % des Personalaufwands, die Förderung für eigene Musikschulen geht höchstens bis 50 %
  (ausgewiesen: `gemeindeanteil_45`, `foerderung_hoechstens_50`).**
* **Auf die Förderung gibt es keinen Anspruch (§ 13 Abs 2): Der Ergebnistyp kennt nur ‚unzulässig‘ und ‚Ermessen‘; ohne gleiches Schulgeld ist sie
  unzulässig (`ohne_gleiches_schulgeld_unzulaessig`).**
-/

-- Modultabelle: §§ 4, 6, 12 bis 14 TMG 2024 (Gemeindevertrag, 45 % Personalersatz, Förderung bis 50 %) | `ohne_vertrag_keine_errichtung`, `ohne_gleiches_schulgeld_unzulaessig`

namespace AustrianLawLean.TirMSchG.Foerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-- Das Gesetz gilt seit dem 1. April 2024. -/
def inKraft (stichtag : Datum) : Bool := Datum.le ⟨2024, 4, 1⟩ stichtag

/-- § 6 Abs 1 lit c: Ersatz von 45 v.H. des Personalaufwands (Cent), ohne Rundungsvorschrift. Vor dem Inkrafttreten `none`. -/
def personalersatzCent (stichtag : Datum) (personalaufwandCent : Nat) : Option Rat :=
  if inKraft stichtag then some ((personalaufwandCent : Rat) * 45 / 100) else none

/-- Ausgewiesen: Auswertung der Definition. -/
theorem gemeindeanteil_45 (t : Datum) (h : inKraft t = true) (p : Nat) : personalersatzCent t p = some ((p : Rat) * 45 / 100) := by
  simp [personalersatzCent, h]

example : personalersatzCent ⟨2024, 3, 31⟩ 1000000 = none ∧ personalersatzCent ⟨2024, 4, 1⟩ 1000000 = some 450000 := by decide +kernel

/-- § 4 Abs 3 Satz 1: Errichtet wird nur nach dem Musikschulplan und bei Vorliegen des Vertrags. -/
def errichtungNichtAusgeschlossen (entsprichtMusikschulplan vertragVorhanden : Bool) : Bool :=
  entsprichtMusikschulplan && vertragVorhanden

theorem ohne_vertrag_keine_errichtung (p : Bool) : errichtungNichtAusgeschlossen p false = false := by
  simp [errichtungNichtAusgeschlossen]

example : errichtungNichtAusgeschlossen true true = true ∧ errichtungNichtAusgeschlossen false true = false := by decide

/-- § 4 Abs 4: eine Vertragsklausel zur Dauer und Kündigung ist zulässig, wenn der Vertrag auf unbestimmte Zeit geschlossen ist
    (`unbefristet`), die Mindestlaufzeit mindestens zehn Jahre, die Kündigungsfrist mindestens fünf Jahre beträgt und die Kündigung nur
    schriftlich mit Grund möglich ist. Laufzeit und Frist werden in Monaten eingegeben (120 und 60). -/
def klauselZulaessig (unbefristet : Bool) (mindestlaufzeitMonate fristMonate : Nat) (schriftlich mitGrund : Bool) : Bool :=
  unbefristet && 120 ≤ mindestlaufzeitMonate && 60 ≤ fristMonate && schriftlich && mitGrund

theorem klausel_braucht_zehn_und_fuenf (u : Bool) (l f : Nat) (s g : Bool) (h : klauselZulaessig u l f s g = true) :
    120 ≤ l ∧ 60 ≤ f := by
  unfold klauselZulaessig at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.1.2, h.1.1.2⟩

example : klauselZulaessig true 120 60 true true = true ∧ klauselZulaessig false 120 60 true true = false
    ∧ klauselZulaessig true 119 60 true true = false ∧ klauselZulaessig true 120 59 true true = false
    ∧ klauselZulaessig true 120 60 false true = false ∧ klauselZulaessig true 120 60 true false = false := by decide

/-- § 4 Abs 4, Lesart des Modells: frühestens zehn Jahre nach Vertragsschluss darf erklärt werden, die Wirkung tritt fünf Jahre später ein. -/
def fruehesteWirkung (abschluss : Datum) : Datum := (abschluss.plusJahre 10).plusJahre 5

/-- Gegenlesart: die Kündigung wirkt schon nach zehn Jahren (erklärt fünf Jahre vorher). -/
def fruehesteWirkungGegenlesart (abschluss : Datum) : Datum := abschluss.plusJahre 10

example : fruehesteWirkung ⟨2024, 4, 1⟩ = ⟨2039, 4, 1⟩ ∧ fruehesteWirkungGegenlesart ⟨2024, 4, 1⟩ = ⟨2034, 4, 1⟩ := by decide +kernel

/-- Der Unterschied der Lesarten am Beispiel eines Vertrags vom 1. April 2024: fünf Jahre. -/
theorem lesarten_fuenf_jahre : fruehesteWirkung ⟨2024, 4, 1⟩ = (fruehesteWirkungGegenlesart ⟨2024, 4, 1⟩).plusJahre 5 := by
  decide +kernel

/-! ## Förderung der Gemeindemusikschulen (§§ 12 bis 14) -/

/-- § 13 Abs 1 lit a bis g und Abs 3: die Förderungsvoraussetzungen als Tatsachen. -/
structure Voraussetzungen where
  /-- § 12: Empfänger ist eine Gemeinde als Träger der Musikschule. -/
  traegerGemeinde : Bool
  entsprichtPlan : Bool
  allgemeinZugaenglich : Bool
  personalVergleichbar : Bool
  gleichesSchulgeld : Bool
  fortbildungErmoeglicht : Bool
  aufsichtEingeraeumt : Bool
  pruefungEingeraeumt : Bool
  schriftlicherVertrag : Bool

def erfuellt (v : Voraussetzungen) : Bool :=
  v.traegerGemeinde && v.entsprichtPlan && v.allgemeinZugaenglich && v.personalVergleichbar && v.gleichesSchulgeld && v.fortbildungErmoeglicht
    && v.aufsichtEingeraeumt && v.pruefungEingeraeumt && v.schriftlicherVertrag

/-- Was die Voraussetzungen ergeben: unzulässig, oder zulässig im Ermessen (nie ein Anspruch, § 13 Abs 2). -/
inductive Foerderfaehigkeit where
  | unzulaessig
  | ermessen
  deriving DecidableEq, Repr

def foerderfaehigkeit (stichtag : Datum) (v : Voraussetzungen) : Option Foerderfaehigkeit :=
  if inKraft stichtag then some (if erfuellt v then .ermessen else .unzulaessig) else none

/-- Ohne gleiches Schulgeld wie an Landesmusikschulen ist die Förderung unzulässig (§ 13 Abs 1 lit d). -/
theorem ohne_gleiches_schulgeld_unzulaessig (t : Datum) (ht : inKraft t = true) (v : Voraussetzungen) (h : v.gleichesSchulgeld = false) :
    foerderfaehigkeit t v = some .unzulaessig := by
  simp [foerderfaehigkeit, erfuellt, ht, h]

example : foerderfaehigkeit ⟨2026, 12, 26⟩ ⟨true, true, true, true, true, true, true, true, true⟩ = some .ermessen
    ∧ foerderfaehigkeit ⟨2026, 12, 26⟩ ⟨true, true, true, true, false, true, true, true, true⟩ = some .unzulaessig
    ∧ foerderfaehigkeit ⟨2026, 12, 26⟩ ⟨true, true, true, true, true, true, true, true, false⟩ = some .unzulaessig
    ∧ foerderfaehigkeit ⟨2026, 12, 26⟩ ⟨false, true, true, true, true, true, true, true, true⟩ = some .unzulaessig
    ∧ foerderfaehigkeit ⟨2024, 3, 31⟩ ⟨true, true, true, true, true, true, true, true, true⟩ = none := by decide +kernel

/-- § 14: Die Förderung kann bis zu 50 v.H. des Personalaufwands betragen. Ein Betrag darüber ist ausgeschlossen; einer darunter
    ist nur nicht ausgeschlossen (Voraussetzungen und Ermessen: `foerderfaehigkeit`). -/
def foerderhoeheNichtAusgeschlossen (foerderungCent personalaufwandCent : Nat) : Bool := 2 * foerderungCent ≤ personalaufwandCent

/-- Ausgewiesen: Umformung der Definition. -/
theorem foerderung_hoechstens_50 (f p : Nat) : foerderhoeheNichtAusgeschlossen f p = true ↔ f * 100 ≤ p * 50 := by
  unfold foerderhoeheNichtAusgeschlossen
  simp only [decide_eq_true_eq]
  omega

example : foerderhoeheNichtAusgeschlossen 500000 1000000 = true ∧ foerderhoeheNichtAusgeschlossen 500001 1000000 = false := by
  decide

end AustrianLawLean.TirMSchG.Foerderung
