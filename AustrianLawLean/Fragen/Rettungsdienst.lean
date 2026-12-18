import AustrianLawLean.TRDG.Einsatz
import AustrianLawLean.TRDG.Kosten
import AustrianLawLean.TRDG.Strafen

/-!
# Fragen: Rettungsdienst in Tirol

Beispielfragen an die Module des Tiroler Rettungsdienstgesetzes 2009 (TRDG). Die Antworten gelten im Modell (siehe
Dateikopf der Module): Die Gefahrenwertung, die ärztliche Beurteilung, die Wertungen der Strafmerkmale und die Nächtigungszahlen sind
Eingaben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Rettungsdienst

/-! ## Notruf und Krankentransport -/

open TRDG.Einsatz in
/-- **Frage:** Mein Nachbar ist nach einem Sturz bewusstlos und atmet kaum. Ich rufe den Notruf. Ist das Notfallrettung?
    **Antwort:** Ja. Es besteht Lebensgefahr ohne sofortige Versorgung, und das ist ein Notfallpatient nach § 2 Abs 1 lit a
    TRDG; ob ein Arzt den Transport bestellt hat, spielt dann keine Rolle. **Annahme:** Die Gefahr ohne Versorgung ist
    bejaht (Wertung im Feld `gefahrOhneVersorgung`); ist sie offen, ist auch die Antwort offen
    (`nachbar_gefahr_offen`). -/
theorem nachbar_bewusstlos : leistung ⟨.ja, false, false, false, false⟩ = .notfallrettung := by
  decide

open TRDG.Einsatz in
/-- **Frage:** Mein Nachbar ist gestürzt und klagt über Schmerzen; ob wirklich Lebensgefahr besteht, weiß niemand. Ist das
    Notfallrettung? **Antwort:** Offen. Ob ein Notfallpatient nach § 2 Abs 1 lit a TRDG vorliegt, hängt an der Gefahr; das
    Modell entscheidet sie nicht. -/
theorem nachbar_gefahr_offen : leistung ⟨.offen, false, false, false, false⟩ = .offen := by
  decide

open TRDG.Einsatz in
/-- **Frage:** Meine Mutter wird nach einer Operation von der Klinik zur Dialyse gebracht. Der Arzt hat den Transport verordnet,
    sie braucht keine Intensivbetreuung und es ist kein Notfall. Ist das ein qualifizierter Krankentransport?
    **Antwort:** Ja, nach § 2 Abs 2 TRDG: ärztlich notwendig, kein Notfallpatient, keine fachärztlich begleitete
    Intensivpatientin. **Annahme:** Die ärztliche Beurteilung liegt vor, und der Transport erfolgt mit einem Rettungsfahrzeug
    unter Begleitung durch Sanitäter (zur Fahrt mit dem Taxi siehe die nächste Frage). -/
theorem mutter_dialyse : leistung ⟨.nein, true, false, true, true⟩ = .qualifizierterKrankentransport := by
  decide

open TRDG.Einsatz in
/-- **Frage:** Dieselbe Fahrt zur Dialyse, aber mit dem Taxi, weil der Arzt es so verordnet hat. Ist sie ein qualifizierter
    Krankentransport nach dem Tiroler Rettungsdienstgesetz?
    **Antwort:** Nein. Nach § 2 Abs 2 gehört zum Krankentransport die Begleitung durch Ärzte oder Sanitäter mit
    Rettungsfahrzeugen oder Hubschraubern; ein Taxi erfüllt das nicht. **Annahme:** Keine Notfallsituation (Gefahr verneint); die Begleitung
    durch einen Sanitäter ist unterstellt, das Rettungsfahrzeug fehlt. -/
theorem taxi_dialyse : leistung ⟨.nein, true, false, true, false⟩ = .keinLeistungsbegriff := by
  decide

/-! ## Gemeindebeitrag -/

open TRDG.Kosten in
/-- **Frage:** Eine Gemeinde mit 2 000 Hauptwohnsitzen und ohne Nächtigungen (ein Jahr mit 365 Tagen) übernimmt nach dem
    Vertrag (§ 3 Abs 3) die Aufgaben des Rettungsdienstes erst am 1. Juli. Zahlt sie für dieses Jahr den vollen Beitrag nach
    § 11 Abs 1? **Antwort:** Nein, nach der Lesart des Modells. Der Vollbetrag nach Abs 1 wären 8 000 Euro (800 000 Cent); nach
    § 18 Abs 2 zahlt sie nur für den restlichen Teil des Jahres, nach der Lesart des Modells 184 Tage, also 403 287 Cent
    (4 032,87 Euro) abgeschnitten. **Annahmen:** § 18 ist Übergangsrecht aus der Einführungszeit, der Fall ist erfunden; der
    zweite Beitrag nach § 11 Abs 2 und die Wertsicherung nach Abs 4 sind nicht gerechnet, die Gemeinde zahlt insgesamt also
    mehr; der Zähler ist nach der ersten Lesart gerechnet (die andere ergäbe 21,91 Euro). -/
theorem gemeinde_start_juli :
    (⟨2000, 0, 365, by decide⟩ : Gemeinde).beitragAufnahmeTag 182 = 403287 ∧
    (⟨2000, 0, 365, by decide⟩ : Gemeinde).beitragGanzCent = 800000 ∧
    (⟨2000, 0, 365, by decide⟩ : Gemeinde).beitragAufnahmeTag 182 <
      (⟨2000, 0, 365, by decide⟩ : Gemeinde).beitragGanzCent := by
  decide

/-! ## Strafen -/

open TRDG.Strafen in
/-- **Frage:** Ich habe aus Mutwillen den öffentlichen Rettungsdienst alarmiert, obwohl niemand Hilfe brauchte. Bin ich strafbar?
    **Antwort:** Ja, eine Verwaltungsübertretung nach § 17 Abs 1 lit a TRDG; die Geldstrafe ist bis 5 000 Euro (500 000 Cent)
    möglich. **Annahme:** Die Alarmierung des öffentlichen Rettungsdienstes ist erfolgt und die Mutwilligkeit festgestellt;
    Verschulden und die Voraussetzungen des VStG sind nicht geprüft
    (Wertung `ja`); wäre sie offen und kein Versuch bejaht, bliebe das Ergebnis offen. -/
theorem mutwilliger_notruf :
    (⟨litA .ja, .nein⟩ : Tat).ergebnis = .verwaltungsuebertretung ∧ strafeImRahmen 500000 = true := by
  decide

end AustrianLawLean.Fragen.Rettungsdienst
