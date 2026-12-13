import AustrianLawLean.BSchEG.Anspruch
import AustrianLawLean.BSchEG.Hoehe

/-!
# Fall: Dauerregen im Dezember auf der Dachbaustelle (fiktiv)

## Sachverhalt

Der Dachdeckerbetrieb einer Mitarbeiterin namens Selma deckt im Dezember 2025 ein Mehrfamilienhaus neu ein. Selma ist
Dachdeckergesellin, ihr vereinbarter Stundenlohn beträgt 20 Euro brutto, dazu eine Höhenzulage von 1,50 Euro je Stunde
und ein Schmutzzuschlag von 0,80 Euro je Stunde. Am Montag, dem 8. Dezember 2025, regnet es den ganzen Tag, die Baustelle
bleibt zu. Am Dienstag, dem 9. Dezember 2025, regnet es noch immer, der Chef stellt die Arbeit ein, acht Arbeitsstunden fallen
aus. Am Mittwoch, dem 10. Dezember 2025, ordnet der Chef an, dass Selma vier Stunden auf der Baustelle auf das Ende des Regens
wartet; sie geht heim. Selma hat in diesem Schlechtwetterjahr (seit dem 1. November 2025) bisher 100 Halbstunden entschädigt
bekommen.

## Was der Fall zeigt

* **Feiertag (§ 5 Abs 4 BSchEG, `selma_feiertag`):** Am 8. Dezember gibt es keine Schlechtwetterentschädigung, obwohl es regnet:
  der Tag ist ein Feiertag.
* **Anspruch und Höhe (§§ 3, 4 und 6 BSchEG, `selma_dienstag`):** Am 9. Dezember besteht Anspruch (Annahmen: Schlechtwetter
  ist festgestellt, Selma ist nicht ausgenommen). Maßgeblich sind 21,50 Euro je Stunde (Stundenlohn und Höhenzulage, ohne den
  Schmutzzuschlag, § 6 Abs 1 Satz 2 und 3); 60 vH für acht Stunden sind 103,20 Euro. Die Grenze von 320 Stunden spielt keine
  Rolle, 100 von 640 Halbstunden sind verbraucht (`selma_dienstag_hoehe`).
* **Anwesenheit (§ 5 Abs 2 Satz 3 BSchEG, `selma_mittwoch`):** Die Anordnung von vier Stunden ist nicht rechtmäßig; Selma
  behält den Anspruch, obwohl sie geht. Bei drei Stunden wäre der Anspruch verloren.
* **Rückerstattung (§ 8, § 10 Abs 1 BSchEG, `selma_erstattung`):** Für den Dienstag bekommt der Arbeitgeber 134,16 Euro
  zurück, den Antrag kann er für den Abrechnungszeitraum Dezember 2025 bis zum 31. März 2026 stellen.

## Verwendete Normen

RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: BSchEG 1957 § 1
(`NOR40279684`), § 2 (`NOR40263567`), § 3 (`NOR40185940`), § 4 (`NOR40279685`), § 5 (`NOR40163642`), § 6 (`NOR40163643`),
§ 8 (`NOR40053760`), § 10 (`NOR40163644`). Der Fall rechnet mit der heutigen Fassung; ob 2025 dieselben Beträge und Sätze
galten, ist nicht geprüft.

## Nicht modelliert

* Ob am 9. Dezember Schlechtwetter im Sinne des § 3 vorliegt (Wertung, im Fall angenommen), die Entscheidung des Arbeitgebers
  nach Anhörung des Betriebsrats (§ 5 Abs 1) und die Kriterien der Bauarbeiter-Urlaubs- und Abfertigungskasse (§ 3 Abs 2).
* Dass die Lohnbestandteile 2025 in dieser Höhe vereinbart waren, die Umrechnung in Halbstunden und Fristen für den Fall,
  dass der Antrag verspätet kommt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Schlechtwetter

open BSchEG.Anspruch BSchEG.Hoehe

/-- Selmas Lohnbestandteile je Stunde in Cent. -/
def selmaLohn : Lohn where
  stundenlohn := 2000
  leistungszulage := 0
  praemie := 0
  werkzeugzulage := 0
  hoehenzulage := 150
  mehrarbeitszuschlag := 0
  sonnFeiertagszuschlag := 0
  schmutzErschwernisGefahr := 80

/-- Selmas Lage an einem Tag; Anordnung nur am Mittwoch. -/
def selmaLage (tag : Grundlagen.Datum) (anordnungMin : Option Nat) : Lage where
  geltung := geltung .dachdecker false false
  ausnahme := .nein
  schlechtwetter := .ja
  lohnausfall := true
  tag := tag
  andereArbeitVerweigert := false
  andereArbeitZumutbar := .nein
  anwesenheitAngeordnetMin := anordnungMin
  unterkunftVorhanden := true
  verblieben := false

/-- Am Feiertag (8. Dezember) kein Anspruch, trotz Schlechtwetter. -/
theorem selma_feiertag : pruefe (selmaLage ⟨2025, 12, 8⟩ none) = .keinAnspruch .feiertag := by decide

/-- Am Dienstag Anspruch. -/
theorem selma_dienstag : pruefe (selmaLage ⟨2025, 12, 9⟩ none) = .anspruch := by decide

/-- Höhe am Dienstag: maßgeblicher Stundenlohn 21,50 Euro (ohne Schmutzzuschlag), acht Stunden = 16 Halbstunden, innerhalb der
    Jahresgrenze (100 verbraucht): 103,20 Euro (1 032 000 Hundertstelcent). -/
theorem selma_dienstag_hoehe :
    selmaLohn.massgeblich = 2150 ∧ kappung true 100 16 = 16 ∧ entschaedigung selmaLohn.massgeblich (kappung true 100 16) = 1032000 := by
  decide

/-- Am Mittwoch: Anordnung von 240 Minuten nicht rechtmäßig, Selma geht, Anspruch bleibt; bei 180 Minuten wäre er verloren. -/
theorem selma_mittwoch :
    pruefe (selmaLage ⟨2025, 12, 10⟩ (some 240)) = .anspruch ∧
    pruefe (selmaLage ⟨2025, 12, 10⟩ (some 180)) = .keinAnspruch .verbleibVerweigert := by decide

/-- Rückerstattung für den Dienstag: 103,20 Euro plus 30 vH = 134,16 Euro; der Antrag ist bis 31. März 2026 möglich. -/
theorem selma_erstattung :
    erstattung selmaLohn.massgeblich 16 = 1341600 ∧ antragFristEnde ⟨2025, 12, 31⟩ = ⟨2026, 3, 31⟩ ∧
    antragRechtzeitig ⟨2025, 12, 31⟩ ⟨2026, 3, 31⟩ = true ∧ antragRechtzeitig ⟨2025, 12, 31⟩ ⟨2026, 4, 1⟩ = false := by decide

end AustrianLawLean.Faelle.Schlechtwetter
