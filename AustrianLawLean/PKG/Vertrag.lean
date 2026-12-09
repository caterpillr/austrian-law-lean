import AustrianLawLean.PKG.Ertrag

/-!
# Pensionskassenvertrag: Inhalt, Verbesserungsauftrag und Nichtigkeit (§ 15 PKG)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. Pensionskassengesetz (PKG, Gesetzesnummer 10007055, unmittelbar anwendbares
Bundesgesetz) § 15 (`NOR40139479`, ab 1. Jänner 2013; in den Fassungen vom 2. Jänner 2027 und 2. Jänner 2028 gleich, mit `--datum` geprüft).

Zitate:
* **§ 15 Abs 1 Satz 1 PKG:** „Der Pensionskassenvertrag ist zwischen der Pensionskasse und dem beitretenden Arbeitgeber abzuschließen.“
* **§ 15 Abs 3 Z 7 PKG:** „der allfällige Ausschluss der Leistung des Mindestertrages durch die Pensionskasse“ (einer der Inhalte, die der Pensionskassenvertrag „insbesondere zu enthalten“ hat).
* **§ 15 Abs 4 PKG:** „Entspricht ein Pensionskassenvertrag nicht den Vorschriften dieses Bundesgesetzes oder den Vorschriften des § 3 des Betriebspensionsgesetzes, so hat die FMA die Pensionskasse mit der Verbesserung des Vertrages zu beauftragen; kommt die Pensionskasse diesem Auftrag binnen längstens sechs Monaten nicht nach, so ist der Pensionskassenvertrag nichtig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "PKG §15" --gericht Justiz` (3 Treffer, gelesen); `--gericht Vwgh` zu `"PKG §2"` (1 Treffer, VwGH 2009/17/0024, gelesen; der Rechtssatz nennt § 15 Abs 4).
* **VwGH 2009/17/0024 (8. 9. 2009, ECLI:AT:VWGH:2009:2009170024.X01):** Der Rechtssatz endet mit „Daraus folgt aber, dass der Auffassung, wonach ein Pensionskassenvertrag, der eine Kapitalgarantie enthält, verbessert werden muss, nicht entgegengetreten werden kann.“ Das Modell lässt deshalb einen Vertrag mit einer anderen Garantie als der Mindestertragsgarantie nicht den Vorschriften des PKG entsprechen (`PKG.Ertrag.zusageZulaessig`), womit § 15 Abs 4 greift (`kapitalgarantie_fuehrt_zur_nichtigkeit`).
* **OGH RS0121810 (9 ObA 18/06x u. a., 25. 11. 2014, ECLI:AT:OGH0002:2007:RS0121810):** „Pensionskassenverträge sind wie ein Gesetz objektiv auszulegen.“ Das Modell wertet Verträge nicht aus; der Satz zeigt, dass der Vertragstext, nicht der Wille der Parteien, maßgeblich ist.
* **OLG Wien RW0000373 (10 Ra 96/06w, 25. 10. 2006):** „Gegenüber der Pensionskasse ist der Pensionskassenvertrag die ausschließliche Grundlage der Ansprüche des Anwartschafts- und Leistungsberechtigten.“ (Hinweis, kein Gesetzessatz.)

## Befunde

* **Sechs Monate bis zur Nichtigkeit (`nichtigkeit_grenze`):** Hat die FMA den Auftrag zur Verbesserung am 15. Jänner 2027 erteilt, ist der Vertrag am 15. Juli 2027 (Tag gleicher Benennung, Annahme) noch nicht nichtig, am 16. Juli 2027 schon, wenn nicht verbessert wurde; wurde bis 15. Juli 2027 verbessert, ist er es nie.
* **Kapitalgarantie (`kapitalgarantie_fuehrt_zur_nichtigkeit`):** Ein Vertrag mit einer Kapitalgarantie entspricht nicht dem PKG (VwGH 2009/17/0024); hat die FMA den Auftrag erteilt und wird der Vertrag nicht binnen sechs Monaten verbessert, ist er nichtig. Ob die FMA den Auftrag erteilt hat, ist Parameter; ein Vertrag, der nicht entspricht, ist bis zum Auftrag nicht nichtig.

**Annahmen:** „Binnen längstens sechs Monaten“ rechnet das Modell mit der Monatsklemmregel (`Grundlagen.Datum.plusMonate`; § 902 Abs 2 ABGB, das PKG ordnet keine Fristrechnung an). Ob ein Vertrag den Vorschriften „entspricht“, ist ein Parameter (`entspricht`); das Modell prüft es nur für die Zusage (`PKG.Ertrag.zusageZulaessig`). Ob § 3 BPG (Betriebspensionsgesetz) eingehalten ist, ist nicht modelliert.

## Nicht modelliert

* Der übrige Inhalt des Pensionskassenvertrags (Abs 3 Z 1 bis 18, etwa Beiträge, Anpassung, Kosten, Voraussetzungen der Kündigung), die Mustervereinbarung (Abs 3a), die Verträge mit Gebietskörperschaften (§ 15b) und die Einbeziehung von Organen und Arbeitgebern (§ 15a).
* Das Betriebspensionsgesetz (BPG) ist im Repository nicht modelliert; die Beziehung zwischen Pensionskassenvertrag und Betriebsvereinbarung nach § 3 BPG ist daher nicht abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PKG.Vertrag

open Grundlagen

/-- Der Stand eines Pensionskassenvertrags nach § 15 Abs 4. -/
inductive Stand where
  /-- Er entspricht den Vorschriften. -/
  | entspricht
  /-- Er entspricht nicht, die FMA hat noch keinen Verbesserungsauftrag erteilt. -/
  | keinAuftragBisher
  /-- Der Verbesserungsauftrag läuft (die sechs Monate sind noch nicht vorbei). -/
  | verbesserungLaeuft
  /-- Der Vertrag wurde binnen der Frist verbessert. -/
  | verbessert
  /-- Der Auftrag wurde nicht binnen sechs Monaten erfüllt: der Vertrag ist nichtig. -/
  | nichtig
  deriving DecidableEq, Repr

/-- § 15 Abs 4: Wie steht der Vertrag am Tag `heute`? `auftrag` ist der Tag des Verbesserungsauftrags der FMA
    (`none`: nicht erteilt), `verbessertAm` der Tag der Verbesserung (`none`: nicht verbessert). Die Frist
    („binnen längstens sechs Monaten“) endet am Tag gleicher Benennung sechs Monate nach dem Auftrag
    (`plusMonate 6`, Annahme). -/
def stand (entspricht : Bool) (auftrag verbessertAm : Option Datum) (heute : Datum) : Stand :=
  if entspricht then .entspricht
  else match auftrag with
    | none => .keinAuftragBisher
    | some a =>
      let fristEnde := Datum.plusMonate a 6
      match verbessertAm with
      | some v => if Datum.le v fristEnde then .verbessert else .nichtig
      | none => if Datum.le heute fristEnde then .verbesserungLaeuft else .nichtig

/-- Grenze beidseitig: Auftrag am 15. Jänner 2027, nicht verbessert: am 15. Juli 2027 läuft die Frist noch, am
    16. Juli 2027 ist der Vertrag nichtig; verbessert am 15. Juli 2027 ist er verbessert, am 16. Juli 2027 nichtig. -/
theorem nichtigkeit_grenze :
    stand false (some ⟨2027, 1, 15⟩) none ⟨2027, 7, 15⟩ = .verbesserungLaeuft ∧
    stand false (some ⟨2027, 1, 15⟩) none ⟨2027, 7, 16⟩ = .nichtig ∧
    stand false (some ⟨2027, 1, 15⟩) (some ⟨2027, 7, 15⟩) ⟨2027, 7, 16⟩ = .verbessert ∧
    stand false (some ⟨2027, 1, 15⟩) (some ⟨2027, 7, 16⟩) ⟨2027, 7, 16⟩ = .nichtig := by decide

/-- Alle Ausgänge: entspricht, kein Auftrag, Auftrag läuft, verbessert, nichtig. -/
theorem stand_ausgaenge :
    stand true none none ⟨2027, 1, 1⟩ = .entspricht ∧ stand false none none ⟨2027, 1, 1⟩ = .keinAuftragBisher ∧
    stand false (some ⟨2027, 1, 15⟩) none ⟨2027, 2, 1⟩ = .verbesserungLaeuft ∧
    stand false (some ⟨2027, 1, 15⟩) (some ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩ = .verbessert ∧
    stand false (some ⟨2027, 1, 15⟩) none ⟨2028, 1, 1⟩ = .nichtig := by decide

/-- Ohne Verbesserungsauftrag der FMA ist ein Vertrag, der nicht entspricht, nie nichtig (§ 15 Abs 4 knüpft die
    Nichtigkeit an den Auftrag). -/
theorem ohne_auftrag_nie_nichtig (heute : Datum) (v : Option Datum) :
    stand false none v heute ≠ .nichtig := by
  simp [stand]

/-- Der Vertrag mit einer Kapitalgarantie (VwGH 2009/17/0024) entspricht nicht dem PKG; verbessert er sich nicht
    binnen sechs Monaten nach dem Auftrag, ist er nichtig. -/
theorem kapitalgarantie_fuehrt_zur_nichtigkeit :
    Ertrag.zusageZulaessig .andereGarantie = false ∧
    stand (Ertrag.zusageZulaessig .andereGarantie) (some ⟨2027, 1, 15⟩) none ⟨2027, 7, 16⟩ = .nichtig ∧
    stand (Ertrag.zusageZulaessig .mitMindestertragsgarantie) none none ⟨2027, 7, 16⟩ = .entspricht := by decide

end AustrianLawLean.PKG.Vertrag
