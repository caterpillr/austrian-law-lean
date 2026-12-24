import AustrianLawLean.SchVG.Landesvertretung
import AustrianLawLean.SchUGBKV.Dauer

/-!
# Fragen: Schulrecht-Nebengesetze

Beispielfragen an die Module `SchVG.Landesvertretung` und `SchUGBKV.Dauer`. Die Antworten gelten im Modell (siehe Dateikopf
der Module), nicht im Gesetz selbst. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchulNebengesetze

/-! ## Landesschülervertretung -/

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Darf die Verordnung der Bildungsdirektion 13 Mitglieder für die Landesschülervertretung vorsehen?
    **Antwort:** Nein. Sie können 13 nicht gleich auf die drei Schulartbereiche verteilen, auch wenn die Zahl zwischen zwölf und dreißig liegt (Lesart). -/
theorem frage_dreizehn_mitglieder : mitgliederZahlZulaessig 13 = false := by
  decide

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Darf die Verordnung der Bildungsdirektion 15 Mitglieder für die Landesschülervertretung vorsehen?
    **Antwort:** Ja. Wenn Sie den Rahmen des § 6 Abs 1 prüfen, passen fünf je Schulartbereich hinein. -/
theorem frage_fuenfzehn_mitglieder : mitgliederZahlZulaessig 15 = true := by
  decide

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Sie wollen die Wahl am 17. Juni 2027 (Rechenbeispiel) erst am 21. Mai 2027 ausschreiben: Reicht das?
    **Antwort:** Nein. Sie müssen spätestens vier Wochen vor dem Wahltag ausschreiben, also bis 20. Mai 2027. -/
theorem frage_ausschreibung_zu_spaet :
    ausschreibungRechtzeitig beispielWahltag ⟨2027, 5, 21⟩ = .nein := by
  decide +kernel

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Reicht es für die Wahl am 17. Juni 2027, wenn Sie die Verständigung erst am 27. Mai 2027 bekommen können?
    **Antwort:** Offen. Das ist genau der 21. Tag vor der Wahl, aber Fronleichnam. Das Gesetz sagt nicht, ob dann der Werktag davor gilt. -/
theorem frage_verstaendigung_feiertag :
    verstaendigungRechtzeitig beispielWahltag ⟨2027, 5, 27⟩ = .offen := by
  decide +kernel

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Sie sind in der Landesschülervertretung und wechseln die Schule, ohne Schulartbereich oder Zuständigkeitsbereich zu wechseln: Endet Ihre Funktion?
    **Antwort:** Nein. Ihre Funktion endet durch einen Schulwechsel nur, wenn sich einer dieser Bereiche ändert. -/
theorem frage_schulwechsel_ohne_bereich :
    endetFunktion .schulwechselOhneBereichswechsel = false := by
  decide

open AustrianLawLean.SchVG.Landesvertretung in
/-- **Frage:** Reicht die Auflage des Wahlverzeichnisses bis 2. Juni 2027, wenn die Wahl am 20. Mai 2027 ausgeschrieben wurde und Sie nur die Bildungsdirektion betrachten?
    **Antwort:** Offen für Sie, weil das Gesetz nicht sagt, ob der Tag der Ausschreibung mitzählt. Zählt er mit, reicht der 2. Juni, sonst erst der 3. Juni. -/
theorem frage_auflage_offen :
    auflageAusreichend .ausschreibungstagMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ = .ja ∧
      auflageAusreichend .ausschreibungstagNichtMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ = .nein := by
  decide +kernel

/-! ## Schulen für Berufstätige -/

open AustrianLawLean.SchUGBKV.Dauer in
/-- **Frage:** Sie haben sich an einer Schule für Berufstätige abgemeldet und wollen dieselbe Ausbildung wieder als ordentliche Studierende beginnen: Sperrt das die Aufnahme?
    **Antwort:** Nein, sofern Sie die Aufnahmevoraussetzungen erfüllen. Nur die Abmeldung sperrt nicht. Ob frühere Semester auf die Höchstdauer zählen, ist nicht geprüft. -/
theorem frage_nach_abmeldung : sperrtErneuteAufnahme .abmeldung = false := by
  decide

open AustrianLawLean.SchUGBKV.Dauer in
/-- **Frage:** Sie haben eine Ausbildung an einer Schule für Berufstätige abgeschlossen: Können Sie dieselbe Ausbildung noch einmal als ordentliche Studierende beginnen?
    **Antwort:** Nein. Sie haben die Ausbildung erfolgreich abgeschlossen, und das sperrt die erneute Aufnahme (§ 5 Abs 1 Z 3). -/
theorem frage_nach_abschluss : sperrtErneuteAufnahme .abschluss = true := by
  decide

open AustrianLawLean.SchUGBKV.Dauer in
/-- **Frage:** Ihre Ausbildung an einer Schule für Berufstätige sieht acht Semester vor: Steht die Höchstdauer einem neunten Semester entgegen?
    **Antwort:** Nein. Sie dürfen nach § 31 doppelt so lange bleiben wie vorgesehen, also sechzehn Semester (Lesart in Semestern). Andere Beendigungsgründe sind damit nicht geprüft. -/
theorem frage_neuntes_semester : weiterbesuchUeberschreitetHoechstdauer 8 8 = some false := by
  decide

open AustrianLawLean.SchUGBKV.Dauer in
/-- **Frage:** Ihre Ausbildung an einer Schule für Berufstätige sieht acht Semester vor: Dürfen Sie noch ein siebzehntes Semester besuchen?
    **Antwort:** Nein. Nach sechzehn Semestern würden Sie die Höchstdauer überschreiten. Ob frühere Semester darauf zählen, ist nicht geprüft. -/
theorem frage_siebzehntes_semester : weiterbesuchUeberschreitetHoechstdauer 8 16 = some true := by
  decide

open AustrianLawLean.SchUGBKV.Dauer in
/-- **Frage:** Sie haben ein Modul an einer Schule für Berufstätige nicht bestanden und schon einmal wiederholt: Dürfen Sie es ohne Bewilligung noch einmal wiederholen?
    **Antwort:** Nein. § 28 Abs 1 erlaubt auf Antrag nur eine Wiederholung. Für eine weitere braucht es die Bewilligung des Schulleiters. -/
theorem frage_zweite_wiederholung : darfWiederholen 1 = false := by
  decide

end AustrianLawLean.Fragen.SchulNebengesetze
