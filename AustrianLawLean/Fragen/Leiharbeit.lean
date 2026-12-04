import AustrianLawLean.AUeG.Begriff
import AustrianLawLean.AUeG.Entgelt
import AustrianLawLean.AUeG.Vereinbarung
import AustrianLawLean.AUeG.Haftung

/-!
# Fragen: Leiharbeit

Beispielfragen an die Module von AP 39. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Leiharbeit

/-! ## Lohn bei der Leiharbeit -/

open AUeG.Entgelt in
/-- **Frage:** Ich bin Leiharbeiterin. Nach dem Kollektivvertrag meiner Zeitarbeitsfirma stehen mir 15,20 Euro
    je Stunde zu, im Betrieb, in dem ich arbeite, bekommen vergleichbare Leute laut Kollektivvertrag
    mindestens 18,50 Euro. Ich bekomme 16,50 Euro. Ist das in Ordnung?
    **Antwort:** Nein, während der Überlassung ist auf das kollektivvertragliche Mindestentgelt im
    Beschäftigerbetrieb Bedacht zu nehmen, wenn es höher ist als das Grundentgelt (§ 10 Abs 1 AÜG,
    OGH RS0050789); hier also mindestens 18,50 Euro. Zahlt der Beschäftiger seinen eigenen Leuten freiwillig
    mehr als den Kollektivvertrag, muss die Leiharbeitskraft diesen höheren Ist-Lohn nicht bekommen
    (RS0129354). -/
theorem frage_lohn_leiharbeit :
    entgeltAngemessen 1650 1520 (some 1850) = false ∧
    entgeltAngemessen 1850 1520 (some 1850) = true := by
  decide

/-! ## Kein Auftrag, kein Geld? -/

open AUeG.Entgelt in
/-- **Frage:** Ich habe 30 Stunden pro Woche vereinbart, arbeite aber meistens 38. Jetzt hat die Firma
    keinen Auftrag für mich, ich bin aber arbeitsbereit. Was bekomme ich bezahlt?
    **Antwort:** Ja, Sie bekommen weiter Entgelt, mindestens auf Basis der vereinbarten 30 Stunden (§ 10
    Abs 2 AÜG). Weil Sie in den letzten 13 Wochen überwiegend mehr gearbeitet haben, gebührt für die ersten
    14 Tage das Entgelt nach dem Durchschnitt (hier 38 Stunden), danach wieder nach den vereinbarten 30. -/
theorem frage_auftragsmangel :
    entgeltstunden 30 38 10 true false = 38 ∧
    entgeltstunden 30 38 20 true false = 30 := by
  decide

/-! ## Dienstzettel bei der Zeitarbeitsfirma -/

open AUeG.Vereinbarung in
/-- **Frage:** Meine Zeitarbeitsfirma hat mir einen Dienstzettel gegeben, in dem mein Grundlohn nur mit
    „laut Kollektivvertrag“ angegeben ist und die vereinbarte Probezeit nicht vorkommt. Reicht das?
    **Antwort:** Nein, der Grundlohn muss angegeben werden und darf nicht bloß durch einen Verweis auf den
    Kollektivvertrag ersetzt werden (§ 11 Abs 7 AÜG); die vereinbarte Probezeit gehört nach § 11 Abs 1 Z 14
    in den Dienstzettel, hier fehlen also die Angaben zu Z 9 und Z 14. Verweigert die Firma den Dienstzettel,
    müssen Sie der Überlassung nicht Folge leisten (§ 11 Abs 5). -/
theorem frage_dienstzettel :
    verweisungZulaessig 9 true = false ∧
    fehlende { probezeitVereinbart := true } (fun z => z != 9 && z != 14) = [9, 14] ∧
    folgepflicht false false true = .nichtVerpflichtet := by
  decide

/-! ## Werkvertrag oder Leiharbeit? -/

open AUeG.Begriff in
/-- **Frage:** Unsere Firma holt Monteure einer Subfirma „auf Werkvertrag“. Sie arbeiten bei uns, mit
    unserem Werkzeug und nach den Anweisungen unserer Meister, die Subfirma haftet aber für das Ergebnis.
    Ist das eine Arbeitskräfteüberlassung?
    **Antwort:** Ja, nach § 4 Abs 2 AÜG genügt dafür schon ein einziges der vier Merkmale, hier etwa die
    Eingliederung unter die Dienst- und Fachaufsicht (Z 3) und das fremde Werkzeug (Z 2); die Erfolgshaftung
    der Subfirma ändert nichts (OGH RS0129695). Der wahre wirtschaftliche Gehalt zählt, nicht die
    Bezeichnung (§ 4 Abs 1). -/
theorem frage_werkvertrag :
    beurteilung ⟨true, false, true, true⟩ = .ueberlassung [2, 3] := by
  decide

/-! ## Wenn die Zeitarbeitsfirma pleitegeht -/

open AUeG.Haftung in
/-- **Frage:** Die Zeitarbeitsfirma, die mich an einen Betrieb überlassen hat, ist zahlungsunfähig. Mir
    stehen noch 3350 Euro (Lohn und Sozialversicherungsbeiträge) zu, das Insolvenz-Entgelt deckt 1800 Euro. Kann ich
    mich an den Betrieb halten, in dem ich gearbeitet habe?
    **Antwort:** Ja, für den Rest von 1550 Euro haftet der Beschäftiger als Bürge (§ 14 Abs 1 AÜG); die Haftung
    entfällt nur, soweit das Insolvenz-Entgelt die Ansprüche tatsächlich deckt (Abs 3). Hat der Beschäftiger
    den Überlasser schon nachweislich bezahlt, haftet er nur als Ausfallsbürge (Abs 2). -/
theorem frage_pleite_ueberlasser :
    haftungsbetrag ⟨245000, 90000⟩ 0 false 180000 = 155000 ∧
    artDerHaftung true = .ausfallsbuerge := by
  decide

end AustrianLawLean.Fragen.Leiharbeit
