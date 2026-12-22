import AustrianLawLean.StVfG.Errichtung
import AustrianLawLean.StVfG.Wirksamkeit

/-!
# Fragen: Gültigkeit einer Sterbeverfügung

Beispielfragen an die Module `StVfG.Errichtung` und `StVfG.Wirksamkeit` (Sterbeverfügungsgesetz). Die Antworten gelten nur im
Modell (siehe Dateikopf der Module) und betreffen allein Fristen und förmliche Voraussetzungen; die Wertungen des § 6 StVfG
(Entscheidungsfähigkeit, freier Entschluss, Krankheit) sind als gegeben angenommen. Keine Rechtsauskunft. Siehe README.

**Ärztliche Aufklärung und Hilfsangebote.** Das Gesetz selbst verlangt vor jeder Errichtung eine Aufklärung durch zwei ärztliche
Personen (§ 7 Abs 1 StVfG). § 7 Abs 2 StVfG: „Die Aufklärung hat zumindest folgende Inhalte zu umfassen:“, darunter in Z 4
„einen Hinweis auf konkrete Angebote für ein psychotherapeutisches Gespräch sowie für suizidpräventive Beratung“.

Wer in einer Krise ist oder an Suizid denkt, erreicht die Telefonseelsorge unter **142**, kostenlos und rund um die Uhr.
-/

namespace AustrianLawLean.Fragen.Sterbeverfuegung

open StVfG.Errichtung StVfG.Wirksamkeit

/-- **Frage:** Die erste ärztliche Aufklärung war am Montag, 2. November 2026, die zweite am 9. November; eine terminale Phase ist
    nicht bestätigt. Kann eine Sterbeverfügung schon am 24. Jänner 2027 errichtet werden? **Antwort:** Nein, die Wartefrist von
    zwölf Wochen (§ 8 Abs 1 StVfG) läuft noch. Nach der einen Lesart endet sie so, dass die Errichtung ab 25. Jänner 2027 zulässig
    ist, nach der anderen ab 26. Jänner. Angenommen ist, dass alle übrigen Voraussetzungen vorliegen. -/
theorem frage_wartefrist :
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 24⟩) = .wartefristLaeuft ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 24⟩) = .wartefristLaeuft ∧
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 25⟩) = .zulaessigImModell ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 25⟩) = .wartefristLaeuft ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 26⟩) = .zulaessigImModell := by
  decide +kernel

/-- **Frage:** Ist eine am 5. Jänner 2026 errichtete, nicht erneuerte Sterbeverfügung am 6. Jänner 2027 noch wirksam?
    **Antwort:** Nein, sie verliert ihre Wirksamkeit nach Ablauf eines Jahres (§ 10 Abs 2 StVfG). Erneuert werden kann sie
    innerhalb von fünf Jahren ab der Errichtung mit einer ärztlichen Bestätigung, die nicht älter als ein Jahr ist (§ 8a Abs 1). -/
theorem frage_ablauf :
    wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2027, 1, 6⟩ = false ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 1, 6⟩ ⟨2027, 1, 6⟩ false = .fristgerecht := by
  decide +kernel

/-- **Frage:** Eine Sterbeverfügung vom 5. Jänner 2026 wird schon am 22. Dezember 2026 erneuert. Gilt die Erneuerung ein volles Jahr
    ab dem 6. Jänner 2027? **Antwort:** Nein, nach § 10 Abs 2 StVfG und den Materialien zählt das Jahr ab dem Tag der Erneuerung: Sie
    reicht nur bis zum Ablauf des 22. Dezember 2027. Nach § 8a Abs 2 gilt sie erst mit Ablauf der bisherigen Verfügung (diesen
    Beginn prüft das Modell nicht eigens). Angenommen ist, dass nicht widerrufen
    wird. -/
theorem frage_fruehe_erneuerung :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 1, 6⟩ = true ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 12, 22⟩ = true ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 12, 23⟩ = false := by
  decide +kernel

/-- **Frage:** Bleibt diese am 22. Dezember 2026 erneuerte Sterbeverfügung beim Übergang von der alten zur neuen Geltungsdauer ohne
    Lücke wirksam? **Antwort:** Ja, sie ist am 5. Jänner 2027 noch nach der Errichtung und am 6. Jänner 2027 nach der Erneuerung
    wirksam. Angenommen ist, dass sie nicht widerrufen wird. -/
theorem frage_lueckenlos :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 1, 5⟩ = true ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 1, 6⟩ = true := by
  decide +kernel

/-- **Frage:** Kann eine am 5. Jänner 2026 errichtete Sterbeverfügung noch am 7. Jänner 2031 erneuert werden? **Antwort:** Offen.
    Die fünf Jahre (§ 8a Abs 1 StVfG) enden rechnerisch am Sonntag, 5. Jänner 2031; der 6. Jänner ist ein Feiertag. Ob das Ende auf
    den nächsten Werktag rückt, sagt das StVfG nicht; das Beispiel der Materialien nennt den 6. Jänner 2031 als ersten Tag ohne
    Erneuerung, ohne auf die freien Tage einzugehen. Angenommen ist eine höchstens ein Jahr alte Bestätigung. -/
theorem frage_fuenf_jahre_freier_tag :
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 7⟩ ⟨2030, 12, 1⟩ false = .fristendeOffen := by
  decide +kernel

/-- **Frage:** Ist eine am 15. Juli 2025 errichtete, nicht widerrufene und nicht erneuerte Sterbeverfügung am 1. August 2026
    wirksam? **Antwort:** Nein. Die Jahresfrist war nach dem Erkenntnis des VfGH ab 1. Juni 2026 aufgehoben, seit der Novelle 2026
    (im Modell ab 30. Juli 2026) gilt aber wieder ein Jahr ab der Errichtung, nach § 14 Abs 2 StVfG auch für ältere Verfügungen;
    dieses Jahr war am 15. Juli 2026 abgelaufen. Im Juni 2026 war sie wirksam. -/
theorem frage_altverfuegung :
    wirksamAm ⟨⟨2025, 7, 15⟩, [], none⟩ ⟨2026, 6, 15⟩ = true ∧
    wirksamAm ⟨⟨2025, 7, 15⟩, [], none⟩ ⟨2026, 8, 1⟩ = false := by
  decide +kernel

end AustrianLawLean.Fragen.Sterbeverfuegung
