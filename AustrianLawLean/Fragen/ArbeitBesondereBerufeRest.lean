import AustrianLawLean.TAG.Urlaub
import AustrianLawLean.TAG.Entgelt
import AustrianLawLean.TAG.Ruhezeit
import AustrianLawLean.TAG.Kuendigung
import AustrianLawLean.GutsAG.Entgelt
import AustrianLawLean.GutsAG.Kuendigung
import AustrianLawLean.GutsAG.Abfertigung

/-!
# Fragen zum Arbeitsrecht einzelner Berufe (Theaterarbeitsgesetz, Gutsangestelltengesetz)

Keine Rechtsauskunft. Siehe README.

Die Fassungen sind die vom 29. Dezember 2026. Wo ein Gesetz schweigt, steht „Offen“, nie „Nein“. Die Lesarten
stehen im Kopf der jeweiligen Module.
-/

namespace AustrianLawLean.Fragen.ArbeitBesondereBerufeRest

open AustrianLawLean

/-- **Frage:** Haben Sie als Mitglied eines Theaters im siebten Arbeitsjahr, das im Jahr 2019 begonnen hat, Anspruch auf sechs Wochen Urlaub?
    **Antwort:** Ja. Der Anspruch erreicht im siebten begonnenen Arbeitsjahr das Höchstausmaß von 36 Werktagen, also sechs Wochen (§ 15 Abs 1 Theaterarbeitsgesetz). -/
example : TAG.Urlaub.urlaubWerktage ⟨2019, 9, 1⟩ 7 = some 36 := by decide

/-- **Frage:** Haben Sie als Mitglied eines Theaters, dessen Urlaubsjahr am 31. Dezember 2010 begonnen hat, Anspruch nach diesem Gesetz?
    **Antwort:** Offen. Für ein Urlaubsjahr, das vor dem 1. Jänner 2011 begonnen hat, gilt die frühere Rechtslage; sie ist hier nicht modelliert (§ 46 Abs 1 Theaterarbeitsgesetz). -/
example : TAG.Urlaub.urlaubWerktage ⟨2010, 12, 31⟩ 1 = none := by decide

/-- **Frage:** Erhalten Sie als Mitglied eines Theaters nach einem Arbeitsunfall von 20 Tagen am 57. Tag der Verhinderung noch vollen Bezug?
    **Antwort:** Nein. Die Verlängerung des vollen Bezugs durch den Unfall ist auf zwei Wochen begrenzt; danach gibt es nur noch den halben Bezug (§ 9 Abs 1 Theaterarbeitsgesetz). -/
example : TAG.Entgelt.stufe ⟨2020, 1, 1⟩ false true 20 57 = some .halb := by decide

/-- **Frage:** Darf Ihr Theater Ihnen in einer Woche eine Ruhezeit von 36 Stunden geben, die keinen ganzen Wochentag einschließt?
    **Antwort:** Nein. Die Wochenruhe muss 36 Stunden betragen und einen ganzen Wochentag einschließen (§ 17 Abs 3 Theaterarbeitsgesetz). -/
example : TAG.Ruhezeit.wochenruheEingehalten 36 false = false := by decide

/-- **Frage:** Ist eine Kündigung Ihres Bühnenarbeitsvertrags wirksam, die am Montag, dem 16. Februar 2026, bei Ihnen eingeht?
    **Antwort:** Das ist offen. Die Frist von 15. Februar 2026 fällt auf einen Sonntag, und das Gesetz sagt nicht, ob sie auf den nächsten Werktag verschoben wird (§ 25 Abs 1 Theaterarbeitsgesetz). -/
example : TAG.Kuendigung.rechtzeitig ⟨2026, 2, 16⟩ ⟨2026, 2, 15⟩ = .offen := by decide

/-- **Frage:** Haben Sie nach einer Kündigung durch das Theater Anspruch auf freie Zeit, wenn Ihr Vertrag fünf Monate gedauert hat?
    **Antwort:** Ja, auf mindestens acht Tage, auf einmal oder geteilt, mit vollem Entgelt. Ein Anspruch auf eine Pension mit Bescheinigung schließt das aus (§ 26 Abs 1 und 2 Theaterarbeitsgesetz). -/
example : TAG.Kuendigung.freizeitAnspruch 5 0 false = .ja := by decide

/-- **Frage:** Bekommen Sie als Gutsangestellte nach zwölf Monaten Dienstzeit bei Krankheit acht Wochen volles Entgelt?
    **Antwort:** Ja. Ab einem Jahr Dienstzeit sind es acht Wochen; ab 15 Jahren zehn und ab 25 Jahren zwölf Wochen (§ 8 Abs 1 Gutsangestelltengesetz). -/
example : GutsAG.Entgelt.vollWochen ⟨2020, 1, 1⟩ 12 = some 8 := by decide

/-- **Frage:** Kann Ihr Gutsbetrieb Ihnen nach zwei Dienstjahren mit einer Frist von sechs Wochen kündigen?
    **Antwort:** Nein. Nach dem vollendeten zweiten Dienstjahr beträgt die Frist zwei Monate (§ 17 Abs 2 Gutsangestelltengesetz). -/
example : GutsAG.Kuendigung.dienstgeberFrist ⟨2024, 5, 1⟩ 24 = some (.monate 2) := by decide

/-- **Frage:** Bekommen Sie als Gutsangestellte nach 60 Monaten bei 3000 Euro Monatsentgelt eine Abfertigung von 9000 Euro?
    **Antwort:** Ja, wenn das Dienstverhältnis vor dem 1. Jänner 2003 begonnen hat und die Beendigung nach dem 30. Juni 2004 liegt: Dann ist es das Dreifache des Monatsentgelts (§ 22 Abs 1 Gutsangestelltengesetz). Für spätere Beginne siehe die Frage zum Übergangsrecht. -/
example : GutsAG.Abfertigung.betragCent ⟨2010, 1, 1⟩ 60 300000 = some 900000 := by decide

/-- **Frage:** Gilt für Ihr Dienstverhältnis als Gutsangestellte, das am 1. Jänner 2003 begonnen hat, noch die Abfertigung nach dem Gutsangestelltengesetz?
    **Antwort:** Nein, sofern keine Verordnung oder Vereinbarung nach dem Betrieblichen Mitarbeitervorsorgegesetz etwas anderes bestimmt. Gibt es eine solche Abweichung, ist es offen (§ 41 Abs 2 Gutsangestelltengesetz). -/
example : GutsAG.Abfertigung.altesRechtAnwendbar ⟨2003, 1, 1⟩ false = .nein := by decide

end AustrianLawLean.Fragen.ArbeitBesondereBerufeRest
