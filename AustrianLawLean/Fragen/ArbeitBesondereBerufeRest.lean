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

/-- **Frage:** Haben Sie als Mitglied eines österreichischen Theaters im siebten Arbeitsjahr, das im Jahr 2019 begonnen hat, Anspruch auf sechs Wochen Urlaub?
    **Antwort:** Ja. Der Anspruch erreicht im siebten begonnenen Arbeitsjahr das Höchstausmaß von 36 Werktagen, also sechs Wochen (§ 15 Abs 1 Theaterarbeitsgesetz). -/
example : TAG.Urlaub.urlaubWerktage ⟨2019, 9, 1⟩ 7 = some 36 := by decide

/-- **Frage:** Gilt für Sie als Mitglied eines Theaters in Österreich, dessen Urlaubsjahr am 31. Dezember 2010 begonnen hat, der Urlaubsanspruch dieses Gesetzes?
    **Antwort:** Nein. Für dieses Urlaubsjahr gelten noch § 18 Abs 1 und 2 des Schauspielergesetzes (§ 46 Abs 1 und 4 Theaterarbeitsgesetz). -/
example : TAG.Urlaub.urlaubWerktage ⟨2010, 12, 31⟩ 1 = none := by decide

/-- **Frage:** Erhalten Sie als Mitglied eines Theaters in Österreich nach einem Arbeitsunfall, der 60 Tage dauert, am 57. Tag der Verhinderung noch vollen Bezug?
    **Antwort:** Nein. Die Verlängerung des vollen Bezugs durch den Unfall ist auf zwei Wochen begrenzt; danach gibt es nur noch den halben Bezug (§ 9 Abs 1 Theaterarbeitsgesetz). Das gilt, wenn Sie nicht vorsätzlich oder grob fahrlässig verhindert sind. -/
example : TAG.Entgelt.stufe ⟨2020, 1, 1⟩ false true 60 57 = some .halb := by decide

/-- **Frage:** Erfüllt eine einzelne Woche Ruhe von 36 Stunden, die keinen ganzen freien Wochentag einschließt, die Wochenruhe an einem österreichischen Theater?
    **Antwort:** Nein. Die Wochenruhe muss 36 Stunden betragen und einen ganzen Wochentag einschließen (§ 17 Abs 3 Theaterarbeitsgesetz). Eine Woche darf nur gekürzt werden, wenn innerhalb von 14 Tagen eine durchschnittliche Ruhe von 36 Stunden sichergestellt ist. -/
example : TAG.Ruhezeit.wochenruheEingehalten 36 false = false := by decide

/-- **Frage:** Ihr österreichischer Bühnenarbeitsvertrag läuft länger als ein Jahr und erlaubt beiden Seiten die Kündigung. Der Vertrag verlangt keinen früheren Zugang als das Gesetz. Ist eine schriftliche Kündigung rechtzeitig, die am Montag, dem 16. Februar 2026, bei Ihnen eingeht?
    **Antwort:** Das ist offen. Der 15. Februar 2026 ist ein Sonntag, und das Gesetz sagt nicht, ob die Frist dann bis Montag läuft. Ab Dienstag wäre die Kündigung verspätet (§ 25 Abs 1 und 3 Theaterarbeitsgesetz). -/
example : TAG.Kuendigung.kuendigungWirksam true true (some ⟨2026, 2, 15⟩) ⟨2026, 2, 16⟩ 2026 = .offen ∧
    TAG.Kuendigung.kuendigungWirksam true true (some ⟨2026, 2, 15⟩) ⟨2026, 2, 17⟩ 2026 = .nein := by decide

/-- **Frage:** Sie sind Mitglied eines Theaters in Österreich, Ihr Vertrag ist für fünf Monate geschlossen. Haben Sie in der letzten Spielzeit vor Vertragsende Anspruch auf freie Zeit?
    **Antwort:** Ja, auf Verlangen mindestens acht Tage, auf einmal oder geteilt, bei Weiterzahlung der festen Bezüge. Anders ist es bei einem Pensionsanspruch mit Bescheinigung über die vorläufige Krankenversicherung oder wenn ein Kollektivvertrag Abweichendes regelt (§ 26 Theaterarbeitsgesetz). -/
example : TAG.Kuendigung.freizeitAnspruch 5 0 true true false = .ja := by decide

/-- **Frage:** Bekommen Sie als Gutsangestellte in Österreich nach zwölf Monaten Dienstzeit bei Krankheit acht Wochen volles Entgelt?
    **Antwort:** Ja, wenn Sie die Krankheit nicht vorsätzlich oder durch grobe Fahrlässigkeit herbeigeführt haben. Ab einem Jahr Dienstzeit sind es acht Wochen; ab 15 Jahren zehn und ab 25 Jahren zwölf Wochen (§ 8 Abs 1 Gutsangestelltengesetz). -/
example : GutsAG.Entgelt.vollWochen ⟨2020, 1, 1⟩ 12 = some 8 := by decide

/-- **Frage:** Kann Ihr Gutsbetrieb in Österreich Ihnen nach zwei Dienstjahren mit einer Frist von sechs Wochen kündigen?
    **Antwort:** Nein. Nach dem vollendeten zweiten Dienstjahr beträgt die Frist zwei Monate (§ 17 Abs 2 Gutsangestelltengesetz). -/
example : GutsAG.Kuendigung.dienstgeberFrist ⟨2024, 5, 1⟩ 24 = some (.monate 2) := by decide

/-- **Frage:** Sie haben als Gutsangestellte in Österreich weder selbst gekündigt, noch sind Sie ohne wichtigen Grund ausgetreten oder aus eigenem Verschulden entlassen worden. Ihr Betrieb wird weder aufgelöst noch an einen anderen übertragen, dessen Angebot zur Fortsetzung Sie ablehnen. Bekommen Sie nach 60 Monaten bei 3000 Euro Monatsentgelt eine Abfertigung von 9000 Euro?
    **Antwort:** Ja, wenn das alte Recht gilt (Vertragsbeginn vor dem 1. Jänner 2003, ohne abweichende Verordnung und ohne Übertrittsvereinbarung nach § 47 BMVG; zur Vereinbarung als Analogie OGH 8 ObA 31/08d) und die Beendigung nach dem 30. Juni 2004 liegt: Dann ist es das Dreifache des Monatsentgelts (§ 22 Abs 1 und 7, § 41 Abs 2 Gutsangestelltengesetz). -/
example : GutsAG.Abfertigung.ausgeschlossenNach22Abs7 false false false false false = .nein ∧
    GutsAG.Abfertigung.betragCent ⟨2010, 1, 1⟩ 60 300000 = some 900000 := by decide

/-- **Frage:** Gilt für Ihr Dienstverhältnis als Gutsangestellte in Österreich, das am 1. Jänner 2003 begonnen hat, noch die Abfertigung nach dem Gutsangestelltengesetz?
    **Antwort:** Nein, sofern keine Verordnung nach dem Betrieblichen Mitarbeitervorsorgegesetz etwas anderes bestimmt. Liegt eine Abweichung nach dem BMVG vor, ist es offen (§ 41 Abs 2 Gutsangestelltengesetz). -/
example : GutsAG.Abfertigung.altesRechtAnwendbar ⟨2003, 1, 1⟩ false = .nein := by decide

end AustrianLawLean.Fragen.ArbeitBesondereBerufeRest
