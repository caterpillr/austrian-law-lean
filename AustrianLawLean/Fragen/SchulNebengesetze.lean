import AustrianLawLean.SchVG.Landesvertretung
import AustrianLawLean.SchUGBer.Dauer

/-!
# Fragen: Schulrecht-Nebengesetze

Beispielfragen an die Module `SchVG.Landesvertretung` und `SchUGBer.Dauer`. Die Antworten gelten im Modell (siehe Dateikopf
der Module), nicht im Gesetz selbst. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchulNebengesetze

/-! ## Landesschülervertretung -/

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Darf eine Landesschülervertretung aus 13 Mitgliedern bestehen?
    **Antwort:** Nein. Die Zahl liegt zwar zwischen zwölf und dreißig, muss aber auf drei Schulartbereiche gleich verteilt werden. -/
theorem frage_dreizehn_mitglieder : mitgliederZahlZulaessig 13 = false := by
  decide

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Darf eine Landesschülervertretung aus 15 Mitgliedern bestehen?
    **Antwort:** Ja. Fünf je Schulartbereich liegen innerhalb der Grenzen von zwölf und dreißig Mitgliedern. -/
theorem frage_fuenfzehn_mitglieder : mitgliederZahlZulaessig 15 = true := by
  decide

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Wird die Wahl am 29. März 2027 rechtzeitig ausgeschrieben, wenn die Ausschreibung am 2. März 2027 erfolgt?
    **Antwort:** Nein. Die Ausschreibung muss spätestens vier Wochen vor dem Wahltag liegen, also am 1. März 2027 oder früher. -/
theorem frage_ausschreibung_zu_spaet :
    ausschreibungRechtzeitig beispielWahltag ⟨2027, 3, 2⟩ = false := by
  decide +kernel

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Endet die Funktion einer Landesschulsprecherin, die innerhalb ihres Schulartbereichs und Zuständigkeitsbereichs die Schule wechselt?
    **Antwort:** Nein. Ein Schulwechsel beendet die Funktion nur, wenn sich der Schulartbereich oder der Zuständigkeitsbereich ändert. -/
theorem frage_schulwechsel_ohne_bereich :
    endetFunktion .schulwechselOhneBereichswechsel = false := by
  decide

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Ist die Auflage des Wahlverzeichnisses vom 1. bis zum 14. März 2027 nach dem Gesetz ausreichend lang?
    **Antwort:** Offen. Ob der Tag der Ausschreibung mitzählt, lässt der Wortlaut des § 9 Abs 2 offen; bei Mitzählung reicht die Auflage bis zum 14. März, sonst nicht. -/
theorem frage_auflage_offen :
    auflageMindestens2Wochen .ausschreibungstagMitgezaehlt ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ = true ∧
      auflageMindestens2Wochen .ausschreibungstagNichtMitgezaehlt ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ = false := by
  decide +kernel

/-! ## Schulen für Berufstätige -/

open AustrianLawLean.SchUGBer.Dauer in
/-- **Frage:** Darf ich nach der Abmeldung vom Kolleg für Berufstätige dieselbe Ausbildung wieder beginnen?
    **Antwort:** Ja. Nach § 5 Abs 1 Z 3 sperrt nur ein Abschluss oder eine andere Beendigung nach § 32 Abs 1, nicht die Abmeldung. -/
theorem frage_nach_abmeldung : sperrtErneuteAufnahme .abmeldung = false := by
  decide

open AustrianLawLean.SchUGBer.Dauer in
/-- **Frage:** Darf ich nach dem erfolgreichen Abschluss einer Ausbildung an einer Schule für Berufstätige dieselbe Ausbildung noch einmal beginnen?
    **Antwort:** Nein. Der Abschluss ist eine Beendigung nach § 32 Abs 1 Z 1, die nach § 5 Abs 1 Z 3 die erneute Aufnahme sperrt. -/
theorem frage_nach_abschluss : sperrtErneuteAufnahme .abschluss = true := by
  decide

open AustrianLawLean.SchUGBer.Dauer in
/-- **Frage:** Darf ich im neunten Semester einer Ausbildung, die vier Jahre vorsieht, noch weiter besuchen?
    **Antwort:** Nein. Die Höchstdauer beträgt das Zweifache der vorgesehenen Ausbildungsdauer, also acht Semester (§ 31). -/
theorem frage_neuntes_semester : weiterbesuchUeberschreitetHoechstdauer 4 8 = true := by
  decide

open AustrianLawLean.SchUGBer.Dauer in
/-- **Frage:** Darf ich ein nicht bestandenes Modul ein zweites Mal wiederholen?
    **Antwort:** Nein. Ein Modul darf nach § 28 Abs 1 höchstens einmal auf Antrag wiederholt werden. -/
theorem frage_zweite_wiederholung : darfWiederholen 1 = false := by
  decide

end AustrianLawLean.Fragen.SchulNebengesetze
