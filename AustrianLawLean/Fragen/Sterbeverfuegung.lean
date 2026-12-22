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

/-! ## Hinweis
Vor jeder Sterbeverfügung steht nach dem Gesetz eine Aufklärung durch zwei ärztliche Personen (§ 7 Abs 1 StVfG), zu deren
Inhalt nach § 7 Abs 2 Z 4 „einen Hinweis auf konkrete Angebote für ein psychotherapeutisches Gespräch sowie für
suizidpräventive Beratung“ gehört. Wer in einer Krise ist oder an Suizid denkt, erreicht die Telefonseelsorge unter **142**,
kostenlos und rund um die Uhr. -/

open StVfG.Errichtung StVfG.Wirksamkeit

/-- **Frage:** Die erste ärztliche Aufklärung war am Montag, 2. November 2026, die zweite am 9. November; eine terminale Phase ist
    nicht bestätigt. Kann eine Sterbeverfügung schon am 24. Jänner 2027 errichtet werden? **Antwort:** Nein, die Wartefrist von
    zwölf Wochen (§ 8 Abs 1 StVfG) läuft an diesem Tag noch. Nach der einen Lesart ist die Errichtung ab 25. Jänner 2027 zulässig,
    nach der anderen ab 26. Jänner. Angenommen ist, dass alle übrigen Voraussetzungen vorliegen. -/
theorem frage_wartefrist_zwoelf_wochen :
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 24⟩) = .wartefristLaeuft ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 24⟩) = .wartefristLaeuft ∧
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 25⟩) = .zulaessigImModell ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 25⟩) = .wartefristLaeuft ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 26⟩) = .zulaessigImModell := by
  decide +kernel

/-- **Frage:** Ist eine am 5. Jänner 2026 errichtete, nicht erneuerte und nicht widerrufene Sterbeverfügung am 6. Jänner 2027 noch
    wirksam? **Antwort:** Nein, sie verliert ihre Wirksamkeit nach Ablauf eines Jahres (§ 10 Abs 2 StVfG); bis 5. Jänner 2027 ist
    sie wirksam. Erneuert werden kann sie innerhalb von fünf Jahren ab der Errichtung mit einer ärztlichen Bestätigung, die nicht
    älter als ein Jahr ist (§ 8a Abs 1). -/
theorem frage_ablauf_nach_einem_jahr :
    wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2027, 1, 5⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2027, 1, 6⟩ = .nein ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 1, 6⟩ ⟨2027, 1, 6⟩ false = .fristgerecht := by
  decide +kernel

/-- **Frage:** Eine Sterbeverfügung vom 5. Jänner 2026 wird schon am 22. Dezember 2026 erneuert. Gilt die Erneuerung ein volles Jahr
    ab dem 6. Jänner 2027? **Antwort:** Nein, nach § 10 Abs 2 StVfG und den Materialien zählt das Jahr ab dem Tag der Erneuerung: Sie
    reicht bis zum Ablauf des 22. Dezember 2027. Nach § 8a Abs 2 gilt sie erst mit Ablauf der bisherigen Verfügung (diesen
    Beginn prüft das Modell nicht eigens). Angenommen ist eine Erneuerung vor einer dokumentierenden Person mit einer Bestätigung
    vom 1. Dezember 2026 und kein Widerruf. -/
theorem frage_fruehe_erneuerung :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 1, 6⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 12, 22⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 12, 23⟩ = .nein := by
  decide +kernel

/-- **Frage:** Bleibt diese am 22. Dezember 2026 erneuerte Sterbeverfügung beim Übergang von der alten zur neuen Geltungsdauer ohne
    Lücke wirksam? **Antwort:** Ja, sie ist am 5. Jänner 2027 noch nach der Errichtung und am 6. Jänner 2027 nach der Erneuerung
    wirksam. Angenommen ist dieselbe Erneuerung wie oben und kein Widerruf. -/
theorem frage_lueckenlos :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 1, 5⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 1, 6⟩ = .ja := by
  decide +kernel

/-- **Frage:** Kann eine am 5. Jänner 2026 errichtete Sterbeverfügung noch am 7. Jänner 2031 erneuert werden? **Antwort:** Offen.
    Die fünf Jahre (§ 8a Abs 1 StVfG) enden rechnerisch am Sonntag, 5. Jänner 2031; der 6. Jänner ist ein Feiertag. Ob das Ende auf
    den nächsten Werktag rückt, sagt das StVfG nicht; das Beispiel der Materialien nennt den 6. Jänner 2031 als ersten Tag ohne
    Erneuerung, ohne auf die freien Tage einzugehen. Angenommen ist eine höchstens ein Jahr alte Bestätigung. -/
theorem frage_fuenf_jahre_freier_tag :
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 7⟩ ⟨2030, 12, 1⟩ false = .fristendeOffen := by
  decide +kernel

/-- **Frage:** Ist eine am 15. Juli 2025 errichtete, nicht widerrufene und nicht erneuerte Sterbeverfügung am 1. August 2026
    wirksam? **Antwort:** Nein. Seit der Novelle 2026 (im Modell ab 30. Juli 2026) gilt wieder ein Jahr ab der Errichtung, nach § 14
    Abs 2 StVfG auch für ältere Verfügungen; dieses Jahr war am 15. Juli 2026 abgelaufen. Bis zum 15. Juli 2026 war sie
    wirksam. -/
theorem frage_altverfuegung :
    wirksamAm ⟨⟨2025, 7, 15⟩, [], none⟩ ⟨2026, 7, 15⟩ = .ja ∧
    wirksamAm ⟨⟨2025, 7, 15⟩, [], none⟩ ⟨2026, 8, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** War eine am 1. Juni 2025 errichtete, nicht widerrufene und nicht erneuerte Sterbeverfügung am 15. Juni 2026 wirksam?
    **Antwort:** Offen. Sicher ist nur, dass sie bis zum 1. Juni 2026 wirksam war. Danach galt § 10 Abs 2 bis 29. Juli 2026 ohne
    Jahresfrist; ob sie für diese Verfügung schon wirkte, hängt nach Art 140 Abs 7 B-VG davon ab, ob die Errichtung oder der Ablauf
    des Jahres als maßgeblicher Vorgang gilt. -/
theorem frage_fenster_offen :
    wirksamAm ⟨⟨2025, 6, 1⟩, [], none⟩ ⟨2026, 6, 1⟩ = .ja ∧
    wirksamAm ⟨⟨2025, 6, 1⟩, [], none⟩ ⟨2026, 6, 15⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Sterbeverfuegung
