import AustrianLawLean.WaffG.UeberlassenKategorieB
import AustrianLawLean.WaffG.GewehreKategorieC
import AustrianLawLean.WaffG.ReisenMitWaffen

/-!
# Fragen: Darf ich meine Waffe weitergeben oder auf die Reise mitnehmen?

Fragen zu den §§ 24 bis 40 des Waffengesetzes 1996. Die Antworten gelten im Modell; Fassungen und Grenzen stehen in den Köpfen der verwendeten Module.
Zu Besitz und Führen siehe `Fragen.Waffenbesitz`, zu Waffenbesitzkarte und Registrierung `Fragen.Waffen`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaffenWeitergeben

open Grundlagen.Wertung.Wertung
open WaffG

/-- **Frage:** Dürfen Sie Ihre Pistole einem Freund übers Wochenende borgen? **Antwort:** Nur wenn er in Österreich selbst einen passenden Waffenpass oder eine passende Waffenbesitzkarte hat. Bis zu drei Werktage müssen Sie es nicht melden, aber beide die Daten sechs Monate aufheben. Dauert es länger, melden Sie beide es sofort schriftlich der Behörde. Eine Jagdkarte allein genügt für eine Pistole nicht. -/
theorem frage_pistole_borgen :
    UeberlassenKategorieB.Papier.waffenbesitzkarteB.schusswaffeB = true ∧ UeberlassenKategorieB.Papier.jagdkarte.schusswaffeB = false ∧ UeberlassenKategorieB.Papier.keines.schusswaffeB = false ∧
    (UeberlassenKategorieB.Weg.geborgt 3).pflicht = .beideHebenDatenAuf ∧ (UeberlassenKategorieB.Weg.geborgt 4).pflicht = .beideMelden := by
  decide

/-- **Frage:** Können Sie Ihr Jagdgewehr privat an einen anderen Jäger verkaufen? **Antwort:** Ja, aber seit 28. April 2026 nur mit einem ermächtigten Waffenhändler. Er prüft, wer Sie beide sind, ob der Käufer die Waffe haben darf und ob gegen ihn ein Waffenverbot besteht. Dafür darf er ein angemessenes Entgelt verlangen. In Österreich gilt das für Gewehre der Kategorie C genauso wie für Pistolen. -/
theorem frage_gewehr_privat_verkaufen :
    GewehreKategorieC.Weitergabe.privatUebereignet.brauchtHaendler = true ∧ GewehreKategorieC.darfUeberlassen [.jagdkarte true] .inOesterreich = ja ∧ UeberlassenKategorieB.Weg.privatUebereignet.pflicht = .haendlerPrueftUndMeldet := by
  decide

/-- **Frage:** Dürfen Sie Ihrer erwachsenen Tochter Ihr Gewehr schenken? **Antwort:** Ja, wenn sie eine gültige Jagdkarte, eine Waffenbesitzkarte oder einen Waffenpass hat. Auch in der Familie muss in Österreich ein ermächtigter Waffenhändler mitwirken. Ohne so ein Papier dürfen Sie ihr das Gewehr in der Regel nicht geben, nicht einmal geborgt. Eine Ausnahme gilt, wenn sie einer traditionellen Schützenvereinigung angehört und diese bestätigt, dass das Gewehr für das feierliche Ausrücken verwendet wird. -/
theorem frage_gewehr_tochter :
    GewehreKategorieC.darfUeberlassen [.jagdkarte true] .inOesterreich = ja ∧ GewehreKategorieC.darfUeberlassen [.waffenbesitzkarte true] .inOesterreich = ja ∧ GewehreKategorieC.darfUeberlassen [] .inOesterreich = nein ∧
    GewehreKategorieC.schuetzeOhnePapier 18 true true false = true ∧ GewehreKategorieC.Weitergabe.privatUebereignet.brauchtHaendler = true := by
  decide

/-- **Frage:** Bekommen Sie mit einer Jagdkarte Pistolenmunition? **Antwort:** Ja, seit 28. April 2026 genügt dafür in Österreich eine gültige Jagdkarte. Die Pistole selbst bekommen Sie damit nicht, dafür brauchen Sie eine Waffenbesitzkarte oder einen Waffenpass. -/
theorem frage_munition_jagdkarte :
    UeberlassenKategorieB.Papier.jagdkarte.munitionB false = true ∧ UeberlassenKategorieB.Papier.jagdkarte.schusswaffeB = false ∧ UeberlassenKategorieB.Papier.keines.munitionB true = false := by
  decide

/-- **Frage:** Ihre Jagdkarte läuft ab, und Sie haben sonst kein Papier. Müssen Sie Ihr Gewehr sofort hergeben? **Antwort:** Nein. Sie haben in Österreich 18 Monate Zeit, eine Waffenbesitzkarte zu beantragen oder das Gewehr einem Berechtigten zu geben. Wurde die Jagdkarte entzogen, sind es nur drei Monate. Führen dürfen Sie das Gewehr ab dem Ende der Jagdkarte in der Regel nicht mehr. Für Gewehre, die Sie schon lange vor der Novelle 2025 registriert haben, kann eine Ausnahme gelten (§ 58 Abs 31 WaffG). -/
theorem frage_jagdkarte_abgelaufen :
    GewehreKategorieC.nochErlaubt .abgelaufen ⟨2027, 1, 31⟩ ⟨2028, 7, 31⟩ none false = true ∧ GewehreKategorieC.nochErlaubt .abgelaufen ⟨2027, 1, 31⟩ ⟨2028, 8, 1⟩ none false = false ∧
    GewehreKategorieC.JagdkarteWeg.entzogen.monate = 3 ∧ GewehreKategorieC.darfFuehren [.jagdkarte false] .sonst = false := by
  decide

/-- **Frage:** Dürfen Sie mit einer bloßen Waffenbesitzkarte Ihr Gewehr offen zum Schießstand tragen? **Antwort:** Ja, wenn Sie Schießsport betreiben, das Gewehr zur Kategorie C gehört und nicht geladen ist. Das gilt in Österreich für den Weg zur behördlich genehmigten Schießstätte und zurück. Geladen dürfen Sie es dort nicht tragen, und auf anderen Wegen brauchen Sie einen Waffenpass oder eine Jagdkarte. -/
theorem frage_weg_zum_schiessstand :
    GewehreKategorieC.darfFuehren [.waffenbesitzkarte true] (.wegZurSchiessstaette false) = true ∧ GewehreKategorieC.darfFuehren [.waffenbesitzkarte true] (.wegZurSchiessstaette true) = false ∧
    GewehreKategorieC.darfFuehren [.waffenbesitzkarte true] .sonst = false ∧ GewehreKategorieC.darfFuehren [.jagdkarte true] .sonst = true := by
  decide

/-- **Frage:** Ein Freund aus Bayern kommt zu Ihnen auf die Jagd. Welche Waffen darf er mitbringen? **Antwort:** Bis zu fünf Gewehre der Kategorie C, wenn sie in seinem Europäischen Feuerwaffenpass stehen und er die Jagd nachweist, etwa mit Ihrer Einladung. Den Pass und den Nachweis muss er bei sich haben. Für eine Pistole braucht er vorher eine Bewilligung der österreichischen Behörde. -/
theorem frage_jagdgast_bayern :
    ReisenMitWaffen.jaegerAusBayern.darfMitbringen = true ∧ { ReisenMitWaffen.jaegerAusBayern with gepaeck := { ReisenMitWaffen.zweiGewehre with kategorieC := 6 } }.darfMitbringen = false ∧
    { ReisenMitWaffen.jaegerAusBayern with gepaeck := { ReisenMitWaffen.zweiGewehre with kategorieB := 1 } }.darfMitbringen = false ∧
    { ReisenMitWaffen.jaegerAusBayern with gepaeck := { ReisenMitWaffen.zweiGewehre with kategorieB := 1 }, bewilligt := true }.darfMitbringen = true ∧ ReisenMitWaffen.jaegerAusBayern.papiereDabei true false = false := by
  decide

/-- **Frage:** Sie leben in Österreich, haben nur eine Jagdkarte und fahren mit Ihrem Gewehr zur Jagd nach Serbien. Gibt es ein Problem bei der Heimreise? **Antwort:** Möglicherweise. Für die Einfuhr aus einem Land außerhalb der EU nennt das Gesetz Waffenpass, Waffenbesitzkarte und eine Bescheinigung der Botschaft, aber nicht die Jagdkarte. Die Bescheinigung gibt es nur für Menschen ohne Wohnsitz in Österreich. Ob das auch für das eigene Gewehr nach einer Reise gilt, ist nicht geklärt, wir haben keine Entscheidung dazu gefunden. Fragen Sie vor der Abreise Ihre Waffenbehörde. -/
theorem frage_heimreise_serbien :
    ReisenMitWaffen.jaegerinAusOesterreich.erlaubt = false ∧ { ReisenMitWaffen.jaegerinAusOesterreich with oesterreichischesPapier := true }.erlaubt = true ∧ GewehreKategorieC.darfBesitzen [.jagdkarte true] = true := by
  decide

/-- **Frage:** Sie haben Ihre alte Pistole vernichten lassen. Müssen Sie das jemandem sagen? **Antwort:** Ja, melden Sie es in Österreich sofort der Behörde und weisen Sie nach, wo die Waffe geblieben ist. Heben Sie deshalb eine Bestätigung auf. Dasselbe gilt für Gewehre der Kategorie C, auch wenn Sie die Waffe ins Ausland geben. -/
theorem frage_pistole_vernichtet :
    UeberlassenKategorieB.Weg.aufgegeben.pflicht = .bisherigerBesitzerMeldet ∧ GewehreKategorieC.Verbleib.vernichtet.melden = ja ∧ GewehreKategorieC.Verbleib.insAusland.melden = ja := by
  decide

end AustrianLawLean.Fragen.WaffenWeitergeben
