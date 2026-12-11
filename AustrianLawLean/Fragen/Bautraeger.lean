import AustrianLawLean.BTVG.Ratenplan
import AustrianLawLean.BTVG.Ruecktritt

/-!
# Fragen: Wohnung vom Bauträger

Beispielfragen an die Module zum Bauträgervertragsgesetz (`BTVG.Ratenplan`, `BTVG.Ruecktritt`). Die Antworten gelten im
Modell (siehe Dateikopf der Module) und für Verträge, die nach dem 31. Juli 2010 geschlossen wurden. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.Bautraeger

/-! ## Wohnung vom Bauträger -/

open BTVG.Ratenplan in
/-- **Frage:** Ich kaufe vom Bauträger eine noch zu errichtende Wohnung mit 70 m² Nutzfläche und muss vor der Fertigstellung insgesamt nur 10 000 Euro zahlen, den Rest danach. Gilt dafür das Bauträgervertragsgesetz?
    **Antwort:** Nein, im Modell nicht: Das BTVG gilt erst bei Zahlungen von mehr als 150 Euro pro Quadratmeter Nutzfläche vor der Fertigstellung (§ 1 Abs 1 BTVG), bei 70 m² also bei mehr als 10 500 Euro. Mitzuzählen sind alle Zahlungen, die vor der Fertigstellung vereinbart sind. Mit 10 500,01 Euro wäre es anwendbar. -/
theorem frage_anzahlung_unter_schwelle :
    anwendbar 1000000 7000 = false ∧ anwendbar 1050000 7000 = false ∧ anwendbar 1050001 7000 = true := by decide

open BTVG.Ratenplan in
/-- **Frage:** Wir kaufen eine Wohnung um 300 000 Euro nach Ratenplan B, die Sicherung liegt vor. Rohbau und Dach sind fertig, die Rohinstallationen noch nicht. Der Bauträger verlangt, dass wir bis jetzt insgesamt 150 000 Euro gezahlt haben. Ist das zulässig?
    **Antwort:** Nein. Nach Ratenplan B sind bis dahin höchstens 10 und 30, zusammen 40 vom Hundert des Preises fällig (§ 10 Abs 2 Z 2 lit a und b BTVG), also 120 000 Euro. Die 30 000 Euro darüber wären eine verfrühte Zahlung, die man nach § 14 BTVG mit Zinsen von acht Prozentpunkten über dem Basiszinssatz zurückfordern kann; ist die nächste Rate inzwischen fällig geworden, bleiben nach dem OGH (RS0129152) nur die Zinsen bis dahin. -/
theorem frage_ratenplan_b_rohbau :
    pruefen (gesichert .b 30000000 15000000 .rohbauDach) = .ueberschritten ∧
    pruefen (gesichert .b 30000000 12000000 .rohbauDach) = .eingehalten := by decide

open BTVG.Ratenplan in
/-- **Frage:** Wir kaufen eine Wohnung um 300 000 Euro nach Ratenplan B, die Sicherung liegt vor, eine Garantie für die
    Gewährleistung gibt es nicht. Rohbau, Dach und Rohinstallationen sind fertig, die Fassade noch nicht. Der Bauträger verlangt,
    dass wir bis jetzt insgesamt 180 000 Euro gezahlt haben. Ist das zulässig?
    **Antwort:** Ja. Nach Ratenplan B sind nach Fertigstellung der Rohinstallationen höchstens 10, 30 und 20, zusammen 60 vom
    Hundert des Preises fällig (§ 10 Abs 2 Z 2 lit a bis c BTVG), bei 300 000 Euro genau 180 000 Euro. Ein Cent mehr wäre
    nicht fällig. Ob der Bauabschnitt wirklich fertiggestellt ist, nimmt die Frage an; das Modell prüft es nicht. -/
theorem frage_ratenplan_b_rohinstallationen :
    pruefen (gesichert .b 30000000 18000000 .rohinstallationen) = .eingehalten ∧
    pruefen (gesichert .b 30000000 18000001 .rohinstallationen) = .ueberschritten := by decide

open BTVG.Ruecktritt in
/-- **Frage:** Den Vertragsentwurf mit allen Angaben und die Belehrung über den Rücktritt habe ich erst 30 Tage nach Vertragsschluss schriftlich bekommen. Kann ich am 50. Tag nach Vertragsschluss noch zurücktreten?
    **Antwort:** Nein. Die Rücktrittsfrist von 14 Tagen beginnt zwar erst mit dem Erhalt, aber das Recht erlischt spätestens sechs Wochen nach dem Zustandekommen des Vertrags (§ 5 Abs 2 BTVG). Am 42. Tag ginge es noch (Zählung nach § 902 ABGB). Ob es am 43. bis 46. Tag noch geht, sagt die bloße Tageszählung nicht: Es hängt davon ab, ob der 42. Tag ein Samstag, Sonntag oder Feiertag ist und ob sich das Ende dann nach Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen verlängert (mit dem Datum des Vertrags rechnet das die nächste Frage). -/
theorem frage_ruecktritt_sechs_wochen :
    pruefen none (some 30) 50 = .verspaetet ∧ pruefen none (some 30) 43 = .offen ∧
    pruefen none (some 30) 42 = .rechtzeitig := by decide

open BTVG.Ruecktritt in
/-- **Frage:** Wir haben den Bauträgervertrag am Freitag, 11. Dezember 2026, unterschrieben; die Information nach § 5 Abs 1
    BTVG kam erst zwei Tage vor der Unterschrift, die Belehrung über den Rücktritt am Tag der Unterschrift. Bis wann können wir
    zurücktreten?
    **Antwort:** Offen für den 26. bis 28. Dezember, sonst entschieden. Die 14 Tage nach § 5 Abs 2 BTVG enden nach § 902 ABGB am
    Freitag, 25. Dezember; bis dahin ist der Rücktritt rechtzeitig (bei dieser Zählung; ob der Tag der Belehrung mitzählt, ist
    nicht entschieden, siehe den Kopf von `BTVG/Ruecktritt.lean`). Weil der 25. Dezember ein Feiertag ist (und der 26. ein
    Feiertag, der 27. ein Sonntag), wird die Frist nach Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen bis
    Montag, 28. Dezember verlängert, wenn diese Regel für die gesetzliche Rücktrittsfrist gilt; das entscheidet das Modell nicht
    (der OGH wendet die Verlängerung nach § 903 Satz 3 ABGB „für alle materiell-rechtlichen Fristen“ an, 9 ObA 149/15z; eine
    Entscheidung zum BTVG fand sich nicht). Am 29. Dezember ist es zu spät. -/
theorem frage_ruecktritt_weihnachten :
    pruefenAm (lageAm 2026 12 11) ⟨2026, 12, 25⟩ = .rechtzeitig ∧
    pruefenAm (lageAm 2026 12 11) ⟨2026, 12, 28⟩ = .offen ∧
    pruefenAm { lageAm 2026 12 11 with verschiebungFrist := .ja } ⟨2026, 12, 28⟩ = .rechtzeitig ∧
    pruefenAm (lageAm 2026 12 11) ⟨2026, 12, 29⟩ = .verspaetet := by decide

open BTVG.Ratenplan in
/-- **Frage:** Die Gesamtanlage ist fertig, die Rate nach Fertigstellung der Gesamtanlage (§ 10 Abs 2 Z 2 lit f BTVG) ist nach Ratenplan B fällig. Der Bauträger behebt erhebliche Mängel in meiner Wohnung nicht, obwohl ich ihn arbeiten lasse. Muss ich als Verbraucher die Rate trotzdem zahlen?
    **Antwort:** Nein, unter der Annahme, dass die Mängel ins Gewicht fallen und das Zurückhalten keine Schikane ist (eine Wertung, die im Streit das Gericht trifft). Nach dem OGH (RS0129938, 1 Ob 121/14x) kann jedenfalls ein Verbraucher bei ins Gewicht fallenden Mängeln die letzte, bei Fertigstellung der Gesamtanlage fällige Kaufpreisrate nach § 1052 ABGB zurückhalten, bis der Bauträger sie behebt. Ob das auch für frühere Raten gilt, lässt das Modell offen (RS0134756: „kann sich auch […] erstrecken“); wie viel man zurückbehalten darf, rechnet es nicht. -/
theorem frage_letzte_rate_maengel :
    zahlungVerlangbar (pruefen (gesichert .b 30000000 29400000 .gesamtanlage)) true .ja true = .zurueckbehaltung ∧
    zahlungVerlangbar (pruefen (gesichert .b 30000000 21600000 .fassadeFenster)) false .ja true = .offen := by decide

end AustrianLawLean.Fragen.Bautraeger
