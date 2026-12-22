import AustrianLawLean.UGB.OGGeschaeftsfuehrungAllaussagen

/-!
# Fragen: Geschäftsführung der offenen Gesellschaft (§§ 114 bis 118 UGB)

Beispielfragen an `UGB.OGGeschaeftsfuehrungAllaussagen`. Die Antworten gelten im Modell (Wertungen und Lesarten im Dateikopf von
`UGB.OGGeschaeftsfuehrung`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OGGeschaeftsfuehrungAllaussagen

open AustrianLawLean.UGB.OGGeschaeftsfuehrung

/-- **Frage:** In unserer offenen Gesellschaft mit drei Gesellschaftern (1, 2, 3) steht im Gesellschaftsvertrag, dass nur Gesellschafter 2 die Geschäfte führt. Ist Gesellschafter 1
    dann von der Geschäftsführung ausgeschlossen und darf er trotzdem die Bücher einsehen?
    **Antwort:** Ja. Die übrigen Gesellschafter sind von der Geschäftsführung ausgeschlossen (§ 114 Abs 2 UGB), und niemand ist zugleich geschäftsführend und ausgeschlossen
    (im Modell für jede Liste: `geschaeftsfuehrer_ausgeschlossen_disjunkt`). Das Kontrollrecht des § 118 Abs 1 UGB besteht „auch wenn“ der Gesellschafter ausgeschlossen ist
    (`kontrollrechte_unabhaengig`); eine Vereinbarung, die es ausschließt oder beschränkt, ist unwirksam (§ 118 Abs 2; hier am Beispiel `abredeWirksam .ausschluss`, allgemein `abrede_nur_erweiterung_nicht_nein`). -/
theorem frage_ausgeschlossen_darf_einsehen :
    1 ∈ ausgeschlossenVonGeschaeftsfuehrung [1, 2, 3] (some [2]) ∧ 1 ∉ geschaeftsfuehrer [1, 2, 3] (some [2]) ∧
    Kontrollrecht.einsicht ∈ kontrollrechte true ∧ abredeWirksam .ausschluss = .nein := by
  decide

/-- **Frage:** Wir haben Einzelgeschäftsführung. Ein Geschäftsführer will ein Geschäft abschließen, ein anderer geschäftsführender Gesellschafter widerspricht, es ist aber Gefahr im Verzug. Darf er trotzdem handeln?
    **Antwort:** Nein, im Modell (Lesart). § 115 Abs 1 UGB sagt, die Handlung müsse unterbleiben, wenn ein anderer geschäftsführender Gesellschafter widerspricht, und nennt keine Ausnahme; für die Zustimmung zu einem Geschäft erwähnt die Gefahr im Verzug
    nur Abs 2 (Gesamtgeschäftsführung; § 115 Abs 3 Satz 2 nennt sie für die Abweichung von Weisungen). Das Modell schließt daraus, dass sie bei Einzelgeschäftsführung nichts ändert (`handlung_einzel_widerspruch`); ob das der Text trägt, ist ein Umkehrschluss. § 116 (ungewöhnliche Geschäfte) ist in beiden Fällen nicht geprüft. Bei Gesamtgeschäftsführung
    genügt im Modell Gefahr im Verzug, auch gegen einen Widerspruch (Lesart; `handlung_gesamt_gdw`; weitere Voraussetzungen nicht geprüft). -/
theorem frage_widerspruch_einzel :
    handlungZulaessig .einzel true false true = false ∧ handlungZulaessig .gesamt true false true = true := by
  decide

/-- **Frage:** Ich kündige die Geschäftsführung zur Unzeit. Habe ich der Gesellschaft nach § 117 Abs 3 Satz 2 UGB den Schaden zu ersetzen, wenn ich keinen wichtigen Grund hatte, und wenn ich einen hatte?
    **Antwort:** Ohne wichtigen Grund ja, mit wichtigem Grund besteht nach Satz 2 keine Pflicht (Lesart: Satz 2 nennt die Ersatzpflicht „ohne solchen Grund“; andere Rechtsgrundlagen sind nicht modelliert). Im Modell gilt das
    für jede Eingabe (`schadensersatz_mit_wichtigem_grund_nein`); steht bei Kündigung zur Unzeit der Grund nicht fest, bleibt das Ergebnis offen (das dritte Glied unten). -/
theorem frage_kuendigung_zur_unzeit :
    schadensersatzBeiUnzeit true .nein = .ja ∧ schadensersatzBeiUnzeit true .ja = .nein ∧ schadensersatzBeiUnzeit true .offen = .offen := by
  decide

end AustrianLawLean.Fragen.OGGeschaeftsfuehrungAllaussagen
