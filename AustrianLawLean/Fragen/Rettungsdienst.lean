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
/-- **Frage:** Bei der Umstellung auf den öffentlichen Rettungsdienst wurde eine Gemeinde mit 2 000 Hauptwohnsitzen und ohne
    Nächtigungen erst am 1. Juli (Tag 182 eines Jahres mit 365 Tagen) aufgenommen. Schuldete sie für dieses Jahr den vollen
    Beitrag? **Antwort:** Nein. Nach der Übergangsregel des § 18 Abs 2 nur den anteiligen Teil. Vorweg: Die folgenden Zahlen
    sind Ausgangsbeträge von 2009; wegen der Wertsicherung nach § 11 Abs 4 ist mehr geschuldet, und für laufende Jahre ist der
    Beitrag heute höher als hier gerechnet. Der Ausgangsbetrag nach § 11 Abs 1 sind 8 000 Euro, anteilig für 184 Tage
    4 032,87 Euro (abgeschnitten). Der zweite Beitrag nach § 11 Abs 2 ist nicht gerechnet. Ob das Gesetz den Anteil nach Tagen
    rechnet, ist eine Lesart des Modells. -/
theorem gemeinde_start_juli :
    (⟨2000, 0, false⟩ : Gemeinde).beitragAufnahmeTag 182 = some 403287 ∧
    (⟨2000, 0, false⟩ : Gemeinde).beitragGanzCent = 800000 := by
  decide

/-! ## Strafen -/

open TRDG.Strafen in
/-- **Frage:** Ich habe aus Mutwillen den öffentlichen Rettungsdienst alarmiert, obwohl niemand Hilfe brauchte. Bin ich strafbar?
    **Antwort:** Ja, als Verwaltungsübertretung nach § 17 Abs 1 lit a TRDG mit einer Geldstrafe bis 5 000 Euro, wenn die Tat
    nicht zugleich gerichtlich strafbar ist (§ 22 Abs 1 VStG). **Annahme:** Die Mutwilligkeit ist festgestellt, und eine
    gerichtlich strafbare Handlung liegt nicht vor. -/
theorem mutwilliger_notruf :
    (⟨.alarmierung, .ja, .nein⟩ : Tat).ergebnis = .verwaltungsuebertretung ∧ strafeZulaessig 500000 = true := by
  decide

end AustrianLawLean.Fragen.Rettungsdienst
