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
    auffindbar. Habe ich Anspruch auf eine Zuwendung, wenn ich mit dem Kind in Österreich lebe und österreichische
    Staatsbürgerin bin? (Annahme: Wir leben im gemeinsamen Haushalt, der Hauptwohnsitz ist in Österreich.)
    **Antwort:** Ja, im Modell sind Sie begünstigt. Auf die Zuwendung besteht aber kein Rechtsanspruch (§ 5 Abs 4
    des Gesetzes), die Höhe und die Bewilligung sind eine Entscheidung des Fonds. -/
theorem frage_unterhalt_ausgeblieben : beguenstigt musterFall musterStichtag = .ja := by decide

open AustrianLawLean.UFAEG.Beguenstigte in
/-- **Frage:** Für mein Kind wird Unterhalt gezahlt, aber nur unregelmäßig. Bekomme ich eine Zuwendung?
    (Annahme: Der Unterhalt wird geleistet, auch wenn er nicht vollständig ist.)
    **Antwort:** Nein, im Modell ist die Zuwendung ausgeschlossen, solange für das Kind Unterhalt geleistet wird;
    die Frage, ob der Unterhalt ausreicht, ist für das Modell nicht offen (§ 4 Abs 2 Z 1). -/
theorem frage_unterhalt_geleistet :
    beguenstigt { musterFall with unterhaltGeleistet := true } musterStichtag = .nein := by decide

open AustrianLawLean.UFAEG.Zuwendung in
/-- **Frage:** Ich verdiene 2 800 Euro netto im Monat, meine Zuwendung läge bei 250 Euro (Beispielbetrag, kein
    Richtsatz). Bleibt etwas von der Zuwendung übrig?
    **Antwort:** Ja, im Modell 234 Euro im Monat: die Einkommensgrenze liegt bei 2 768 Euro, der Überschuss von
    32 Euro wird halbiert, das sind 16 Euro Abzug (§ 6 Abs 4). -/
theorem frage_einkommen_abschmelzung : monatsbetrag grenzeCent 25000 280000 = 23400 := by decide

open AustrianLawLean.UFAEG.Beguenstigte in
/-- **Frage:** Mein Sohn ist am 24. 12. 2026 neunzehn Jahre alt geworden und noch in Ausbildung. Zählt er noch als
    Kind im Sinn des Gesetzes?
    **Antwort:** Nein, vom 19. Geburtstag an nicht mehr. Am Tag davor (23. 12. 2026) zählte er noch als Kind (§ 2 Z 2
    zweiter Satz: Erstausbildung bis zur Vollendung des 19. Lebensjahres). -/
theorem frage_sohn_19 : kindGilt musterKind19 ⟨2026, 12, 24⟩ = false := by decide

end AustrianLawLean.Fragen.Alleinerziehende
