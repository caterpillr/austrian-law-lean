import AustrianLawLean.KrntWFG.Foerderung
import AustrianLawLean.KrntLWG.Alm

/-!
# Fragen: Förderungen in Kärnten (K-WFG, K-LWG)

Keine Rechtsauskunft. Siehe README.

Die Antworten gelten in der Fassung vom 30. Dezember 2026 und setzen die Annahmen der Module `KrntWFG/Foerderung` und `KrntLWG/Alm` voraus
(Beträge in Cent, Flächen in Quadratmetern, Wertungen wie dort beschrieben).
-/

namespace AustrianLawLean.Fragen.FoerderungKaernten

open AustrianLawLean.Grundlagen
open AustrianLawLean.KrntWFG
open AustrianLawLean.KrntLWG

/-- **Frage:** Der Kärntner Wirtschaftsförderungsfonds will Ihnen eine Einzelförderung von 800 000 Euro zusagen. Braucht er dafür
    die Zustimmung der Landesregierung?
    **Antwort:** Ja, vor der Zusage. Eine Einzelförderung über 750 000 Euro braucht die Zustimmung (§ 35 Abs 3 lit a K-WFG).
    Unabhängig vom Betrag ist sie auch bei Förderungen an ein Organmitglied des Fonds oder bei Befangenheit nötig. -/
theorem frage_zustimmung_800000 :
    zustimmungErforderlichAm ⟨2026, 12, 30⟩ .ja 80000000 .nein .nein = some .ja := by decide

/-- **Frage:** Ihre Fläche in Kärnten hat 4,9 Hektar Gesamtfläche und 2,9 Hektar Futterfläche. Ist sie eine Alm?
    **Antwort:** Nein, sie erreicht weder fünf Hektar Gesamtfläche noch drei Hektar Futterfläche (§ 6b Abs 3 Kärntner
    Landwirtschaftsgesetz). Reicht die Fläche, muss sie als landwirtschaftliche Kulturfläche auch wegen Entfernung, Höhenlage und
    kurzer Vegetationszeit zur Weide oder Mahd geeignet sein; das entscheidet der Einzelfall. -/
theorem frage_alm_zu_klein :
    almNachAm ⟨2026, 12, 30⟩ .ja .ja 49000 29000 = some .nein ∧
    almNachAm ⟨2026, 12, 30⟩ .ja .offen 50000 0 = some .offen := by decide

end AustrianLawLean.Fragen.FoerderungKaernten
