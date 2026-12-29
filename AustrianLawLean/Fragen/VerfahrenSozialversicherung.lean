import AustrianLawLean.ASVG.Bescheid367
import AustrianLawLean.ASVG.Leistungsantrag361
import AustrianLawLean.ASVG.Entscheidungsfristen368
import AustrianLawLean.ASVG.Unfallverfahren363
import AustrianLawLean.ASVG.Verwaltungsverfahren410

/-!
# Fragen: Verfahren bei der Sozialversicherung (§§ 361 bis 416 ASVG)

Beispielfragen an die Module zum Verfahren nach dem ASVG. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VerfahrenSozialversicherung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-- **Frage:** Ihre Invaliditätspension wurde in Österreich abgelehnt, weil Ihre Arbeitsfähigkeit nicht genug gemindert ist. Wann können Sie neu beantragen? **Antwort:** Nach 18 Monaten ab Rechtskraft der Ablehnung. Früher geht es, wenn Sie eine wesentliche Änderung glaubhaft belegen, sonst wird der neue Antrag zurückgewiesen (§ 362 ASVG). Ausnahmen gibt es etwa beim Rehabilitationsgeld. Gegen die Zurückweisung können Sie beim Arbeits- und Sozialgericht klagen, wenn Sie dort eine wesentliche Änderung Ihres Gesundheitszustands glaubhaft machen (§ 68 ASGG). -/
theorem frage_pension_neu_beantragen :
    Leistungsantrag361.zurueckweisen .rehaOderPensionMinderung ⟨2027, 3, 10⟩ ⟨2028, 9, 8⟩ nein false Leistungsantrag361.keine = ja ∧
    Leistungsantrag361.zurueckweisen .rehaOderPensionMinderung ⟨2027, 3, 10⟩ ⟨2028, 9, 8⟩ ja false Leistungsantrag361.keine = nein ∧
    Leistungsantrag361.zurueckweisen .rehaOderPensionMinderung ⟨2027, 3, 10⟩ ⟨2028, 9, 12⟩ nein false Leistungsantrag361.keine = nein ∧
    ASGG.Sozialklage67.gerichtEntscheidetInDerSache .asvg362 ja = some ja := by
  decide +kernel

/-- **Frage:** Wie lange darf die österreichische Krankenkasse brauchen, bis sie über Ihren Antrag auf eine Leistung entscheidet? **Antwort:** Bei der Krankenkasse zwei Wochen ab Antrag, bei Pensions- und Unfallversicherung sechs Monate (§ 368 ASVG). Eine Aussetzung des Verfahrens zählt nicht mit. Lehnt die Krankenkasse ab, gibt es den Bescheid meist nur auf Verlangen, also verlangen Sie ihn zuerst. Kommt er nicht, können Sie drei Monate nach diesem Verlangen klagen (§ 67 ASGG). -/
theorem frage_wie_lange_bescheid :
    Entscheidungsfristen368.bescheidBis .krankenversicherung ⟨2027, 3, 1⟩ 0 = some ⟨2027, 3, 15⟩ ∧
    Entscheidungsfristen368.bescheidBis .pensionOderZeiten ⟨2027, 3, 1⟩ 0 = some ⟨2027, 9, 1⟩ ∧
    Entscheidungsfristen368.bescheidBis .unfallversicherung ⟨2027, 3, 1⟩ 0 = some ⟨2027, 9, 1⟩ ∧
    ASGG.Sozialklage67.saeumigAb true ⟨⟨2027, 3, 1⟩, by decide⟩ (some ⟨⟨2027, 4, 1⟩, by decide⟩) true false ⟨2027, 7, 2⟩ = ja ∧
    ASGG.Sozialklage67.saeumigAb true ⟨⟨2027, 3, 1⟩, by decide⟩ (some ⟨⟨2027, 4, 1⟩, by decide⟩) true false ⟨2027, 6, 15⟩ = nein := by
  decide +kernel

/-- **Frage:** Die österreichische Krankenkasse hat Ihre Leistung abgelehnt. Bekommen Sie von selbst einen Bescheid? **Antwort:** Nein, bei der Krankenkasse in der Regel nur, wenn Sie ihn ausdrücklich verlangen. Von selbst kommt er, wenn die Kasse ohne Ihre Einwilligung eine Spitalspflege verfügt oder es um eine Auslandsbehandlung geht, die vorher genehmigt werden muss. Bei einer Pension bekommen Sie ihn jedenfalls (§ 367 ASVG). -/
theorem frage_bescheid_ohne_verlangen :
    Bescheid367.bescheid (.krankenversicherung false) ⟨false, true, false⟩ = nein ∧
    Bescheid367.bescheid (.krankenversicherung false) ⟨false, true, true⟩ = ja ∧
    Bescheid367.bescheid .pension ⟨false, false, false⟩ = ja ∧
    Bescheid367.bescheid (.krankenversicherung false) ⟨true, false, false⟩ = ja ∧
    Bescheid367.bescheid (.krankenversicherung true) ⟨false, false, false⟩ = ja := by
  decide

/-- **Frage:** Jemand stirbt in Österreich, während das Verfahren um eine Leistung der Sozialversicherung noch läuft. Wer führt es weiter? **Antwort:** Zuerst der Ehegatte oder eingetragene Partner, dann die Kinder, die Eltern, die Geschwister, aber jeweils nur, wenn sie mit der Person in häuslicher Gemeinschaft gelebt haben. Lebte niemand so mit ihr, führt die Verlassenschaft oder führen die Erben weiter (§ 408 ASVG). -/
theorem frage_tod_waehrend_verfahren :
    Entscheidungsfristen368.fortsetzen true (fun _ => ja) = some (.angehoerige .ehegatteOderPartner) ∧
    Entscheidungsfristen368.fortsetzen true (fun r => ofBool (r = .leiblicheKinder)) = some (.angehoerige .leiblicheKinder) ∧
    Entscheidungsfristen368.fortsetzen true (fun r => ofBool (r = .geschwister)) = some (.angehoerige .geschwister) ∧
    Entscheidungsfristen368.fortsetzen true (fun _ => nein) = some .verlassenschaftOderErben := by
  decide

/-- **Frage:** Ihr Kind hat sich im Kindergarten in Österreich verletzt, aber nur leicht. Muss die Einrichtung den Unfall der Unfallversicherung melden? **Antwort:** Ja, wenn es im letzten Jahr vor der Schulpflicht mindestens 16 Stunden dort ist und der Unfall versichert ist. Dann zählt auch eine leichte Verletzung. Die Einrichtung hat fünf Tage Zeit (§ 363 Abs 4 ASVG). Für jüngere Kinder gilt diese Meldepflicht nicht. -/
theorem frage_kindergarten_unfall :
    Unfallverfahren363.meldepflichtig (.schulunfall true) = ja ∧
    Unfallverfahren363.meldender (.schulunfall true) false = .schuleOderKindergarten ∧
    Unfallverfahren363.rechtzeitigGemeldet (.schulunfall true) ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ = some ja ∧
    Unfallverfahren363.rechtzeitigGemeldet (.schulunfall true) ⟨2027, 3, 10⟩ ⟨2027, 3, 16⟩ = some nein := by
  decide +kernel

/-- **Frage:** Sie sind in Österreich als Selbständige gemeldet, glauben aber, dass Sie in Wahrheit angestellt sind. Wer stellt das bindend fest? **Antwort:** Auf Ihren Antrag prüft die Krankenkasse. Kommt sie anders als die Sozialversicherung der Selbständigen zur Anstellung, stellt sie das mit Bescheid fest, und der rechtskräftige Bescheid bindet die Behörden, solange sich nichts Wesentliches ändert (§§ 412c und 412e ASVG). -/
theorem frage_selbstaendig_oder_angestellt :
    Verwaltungsverfahren410.eingeleitet (.antrag true) = true ∧
    Verwaltungsverfahren410.bescheidDerKasseNoetig (.streit false) = true ∧
    Verwaltungsverfahren410.gebunden (.streit true) false = true ∧
    Verwaltungsverfahren410.gebunden (.streit true) true = false := by
  decide

end AustrianLawLean.Fragen.VerfahrenSozialversicherung
