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
/-- **Frage:** Sie sind Stellvertreter an einer AHS, Ihr Schulsprecher ist am Wahltag verhindert und hat das schriftlich bestätigt,
    und die Direktion hat die Bestätigung beglaubigt: Dürfen Sie an seiner Stelle wählen?
    **Antwort:** Ja. Mit dieser Bestätigung stimmen Sie an seiner Stelle ab. -/
theorem frage_stellvertreter_waehlt :
    darfAbstimmen (some .ahs) .stellvertreter false true .vomVerhindertenBeglaubigt = true := by
  decide

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Sie sind Stellvertreter des Schulsprechers an einer ganzjährigen Berufsschule: Können Sie in die
    Landesschülervertretung gewählt werden?
    **Antwort:** Offen. Für diese Schulen nennt das Gesetz nur Schulsprecher und Tagessprecher ausdrücklich. Sind Sie schon Mitglied
    einer Landes-, Bundes- oder Zentrallehranstaltenschülervertretung, können Sie jedenfalls gewählt werden. -/
theorem frage_stellvertreter_ganzjaehrig : waehlbar (some .berufsschule) .stellvertreter true false = .offen := by
  decide

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Sie haben bei der Wahl zur Landesschülervertretung denselben Namen zweimal auf den Stimmzettel geschrieben:
    Bekommt diese Person die Punkte beider Zeilen?
    **Antwort:** Nein. Sie bekommt nur die Punkte der besseren Zeile. Sind vier zu wählen und steht der Name in Zeile 1 und 3,
    zählen vier Punkte. -/
theorem frage_doppelter_name : punkte 4 (fun _ => true) [1, 2, 1] 1 = 4 := by
  decide

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Sie haben bei der Wahl zur Landesschülervertretung gleich viele Punkte wie jemand anderes, und nur eine Person
    wird noch Mitglied: Entscheidet das Los?
    **Antwort:** Ja. Die Person, die den Vorsitz der Wahlkommission führt, zieht das Los. -/
theorem frage_los : status 1 [20, 20, 5] 20 = .losEntscheidet := by
  decide

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Sie wollen die Wahl der Landesschülervertretung wegen eines Fehlers im Wahlverzeichnis anfechten, gegen den Sie
    schon während der Auflage Einwendungen hätten erheben können: Geht das?
    **Antwort:** Nein. Wer sich nur auf solche Gründe stützt, dessen Anfechtung ist unzulässig. -/
theorem frage_anfechtung_verzeichnis : anfechtung true .ja [⟨.ja, .ja, .ja, false⟩] = .unzulaessig := by
  decide

open AustrianLawLean.SchVG.Wahl in
/-- **Frage:** Die Wahl wurde am Freitag, 25. Juni 2027 kundgemacht, und Sie geben Ihre Anfechtung am Samstag, 10. Juli 2027
    zur Post: Ist das rechtzeitig?
    **Antwort:** Nein. Die zwei Wochen enden am Freitag, 9. Juli 2027. -/
theorem frage_anfechtung_samstag :
    anfechtungRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 7, 12⟩ (some ⟨2027, 7, 10⟩) = .nein := by
  decide +kernel

/-! ## Bundesschülervertretung -/

open AustrianLawLean.SchVG.Bund in
/-- **Frage:** Die Sitzung der Bundesschülervertretung beginnt mit 15 von 29 Mitgliedern, und jeder Schulartbereich ist
    vertreten: Darf nach einer Stunde gewählt werden?
    **Antwort:** Ja. Nach einer Stunde genügt die Hälfte der Mitglieder. -/
theorem frage_wahl_nach_stunde : wahlenDurchfuehrbar 29 15 15 60 true = .ja := by
  decide

open AustrianLawLean.SchVG.Bund in
/-- **Frage:** Drei der neun Mitglieder Ihres Schulartbereichs in der Bundesschülervertretung wollen die Abwahl des
    Stellvertreters aus diesem Bereich beantragen: Reicht das?
    **Antwort:** Offen. Ein Drittel Ihres Bereichs wären drei, ein Drittel aller Mitglieder zehn. Welches Drittel gemeint ist,
    sagt das Gesetz nicht deutlich. -/
theorem frage_abwahlantrag : antragAusreichend .stellvertreter 29 9 3 = .offen := by
  decide

/-! ## Sitzungen und Beschlüsse -/

open AustrianLawLean.SchVG.Sitzungen in
/-- **Frage:** In Ihrer Landesschülervertretung sind nach einer Stunde Sitzung 10 von 30 Mitgliedern da, jeder Schulartbereich
    ist vertreten, und sechs von zehn stimmen dafür: Ist der Beschluss gültig?
    **Antwort:** Ja. Nach einer Stunde genügt ein Drittel der Mitglieder. -/
theorem frage_beschluss_nach_stunde : beschluss .interneSitzung 30 10 60 6 10 10 true = .ja := by
  decide

open AustrianLawLean.SchVG.Sitzungen in
/-- **Frage:** Sie sitzen in einem Bereichsausschuss der Schülervertretung: Genügt auch dort nach einer Stunde ein Drittel der
    Mitglieder für einen Beschluss?
    **Antwort:** Nein. Diese Erleichterung gilt nur in den internen Sitzungen der Schülervertretung. -/
theorem frage_ausschuss : beschluss .bereichsausschuss 30 10 60 6 10 10 true = .nein := by
  decide

open AustrianLawLean.SchVG.Sitzungen in
/-- **Frage:** Zehn von 29 Mitgliedern Ihrer Schülervertretung verlangen schriftlich und mit Beratungsgegenstand eine Sitzung,
    die nicht die erste ist: Muss sie einberufen werden?
    **Antwort:** Ja. Sie ist innerhalb von zwei Wochen einzuberufen. -/
theorem frage_verlangen : verlangenVerpflichtet 29 10 true true false = .ja := by
  decide

end AustrianLawLean.Fragen.Schuelervertretung
