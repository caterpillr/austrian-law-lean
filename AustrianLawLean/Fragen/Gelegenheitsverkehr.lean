import AustrianLawLean.GelverkG.Tarif
import AustrianLawLean.GelverkG.Lenker
import AustrianLawLean.GelverkG.Ausuebung
import AustrianLawLean.GelverkG.Betriebsordnung
import AustrianLawLean.KflG.Konzession

/-!
# Fragen: Gelegenheitsverkehr (Taxi, Mietwagen, Kraftfahrlinien)

Beispielfragen an die Module von AP 155 (Gelegenheitsverkehrs-Gesetz 1996, Wiener Landesbetriebsordnung für das Taxi, Kraftfahrliniengesetz). Die Zahlen sind erfunden,
die Antworten gelten im Modell (siehe Dateikopf der Module). Eine Tarifverordnung eines Landes ist nicht modelliert; Tarife sind Parameter. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gelegenheitsverkehr

/-! ## Taxi: Tarif und Preis -/

open GelverkG.Tarif in
/-- **Frage:** Ich fahre ein Taxi in Wien, die verbindlichen Tarife gelten. Ein Kunde möchte für eine Fahrt in der Stadt eine Pauschale von 30 Euro vereinbaren; der einstündige Zeittarif beträgt
    (in der Annahme der Frage) ebenfalls 30 Euro. Ist die Fahrt dadurch vom Tarif ausgenommen? **Antwort:** Nein, eine Pauschalfahrt ist nur dann vom verbindlichen Tarif ausgenommen, wenn der Fahrpreis
    jedenfalls über dem einstündigen Zeittarif liegt (§ 14 Abs 1a Z 8 GelverkG); 30 Euro bei einem Zeittarif von 30 Euro genügen nicht, erst ein Cent mehr. Dann gilt der Tarif. -/
theorem frage_pauschale :
    tarifbindung { Fahrt.gewoehnlich with pauschale := some 3000, einstuendigerZeittarif := 3000 } = .verbindlicherTarif ∧
    tarifbindung { Fahrt.gewoehnlich with pauschale := some 3001, einstuendigerZeittarif := 3000 } = .ausgenommenNachAbs1a := by
  decide

open GelverkG.Tarif in
/-- **Frage:** Eine Fahrt wird über eine App bestellt, Fahrpreis sowie Abfahrts- und Zielort sind vereinbart. Die Landesverordnung legt kein Mindestentgelt fest; das Grundentgelt beträgt 4,00 Euro, die
    Zuschläge für die Fahrt 1,50 Euro. Darf ich 5,00 Euro vereinbaren? **Antwort:** Nein. Bei Bestellung über einen Kommunikationsdienst darf zwar vom verbindlichen Tarif abgewichen werden (§ 14 Abs 1b Satz 1
    GelverkG), aber ohne festgelegtes Mindestentgelt beträgt das Mindestentgelt jedenfalls die Summe aus Grundentgelt und Zuschlägen, hier 5,50 Euro; der vereinbarte Preis darf im Nachhinein nicht überschritten werden. Dass diese Untergrenze auch neben der Abweichungsmöglichkeit des Abs 1b gilt, ist Lesart (siehe `GelverkG.Tarif`). -/
theorem frage_app_preis :
    tarifbindung { Fahrt.gewoehnlich with perKommunikationsdienst := true, fahrpreisUndOrteVereinbart := true } = .abweichungNachAbs1bMoeglich ∧
    ({ grundentgelt := 400, zuschlaege := 150, mindestentgelt := none, hoechstentgelt := none } : Preisband).pruefe 500 = .unterMindestentgelt ∧
    ({ grundentgelt := 400, zuschlaege := 150, mindestentgelt := none, hoechstentgelt := none } : Preisband).pruefe 550 = .zulaessig := by
  decide

open GelverkG.Tarif in
/-- **Frage:** Ich nehme Aufträge über eine App an; Fahrpreis sowie Abfahrts- und Zielort sind vereinbart. Darf ich Vereinsmitgliedern auf eine solche Fahrt einen Rabatt geben? **Antwort:** Ja, nach der Lesart des Modells, aber nur im Preisband der Verordnung. Nach dem Wortlaut des § 14 Abs 4 Satz 4 GelverkG
    sind Preisnachlässe nur bei Fahrten unzulässig, die einer Verordnung nach Abs 1 unterliegen. Der VfGH beschreibt (G 100/2025) verbindliche Tarife, Fixpreise und das Rabattverbot als nur mehr für Fahrten festgeschrieben, bei denen das sachlich
    begründet ist; bei der Bestellung über einen Kommunikationsdienst genüge ein Preisband. Das Modell liest daraus, dass das Rabattverbot für die vereinbarte App-Fahrt nicht gilt (Lesart, keine Entscheidung zu dieser Frage). Der Preis nach dem Nachlass muss aber im
    Preisband der Verordnung bleiben: Bei Grundentgelt 4,00 Euro und Zuschlägen 1,50 Euro ohne festgelegtes Mindestentgelt wären von 6,00 Euro nach 60 Cent Nachlass 5,40 Euro zu wenig, nach 50 Cent Nachlass 5,50 Euro gerade zulässig. -/
theorem frage_app_rabatt :
    preisnachlass (tarifbindung { Fahrt.gewoehnlich with perKommunikationsdienst := true, fahrpreisUndOrteVereinbart := true }) = .nichtVerbotenAbs1b ∧
    ({ grundentgelt := 400, zuschlaege := 150, mindestentgelt := none, hoechstentgelt := none } : Preisband).pruefe (600 - 60) = .unterMindestentgelt ∧
    ({ grundentgelt := 400, zuschlaege := 150, mindestentgelt := none, hoechstentgelt := none } : Preisband).pruefe (600 - 50) = .zulaessig := by
  decide

/-! ## Omnibus und Taxi: Lenker -/

open GelverkG.Lenker in
/-- **Frage:** Ich bin selbstständiger Omnibusfahrer und arbeite an einem Tag 9 Stunden und 30 Minuten. Genügt eine Ruhepause von 30 Minuten in einem Stück nach 5 Stunden? **Antwort:** Nein, bei einer
    Tagesarbeitszeit von mehr als neun Stunden ist eine Ruhepause von mindestens 45 Minuten nötig (§ 18d Abs 1 Z 2 GelverkG); 30 Minuten genügen erst bei einer Gesamtdauer zwischen sechs und neun Stunden. Teile ich
    die Pause, muss jeder Teil mindestens 15 Minuten dauern, und der erste Teil beginnt spätestens nach sechs Stunden (Abs 2 und 3). -/
theorem frage_ruhepause :
    pruefeRuhepause (9 * 60 + 30) [30] (5 * 60) = .zuKurz ∧ pruefeRuhepause (9 * 60 + 30) [30, 15] (5 * 60) = .zulaessig := by
  decide

open GelverkG.Betriebsordnung in
open GelverkG.Ausuebung in
/-- **Frage:** Ein Fahrgast braucht in Wien die Begleitung eines Assistenzhundes, der keinen Maulkorb trägt. Darf ich als Taxilenkerin den Hund wie einen anderen Hund ohne Maulkorb von der Beförderung ausschließen?
    **Antwort:** Nein. Hunde ohne Maulkorb können zwar ausgeschlossen werden, ausgenommen Assistenzhunde nach § 39a BBG (§ 12 Abs 3 Wiener Landesbetriebsordnung); außerdem besteht für den Assistenzhund
    Beförderungspflicht ohne Maulkorb- und Leinenpflicht (§ 13 Abs 3a GelverkG). -/
theorem frage_assistenzhund :
    hundAusschliessbar false false = true ∧ hundAusschliessbar false true = false ∧
    hundebefoerderung true = .befoerderungspflichtOhneMaulkorb := by
  decide

/-! ## Kraftfahrlinie: Konzessionsantrag -/

open KflG.Konzession in
/-- **Frage:** Ich will eine Kraftfahrlinie ab 1. Jänner 2028 betreiben und stelle den Konzessionsantrag am 2. Juli 2027. Ist der Antrag rechtzeitig? **Antwort:** Nein, der Antrag ist frühestens 12 Monate und spätestens
    6 Monate vor dem Beginn des beantragten Gültigkeitszeitraums zu stellen (§ 2 Abs 5 KflG); am 1. Juli 2027 wäre er noch rechtzeitig. Ein verspäteter Antrag ist zurückzuweisen, außer die Aufsichtsbehörde lässt ihn zu, weil die
    Verspätung auf Umstände zurückgeht, die ich nicht abwenden konnte (Abs 6). Die Zählung der Monate ist im Modell eine Lesart nach § 32 Abs 2 AVG. -/
theorem frage_antragsfrist :
    pruefeAntragsfrist true ⟨2027, 7, 2⟩ ⟨2028, 1, 1⟩ false = .zuSpaetZurueckzuweisen ∧
    pruefeAntragsfrist true ⟨2027, 7, 1⟩ ⟨2028, 1, 1⟩ false = .rechtzeitig ∧
    pruefeAntragsfrist true ⟨2027, 7, 2⟩ ⟨2028, 1, 1⟩ true = .zuSpaetZulassbar := by
  decide

end AustrianLawLean.Fragen.Gelegenheitsverkehr
