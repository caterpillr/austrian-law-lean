import AustrianLawLean.TNG.OhneDokument

/-!
# Fragen: Timesharing ohne Vertragsdokument

Beispielfragen an `TNG/OhneDokument.lean` (§ 8 Abs 2 TNG 2011, Issue #833). Die Antworten gelten im Modell (siehe Dateikopf
des Moduls). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TimesharingDokument

open TNG.OhneDokument TNG.Ruecktritt

-- Lesarten und Belege: `TNG/OhneDokument.lean` (§ 8 Abs 2 TNG 2011, Issue #833). Keine Entscheidung österreichischer
-- Gerichte gefunden.
/-- **Frage:** Ich habe am 10. Juli 2027 einen Timesharing-Vertrag unterschrieben, das Vertragsdokument aber noch nicht
    bekommen. Kann ich am 20. Juli 2027 zurücktreten?
    **Antwort:** Ja. Am 20. Juli sind die 14 Tage noch nicht vorbei (§ 8 TNG 2011). Treten Sie möglichst bald zurück, auf Papier oder auf einem dauerhaften Datenträger (§ 10 Abs 1 TNG 2011). Heben Sie den Nachweis auf, dass Sie die Erklärung abgeschickt haben. -/
theorem frage_ohne_dokument_frisch :
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2027 7 20) = some .laeuft := by decide

/-- **Frage:** Ich habe am 10. Juli 2027 unterschrieben, die Informationen bekommen, aber nie das Vertragsdokument und nie
    das Rücktrittsformular. Kann ich im Jänner 2030 noch zurücktreten?
    **Antwort:** Das ist offen. Das Gesetz sagt nicht klar, ob die Höchstfrist von einem Jahr und 14 Tagen schon ab Ihrer Unterschrift läuft oder erst, wenn Sie das Vertragsdokument bekommen. Läuft sie ab der Unterschrift, war im Juli 2028 Schluss (§ 9 Abs 2 TNG 2011). Treten Sie trotzdem möglichst bald zurück, auf Papier oder auf einem dauerhaften Datenträger (§ 10 Abs 1 TNG 2011). Heben Sie den Nachweis auf, dass Sie die Erklärung abgeschickt haben. -/
theorem frage_ohne_dokument_spaet :
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2030 1 15) = some .offen ∧
    standNach .abschluss nieErhalten (tag 2030 1 15) = .abgelaufen ∧
    standNach .wartetAufDokument nieErhalten (tag 2030 1 15) = .laeuft := by decide

end AustrianLawLean.Fragen.TimesharingDokument
