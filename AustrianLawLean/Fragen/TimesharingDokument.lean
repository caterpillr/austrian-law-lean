import AustrianLawLean.TNG.OhneDokument

/-!
# Fragen: Timesharing ohne Vertragsdokument

Beispielfragen an `TNG/OhneDokument.lean` (§ 8 Abs 2 TNG 2011, Issue #833). Die Antworten gelten im Modell (siehe Dateikopf
des Moduls). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TimesharingDokument

open TNG.OhneDokument TNG.Ruecktritt

/-- **Frage:** Ich habe am 10. Juli 2027 einen Timesharing-Vertrag unterschrieben, das Vertragsdokument aber noch nicht
    bekommen. Kann ich am 20. Juli 2027 zurücktreten?
    **Antwort:** Ja. Bis zum 14. Tag nach dem Abschluss läuft die Rücktrittsfrist in jeder der beiden Lesarten des
    § 8 Abs 2 TNG 2011. -/
theorem frage_ohne_dokument_frisch :
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2027 7 20) = some .laeuft := by decide

/-- **Frage:** Ich habe am 10. Juli 2027 unterschrieben, die Informationen bekommen, aber nie das Vertragsdokument und nie
    das Rücktrittsformular. Kann ich im Jänner 2030 noch zurücktreten?
    **Antwort:** Offen. Zählt die Höchstfrist von einem Jahr und 14 Tagen (§ 9 Abs 2) ab dem Abschluss, ist sie seit Juli
    2028 vorbei; steht der Zeitpunkt des § 8 Abs 2 erst mit dem Erhalt des Dokuments fest, hat noch keine Höchstfrist
    begonnen; das Modell wertet eine Erklärung dann als rechtzeitig (Lesart). Eine Entscheidung österreichischer Gerichte
    dazu wurde nicht gefunden (Rechtsprechung der Unionsgerichte nicht gesucht), und die Erläuterungen nennen den Fall
    nicht ausdrücklich. -/
theorem frage_ohne_dokument_spaet :
    standOhneDokument .teilzeitnutzung nieErhalten (tag 2030 1 15) = some .offen ∧
    standNach .abschluss nieErhalten (tag 2030 1 15) = .abgelaufen ∧
    standNach .wartetAufDokument nieErhalten (tag 2030 1 15) = .laeuft := by decide

end AustrianLawLean.Fragen.TimesharingDokument
