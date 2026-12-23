import AustrianLawLean.HeimarbG.Entgelt
import AustrianLawLean.HeimarbG.Urlaub
import AustrianLawLean.HeimarbG.Pflichten

/-!
# Fragen: Heimarbeit

Beispielfragen an die Module `HeimarbG/Entgelt.lean`, `HeimarbG/Urlaub.lean` und `HeimarbG/Pflichten.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module,
besonders die Rundung auf ganze Cent und die Lesarten der Fristen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heimarbeit

/-! ## Heimarbeit: Entgelt, Urlaub und Pflichten des Auftraggebers -/

open HeimarbG.Entgelt in
/-- **Frage:** Ich nähe zuhause im Auftrag einer Firma und habe in einem Halbjahr 5 000 € Arbeitsentgelt erzielt (ohne Unkostenzuschläge). Steht mir dafür Feiertagsentgelt
    zu, und wie viel? **Antwort:** Ja, 200 €. Das Feiertagsentgelt ist bei Heimarbeitern ein Zuschlag von 4 vH auf die Entgelte des Berechnungszeitraums (§ 18 Abs 2 und 3 HeimarbG); für Angehörige der
    evangelischen Kirche AB und HB, der Altkatholischen und der Evangelisch-methodistischen Kirche sind es 4 1/3 vH, im Beispiel (abgerundet) 216,66 €. **Annahme:** Kein Urlaubsentgelt und
    kein Entgelt wegen Krankheit im Zeitraum. -/
theorem frage_feiertagsentgelt :
    feiertagsentgeltCent (feiertagsgrundlage ⟨500000, 0, 0, 0, 0⟩) false = 20000 ∧
    feiertagsentgeltCent (feiertagsgrundlage ⟨500000, 0, 0, 0, 0⟩) true = 21666 := by decide

open HeimarbG.Entgelt in
/-- **Frage:** Der Auftraggeber hat mich zur Abholung der Arbeit bestellt, ich war pünktlich da, musste aber 30 Minuten warten. Bekomme ich die Wartezeit bezahlt, wenn mein Stundenlohn 12 €
    beträgt? **Antwort:** Nein. Erst eine Wartezeit, die 30 Minuten übersteigt, ist zu vergüten (§ 13 Abs 2 HeimarbG); bei 31 Minuten wären es dann aber alle 31 Minuten, also 6,20 €. -/
theorem frage_wartezeit : wartezeitVerguetungCent 30 1200 true = 0 ∧ wartezeitVerguetungCent 31 1200 true = 620 := by decide

open HeimarbG.Urlaub in
/-- **Frage:** Ich arbeite seit sechs Monaten ununterbrochen als Heimarbeiterin für denselben Auftraggeber. Habe ich schon Urlaub verdient, und wie viel? **Antwort:** Ja, 15 Werktage. Der erste
    Anspruch entsteht nach sechs Monaten (§ 20 Abs 1 HeimarbG); zweieinhalb Werktage je Monat (§ 20 Abs 3). Nach fünf Monaten wäre es noch kein Anspruch (die Monate zählen aber auf den nächsten). -/
theorem frage_urlaub_sechs_monate :
    ausmassHalbeWerktage 6 6 = some 30 ∧ ausmassHalbeWerktage 5 5 = none := by decide

open HeimarbG.Urlaub in
/-- **Frage:** Meine Urlaubsansprüche aus dem Beschäftigungsjahr, das am 31. Dezember 2026 geendet hat: Kann ich sie am 31. Dezember 2028 noch einklagen? **Antwort:** Ja, sogar noch am 2. Jänner 2029. Die Frist
    von zwei Jahren ab dem Ende des Beschäftigungsjahres (§ 21 Abs 5 HeimarbG) endet am 31. Dezember 2028. Das ist ein Sonntag, der 1. Jänner ist ein Feiertag; darum genügt die Klage am Dienstag, dem 2. Jänner 2029.
    Am 3. Jänner ist der Anspruch verjährt, wenn der Auftraggeber zum Verbrauch aufgefordert und auf die Verjährung hingewiesen hat. Hat er das nie getan, ist offen, ob der Urlaub verjährt: Für
    Heimarbeit haben die Gerichte das noch nicht entschieden. Ebenso wenig ist entschieden, ob beim Urlaub ein freier letzter Tag die Frist verlängert. Wer sichergehen will, klagt vor dem 31. Dezember 2028. -/
theorem frage_urlaub_verjaehrung :
    verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 12, 31⟩ false false = .nein ∧
    verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 2⟩ false false = .nein ∧
    verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ false true = .ja ∧
    verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ false false = .offen := by decide +kernel

open HeimarbG.Pflichten in
/-- **Frage:** Darf mir der Auftraggeber am Stephanstag (26. Dezember 2026) Heimarbeit liefern? **Antwort:** Nein. An Sonntagen und an den Feiertagen des Arbeitsruhegesetzes darf Heimarbeit weder
    ausgegeben noch abgeholt werden (§ 12 HeimarbG); der 26. Dezember ist ein Feiertag, auch wenn er auf einen Samstag fällt. Am Heiligen Abend (24. Dezember, kein Feiertag nach dem ARG) ginge es. -/
theorem frage_stephanstag : ausgabeVerboten ⟨2026, 12, 26⟩ = true ∧ ausgabeVerboten ⟨2026, 12, 24⟩ = false := by decide

open HeimarbG.Pflichten in
/-- **Frage:** Mein Kind (acht Jahre, im gemeinsamen Haushalt) ist krank, ich brauche acht Tage zur Pflege. Bekomme ich für alle acht Tage Entgeltersatz? **Antwort:** Nein, nur für sechs Tage, und nur einmal im Kalenderjahr
    (§ 26 Abs 1 HeimarbG), von der Krankenversicherung, nicht vom Auftraggeber. **Annahme:** Ich bin nach § 122 ASVG versichert und habe im Kalenderjahr noch keinen Entgeltersatz bezogen. -/
theorem frage_pflegefall : pflegefallTage 8 true true true false = some 6 := by decide

end AustrianLawLean.Fragen.Heimarbeit
