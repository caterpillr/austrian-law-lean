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

/-- **Frage:** Ich habe in Vorarlberg ein Kalb, das am 1. Oktober 2026 geboren wurde. Zahle ich für den Stichtag 1. April 2027 einen Beitrag,
und wie ist es bei einem Kalb, das einen Tag später geboren ist?
    **Antwort:** Ja, 1,80 Euro: Das Kalb ist am Stichtag sechs Monate alt (§ 3 lit a der Tiergesundheitsfonds-Verordnung 2023, TGF-VO;
    Stichtag nach § 2 Abs 2). Ist es am 2. Oktober 2026 geboren, ist es am 1. April 2027 noch keine sechs Monate alt. Die Verordnung nennt
    dafür keinen Betrag; deshalb ist die Antwort offen und nicht „nein“. -/
theorem frage_kalb_halbes_jahr :
    beitragFuer .rind ⟨2026, 10, 1⟩ (beitragsStichtag 2027) = some 180 ∧
    beitragFuer .rind ⟨2026, 10, 2⟩ (beitragsStichtag 2027) = none := by
  decide

/-- **Frage:** Ich halte in Vorarlberg zehn Schafe, alle älter als ein Jahr. Zahle ich einen Beitrag, wenn die Summe nicht über fünf Euro liegt?
    **Antwort:** Nein, Sie zahlen keinen Beitrag. Zehn Schafe zu je 50 Cent ergeben 500 Cent, also genau fünf Euro; nach § 10 Abs 4 des
    Tiergesundheitsfondsgesetzes entfällt die Pflicht, wenn die Summe diesen Betrag nicht überschreitet. Mit elf Schafen zahlen Sie
    den Beitrag. -/
theorem frage_zehn_schafe :
    entfaelltBagatell ⟨2027, 4, 1⟩ (beitragssummeCent [(.schaf, 10)]) = some true ∧
    entfaelltBagatell ⟨2027, 4, 1⟩ (beitragssummeCent [(.schaf, 11)]) = some false := by
  decide

/-- **Frage:** Ein Tier aus meinem Bestand in Vorarlberg ist gestorben, und die Bezirkshauptmannschaft hat die Voraussetzungen geprüft.
Bekomme ich eine Entschädigung, wenn die sechs Voraussetzungen des § 13 Abs 1 vorliegen?
    **Antwort:** Offen. Die sechs Voraussetzungen sind notwendig, aber nicht allein ausreichend. Hinzu kommen das Mindestalter (TGF-VO § 4),
    die Zustimmung zu Gesundheitsmaßnahmen (TGF-VO § 5) und die Mittel des Fonds. Die Höhe ist 75 % des Tierwertes abzüglich des
    Fleischwertes (§ 13 Abs 4). Das Modell sagt `ja`, wenn die sechs Voraussetzungen feststehen, und `nein`, wenn eine fehlt; es
    beurteilt den Anspruch nicht. -/
theorem frage_alle_voraussetzungen :
    voraussetzungenAbs1 .ja .ja .ja .ja .ja .ja = .ja ∧
    voraussetzungenAbs1 .ja .ja .ja .nein .ja .ja = .nein ∧
    voraussetzungenAbs1 .ja .ja .ja .offen .ja .ja = .offen := by
  decide

end AustrianLawLean.Fragen.Tiergesundheitsfonds
