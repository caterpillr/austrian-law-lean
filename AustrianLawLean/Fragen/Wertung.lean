import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Abwaegung

/-!
# Fragen: Wertungen und Abwägung

Beispielfragen an die Module von AP 174. Die Antworten gelten im Modell (siehe Dateikopf der Module). Die Fälle sind erfunden und stützen
sich auf keine bestimmte Entscheidung; die Kriterien stammen aus OGH RS0048309 und RS0048300. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wertung

/-! ## Unbestimmte Begriffe: sittenwidrig, grob fahrlässig -/

open Grundlagen.Abwaegung Grundlagen.Abwaegung.Sittenwidrigkeit Grundlagen.Wertung in
/-- **Frage:** Kann ein Computer entscheiden, ob eine Bürgschaft eines Angehörigen sittenwidrig ist, wenn er kein früheres Urteil kennt?
    **Antwort:** Nein, im Modell bleibt die Wertung offen: Ohne ein Präjudiz, das den Fall deckt, kommt weder „ja“ noch „nein“ heraus.
    Gewichte der Kriterien nennt kein gelesener Rechtssatz, und die Abwägung wird nicht ausgerechnet (OGH RS0048309: Gesamtwürdigung). -/
theorem frage_computer_sittenwidrig :
    abwaegung ([] : List (Praejudiz Kriterium)) fallN1 = Grundlagen.Wertung.Wertung.offen := by decide

open Grundlagen.Abwaegung Grundlagen.Abwaegung.Sittenwidrigkeit Grundlagen.Wertung in
/-- **Frage:** Was hilft ein früheres Urteil bei einem ähnlichen Fall?
    **Antwort:** Ja, wenn der neue Fall mindestens so stark für das Ergebnis spricht: Ein früher als sittenwidrig entschiedener Fall (erfunden:
    keine Haftungsgrenze, Verharmlosung, Unerfahrenheit) deckt einen neuen Fall mit denselben Umständen und zusätzlicher Überrumpelung. Ein Fall,
    der nur weniger Umstände hat, die gegen die Sittenwidrigkeit sprechen, ist umgekehrt als nicht sittenwidrig gedeckt. -/
theorem frage_fruehers_urteil :
    abwaegung praejudizien fallN1 = Grundlagen.Wertung.Wertung.ja ∧ abwaegung praejudizien fallN2 = Grundlagen.Wertung.Wertung.nein := by decide

open Grundlagen.Abwaegung Grundlagen.Abwaegung.Sittenwidrigkeit Grundlagen.Wertung in
/-- **Frage:** Ein neuer Fall hat einen Umstand mehr als ein früherer, der für Sittenwidrigkeit spricht, aber auch einen Umstand, der dagegen spricht.
    Wie wird er entschieden?
    **Antwort:** Offen: Weder das Präjudiz für „sittenwidrig“ noch das für „nicht sittenwidrig“ deckt den Fall, und das Modell rechnet die Umstände nicht
    gegeneinander auf. Das Gericht muss abwägen. -/
theorem frage_gegenlaeufige_umstaende :
    abwaegung praejudizien fallN3 = Grundlagen.Wertung.Wertung.offen := by decide

open Grundlagen.Abwaegung Grundlagen.Abwaegung.Sittenwidrigkeit Grundlagen.Wertung in
/-- **Frage:** Zwei frühere Urteile widersprechen sich: Das spätere hat denselben Fall plus einen weiteren Umstand zugunsten der Sittenwidrigkeit
    anders entschieden. Was sagt das Modell zu einem neuen Fall?
    **Antwort:** Nein, es entscheidet nicht: Beide Präjudizien decken den Fall in entgegengesetzter Richtung, das Ergebnis bleibt offen. -/
theorem frage_widerspruch :
    praejudizA.Widerspruch praejudizC ∧ abwaegung [praejudizA, praejudizC] praejudizC.fall = Grundlagen.Wertung.Wertung.offen :=
  beispiel_widerspruch

/-! ## Offene Wertung in einer Rechnung -/

open Grundlagen.Wertung Grundlagen.Wertung.Wertung in
/-- **Frage:** Ein Vertrag ist nur nichtig, wenn ein Verbot verletzt ist und die Klausel zugleich gröblich benachteiligt. Das Verbot ist sicher nicht
    verletzt, ob die Klausel gröblich benachteiligt, ist nicht entschieden. Ist der Vertrag nichtig?
    **Antwort:** Nein, und zwar unabhängig davon, wie die offene Wertung später ausfällt: Das Ergebnis ist schon mit der offenen Wertung „nein“
    und bleibt es bei jeder Entscheidung (Modellrechnung mit „und“, nicht die Rechtslage des § 879 ABGB). -/
theorem frage_offene_wertung_bleibt_egal :
    beispielUnd.wert (belegung2 nein offen) = nein ∧ beispielUnd.wert (belegung2 nein ja) = nein ∧
    beispielUnd.wert (belegung2 nein nein) = nein := beispiel_nein_bestimmt

open Grundlagen.Wertung Grundlagen.Wertung.Wertung in
/-- **Frage:** Eine Klausel wurde noch von niemandem daraufhin geprüft, ob sie gröblich benachteiligt. Ist sie es, wenn man einen Parameter mit
    Voreinstellung „ja“ oder „nein“ benutzt?
    **Antwort:** Offen: Mit Voreinstellung „ja“ kommt „gröblich“ heraus, mit „nein“ das Gegenteil. Das Ergebnis stammt dann aus der Voreinstellung und
    nicht aus dem Recht; deshalb führt das Projekt solche Wertungen als „offen“ statt als „Bool“ mit Voreinstellung. -/
theorem frage_voreinstellung :
    mitVoreinstellung true offen = true ∧ mitVoreinstellung false offen = false ∧ zuOption offen = none := by decide

end AustrianLawLean.Fragen.Wertung
