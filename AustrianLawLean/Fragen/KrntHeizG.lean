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
    **Antwort:** Nein. Zusammengerechnet werden nur Anlagen, die selbst mittelgroß sind, also jede ab 1 Megawatt. Zwei Anlagen
    ab 1 Megawatt an einem gemeinsamen Schornstein gelten dagegen als eine, wenn sie gleichzeitig betrieben werden, nicht zu den
    Altanlagen gehören, nicht schon Betriebsvorschriften des Bundes unterliegen und zusammen unter 50 Megawatt bleiben
    (§ 20a Abs 1 und § 3 Z 38a K-HeizG). -/
theorem frage_zwei_kessel :
    kombiniertMittelgross true .offen true .keineAltanlage false [600, 600] = .nein ∧
      kombiniertMittelgross true .offen true .keineAltanlage false [1000, 1000] = .ja ∧
      mittelgross 600 = false := by
  decide

/-- **Frage:** In Kärnten hat Ihr Kessel 5 MW Brennstoffwärmeleistung. Wie oft muss er umfassend überprüft werden?
    **Antwort:** Alle drei Jahre, wenn er nicht Betriebsvorschriften des Bundes unterliegt (etwa als Teil einer gewerblichen
    Anlage); dann gilt dieser Teil des Landesgesetzes nicht. Die Verordnung des Landes kann begründete Ausnahmen vorsehen
    (§ 2 Abs 3 und § 21 K-HeizG). -/
theorem frage_fuenf_mw :
    wiederkehrend ⟨2027, 3, 1⟩ false 5000 = some .alleDreiJahre ∧
      wiederkehrend ⟨2027, 3, 1⟩ true 5000 = some .abschnittGiltNicht := by
  decide

/-- **Frage:** In Kärnten hat Ihr Holzofen 300 kW. Muss er umfassend überprüft werden?
    **Antwort:** Das ist offen. Das Gesetz nennt für so kleine Anlagen keine wiederkehrende Überprüfung und verlangt eine erste
    nur bei mehr als 400 Kilowatt, bei nicht standardisierten biogenen Brennstoffen oder bei einem Blockheizkraftwerk. Was die
    Verordnung darüber hinaus verlangt, ist nicht geprüft (§ 21 Abs 2 K-HeizG). -/
theorem frage_300_kw :
    ersteUeberpruefung ⟨2027, 3, 1⟩ false 300 true false false = some .nichtGeregelt ∧
      wiederkehrend ⟨2027, 3, 1⟩ false 300 = some .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.KrntHeizG
