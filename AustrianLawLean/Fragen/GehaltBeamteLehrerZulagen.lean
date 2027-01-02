import AustrianLawLean.GehG.LehrerMehrdienst
import AustrianLawLean.GehG.LehrerErziehung
import AustrianLawLean.GehG.LehrerVerguetungen

/-!
# Fragen: Zulagen und Vergütungen der Bundeslehrpersonen

Beispielfragen an die Module zu den §§ 59 bis 66 des Gehaltsgesetzes 1956 (Beamtinnen und Beamte des Bundes im Lehrberuf, nicht
Vertragslehrpersonen und nicht Landeslehrpersonen). Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand ist der 1. Jänner 2027.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GehaltBeamteLehrerZulagen

/-! ## Vertretung und Mehrarbeit -/

open GehG.LehrerMehrdienst in
/-- **Frage:** Sie sind in Österreich beamtete Bundeslehrerin und vertreten außerhalb Ihrer Diensteinteilung in einer Woche eine Stunde eine Kollegin. Bekommen Sie dafür Geld?
    **Antwort:** Nein. Vergütet wird nur, was in der Woche über eine Vertretungsstunde hinausgeht, und im Unterrichtsjahr erst nach zehn weiteren Vertretungsstunden (§ 61 Abs 8 und 9 Gehaltsgesetz). Leitungspflichten zum Supplieren kommen davor. -/
theorem gehg_frage_eine_vertretungsstunde (l f : Nat) : vergueteteStunden 1 l f = 0 :=
  gehg_vertretung_erste_stunde_frei l f

open GehG.LehrerMehrdienst in
/-- **Frage:** Sie sind in Österreich beamtete Bundeslehrerin und wollen Mehrdienstleistungen des Unterrichtsjahres 2027/28 Ihrem Zeitkonto gutschreiben lassen. Bis wann müssen Sie das erklären?
    **Antwort:** Bis 30. September 2027. Die Erklärung gilt für ein Unterrichtsjahr und ist unwiderruflich (§ 61 Abs 14 Gehaltsgesetz). -/
theorem gehg_frage_zeitkonto_erklaerung :
    erklaerungRechtzeitig 2027 ⟨2027, 9, 30⟩ = true ∧ erklaerungRechtzeitig 2027 ⟨2027, 10, 1⟩ = false := by
  decide +kernel

/-! ## Klassenvorstand und Internat -/

open GehG.LehrerMehrdienst in
/-- **Frage:** Sie sind in Österreich beamtete Bundeslehrerin der Verwendungsgruppe L 2a 1 und für das Schuljahr mit den Klassenvorstandsgeschäften betraut. Wie viel bekommen Sie dafür?
    **Antwort:** 241,20 Euro im Monat, von September bis Juni. In der Verwendungsgruppe L 1 sind es 274,40 Euro (§ 61a Abs 1 Gehaltsgesetz). -/
theorem gehg_frage_klassenvorstand :
    klassenvorstandBund true .l2a1 = some 24120 ∧ klassenvorstandBund true .l1 = some 27440 ∧ zahlmonat 10 = true ∧ zahlmonat 11 = false := by
  decide

open GehG.LehrerErziehung in
/-- **Frage:** Sie sind in Österreich beamtete Bundeslehrerin, unterrichten und arbeiten zusätzlich mit einem Viertel Ihrer Lehrverpflichtung als Erzieherin in einem Schülerheim des Bundes. Bekommen Sie die Erzieherzulage?
    **Antwort:** Nein. Unter drei Achteln der Lehrverpflichtung gibt es keine Erzieherzulage (§ 60a Abs 10 Gehaltsgesetz). Ab drei Achteln gibt es die halbe, ab drei Vierteln die volle. -/
theorem gehg_frage_erzieherzulage_viertel :
    ausmass true true false 2 = .keine ∧ ausmass true true false 3 = .halb ∧ ausmass true true false 6 = .voll := by
  decide

/-! ## Sommerschule -/

open GehG.LehrerVerguetungen in
/-- **Frage:** Sie sind in Österreich beamtete Bundeslehrerin und halten in der Sommerschule 20 Unterrichtsstunden. Was bekommen Sie?
    **Antwort:** 1 254 Euro, nämlich 62,70 Euro je gehaltener Stunde. Damit sind alle Aufgaben rund um diesen Unterricht abgegolten, eine Sonderzahlung gibt es dafür nicht (§ 63d Abs 1 Gehaltsgesetz). -/
theorem gehg_frage_sommerschule : sommerschulStunden 20 = 125400 := by
  decide

end AustrianLawLean.Fragen.GehaltBeamteLehrerZulagen
