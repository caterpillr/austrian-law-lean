import AustrianLawLean.DLSG.Geltungsbereich
import AustrianLawLean.DLSG.Scheck
import AustrianLawLean.DLSG.Pflichten

/-!
# Fall: Die Haushaltshilfe im Mai (fiktiver Fall)

## Sachverhalt

Die Arbeitgeberin (Privatperson) beschäftigt im Mai 2026 eine arbeitsberechtigte Haushaltshilfe in ihrer Wohnung: Fenster
putzen, Bügeln und Gartenarbeit (Rasen mähen) vom 5. bis zum 20. Mai 2026. Vereinbart sind 500 Euro Stundenlohn, 60 Euro
Abgeltung für nicht verbrauchten Urlaub und 50 Euro aliquote Sonderzahlungen; die Entlohnung soll mit Dienstleistungsscheck
erfolgen. Die Haushaltshilfe hat im selben Monat bei derselben Arbeitgeberin keinen weiteren Einsatz. Sie erhält die Schecks nach jedem Arbeitstag (§ 2 Abs 2 DLSG); die letzten
am 20. Mai 2026. Später fragt die Arbeitgeberin, wie es wäre, wenn die Hilfe einen Anbau außen verputzen sollte und ihre
Arbeitsberechtigung fehlte.

## Was der Fall zeigt

* **Der Einsatz fällt unter das Gesetz (`fall_erfasst`).** Alle Voraussetzungen des § 1 Abs 1 liegen vor (Wertung
  „haushaltstypisch“ bejaht, Annahme); das übrige Entgelt von 500 Euro liegt in der Entgeltgrenze von 551,10 Euro.
* **Urlaubsersatz und Sonderzahlungen zählen nicht für die Grenze (`fall_grenze_und_preis`).** Der Scheck lautet auf 610 Euro,
  obwohl das mehr ist als die Grenze; der Preis ist 622,20 Euro.
* **Die Haushaltshilfe muss die Schecks bis zum 30. Juni 2026 einreichen (`fall_frist`).**
* **Ohne Berechtigung und außerhalb des Gesetzes wäre § 28 AuslBG zu prüfen (`fall_verputzen`),** nicht die milde Folge des
  § 10 DLSG (VwGH Ro 2018/09/0007, Anwendung).

## Verwendete Normen

§§ 1, 2 Abs 3, 3 Abs 2, 4, 10 DLSG (`DLSG/Geltungsbereich.lean`, `DLSG/Scheck.lean`, `DLSG/Pflichten.lean`), § 5 Abs 2 ASVG
(Geringfügigkeitsgrenze, `ASVG/Pflichtversicherung.lean`).

## Nicht modelliert

* Ob Fensterputzen, Bügeln und Rasenmähen einfache haushaltstypische Tätigkeiten sind: Annahme des Falls (Wertung `ja`).
* Die Auszahlung durch die Österreichische Gesundheitskasse, das Beiblatt, das Hausgehilfen- und Hausangestelltengesetz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Dienstleistungsscheck

open AustrianLawLean.Grundlagen
open AustrianLawLean.DLSG.Geltungsbereich
open AustrianLawLean.DLSG.Scheck
open AustrianLawLean.DLSG.Pflichten

/-- Das Entgelt des Einsatzes in Cent (500 Euro, 60 Euro, 50 Euro). -/
def entgelt : Scheckentgelt := ⟨50000, 6000, 5000⟩

/-- Der Einsatz vom 5. bis 20. Mai 2026; die Wertung „haushaltstypisch“ ist als `ja` entschieden (Annahme des Falls). -/
def einsatz : Einsatz :=
  { arbeitsberechtigt := true, arbeitgeberNatuerlichePerson := true, imPrivathaushalt := true,
    haushaltstypisch := .ja, beginn := ⟨2026, 5, 5⟩, ende := ⟨2026, 5, 20⟩, scheckVereinbart := true,
    entgelteImMonat := [entgelt] }

/-- Der Einsatz fällt unter das Gesetz, solange die Wertung `ja` ist; bleibt sie offen, bleibt es das Ergebnis. -/
theorem fall_erfasst :
    erfasst ASVG.Pflichtversicherung.grenze2026 einsatz = .ja ∧
    erfasst ASVG.Pflichtversicherung.grenze2026 { einsatz with haushaltstypisch := .offen } = .offen := by
  decide

/-- Der Scheck lautet auf 610 Euro und kostet 622,20 Euro; das Entgelt für die Grenze beträgt nur 500 Euro. -/
theorem fall_grenze_und_preis :
    entgelt.wert = 61000 ∧ preisFuer entgelt = 62220 ∧ entgelt.fuerGrenze = 50000 ∧
    ASVG.Pflichtversicherung.grenze2026 < entgelt.wert := by
  decide

/-- Schecks vom 20. Mai 2026: Frist bis 30. Juni 2026 (Rechtzeitigkeit am 30. Juni, nicht am 1. Juli). -/
theorem fall_frist :
    uebermittlungsfrist ⟨2026, 5, 20⟩ = ⟨2026, 6, 30⟩ ∧ rechtzeitig ⟨2026, 5, 20⟩ ⟨2026, 6, 30⟩ = true ∧
    rechtzeitig ⟨2026, 5, 20⟩ ⟨2026, 7, 1⟩ = false := by
  decide

/-- Die Variante: Anbau außen verputzen ohne Arbeitsberechtigung: nicht haushaltstypisch (VwGH Ro 2018/09/0007, Anwendung),
    also fällt der Einsatz nicht unter das Gesetz und § 28 AuslBG ist zu prüfen, nicht die Ermahnung nach § 10 DLSG. -/
theorem fall_verputzen :
    erfasst ASVG.Pflichtversicherung.grenze2026
      { einsatz with arbeitsberechtigt := false, haushaltstypisch := .nein } = .nein ∧
    folge false (uebrigeMerkmale ASVG.Pflichtversicherung.grenze2026
      { einsatz with arbeitsberechtigt := false, haushaltstypisch := .nein }) 0 = .auslbgPruefen := by
  decide

end AustrianLawLean.Faelle.Dienstleistungsscheck
