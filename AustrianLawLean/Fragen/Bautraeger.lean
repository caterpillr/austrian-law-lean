import AustrianLawLean.BTVG.Ratenplan
import AustrianLawLean.BTVG.Ruecktritt
import AustrianLawLean.BTVG.Haftung
import AustrianLawLean.BTVG.Uebergang

/-!
# Fragen: Wohnung vom Bauträger

Beispielfragen an die Module zum Bauträgervertragsgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module) und für
Verträge, die nach dem 30. Juni 2008 geschlossen wurden (`BTVG.Uebergang.regime`); für ältere Verträge gelten andere Zahlen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bautraeger

/-! ## Wohnung vom Bauträger -/

open BTVG.Ratenplan in
/-- **Frage (Vertrag nach dem 30. Juni 2008):** Ich kaufe vom Bauträger eine noch zu errichtende Wohnung mit 70 m² Nutzfläche und muss vor der Fertigstellung insgesamt nur 10 000 Euro zahlen, den Rest danach. Gilt dafür das Bauträgervertragsgesetz?
    **Antwort:** Nein, im Modell nicht: Das BTVG gilt erst bei Zahlungen von mehr als 150 Euro pro Quadratmeter Nutzfläche vor der Fertigstellung (§ 1 Abs 1 BTVG), bei 70 m² also bei mehr als 10 500 Euro. Mitzuzählen sind alle Zahlungen, die vor der Fertigstellung vereinbart sind. Mit 10 500,01 Euro wäre es anwendbar. -/
theorem frage_anzahlung_unter_schwelle :
    anwendbar 1000000 7000 = false ∧ anwendbar 1050000 7000 = false ∧ anwendbar 1050001 7000 = true := by decide

open BTVG.Ratenplan in
/-- **Frage (Vertrag nach dem 30. Juni 2008):** Wir kaufen eine Wohnung um 300 000 Euro nach Ratenplan B, die Sicherung liegt vor. Rohbau und Dach sind fertig, die Rohinstallationen noch nicht. Der Bauträger verlangt, dass wir bis jetzt insgesamt 150 000 Euro gezahlt haben. Ist das zulässig?
    **Antwort:** Nein. Nach Ratenplan B sind bis dahin höchstens 10 und 30, zusammen 40 vom Hundert des Preises fällig (§ 10 Abs 2 Z 2 lit a und b BTVG), also 120 000 Euro. Die 30 000 Euro darüber wären eine verfrühte Zahlung, die man nach § 14 BTVG mit Zinsen von acht Prozentpunkten über dem Basiszinssatz zurückfordern kann; ist die nächste Rate inzwischen fällig geworden, bleiben nach dem OGH (RS0129152) nur die Zinsen bis dahin. Bei Wohnungseigentum ist angenommen, dass die Anmerkung nach § 40 Abs 2 WEG 2002 eingetragen ist; ohne sie wäre nichts fällig (§ 37 Abs 1 WEG 2002). -/
theorem frage_ratenplan_b_rohbau :
    pruefen (gesichert .b 30000000 15000000 .rohbauDach) = .ueberschritten ∧
    pruefen (gesichert .b 30000000 12000000 .rohbauDach) = .eingehalten := by decide

open BTVG.Ratenplan in
/-- **Frage (Vertrag nach dem 30. Juni 2008):** Wir kaufen eine Wohnung um 300 000 Euro nach Ratenplan B, die Sicherung liegt vor. Rohbau, Dach und Rohinstallationen sind fertig, die Fassade noch nicht. Der Bauträger verlangt, dass wir bis jetzt insgesamt 180 000 Euro gezahlt haben. Ist das zulässig?
    **Antwort:** Ja. Nach Ratenplan B sind bis zur Fertigstellung der Rohinstallationen höchstens 10, 30 und 20, zusammen 60 vom Hundert des Preises fällig (§ 10 Abs 2 Z 2 lit a bis c BTVG), bei 300 000 Euro also genau 180 000 Euro; ein Cent mehr wäre verfrüht. Annahme: Die Abschnitte sind der Reihe nach abgeschlossen (Baubeginn auf Grund einer rechtskräftigen Baubewilligung eingeschlossen) und es gibt keine Garantie nach lit g (die betrifft nur den Rest); bei Wohnungseigentum ist die Anmerkung nach § 40 Abs 2 WEG 2002 eingetragen (sonst wäre nach § 37 Abs 1 WEG 2002 nichts fällig). -/
theorem frage_ratenplan_b_rohinstallationen :
    pruefen (gesichert .b 30000000 18000000 .rohinstallationen) = .eingehalten ∧
    pruefen (gesichert .b 30000000 18000001 .rohinstallationen) = .ueberschritten := by decide

open BTVG.Ruecktritt in
/-- **Frage (Vertrag nach dem 30. Juni 2008):** Den Vertragsentwurf mit allen Angaben und die Belehrung über den Rücktritt habe ich erst 30 Tage nach Vertragsschluss schriftlich bekommen. Kann ich am 50. Tag nach Vertragsschluss noch zurücktreten?
    **Antwort:** Nein. Die Rücktrittsfrist von 14 Tagen beginnt zwar erst mit dem Erhalt, aber das Recht erlischt spätestens sechs Wochen nach dem Zustandekommen des Vertrags (§ 5 Abs 2 BTVG). Am 42. Tag ginge es noch (Zählung nach § 902 ABGB). Ob es am 43. bis 46. Tag noch geht, hängt davon ab, ob der 42. Tag ein Samstag, Sonntag oder Feiertag ist (dann rückt das Ende nach Art 5 des Fristenübereinkommens auf den nächsten Werktag); ohne Kalender (`pruefen`) kennt das Modell den Wochentag nicht und sagt `offen`, mit Kalender entscheidet `BTVG.Ruecktritt.pruefenKalender`. Das „Nein“ gilt für § 5 Abs 1 und 2; der Rücktritt wegen ausbleibender Wohnbauförderung (Abs 3) und Rechte nach anderen Bestimmungen (Abs 4 Satz 3) bleiben. -/
theorem frage_ruecktritt_sechs_wochen :
    pruefen none (some 30) 50 = .verspaetet ∧ pruefen none (some 30) 43 = .offen ∧
    pruefen none (some 30) 42 = .rechtzeitig := by decide

open BTVG.Ratenplan in
/-- **Frage (Vertrag nach dem 30. Juni 2008):** Die Gesamtanlage ist fertig, die Rate nach Fertigstellung der Gesamtanlage (§ 10 Abs 2 Z 2 lit f BTVG) ist nach Ratenplan B fällig (bei Wohnungseigentum mit eingetragener Anmerkung, § 37 Abs 1 WEG 2002). Der Bauträger behebt erhebliche Mängel in meiner Wohnung nicht, obwohl ich ihn arbeiten lasse. Muss ich als Verbraucher die Rate trotzdem zahlen?
    **Antwort:** Nein, unter der Annahme, dass die Mängel ins Gewicht fallen und das Zurückhalten keine Schikane ist (eine Wertung, die im Streit das Gericht trifft). Nach dem OGH (RS0129938, 1 Ob 121/14x) kann jedenfalls ein Verbraucher bei ins Gewicht fallenden Mängeln die letzte, bei Fertigstellung der Gesamtanlage fällige Kaufpreisrate nach § 1052 ABGB zurückhalten, bis der Bauträger sie behebt. Ob das auch für frühere Raten gilt, lässt das Modell offen (RS0134756: „kann sich auch […] erstrecken“); wie viel man zurückbehalten darf, rechnet es nicht. -/
theorem frage_letzte_rate_maengel :
    zahlungVerlangbar (pruefen (gesichert .b 30000000 29400000 .gesamtanlage)) true .ja true = .zurueckbehaltung ∧
    zahlungVerlangbar (pruefen (gesichert .b 30000000 21600000 .fassadeFenster)) false .ja true = .offen := by decide

open BTVG.Ratenplan in
/-- **Frage (Vertrag nach dem 30. Juni 2008):** Wie viel darf der Bauträger beim Baubeginn höchstens verlangen, bei 300 000 Euro Preis?
    **Antwort:** Nach Ratenplan A 15 %, also 45 000 Euro, nach Ratenplan B 10 %, also 30 000 Euro (§ 10 Abs 2 Z 1 und 2 lit a BTVG), und nur bei
    Baubeginn auf Grund einer rechtskräftigen Baubewilligung und nur, wenn die Sicherung vorliegt (§ 7 Abs 4). Bei Plan A und wenn die Wohnung
    dem dringenden Wohnbedürfnis dienen soll, braucht es außerdem eine Zusatzsicherheit (§ 9 Abs 4). Annahme: Sicherung liegt vor, bei
    Wohnungseigentum ist die Anmerkung nach § 40 Abs 2 WEG 2002 eingetragen (§ 37 Abs 1), keine Vereinbarung nach § 10 Abs 3. -/
theorem frage_baubeginn :
    pruefen (gesichert .a 30000000 4500000 .baubeginn) = .eingehalten ∧
    pruefen (gesichert .a 30000000 4500001 .baubeginn) = .ueberschritten ∧
    pruefen (gesichert .b 30000000 3000000 .baubeginn) = .eingehalten ∧
    pruefen (gesichert .b 30000000 3000001 .baubeginn) = .ueberschritten := by decide

open BTVG.Haftung in
/-- **Frage (Vertrag nach dem 30. Juni 2008):** Ich habe am 3. März 2027 eine Rate zu früh bezahlt. Kann ich sie zurückverlangen, und wie
    lange?
    **Antwort:** Zurückfordern kann man, was entgegen dem BTVG geleistet wurde, mit Zinsen von acht Prozentpunkten über dem Basiszinssatz
    ab dem Zahlungstag (§ 14 Abs 1 BTVG). Ist die Rate inzwischen fällig geworden, bleiben nach dem OGH (RS0129152) nur die Zinsen bis dahin.
    Der Anspruch verjährt in drei Jahren (§ 14 Abs 2), laut OGH (RS0132451) ab der Zahlung: bis 4. März 2030 (der 3. ist ein Sonntag). Im
    Voraus kann darauf nicht verzichtet werden. -/
theorem frage_zu_frueh_gezahlt :
    rueckforderungRechtzeitig .offen ⟨2027, 3, 3⟩ ⟨2030, 3, 4⟩ = .ja ∧
    rueckforderungRechtzeitig .offen ⟨2027, 3, 3⟩ ⟨2030, 3, 5⟩ = .nein ∧ verzichtWirksam true = some false := by decide

open BTVG.Uebergang in
/-- **Frage:** Mein Bauträgervertrag ist von Anfang 2007. Gelten die Ratenpläne A und B?
    **Antwort:** Nein. Für Verträge bis 30. Juni 2008 gilt noch der alte Ratenplan: bei Eigentum oder Wohnungseigentum 30 % zu Baubeginn und
    40 % des Restbetrags nach Rohbau und Dach, zusammen 58 % (ohne vorzeitige Übernahme; § 10 Abs 2 BTVG alt); Ratenpläne A und B gibt es erst für Verträge ab 1. Juli
    2008. -/
theorem frage_alter_vertrag :
    hoechstAnteilAm ⟨2007, 1, 15⟩ .eigentumOderWohnungseigentum false none .rohbauDach = some 5800 ∧
    ratenplanPruefenAm ⟨2007, 1, 15⟩ (BTVG.Ratenplan.muster .b 1) = none := by decide

end AustrianLawLean.Fragen.Bautraeger
