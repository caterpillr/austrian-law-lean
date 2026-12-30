import AustrianLawLean.StmkBSG.Einwand
import AustrianLawLean.StmkBSG.Aufzeichnungen
import AustrianLawLean.StmkBSG.Sanitaer
import AustrianLawLean.StmkBSG.Kommission

/-!
# Fragen: Schutz der Bediensteten des Landes Steiermark und der Gemeinden bei der Arbeit

Beispielfragen an die Module `StmkBSG.Einwand`, `StmkBSG.Aufzeichnungen`, `StmkBSG.Sanitaer` und `StmkBSG.Kommission`
(Steiermärkisches Bedienstetenschutzgesetz 2000, Fassung am 31. Dezember 2026). Die Antworten gelten im Modell, mit den
Annahmen der Module.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StmkBedienstetenschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.StmkBSG

/-- **Frage:** In der Steiermark soll die Gemeinde für ihre Dienststelle mit zehn Bediensteten eine Sicherheitsvertrauensperson
bestellen. Fünf Bedienstete erheben binnen vier Wochen Einwände. Muss die Gemeinde eine andere Person bestellen?
    **Antwort:** Ja. Mindestens die Hälfte der Bediensteten hat binnen vier Wochen Einwände erhoben (§ 9 Abs 1 Satz 3 Stmk
    BSG). Bei nur vier Einwänden sagt der Satz nichts; das ist offen. -/
theorem frage_stmk_einwand :
    Einwand.andereBestellen ⟨2027, 2, 1⟩ 10 5 = some .ja ∧ Einwand.andereBestellen ⟨2027, 2, 1⟩ 10 4 = some .offen := by
  decide

/-- **Frage:** In der Steiermark hat eine Landesdienststelle einen Dienstunfall, nach dem ein Bediensteter vier Kalendertage nicht arbeiten
kann. Muss der Dienstgeber dazu eine Aufzeichnung führen, und wie lange muss er sie aufbewahren?
    **Antwort:** Ja. Ein Arbeitsausfall von mehr als drei Kalendertagen verlangt die Aufzeichnung (§ 14 Z 2 Stmk BSG). Sie ist
    mindestens fünf Jahre aufzubewahren (§ 14, Schlussteil). Nach drei Tagen Ausfall ist die Pflicht nicht durch diese Ziffer
    begründet; das ist offen. -/
theorem frage_stmk_aufzeichnung :
    Aufzeichnungen.aufzeichnungsPflicht false 4 false .offen = .ja ∧ Aufzeichnungen.aufzeichnungsPflicht false 3 false .offen = .offen ∧
    Aufzeichnungen.aufzeichnungenBis ⟨2027, 3, 1⟩ = some ⟨2032, 3, 1⟩ := by
  decide +kernel

/-- **Frage:** In der Steiermark arbeiten in einem Amtsgebäude regelmäßig sechs Männer und sechs Frauen gleichzeitig. Muss es
getrennte Toiletten geben?
    **Antwort:** Ja. Sind regelmäßig mindestens fünf männliche und fünf weibliche Bedienstete gleichzeitig anwesend, ist nach
    dem Geschlecht zu trennen (§ 22 Abs 3 Stmk BSG). Ob die Anwesenheit regelmäßig ist, ist eine Wertung und hier vorausgesetzt. -/
theorem frage_stmk_sanitaer :
    Sanitaer.geschlechtertrennung ⟨2027, 2, 1⟩ 6 6 .ja = some .ja ∧ Sanitaer.geschlechtertrennung ⟨2027, 2, 1⟩ 6 4 .ja = some .offen := by
  decide

/-- **Frage:** In der Steiermark hat eine Kommission fünf ständige Mitglieder. Zwei sind bei der Sitzung anwesend; sie stimmen einstimmig für einen
Antrag. Ist der Beschluss gültig?
    **Antwort:** Nein. Zum Beschluss ist die Anwesenheit von mindestens der Hälfte der ständigen Mitglieder erforderlich (§ 57
    Abs 3 Stmk BSG); zwei von fünf reichen nicht. -/
theorem frage_stmk_kommission :
    Kommission.beschlussGueltig ⟨2027, 2, 1⟩ 5 2 2 0 0 = some .nein ∧ Kommission.beschlussGueltig ⟨2027, 2, 1⟩ 5 3 2 0 0 = some .offen := by
  decide

end AustrianLawLean.Fragen.StmkBedienstetenschutz
