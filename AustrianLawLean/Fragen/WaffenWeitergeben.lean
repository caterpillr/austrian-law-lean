import AustrianLawLean.WaffG.UeberlassenKategorieB
import AustrianLawLean.WaffG.GewehreKategorieC
import AustrianLawLean.WaffG.ReisenMitWaffen
import AustrianLawLean.WaffG.Registrierung

/-!
# Fragen: Darf ich meine Waffe weitergeben oder auf die Reise mitnehmen?

Fragen zu den §§ 24 bis 40 des Waffengesetzes 1996. Die Antworten gelten im Modell; Fassungen und Grenzen stehen in den Köpfen der verwendeten Module.
Zu Besitz und Führen siehe `Fragen.Waffenbesitz`, zu Waffenbesitzkarte und Registrierung `Fragen.Waffen`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaffenWeitergeben

open Grundlagen.Wertung.Wertung
open WaffG

/-- **Frage:** Dürfen Sie Ihre Pistole einem Freund übers Wochenende borgen? **Antwort:** Nur wenn er in Österreich selbst einen passenden Waffenpass oder eine passende Waffenbesitzkarte hat und dort noch Platz für eine Waffe ist. Bis zu drei Werktage müssen Sie es nicht melden, aber beide die Daten sechs Monate aufheben. Dauert es länger, melden Sie beide es sofort schriftlich der Behörde. Eine Jagdkarte allein genügt für eine Pistole nicht. -/
theorem frage_pistole_borgen :
    UeberlassenKategorieB.mitBesitzkarte.darfPistole = ja ∧ { UeberlassenKategorieB.mitBesitzkarte with platzFrei := false }.darfPistole = nein ∧ { UeberlassenKategorieB.mitBesitzkarte with papier := .jagdkarte }.darfPistole = nein ∧ { UeberlassenKategorieB.mitBesitzkarte with papier := .keines }.darfPistole = nein ∧
    (UeberlassenKategorieB.Weg.geborgt 3).pflicht = .beideHebenDatenAuf ∧ (UeberlassenKategorieB.Weg.geborgt 4).pflicht = .beideMelden := by
  decide

/-- **Frage:** Können Sie Ihr Jagdgewehr privat an eine andere Jägerin verkaufen? **Antwort:** Ja, aber seit 28. April 2026 nur mit einem ermächtigten Waffenhändler. Er prüft, wer Sie beide sind, ob die Käuferin die Waffe haben darf und ob gegen sie ein Waffenverbot besteht. Dafür darf er ein angemessenes Entgelt verlangen. Ist es ihr erstes Gewehr der Kategorie C, bekommt sie es in Österreich in der Regel erst nach vier Wochen. Sie muss mindestens 18 sein oder eine eigene Bewilligung der Behörde haben. -/
theorem frage_gewehr_privat_verkaufen :
    GewehreKategorieC.Weitergabe.privatUebereignet.brauchtHaendler = true ∧ GewehreKategorieC.mitJagdkarte.darfBekommen .inOesterreich = ja ∧ { GewehreKategorieC.mitJagdkarte with alter := 17 }.darfBekommen .inOesterreich = nein ∧ { GewehreKategorieC.mitJagdkarte with waffenverbot := true }.darfBekommen .inOesterreich = nein ∧
    Registrierung.ueberlassungErlaubt 0 28 true false false = false ∧ Registrierung.ueberlassungErlaubt 0 29 true false false = true := by
  decide

/-- **Frage:** Dürfen Sie Ihrer erwachsenen Tochter Ihr Gewehr schenken? **Antwort:** Ja, wenn sie eine gültige Jagdkarte, eine Waffenbesitzkarte oder einen Waffenpass hat. Auch in der Familie muss in Österreich ein ermächtigter Waffenhändler mitwirken. Ist es ihr erstes Gewehr der Kategorie C, wartet sie in der Regel vier Wochen. Ohne so ein Papier dürfen Sie ihr das Gewehr auch nicht borgen. Eine Ausnahme gilt für Mitglieder traditioneller Schützenvereinigungen, wenn die Vereinigung bestätigt, dass das Gewehr für das feierliche Ausrücken verwendet wird. -/
theorem frage_gewehr_tochter :
    GewehreKategorieC.mitJagdkarte.darfBekommen .inOesterreich = ja ∧ { GewehreKategorieC.ohnePapier with papiere := [.waffenbesitzkarte true] }.darfBekommen .inOesterreich = ja ∧ GewehreKategorieC.ohnePapier.darfBekommen .inOesterreich = nein ∧
    { GewehreKategorieC.ohnePapier with schuetze := true, bestaetigt := true }.darfBekommen .inOesterreich = ja ∧ GewehreKategorieC.Weitergabe.privatUebereignet.brauchtHaendler = true ∧ Registrierung.ueberlassungErlaubt 0 28 true false false = false := by
  decide

/-- **Frage:** Bekommen Sie mit einer Jagdkarte Pistolenmunition? **Antwort:** Ja, wenn Sie mindestens 18 sind und gegen Sie kein Waffenverbot besteht. In Österreich genügt dafür seit 28. April 2026 eine gültige Jagdkarte. Die Pistole selbst bekommen Sie damit nicht, dafür brauchen Sie eine Waffenbesitzkarte oder einen Waffenpass. -/
theorem frage_munition_jagdkarte :
    { UeberlassenKategorieB.mitBesitzkarte with papier := .jagdkarte, alter := 18 }.darfMunition false = ja ∧ { UeberlassenKategorieB.mitBesitzkarte with papier := .jagdkarte, alter := 17 }.darfMunition false = nein ∧
    { UeberlassenKategorieB.mitBesitzkarte with papier := .jagdkarte, waffenverbot := true }.darfMunition false = nein ∧ { UeberlassenKategorieB.mitBesitzkarte with papier := .jagdkarte }.darfPistole = nein ∧ { UeberlassenKategorieB.mitBesitzkarte with papier := .keines }.darfMunition true = nein := by
  decide

/-- **Frage:** Ihre Jagdkarte läuft ab, und Sie haben sonst kein Papier. Müssen Sie Ihr Gewehr sofort hergeben? **Antwort:** Nein. Sie haben in Österreich 18 Monate Zeit, eine Waffenbesitzkarte zu beantragen oder das Gewehr einem Berechtigten zu geben. Wurde die Jagdkarte entzogen, sind es nur drei Monate. Weist die Behörde Ihren Antrag ab, geben Sie das Gewehr binnen zwei Wochen ab Rechtskraft weiter. Führen dürfen Sie es ab dem Ende der Jagdkarte in der Regel nicht mehr, und für Gewehre, die Sie schon lange vor der Novelle 2025 registriert haben, kann eine Ausnahme gelten (§ 58 Abs 31 WaffG). -/
theorem frage_jagdkarte_abgelaufen :
    GewehreKategorieC.nochErlaubt .abgelaufen ⟨2027, 1, 31⟩ ⟨2028, 7, 31⟩ none false = ja ∧ GewehreKategorieC.nochErlaubt .abgelaufen ⟨2027, 1, 31⟩ ⟨2028, 8, 1⟩ none false = nein ∧ GewehreKategorieC.nochErlaubt .abgelaufen ⟨2027, 1, 31⟩ ⟨2030, 1, 1⟩ none true = ja ∧
    GewehreKategorieC.JagdkarteWeg.entzogen.monate = 3 ∧ GewehreKategorieC.nochErlaubt .entzogen ⟨2027, 1, 15⟩ ⟨2027, 9, 15⟩ (some (⟨2027, 4, 1⟩, .abgewiesen ⟨2027, 9, 1⟩)) false = ja ∧
    { GewehreKategorieC.ohnePapier with papiere := [.jagdkarte false], darfBehalten := true }.darfFuehren .sonst = nein := by
  decide +kernel

/-- **Frage:** Dürfen Sie mit einer bloßen Waffenbesitzkarte Ihr Gewehr offen zum Schießstand tragen? **Antwort:** Ja, wenn Sie Schießsport betreiben, das Gewehr zur Kategorie C gehört und nicht geladen ist. Das gilt in Österreich für den Weg zur behördlich genehmigten Schießstätte und zurück. Geladen dürfen Sie es dort nicht tragen, und auf anderen Wegen brauchen Sie einen Waffenpass oder eine Jagdkarte. -/
theorem frage_weg_zum_schiessstand :
    { GewehreKategorieC.ohnePapier with papiere := [.waffenbesitzkarte true] }.darfFuehren (.wegZurSchiessstaette false) = ja ∧ { GewehreKategorieC.ohnePapier with papiere := [.waffenbesitzkarte true] }.darfFuehren (.wegZurSchiessstaette true) = nein ∧
    { GewehreKategorieC.ohnePapier with papiere := [.waffenbesitzkarte true] }.darfFuehren .sonst = nein ∧ GewehreKategorieC.mitJagdkarte.darfFuehren .sonst = ja := by
  decide

/-- **Frage:** Ein Freund aus Bayern kommt zu Ihnen auf die Jagd. Welche Waffen darf er mitbringen? **Antwort:** Bis zu fünf Gewehre der Kategorie C, wenn sie in seinem Europäischen Feuerwaffenpass stehen und er die Jagd nachweist, etwa mit Ihrer Einladung. Den Pass und den Nachweis muss er bei sich haben. Für eine Pistole braucht er vorher eine Bewilligung der österreichischen Behörde. -/
theorem frage_jagdgast_bayern :
    ReisenMitWaffen.jaegerAusBayern.darfMitbringen = ja ∧ { ReisenMitWaffen.jaegerAusBayern with gepaeck := { ReisenMitWaffen.zweiGewehre with kategorieC := 6 } }.darfMitbringen = nein ∧
    { ReisenMitWaffen.jaegerAusBayern with gepaeck := { ReisenMitWaffen.zweiGewehre with kategorieB := 1 } }.darfMitbringen = nein ∧
    { ReisenMitWaffen.jaegerAusBayern with gepaeck := { ReisenMitWaffen.zweiGewehre with kategorieB := 1 }, bewilligt := true }.darfMitbringen = ja ∧ ReisenMitWaffen.jaegerAusBayern.papiereDabei true false = false := by
  decide

/-- **Frage:** Sie leben in Österreich, haben nur eine Jagdkarte und fahren mit Ihrem Gewehr zur Jagd nach Serbien. Dürfen Sie es wieder nach Hause bringen? **Antwort:** Nach dem Wortlaut des Gesetzes nicht. Für die Einfuhr aus einem Land außerhalb der EU verlangt es einen Waffenpass, eine Waffenbesitzkarte oder eine Bescheinigung der Botschaft, und die Jagdkarte nennt es nicht. Die Bescheinigung gibt es nur für Menschen ohne Wohnsitz in Österreich. Klären Sie das vor der Reise mit der Behörde, denn eine Entscheidung dazu haben wir nicht gefunden. Die Schweiz und Liechtenstein zählen hier wie EU-Länder. -/
theorem frage_heimreise_serbien :
    ReisenMitWaffen.jaegerinAusOesterreich.erlaubt = nein ∧ { ReisenMitWaffen.jaegerinAusOesterreich with oesterreichischesPapier := true }.erlaubt = ja ∧ ReisenMitWaffen.bescheinigungMoeglich true true true nein ja = nein ∧ GewehreKategorieC.mitJagdkarte.darfErwerben = ja := by
  decide

/-- **Frage:** Sie haben Ihre alte Pistole vernichten lassen. Müssen Sie das jemandem sagen? **Antwort:** Ja, melden Sie es in Österreich sofort der Behörde und weisen Sie nach, wo die Waffe geblieben ist. Heben Sie deshalb eine Bestätigung auf. Dasselbe gilt für Gewehre der Kategorie C, auch wenn Sie die Waffe jemandem im Ausland geben. Nehmen Sie das Gewehr nur auf eine Reise mit, müssen Sie nichts melden. -/
theorem frage_pistole_vernichtet :
    UeberlassenKategorieB.Weg.aufgegeben.pflicht = .bisherigerBesitzerMeldet ∧ GewehreKategorieC.Verbleib.vernichtet.melden = ja ∧ GewehreKategorieC.Verbleib.insAusland.melden = ja ∧ GewehreKategorieC.Verbleib.aufReise.melden = nein := by
  decide

end AustrianLawLean.Fragen.WaffenWeitergeben
