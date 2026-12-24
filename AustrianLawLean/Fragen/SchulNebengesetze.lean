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
/-- **Frage:** Ist die Wahl am 17. Juni 2027 rechtzeitig ausgeschrieben, wenn die Ausschreibung am 21. Mai 2027 erfolgt?
    **Antwort:** Nein. Die Ausschreibung muss spätestens vier Wochen vor dem Wahltag liegen, also am 20. Mai 2027 oder früher. -/
theorem frage_ausschreibung_zu_spaet :
    ausschreibungRechtzeitig beispielWahltag ⟨2027, 5, 21⟩ = false := by
  decide +kernel

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Endet die Funktion einer Landesschulsprecherin, die innerhalb ihres Schulartbereichs und Zuständigkeitsbereichs die Schule wechselt?
    **Antwort:** Nein. Ein Schulwechsel beendet die Funktion nur, wenn sich der Schulartbereich oder der Zuständigkeitsbereich ändert. -/
theorem frage_schulwechsel_ohne_bereich :
    endetFunktion .schulwechselOhneBereichswechsel = false := by
  decide

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Ist die Auflage des Wahlverzeichnisses vom 20. Mai bis zum 2. Juni 2027 nach dem Gesetz ausreichend lang?
    **Antwort:** Offen. Ob der Tag der Ausschreibung mitzählt, lässt der Wortlaut des § 9 Abs 2 offen; bei Mitzählung reicht die Auflage bis zum 2. Juni, sonst erst bis zum 3. Juni. -/
theorem frage_auflage_offen :
    auflageMindestens2Wochen .ausschreibungstagMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ = true ∧
      auflageMindestens2Wochen .ausschreibungstagNichtMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ = false := by
  decide +kernel

/-! ## Schulen für Berufstätige -/

open AustrianLawLean.SchUGBer.Dauer in
/-- **Frage:** Darf ich als ordentliche Studierende nach der Abmeldung vom Kolleg für Berufstätige dieselbe Ausbildung wieder beginnen?
    **Antwort:** Ja, sofern die Aufnahmevoraussetzungen erfüllt sind. Nach § 5 Abs 1 Z 3 sperrt nur eine Beendigung nach § 32 Abs 1 außer der Abmeldung. -/
theorem frage_nach_abmeldung : sperrtErneuteAufnahme .abmeldung = false := by
  decide

open AustrianLawLean.SchUGBer.Dauer in
/-- **Frage:** Darf ich als ordentliche Studierende nach dem erfolgreichen Abschluss einer Ausbildung an einer Schule für Berufstätige dieselbe Ausbildung noch einmal beginnen?
    **Antwort:** Nein. Der Abschluss ist eine Beendigung nach § 32 Abs 1 Z 1, die nach § 5 Abs 1 Z 3 die erneute Aufnahme sperrt. -/
theorem frage_nach_abschluss : sperrtErneuteAufnahme .abschluss = true := by
  decide

open AustrianLawLean.SchUGBer.Dauer in
/-- **Frage:** Darf ich im neunten Semester einer Ausbildung, die acht Semester (vier Jahre) vorsieht, noch weiter besuchen?
    **Antwort:** Ja. Die Höchstdauer beträgt das Zweifache der vorgesehenen Ausbildungsdauer, also sechzehn Semester (§ 31). -/
theorem frage_neuntes_semester : weiterbesuchUeberschreitetHoechstdauer 8 8 = false := by
  decide

open AustrianLawLean.SchUGBer.Dauer in
/-- **Frage:** Darf ich im siebzehnten Semester einer Ausbildung, die acht Semester vorsieht, noch weiter besuchen?
    **Antwort:** Nein. Nach sechzehn Semestern überschreitet ein Weiterbesuch die Höchstdauer (§ 31, § 32 Abs 1 Z 3). -/
theorem frage_siebzehntes_semester : weiterbesuchUeberschreitetHoechstdauer 8 16 = true := by
  decide

open AustrianLawLean.SchUGBer.Dauer in
/-- **Frage:** Darf ich ein nicht bestandenes Modul ohne Bewilligung des Schulleiters ein zweites Mal wiederholen?
    **Antwort:** Nein. Ein Modul darf nach § 28 Abs 1 höchstens einmal auf Antrag wiederholt werden; eine weitere Wiederholung braucht nach Abs 2 die Bewilligung. -/
theorem frage_zweite_wiederholung : darfWiederholen 1 = false := by
  decide

end AustrianLawLean.Fragen.SchulNebengesetze
