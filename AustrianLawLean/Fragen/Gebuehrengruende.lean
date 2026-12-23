import AustrianLawLean.GemeindeAbg.Wasser

/-!
# Fragen: Kanal- und Wassergebühren über den Kosten

Fragen zur Höhe der Benützungsgebühren nach § 17 Abs 3 Z 4 FAG 2024 in der Auslegung des VfGH (B260/01, V76/2023 ua), Modell
`GemeindeAbg.Kanal`. „Jahreserfordernis“ meint die jährlichen Kosten von Erhaltung, Betrieb, Verzinsung und Tilgung. Geprüft wird nur die
Höhe des gesamten Ertrags, nicht die Aufteilung auf die Benützer. Stand: 23. Dezember 2026; gilt für das FAG 2024 (seit 1. Jänner 2024).
Wer eine Gebühr für zu hoch hält: Gegen die Vorschreibung (Bescheid) steht das Rechtsmittel offen, das die Rechtsmittelbelehrung des Bescheides nennt, innerhalb
der dort genannten Frist; die Verordnung selbst prüft der VfGH (Art 139 B-VG), wie in V76/2023 ua auf Antrag eines Gerichtes. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gebuehrengruende

open GemeindeAbg.Kanal

/-- **Frage:** Eine oberösterreichische Gemeinde nimmt mit ihren Wassergebühren das Anderthalbfache der Kosten ein und kann nicht sagen, wofür der Überschuss dient. Ist das erlaubt, weil es unter dem Doppelten bleibt?
    **Antwort:** Nein, unter der Annahme, dass es keinen Grund mit innerem Zusammenhang zur Wasserversorgung gibt. Der VfGH hat Bestimmungen von Kanal- und Wassergebührenordnungen auch deshalb als gesetzwidrig erkannt, weil aus den Verordnungsakten nicht hervorging, wofür die Überschüsse verwendet werden (V76/2023 ua). -/
theorem frage_ueberschuss_ohne_zweck : fagHoehe 10000000 15000000 .nein = .nein := by decide

/-- **Frage:** Dürfen die Kanalgebühren 17,5 % über den Kosten liegen, wenn der Überschuss Folgekosten des Kanalbaus deckt?
    **Antwort:** Ja, was die Höhe des Ertrags betrifft, unter der Annahme, dass dieser Zusammenhang besteht und der Zweck aus den Verordnungsakten erkennbar ist (das zweite folgert das Modell aus V76/2023 ua; in B260/01 genügte das unwidersprochene Vorbringen der Gemeinde). Höhe und Widmung wie in VfGH B260/01, wo sie auf dem unwidersprochen gebliebenen Vorbringen der Gemeinde beruhten. -/
theorem frage_folgekosten : fagHoehe 10000000 11750000 .ja = .ja := by decide

/-- **Frage:** Eine Gemeinde hebt Kanalgebühren vom Anderthalbfachen der Kosten ein. Mehr ist nicht bekannt. Ist die Höhe gedeckt?
    **Antwort:** Offen. Es kommt darauf an, ob die Gründe für den Überschuss mit der Kanalanlage zusammenhängen; der VfGH beurteilt das im Einzelfall nach dem Gesamtbild über einen längeren Zeitraum. -/
theorem frage_grund_unbekannt : fagHoehe 10000000 15000000 = .offen := by decide

/-- **Frage:** Kann ein guter Zweck Gebühren rechtfertigen, die mehr als das Doppelte der Kosten einbringen?
    **Antwort:** Nein, nach der bundesgesetzlichen Ermächtigung nicht: Über dem doppelten Jahreserfordernis deckt § 17 Abs 3 Z 4 FAG 2024 die Gebühr nicht, auch wenn der Zweck mit der Einrichtung zusammenhängt. Eine weitergehende landesgesetzliche Ermächtigung ist hier nicht berücksichtigt. -/
theorem frage_ueber_dem_doppelten (z : Grundlagen.Wertung.Wertung) : fagHoehe 10000000 20000001 z = .nein :=
  (fagHoehe_nein_gdw _ _ _).2 (Or.inl (by decide))

end AustrianLawLean.Fragen.Gebuehrengruende
