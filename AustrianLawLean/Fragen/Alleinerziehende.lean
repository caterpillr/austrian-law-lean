import AustrianLawLean.UFAEG.Beguenstigte
import AustrianLawLean.UFAEG.Zuwendung

/-!
# Fragen: Unterstützungsfonds für Alleinerziehende

Beispielfragen an die Module von `UFAEG.Beguenstigte` und `UFAEG.Zuwendung` (Unterstützungsfondsgesetz –
Alleinerziehende, BGBl. I Nr. 44/2026). Die Antworten gelten im Modell (siehe Dateikopf der Module). Die Beträge
sind Beispielbeträge, keine Richtsätze. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Alleinerziehende

/-! ## Unterstützungsfonds für Alleinerziehende -/

open AustrianLawLean.UFAEG.Beguenstigte in
/-- **Frage:** Ich bin alleinerziehend mit einem Kind (geboren 2015). Der Vater zahlt keinen Unterhalt und ist nicht
    greifbar, Unterhaltsvorschuss bekomme ich nicht. Kann ich eine Zuwendung bekommen? (Annahmen: Stichtag
    23. 12. 2026, gemeinsamer Haushalt und Hauptwohnsitz in Österreich, das Kind und ich sind österreichische
    Staatsbürger, mein Einkommen liegt nicht über 2 768 Euro im Monat, keine Waisenleistung, das Kind ist nicht
    untergebracht.)
    **Antwort:** Ja, im Modell sind die Voraussetzungen erfüllt (das Einkommen ist hier als Annahme gesetzt). Einen
    Rechtsanspruch gibt es nicht (§ 5 Abs 4). -/
theorem frage_unterhalt_ausgeblieben : beguenstigt musterFall musterStichtag = .ja := by decide

open AustrianLawLean.UFAEG.Beguenstigte in
/-- **Frage:** Für mein Kind wird Unterhalt gezahlt, aber zu wenig. Bekomme ich eine laufende Zuwendung?
    **Antwort:** Nein. Nach § 4 Abs 2 Z 1 muss „kein Unterhalt“ geleistet werden; die ErläutRV 503 BlgNR XXVIII. GP
    sprechen von gänzlichem Ausbleiben. Eine Zuwendung in einem sozialen Härtefall abweichend von § 4 (§ 5 Abs 3)
    bleibt möglich; sie ist nicht modelliert. -/
theorem frage_unterhalt_geleistet :
    beguenstigt { musterFall with unterhaltGeleistet := true } musterStichtag = .nein := by decide

open AustrianLawLean.UFAEG.Beguenstigte in
/-- **Frage:** Meine Tochter ist 18 und in ihrer ersten Berufsausbildung; die Obsorge ist mit der Volljährigkeit
    weggefallen, bis dahin hatte ich sie. Zählt sie noch als Kind im Sinn des Gesetzes?
    **Antwort:** Ja, bis zur Vollendung des 19. Lebensjahres; die Obsorge verlangt § 2 Z 2 nur für Minderjährige, danach
    besteht die Kindeseigenschaft fort. -/
theorem frage_tochter_18 : kindGilt musterKind19 ⟨2026, 12, 23⟩ = true := by decide

open AustrianLawLean.UFAEG.Zuwendung in
/-- **Frage:** Ich verdiene 2026 2 800 Euro netto im Monat, meine Zuwendung läge bei 250 Euro (Beispielbetrag, kein
    Richtsatz), und ich habe keine Befreiung nach § 6 Abs 6. Bleibt etwas von der Zuwendung übrig?
    **Antwort:** Ja, im Modell 234 Euro im Monat: die Einkommensgrenze liegt bei 2 768 Euro, der Überschuss von
    32 Euro wird halbiert, das sind 16 Euro Abzug (§ 6 Abs 4). -/
theorem frage_einkommen_abschmelzung : monatsbetrag grenzeCent 25000 280000 = 23400 := by decide

open AustrianLawLean.UFAEG.Beguenstigte in
/-- **Frage:** Mein Sohn wird am 24. 12. 2026 neunzehn und ist noch in Ausbildung; eine Behinderung liegt nicht vor.
    Zählt er ab diesem Tag noch als Kind im Sinn des Gesetzes?
    **Antwort:** Nein, mit der Vollendung des 19. Lebensjahres endet die Verlängerung durch die Ausbildung (§ 2 Z 2). -/
theorem frage_sohn_19 : kindGilt musterKind19 ⟨2026, 12, 24⟩ = false := by decide

end AustrianLawLean.Fragen.Alleinerziehende
