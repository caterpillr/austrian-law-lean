import AustrianLawLean.KAAZG.Arbeitszeit
import AustrianLawLean.BaeckAG.Arbeitszeit
import AustrianLawLean.BZG.Betriebszeiten

/-!
# Fragen zum Arbeitsrecht einzelner Berufe (KA-AZG, Bäckereiarbeiter/innengesetz, Sonn- und Feiertags-Betriebszeitengesetz)

Keine Rechtsauskunft. Siehe README.

Die Fassungen sind die vom 28. Dezember 2026. Wo ein Gesetz schweigt, steht „Offen“, nie „Nein“. Die Lesarten
stehen im Kopf der jeweiligen Module.
-/

namespace AustrianLawLean.Fragen.ArbeitBesondereBerufe

open AustrianLawLean

/-- **Frage:** Sie arbeiten in Österreich als Pflegekraft im Krankenhaus. Dürfen Sie ohne besondere Vereinbarung 14 Stunden am Stück arbeiten?
    **Antwort:** Nein. Die Tagesarbeitszeit darf 13 Stunden nicht überschreiten (§ 3 Abs 1 KA-AZG). Nur in außergewöhnlichen und unvorhersehbaren Fällen, etwa wenn die Betreuung von Patientinnen und Patienten nicht unterbrochen werden kann, gelten diese Grenzen nicht (§ 8 Abs 1). -/
example : KAAZG.tagesarbeitszeitEingehalten ⟨2026, 12, 29⟩ false false (14 * 60) = some false := by decide

/-- **Frage:** Darf Ihr verlängerter Dienst in einem österreichischen Krankenhaus 24 Stunden dauern?
    **Antwort:** Ja, wenn verlängerte Dienste durch Betriebsvereinbarung oder im Einvernehmen mit der Personalvertretung zugelassen sind. Ein verlängerter Dienst darf höchstens 25 Stunden dauern (§ 4 Abs 4 Z 1 KA-AZG). -/
example : KAAZG.tagesarbeitszeitEingehalten ⟨2026, 12, 29⟩ true true (24 * 60) = some true := by decide

/-- **Frage:** Darf Ihre Wochenarbeitszeit in einem österreichischen Krankenhaus im Durchschnitt 52 Stunden betragen, wenn nichts vereinbart wurde?
    **Antwort:** Nein. Ohne Betriebsvereinbarung oder Einvernehmen und ohne Ihre schriftliche Zustimmung bleibt es bei 48 Stunden im Durchschnitt (§ 4 Abs 4 Z 2 und Abs 4b KA-AZG). -/
example : KAAZG.wochenDurchschnittGrenze ⟨2026, 12, 28⟩ false = some 48 := by decide

/-- **Frage:** Sie arbeiten in einem österreichischen Krankenhaus. Gilt die Ausnahme auf 52 Stunden im Durchschnitt noch am 1. Juli 2028?
    **Antwort:** Nein. Die Ausnahme endet mit dem 30. Juni 2028 (§ 4 Abs 4b KA-AZG). -/
example : KAAZG.ausnahmeStundenAm ⟨2028, 7, 1⟩ = none := by decide

/-- **Frage:** Sie arbeiten in einer österreichischen Bäckerei. Dürfen Sie an einem Tag zehn Stunden arbeiten?
    **Antwort:** Ja, mit Überstunden bei erhöhtem Arbeitsbedarf. Normal sind es acht Stunden, mit Kollektivvertrag oder im Schichtbetrieb neun. Zur Ermöglichung des Schichtwechsels kann die Arbeitszeit bis zwölf Stunden dauern, und bei unaufschiebbaren Arbeiten gibt es weitere Ausnahmen. -/
example : BaeckAG.tagesmaxMitUeberstundenMin false = 600 := by decide

/-- **Frage:** Gilt Ihre Arbeit in einer österreichischen Bäckerei um 5.30 Uhr früh als Nachtarbeit?
    **Antwort:** Für die Nachtarbeit im Arbeitszeitrecht nein, denn die Nacht geht dort von 22 bis 5 Uhr. Für Ihre Ansprüche auf Untersuchungen ja, dort geht sie bis 6 Uhr. Einen Nachtzuschlag von 50 Prozent bekommen Sie um 5.30 Uhr trotzdem (§§ 5, 8a, 8b des Bäckereiarbeiter/innengesetzes). -/
example : BaeckAG.nachtNach8a 330 = false := by decide
example : BaeckAG.nachtNach8b 330 = true := by decide

/-- **Frage:** Muss in einer österreichischen Bäckerei Ihre Wochenendruhe spätestens am Samstag um 13 Uhr beginnen?
    **Antwort:** Ja, im Normalfall. Bei Abschlussarbeiten genügt 15 Uhr, im Schichtbetrieb 18 Uhr (§ 9 Abs 2 und 3). Für außergewöhnliche Fälle gibt es weitere Ausnahmen. -/
example : BaeckAG.wochenendruheEingehalten (BaeckAG.samstagUm 14 0) (7 * 1440 + 120) false false false = some false := by decide
example : BaeckAG.wochenendruheEingehalten (BaeckAG.samstagUm 14 0) (7 * 1440 + 120) true false false = some true := by decide

/-- **Frage:** Darf Ihr Geschäft in Österreich am Sonntag offen haben, wenn Sie dort nur einen Automaten für die Selbstbedienung betreiben?
    **Antwort:** Ja. Automaten für die Selbstbedienung sind nach § 2 Abs 1 Z 2 und Abs 2 des Sonn- und Feiertags-Betriebszeitengesetzes erlaubt. -/
example : BZG.darfOffenhalten .automat = true := by decide

/-- **Frage:** Sie führen in Österreich einen Betrieb. Dürfen Sie am Sonntag allein darin arbeiten, wenn Sie keine Kundschaft hereinlassen?
    **Antwort:** Ja, Ihre persönliche Arbeit in der Betriebsstätte ist erlaubt (§ 2 Abs 1 Z 4 lit a). Den Betrieb für Kundinnen und Kunden offen zu halten, ist damit nicht erlaubt (§ 2 Abs 2). -/
example : BZG.taetigkeitZulaessig .persoenlichInBetriebsstaette = true := by decide
example : BZG.darfOffenhalten .persoenlichInBetriebsstaette = false := by decide

/-- **Frage:** Können Sie in Österreich bestraft werden, wenn Ihr Betrieb am Sonntag ohne Verordnung für Kundschaft offen ist?
    **Antwort:** Ja, mit bis zu 726 Euro, wenn das Gesetz das Offenhalten nicht erlaubt und keine strengere Vorschrift greift (§ 4 Abs 1 Z 2). Für Gastgewerbe gelten die Strafen der Gewerbeordnung. -/
example : BZG.strafeOffenhaltenHoechstens (.betriebszeit false) true false = some 726 := by decide

end AustrianLawLean.Fragen.ArbeitBesondereBerufe
