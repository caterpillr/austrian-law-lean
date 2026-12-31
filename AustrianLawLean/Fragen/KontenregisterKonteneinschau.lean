import AustrianLawLean.KontRegG.Kontenregister
import AustrianLawLean.KontRegG.Konteneinschau

/-!
# Fragen: Kontenregister und Konteneinschau (KontRegG)

Beispielfragen zu §§ 4, 5, 7, 8 und 9 des Kontenregister- und Konteneinschaugesetzes (Bund). Die Antworten gelten im Modell
(Kopf der Module in `KontRegG/`), nur für die Fassung vom 30. 12. 2026 und nicht für Verfahren vor Gericht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KontenregisterKonteneinschau

open AustrianLawLean.KontRegG.Kontenregister
open AustrianLawLean.KontRegG.Konteneinschau

/-- **Frage:** Die Finanzbehörde in Österreich will bei mir nachsehen, welche Konten ich habe. Darf sie das im Verfahren zu meiner
Einkommensteuer tun, ohne dass eine Außenprüfung läuft?
**Antwort:** Nur unter Bedingungen. Die Behörde muss Bedenken gegen Ihre Abgabenerklärung haben, Ermittlungen einleiten und Sie
vorher anhören (§ 4 Abs 5 KontRegG); die Auskunft muss außerdem zweckmäßig und angemessen sein (§ 4 Abs 1). Will sie Auskunft von
Ihrer Bank, braucht sie zusätzlich einen Ergänzungsauftrag, nach dem Zweifel bleiben, und die Bewilligung des Bundesfinanzgerichts
(§§ 8 und 9). Gegen die Bewilligung gibt es einen Rekurs; hält das Gericht sie für unrechtmäßig, dürfen die so gewonnenen Beweise
in diesem Verfahren nicht verwertet werden (§ 9 Abs 4 und 5). Die Schranke für dieses Verfahren gilt seit dem 23. Jänner 2021;
für frühere Fälle ist die Antwort offen. -/
theorem frage_veranlagung_bankauskunft :
    auskunftZulaessig ⟨2026, 12, 30⟩ .veranlagung
        ⟨true, .ja, false, .ja, .ja, .ja, .ja, false, false⟩
        ⟨false, false, false, false, false⟩ = .nein ∧
    abs5Schranke ⟨2026, 12, 30⟩ .veranlagung ⟨false, false, false⟩ = .nein ∧
    verwertungsverbot ⟨2026, 12, 30⟩ .zuUnrecht false = .ja := by
  decide

/-- **Frage:** Darf die Behörde in Österreich im Kontenregister nach allen Personen aus einer Region suchen?
**Antwort:** Nein. Suchbegriffe dürfen nur konkrete Personen, konkrete Konten oder konkrete Schließfächer sein (§ 4 Abs 2 KontRegG). -/
theorem frage_kategorie_suche : suchbegriffZulaessig .kategorie = false := rfl

/-- **Frage:** Wie lange bleiben die Daten eines Kontos, das im Jahr 2020 aufgelöst wurde, im Kontenregister in Österreich gespeichert?
**Antwort:** Bis zum Ende des Jahres 2030, also zehn Jahre nach dem Ende des Auflösungsjahres (§ 5 Abs 1 KontRegG; so lesen wir den Wortlaut). Die Pflicht trifft das Finanzministerium als Betreiber des Kontenregisters, nicht die Bank. Ab dem 1. Jänner 2031 ist die Aufbewahrung nicht mehr vorgeschrieben; ob und wie die Daten dann gelöscht werden, sagt § 5 nicht. -/
theorem frage_aufbewahrung_2020 :
    aufbewahrungNoetig ⟨2020, 5, 3⟩ ⟨2030, 12, 31⟩ = true ∧
    aufbewahrungNoetig ⟨2020, 5, 3⟩ ⟨2031, 1, 1⟩ = false := by
  decide

/-- **Frage:** Eine Bank in Österreich hat ihre Meldepflicht zum Kontenregister vorsätzlich verletzt. Wie hoch kann die Strafe sein?
**Antwort:** Bis zu 200 000 Euro (§ 7 Abs 1 KontRegG). Zuständig ist die Finanzstrafbehörde; das Gericht ist dafür nicht zuständig (§ 7 Abs 3). Das Verfahren richtet sich nach dem Finanzstrafgesetz, das hier nicht geprüft ist.
Für eine Verletzung vor dem 20. Juli 2022 nennt das Gesetz nur die Übermittlungspflicht; andere Pflichten sind dort offen. -/
theorem frage_strafe_bank :
    hoechststrafe .vorsatz = some 200000 ∧
    strafbarNach7 ⟨2026, 12, 30⟩ .uebermittlung .vorsatz .finanzstrafbehoerde = .ja ∧
    strafbarNach7 ⟨2026, 12, 30⟩ .uebermittlung .vorsatz .gericht = .nein ∧
    strafbarNach7 ⟨2021, 3, 1⟩ .sonstige .vorsatz .finanzstrafbehoerde = .offen := by
  decide

end AustrianLawLean.Fragen.KontenregisterKonteneinschau
