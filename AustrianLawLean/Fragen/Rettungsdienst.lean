import AustrianLawLean.TRDG.Einsatz
import AustrianLawLean.TRDG.Kosten
import AustrianLawLean.TRDG.Strafen

/-!
# Fragen: Rettungsdienst in Tirol

Beispielfragen an die Module des Tiroler Rettungsdienstgesetzes 2009 (TRDG). Die Antworten gelten im Modell (siehe
Dateikopf der Module): Die Gefahr, die ärztliche Beurteilung, die Wertung der Mutwilligkeit und die Nächtigungszahlen sind
Eingaben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Rettungsdienst

/-! ## Notruf und Krankentransport -/

open TRDG.Einsatz in
/-- **Frage:** Mein Nachbar ist nach einem Sturz bewusstlos und atmet kaum. Ich rufe den Notruf. Ist das Notfallrettung?
    **Antwort:** Ja. Es besteht Lebensgefahr ohne sofortige Versorgung, und das ist ein Notfallpatient nach § 2 Abs 1 lit a
    TRDG; ob ein Arzt den Transport bestellt hat, spielt dann keine Rolle. **Annahme:** Die Gefahr ohne Versorgung ist
    festgestellt (Tatfrage im Feld `gefahrOhneVersorgung`). -/
theorem nachbar_bewusstlos : leistung ⟨true, false, false, false⟩ = .notfallrettung := by
  decide

open TRDG.Einsatz in
/-- **Frage:** Meine Mutter wird nach einer Operation von der Klinik zur Dialyse gebracht. Der Arzt hat den Transport verordnet,
    sie braucht keine Intensivbetreuung und es ist kein Notfall. Ist das ein qualifizierter Krankentransport?
    **Antwort:** Ja, nach § 2 Abs 2 TRDG: ärztlich notwendig, kein Notfallpatient, nicht fachärztlich begleitete
    Intensivpatientin. **Annahme:** Die ärztliche Beurteilung liegt vor, und der Transport erfolgt mit einem Rettungsfahrzeug
    unter Begleitung durch Sanitäter (zur Fahrt mit dem Taxi siehe die nächste Frage). -/
theorem mutter_dialyse : leistung ⟨false, true, false, true⟩ = .qualifizierterKrankentransport := by
  decide

open TRDG.Einsatz in
/-- **Frage:** Dieselbe Fahrt zur Dialyse, aber mit dem Taxi, weil der Arzt es so verordnet hat. Ist sie ein qualifizierter
    Krankentransport nach dem Tiroler Rettungsdienstgesetz?
    **Antwort:** Nein. Nach § 2 Abs 2 gehört zum Krankentransport die Begleitung durch Ärzte oder Sanitäter mit
    Rettungsfahrzeugen oder Hubschraubern; ein Taxi erfüllt das nicht. **Annahme:** Keine Notfallsituation. -/
theorem taxi_dialyse : leistung ⟨false, true, false, false⟩ = .keinLeistungsbegriff := by
  decide

/-! ## Gemeindebeitrag -/

open TRDG.Kosten in
/-- **Frage:** Unsere Gemeinde hat 2 000 Hauptwohnsitze und keine Nächtigungen, das Jahr hat 365 Tage. Nach der Übergangsregel des § 18 wird
    sie erst im Lauf des Jahres in den neuen Rettungsdienst aufgenommen (Tag 182). Zahlt sie in diesem Jahr den vollen Beitrag?
    **Antwort:** Nein. Der Beitrag nach § 11 Abs 1 wären 8 000 Euro (800 000 Cent, ohne Wertsicherung nach Abs 4 und ohne den
    zweiten Beitrag nach Abs 2). Nach § 18 Abs 2 zahlt sie nur für den restlichen Teil des
    Jahres; nach der Lesart des Modells sind das 184 Tage, also 403 287 Cent (4 032,87 Euro) abgeschnitten. Ob das Gesetz so
    rechnet, steht im Modell als Lesart. -/
theorem gemeinde_start_juli :
    (⟨2000, 0, 365⟩ : Gemeinde).beitragAufnahmeTag 182 = 403287 ∧
    (⟨2000, 0, 365⟩ : Gemeinde).beitragGanzCent = 800000 ∧
    (⟨2000, 0, 365⟩ : Gemeinde).beitragAufnahmeTag 182 < (⟨2000, 0, 365⟩ : Gemeinde).beitragGanzCent := by
  decide

/-! ## Strafen -/

open TRDG.Strafen in
/-- **Frage:** Ich habe aus Mutwillen den öffentlichen Rettungsdienst alarmiert, obwohl niemand Hilfe brauchte. Bin ich strafbar?
    **Antwort:** Ja, eine Verwaltungsübertretung nach § 17 Abs 1 lit a TRDG; die Geldstrafe ist bis 5 000 Euro (500 000 Cent)
    möglich. **Annahme:** Die Alarmierung des öffentlichen Rettungsdienstes ist erfolgt und die Mutwilligkeit festgestellt
    (Wertung `ja`); wäre sie offen, bliebe das Ergebnis offen. -/
theorem mutwilliger_notruf :
    (⟨.alarmierung, .ja, false⟩ : Tat).ergebnis = .verwaltungsuebertretung ∧ strafeZulaessig 500000 = true := by
  decide

end AustrianLawLean.Fragen.Rettungsdienst
