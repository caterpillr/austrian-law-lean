import AustrianLawLean.StVO.Unfall

/-!
# Fragen: Pflichten nach einem Verkehrsunfall

Beispielfragen an das Modul `StVO.Unfall` (§ 4 StVO). Die Antworten gelten im Modell (siehe Dateikopf des Moduls); ob ein Verkehrsunfall
vorliegt und ob die Person ursächlich beteiligt ist, ist dabei ein Parameter des Sachverhalts. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Unfall

open AustrianLawLean.StVO.Unfall AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich habe beim Ausparken ein fremdes, geparktes Auto touchiert. Niemand ist in der Nähe. Reicht ein Zettel mit meiner Nummer unter dem Scheibenwischer?
    **Antwort:** Nein. Ich muss anhalten (§ 4 Abs 1 lit a StVO) und, weil sich Name und Anschrift niemandem nachweisen lassen, die nächste Polizeidienststelle ohne
    unnötigen Aufschub verständigen (Abs 5). Ein Zettel am Fahrzeug ersetzt den Nachweis im Modell nicht (**Lesart** des Wortlauts „einander … nachgewiesen“ mit der Rechtsprechung zur persönlichen
    Kontaktaufnahme; kein Rechtssatz sagt es ausdrücklich). Ob mich eine Übertretung trifft, hängt auch davon ab, dass ich vom Unfall wusste oder es bei gehöriger Aufmerksamkeit hätte wissen müssen (VwGH Ra 2025/02/0149). -/
theorem frage_parkschaden_ohne_zeugen :
    let s : Sachverhalt := { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .zettelAmFahrzeug,
                             amtlicheAufnahme := false }
    (pflichten s).anhalten = ja ∧ (pflichten s).polizeiOhneAufschub = ja ∧ nachweisGenuegt .zettelAmFahrzeug = false := by
  decide

open AustrianLawLean.StVO.Unfall AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich habe beim Abbiegen einen Fußgänger angefahren, er ist leicht verletzt und will keine Polizei. Darf ich weiterfahren, wenn wir Adressen getauscht haben?
    **Antwort:** Nein. Bei einer verletzten Person muss ich Hilfe leisten und die nächste Polizeidienststelle sofort verständigen (§ 4 Abs 2 StVO); der Wunsch des
    Verletzten und der Austausch der Adressen ändern daran nichts (OGH RS0074169: unabhängig vom Wunsch des Verletzten; RS0074194: auch bei „nicht nennenswerten“ Verletzungen). -/
theorem frage_personenschaden :
    let s : Sachverhalt := { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .person, nachweis := .gegenseitig,
                             amtlicheAufnahme := false }
    (pflichten s).hilfe = ja ∧ (pflichten s).polizeiSofort = ja := by
  decide

open AustrianLawLean.StVO.Unfall AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich habe beim Rangieren ein anderes Auto beschädigt, der Fahrer war dabei; wir haben Name und Anschrift ausgetauscht. Muss ich trotzdem die Polizei rufen?
    **Antwort:** Nein. Haben die Beteiligten einander Namen und Anschrift nachgewiesen, entfällt die Verständigung nach Abs 5 (Verkehrsunfall nur mit Sachschaden). Anhalten
    musste ich trotzdem. Ruft einer von uns die Polizei, trifft mich die Pflicht zur Mitwirkung (VwGH Ra 2026/02/0124). -/
theorem frage_adressen_getauscht :
    let s : Sachverhalt := { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .gegenseitig,
                             amtlicheAufnahme := false }
    (pflichten s).polizeiOhneAufschub = nein ∧ (pflichten s).anhalten = ja ∧ mitwirken s = nein ∧
    mitwirken { s with amtlicheAufnahme := true } = ja := by
  decide

open AustrianLawLean.StVO.Unfall AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich sehe als Fußgänger einen Unfall mit einer verletzten Radfahrerin, andere helfen schon. Muss ich auch etwas tun?
    **Antwort:** Nein, soweit die nach Abs 2 Verpflichteten für die erforderliche Hilfe sorgen (§ 4 Abs 3 StVO). Sorgt niemand dafür und kann ich nicht selbst helfen, muss ich
    unverzüglich fremde Hilfe holen (Rettung rufen); kann ich zumutbar helfen, muss ich es. Unzumutbar ist die Hilfe insbesondere bei erheblicher eigener Gefährdung oder wenn sie andere wichtige Interessen verletzen würde. -/
theorem frage_zeuge :
    zeuge .zeuge true false true true ja = .andereSorgenFuerHilfe ∧
    zeuge .zeuge true false false false ja = .fremdeHilfeHolen ∧
    zeuge .zeuge true false false true ja = .zumutbareHilfeLeisten ∧
    zeuge .zeuge true false false true nein = .hilfeNichtZumutbar ∧
    zumutbar ja nein nein = nein ∧ zumutbar nein nein nein = ja := by
  decide

open AustrianLawLean.StVO.Unfall AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Kostet es etwas, wenn ich nach einem Blechschaden die Polizei rufe?
    **Antwort:** Das hängt vom Grund ab. Muss ich sie rufen, weil wir Name und Anschrift nicht nachweisen konnten, nein (§ 4 Abs 5b StVO). Rufe ich sie freiwillig, obwohl wir
    uns ausgewiesen haben (Abs 5a), kostet die Meldung 36 Euro, unabhängig von der Höhe des Schadens; Lenker von Rettungs- und Feuerwehrfahrzeugen und Gebietskörperschaften sind befreit. -/
theorem frage_gebuehr :
    gebuehr (.verstaendigungAbs5 .ja) false = .keine ∧ gebuehr .meldungAbs5a false = .cent 3600 ∧
    gebuehr .meldungAbs5a true = .keine := by
  decide

end AustrianLawLean.Fragen.Unfall
