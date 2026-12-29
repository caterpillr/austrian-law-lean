import AustrianLawLean.GBRG.Registrierung
import AustrianLawLean.MMHmZV.Zeugnis

/-!
# Fragen: Gesundheitsberuferegister und Zeugnisse der Masseure

Beispielfragen an die Module `GBRG.Registrierung` und `MMHmZV.Zeugnis`. Die Antworten gelten im Modell (Fassung am 29. Dezember 2026).
Das Register betrifft nur die Berufe nach dem GBRG (Pflege, MTD-Berufe, Operationstechnische Assistenz); Masseure sind nicht erfasst.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GesundheitsberuferegisterZeugnis

open AustrianLawLean.GBRG.Registrierung AustrianLawLean.MMHmZV.Zeugnis AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Frage: Bis wann muss ich meine Registrierung nach fünf Jahren verlängern lassen, damit meine Berufsberechtigung nicht ruht? Antwort (Modell):
Bis zum Ende der Toleranzfrist (am 30. 4. 2025 für eine Eintragung am 2. 1. 2020) ruht nichts; danach ruht sie, wenn nichts verlängert wurde (`ruhtW`, § 18 Abs 1 und 2). -/
example : ruhtW ⟨2020, 1, 2⟩ none ⟨2025, 4, 30⟩ = nein := by decide
example : ruhtW ⟨2020, 1, 2⟩ none ⟨2025, 5, 1⟩ = ja := by decide

/-- Frage: Ich möchte meinen Abschlussnachweis erst nach meinem Berufsstart nachreichen. Gibt es dafür eine Frist? Antwort (Modell): Nur wenn
Sie unmittelbar nach dem Abschluss arbeiten wollen, gibt es eine Nachfrist von einem Monat; sonst sagt das Gesetz nichts, das ist offen (§ 15 Abs 10). -/
example : nachreichenRechtzeitigW false ⟨2027, 1, 14⟩ ⟨2027, 2, 14⟩ = offen := by decide

/-- Frage: Mein Strafregisterauszug ist vier Monate alt, und ich stelle den Antrag heute. Antwort (Modell): Er ist zu alt (`nein`, § 15 Abs 3). -/
example : nachweisAktuellW ⟨2026, 11, 15⟩ ⟨2027, 3, 15⟩ = nein := by decide

set_option maxRecDepth 8192 in
/-- Frage: Ich habe meine Ausbildung am 1. März 2027 abgeschlossen. Bis wann muss ich die Bestätigung und das Zeugnis bekommen?
Antwort (Modell): bis zum 29. März 2027; die Verordnung nennt dafür keine Folge (§ 2 Abs 4). -/
example : ausfolgungFrist ⟨2027, 3, 1⟩ = ⟨2027, 3, 29⟩ := by decide +kernel

/-- Frage: Ich habe die Prüfung zum Heilmasseur nicht bestanden und nichts verlangt. Bekomme ich ein Zeugnis? Antwort (Modell): Nein, ohne
Verlangen besteht keine Ausstellungspflicht (`keinePflicht`, § 4 Abs 5). -/
example : ausstellung .heilmasseur ⟨2026, 6, 30⟩ false false = .keinePflicht := by decide

end AustrianLawLean.Fragen.GesundheitsberuferegisterZeugnis
