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

/-- **Frage:** Gilt für Sie als Mitglied eines Theaters, dessen Urlaubsjahr am 31. Dezember 2010 begonnen hat, der Urlaubsanspruch dieses Gesetzes?
    **Antwort:** Nein, nach diesem Gesetz nicht (§ 46 Abs 1 Theaterarbeitsgesetz). Offen ist nur, ob für einen Schauspielervertrag § 46 Abs 3 greift; das ist hier nicht geprüft. -/
example : TAG.Urlaub.urlaubWerktage ⟨2010, 12, 31⟩ 1 = none := by decide

/-- **Frage:** Erhalten Sie als Mitglied eines Theaters nach einem Arbeitsunfall, der 60 Tage dauert, am 57. Tag der Verhinderung noch vollen Bezug?
    **Antwort:** Nein. Die Verlängerung des vollen Bezugs durch den Unfall ist auf zwei Wochen begrenzt; danach gibt es nur noch den halben Bezug (§ 9 Abs 1 Theaterarbeitsgesetz). Das gilt, wenn Sie nicht vorsätzlich oder grob fahrlässig verhindert sind. -/
example : TAG.Entgelt.stufe ⟨2020, 1, 1⟩ false true 60 57 = some .halb := by decide

/-- **Frage:** Erfüllt eine einzelne Woche Ruhe von 36 Stunden, die keinen ganzen freien Wochentag einschließt, die Wochenruhe am Theater?
    **Antwort:** Nein. Die Wochenruhe muss 36 Stunden betragen und einen ganzen Wochentag einschließen (§ 17 Abs 3 Theaterarbeitsgesetz). Eine Woche darf nur gekürzt werden, wenn innerhalb von 14 Tagen eine durchschnittliche Ruhe von 36 Stunden sichergestellt ist. -/
example : TAG.Ruhezeit.wochenruheEingehalten 36 false = false := by decide

/-- **Frage:** Ist eine Kündigung Ihres Bühnenarbeitsvertrags wirksam, die am Montag, dem 16. Februar 2026, bei Ihnen eingeht, wenn sie schriftlich erklärt wurde?
    **Antwort:** Offen. Der 15. Februar 2026 ist ein Sonntag. Das Gesetz sagt nicht, ob die Frist auf den nächsten Werktag verschoben wird; ob das allgemeine Recht etwas anderes sagt, ist nicht geprüft (§ 25 Abs 1 und 3 Theaterarbeitsgesetz). -/
example : TAG.Kuendigung.rechtzeitig ⟨2026, 2, 16⟩ ⟨2026, 2, 15⟩ = .offen := by decide

/-- **Frage:** Haben Sie als Mitglied eines Theaters, dessen Vertrag fünf Monate gedauert hat, bei einer Kündigung Anspruch auf freie Zeit?
    **Antwort:** Ja, auf mindestens acht Tage, auf einmal oder geteilt, auf Verlangen und bei fortbezahlten festen Bezügen. Ein Anspruch auf eine Pension mit Bescheinigung schließt das aus (§ 26 Abs 1 und 2 Theaterarbeitsgesetz). Der Zeitpunkt nach der Kündigung ist nicht geprüft. -/
example : TAG.Kuendigung.freizeitAnspruch 5 0 false = .ja := by decide

/-- **Frage:** Bekommen Sie als Gutsangestellte nach zwölf Monaten Dienstzeit bei Krankheit acht Wochen volles Entgelt?
    **Antwort:** Ja, wenn Sie die Krankheit nicht vorsätzlich oder durch grobe Fahrlässigkeit herbeigeführt haben. Ab einem Jahr Dienstzeit sind es acht Wochen; ab 15 Jahren zehn und ab 25 Jahren zwölf Wochen (§ 8 Abs 1 Gutsangestelltengesetz). -/
example : GutsAG.Entgelt.vollWochen ⟨2020, 1, 1⟩ 12 = some 8 := by decide

/-- **Frage:** Kann Ihr Gutsbetrieb Ihnen nach zwei Dienstjahren mit einer Frist von sechs Wochen kündigen?
    **Antwort:** Nein. Nach dem vollendeten zweiten Dienstjahr beträgt die Frist zwei Monate (§ 17 Abs 2 Gutsangestelltengesetz). -/
example : GutsAG.Kuendigung.dienstgeberFrist ⟨2024, 5, 1⟩ 24 = some (.monate 2) := by decide

/-- **Frage:** Bekommen Sie als Gutsangestellte, die nicht selbst gekündigt haben, nach 60 Monaten bei 3000 Euro Monatsentgelt eine Abfertigung von 9000 Euro?
    **Antwort:** Ja, wenn das alte Recht gilt (Vertragsbeginn vor dem 1. Jänner 2003, ohne abweichende Verordnung nach dem BMVG) und die Beendigung nach dem 30. Juni 2004 liegt: Dann ist es das Dreifache des Monatsentgelts (§ 22 Abs 1 und 7, § 41 Abs 2 Gutsangestelltengesetz). -/
example : GutsAG.Abfertigung.betragCent ⟨2010, 1, 1⟩ 60 300000 = some 900000 := by decide

/-- **Frage:** Gilt für Ihr Dienstverhältnis als Gutsangestellte, das am 1. Jänner 2003 begonnen hat, noch die Abfertigung nach dem Gutsangestelltengesetz?
    **Antwort:** Nein, sofern keine Verordnung nach dem Betrieblichen Mitarbeitervorsorgegesetz etwas anderes bestimmt. Liegt eine Abweichung nach dem BMVG vor, ist es offen (§ 41 Abs 2 Gutsangestelltengesetz). -/
example : GutsAG.Abfertigung.altesRechtAnwendbar ⟨2003, 1, 1⟩ false = .nein := by decide

end AustrianLawLean.Fragen.ArbeitBesondereBerufeRest
