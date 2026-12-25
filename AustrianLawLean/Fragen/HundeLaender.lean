import AustrianLawLean.Hundehaltung.Uebersicht

/-!
# Fragen: Hunde in den Bundesländern

Beispielfragen an die Landesmodule zur Hundehaltung. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HundeLaender

open Grundlagen Hundehaltung.Uebersicht

/-- **Frage:** Ich mache Urlaub in Tirol und gehe mit meinem Hund ohne Maulkorb durch ein Dorf. Reicht die Leine auch im Bus?
    **Antwort:** In Ortschaften genügt Leine oder Maulkorb, die Leine reicht also (§ 6a Abs 2 Tiroler Landes-Polizeigesetz). Im Bus nicht:
    Dort braucht er Leine und Maulkorb oder eine geschlossene Box. -/
theorem frage_tirol_leine_im_bus :
    TirLPG.Hundehaltung.erlaubt stichtag false false true = some true ∧
    TirLPG.Hundehaltung.erlaubt stichtag true false true = some false ∧
    TirLPG.Hundehaltung.erlaubt stichtag true true true = some true := by
  decide

/-- **Frage:** Ich hole mir in Oberösterreich einen 16 Wochen alten Welpen. Was muss ich tun?
    **Antwort:** Vor Beginn der Haltung brauchen Sie eine Sachkunde-Ausbildung von mindestens sechs Stunden und für den Hund eine
    Haftpflichtversicherung über mindestens 725.000 Euro, und Sie müssen mindestens 16 sein. Weil er über zwölf Wochen alt ist,
    melden Sie ihn binnen fünf Werktagen der Gemeinde; wird er groß, braucht es bis zum 18. Lebensmonat auch die
    Alltagstauglichkeitsprüfung (§§ 2 bis 5 Oö. Hundehaltegesetz 2024). -/
theorem frage_ooe_umzug_welpe :
    OoeHHG.Hundehaltung.meldepflichtig 16 = true ∧ OoeHHG.Hundehaltung.mindestalterHalter = 16 ∧
    meldung .oberoesterreich = .werktage 5 ∧
    sachkunde .oberoesterreich = .stunden 6 ∧ haftpflicht .oberoesterreich = .summe 72500000 := by
  decide

/-- **Frage:** Muss ich meinen Hund in einem Salzburger Ort auf der Straße an die Leine nehmen?
    **Antwort:** Eine allgemeine Leinenpflicht gibt es im Landesgesetz nicht, Ihr Hund darf aber niemanden gefährden oder belästigen
    (§ 26 Salzburger Landessicherheitsgesetz). Die Gemeinde kann Leine oder Maulkorb anordnen (§ 17); ob Ihre das getan hat, steht nicht im Modell. -/
theorem frage_sbg_keine_landesleinenpflicht :
    sicherung (Hundehaltung.leineImOrtPflichtErfuellt stichtag .salzburg) = some .keine := by
  decide

end AustrianLawLean.Fragen.HundeLaender
