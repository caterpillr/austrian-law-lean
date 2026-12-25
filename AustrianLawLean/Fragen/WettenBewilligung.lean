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
/-- **Frage:** Sie betreiben in Wien zwei Wettlokale im 10. Bezirk und eines im 3. Bezirk. Brauchen Sie für jedes Lokal eine eigene
    verantwortliche Person?
    **Antwort:** Nein, eine Person je Bezirk genügt. Benennen Sie nur eine für den 3. Bezirk, fehlt die für den 10. Ob eine Person beide Bezirke übernehmen darf, sagt das Gesetz nicht. -/
theorem frage_verantwortliche_person :
    staettenAbgedeckt [10, 3] [10, 10, 3] = true ∧ staettenAbgedeckt [3] [10, 10, 3] = false := by decide

open Erloeschen in
/-- **Frage:** Ihre Wiener Wettbewilligung läuft bis Juni 2027, Ihre Bankgarantie nur bis 30. Juni 2026. Bleibt die Bewilligung,
    wenn Sie die neue Garantie erst am 1. Juli 2026 vorlegen?
    **Antwort:** Nein. Die Bewilligung erlischt, wenn Sie den neuen Nachweis nicht rechtzeitig vor Ablauf vorlegen. Eine Vorlage bis zum 30. Juni 2026 genügt. -/
theorem frage_wien_bankgarantie :
    erloschen { musterStand with neuerNachweisAm := some ⟨2026, 7, 1⟩ } ⟨2026, 7, 1⟩ = some true ∧
    erloschen { musterStand with neuerNachweisAm := some ⟨2026, 6, 30⟩ } ⟨2026, 7, 1⟩ = some false := by decide

open Erloeschen in
/-- **Frage:** Ihr Wiener Wettbüro ist vorübergehend ruhend gemeldet. Dürfen Sie wieder aufsperren, wenn Sie nur dem Magistrat
    geschrieben haben?
    **Antwort:** Nein. Vorher müssen Magistrat und Wirtschaftskammer Wien schriftlich mit dem Zeitpunkt der Wiederaufnahme informiert sein. -/
theorem frage_wien_wett_ruhen :
    wiederaufnahme (some ⟨2026, 3, 1⟩) none ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = some .nein := by decide

open Betrieb in
/-- **Frage:** Sie stellen in Ihrem Wiener Wettlokal ein zusätzliches Wettterminal auf und melden es dem Magistrat. Dürfen Sie es
    gleich benutzen?
    **Antwort:** Nein. Erst nach der schriftlichen Kenntnisnahme der Behörde dürfen Sie es betreiben. Ob das schon am Tag der Kenntnisnahme erlaubt ist, ist offen. -/
theorem frage_terminal :
    terminalBetrieb none ⟨2026, 3, 2⟩ = some .nein ∧ terminalBetrieb (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ = some .offen := by decide

open Betrieb in
/-- **Frage:** Dürfen Sie in Ihrem Wiener Wettlokal Stammkunden ein Getränk spendieren?
    **Antwort:** Nein. Seit 14. Mai 2016 dürfen Sie Wettkunden keine Getränke, Speisen oder anderen geldwerten Leistungen schenken. -/
theorem frage_gratisgetraenk : unentgeltlicheZugabeErlaubt ⟨2026, 1, 1⟩ = some false := by decide

open Betrieb in
/-- **Frage:** Der Magistrat in Wien hat am 4. März 2026 Ihre Wettterminals beschlagnahmen lassen. Gilt die Beschlagnahme als
    aufgehoben, wenn bis 8. April 2026 kein Bescheid erlassen wurde?
    **Antwort:** Ja. Die Behörde muss den schriftlichen Bescheid binnen eines Monats erlassen. Ob ein Bescheid vom 7. April noch rechtzeitig ist, ist offen. -/
theorem frage_beschlagnahme :
    bescheidRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 4, 7⟩ = some .offen ∧ bescheidRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 4, 8⟩ = some .nein := by
  decide

open Uebergang in
/-- **Frage:** Sie haben eine alte Konzession für Wetten aus der Zeit nach dem Gesetz von 1919, ohne Befristung. Dürfen Sie damit heute
    noch in Wien Wetten annehmen?
    **Antwort:** Nein. Solche Berechtigungen galten längstens bis zum 31. Dezember 2020. -/
theorem frage_alte_konzession : altNach27 musterAlt ⟨2026, 12, 25⟩ = some .nein := by decide

open Voraussetzungen in
/-- **Frage:** Braucht Ihre Wiener Trafik, die nebenbei Sportwetten vermittelt, eine eigene Eignungsfeststellung für ihren Raum?
    **Antwort:** Das kommt darauf an: Nur wenn die Trafik unter das Tabakmonopolgesetz fällt und alle Bedingungen für die Ausnahme erfüllt, braucht sie keine. Diese Ausnahme gibt es seit 7. August 2019. Die übrigen Voraussetzungen der Bewilligung bleiben. -/
theorem frage_trafik :
    unterlagenErfuellt ⟨2026, 1, 1⟩ musterUnterlagen [⟨.ja, .nein⟩] = some .ja ∧
    unterlagenErfuellt ⟨2026, 1, 1⟩ musterUnterlagen [⟨.nein, .nein⟩] = some .nein ∧
    unterlagenErfuellt ⟨2019, 8, 6⟩ musterUnterlagen [⟨.ja, .nein⟩] = some .nein := by decide

end AustrianLawLean.Fragen.WettenBewilligung
