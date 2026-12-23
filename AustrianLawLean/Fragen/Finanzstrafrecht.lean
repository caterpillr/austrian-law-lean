import AustrianLawLean.FinStrG.Selbstanzeige
import AustrianLawLean.FinStrG.Tatbestand
import AustrianLawLean.FinStrG.Verjaehrung
import AustrianLawLean.FinStrG.Zustaendigkeit

/-!
# Fragen: Finanzstrafrecht

Beispielfragen an die Module von AP 56. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Finanzstrafrecht

/-! ## Finanzstrafrecht: Zuständigkeit, Selbstanzeige, Verjährung -/

open FinStrG.Zustaendigkeit in
/-- **Frage:** Ich habe vorsätzlich 120 000 Euro Einkommensteuer verkürzt. Muss ich mit einem Strafverfahren
    vor dem Strafgericht rechnen?
    **Antwort:** Nein, das Gericht ist erst zuständig, wenn der strafbestimmende Wertbetrag 150 000 Euro
    übersteigt (§ 53 Abs 1 FinStrG). Bei 120 000 Euro entscheidet die Finanzstrafbehörde, und weil der Betrag
    33 000 Euro übersteigt, ein Spruchsenat (§ 58 Abs 2 lit a FinStrG). Das gilt auch für ältere Taten, über die erst jetzt in
    erster Instanz entschieden wird. -/
theorem frage_gericht_ab_150000 :
    organ { wertCent := 12000000, vorsaetzlich := true } [{ wertCent := 12000000, vorsaetzlich := true }]
      true false = .spruchsenatWertbetrag := by
  decide

open FinStrG.Zustaendigkeit in
/-- **Frage:** Ich habe in zwei Jahren vorsätzlich je 100 000 Euro Umsatzsteuer verkürzt, über beide wurde noch
    nicht entschieden, beide gehören zur selben Finanzstrafbehörde. Ist jetzt das Gericht zuständig, obwohl jede
    Tat für sich unter 150 000 Euro liegt?
    **Antwort:** Ja, die Beträge mehrerer zusammentreffender vorsätzlicher Finanzvergehen werden zusammengerechnet
    (§ 53 Abs 1 FinStrG); 200 000 Euro übersteigen 150 000 Euro. Wäre über eines schon rechtskräftig
    entschieden worden, zählte es nicht mit. Bei Taten vor 2021 muss auch schon damals dieselbe Behörde zuständig gewesen sein, also dasselbe Finanzamt oder Zollamt. -/
theorem frage_zusammenrechnung :
    organ { wertCent := 10000000, vorsaetzlich := true }
      [{ wertCent := 10000000, vorsaetzlich := true }, { wertCent := 10000000, vorsaetzlich := true }]
      true false = .gericht := by
  decide

open FinStrG.Selbstanzeige in
/-- **Frage:** Ich zeige vorsätzlich verkürzte Steuern von 40 000 Euro an, bevor die schon angekündigte
    Betriebsprüfung beginnt. Muss ich zusätzlich zur Nachzahlung noch etwas zahlen, damit die Selbstanzeige
    straffrei macht?
    **Antwort:** Ja, bei einer Selbstanzeige anlässlich einer angemeldeten Prüfung ist bei vorsätzlich oder grob
    fahrlässig begangenen Finanzvergehen auch eine Abgabenerhöhung zu entrichten (§ 29 Abs 6 FinStrG). Bei 40 000
    Euro Mehrbetrag sind es 15 %, also 6 000 Euro (die Stufe über 33 000 Euro). Ohne angemeldete Prüfung entfällt
    sie. -/
theorem frage_abgabenerhoehung :
    abgabenerhoehungSumme 4000000 = 600000 ∧
    ergebnis { einlangen := 100, entdeckung := .keineBekannte, schuld := .vorsatz, anlassPruefung := true, pruefungAngemeldet := true,
               mehrbetragSummeCent := 4000000, geschuldetCent := 4000000, fristgerechtGezahltCent := 4000000 }
      = .nichtStraffrei .abgabenerhoehungNichtEntrichtet ∧
    ergebnis { einlangen := 100, entdeckung := .keineBekannte, schuld := .vorsatz, geschuldetCent := 4000000,
               fristgerechtGezahltCent := 4000000 } = .straffrei := by
  decide

open FinStrG.Selbstanzeige AVG.Fristen in
/-- **Frage:** Das Finanzamt hat mich am Montag, 14. Dezember 2026, als Verdächtigen einer Steuerhinterziehung
    befragt. Am Dienstag, 15. Dezember, gebe ich eine Selbstanzeige zur Post, sie langt am Donnerstag, 17.
    Dezember, ein. Bin ich damit straffrei?
    **Antwort:** Nein, die Selbstanzeige wirkt nicht, wenn zum Zeitpunkt der Selbstanzeige schon eine
    Verfolgungshandlung gegen den Anzeiger gesetzt war (§ 29 Abs 3 lit a FinStrG); die Befragung als
    Verdächtiger ist eine. Maßgebend ist das Einlangen bei der Behörde, nicht die Postaufgabe (OGH RS0086250). -/
theorem frage_selbstanzeige_nach_befragung :
    ergebnis { einlangen := tagNr 2026 12 17, entdeckung := .keineBekannte, verfolgungshandlung := some (tagNr 2026 12 14),
               schuld := .vorsatz } = .nichtStraffrei .verfolgungshandlungGesetzt := by
  decide

open FinStrG.Tatbestand in
/-- **Frage:** Ich habe aus Unachtsamkeit eine Rechnung doppelt abgesetzt, bei gewöhnlicher Sorgfalt hätte ich
    es gemerkt (leichte Fahrlässigkeit). Bin ich nach dem Finanzstrafgesetz als Abgabenhinterzieher oder wegen
    grob fahrlässiger Verkürzung strafbar?
    **Antwort:** Nein, die Abgabenhinterziehung verlangt Vorsatz (§ 33 FinStrG), die grob fahrlässige
    Abgabenverkürzung grobe Fahrlässigkeit, also ungewöhnliche und auffallende Sorgfaltswidrigkeit (§ 34, § 8
    Abs 3 FinStrG). Leichte Fahrlässigkeit reicht für beide nicht; die Steuer wird trotzdem nachgefordert. -/
theorem frage_leichte_fahrlaessigkeit :
    ergebnis { schuld := .leichtFahrlaessig } = .tatbestandNichtErfuellt .nurLeichteFahrlaessigkeit := by
  decide

open FinStrG.Verjaehrung AVG.Fristen in
/-- **Frage:** Ich habe 2019 die Körperschaftsteuer vorsätzlich zu niedrig erklärt, der unrichtige Bescheid
    wurde am 30. Juni 2020 bekanntgegeben, seither gab es keine Verfolgungshandlung. Kann ich im Dezember 2026
    noch bestraft werden?
    **Antwort:** Nein, die Strafbarkeit verjährt nach fünf Jahren ab dem Eintritt des Erfolgs (§ 31 Abs 1 und 2
    FinStrG), hier mit Ablauf des 30. Juni 2025. Die hinterzogene Abgabe selbst kann das Finanzamt wegen der
    zehnjährigen Frist (§ 207 Abs 2 BAO) aber noch festsetzen. -/
theorem frage_strafverjaehrung :
    verjaehrt { tatEnde := ⟨2020, 6, 30⟩, erfolgEintritt := some ⟨2020, 6, 30⟩,
                anspruchEntstehungsJahr := some 2019 } ⟨2026, 12, 5⟩ = .ja := by
  decide

end AustrianLawLean.Fragen.Finanzstrafrecht
