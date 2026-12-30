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

/-- **Frage:** Der Kärntner Wirtschaftsförderungsfonds möchte mir am 30. Dezember 2026 eine Einzelförderung von 800 000 Euro zusagen.
    Braucht er dafür die Zustimmung der Landesregierung?
    **Antwort:** Ja, vor der Zusage. Eine Einzelförderung mit einem Betrag über 750 000 Euro braucht die Zustimmung (§ 35 Abs 3 lit a K-WFG). -/
theorem frage_zustimmung_800000 :
    zustimmungErforderlichAm ⟨2026, 12, 30⟩ .ja 80000000 .nein .nein = some .ja := by decide

/-- **Frage:** Der Kärntner Wirtschaftsförderungsfonds möchte mir eine Einzelförderung von genau 750 000 Euro zusagen, ohne Förderung an ein Organmitglied und ohne
    Befangenheitsgrund. Braucht er die Zustimmung der Landesregierung?
    **Antwort:** Nein, nicht nach Buchstabe a. Die Schwelle ist überschritten, wenn der Betrag über 750 000 Euro liegt (§ 35 Abs 3 lit a K-WFG). -/
theorem frage_zustimmung_750000 :
    zustimmungErforderlichAm ⟨2026, 12, 30⟩ .ja 75000000 .nein .nein = some .nein := by decide

/-- **Frage:** Meine Fläche in Kärnten hat 4,9 Hektar Gesamtfläche und 2,9 Hektar Futterfläche. Ist sie eine Alm im Sinne des
    Landwirtschaftsgesetzes?
    **Antwort:** Nein. Die Fläche erreicht weder fünf Hektar Gesamtfläche noch drei Hektar Futterfläche (§ 6b Abs 3 K-LWG). -/
theorem frage_alm_zu_klein :
    almNachAm ⟨2026, 12, 30⟩ .ja .ja 49000 29000 = some .nein := by decide

/-- **Frage:** Meine landwirtschaftliche Kulturfläche in Kärnten hat fünf Hektar. Ist sie damit eine Alm im Sinne des
    Landwirtschaftsgesetzes?
    **Antwort:** Das ist offen. Die Fläche reicht; dazu muss sie sich aber wegen Entfernung, Höhenlage und der durch das Klima
    verkürzten Vegetationsperioden zur Weide oder zur Mahd eignen, und das entscheidet der Einzelfall (§ 6b Abs 3 K-LWG). -/
theorem frage_alm_eignung_offen :
    almNachAm ⟨2026, 12, 30⟩ .ja .offen 50000 0 = some .offen := by decide

end AustrianLawLean.Fragen.FoerderungKaernten
