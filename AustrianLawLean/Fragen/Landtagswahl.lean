import AustrianLawLean.SbgLTWO.Wahlrecht
import AustrianLawLean.TirLTWO.Wahlrecht
import AustrianLawLean.KtnLWO.Wahlrecht
import AustrianLawLean.LTWO.Mandate

/-!
# Fragen: Landtagswahl in Salzburg, Tirol und Kärnten

Beispielfragen an die Module von `SbgLTWO`, `TirLTWO`, `KtnLWO` und `LTWO`. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landtagswahl

/-! ## Landtagswahl: Wahlrecht und Wählbarkeit -/

open AustrianLawLean.SbgLTWO in
/-- **Frage:** Ein österreichischer Staatsbürger aus Salzburg, geboren am 15. März 2010, mit Hauptwohnsitz in Salzburg. Darf er
am 15. März 2026 bei der Landtagswahl wählen?
    **Antwort:** Ja, er hat am Wahltag das 16. Lebensjahr vollendet (§ 20 Abs 1 LTWO 1998). Das gilt nur im Modell mit
    Vollendung am Geburtstag, nicht am Tag davor. -/
theorem frage_sbg_wahlalter_am_wahltag :
    wahlberechtigt { mustPerson with geburt := ⟨2010, 3, 15⟩ } ⟨2026, 3, 15⟩ = true := by decide

open AustrianLawLean.SbgLTWO in
/-- **Frage:** Ein Salzburger wurde zu sieben Monaten unbedingter Freiheitsstrafe verurteilt. Die Sechs-Monats-Frist läuft noch.
Ist er am Wahltag wählbar?
    **Antwort:** Nein, eine nicht bedingte Strafe von mehr als sechs Monaten schließt von der Wählbarkeit aus (§ 37 Abs 1
LTWO 1998), solange die Frist noch läuft. Nach sechs Monaten (Tatsache) ist er wieder wählbar. -/
theorem frage_sbg_sieben_monate_nicht_waehlbar :
    waehlbar (verurteiltPerson (.unbedingt 7)) ⟨2026, 3, 15⟩ = false := by decide

open AustrianLawLean.TirLTWO in
/-- **Frage:** Eine Tirolerin lebt seit 24 Monaten in Deutschland; ihren Hauptwohnsitz in Tirol hatte sie vor dem Wegzug. Darf
sie bei der Landtagswahl wählen, und darf sie sich aufstellen lassen?
    **Antwort:** Ja, sie darf wählen (§ 2 Abs 1 lit b TLWO 2017, bis zehn Jahre); nein, sie ist nicht wählbar (§ 3 verlangt
den Hauptwohnsitz in Tirol). -/
theorem frage_tir_auslaender_wahlrecht_ohne_wahlbarkeit :
    wahlberechtigt (auslandPerson 24) ⟨2026, 3, 15⟩ = true ∧ waehlbar (auslandPerson 24) ⟨2026, 3, 15⟩ = false := by
  decide

open AustrianLawLean.KtnLWO in
/-- **Frage:** Ein Kärntner hat am Stichtag seinen Hauptwohnsitz in Wien (er zog vor dem Stichtag weg). Darf er bei der
Kärntner Landtagswahl wählen?
    **Antwort:** Nein, der Wortlaut des § 17 Abs 1 K-LTWO verlangt einen Hauptwohnsitz in Kärnten; einen Auslandsfall nennt
§ 17 nicht. Ob eine andere Vorschrift das ändert, ist nicht gelesen. -/
theorem frage_ktn_wegzug_kein_wahlrecht :
    wahlberechtigt { mustPerson with hauptwohnsitzKaernten := false } ⟨2026, 3, 15⟩ = false := by decide

/-! ## Landtagswahl: Wahlzahl und Hürde -/

open AustrianLawLean.LTWO in
/-- **Frage:** In einem Tiroler Wahlkreis mit 1 000 gültigen Stimmen und 3 Mandaten erreicht eine Partei 290 Stimmen. Erhält
sie ein Mandat?
    **Antwort:** Ja. Die Tiroler Wahlzahl ist 286 (durch die um 0,5 vermehrte Zahl der Mandate geteilt, § 65 Abs 1 TLWO 2017).
Mit der Salzburger und Kärntner Formel (334) erhielte die Partei kein Mandat. -/
theorem frage_tirol_wahlzahl_ein_mandat :
    sitze 290 (wahlzahlTirol 1000 3) = 1 ∧ sitze 290 (wahlzahlInJedemFall 1000 3) = 0 := by decide

open AustrianLawLean.LTWO in
/-- **Frage:** Eine Partei erreicht genau fünf Prozent der gültigen Stimmen (100 von 2 000), kein Grundmandat. Erfüllt sie die
Hürde für die Restmandatsverteilung?
    **Antwort:** Ja, die Hürde ist genommen (Kärnten § 82a Abs 1, Tirol § 68 Abs 3). Ob die weiteren Voraussetzungen, etwa
gültige Wahlvorschläge, erfüllt sind, ist nicht geprüft. Bei 99 Stimmen wäre die Hürde nicht genommen. -/
theorem frage_huerde_fuenf_prozent :
    huerdeErfuellt false 2000 100 = true := by decide

end AustrianLawLean.Fragen.Landtagswahl
