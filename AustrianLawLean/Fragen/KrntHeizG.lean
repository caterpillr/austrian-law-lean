import AustrianLawLean.KrntHeizG.Begriffe
import AustrianLawLean.KrntHeizG.Ueberpruefung

/-!
# Fragen: Kärntner Heizungsanlagen (K-HeizG)

Beispielfragen an die Module `KrntHeizG.Begriffe` und `KrntHeizG.Ueberpruefung`. Die Antworten gelten in der Fassung in
Kraft am 31. Dezember 2026. Mehr zu den Lesarten steht in den Köpfen der beiden Module.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KrntHeizG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KrntHeizG.Begriffe AustrianLawLean.KrntHeizG.Ueberpruefung

/-- **Frage:** Sie betreiben in Kärnten zwei Heizkessel mit je 600 kW Brennstoffwärmeleistung, die über einen gemeinsamen
Schornstein abgeleitet werden. Gelten sie als eine mittelgroße Feuerungsanlage?
    **Antwort:** Offen. Einzeln bleibt jeder Kessel unter 1 MW (§ 3 Z 38a K-HeizG). Der Wortlaut des § 20a Abs 1 spricht von einer
    Kombination „aus … mittelgroßen Feuerungsanlagen“; ob Anlagen unter 1 MW kombiniert werden, ist nicht entschieden und deshalb offen.
    Mit zwei Anlagen ab 1 MW über einen gemeinsamen Schornstein gilt die Kombination dagegen als mittelgroß (Abs 1 lit a; Registrierung
    nach Abs 2, hier nicht eigens modelliert). Ohne gemeinsamen Schornstein hängt es an der Wertung „technisch möglich und
    wirtschaftlich zumutbar“ (lit b). Nicht gleichzeitig betriebene Anlagen und Altanlagen fallen nicht unter die Regel. -/
theorem frage_zwei_kessel :
    kombiniertMittelgross true .offen true false [600, 600] = .offen ∧
      kombiniertMittelgross false .offen true false [600, 600] = .offen ∧
      kombiniertMittelgross true .offen true false [1000, 1000] = .ja ∧
      mittelgross 600 = false := by
  decide

/-- **Frage:** In Kärnten hat Ihr Kessel 5 MW Brennstoffwärmeleistung. Wie oft muss er umfassend überprüft werden?
    **Antwort:** Alle drei Jahre. § 21 Abs 2 lit b Z 2 K-HeizG nennt diesen Zeitraum für Anlagen von 1 MW bis 20 MW und sagt, dass die
    Verordnung ihn „jedenfalls“ enthalten muss. Die Verordnung nach § 21 Abs 1 lit c kann technisch begründete Ausnahmen vorsehen
    (Abs 3a); ob die Verordnung einen kürzeren Zeitraum nennt oder Ausnahmen setzt, ist hier nicht geprüft. -/
theorem frage_fuenf_mw :
    wiederkehrend ⟨2027, 3, 1⟩ 5000 = some .alleDreiJahre := by
  decide

/-- **Frage:** In Kärnten hat Ihr Holzofen 300 kW. Muss er umfassend überprüft werden?
    **Antwort:** Offen. Das Gesetz nennt für Anlagen unter 1 MW Brennstoffwärmeleistung kein Intervall (§ 21 Abs 2 lit b Z 2 und
    3). Die Erstprüfung nach Z 1 gilt nur bei mehr als 400 kW Nennwärme, bei nicht standardisierten biogenen Brennstoffen oder bei
    einem Blockheizkraftwerk. Was die Verordnung nach § 21 Abs 1 lit c verlangt, ist hier nicht geprüft. -/
theorem frage_300_kw :
    ersteUeberpruefung ⟨2027, 3, 1⟩ 300 false false = some false ∧
      wiederkehrend ⟨2027, 3, 1⟩ 300 = some .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.KrntHeizG
