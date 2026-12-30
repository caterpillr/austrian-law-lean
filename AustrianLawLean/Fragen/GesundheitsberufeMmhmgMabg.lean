import AustrianLawLean.MMHmG.Ergaenzung
import AustrianLawLean.MABG.Ergaenzung

/-!
# Fragen: Heilmasseure und medizinische Assistenzberufe

Beispielfragen an die Module `MMHmG.Ergaenzung` und `MABG.Ergaenzung`. Stand der Vorschriften: 30. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GesundheitsberufeMmhmgMabg

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie sind in Österreich Heilmasseurin und haben in den letzten fünf Jahren 35 Stunden Fortbildung besucht.
    Reicht das?
    **Antwort:** Nein. Mindestens 40 Stunden innerhalb von fünf Jahren sind vorgeschrieben (§ 2 Abs 2 Medizinischer
    Masseur- und Heilmasseurgesetz). -/
theorem frage_fortbildung_masseur : MMHmG.Ergaenzung.fortbildungErfuellt 35 = false := by decide

/-- **Frage:** Sie wollen sich in Österreich als Heilmasseur selbständig machen. Ihr ärztliches Zeugnis stammt vom
    15. Jänner 2027, gemeldet wird am 20. April 2027. Ist das Zeugnis noch frisch genug?
    **Antwort:** Nein. Bei der Meldung darf es nicht älter als drei Monate sein (§ 46 Abs 1 Medizinischer Masseur- und
    Heilmasseurgesetz). -/
theorem frage_zeugnis_alter : MMHmG.Ergaenzung.nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 4, 20⟩ = Wertung.nein := by decide +kernel

/-- **Frage:** Sie führen in Österreich eine eigene Praxis als Heilmasseurin. Dürfen Sie an drei Standorten einen
    Berufssitz haben?
    **Antwort:** Nein. Ein oder höchstens zwei Berufssitze sind erlaubt (§ 46 Abs 4 Medizinischer Masseur- und
    Heilmasseurgesetz). -/
theorem frage_berufssitze : MMHmG.Ergaenzung.berufssitzeZulaessig ⟨2026, 12, 30⟩ false 3 = Wertung.nein := by decide

/-- **Frage:** Sie massieren in Österreich als gewerblicher Masseur und wollen sich 2027 zum Heilmasseur aufschulen
    lassen. Geht das über die Übergangsregel für Gewerbetreibende?
    **Antwort:** Nein. Diese Aufschulung war nur bis Ende 2009 möglich (§ 84 Abs 1 und 2 Medizinischer Masseur- und
    Heilmasseurgesetz). -/
theorem frage_aufschulung :
    MMHmG.Ergaenzung.aufschulungZulaessigW ⟨2027, 1, 1⟩ MMHmG.Ergaenzung.musterGewerblich = Wertung.nein := by decide +kernel

/-- **Frage:** Sie arbeiten in Österreich als Ordinationsassistentin ohne die nötige Berechtigung. Kann das eine Geldstrafe
    von bis zu 5 000 Euro bringen?
    **Antwort:** Ja, sofern die Tat nicht gerichtlich strafbar ist (§ 41 Abs 1 Medizinische Assistenzberufe-Gesetz, § 22 Abs 1 Verwaltungsstrafgesetz). -/
theorem frage_strafe_mab :
    MABG.Ergaenzung.hoechststrafe ⟨2026, 12, 30⟩ Wertung.nein .ohneBerechtigung false = some 500000 := by decide

/-- **Frage:** Sie sind in Österreich als Trainingstherapeutin tätig und haben in fünf Jahren 50 Stunden Fortbildung
    besucht. Reicht das?
    **Antwort:** Nein. Für die Trainingstherapie sind es mindestens 60 Stunden je fünf Jahre (§ 29h Abs 1 Medizinische
    Assistenzberufe-Gesetz). -/
theorem frage_fortbildung_training :
    MABG.Ergaenzung.trainingstherapieFortbildungW ⟨2029, 12, 31⟩ 50 = Wertung.nein := by decide

end AustrianLawLean.Fragen.GesundheitsberufeMmhmgMabg
