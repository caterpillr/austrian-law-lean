import AustrianLawLean.KohleAbgG.AbgabeAllaussagen

/-!
# Fragen: Kohleabgabe (Abgabe je Menge, 50-Euro-Grenze)

Beispielfragen an `KohleAbgG.AbgabeAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand: geltende Fassung vom
7. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kohleabgabe

open Energieabgaben.Gemeinsam
open KohleAbgG.Abgabe
open KohleAbgG.AbgabeAllaussagen

/-- **Frage:** Ich bekomme im Monat nur 900 kg Kohle geliefert. Muss die Abgabe dafür entrichtet werden?
    **Antwort:** Nein, soweit die Grenze je Kalendermonat gelesen wird (Lesart, `KohleAbgG.Abgabe`, Annahme 4): 900 kg sind 45 Euro, und Beträge
    unter 50 Euro sind nicht zu entrichten (§ 6 Abs 1 Satz 2 KohleAbgG). Ab 1 000 kg im Monat ist der volle Betrag zu entrichten. Ob der
    Jahresausgleich (§ 6 Abs 2) den Betrag wieder erfasst, sagt der Wortlaut nicht (offen). -/
theorem frage_neunhundert_kilo :
    inCentGerundet (abgabe 900) = 4500 ∧ zuEntrichten (inCentGerundet (abgabe 900)) = 0 ∧
    zuEntrichten (inCentGerundet (abgabe 1000)) = 5000 := by
  decide

/-- **Frage:** Wird bei der Kohleabgabe je Lieferung auf Cent gerundet, sodass es auf die Aufteilung ankommt?
    **Antwort:** Nein. 0,05 Euro je kg sind genau 5 Cent je kg; die Abgabe ist für jede Menge `5 * kg` Cent, auch wenn sie auf mehrere Lieferungen
    verteilt wird (Satz `KohleAbgG.AbgabeAllaussagen.abgabe_add`). Anders ist es bei Sätzen mit Bruchteilen eines Cents. -/
theorem frage_rundung_aufteilung :
    inCentGerundet (abgabe (700 + 300)) = inCentGerundet (abgabe 700) + inCentGerundet (abgabe 300) := by
  decide

/-- **Frage:** Kann ich die Grenze nutzen, indem ich über das Jahr jeden Monat knapp unter 1 000 kg abnehme?
    **Antwort:** Offen. Nach der Lesart je Kalendermonat wäre in jedem Monat mit 999 kg nichts zu entrichten, im Jahr 11 988 kg; ob der
    Ausgleich zum letzten Fälligkeitstag (§ 6 Abs 2) diese Beträge erfasst, regelt der Wortlaut nicht (`Abgabe`, Befund zur Bagatellgrenze). -/
theorem frage_jahr_knapp_unter_grenze :
    12 * 999 = 11988 ∧ zuEntrichten (inCentGerundet (abgabe 999)) = 0 := by
  decide

end AustrianLawLean.Fragen.Kohleabgabe
