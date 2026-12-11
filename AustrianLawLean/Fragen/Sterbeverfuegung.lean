import AustrianLawLean.StVfG.Errichtung
import AustrianLawLean.StVfG.Wirksamkeit

/-!
# Fragen: Sterbeverfügung

Beispielfragen an die Module `StVfG.Errichtung` und `StVfG.Wirksamkeit` (Sterbeverfügungsgesetz). Die Antworten gelten im Modell
(siehe Dateikopf der Module); die Wertungen des § 6 StVfG (Entscheidungsfähigkeit, freier Entschluss, Krankheit) sind in den
Fragen als gegeben angenommen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sterbeverfuegung

/-! ## Sterbeverfügung -/

open StVfG.Errichtung in
/-- **Frage:** Ich hatte am Montag, 2. November 2026, das erste ärztliche Aufklärungsgespräch, am 9. November das zweite; eine
    terminale Phase hat niemand bestätigt. Kann ich die Sterbeverfügung am 24. Jänner 2027 errichten? **Antwort:** Nein, die
    Wartefrist von zwölf Wochen (§ 8 Abs 1 StVfG) läuft noch. Frühestens am 25. Jänner 2027, dem Tag gleicher Benennung zwölf
    Wochen nach der ersten Aufklärung; liest man „nach“ als „nach Ablauf dieses Tages“, erst am 26. Jänner. Hat eine ärztliche Person
    die terminale Phase bestätigt, genügen zwei Wochen, im Modell ebenfalls ab der ersten Aufklärung gezählt (ab 16. November
    2026). Angenommen ist, dass alle übrigen Voraussetzungen
    vorliegen. -/
theorem frage_wartefrist :
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 24⟩) = .wartefristLaeuft ∧
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 25⟩) = .zulaessigImModell ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 25⟩) = .wartefristLaeuft ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2026, 11, 16⟩ with terminalBestaetigt := true } = .zulaessigImModell := by
  decide +kernel

open StVfG.Wirksamkeit in
/-- **Frage:** Meine Sterbeverfügung habe ich am 5. Jänner 2026 errichtet. Bekomme ich am 6. Jänner 2027 noch das Präparat in der
    Apotheke? **Antwort:** Nein, sie gilt nach § 10 Abs 2 StVfG bis zum Ablauf des 5. Jänner 2027, die Apotheke gibt das Präparat
    nur gegen eine wirksame Sterbeverfügung ab (§ 11 Abs 1). Sie kann aber bis 5. Jänner 2031 mit einer ärztlichen Bestätigung, die
    nicht älter als ein Jahr ist, erneuert werden (§ 8a Abs 1); eine neue Aufklärung durch zwei ärztliche Personen braucht es dafür
    nicht. -/
theorem frage_ablauf :
    abgabeZulaessig (wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2027, 1, 6⟩) false false false = false ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 1, 6⟩ ⟨2027, 1, 6⟩ false = .fristgerecht ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 6⟩ ⟨2031, 1, 6⟩ false = .fuenfJahreVerstrichen := by
  decide +kernel

open StVfG.Wirksamkeit in
/-- **Frage:** Meine Sterbeverfügung vom 5. Jänner 2026 läuft bald ab. Wenn ich sie schon am 22. Dezember 2026 erneuere, gilt die
    Erneuerung dann ein volles Jahr ab dem 6. Jänner 2027? **Antwort:** Nein, nach dem Wortlaut von § 10 Abs 2 StVfG und den
    Materialien zählt das Jahr ab dem Tag der Erneuerung: Die Erneuerung gilt erst ab 6. Jänner 2027 (§ 8a Abs 2), aber nur bis zum
    Ablauf des 22. Dezember 2027. Eine Lücke entsteht nicht. -/
theorem frage_fruehe_erneuerung :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 1, 6⟩ = true ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 12, 22⟩ = true ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 12, 23⟩ = false := by
  decide +kernel

open StVfG.Wirksamkeit in
/-- **Frage:** Ich habe meine Sterbeverfügung am 15. Juli 2025 errichtet. Im Juni 2026 hieß es, die Jahresfrist sei vom
    Verfassungsgerichtshof aufgehoben. Ist sie im August 2026 noch wirksam? **Antwort:** Nein. Der VfGH hat die Jahresfrist mit
    Ablauf des 31. Mai 2026 aufgehoben, im Juni 2026 war die Verfügung daher ohne Frist wirksam. Seit der Novelle 2026 (im Modell ab
    30. Juli 2026) gilt wieder ein Jahr ab der Errichtung, nach § 14 Abs 2 StVfG auch für ältere Verfügungen; das Jahr war am
    15. Juli 2026 abgelaufen. Erneuern kann man sie bis 15. Juli 2030. Angenommen ist, dass sie nicht widerrufen wurde. -/
theorem frage_altverfuegung :
    wirksamAm ⟨⟨2025, 7, 15⟩, [], none⟩ ⟨2026, 6, 15⟩ = true ∧
    wirksamAm ⟨⟨2025, 7, 15⟩, [], none⟩ ⟨2026, 8, 1⟩ = false ∧
    pruefeErneuerung ⟨2025, 7, 15⟩ ⟨2026, 8, 1⟩ ⟨2026, 8, 1⟩ false = .fristgerecht := by
  decide +kernel

end AustrianLawLean.Fragen.Sterbeverfuegung
