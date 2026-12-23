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
    Kündigungsfrist sechs Monate? **Antwort:** Im Modell ja, nach einer Lesart. Nach § 4 JournG beträgt sie mindestens drei Monate und
    erhöht sich nach fünf Jahren mit jedem Jahr um einen Monat bis höchstens zwölf; das Modell zählt die Erhöhungen so, dass bei fünf
    vollendeten Jahren vier, bei sieben sechs Monate herauskommen. Zählt man die erste Erhöhung erst nach dem sechsten vollendeten Jahr,
    sind es fünf Monate (`kuendigungsfristMonateSpaet`); der Wortlaut entscheidet das nicht. Hier sind sieben vollendete Jahre angenommen. -/
theorem frage_kuendigungsfrist_sieben_jahre : kuendigungsfristMonate 7 = 6 ∧ kuendigungsfristMonateSpaet 7 = 5 := by decide

open JournG.Kuendigung in
/-- **Frage:** Ich arbeite seit 15 Jahren als festangestellter Redakteur. Kann mir die Zeitung mit drei Monaten Frist kündigen?
    **Antwort:** Nein, nach der Lesart des Modells: Es zählt die Erhöhungen so, dass ab dem 13. vollendeten Jahr die gesetzliche Frist zwölf Monate beträgt (§ 4 JournG; bei der anderen Zählung
    (`kuendigungsfristMonateSpaet`) wären es bei 15 Jahren ebenfalls zwölf); eine kürzere
    Vereinbarung im Arbeitsvertrag gilt nicht (§ 14 JournG, im Modell als Günstigkeitsvergleich gelesen). -/
theorem frage_kuerzere_vereinbarung :
    massgeblicheFrist 3 (kuendigungsfristMonate 15) = 12 ∧ massgeblicheFrist 3 (kuendigungsfristMonateSpaet 15) = 12 := by decide

open JournG.Kuendigung in
/-- **Frage:** Ich bin am 1. März 2014 als Redakteurin eingetreten. Habe ich am 1. März 2024 schon Anspruch auf mindestens 39 Werktage Urlaub?
    **Antwort:** Nach der Lesart des Modells nein, noch nicht: § 3 JournG verlangt „mehr als zehnjährige Dauer“, und am zehnten Jahrestag sind es genau zehn
    Jahre (ob der zehnte Jahrestag schon „mehr als zehn Jahre“ bedeutet, sagt das Gesetz nicht; die Randzählung und die Wahl des Stichtags sind Lesarten). Am 2. März 2024 sind es
    mindestens 39 Werktage, davor mindestens 30; das Gesetz nennt Mindestwerte, ein Vertrag kann mehr geben. -/
theorem frage_urlaub_zehn_jahre :
    urlaubMindestWerktage ⟨2014, 3, 1⟩ ⟨2024, 3, 1⟩ = 30 ∧ urlaubMindestWerktage ⟨2014, 3, 1⟩ ⟨2024, 3, 2⟩ = 39 := by decide

open JournG.Kuendigung in
/-- **Frage:** Über den Zeitungsverlag ist das Insolvenzverfahren eröffnet. Ich bin seit drei Jahren Redakteurin, im Vertrag stehen sechs
    Monate Kündigungsfrist. Muss der Insolvenzverwalter diese sechs Monate einhalten, wenn er nach § 25 Abs 1 IO kündigt?
    **Antwort:** Nein, nach der Lesart des Modells: § 25 Abs 1 IO nennt die gesetzliche, die kollektivvertragliche und eine vereinbarte
    **kürzere** Frist; das sind hier die drei Monate des § 4 JournG (angenommen: kein Kollektivvertrag mit längerer Frist, das
    Arbeitsverhältnis ist angetreten, der Zeitraum der Z 1 bis 3 gewahrt und die Zeitungsunternehmung wird nicht aufgelassen; bei einer
    Auflassung sind es sechs Monate nach § 10 JournG). Den Schaden kann die Redakteurin als Insolvenzforderung
    verlangen (§ 25 Abs 2 IO, nicht modelliert). Zur Vorgängerbestimmung § 25 Abs 1 KO hat der OGH als Obersatz gesagt, dass der
    Masseverwalter nur an die gesetzliche oder die vereinbarte kürzere Frist gebunden ist (4 Ob 88, 89/78, SZ 51/186); für das
    geltende Recht und das JournG ist das eine Analogie. -/
theorem frage_insolvenzverwalter_frist : fristInsolvenzverwalter false none (some 6) .offen 3 = some 3 := by decide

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
    kuendigungGesperrt .offen ⟨2026, 1, 31⟩ ⟨2026, 12, 15⟩ .schweigt = .ja ∧
    kuendigungGesperrt .offen ⟨2026, 1, 31⟩ ⟨2027, 1, 31⟩ .schweigt = .ja ∧
    kuendigungGesperrt .offen ⟨2026, 1, 31⟩ ⟨2027, 2, 1⟩ .schweigt = .nein := by decide

/-! ## Freie Mitarbeit -/

open JournG.FreieMitarbeiter in
/-- **Frage:** Ich schreibe frei für das Magazin einer Zeitung, regelmäßig, nicht nebenbei, ohne eigene Firma. Bin ich ständige
    freie Mitarbeiterin im Sinn des Journalistengesetzes? **Antwort:** Offen. Die Angaben der Frage (Medienunternehmen, journalistische Mitwirkung, ständig, keine Nebenbeschäftigung, keine unternehmerische Struktur)
    entscheiden es nicht: Es fehlen die Angaben, ob ein Arbeitsverhältnis besteht, ob die Arbeit im Wesentlichen persönlich erbracht wird, und die wirtschaftliche Abhängigkeit vom
    Medium (RS0121566, im Modell als zusätzliche Voraussetzung gelesen, `abhaengigkeit_lesart`). Ja, wenn diese alle bejaht werden; nein, sobald eine davon feststehend verneint wird. Für den Österreichischen Rundfunk gilt das nie. -/
theorem frage_freie_mitarbeiterin :
    let angaben : Mitarbeit :=
      { inMedienunternehmen := true, imOrf := false, journalistischMitwirkend := true, keinArbeitsverhaeltnis := .offen,
        staendig := .ja, keineNebenbeschaeftigung := .ja, persoenlich := .offen, keineUnternehmerischeStruktur := .ja,
        wirtschaftlicheAbhaengigkeit := .offen }
    staendigerFreier angaben = .offen ∧
    staendigerFreier { angaben with keinArbeitsverhaeltnis := .ja, persoenlich := .ja, wirtschaftlicheAbhaengigkeit := .ja } = .ja ∧
    staendigerFreier { angaben with wirtschaftlicheAbhaengigkeit := .nein } = .nein ∧
    staendigerFreier { angaben with imOrf := true } = .nein := by decide

end AustrianLawLean.Fragen.Journalisten
