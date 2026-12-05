import AustrianLawLean.SHGG.Bezugsberechtigung
import AustrianLawLean.SHGG.Hoechstsaetze
import AustrianLawLean.WMG.Mindeststandards
import AustrianLawLean.WMG.Anrechnung
import AustrianLawLean.WWBG.Wohnbeihilfe

/-!
# Fragen: Sozialhilfe und Wohnbeihilfe

Beispielfragen an die Module von AP 37. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sozialhilfe

/-! ## Wer bekommt Sozialhilfe? -/

open SHGG.Bezugsberechtigung in
/-- **Frage:** Ich bin aus Serbien, lebe seit vier Jahren mit einer „Niederlassungsbewilligung“ dauerhaft in
    Österreich und brauche Geld zum Leben. Habe ich nach dem Sozialhilfe-Grundsatzgesetz Anspruch?
    **Antwort:** Nein, dauerhaft niedergelassene Fremde bekommen Sozialhilfe erst nach fünf Jahren
    rechtmäßigem Aufenthalt (§ 4 Abs 1 SHG-G); nach fünf Jahren wären Sie berechtigt. Vorher nur, wenn
    das Unions- oder Völkerrecht die Gleichstellung zwingend verlangt und das im Einzelfall festgestellt
    wurde. -/
theorem frage_vier_jahre_niedergelassen :
    pruefen { status := .fremder true 4 false } = .nichtBerechtigt ∧
    pruefen { status := .fremder true 5 false } = .berechtigt := by
  decide

open SHGG.Bezugsberechtigung in
/-- **Frage:** Ich habe in Österreich einen Asylantrag gestellt, das Verfahren läuft noch. Kann ich Sozialhilfe
    beantragen?
    **Antwort:** Nein, Asylwerber sind von der Sozialhilfe auszuschließen (§ 4 Abs 2 Z 2 SHG-G). Für sie gilt
    die Grundversorgung, die hier nicht modelliert ist. -/
theorem frage_asylwerber :
    pruefen { status := .asylwerber } = .ausgeschlossen := by
  decide

/-! ## Mindestsicherung in Wien -/

open WMG.Mindeststandards WMG.Anrechnung in
/-- **Frage:** Ich bin 30, lebe allein in Wien, habe weder Einkommen noch Vermögen und erfülle alle
    Voraussetzungen. Wie viel Wiener Mindestsicherung bekomme ich 2026 im Monat?
    **Antwort:** Ja, Sie haben Anspruch auf den Mindeststandard von 1 229,89 Euro im Monat; darin steckt ein
    Grundbetrag für das Wohnen von 307,47 Euro (WMG-VO 2026). -/
theorem frage_wien_alleinstehend :
    vo2026 .alleinstehend = 122989 ∧ grundbetrag2026 .alleinstehend = 30747 ∧
    anspruch {} (vo2026 .alleinstehend) 0 1 0 = .monatlich 122989 := by
  decide

open WMG.Mindeststandards WMG.Anrechnung in
/-- **Frage:** Ich bin alleinstehend in Wien und habe 8 000 Euro auf dem Sparbuch. Bekomme ich Wiener
    Mindestsicherung?
    **Antwort:** Nein, nicht sofort: Der Vermögensfreibetrag beträgt 7 379,34 Euro (das Sechsfache des
    Mindeststandards, WMG-VO 2026); die übersteigenden 620,66 Euro sind vorrangig einzusetzen (§ 12 WMG). Wie
    die Anrechnung im Einzelnen läuft, sagt das Modell nicht. -/
theorem frage_wien_ersparnisse :
    anspruch {} (vo2026 .alleinstehend) 0 1 800000 = .vermoegenUeberFreibetrag 62066 := by
  decide

/-! ## Wohnbeihilfe in Wien -/

open WWBG.Wohnbeihilfe in
/-- **Frage:** Ich lebe allein in einer 50 Quadratmeter großen Wiener Mietwohnung (Hauptmietzins samt
    Betriebskosten und Steuer 650 Euro) und habe 1 500 Euro netto im Monat. Bekomme ich Wohnbeihilfe?
    **Antwort:** Ja, im Modell 166,57 Euro monatlich: anrechenbar sind höchstens 60 Quadratmeter mal 8,67 Euro
    (Richtwert 6,67 Euro plus zwei Euro, Stand der Annahme) gleich 520,20 Euro, zumutbar sind 353,63 Euro
    (§§ 6, 7 WWBG). Seit 1. April 2026 liegt der Wiener Richtwert um höchstens ein Prozent höher (§ 5 Abs 2
    RichtWG); der tatsächliche Betrag hängt vom aktuellen Richtwert ab. -/
theorem frage_wohnbeihilfe_allein :
    wohnbeihilfe {} {} { aufwand := 65000, flaeche := 50 } 122989 667 200 150000 false
      = .beihilfe 16657 := by
  decide +kernel

open WWBG.Wohnbeihilfe in
/-- **Frage:** Ich bekomme Wiener Mindestsicherung. Kann ich daneben Wohnbeihilfe beantragen?
    **Antwort:** Nein, für Zeiträume, in denen Leistungen nach dem Wiener Mindestsicherungsgesetz bezogen
    werden, besteht kein Anspruch auf Wohnbeihilfe (§ 3 Abs 5 WWBG); die Mietbeihilfe der Mindestsicherung
    deckt den Wohnbedarf ab. -/
theorem frage_wohnbeihilfe_neben_mindestsicherung :
    wohnbeihilfe { keinHeimKeinMindestsicherungsbezug := false } {} { aufwand := 65000, flaeche := 50 }
      122989 667 200 150000 false = .nichtAnspruchsberechtigt := by
  decide +kernel

/-! ## Höchstgrenze für Haushalte -/

open SHGG.Hoechstsaetze in
/-- **Frage:** Drei Erwachsene wohnen in einer Haushaltsgemeinschaft und beziehen Sozialhilfe. Darf das Land
    ihnen zusammen mehr als 175 Prozent des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende
    auszahlen?
    **Antwort:** Nein, die Summe der Geldleistungen an die Volljährigen einer Haushaltsgemeinschaft ist mit
    175 Prozent begrenzt (§ 5 Abs 4 SHG-G); die Einzelsätze (70, 70 und 45 Prozent) ergäben 185 Prozent und
    werden anteilig gekürzt. -/
theorem frage_drei_erwachsene_deckel :
    promilleErwachsene 3 = 1850 ∧ gedeckelt 100000 (hoechstsatz 100000 3 false 0 0) = 175000 := by
  decide

end AustrianLawLean.Fragen.Sozialhilfe
