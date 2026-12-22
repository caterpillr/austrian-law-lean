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
/-- **Frage:** Ein österreichischer Staatsbürger aus Salzburg, geboren am 15. März 2010, mit Hauptwohnsitz in Salzburg, ist
nicht vom Wahlrecht ausgeschlossen. Ist er am 15. März 2026 zum Landtag wahlberechtigt?
    **Antwort:** Ja, er hat am Wahltag das 16. Lebensjahr vollendet (§ 20 Abs 1 LTWO 1998), nach der Lesart, dass das Jahr mit
Beginn des Geburtstags vollendet ist. Zum Wählen braucht er außerdem die Eintragung im Wählerverzeichnis (§ 21 Abs 1). -/
theorem frage_sbg_wahlalter_am_wahltag :
    wahlberechtigt { mustPerson with geburt := ⟨2010, 3, 15⟩ } ⟨2026, 3, 15⟩ = true := by decide

open AustrianLawLean.SbgLTWO AustrianLawLean.LTWO in
/-- **Frage:** Ein österreichischer Staatsbürger über 18 mit Hauptwohnsitz in Salzburg wurde von einem inländischen Gericht
wegen einer vorsätzlichen, von Amts wegen zu verfolgenden Tat rechtskräftig zu sechs Monaten und einem Tag unbedingter
Freiheitsstrafe verurteilt. Der Ausschluss besteht am Stichtag und am Wahltag, der Eintritt der Rechtsfolgen ist nicht ausgeschlossen, sie sind weder
erloschen noch nachgesehen. Ist er
wählbar?
    **Antwort:** Nein. Die Strafe übersteigt sechs Monate (§ 37 Abs 1 und Abs 2 Z 1 LTWO 1998). Wann der Ausschluss endet,
ist Tatsache im Modell. -/
theorem frage_sbg_sechs_monate_und_ein_tag :
    waehlbar (verurteiltPerson (strafe .unbedingt 6 1)) ⟨2026, 3, 15⟩ = .nein := by decide

open AustrianLawLean.SbgLTWO AustrianLawLean.LTWO in
/-- **Frage:** Derselbe Salzburger, aber acht Monate, davon ein Teil bedingt nachgesehen, nicht wegen Korruption. Ist er
wählbar?
    **Antwort:** Offen. § 37 nennt nur nicht bedingt und bedingt nachgesehene Freiheitsstrafen. -/
theorem frage_sbg_teilbedingt_offen :
    waehlbar (verurteiltPerson (strafe .teilbedingt 8)) ⟨2026, 3, 15⟩ = .offen := by decide

open AustrianLawLean.TirLTWO in
/-- **Frage:** Eine österreichische Staatsbürgerin über 18, nicht ausgeschlossen, lebt seit 24 Monaten in Deutschland; ihren
Hauptwohnsitz hatte sie vor dem Wegzug in Tirol, in Tirol hat sie keinen mehr. Ist sie zum Landtag wahlberechtigt, und
ist sie wählbar?
    **Antwort:** Ja, sie ist wahlberechtigt (§ 2 Abs 1 lit b TLWO 2017, höchstens zehn Jahre); zum Wählen aus dem Ausland
braucht sie auf Antrag die Eintragung in die Wählerevidenz für Wahlberechtigte im Ausland (§ 17 Abs 2, etwa: letzter
Hauptwohnsitz in Österreich, noch im Ausland). Nein, sie ist nicht wählbar (§ 3 verlangt den Hauptwohnsitz in Tirol). -/
theorem frage_tir_auslaender_wahlrecht_ohne_wahlbarkeit :
    wahlberechtigt (auslandPerson 24) ⟨2026, 3, 15⟩ = true ∧ waehlbar (auslandPerson 24) ⟨2026, 3, 15⟩ = .nein := by
  decide

open AustrianLawLean.KtnLWO in
/-- **Frage:** Ein österreichischer Staatsbürger über 16 ist nicht vom Wahlrecht ausgeschlossen; er zog vor dem Stichtag von
Kärnten nach Wien. Ist er zum Kärntner Landtag wahlberechtigt?
    **Antwort:** Nein, § 17 Abs 1 K-LTWO verlangt den Hauptwohnsitz in Kärnten und nennt keinen Auslandsfall (Lesart: die
Aufzählung ist abschließend). -/
theorem frage_ktn_wegzug_kein_wahlrecht :
    wahlberechtigt { mustPerson with hauptwohnsitzKaernten := false } ⟨2026, 3, 15⟩ = false := by decide

open AustrianLawLean.KtnLWO in
/-- **Frage:** Ein österreichischer Staatsbürger über 18 ohne Verurteilung zieht erst nach dem Stichtag, aber vor der Wahl
nach Kärnten. Ist er zum Kärntner Landtag wählbar?
    **Antwort:** Nein. Nach § 1 Abs 2 K-LTWO bestimmen sich die Voraussetzungen des Wahlrechts und der Wählbarkeit nach dem
Stichtag (das Alter nach dem Wahltag); am Stichtag hatte er keinen Hauptwohnsitz in Kärnten. Er kann bei dieser Wahl auch
nicht wählen. -/
theorem frage_ktn_zuzug_nach_stichtag :
    waehlbar { mustPerson with hauptwohnsitzKaernten := false } ⟨2026, 3, 15⟩ = .nein ∧
      wahlberechtigt { mustPerson with hauptwohnsitzKaernten := false } ⟨2026, 3, 15⟩ = false := by decide

/-! ## Landtagswahl: Wahlzahl und Hürde -/

open AustrianLawLean.LTWO in
/-- **Frage:** In einem Tiroler Wahlkreis mit 1 000 gültigen Stimmen und 3 Mandaten erreicht eine Partei 290 Stimmen. Erhält
sie im ersten Ermittlungsverfahren ein Mandat?
    **Antwort:** Ja. Die Tiroler Wahlzahl ist 286 (durch die um 0,5 vermehrte Zahl der Mandate geteilt, § 65 Abs 1 TLWO 2017).
Mit der Formel von Salzburg und Kärnten (334) erhielte sie in diesem Verfahren keines. -/
theorem frage_tirol_wahlzahl_ein_mandat :
    sitze 290 (wahlzahlTirol 1000 3) = some 1 ∧ sitze 290 (wahlzahlInJedemFall 1000 3) = some 0 := by decide

open AustrianLawLean.LTWO in
/-- **Frage:** Eine Partei erreicht genau fünf Prozent der gültigen Stimmen (100 von 2 000), kein Grundmandat. Erfüllt sie die
Prozenthürde für die Restmandatsverteilung?
    **Antwort:** Ja, die Hürde ist genommen (Kärnten § 82a Abs 1, Tirol § 68 Abs 3, Salzburg § 92). Ob die weiteren
Voraussetzungen, etwa gültige Wahlvorschläge, erfüllt sind, ist nicht geprüft. Bei 99 Stimmen wäre die Hürde nicht
genommen. -/
theorem frage_huerde_fuenf_prozent :
    huerdeErfuellt false 2000 100 = some true ∧ huerdeErfuellt false 2000 99 = some false := by decide

end AustrianLawLean.Fragen.Landtagswahl
