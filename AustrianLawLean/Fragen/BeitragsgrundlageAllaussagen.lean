import AustrianLawLean.ASVG.BeitragsgrundlageAllaussagen

/-!
# Fragen: Höchstbeitragsgrundlage und Beiträge (ASVG)

Beispielfragen an `ASVG.BeitragsgrundlageAllaussagen`. Die Antworten gelten im Modell (Lesarten im Dateikopf des Moduls; die
Aufwertungszahlen ab 2028 sind nicht kundgemacht; für 2027 sind es 1,046, BGBl. II Nr. 386/2026). Keine Rechtsauskunft. Siehe README.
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
    Summe der Beitragsgrundlagen beträgt hier 10 000 Euro. Verteilen Sie dagegen 6 000 Euro auf zwei Jobs (hier 4 000 und 2 000 Euro), ändert sich nichts gegenüber
    einem Job mit 6 000 Euro (im Modell, am Beispiel; allgemein `zwei_jobs_gleich_unter_grenze` im Modul; eine spätere Beitragserstattung ist nicht modelliert). -/
theorem frage_zwei_jobs :
    summeBeitragsgrundlagen hbgTag2026 [⟨500000, 0⟩, ⟨500000, 0⟩] = 1000000 ∧
    summeBeitragsgrundlagen hbgTag2026 [⟨400000, 0⟩, ⟨200000, 0⟩] = beitragsgrundlageMonat hbgTag2026 ⟨600000, 0⟩ := by
  decide

/-- **Frage:** Ist die Höchstbeitragsgrundlage 2027 höher als 2026?
    **Antwort:** Ja. Es sind 247 statt 231 Euro je Kalendertag (BGBl. II Nr. 386/2026, Aufwertungszahl 1,046). Ein Sinken wäre nur bei einer
    Aufwertungszahl bis 0,976 möglich gewesen (`hbg2027_unter_231_gdw`). -/
theorem frage_hbg_2027_hoeher :
    hbgTag2027 = 24700 ∧ hbgTag2026 < hbgTag2027 ∧ ∀ az, hbg2027Euro az < 231 ↔ az ≤ 976 :=
  ⟨by decide, by decide, hbg2027_unter_231_gdw⟩

end AustrianLawLean.Fragen.BeitragsgrundlageAllaussagen
