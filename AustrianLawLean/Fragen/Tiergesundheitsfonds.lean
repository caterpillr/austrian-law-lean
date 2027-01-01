import AustrianLawLean.TGFG.Tiergesundheitsfonds
import AustrianLawLean.TGFVO.TGFVO

/-!
# Fragen: Tiergesundheitsfonds in Vorarlberg

Beispielfragen an die Module `TGFVO.TGFVO` (Tiergesundheitsfonds-Verordnung 2023) und `TGFG.Tiergesundheitsfonds`
(Tiergesundheitsfondsgesetz). Die Antworten gelten im Modell, Fassung vom 2. Jänner 2027 (Geltung der Verordnung seit 1. Jänner 2023).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Tiergesundheitsfonds

open AustrianLawLean.Grundlagen AustrianLawLean.TGFVO AustrianLawLean.TGFG

/-- **Frage:** Ich habe in Vorarlberg ein Kalb, das am 1. Jänner 2026 geboren wurde. Muss ich für es einen Beitrag an den
Tiergesundheitsfonds zahlen, wenn am 1. Juni 2026 gezählt wird (fünf Monate alt), und wie ist es am 1. Juli 2026 (sechs Monate)?
    **Antwort:** Offen für den 1. Juni: Nach § 3 lit a der Tiergesundheitsfonds-Verordnung 2023 (TGF-VO) beträgt der Beitrag für Rinder
    „ab einem halben Jahr“ 1,80 Euro. Für jüngere Rinder nennt die Verordnung keinen Betrag: Ob sie beitragsfrei sind, sagt der Text
    nicht, das Modell antwortet deshalb nicht mit „nein“. Am 1. Juli, wenn das Kalb sechs Monate alt ist, ist der Beitrag 1,80 Euro. -/
theorem frage_kalb_unter_halbem_jahr :
    beitragFuer .rind ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = none ∧ beitragFuer .rind ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩ = some 180 := by
  decide

/-- **Frage:** Ich halte in Vorarlberg zehn Schafe, alle älter als ein Jahr. Zahle ich einen Beitrag, wenn die Summe nicht über fünf Euro liegt?
    **Antwort:** Ja, die Beitragspflicht entfällt. Zehn Schafe zu je 50 Cent ergeben 500 Cent, also genau fünf Euro; nach § 10 Abs 4
    des Tiergesundheitsfondsgesetzes entfällt die Pflicht, wenn die Summe diesen Betrag nicht überschreitet. Mit elf Schafen zahlt man
    den Beitrag. -/
theorem frage_zehn_schafe :
    entfaelltBagatell ⟨2027, 4, 1⟩ (beitragssummeCent [(.schaf, 10)]) = some true ∧
    entfaelltBagatell ⟨2027, 4, 1⟩ (beitragssummeCent [(.schaf, 11)]) = some false := by
  decide

/-- **Frage:** Ein Tier aus meinem Bestand in Vorarlberg ist gestorben, und die Bezirkshauptmannschaft hat die Voraussetzungen geprüft. Bekomme ich eine
Entschädigung, wenn alle sechs Voraussetzungen des § 13 Abs 1 vorliegen?
    **Antwort:** Ja, dem Grunde nach (§ 13 Abs 1 und 5: Rechtsanspruch im Ausmaß des Abs 4). Liegt auch nur eine Voraussetzung nicht vor,
    ist es nein; ist eine offen, bleibt es offen. Die Höhe nennt das Modell nur, wenn keine anderen Mittel (Land, Bund, EU) fließen und
    die Mittel des Fonds ausreichen; sonst bleibt sie offen. -/
theorem frage_alle_voraussetzungen :
    voraussetzungenAbs1 .ja .ja .ja .ja .ja .ja = .ja ∧
    voraussetzungenAbs1 .ja .ja .ja .nein .ja .ja = .nein ∧
    voraussetzungenAbs1 .ja .ja .ja .offen .ja .ja = .offen := by
  decide

end AustrianLawLean.Fragen.Tiergesundheitsfonds
