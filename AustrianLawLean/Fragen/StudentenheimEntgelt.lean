import AustrianLawLean.StudHG.Entgelt
import AustrianLawLean.StudHG.Statut
import AustrianLawLean.StudHG.Schlichtung

/-!
# Fragen: Studentenheim – Entgelt, Kaution, Heimstatut, Schlichtung

Beispielfragen an die Module `StudHG/Entgelt.lean`, `StudHG/Statut.lean` und `StudHG/Schlichtung.lean` (Studentenheimgesetz).
Fassungen (StudHG): § 5 `NOR40212075`, § 9 `NOR40212080`, § 10 `NOR40212081`, § 11 `NOR40212082`, § 13 `NOR40212084`,
§ 14 `NOR40212085`, § 15 `NOR40212086`, § 18 `NOR40212090`, § 20 `NOR40212091`. Die Antworten gelten für Handlungen ab dem
1. September 2019 und im Modell (siehe Abschnitt „Lesarten“ der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StudentenheimEntgelt

open AustrianLawLean.Grundlagen

open StudHG.Entgelt in
/-- **Frage:** Darf mein Heimbetreiber das Entgelt mitten im Studienjahr erhöhen, weil er die Zimmer neu eingerichtet hat?
    **Antwort:** Nein. § 13 Abs 3 StudHG erlaubt eine Erhöhung während dieses Zeitraumes „nur zur Abgeltung zwischenzeitlicher
    Erhöhungen bei Tarifen, Steuern und Gebühren“; eine Neueinrichtung ist keine davon. -/
theorem frage_erhoehung_einrichtung : erhoehungVereinbar true .anderer 3000 5000 = false := by decide

open StudHG.Entgelt in
/-- **Frage:** Eine Gebühr, die auf meinen Heimplatz entfällt, steigt um 4 € im Monat. Kann im Vertrag eine Erhöhung um 6 €
    vereinbart werden?
    **Antwort:** Nein, im Modell (Lesart: „zur Abgeltung“ begrenzt den Betrag auf die Mehrbelastung von 4 €). Einer Erhöhung um
    4 € steht § 13 Abs 3 nicht entgegen; ob sie sonst zulässig ist, ist damit nicht gesagt.
    Vorausgesetzt ist eine Vereinbarung; eine einseitige Erhöhung sieht Satz 2 nicht vor. -/
theorem frage_erhoehung_gebuehr :
    erhoehungVereinbar true .gebuehren 600 400 = false ∧ erhoehungVereinbar true .gebuehren 400 400 = true := by decide

open StudHG.Entgelt in
/-- **Frage:** Bekomme ich die Kautionszinsen zurück, wenn es in meinem Heim keine Heimvertretung gibt, das Heimstatut die Zinsen
    aber an sie gehen lässt?
    **Antwort:** Ja, im Modell. Die Abweichung nach § 14 Abs 2 gilt nur, wo eine Heimvertretung eingerichtet ist; sonst sind
    Kaution und Zinsen nach Ende des Vertrags zurückzustellen, soweit sie nicht zur Tilgung berechtigter Forderungen dienen
    (§ 16b Abs 2 MRG). -/
theorem frage_kautionszinsen : zustehendeZinsen [⟨1800, false, true⟩] = 1800 := by decide

open StudHG.Entgelt in
/-- **Frage:** Ich habe 700 € Kaution hinterlegt, 12 € Zinsen sind angefallen, und eine berechtigte Forderung beträgt 90 €.
    Wie viel bekomme ich zurück?
    **Antwort:** Offen, solange nicht feststeht, ob die Zinsen an die Heimvertretung gehen. Ohne Heimvertretung oder ohne Klausel
    im Heimstatut sind es im Modell 622 €, mit beidem 610 € (§ 14 Abs 2 StudHG iVm § 16b Abs 2 MRG, „unverzüglich“). -/
theorem frage_kaution_rueckgabe :
    rueckzahlung 70000 [⟨1200, false, false⟩] 9000 = 62200 ∧ rueckzahlung 70000 [⟨1200, true, true⟩] 9000 = 61000 := by
  decide

open StudHG.Statut in
/-- **Frage:** In meinem Benützungsvertrag steht nichts zu den Kautionszinsen. Fehlt damit eine Pflichtangabe?
    **Antwort:** Ja. § 5 Abs 2 StudHG verlangt die Angabe der Kautionszinsen. Ob der Vertrag deswegen ungültig ist, sagt das
    Gesetz nicht; das Modell sagt nur, was fehlt. -/
theorem frage_kautionszinsen_fehlen :
    fehlendeAngaben (alleVertragsangaben.filter (· != .kautionszinsen)) = [.kautionszinsen] := by decide

open StudHG.Statut in
/-- **Frage:** Die Heimvertretung lehnt das neue Heimstatut ab. Darf der Betreiber es trotzdem gleich erlassen?
    **Antwort:** Nein. Nach § 15 Abs 1 StudHG ist erst der Schlichter zu befassen; ohne Einvernehmen darf der Betreiber
    erlassen, wenn trotz Vermittlung keine Einigung zustande kommt. -/
theorem frage_statut_gleich : statutErlassung true false false .offen = .schlichterZuBefassen := by decide

open StudHG.Statut in
/-- **Frage:** Die Änderung des Heimstatuts kommt im Studentenheimjahr ab 1. September 2026 zustande. Gilt sie schon ab
    1. September 2027, wenn nichts vereinbart ist?
    **Antwort:** Nein. Ohne frühere Vereinbarung wirkt sie erst mit Beginn des übernächsten Studentenheimjahres, im Beispiel am
    1. September 2028 (§ 15 Abs 3 StudHG). -/
theorem frage_statut_aenderung : aenderungWirksamAb ⟨2026, 9, 1⟩ none = some ⟨2028, 9, 1⟩ := by decide

open StudHG.Statut in
/-- **Frage:** Ich beziehe Studienbeihilfe. Habe ich in jedem Studentenheim Vorrang?
    **Antwort:** Offen. Jedenfalls nicht ohne weitere Voraussetzungen: Die Vorzugsregel des § 11 Abs 1 StudHG verlangt, dass die Aufnahme dem Widmungszweck entspricht und das
    Wohnbedürfnis auf der Entfernung beruht. Das Modell liest sie als Regel für bundesgeförderte Heime mit sozialem
    Förderzweck (Lesart); für andere Heime entscheidet es nichts, ob sie dort auch gilt, sagt es nicht. -/
theorem frage_vorrang : vorzuziehen true false ⟨true, .ja, .ja⟩ ⟨false, .ja, .ja⟩ = .offen := by decide

open StudHG.Schlichtung in
/-- **Frage:** Wir haben eine Heimvertretung und ich streite mit dem Betreiber über eine Nachzahlung. Kann ich gleich zum
    Schlichter?
    **Antwort:** Nein. Die Anrufung setzt nach § 18 Abs 2 StudHG voraus, dass auch unter Beiziehung der Heimvertretung keine
    Einigung erzielt werden konnte. -/
theorem frage_schlichter_sofort : anrufungZulaessig true false true = false := by decide

open StudHG.Schlichtung in
/-- **Frage:** Kostet mich das Schlichtungsverfahren etwas?
    **Antwort:** Nein, für Heimbewohner ist es kostenlos (§ 18 Abs 6 StudHG). Für den Betreiber sagt das Gesetz nichts. -/
theorem frage_schlichtung_kosten : kostenlos .heimbewohner = some true ∧ kostenlos .betreiber = none := by decide

open StudHG.Schlichtung in
/-- **Frage:** Meine Frist zur Klage endet am 30. April 2027, ich habe am 1. März den dauerhaft bestellten Schlichter schriftlich ersucht, und die
    Beendigung wurde am 31. März bestätigt. Läuft die Frist länger?
    **Antwort:** Ja, im Modell (Anrufung zulässig und Verfahren gehörig fortgesetzt, § 18 Abs 9 StudHG): Sie endet zwischen dem
    30. und dem 31. Mai 2027. Die Zählweise ordnet das Gesetz nicht an; die obere Grenze rechnet die Verschiebung von einem
    Wochenende oder Feiertag mit (hier: ein Kalender ohne Feiertag in diesen Tagen). -/
theorem frage_hemmung_studhg :
    gehemmtesEnde { karfreitagNotifiziert := .nein } ⟨2024, 4, 30⟩ ⟨2027, 4, 30⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ true
      = some (⟨2027, 5, 30⟩, ⟨2027, 5, 31⟩) := by decide +kernel

open StudHG.Entgelt in
/-- **Frage:** Mein Heim wird im Sommer als Beherbergungsbetrieb geführt. Muss ich in dieser Zeit trotzdem zahlen, wenn nichts
    vereinbart ist?
    **Antwort:** Offen. § 10 Abs 2 StudHG allein lässt nichts ruhen, weil das Ruhen im Benützungsvertrag vereinbart sein muss. Ob
    die Zahlungspflicht aus einem anderen Grund entfällt (etwa § 1096 ABGB, wenn der Heimplatz selbst nicht benützbar ist, siehe
    § 14 Abs 3 StudHG), rechnet das Modell nicht. -/
theorem frage_sommer : ruhenDerHauptpflichten false true = false := by decide

end AustrianLawLean.Fragen.StudentenheimEntgelt
