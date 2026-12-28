import AustrianLawLean.NOeJagdG.Abschuss
import AustrianLawLean.NOeJagdG.Verbote
import AustrianLawLean.OoeJagdG.Abschuss
import AustrianLawLean.OoeJagdG.Verbote
import AustrianLawLean.BgldJagdG.Abschuss
import AustrianLawLean.BgldJagdG.Verbote
import AustrianLawLean.VbgJagdG.Abschuss

/-!
# Fragen: Abschussplan und Jagdverbote in Niederösterreich, Oberösterreich, im Burgenland und in Vorarlberg

Beispielfragen an die Module. Die Antworten gelten im Modell (siehe die Dateiköpfe) für Sachverhalte unter den dort genannten
Fassungen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdAbschussNoeOoeBgldVbg

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Niederösterreich -/

open NOeJagdG.Abschuss in
/-- **Frage:** Sie haben in Niederösterreich Ihren Abschussplan für Rehwild ordnungsgemäß vorgelegt, und die Bezirkshauptmannschaft
    hat Ihnen bis 1. Juni 2028 nichts zugestellt. Gilt Ihr Plan als Abschussverfügung? Und beim Auerhahn?
    **Antwort:** Beim Rehwild ja: In Niederösterreich gilt Ihr Plan dann als Abschussverfügung (§ 81 Abs 11). Für Auer- und
    Birkhahnen steht das so nicht im Gesetz. -/
theorem frage_noe_abschussplan_schweigen :
    verfuegung ⟨2028, .schalenwild, false, true, false, none, ⟨2028, 6, 1⟩⟩ = some .planGilt ∧
    verfuegung ⟨2028, .auerBirkhahn, false, true, false, none, ⟨2028, 6, 1⟩⟩ = some .nichtGeregelt := by
  decide +kernel

open NOeJagdG.Verbote in
/-- **Frage:** Darf man in Niederösterreich 70 Minuten nach Sonnenuntergang noch auf ein Reh schießen? Und auf ein Wildschwein?
    **Antwort:** Auf das Reh nicht: In Niederösterreich ist dann schon Nacht (§ 95 Abs 1 Z 3). Auf das Wildschwein trifft das
    Nachtverbot nicht zu. Damit ist nicht gesagt, dass der Schuss sonst erlaubt ist. -/
theorem frage_noe_nacht :
    nachtverbot .rehwild 70 500 = .ja ∧ nachtverbot .schwarzwild 70 500 = .nein := by
  decide

open NOeJagdG.Verbote in
/-- **Frage:** Sie haben seit zwei Jahren eine niederösterreichische Jagdkarte und die schriftliche Zustimmung des
    Jagdausübungsberechtigten, aber keinen Schulungskurs, und es ist kein Seuchenfall festgestellt. Dürfen Sie Wildschweine mit einem
    Nachtzielgerät bejagen?
    **Antwort:** Nein. Ohne drei Jahre durchgehenden Besitz der Jagdkarte braucht es in Niederösterreich den Schulungskurs
    (§ 95 Abs 4). Mit Kurs, Jagdkarte und schriftlicher Zustimmung wäre es erlaubt. Zugelassen sind nur die Geräte, die eine
    Verordnung nennt. -/
theorem frage_noe_nachtziel :
    jagdhilfeVerboten .schwarzwild false true ⟨true, 2, false, true⟩ = true ∧
    jagdhilfeVerboten .schwarzwild false true ⟨true, 2, true, true⟩ = false ∧
    jagdhilfeVerboten .schwarzwild true true ⟨true, 2, false, true⟩ = false := by
  decide

/-! ## Oberösterreich -/

open OoeJagdG.Abschuss in
/-- **Frage:** In Ihrem Jagdgebiet in Oberösterreich kommt Rotwild nur als Wechselwild vor. In den letzten drei Jahren wurden drei Stück
    Kahlwild erlegt, aber kein Alttier. Ist damit die Schranke für die Entnahme eines Hirsches der Klasse I erfüllt?
    **Antwort:** In Oberösterreich noch nicht: Ohne Alttier braucht es ein viertes Stück. Ein Alttier unter den drei Stück hätte auch
    gereicht (§ 45 Abs 2). Der Hirsch braucht trotzdem den Abschussplan. -/
theorem frage_ooe_hirsch :
    hirschEntnahmeSchranke 3 0 = false ∧ hirschEntnahmeSchranke 4 0 = true ∧ hirschEntnahmeSchranke 3 1 = true := by
  decide

open OoeJagdG.Abschuss in
/-- **Frage:** Sie haben am 1. Oktober 2027 in Oberösterreich ein Reh erlegt. Reicht die Meldung am 15. Oktober, und was ist am 16.?
    **Antwort:** In Oberösterreich reicht der 15. Oktober, das sind zwei Wochen. Am 16. Oktober ist die Meldung zu spät (§ 46
    Abs 1). Dann droht eine Geldstrafe bis 10 000 Euro. -/
theorem frage_ooe_meldung :
    meldungSchalenwild ⟨2027, 10, 1⟩ ⟨2027, 10, 15⟩ = some .ja ∧
    meldungSchalenwild ⟨2027, 10, 1⟩ ⟨2027, 10, 16⟩ = some .nein ∧ strafrahmen .fristversaeumnis = (10000, 7) := by
  decide +kernel

open OoeJagdG.Verbote in
/-- **Frage:** Darf man in Oberösterreich ein Wildschwein mit Postenschuss erlegen, und ein Reh?
    **Antwort:** Beim Wildschwein verbietet die Regel zum Schrot- und Postenschuss in Oberösterreich den Postenschuss nicht. Damit ist
    nicht gesagt, dass der Schuss sonst erlaubt ist. Beim Reh: nein. Der Schrotschuss bleibt auch beim Wildschwein verboten
    (§ 60 Abs 1 Z 1). Gemeint ist ein Schuss ohne Ausnahmebescheid, der kein Fangschuss ist. -/
theorem frage_ooe_posten :
    schrotVerbot .schwarzwild true false = false ∧ schrotVerbot .rehwild true false = true ∧
    schrotVerbot .schwarzwild false false = true := by
  decide

/-! ## Burgenland -/

open BgldJagdG.Abschuss in
/-- **Frage:** Ihr Mindestabschuss im Burgenland sind 6 Rehgeißen. Dürfen Sie 8 erlegen?
    **Antwort:** Ja, im Burgenland sind bis zu 8 Stück möglich, 9 sind zu viel (§ 84 Abs 1). Gezählt werden auch tot gefundene
    Stücke. Ein krankes oder verletztes Stück, das Sie zusätzlich erlegen durften, zählt nicht als Überschreitung. -/
theorem frage_bgld_toleranz :
    erfuellung .mindestabschuss 6 8 0 = .eingehalten ∧ erfuellung .mindestabschuss 6 9 0 = .ueberschritten := by
  decide

open BgldJagdG.Verbote in
/-- **Frage:** Darf man im Burgenland 50 Meter von der Reviergrenze einen festen Hochstand aufstellen, wenn der Nachbarpächter nicht
    zugestimmt hat?
    **Antwort:** Nein. Im Burgenland braucht es unter 100 Metern die Zustimmung des Nachbarpächters (§ 95 Abs 1 Z 11). Anders kann
    es an der Grenze zu einem anderen Bundesland oder Staat sein, wo es keine solche Regel gibt. -/
theorem frage_bgld_hochstand :
    hochstandVerboten ⟨50, false, false, false, false, false, false, false⟩ = true ∧
    hochstandVerboten ⟨50, true, false, false, false, false, false, false⟩ = false := by
  decide

/-! ## Vorarlberg -/

open VbgJagdG.Abschuss in
/-- **Frage:** Die Vorarlberger Landesregierung sieht für eine Wildregion 100 Stück Rotwild Mindestabschuss vor. Darf die
    Bezirkshauptmannschaft nur 94 festsetzen?
    **Antwort:** Nein. In Vorarlberg darf die Bezirkshauptmannschaft höchstens 5 Prozent darunter bleiben, also mindestens 95
    Stück (§ 38 Abs 4). -/
theorem frage_vbg_fuenf_prozent :
    unterschreitungZulaessig 100 94 = false ∧ unterschreitungZulaessig 100 95 = true := by
  decide

open VbgJagdG.Abschuss in
/-- **Frage:** Sie haben in Vorarlberg am Montag, dem 4. Oktober 2027, einen zweijährigen Rehbock erlegt. Müssen Sie den Abschuss bis
    11. Oktober melden, und müssen Sie den Bock auch vorzeigen?
    **Antwort:** Melden ja: In Vorarlberg haben Sie dafür eine Woche (§ 42 Abs 2). Vorzeigen müssen Sie den Bock nicht. Das gilt für
    männliches Wild über einem Jahr, außer für einjähriges Rotwild, das vor dem 1. August erlegt wurde. -/
theorem frage_vbg_meldung :
    meldungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 11⟩ = some .ja ∧
    meldungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 12⟩ = some .nein ∧
    vorzeigenNoetig ⟨true, true, false, false, false, false⟩ = false := by
  decide +kernel

end AustrianLawLean.Fragen.JagdAbschussNoeOoeBgldVbg
