import AustrianLawLean.KAAZG.Arbeitszeit
import AustrianLawLean.BaeckAG.Arbeitszeit
import AustrianLawLean.BZG.Betriebszeiten

/-!
# Fragen zum Arbeitsrecht einzelner Berufe (KA-AZG, Bäckereiarbeiter/innengesetz, Sonn- und Feiertags-Betriebszeitengesetz)

Keine Rechtsauskunft. Siehe README.

Die Fassungen sind die vom 29. Dezember 2026. Wo ein Gesetz schweigt, steht „Offen“, nie „Nein“. Die Lesarten
stehen im Kopf der jeweiligen Module.
-/

namespace AustrianLawLean.Fragen.ArbeitBesondereBerufe

open AustrianLawLean

/-- **Frage:** Darf im Krankenhaus eine Pflegekraft ohne besondere Vereinbarung 14 Stunden am Stück arbeiten?
    **Antwort:** Nein. Die Tagesarbeitszeit darf 13 Stunden nicht überschreiten (§ 3 Abs 1 KA-AZG). -/
example : KAAZG.tagesarbeitszeitEingehalten ⟨2026, 12, 29⟩ false false (14 * 60) = some false := by decide

/-- **Frage:** Darf im Krankenhaus ein verlängerter Dienst 24 Stunden dauern?
    **Antwort:** Ja, wenn verlängerte Dienste zugelassen sind (Betriebsvereinbarung oder Einvernehmen mit der Personalvertretung).
    Ein verlängerter Dienst darf höchstens 25 Stunden dauern (§ 4 Abs 4 Z 1 KA-AZG; eine Ausnahme nach § 8 Abs 3 ist nicht geprüft). -/
example : KAAZG.tagesarbeitszeitEingehalten ⟨2026, 12, 29⟩ true true (24 * 60) = some true := by decide

/-- **Frage:** Darf im Krankenhaus die Wochenarbeitszeit im Durchschnitt 52 Stunden betragen, wenn niemand etwas vereinbart hat?
    **Antwort:** Nein. Bei verlängerten Diensten bleibt es bei 48 Stunden im Durchschnitt, wenn keine Betriebsvereinbarung
    oder Einvernehmen und keine schriftliche Zustimmung der Person vorliegen (§ 4 Abs 4 Z 2 und Abs 4b KA-AZG). -/
example : KAAZG.wochenDurchschnittGrenze ⟨2026, 12, 28⟩ false = some 48 := by decide

/-- **Frage:** Gilt die Ausnahme auf 52 Stunden im Durchschnitt auch noch am 1. Juli 2028?
    **Antwort:** Nein. Nach dem Wortlaut des § 4 Abs 4b KA-AZG endet die Ausnahme mit dem 30. Juni 2028
    (Lesart für den Beginn der 52 Stunden, siehe Modul). -/
example : KAAZG.ausnahmeStundenAm ⟨2028, 7, 1⟩ = none := by decide

/-- **Frage:** Darf in einer Bäckerei eine Arbeitnehmerin an einem Tag zehn Stunden arbeiten?
    **Antwort:** Ja, aber nur als Überstunden bei erhöhtem Arbeitsbedarf; zehn Stunden sind die Grenze für Überstunden nach
    § 3 Abs 1 des Bäckereiarbeiter/innengesetzes. Ohne Kollektivvertrag und Schichtbetrieb liegt die Tagesgrenze bei acht Stunden,
    mit zwei Überstunden also bei zehn. Aus Anlass des Schichtwechsels kann die Tagesarbeitszeit nach § 2 Abs 5 bis zwölf Stunden
    betragen (nicht modelliert). -/
example : BaeckAG.tagesmaxMitUeberstundenMin false = 600 := by decide

/-- **Frage:** Gilt eine Arbeit in einer Bäckerei um 5.30 Uhr früh als Nachtarbeit?
    **Antwort:** Nein für die Nachtarbeit nach § 8a Abs 1 (Nacht von 22 bis 5 Uhr). Ja für die Untersuchungsansprüche nach
    § 8b Abs 2 Z 1 (Nacht von 22 bis 6 Uhr). Der Nachtzuschlag nach § 5 beträgt um 5.30 Uhr 50 vH. -/
example : BaeckAG.nachtNach8a 330 = false := by decide
example : BaeckAG.nachtNach8b 330 = true := by decide

/-- **Frage:** Muss in einer Bäckerei die Wochenendruhe spätestens am Samstag um 13 Uhr beginnen?
    **Antwort:** Ja, im Normalfall. Nach § 9 Abs 2 beginnt sie spätestens am Samstag um 13 Uhr; bei Abschlussarbeiten um 15 Uhr,
    im Schichtbetrieb nach § 9 Abs 3 um 18 Uhr. Ausnahmen nach § 17 sind nicht geprüft. -/
example : BaeckAG.wochenendruheEingehalten (BaeckAG.samstagUm 14 0) (7 * 1440 + 120) false false false = some false := by decide
example : BaeckAG.wochenendruheEingehalten (BaeckAG.samstagUm 14 0) (7 * 1440 + 120) true false false = some true := by decide

/-- **Frage:** Darf ein Geschäft am Sonntag offen haben, wenn es nur einen Automaten für die Selbstbedienung der Kundschaft betreibt?
    **Antwort:** Ja. Automaten für die Selbstbedienung sind nach § 2 Abs 1 Z 2 und Abs 2 des Sonn- und Feiertags-Betriebszeitengesetzes erlaubt. -/
example : BZG.darfOffenhalten .automat = true := by decide

/-- **Frage:** Darf der Inhaber eines Betriebs am Sonntag allein im Betrieb arbeiten, wenn er keine Kundschaft hereinlässt?
    **Antwort:** Ja, die persönliche Arbeit in der Betriebsstätte ist nach § 2 Abs 1 Z 4 lit a zulässig. Den Betrieb für
    Kundinnen und Kunden offen zu halten, ist damit nicht erlaubt (§ 2 Abs 2). -/
example : BZG.taetigkeitZulaessig .persoenlichInBetriebsstaette = true := by decide
example : BZG.darfOffenhalten .persoenlichInBetriebsstaette = false := by decide

/-- **Frage:** Kann ein Betrieb am Sonntag bestraft werden, der ohne Verordnung für Kundinnen und Kunden offen ist?
    **Antwort:** Ja, bis zu 726 Euro, wenn der Betrieb nach § 2 nicht offen sein darf und weder strengeres Arbeitsrecht noch eine
    andere Vorschrift strenger straft (§ 4 Abs 1 Z 2). Gastgewerbe ist nach der Gewerbeordnung zu ahnden; Verordnungen nach § 3 sind
    nicht geprüft. -/
example : BZG.strafeOffenhaltenHoechstens (.betriebszeit false) true false = some 726 := by decide

end AustrianLawLean.Fragen.ArbeitBesondereBerufe
