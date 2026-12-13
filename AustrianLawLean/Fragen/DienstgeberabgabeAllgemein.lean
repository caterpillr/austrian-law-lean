import AustrianLawLean.LandesAbg.DienstgeberabgabeAllaussagen

/-!
# Fragen: Wiener Dienstgeberabgabe, allgemeine Sätze

Beispielfragen zu `LandesAbg/DienstgeberabgabeAllaussagen.lean` (Wr. Dienstgeberabgabegesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module); die Zahlen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.DienstgeberabgabeAllgemein

open LandesAbg.Dienstgeberabgabe LandesAbg.DienstgeberabgabeAllaussagen

/-- **Frage:** Ein Wiener Unternehmen beschäftigt eine Dienstnehmerin, die 58 Jahre alt ist, 40 Stunden pro Woche arbeitet und kein Lehrling ist. Fällt die Abgabe an?
    **Antwort:** Nein, sie ist über 55 Jahre und damit befreit (§ 3 lit b), und zwar für jede andere Ausgestaltung des Dienstverhältnisses (`abgabe_ab_55_null`).
    Annahme: Die Befreiung beginnt mit dem 55. Geburtstag (Lesart des Moduls; der Wortlaut „überschritten“ nennt keinen Stichtag). -/
theorem frage_ab_55 :
    abgabe ⟨false, false⟩ ⟨true, 58, 2400, false, false, false⟩ 52 = 0 :=
  abgabe_ab_55_null _ _ _ (by decide)

/-- **Frage:** Ein Dienstverhältnis dauert 15 Tage, 40 Stunden pro Woche, Dienstnehmer 30 Jahre. Wie viel kostet es? Und bei 21 oder 22 Tagen?
    **Antwort:** 6 Euro: 15 Tage sind drei angefangene Wochen, je 2 Euro (§ 5). Für 21 Tage dasselbe, denn 21 Tage sind genau drei Wochen (`angefangeneWochen_kleinste`);
    erst bei 22 Tagen sind es vier angefangene Wochen (8 Euro). Annahme: Wochen zählen ab Beginn des Dienstverhältnisses (Lesart des Moduls; der Wortlaut nennt Kalenderwochen nicht ausdrücklich). -/
theorem frage_wochen :
    abgabe ⟨false, false⟩ ⟨true, 30, 2400, false, false, false⟩ (angefangeneWochen 15) = 600 ∧
    angefangeneWochen 21 = 3 ∧ angefangeneWochen 22 = 4 := by
  decide

/-- **Frage:** Ein Dienstgeber beantragt die Rückerstattung. Das Monatsentgelt beträgt 218,01 Euro, das Jahreseinkommen 2.180,19 Euro. Reicht das? Und mit 218,02 Euro?
    **Antwort:** Ja bei 218,01 Euro (die Grenze von 218,02 Euro wird „nicht erreicht“); Nein bei 218,02 Euro, auch bei kleinem Einkommen (`rueckerstattung_gdw`: beide Bedingungen sind nötig; geprüft ist hier das Einkommen 2.180,19 Euro).
    Das Einkommen von 2.180,19 Euro „nicht überstiegen“ genügt, 2.180,20 Euro nicht (ohne Ehegatten und Unterhaltsberechtigte; § 7 Abs 1). Zuschläge: Lesart des Moduls. -/
theorem frage_rueckerstattung :
    rueckerstattung 21801 218019 false 0 = true ∧ rueckerstattung 21802 218019 false 0 = false ∧
    rueckerstattung 21801 218020 false 0 = false := by
  decide

end AustrianLawLean.Fragen.DienstgeberabgabeAllgemein
