import AustrianLawLean.Grundlagen.Bienenfrist

/-!
# Oö. Bienenzuchtgesetz (OoeBZG): Anerkannte Belegstellen und Schutzgebiet (§ 12, § 13, § 14)

Fassung: RIS, Landesrecht Oberösterreich, Fassung vom 25. Dezember 2026, CC BY 4.0. Oö. Bienenzuchtgesetz (Gesetzesnummer
`10000194`, LGBl.Nr. 45/1983). Dokumentnummern: § 12 `LOO12002434`, § 13 `LOO12002435`, § 14 `LOO12002436`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 13 Abs 1:** „Das Gelände im Umkreis von vier Kilometern um eine anerkannte Belegstelle gilt als ihr Schutzgebiet.“
* **§ 13 Abs 2 lit. a:** „die im Schutzgebiet aufgestellten Wanderbienenstände nach Beendigung der Tracht unverzüglich zu
  entfernen sind“
* **§ 13 Abs 2 lit. c:** „Bienenvölker aus Heimbienenständen innerhalb des Schutzgebietes innerhalb eines Jahres aus dem
  Schutzgebiet zu verbringen oder alle zwei Jahre auf den Bienenstamm umzuweiseln sind, der auf der anerkannten Belegstelle
  gezüchtet wird“
* **§ 13 Abs 3:** „Jede nachträgliche Umweiselung von Bienenvölkern eines innerhalb des Schutzgebietes gelegenen
  Heimbienenstandes auf einen anderen Bienenstamm, ferner die Aufstellung neuer und die Erweiterung bestehender
  Heimbienenstände im Schutzgebiet bedürfen der Zustimmung des Halters der Belegstelle.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Belegstelle‘ und ‚Bienenzucht‘; Vwgh, Lvwg, Justiz, Vfgh): zu
Oberösterreich nichts gefunden. Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘: keine Entscheidung zum
Oö. Bienenzuchtgesetz gefunden.

**Annahmen (Lesarten):** (1) Eine Entfernung genau am Radius liegt im Schutzgebiet. (2) ‚Verbringen‘ und ‚umweiseln‘ sind
zwei Wege, der Halter wählt. (3) Ob das Ende der Jahresfrist auf einem freien Tag rückt, ist offen; die Frist läuft ab dem Tag,
an dem das Schutzgebiet entsteht (der Wortlaut nennt den Beginn nicht; **Lesart**). (4) Die Zustimmung des Halters kann durch
die Zulässigerklärung der Bezirksverwaltungsbehörde ersetzt werden, wenn die Reinzucht nicht beeinträchtigt wird.

## Geltungsbeginn

§§ 12 bis 14 gelten seit 1. September 1983. Die Fristrechnungen antworten für frühere Tage `none`; die übrigen Rechnungen haben
keinen Tag als Eingabe und beschreiben die Fassung vom 25. Dezember 2026. Fristrechnungen antworten erst für Tage ab 2000 (`Grundlagen.Bienenfrist`),
auch wenn die Bestimmung länger gilt.

## Nicht modelliert

Die Voraussetzungen und das Verfahren der Anerkennung (§ 12), die Bedingungen der Zustimmung, das Umweiseln auf Kosten des
Halters im Einzelnen, die Aufsicht (§ 13 Abs 4) und der Widerruf (§ 14 über `widerrufbar` hinaus, Kundmachung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 13, 14 Oö. Bienenzuchtgesetz (Schutzgebiete) | `ooe_schutzgebiet_vier_km`, `ooe_neuaufstellung_braucht_zustimmung`

namespace AustrianLawLean.OoeBZG.Zucht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Bienenfrist
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn. -/
def geltungsbeginn : Datum := ⟨1983, 9, 1⟩

/-- § 13 Abs 1: Liegt ein Ort `meter` von der anerkannten Belegstelle entfernt im Schutzgebiet? -/
def imSchutzgebiet (meter : Nat) : Bool := decide (meter ≤ 4000)

/-- § 13 Abs 2 lit. c: Wer für die Völker eines Heimbienenstandes im Schutzgebiet den Weg des Verbringens wählt (statt alle zwei
Jahre umzuweiseln), hat ein Jahr; `ja`, wenn am Tag `verbracht` rechtzeitig. -/
def verbringungRechtzeitig (beginn verbracht : Datum) : Option Wertung :=
  if le geltungsbeginn beginn then bisW (plusJahre beginn 1) verbracht else none

/-- § 13 Abs 2 lit. c: Ist die nächste Umweiselung (spätestens alle zwei Jahre) am Tag `umgeweiselt` rechtzeitig nach der
letzten am Tag `letzte`? -/
def umweiselungRechtzeitig (letzte umgeweiselt : Datum) : Option Wertung :=
  if le geltungsbeginn letzte then bisW (plusJahre letzte 2) umgeweiselt else none

/-- Handlungen im Schutzgebiet, die § 13 Abs 3 nennt. -/
inductive Handlung where
  | umweiselnAnderenStamm
  | neuAufstellen
  | erweitern
  deriving DecidableEq, Repr

/-- § 13 Abs 3: Zulässig mit der Zustimmung des Halters der Belegstelle oder, wenn sie verweigert oder an Bedingungen geknüpft
ist, mit der Zulässigerklärung der Bezirksverwaltungsbehörde. `reinzuchtUnberuehrt`: Wertung der Behörde. Ohne Zustimmung und ohne
Erklärung: unzulässig. -/
def zulaessig (imGebiet zustimmung erklaert : Bool) (_h : Handlung) : Bool := !imGebiet || zustimmung || erklaert

/-- § 13 Abs 3 Satz 4: Die Bezirksverwaltungsbehörde hat für zulässig zu erklären, wenn die Reinzucht nicht beeinträchtigt
wird. -/
def erklaerungSoll (reinzuchtBeeintraechtigt : Wertung) : Wertung := reinzuchtBeeintraechtigt.nicht

/-- § 13 Abs 2 lit. a: Ist ein Wanderbienenstand im Schutzgebiet nach Beendigung der Tracht unverzüglich zu entfernen? -/
def wanderstandEntfernenNachTracht (meter : Nat) : Bool := imSchutzgebiet meter

/-- § 13 Abs 2 lit. b: Ist ein neuer Wanderbienenstand wegen des Schutzgebiets unzulässig? `false` heißt nicht zulässig:
§§ 8 bis 11 gelten daneben. -/
def neuerWanderstandVerboten (meter : Nat) : Bool := imSchutzgebiet meter

/-- § 14: Die Anerkennung kann widerrufen werden, wenn die Voraussetzungen wegfallen oder der Halter wiederholt gegen
Bedingungen oder Auflagen verstößt. -/
def widerrufbar (voraussetzungenFehlen wiederholtVerstoss : Bool) : Bool := voraussetzungenFehlen || wiederholtVerstoss

/-- Vier Kilometer: 4 000 m liegen im Schutzgebiet, 4 001 m nicht; neue Wanderstände sind im Schutzgebiet verboten. -/
theorem ooe_schutzgebiet_vier_km :
    imSchutzgebiet 4000 = true ∧ imSchutzgebiet 4001 = false ∧
    neuerWanderstandVerboten 4000 = true ∧ neuerWanderstandVerboten 4001 = false := by decide

/-- § 13 Abs 2 lit. a: Nach der Tracht ist der Wanderstand bis 4 000 m zu entfernen, bei 4 001 m nicht. -/
theorem ooe_entfernen_nach_tracht :
    wanderstandEntfernenNachTracht 4000 = true ∧ wanderstandEntfernenNachTracht 4001 = false := by decide

/-- § 13 Abs 3: Im Schutzgebiet braucht jede genannte Handlung die Zustimmung oder die Erklärung (ausgewiesen: folgt
aus der Definition). -/
theorem ooe_neuaufstellung_braucht_zustimmung (h : Handlung) :
    zulaessig true false false h = false ∧ zulaessig true true false h = true ∧
    zulaessig true false true h = true ∧ zulaessig false false false h = true := ⟨rfl, rfl, rfl, rfl⟩

example : zulaessig true false false .neuAufstellen = false :=
  (ooe_neuaufstellung_braucht_zustimmung .neuAufstellen).1

/-- § 13 Abs 2 lit. c: Jahresfrist zum Verbringen, Zweijahresfrist zum Umweiseln. -/
theorem ooe_fristen_schutzgebiet :
    verbringungRechtzeitig ⟨2027, 4, 1⟩ ⟨2028, 4, 1⟩ = some .ja ∧
    verbringungRechtzeitig ⟨2027, 4, 1⟩ ⟨2028, 4, 4⟩ = some .nein ∧
    umweiselungRechtzeitig ⟨2027, 4, 1⟩ ⟨2029, 4, 3⟩ = some .offen ∧
    umweiselungRechtzeitig ⟨2027, 4, 1⟩ ⟨2029, 4, 4⟩ = some .nein := by decide +kernel

/-- § 14: jeder der beiden Gründe genügt. -/
theorem ooe_widerruf :
    widerrufbar true false = true ∧ widerrufbar false true = true ∧ widerrufbar false false = false ∧
    erklaerungSoll .ja = .nein ∧ erklaerungSoll .nein = .ja ∧ erklaerungSoll .offen = .offen := by decide

end AustrianLawLean.OoeBZG.Zucht
