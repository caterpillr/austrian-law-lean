import AustrianLawLean.KBQAG.Fristen
import AustrianLawLean.OoeBQAG.Fristen

/-!
# Fragen: Fristen bei der Anerkennung und Dienstleistung in Kärnten und Oberösterreich

Beispielfragen an die Module `KBQAG.Fristen` und `OoeBQAG.Fristen`. Die Antworten gelten im Modell, Fassung am 29. Dezember 2026
(Geltungsbeginn je Gesetz im Kopf der Module). Endet eine Frist an einem Samstag, Sonntag oder Feiertag, zählt der nächste Werktag
(§ 33 Abs 2 AVG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BerufsanerkennungKrntOoe

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ich habe in Kärnten am 15. Jänner 2026 alle Unterlagen für die Anerkennung meiner Berufsqualifikation vorgelegt. Bis
    wann muss die Behörde entschieden haben?
    **Antwort:** Bis zum 15. Mai 2026 (vier Monate, § 12 Abs 2 des Kärntner Berufsqualifikationen-Anerkennungsgesetzes). Am
    16. Mai 2026 ist die Entscheidung verspätet. Eine Verlängerung sieht dieses Gesetz für diese Frist nicht vor. -/
theorem frage_krnt_anerkennung :
    KBQAG.anerkennungEntschieden ⟨2026, 1, 15⟩ ⟨2026, 5, 15⟩ = some .ja ∧
    KBQAG.anerkennungEntschieden ⟨2026, 1, 15⟩ ⟨2026, 5, 16⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ich bin in Kärnten niedergelassen und will außerhalb Kärntens Dienstleistungen erbringen. Die fehlenden Unterlagen für
    den Europäischen Berufsausweis für Dienstleistungen sind am Sonntag, dem 1. März 2026, eingegangen. Bis wann muss er ausgestellt sein?
    **Antwort:** Bis zum Ende der Frist von drei Wochen ab dem Eingang. Sie endet am Sonntag, dem 22. März 2026; der nächste Werktag ist der
    23. März 2026 (§ 16a Abs 1 und 2 des Kärntner Berufsqualifikationen-Anerkennungsgesetzes). Am 24. März 2026 ist die Ausstellung verspätet.
    Waren die Unterlagen von Anfang an vollständig, beginnt die Frist erst nach der Wochenfrist; das ist hier nicht gerechnet.
    Vorausgesetzt ist, dass es für Ihren Beruf den Europäischen Berufsausweis gibt und Ihre Tätigkeit keine nach § 16 Abs 1 ist (Berufe, die die öffentliche Gesundheit oder Sicherheit berühren). -/
theorem frage_krnt_ausweis_dienstleistung :
    KBQAG.ausweisDienstleistung ⟨2026, 3, 1⟩ ⟨2026, 3, 23⟩ = some .ja ∧
    KBQAG.ausweisDienstleistung ⟨2026, 3, 1⟩ ⟨2026, 3, 24⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ich habe in Oberösterreich am 10. März 2026 meinen Antrag auf Anerkennung eingereicht. Bis wann muss die Behörde
    den Empfang bestätigen?
    **Antwort:** Bis zum 10. April 2026 (ein Monat ab Einreichung, § 11 Abs 1 des Oö. Berufsqualifikationen-Anerkennungsgesetzes).
    Am 11. April 2026 ist die Bestätigung verspätet. -/
theorem frage_ooe_bestaetigung :
    OoeBQAG.einreichungBestaetigt ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = some .ja ∧
    OoeBQAG.einreichungBestaetigt ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ich will in Oberösterreich Dienstleistungen erbringen. Die Behörde hat meine Anzeige am 2. Februar 2026 erhalten, die
    vollständigen Unterlagen kamen am 10. Februar 2026. Muss sie bis zum 10. März 2026 entscheiden?
    **Antwort:** Ja, wenn keine besonderen Schwierigkeiten vorliegen (§ 15 Abs 2 des Oö. Berufsqualifikationen-Anerkennungsgesetzes);
    dann ist eine Entscheidung am 11. März 2026 verspätet. Ergeht bis 10. März kein Bescheid, dürfen Sie die Tätigkeit nach § 15
    Abs 1 im Rahmen der Dienstleistungsfreiheit ausüben (§ 15 Abs 5). Hat die Behörde Schwierigkeiten mitgeteilt oder ist das
    ungeklärt, ist die Antwort nach dem 10. März 2026 offen. -/
theorem frage_ooe_pruefung :
    OoeBQAG.pruefungEntschieden ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 10⟩ .nein = some .ja ∧
    OoeBQAG.pruefungEntschieden ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ .nein = some .nein ∧
    OoeBQAG.pruefungEntschieden ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ .offen = some .offen ∧
    OoeBQAG.zulaessigNachFristablauf ⟨2026, 2, 2⟩ ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ .nein none = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.BerufsanerkennungKrntOoe
