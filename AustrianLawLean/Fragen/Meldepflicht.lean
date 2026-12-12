import AustrianLawLean.MeldeG.Meldepflicht

/-!
# Fragen: Besuch, Hotel und Anmeldung

Beispielfragen zu den Ausnahmen von der Meldepflicht (§ 2 MeldeG) und zur Meldung in Beherbergungsbetrieben (§ 5 MeldeG).
Die Antworten gelten im Modell (siehe Dateikopf von `MeldeG.Meldepflicht`), mit dessen Zählung der Tage und Monate (Lesart).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Meldepflicht

/-! ## Besuch in der Wohnung -/

open MeldeG.Meldepflicht in
/-- **Frage:** Meine Schwester ist nirgends sonst in Österreich gemeldet und übernachtet von Freitag, 5. März, bis Montag,
    8. März 2027 in meiner Wohnung. Muss sie sich anmelden?
    **Antwort:** Nein, wer in einer Wohnung nicht länger als drei Tage Unterkunft bekommt, ist nicht zu melden (§ 2 Abs 2 Z 1
    MeldeG). Das Modell zählt die Tage nach dem Tag der Unterkunftnahme (Lesart, das Gesetz gibt die Zählung nicht vor): bis
    Montag sind es drei. Bleibt sie bis Dienstag, 9. März, sind es vier Tage, und sie ist zu melden. -/
theorem frage_kurzbesuch :
    meldepflicht { gastfreund ⟨2027, 3, 5⟩ ⟨2027, 3, 8⟩ .nein with anderswoGemeldet := false }
      = .ausgenommen .kurzaufenthalt ∧
    meldepflicht { gastfreund ⟨2027, 3, 5⟩ ⟨2027, 3, 9⟩ .nein with anderswoGemeldet := false } = .pflicht := by
  decide

open MeldeG.Meldepflicht in
/-- **Frage:** Ein Freund, der in Graz mit Hauptwohnsitz gemeldet ist, wohnt vom 1. März bis 1. Mai 2027 gratis in meiner
    Wiener Wohnung. Muss er sich in Wien anmelden?
    **Antwort:** Nein, wer schon anderswo gemeldet ist und in einer Wohnung nicht länger als zwei Monate unentgeltlich wohnt,
    ist nicht zu melden (§ 2 Abs 3 Z 1 MeldeG); das Modell zählt die zwei Monate bis zum 1. Mai (Lesart). Bleibt er bis
    2. Mai, ist er zu melden; zahlt er Miete oder einen Beitrag, der als Entgelt gilt, ebenfalls. -/
theorem frage_gast_zwei_monate :
    meldepflicht (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ .ja) = .ausgenommen .unentgeltlichZweiMonate ∧
    meldepflicht (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ .ja) = .pflicht ∧
    meldepflicht (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ .nein) = .pflicht := by
  decide

open MeldeG.Meldepflicht in
/-- **Frage:** Derselbe Freund wohnt vom 1. März bis 15. April 2027 bei mir, fährt drei Tage nach Graz, lässt seine Sachen
    bei mir und wohnt dann vom 18. April bis 31. Mai wieder hier. Jeder Abschnitt ist kürzer als zwei Monate. Muss er sich
    anmelden?
    **Antwort:** Ja, nach VwGH 98/02/0449 ist das Verlassen der Unterkunft vor Erreichen der zwei Monate allein keine Aufgabe
    der Unterkunft. Das Modell zählt den Aufenthalt daher vom 1. März bis 31. Mai, und der ist länger als zwei Monate. Hätte er
    die Wohnung wirklich aufgegeben (etwa alle Sachen mitgenommen), wäre keiner der Abschnitte zu melden. -/
theorem frage_hin_und_her :
    mitUnterbrechung (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ .ja) (gastfreund ⟨2027, 4, 18⟩ ⟨2027, 5, 31⟩ .ja) .nein
      = .pflicht ∧
    mitUnterbrechung (gastfreund ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ .ja) (gastfreund ⟨2027, 4, 18⟩ ⟨2027, 5, 31⟩ .ja) .ja
      = .ausgenommen .unentgeltlichZweiMonate := by
  decide

/-! ## Im Hotel -/

open MeldeG.Meldepflicht in
/-- **Frage:** Ich komme um 22 Uhr im Hotel an und gebe meine Daten für die Anmeldung erst am nächsten Abend um 23 Uhr an der
    Rezeption bekannt, also nach 25 Stunden. Ist das noch rechtzeitig?
    **Antwort:** Nein, der Gast hat sich unverzüglich, jedenfalls aber innerhalb von 24 Stunden nach dem Eintreffen anzumelden
    (§ 5 Abs 1 MeldeG); nach mehr als 24 Stunden ist die Frist verfehlt, auch mit gutem Grund (ob das strafbar ist, hängt am
    Verschulden und ist nicht modelliert). -/
theorem frage_hotel_24_stunden :
    gastAnmeldung (25 * 60) .ja = .verspaetet ∧ gastAnmeldung (24 * 60) .ja = .rechtzeitig := by
  decide

open MeldeG.Meldepflicht in
/-- **Frage:** Ich wohne ab 1. März 2027 für ein Jahr in einer Hotelpension. Muss ich mich zusätzlich mit Meldezettel bei der
    Meldebehörde anmelden, und bis wann?
    **Antwort:** Ja, bis 4. Mai 2027. Wer in einem Beherbergungsbetrieb länger als zwei Monate wohnt, unterliegt
    „ungeachtet des Abs. 1“ der Meldepflicht nach §§ 3 f MeldeG spätestens am dritten Tag nach Ablauf der zwei Monate
    (§ 5 Abs 2); die zwei Monate enden am 1. Mai (Lesart der Zählung), der dritte Tag danach ist der 4. Mai, der 5. Mai wäre zu
    spät. Die Anmeldung als Gast im Hotel binnen 24 Stunden (§ 5 Abs 1) bleibt davon unberührt. Wer in einer Wohnung von Anfang
    an meldepflichtig ist, hat diese Nachfrist nicht: dort sind es drei Tage ab dem Einzug. -/
theorem frage_langzeit_hotel :
    langzeitgast ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = true ∧
    langzeitgastFrist ⟨2027, 3, 1⟩ = Grundlagen.Datum.toTag ⟨2027, 5, 4⟩ ∧
    anmeldung (Grundlagen.Datum.toTag ⟨2027, 3, 1⟩) (langzeitgastFrist ⟨2027, 3, 1⟩) = .verspaetet := by
  decide

open MeldeG.Meldepflicht in
/-- **Frage:** Wir reisen als Gruppe von acht Gästen, dazu unsere Reiseleiterin, für zehn Tage ins selbe Hotel, und die
    Reiseleiterin legt eine unterschriebene Sammelliste vor. Muss sich jeder von uns selbst im Hotel anmelden?
    **Antwort:** Nein, die Mitglieder einer mindestens acht Gäste umfassenden Reisegruppe sind mit der Sammelliste von der
    Anmeldung nach § 5 Abs 1 MeldeG ausgenommen, wenn die Gruppe nicht länger als zwei Wochen im selben Betrieb wohnt; die
    Reiseleiterin selbst muss sich anmelden. Bei sieben Gästen gilt die Ausnahme im Modell nicht, wenn die Reiseleiterin nicht mitgezählt
    wird; ob sie zu den acht Gästen zählt, sagt das Gesetz nicht (offen). -/
theorem frage_reisegruppe :
    reisegruppeAusgenommen ⟨8, true, 10⟩ false = true ∧ reisegruppeAusgenommen ⟨8, true, 10⟩ true = false ∧
    reisegruppeAusgenommen ⟨7, true, 10⟩ false = false := by
  decide

end AustrianLawLean.Fragen.Meldepflicht
