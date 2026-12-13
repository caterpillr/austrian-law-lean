import AustrianLawLean.WrWettG.Bewilligung
import AustrianLawLean.WrWettG.Spielerschutz

/-!
# Fragen: Sportwetten in Wien

Beispielfragen an die Module `WrWettG.Bewilligung` und `WrWettG.Spielerschutz`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wetten

/-! ## Wetten und Wettlokale in Wien -/

open WrWettG.Spielerschutz in
/-- **Frage:** Ich werde in Wien am 14. Juni 2026 achtzehn und möchte an dem Tag in einem Wettlokal wetten. Darf ich?
    **Antwort:** Ja, das Gesetz verbietet die Wette nur Personen, die das 18. Lebensjahr noch nicht vollendet haben (§ 25 Abs 1 Z 1 Wiener Wettengesetz);
    nach dem Modell (Vollendung mit Beginn des Geburtstags) sind Sie an Ihrem 18. Geburtstag volljährig, am Tag davor nicht.
    Ob das Lokal Sie einlässt, hängt zusätzlich von der Ausweiskontrolle (§ 19 Abs 2) ab. -/
theorem frage_geburtstag :
    teilnahme ⟨2008, 6, 14⟩ ⟨2026, 6, 14⟩ false = .zulaessig ∧
    teilnahme ⟨2008, 6, 14⟩ ⟨2026, 6, 13⟩ false = .minderjaehrig := by
  decide

open WrWettG.Spielerschutz in
/-- **Frage:** Ich habe mich vor zwei Jahren und zwei Monaten in Wien für Wetten selbst sperren lassen. Kann ich die Sperre jetzt aufheben lassen?
    **Antwort:** Ja, auf Ihr Verlangen: Die Aufhebung ist frühestens nach zwei Jahren möglich (§ 19 Abs 6); sie beginnt im Modell mit dem Einlangen der Mitteilung
    bei der Behörde. Eine Sperre von einem Jahr und elf Monaten könnte noch nicht aufgehoben werden. -/
theorem frage_sperre_aufheben :
    aufhebungMoeglich ⟨2024, 4, 10⟩ ⟨2026, 6, 10⟩ = true ∧ aufhebungMoeglich ⟨2024, 7, 10⟩ ⟨2026, 6, 10⟩ = false := by
  decide

open WrWettG.Spielerschutz in
/-- **Frage:** Ich bin Stammkunde und wette bei einem Wiener Wettanbieter während eines Fußballspiels darauf, ob insgesamt mehr als 2,5 Tore fallen
    (Over/Under). Ist das erlaubt?
    **Antwort:** Nein, nach der Rechtsprechung des VwGH ist eine Over/Under-Wette auf die insgesamt erzielten Tore keine zulässige Livewette (Ro 2022/02/0003,
    19. 11. 2024); auf das Endergebnis oder auf ein Teilergebnis wie die 2. Halbzeit ist eine Livewette zulässig. -/
theorem frage_over_under :
    Livewette.overUnderTore.zulaessig = false ∧ Livewette.teilergebnisNachSpielregeln.zulaessig = true := by
  decide

open WrWettG.Bewilligung in
/-- **Frage:** Wir wollen ein Wettbüro mit einer Betriebsstätte und zwei Wettterminals in Wien eröffnen. Wie hoch muss die Bankgarantie mindestens sein?
    **Antwort:** 95 000 Euro: 75 000 Euro bis 49 Betriebsstätten und 10 000 Euro je Wettterminal (§ 12 Abs 1 Wiener Wettengesetz). Mit 94 999,99 Euro
    wäre die Garantie zu niedrig. -/
theorem frage_bankgarantie :
    bankgarantieMindestCent 1 2 = 9500000 ∧ bonitaetAusreichend 1 2 9499999 = false ∧
    bonitaetAusreichend 1 2 9500000 = true := by
  decide

end AustrianLawLean.Fragen.Wetten
