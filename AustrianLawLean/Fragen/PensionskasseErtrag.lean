import AustrianLawLean.PKG.ErtragAllaussagen

/-!
# Fragen: Pensionskasse, Mindestertrag, Sicherheits-VRG und Sollwert

Beispielfragen an `PKG.ErtragAllaussagen` (§ 2 Abs 2, § 12a, § 24 Abs 4 PKG). Renditen und Erträge stehen in Hundertstel
Prozentpunkten (Basispunkten); die Schwelle des Fehlbetrags ist die Lesart „halbe Rendite, dann 0,75 Prozentpunkte
abziehen“ (siehe `PKG.Ertrag`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PensionskasseErtrag

open PKG.Ertrag PKG.ErtragAllaussagen

/-- **Frage:** Die Sekundärmarktrendite der Bundesanleihen lag im Durchschnitt der letzten 60 Monate bei 3,01 %. Reicht ein
    durchschnittlicher Veranlagungsertrag von 0,75 % meiner Pensionskasse, damit kein Fehlbetrag zu ermitteln ist?
    **Antwort:** Nein. Die Schwelle ist die Hälfte der Rendite (1,505 %) abzüglich 0,75 Prozentpunkte, also 0,755 %; 0,75 liegt
    darunter, 0,76 % genügt (in ganzen Basispunkten gerechnet: 75 zu wenig, 76 genug; § 2 Abs 2 PKG in der Lesart des Modells,
    `kein_fehlbetrag_gdw`). -/
theorem frage_schwelle :
    fehlbetragFestgestellt 75 301 = true ∧ fehlbetragFestgestellt 76 301 = false := by decide

/-- **Frage:** Die Rendite beträgt nur 1,00 %. Muss meine Pensionskasse einen Fehlbetrag ermitteln, wenn sie in den letzten
    60 Monaten durchschnittlich 0,00 % erzielt hat?
    **Antwort:** Nein. Unter 1,50 % Rendite ist die Schwelle negativ (bei 1,50 % null); jeder nicht negative Ertrag genügt, erst ein Verlust
    führt zu einem Fehlbetrag (`kein_fehlbetrag_bei_niedriger_rendite`, `fehlbetrag_nur_bei_verlust`). -/
theorem frage_niedrige_rendite :
    fehlbetragFestgestellt 0 100 = false ∧ fehlbetragFestgestellt (-26) 100 = true := by decide

/-- **Frage:** Meine garantierte erste Monatspension in der Sicherheits-VRG beträgt 1 000,00 Euro, die neu berechnete 950,00 Euro,
    und das Ergebnis der VRG führt zu einer Entnahme der Deckungsrückstellung. Wie viel wird mir monatlich gutgeschrieben?
    **Antwort:** 50,00 Euro: Mit der Gutschrift erreicht die Pension genau die garantierte Höhe, nie mehr
    (§ 12a Abs 1 Z 4 PKG, `zuschuss_ergaenzt_auf_garantie`). Ohne Entnahme gäbe es nichts. -/
theorem frage_gutschrift :
    zuschussCent true 100000 95000 = 5000 ∧ zuschussCent false 100000 95000 = 0 := by decide

/-- **Frage:** Ich bin 1980 geboren und noch nicht in Pension. Kann ich im Jahr 2034 den Wechsel in die Sicherheits-VRG
    erklären, wenn ich nachweislich informiert wurde?
    **Antwort:** Nein, solange ich die Leistung nicht abrufe: Der Wechsel steht ab dem Jahr offen, in dem ich das 55. Lebensjahr
    vollende, hier 2035. Mit dem Abruf der Pensionskassenleistung wäre es schon 2034 möglich (§ 12a Abs 2 PKG,
    `wechsel_vor_55_nur_mit_abruf`, `wechsel_zulaessig_gdw`). -/
theorem frage_wechsel :
    wechselInSicherheitsVRG 1980 2034 false false true = .zuFrueh ∧
    wechselInSicherheitsVRG 1980 2035 false false true = .zulaessig ∧
    wechselInSicherheitsVRG 1980 2034 false true true = .zulaessig := by decide

end AustrianLawLean.Fragen.PensionskasseErtrag
