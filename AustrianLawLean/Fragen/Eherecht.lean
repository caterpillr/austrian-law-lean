import AustrianLawLean.EheG.Eheverbote
import AustrianLawLean.EheG.Aufhebung
import AustrianLawLean.EheG.ScheidungsrechtAusschluss

/-!
# Fragen: Ehe schließen, anfechten, verzeihen

Fragen an die Module zum Ehegesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Stand: 23. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Eherecht

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open EheG.Eheverbote in
/-- **Frage:** Darf ich meine Cousine heiraten? **Antwort:** Nein, im Modell, wenn die Eheschließung ab dem 1. August 2025 ist: Seither
    sind auch Cousins und Cousinen verboten (Verwandte bis zum vierten Grad, § 6 EheG), und bei Blutsverwandtschaft wäre eine
    trotzdem geschlossene Ehe nichtig. Für Ehen, die davor geschlossen wurden, gilt das alte Recht: damals war es erlaubt. Ob man
    wirklich Cousins sind (gemeinsame Großeltern), lässt sich mit Geburtsurkunden klären; das Standesamt prüft es. -/
theorem frage_cousine_heiraten :
    verbotVerwandtschaft .ab2025 (verwandtschaftNachZeugungen (some (2, 2))) true = true ∧
    nichtigVerwandtschaft .ab2025 (verwandtschaftNachZeugungen (some (2, 2))) true = .ja ∧
    verbotVerwandtschaft .vor2025 (verwandtschaftNachZeugungen (some (2, 2))) true = false := by
  decide

open EheG.Aufhebung in
/-- **Frage:** Ich habe nach der Hochzeit erfahren, dass ich über etwas Wichtiges getäuscht wurde. Kann ich die Ehe aufheben
    lassen, und bis wann? **Antwort:** Möglich, wenn die Täuschung arglistig war, etwas betraf, ohne das Sie nicht geheiratet
    hätten, und nicht von einem Dritten ohne Wissen Ihres Ehemanns oder Ihrer Ehefrau kam (§ 38 EheG). Eine Täuschung über
    Geld und Vermögen zählt nicht. Wer danach zeigt, dass die Ehe weitergehen soll, verliert das Recht. Die Ehe endet nicht von
    selbst: Die Aufhebung muss man bei Gericht einklagen, innerhalb eines Jahres ab dem Tag, an dem Sie es erfahren haben
    (§ 40 EheG). Wie ein Umstand einzuordnen ist,
    entscheidet das Gericht. Ein Gespräch mit einer Anwältin, einem Anwalt oder einer Familienberatungsstelle noch vor Ablauf
    der Frist ist sinnvoll; die Scheidung bleibt daneben möglich. -/
theorem frage_taeuschung :
    aufhebbar38 true .ja .ehegatte false false = .ja ∧ aufhebbar38 true .ja .ehegatte true false = .nein ∧
    aufhebbar38 true .ja .ehegatte false true = .nein ∧
    jahresfristEnde ⟨2027, 3, 1⟩ = ⟨2028, 3, 1⟩ := by
  decide

open EheG.ScheidungsrechtAusschluss in
/-- **Frage:** Mein Mann hat mir meinen Fehler damals verziehen. Kann er sich jetzt trotzdem deswegen scheiden lassen?
    **Antwort:** Nein, im Modell, nicht allein deswegen: Wer verziehen hat, hat wegen dieser Verfehlung kein Recht mehr auf eine
    Verschuldensscheidung (§ 56 EheG). Kommt eine neue, nicht belanglose Verfehlung dazu, kann die alte dabei unterstützend
    mitberücksichtigt werden (§ 59 Abs 2 EheG), außer sie wurde schon in einer rechtskräftig abgewiesenen Klage ohne Erfolg
    vorgebracht. Andere Wege bleiben davon unberührt, etwa die Scheidung nach längerer Trennung
    (§ 55 EheG). Ob wirklich verziehen wurde, ist eine Frage des Beweises. -/
theorem frage_verziehen :
    verschuldensrechtBesteht true false = false ∧ unterstuetzendVerwertbar true .ja false false = .ja ∧
    EheG.Scheidung.zerruettung 80 false false false false = .stattgeben := by
  decide

end AustrianLawLean.Fragen.Eherecht
