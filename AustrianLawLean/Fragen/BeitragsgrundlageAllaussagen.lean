import AustrianLawLean.ASVG.BeitragsgrundlageAllaussagen

/-!
# Fragen: Höchstbeitragsgrundlage und Beiträge (ASVG)

Beispielfragen an `ASVG.BeitragsgrundlageAllaussagen`. Die Antworten gelten im Modell (Lesarten im Dateikopf des Moduls; die
Aufwertungszahlen 2027 und später sind nicht kundgemacht). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BeitragsgrundlageAllaussagen

open AustrianLawLean.ASVG.Beitragsgrundlage
open AustrianLawLean.ASVG.BeitragsgrundlageAllaussagen

/-- **Frage:** Ich verdiene 8 000 Euro im Monat bei einem Dienstgeber (2026, laufendes Entgelt). Zahle ich mehr Pensionsversicherung
    als jemand mit 6 930 Euro?
    **Antwort:** Nein. Über der monatlichen Höchstbeitragsgrundlage (30 mal 231 Euro, § 45 Abs 1 und § 108 Abs 3 ASVG, Höchstbeitragsgrundlage 2026) ist die Beitragsgrundlage
    gedeckelt; Ihr Anteil beträgt wie bei 6 930 Euro 710,32 Euro (10,25 %, auf Cent abgerundet; Lesart). -/
theorem frage_hoechstbeitrag :
    beitrag (beitragsgrundlageMonat hbgTag2026 ⟨800000, 0⟩) pvDn = 71032 ∧
    beitrag (beitragsgrundlageMonat hbgTag2026 ⟨693000, 0⟩) pvDn = 71032 := by
  decide

/-- **Frage:** Ich habe zwei Jobs mit je 5 000 Euro im Monat (2026). Bleibt die Grundlage bei 6 930 Euro?
    **Antwort:** Nein. Die Höchstbeitragsgrundlage gilt in jedem einzelnen Beschäftigungsverhältnis (§ 45 Abs 2 Satz 1 ASVG); die
    Summe der Beitragsgrundlagen beträgt hier 10 000 Euro. Verteilen Sie dagegen 6 000 Euro auf zwei Jobs, ändert sich nichts gegenüber
    einem Job mit 6 000 Euro (im Modell; eine spätere Beitragserstattung ist nicht modelliert). -/
theorem frage_zwei_jobs :
    summeBeitragsgrundlagen hbgTag2026 [⟨500000, 0⟩, ⟨500000, 0⟩] = 1000000 ∧
    summeBeitragsgrundlagen hbgTag2026 [⟨400000, 0⟩, ⟨200000, 0⟩] = beitragsgrundlageMonat hbgTag2026 ⟨600000, 0⟩ := by
  decide

/-- **Frage:** Kann die Höchstbeitragsgrundlage 2027 niedriger sein als die von 2026 (231 Euro)?
    **Antwort:** Ja, aber nur, wenn die Aufwertungszahl 2027 höchstens 0,976 beträgt (Zuschlag von 5 Euro, § 108 Abs 3 ASVG ab
    1. Jänner 2027). Bei 0,977 sind es wieder 231 Euro. Die Zahl für 2027 ist nicht kundgemacht. -/
theorem frage_hbg_2027_sinkt :
    hbg2027Euro 976 = 230 ∧ hbg2027Euro 977 = 231 := by
  decide

end AustrianLawLean.Fragen.BeitragsgrundlageAllaussagen
