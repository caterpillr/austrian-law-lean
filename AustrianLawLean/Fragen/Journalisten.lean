import AustrianLawLean.JournG.Kuendigung
import AustrianLawLean.JournG.Veraeusserung
import AustrianLawLean.JournG.FreieMitarbeiter

/-!
# Fragen: Journalistinnen und Journalisten

Beispielfragen an die Module `JournG/Kuendigung.lean`, `JournG/Veraeusserung.lean` und `JournG/FreieMitarbeiter.lean`. Die Antworten
gelten im Modell (siehe Dateikopf der Module, besonders die als Lesart markierten Zählungen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Journalisten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Kündigung und Urlaub der Redakteure -/

open JournG.Kuendigung in
/-- **Frage:** Ich bin seit sieben Jahren fest angestellte Redakteurin bei einer Tageszeitung. Beträgt meine gesetzliche
    Kündigungsfrist sechs Monate? **Antwort:** Ja. Nach § 4 JournG beträgt sie mindestens drei Monate und erhöht sich nach fünf Jahren
    mit jedem Jahr um einen Monat bis höchstens zwölf; das Modell zählt die Erhöhungen so, dass bei fünf vollendeten Jahren vier,
    bei sieben sechs Monate herauskommen (Lesart). Hier sind sieben vollendete Jahre angenommen. -/
theorem frage_kuendigungsfrist_sieben_jahre : kuendigungsfristMonate 7 = 6 := by decide

open JournG.Kuendigung in
/-- **Frage:** Ich arbeite seit 15 Jahren als festangestellter Redakteur. Kann mir die Zeitung mit drei Monaten Frist kündigen?
    **Antwort:** Nein. Ab dem 13. vollendeten Jahr beträgt die gesetzliche Frist zwölf Monate (§ 4 JournG); eine kürzere
    Vereinbarung im Arbeitsvertrag gilt nicht (§ 14 JournG, im Modell als Günstigkeitsvergleich gelesen). -/
theorem frage_kuerzere_vereinbarung : massgeblicheFrist 3 (kuendigungsfristMonate 15) = 12 := by decide

open JournG.Kuendigung in
/-- **Frage:** Ich bin am 1. März 2014 als Redakteurin eingetreten. Habe ich am 1. März 2024 schon 39 Werktage Urlaub?
    **Antwort:** Nein, noch nicht: § 3 JournG verlangt „mehr als zehnjährige Dauer“, und am zehnten Jahrestag sind es genau zehn
    Jahre. Am 2. März 2024 sind es 39 Werktage, davor 30 (die Wahl des Stichtags ist eine Lesart). -/
theorem frage_urlaub_zehn_jahre :
    urlaubWerktage ⟨2014, 3, 1⟩ ⟨2024, 3, 1⟩ = 30 ∧ urlaubWerktage ⟨2014, 3, 1⟩ ⟨2024, 3, 2⟩ = 39 := by decide

/-! ## Verkauf der Zeitung -/

open JournG.Veraeusserung in
/-- **Frage:** Die Zeitung wurde verkauft, der neue Eigentümer lehnt den Eintritt in meinen Vertrag ausdrücklich ab. Ich war acht
    Jahre angestellt und der Erwerber hat rechtzeitig (binnen eines Monats) abgelehnt. Steht mir bei einem Jahresentgelt von 60 000 Euro eine Entschädigung von 90 000 Euro zu? **Antwort:** Ja, das Einundeinhalbfache
    des Jahresentgelts (§ 8 Abs 2 JournG; bei fünf bis zehn Jahren). Dazu kommt das Entgelt für die Kündigungsfrist
    (nicht modelliert), und eine Abfertigung nach dem BMSVG wird angerechnet. Hier gerechnet in Halbcent: 18 000 000 Halbcent
    sind 90 000 Euro. -/
theorem frage_entschaedigung_acht_jahre :
    entschaedigungHalbcent 6000000 ⟨8, false⟩ = 18000000 := by decide

open JournG.Veraeusserung in
/-- **Frage:** Der Käufer der Zeitung hat sich nach dem Verkauf am 31. Jänner 2026 nicht ausdrücklich geäußert. Kann er mich
    am 15. Dezember 2026 kündigen? **Antwort:** Nein. Wer den Eintritt innerhalb der Frist nicht ausdrücklich ablehnt, kann den
    Vertrag innerhalb eines Jahres nach der Veräußerung nicht kündigen (§ 8 Abs 3 JournG); der 15. Dezember 2026 liegt in diesem
    Jahr. Davon unberührt bleibt die Auflösung aus wichtigem Grund (§ 8 Abs 4, nicht modelliert). Am 31. Jänner 2027 wäre die Kündigung noch gesperrt, am 1. Februar 2027 nicht mehr (Lesart zur Zählung). -/
theorem frage_kuendigung_nach_verkauf :
    kuendigungGesperrt ⟨2026, 1, 31⟩ ⟨2026, 12, 15⟩ .schweigt = true ∧
    kuendigungGesperrt ⟨2026, 1, 31⟩ ⟨2027, 1, 31⟩ .schweigt = true ∧
    kuendigungGesperrt ⟨2026, 1, 31⟩ ⟨2027, 2, 1⟩ .schweigt = false := by decide

/-! ## Freie Mitarbeit -/

open JournG.FreieMitarbeiter in
/-- **Frage:** Ich schreibe frei für das Magazin einer Zeitung, regelmäßig, nicht nebenbei, ohne eigene Firma. Bin ich ständige
    freie Mitarbeiterin im Sinn des Journalistengesetzes? **Antwort:** Ja, wenn alle Wertungen so ausfallen: kein Arbeitsverhältnis, Gestaltung ständig,
    keine Nebenbeschäftigung, im Wesentlichen persönlich, keine unternehmerische Struktur und wirtschaftliche Abhängigkeit vom
    Medium (RS0121566, im Modell als zusätzliche Voraussetzung gelesen). Für den Österreichischen Rundfunk gilt das nie. -/
theorem frage_freie_mitarbeiterin :
    staendigerFreier musterFreie = .ja ∧ staendigerFreier { musterFreie with imOrf := true } = .nein := by decide

end AustrianLawLean.Fragen.Journalisten
