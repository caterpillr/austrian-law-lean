import AustrianLawLean.OoeStrG.Anrainer
import AustrianLawLean.OoeStrG.Enteignung
import AustrianLawLean.OoeStrG.Strafen
import AustrianLawLean.KtnStrG.Anrainer
import AustrianLawLean.KtnStrG.Enteignung
import AustrianLawLean.KtnStrG.Strafen
import AustrianLawLean.StmkStrG.Anrainer
import AustrianLawLean.StmkStrG.Enteignung
import AustrianLawLean.StmkStrG.Strafen
import AustrianLawLean.TirStrG.Anrainer
import AustrianLawLean.TirStrG.Enteignung
import AustrianLawLean.TirStrG.Strafen

/-!
# Fragen: Nachbarpflichten, Rückübereignung und Strafen an Landesstraßen in vier Bundesländern

Beispielfragen an die Module `OoeStrG`, `KtnStrG`, `StmkStrG` und `TirStrG` (`Anrainer`, `Enteignung`, `Strafen`). Die Antworten
gelten im Modell, für die in den Modulköpfen genannte Fassung; Wertungen und Tatsachen sind Annahmen der Frage. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenNachtrag

open AustrianLawLean.Grundlagen.Wertung.Wertung

open AustrianLawLean.OoeStrG.Anrainer in
/-- **Frage:** Darf ich in Oberösterreich außerhalb des Ortsgebiets eine Hecke 1,5 m vom Straßenrand pflanzen, wenn die
    Straßenverwaltung zustimmt und die gefahrlose Benützbarkeit nicht leidet?
    **Antwort:** Ja, 2025 (§ 19 Abs 1): Unter 3 m ist es nur mit Zustimmung und ohne Beeinträchtigung zulässig; ohne Zustimmung
    wäre es unzulässig. Die Hecke wird hier wie ein Strauch behandelt (Annahme). Daneben verlangt § 18 Abs 1 für Hecken
    innerhalb von 8 m die Zustimmung, soweit der Bebauungsplan nichts anderes festlegt. -/
theorem frage_ooe_hecke :
    pflanzenAm ⟨2025, 4, 1⟩ .sonstige false 150 true .nein = some .zulaessig ∧
      pflanzenAm ⟨2025, 4, 1⟩ .sonstige false 150 false .nein = some .unzulaessig := by decide

open AustrianLawLean.OoeStrG.Enteignung in
/-- **Frage:** Mein Grundstück wurde in Oberösterreich am 10. März 2025 rechtskräftig enteignet und nicht für den Zweck verwendet. Kann
    ich im April 2029 die Rückübereignung beantragen?
    **Antwort:** Nein, die sechs Jahre nach § 38 Abs 1 sind noch nicht abgelaufen; ohne Aufforderung der Straßenverwaltung ist der
    Antrag ab dem 11. März 2031 möglich und nach zehn Jahren erloschen. -/
theorem frage_ooe_rueckuebereignung_frueh :
    antrag {} ⟨2025, 3, 10⟩ ⟨2029, 4, 1⟩ none true .keine = some .verfrueht ∧
      antrag {} ⟨2025, 3, 10⟩ ⟨2031, 3, 11⟩ none true .keine = some .zulaessig ∧
      antrag {} ⟨2025, 3, 10⟩ ⟨2035, 3, 13⟩ none true .keine = some .erloschen := by decide +kernel

open AustrianLawLean.OoeStrG.Strafen in
/-- **Frage:** Ich habe in Oberösterreich beim Einparken fahrlässig einen Straßenbestandteil beschädigt und es sofort mit meinem Namen
    der Polizei gemeldet. Ist das eine Verwaltungsübertretung nach dem Straßengesetz?
    **Antwort:** Nein (§ 39 Abs 2). Schadenersatz bleibt davon unberührt; das Modell sagt dazu nichts. -/
theorem frage_ooe_parkschaden :
    rahmen ⟨2025, 5, 2⟩ (.strassenschaden true true) = none ∧ rahmen ⟨2025, 5, 2⟩ (.strassenschaden true false) ≠ none := by decide

open AustrianLawLean.KtnStrG.Anrainer in
/-- **Frage:** Darf ich in Kärnten an meinem Zaun, der 1,5 m vom Straßenrand steht, Stacheldraht in 1,6 m Höhe anbringen?
    **Antwort:** Nein, bis 2 m vom Straßenrand erst ab 2 m Höhe und nur gefährdungsfrei (§ 50). -/
theorem frage_ktn_stacheldraht :
    stacheldrahtAm ⟨2025, 1, 1⟩ 150 160 true = some .verboten ∧ stacheldrahtAm ⟨2025, 1, 1⟩ 150 200 true = some .zulaessig := by
  decide

open AustrianLawLean.KtnStrG.Enteignung in
/-- **Frage:** Die Baubeginnfrist meiner Kärntner Enteignung lief am 1. Mai 2020 ab, und es wurde nie begonnen. Kann ich im April 2025 die
    Rückübereignung begehren?
    **Antwort:** Ja, binnen fünf Jahren nach Ablauf der Frist (§ 39 Abs 1), gegen Rückerstattung der empfangenen Entschädigung. -/
theorem frage_ktn_rueckuebereignung :
    rueckuebereignung {} false false ⟨2020, 5, 1⟩ none ⟨2025, 4, 30⟩ = some .ja := by decide +kernel

open AustrianLawLean.KtnStrG.Strafen in
/-- **Frage:** Kann mir in Kärnten wegen Weidens am Straßenbankett eine Ersatzfreiheitsstrafe drohen?
    **Antwort:** Nein. Die Zuwiderhandlung gegen § 52 kostet bis 500 Euro, Ersatzfreiheitsstrafen werden nicht verhängt (§ 72); vorausgesetzt ist, dass keine andere
    Strafbestimmung mit höherer Strafe greift. -/
theorem frage_ktn_ersatzfreiheitsstrafe :
    hoechststrafeCent ⟨2025, 6, 1⟩ false (.zuwiderhandlung 52 1) = some 50000 ∧ ersatzfreiheitsstrafeTage = 0 := by decide

open AustrianLawLean.StmkStrG.Anrainer in
/-- **Frage:** Muss ich in der Steiermark meine 1,5 m hohe Hecke 3 m neben der Straße auf Verlangen der Straßenverwaltung ändern?
    **Antwort:** Ja, sie überragt die Straße um mehr als 1 m (§ 26 Abs 4); „überragen“ liest die Frage als Höhe über der Straße. -/
theorem frage_stmk_hecke :
    heckeZuAendernAm ⟨2025, 1, 1⟩ ⟨300, 150, true⟩ true = some true := by decide

open AustrianLawLean.StmkStrG.Enteignung in
/-- **Frage:** Mein Grundstück in der Steiermark liegt seit kurzem in einem Straßenplanungsgebiet. Gilt das Bauverbot unbefristet?
    **Antwort:** Nein, höchstens zwei Jahre, einmal um bis zu zwei Jahre verlängerbar (§ 52 Abs 3). -/
theorem frage_stmk_planungsgebiet :
    dauerHoechstJahre 0 = some 2 ∧ dauerHoechstJahre 2 = some 4 ∧ dauerHoechstJahre 3 = none := by decide

open AustrianLawLean.StmkStrG.Strafen in
/-- **Frage:** Ist eine leichte, fahrlässige Beschädigung einer Straße in der Steiermark strafbar?
    **Antwort:** Nein, § 55 ist nur strafbar, wenn der Schaden vorsätzlich oder in erheblichem Ausmaß verursacht wurde (§ 56 Abs 2). -/
theorem frage_stmk_beschaedigung :
    strafbarkeit ⟨2025, 1, 1⟩ 55 false true .nein = some .nichtStrafbar := by decide

open AustrianLawLean.TirStrG.Anrainer in
/-- **Frage:** Ich will in Tirol neben der Straße Bäume fällen, die die Straße gefährden können; reicht die Anzeige eine Woche
    vorher?
    **Antwort:** Nein, mindestens zwei Wochen vorher und schriftlich beim Straßenverwalter (§ 51 Abs 1), wenn die Arbeit keiner
    straßenpolizeilichen Bewilligung bedarf. -/
theorem frage_tir_anzeige :
    anzeigeRechtzeitig {} true ⟨2025, 6, 9⟩ ⟨2025, 6, 16⟩ = some .nein := by decide +kernel

open AustrianLawLean.TirStrG.Enteignung in
/-- **Frage:** Ich habe in Tirol in einem Enteignungsverfahren 100 000 Euro Vergütung zugesprochen bekommen. Bekomme ich für die
    Vertretungskosten mehr als 1 500 Euro pauschal?
    **Antwort:** Nein, 1,5 vH sind genau 1 500 Euro (§ 74), sofern der Enteignungsantrag weder (auch nicht teilweise) ab- oder zurückgewiesen noch
    in mehr als geringfügigem Umfang zurückgezogen wurde. -/
theorem frage_tir_pauschale :
    ersatzAm ⟨2025, 1, 1⟩ false .nein 10000000 = some (some (.pauschal (150000 * 1000))) := by decide

open AustrianLawLean.TirStrG.Strafen in
/-- **Frage:** Haftet in Tirol der Zulassungsbesitzer für die Strafe, wenn die Person, der er das Auto geliehen hat, eine Straßenmaut nicht
    bezahlt?
    **Antwort:** Ja, zur ungeteilten Hand mit dem Lenker (§ 76 Abs 2). -/
theorem frage_tir_maut : zulassungsbesitzerHaftet ⟨2025, 6, 1⟩ .maut true = some true := by decide

end AustrianLawLean.Fragen.StrassenNachtrag
