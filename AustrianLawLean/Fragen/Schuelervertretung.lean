import AustrianLawLean.SchVG.Sitzungen

/-!
# Fragen: Schülervertretungen (Wahl, Sprecher, Bundesvertretung, Sitzungen)

Beispielfragen an die Module `SchVG.Wahl`, `SchVG.Bund` und `SchVG.Sitzungen`. Die Antworten gelten im Modell (siehe Dateikopf
der Module), nicht im Gesetz selbst. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schuelervertretung

open AustrianLawLean.Grundlagen.Wertung

/-! ## Wahl der Landesschülervertretung -/

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Der Schulsprecher einer AHS ist am Wahltag verhindert und hat das schriftlich bestätigt, der Schulleiter hat die
    Bestätigung beglaubigt. Darf der Stellvertreter wählen?
    **Antwort:** Ja (§ 8 Abs 1). -/
theorem frage_stellvertreter_waehlt :
    darfAbstimmen (some .ahs) .stellvertreter false true .vomVerhindertenBeglaubigt = true := by
  decide

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Ich bin Stellvertreter des Schulsprechers an einer ganzjährigen Berufsschule. Kann ich in die
    Landesschülervertretung gewählt werden?
    **Antwort:** Offen. Z 1 nennt die Stellvertreter, Z 2 für diese Schulen nur Schulsprecher und Tagessprecher (§ 8 Abs 2). Wer schon
    Mitglied einer Schülervertretung ist, ist nach Z 3 jedenfalls wählbar. -/
theorem frage_stellvertreter_ganzjaehrig : waehlbar (some .berufsschule) .stellvertreter true false = .offen := by
  decide

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Ich habe denselben Namen zweimal auf den Stimmzettel geschrieben. Bekommt diese Person die Punkte beider Zeilen?
    **Antwort:** Nein. Sie bekommt nur die Punkte der besseren Zeile (§ 13 Abs 3): bei vier zu Wählenden in Zeile 1 und 3 nur
    vier Punkte. -/
theorem frage_doppelter_name : punkte 4 (fun _ => true) [1, 2, 1] 1 = 4 := by
  decide

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Zwei Kandidaten haben gleich viele Wahlpunkte, und nur einer passt in die Mitglieder. Entscheidet das Los?
    **Antwort:** Ja (§ 16 Abs 2): das vom Vorsitzenden der Wahlkommission gezogene Los. -/
theorem frage_los : status 1 [20, 20, 5] 20 = .losEntscheidet := by
  decide

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Ich will die Wahl wegen eines Fehlers im Wahlverzeichnis anfechten, den ich schon während der Auflage hätte
    beeinspruchen können. Geht das?
    **Antwort:** Nein. Auf solche Gründe gestützt ist die Anfechtung unzulässig (§ 18 Abs 1). -/
theorem frage_anfechtung_verzeichnis : anfechtung true .ja [⟨.ja, .ja, .ja, false⟩] = .unzulaessig := by
  decide

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Die Wahl wurde am Freitag, 25. Juni 2027 kundgemacht. Reicht es, die Anfechtung am Samstag, 10. Juli 2027
    zur Post zu geben oder abzugeben?
    **Antwort:** Nein. Die zwei Wochen enden am Freitag, 9. Juli (§ 18 Abs 1). -/
theorem frage_anfechtung_samstag : anfechtungRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 7, 10⟩ none = .nein := by
  decide +kernel

/-! ## Bundesschülervertretung -/

open AustrianLawLean.SchVG.Bund in
/-- **Frage:** Die Sitzung beginnt mit 15 von 29 Mitgliedern. Darf der Bundesschulsprecher nach einer Stunde gewählt werden,
    wenn jeder Schulartbereich vertreten ist?
    **Antwort:** Ja (§ 22). -/
theorem frage_wahl_nach_stunde : wahlenDurchfuehrbar 29 15 15 60 true = true := by
  decide

open AustrianLawLean.SchVG.Bund in
/-- **Frage:** Können drei der neun Mitglieder eines Schulartbereichs die Abwahl ihres Bundesschulsprecher-Stellvertreters
    beantragen?
    **Antwort:** Offen. Ein Drittel des Bereichs wären drei, ein Drittel aller Mitglieder zehn (§ 24 Abs 1 und 2);
    welches Drittel gemeint ist, sagt der Text nicht deutlich. -/
theorem frage_abwahlantrag : antragAusreichend .stellvertreter 29 9 3 = .offen := by
  decide

/-! ## Sitzungen und Beschlüsse -/

open AustrianLawLean.SchVG.Sitzungen in
/-- **Frage:** In der Landesschülervertretung sind 10 von 30 Mitgliedern da, seit Sitzungsbeginn ist eine Stunde vergangen, jeder
    Schulartbereich ist vertreten, und sechs von zehn stimmen dafür. Ist der Beschluss zustande gekommen?
    **Antwort:** Ja (§ 33 Abs 1). -/
theorem frage_beschluss_nach_stunde : beschluss .interneSitzung 30 10 60 6 10 10 true = .ja := by
  decide

open AustrianLawLean.SchVG.Sitzungen in
/-- **Frage:** Gilt diese Erleichterung nach einer Stunde auch im Bereichsausschuss?
    **Antwort:** Nein. § 33 Abs 2 erklärt nur die ersten beiden Sätze für anwendbar. -/
theorem frage_ausschuss : beschluss .bereichsausschuss 30 10 60 6 10 10 true = .nein := by
  decide

open AustrianLawLean.SchVG.Sitzungen in
/-- **Frage:** Zehn von 29 Mitgliedern verlangen schriftlich und mit Beratungsgegenstand eine Sitzung. Muss sie einberufen
    werden, wenn es nicht die erste ist?
    **Antwort:** Ja, innerhalb von zwei Wochen (§ 30 Abs 2). -/
theorem frage_verlangen : verlangenVerpflichtet 29 10 true true false = true := by
  decide

end AustrianLawLean.Fragen.Schuelervertretung
