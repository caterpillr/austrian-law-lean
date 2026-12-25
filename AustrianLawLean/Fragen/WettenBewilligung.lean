import AustrianLawLean.WrWettG.Voraussetzungen
import AustrianLawLean.WrWettG.Erloeschen
import AustrianLawLean.WrWettG.Betrieb
import AustrianLawLean.WrWettG.Uebergang

/-!
# Fragen: Wettbüro in Wien betreiben

Beispielfragen an die Module `WrWettG.Voraussetzungen`, `WrWettG.Erloeschen`, `WrWettG.Betrieb` und `WrWettG.Uebergang`. Die
Antworten gelten im Modell (siehe Dateikopf der Module) und für die Rechtslage in Wien ab dem genannten Tag.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WettenBewilligung

open AustrianLawLean.WrWettG
open AustrianLawLean.Grundlagen.Wertung

/-! ## Wettbüro in Wien -/

open Voraussetzungen in
/-- **Frage:** Ich habe in Wien zwei Wettlokale im 10. Bezirk und eines im 3. Bezirk. Brauche ich für jedes Lokal eine eigene
    verantwortliche Person?
    **Antwort:** Nein, je Gemeindebezirk genügt eine (§ 5 Abs 1 lit a Wiener Wettengesetz): eine für den 10. und eine für den
    3. Bezirk. Wird nur eine für den 3. Bezirk benannt, fehlt der 10. Ob eine Person beide Bezirke übernehmen darf, sagt das Gesetz
    nicht. -/
theorem frage_verantwortliche_person :
    staettenAbgedeckt [10, 3] [10, 10, 3] = true ∧ staettenAbgedeckt [3] [10, 10, 3] = false := by decide

open Erloeschen in
/-- **Frage:** Meine Wiener Wettbewilligung läuft bis Juni 2027, meine Bankgarantie aber nur bis 30. Juni 2026. Bleibt die
    Bewilligung, wenn ich die neue Garantie erst am 1. Juli 2026 vorlege?
    **Antwort:** Nein. Die Bewilligung erlischt, wenn der Nachweis abläuft und nicht „rechtzeitig vor Fristablauf“ ein neuer
    vorgelegt wurde (§ 8 Abs 1 lit d). Eine Vorlage bis zum 30. Juni 2026 hätte genügt (Lesart: auch am letzten Tag). -/
theorem frage_bankgarantie :
    erloschen { musterStand with neuerNachweisAm := some ⟨2026, 7, 1⟩ } ⟨2026, 7, 1⟩ = some true ∧
    erloschen { musterStand with neuerNachweisAm := some ⟨2026, 6, 30⟩ } ⟨2026, 7, 1⟩ = some false := by decide

open Erloeschen in
/-- **Frage:** Ich hatte mein Wiener Wettbüro vorübergehend ruhend gemeldet. Darf ich wieder aufmachen, wenn ich nur dem Magistrat
    geschrieben habe?
    **Antwort:** Nein. Vor der Wiederaufnahme müssen die Behörde **und** die Wirtschaftskammer Wien schriftlich informiert sein, mit
    dem Zeitpunkt der Wiederaufnahme (§ 9 Abs 2). -/
theorem frage_ruhen :
    wiederaufnahme (some ⟨2026, 3, 1⟩) none ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = some .nein := by decide

open Betrieb in
/-- **Frage:** Ich stelle in meinem Wiener Wettlokal ein zusätzliches Wettterminal auf und habe es dem Magistrat gemeldet. Darf ich
    es schon benutzen, bevor die Behörde geantwortet hat?
    **Antwort:** Nein. Hinzugenommene oder ausgetauschte Terminals dürfen erst nach der schriftlichen Kenntnisnahme betrieben werden
    (§ 14 Abs 5). Am Tag der Kenntnisnahme selbst lässt das Modell die Reihenfolge offen. -/
theorem frage_terminal :
    terminalBetrieb none ⟨2026, 3, 2⟩ = some .nein ∧ terminalBetrieb (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ = some .offen := by decide

open Betrieb in
/-- **Frage:** Darf mein Wiener Wettlokal Stammkunden ein Gratisgetränk spendieren?
    **Antwort:** Nein. Die unentgeltliche Abgabe von Getränken, Speisen oder anderen geldwerten Leistungen an Wettkundinnen und
    Wettkunden ist verboten (§ 18 Abs 2); das gilt seit dem 14. Mai 2016. -/
theorem frage_gratisgetraenk : unentgeltlicheZugabeErlaubt ⟨2026, 1, 1⟩ = some false := by decide

open Betrieb in
/-- **Frage:** Der Magistrat in Wien hat am 4. März 2026 die Beschlagnahme meiner Wettterminals angeordnet (§ 23 Abs 2 Wiener
    Wettengesetz). Gilt die Beschlagnahme als aufgehoben, wenn bis 8. April kein Bescheid erlassen wurde?
    **Antwort:** Ja. Dass ich keinen erhalten habe, genügt aber nicht: Ein als unzustellbar an die Behörde zurückgestellter
    Bescheid gilt als erlassen (§ 23 Abs 4). Der schriftliche Bescheid muss binnen eines Monats ergehen (§ 23 Abs 4); der 4. April 2026 ist ein Samstag.
    Ein am 7. April erlassener Bescheid ist im Modell offen (je nachdem, ob das Ende auf den Werktag rückt), ein am 8. April
    erlassener ist zu spät. -/
theorem frage_beschlagnahme :
    bescheidRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 4, 7⟩ = some .offen ∧ bescheidRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 4, 8⟩ = some .nein := by
  decide

open Uebergang in
/-- **Frage:** Mein Wettbüro hat noch die alte Konzession nach dem Totalisateur- und Buchmacherwettgesetz von 1919, ohne
    Befristung. Kann ich damit heute noch in Wien Wetten annehmen?
    **Antwort:** Nein. Solche Berechtigungen galten längstens bis zum 31. Dezember 2020 (§ 27 Abs 1). -/
theorem frage_alte_konzession : altNach27 musterAlt ⟨2026, 12, 25⟩ = some .nein := by decide

open Voraussetzungen in
/-- **Frage:** Braucht eine Wiener Trafik, die nebenbei Sportwetten vermittelt, eine eigene Eignungsfeststellung für ihren Raum?
    **Antwort:** Nein, wenn die Trafik unter das Tabakmonopolgesetz fällt und alle Bedingungen des § 19 Abs 8 erfüllt (§ 6 Abs 6);
    die übrigen Voraussetzungen der Bewilligung bleiben. -/
theorem frage_trafik :
    unterlagenErfuellt ⟨2026, 1, 1⟩ { musterUnterlagen with eignungFestgestellt := .nein } .ja = .ja ∧
    unterlagenErfuellt ⟨2026, 1, 1⟩ { musterUnterlagen with eignungFestgestellt := .nein } .nein = .nein := by decide

end AustrianLawLean.Fragen.WettenBewilligung
