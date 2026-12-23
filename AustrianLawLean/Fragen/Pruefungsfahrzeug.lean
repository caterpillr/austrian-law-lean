import AustrianLawLean.FSGPV.Pruefungsfahrzeug

/-!
# Fragen: Mit welchem Fahrzeug zur Fahrprüfung?

Beispielfragen an `FSGPV/Pruefungsfahrzeug.lean`. Die Antworten gelten im Modell (siehe Kopf der Datei). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Pruefungsfahrzeug

open AustrianLawLean.FSGPV.Pruefungsfahrzeug

/-- **Frage:** Darf ich die praktische Prüfung für den Motorradführerschein A2 auf einem Motorrad mit 300 ccm und 22 kW ablegen?
    **Antwort:** Ja, wenn es einspurig und ohne Beiwagen ist und in die Klasse A2 fällt, also höchstens 35 kW und höchstens 0,2 kW je Kilogramm Eigengewicht hat (§ 7 Abs 2 Z 1.2 Fahrprüfungsverordnung: mindestens 245 ccm und 20 kW).
    Bis Ende November 2020 waren 395 ccm nötig. Für die Klasse A reicht es nicht: Dort sind es 595 ccm, 50 kW und mehr als 175 kg. Die Werte stehen im Zulassungsschein; fragen Sie vor der Anmeldung in der Fahrschule nach, ob das
    Motorrad angenommen wird. -/
theorem frage_a2_mit_300_ccm :
    motorradGenuegt .A2 ⟨2026, 12, 23⟩ (benziner 300 22000 160 140) = .ja ∧
    motorradGenuegt .A2 ⟨2020, 11, 30⟩ (benziner 300 22000 160 140) = .nein ∧
    motorradGenuegt .A ⟨2026, 12, 23⟩ (benziner 300 22000 160 140) = .nein := by
  decide +kernel

/-- **Frage:** Geht die Prüfung für die Klasse A auch mit einem Elektromotorrad?
    **Antwort:** Ja, wenn es einspurig und ohne Beiwagen ist, mindestens 50 kW hat, mehr als 175 kg wiegt und mindestens 0,25 kW je Kilogramm leistet (§ 7 Abs 2 Z 1.3 Fahrprüfungsverordnung). Ein Hubraum ist dann nicht verlangt. Mit 45 kW reicht es nicht, auch wenn das
    Verhältnis passt: Dass die 50 kW auch für Elektromotorräder gelten, sagt die Verordnung nicht ausdrücklich, es ergibt sich aus der EU-Führerscheinrichtlinie; ein Gericht hat darüber, soweit gefunden, noch nicht entschieden.
    Klären Sie ein Motorrad unter 50 kW daher vorher mit der Fahrschule. -/
theorem frage_elektromotorrad_a :
    motorradGenuegt .A ⟨2026, 12, 23⟩ (elektromotorrad 60000 220 180) = .ja ∧
    motorradGenuegt .A ⟨2026, 12, 23⟩ (elektromotorrad 45000 178 180) = .nein := by
  decide +kernel

/-- **Frage:** Ich habe den B-Führerschein mit Schaltgetriebe gemacht und will jetzt die Prüfung für den Lkw (Klasse C) auf einem Fahrzeug ohne Kupplungspedal ablegen. Darf ich danach nur Automatik-Lkw fahren?
    **Antwort:** Nein. Es wird nicht eingeschränkt, weil die Prüfung für B mit Schaltgetriebe abgelegt wurde (§ 7 Abs 1 Fahrprüfungsverordnung). Eingeschränkt wird nur, wer noch für keine der Klassen B, BE, C, CE, C1, C1E, D, DE, D1
    oder D1E eine praktische Prüfung mit Schaltgetriebe abgelegt hat. Wer B auf Automatik, aber C1 mit Schaltgetriebe gemacht hat, wird also auch nicht eingeschränkt. -/
theorem frage_automatik_lkw :
    aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ .C (automatisch false false true) [.B] = .nein ∧
    aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ .C (automatisch false false true) [.C1] = .nein ∧
    aufAutomatikEingeschraenkt ⟨2026, 12, 23⟩ .C (automatisch false false true) [] = .ja := by
  decide +kernel

/-- **Frage:** Kann ich die Prüfung für den Traktorführerschein (Klasse F) mit unserem alten Traktor machen, der nur 25 km/h fährt?
    **Antwort:** Nein. Seit Oktober 2019 muss die Zugmaschine mindestens 30 km/h schnell sein (§ 7 Abs 3 Fahrprüfungsverordnung). Gefahren wird allein und mit einem zugelassenen, gebremsten Anhänger von mindestens 1000 kg. Die Bauartgeschwindigkeit steht
    in den Fahrzeugpapieren; ist der eigene Traktor zu langsam, fragen Sie die Fahrschule nach einem Prüfungsfahrzeug. -/
theorem frage_alter_traktor :
    fGenuegt ⟨2026, 12, 23⟩ (pruefungF 25 1500) = .nein ∧ fGenuegt ⟨2026, 12, 23⟩ (pruefungF 40 1500) = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.Pruefungsfahrzeug
