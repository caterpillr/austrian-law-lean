import AustrianLawLean.KlGG.Aufkuendigung
import AustrianLawLean.KlGG.Pachtzins

/-!
# Fragen: Kleingarten, Kündigung vor Gericht und Verlängerung

Beispielfragen an die Module `KlGG.Aufkuendigung`, `KlGG.Kuendigung` und `KlGG.Pachtzins` (Bundes-Kleingartengesetz, Fassung am
25. Dezember 2026). Die Antworten gelten im Modell und unter den genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KleingartenAufkuendigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.KlGG
open AustrianLawLean.KlGG.Aufkuendigung

/-- **Frage:** Der Verein schickt mir am 1. Dezember 2026 einen eingeschriebenen Brief: Kündigung meines Unterpachtvertrags zum
    31. März 2027. Ist damit wirksam gekündigt? **Antwort:** Nein. Auch wenn ein wichtiger Grund besteht: Unterpachtverträge
    können nur gerichtlich gekündigt werden (§ 12 Abs 5 mit § 7 Abs 1 KlGG). -/
theorem frage_brief :
    unterpachtKuendigungW Kuendigung.beispielKalender false ⟨2026, 12, 1⟩ ⟨2027, 3, 31⟩ true .ja = .nein := by
  decide +kernel

/-- **Frage:** Ein Freund, der mich im Kleingarten besucht, streitet laut mit den Nachbarn. Zählt das gegen mich als grob
    ungehöriges Verhalten? **Antwort:** Ja, wenn ich die mir mögliche Abhilfe unterlasse (§ 12 Abs 3 KlGG); nicht, wenn ich sie
    nicht unterlasse. Liegt das Verhalten mehr als ein halbes Jahr zurück, kann es nicht mehr herangezogen werden (§ 12 Abs 4). Ob das
    Verhalten selbst schwer genug ist, entscheidet das Gericht. -/
theorem frage_besuch :
    verhaltenZurechenbar .b false true .ja = .ja ∧ verhaltenZurechenbar .b false true .nein = .nein := by
  decide

/-- **Frage:** Die Satzung meines Vertrags sagt, der Verein dürfe jederzeit ohne Grund kündigen. Gilt das? **Antwort:** Nein, eine
    Vereinbarung über ein unbeschränktes Kündigungsrecht ist nichtig (§ 12 Abs 5 mit § 6 Abs 4 KlGG). Angenommen ist, dass die
    Klausel Teil einer Vereinbarung ist. -/
theorem frage_klausel : unterpachtKlauselNichtig true none = .ja := by
  decide

/-- **Frage:** Der Grundeigentümer hat den befristeten Generalpachtvertrag auslaufen lassen, alle nutzen die Gärten weiter, er hat
    nicht widersprochen und binnen 14 Tagen wurde nicht geklagt. Endet der Vertrag trotzdem? **Antwort:** Nein, er gilt als auf
    unbestimmte Zeit verlängert (§ 6 Abs 6 KlGG mit § 569 ZPO). Angenommen ist, dass der Vertrag ohne Kündigung durch Zeitablauf
    erloschen wäre. -/
theorem frage_generalpacht_verlaengert : generalpachtVerlaengert true true true .ja .nein = some .ja := by
  decide

/-- **Frage:** Der Grundeigentümer kündigt zum 31. Dezember 2027, um zu bauen; der Baubeginn ist für März 2029 geplant. Scheitert
    die Kündigung schon an der Jahresfrist? **Antwort:** Offen. Die Frist läuft erst ab der Räumung (RS0063718); wann geräumt wird,
    steht noch nicht fest. -/
theorem frage_jahresfrist :
    Kuendigung.bebauungInnerhalbEinesJahresW none ⟨2027, 12, 31⟩ ⟨2029, 3, 1⟩ = .offen := by
  decide

/-- **Frage:** Kann ich als Unterpächter nach dem Kleingartengesetz eine Jahresabrechnung des Generalpächters auch für 1999
    verlangen? **Antwort:** Nach § 11a nicht: Er gilt erst für Abrechnungsperioden, die nach dem 31. Dezember 1999 beginnen (Art IX Z 10
    BGBl. I Nr. 147/1999). -/
theorem frage_1999 :
    Pachtzins.abrechnungNachPar11a .zivilrecht Pachtzins.beispielKalender 1999 ⟨2000, 6, 30⟩ = none := by
  decide +kernel

end AustrianLawLean.Fragen.KleingartenAufkuendigung
