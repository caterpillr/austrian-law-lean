import AustrianLawLean.OoeProstG.Querschnitt

/-!
# Fragen: Prostitution in Landesrecht (Oberösterreich)

Beispielfragen an die Module von `OoeProstG`. Die Antworten gelten im Modell (siehe Dateikopf des Moduls). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ProstitutionLaender

/-! ## Prostitution in Oberösterreich -/

open AustrianLawLean.OoeProstG.Querschnitt in
/-- **Frage:** Darf in Oberösterreich ein neu zu bewilligendes Bordell 120 Meter von einer Volksschule entfernt betrieben werden, wenn keine Mauer oder Bahntrasse dazwischen liegt?
    **Antwort:** Nein, die Schule liegt im Umkreis von 150 Metern um den Standort (§ 6 Abs 1 Z 1 Oö. SDLG); die Bewilligung ist dann nicht zu erteilen. Für bestehende Bordelle gilt die Übergangsregel des § 19 Abs 4 (nicht modelliert). -/
theorem frage_bordell_abstand_schule : abstandOoe .offen false (some 120) = .nein := by decide

open AustrianLawLean.OoeProstG.Querschnitt in
/-- **Frage:** Ist ein Standort 40 Meter von einem Kindergarten entfernt, aber durch eine Einfriedungsmauer getrennt, die innerhalb des Schutzbereichs keine direkten Verbindungswege und keine Sichtverbindung
    zum Kindergarten ermöglicht, auch dann ausgeschlossen?
    **Antwort:** Nein, die Abgrenzung nimmt den Standort vom Schutzbereich aus (§ 6 Abs 1 Z 1 Oö. SDLG), der Abstand allein entscheidet dann nicht. -/
theorem frage_bordell_mauer : abstandOoe .offen true (some 40) = .ja := by decide

open AustrianLawLean.OoeProstG.Querschnitt in
/-- **Frage:** Kann ein Betreiber, der ohne Bewilligung ein Bordell führt und das zweite Mal bestraft wird, bis zu 20 000 Euro Geldstrafe erhalten?
    **Antwort:** Ja, im Wiederholungsfall beträgt der Höchstbetrag 20 000 Euro (§ 17 Abs 3 Oö. SDLG; Wiederholungsfall als Eingabe, der Text nennt ihn nicht näher). -/
theorem frage_wiederholung_bordell : geldstrafeHoechstCent true true = 2000000 := by decide

end AustrianLawLean.Fragen.ProstitutionLaender
