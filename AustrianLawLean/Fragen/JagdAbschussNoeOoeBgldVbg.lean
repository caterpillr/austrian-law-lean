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
    **Antwort:** Ja, beim Rehwild (Schalenwild) gilt der vorgelegte Plan nach dem 30. April als Verfügung (§ 81 Abs 11). Für Auer-
    und Birkhahnen ordnet die Bestimmung das nicht an. -/
theorem frage_noe_abschussplan_schweigen :
    verfuegung ⟨2028, .schalenwild, false, true, false, none, ⟨2028, 6, 1⟩⟩ = some .planGilt ∧
    verfuegung ⟨2028, .auerBirkhahn, false, true, false, none, ⟨2028, 6, 1⟩⟩ = some .nichtGeregelt := by
  decide +kernel

open NOeJagdG.Verbote in
/-- **Frage:** Darf man in Niederösterreich 70 Minuten nach Sonnenuntergang noch auf ein Reh schießen? Und auf ein Wildschwein?
    **Antwort:** Nein, auf das Reh nicht: Es ist Nachtzeit (§ 95 Abs 1 Z 3). Auf Schwarzwild greift das Nachtverbot nicht; damit ist nicht gesagt,
    dass der Schuss sonst erlaubt ist. -/
theorem frage_noe_nacht :
    nachtverbot .rehwild 70 500 = .ja ∧ nachtverbot .schwarzwild 70 500 = .nein := by
  decide

open NOeJagdG.Verbote in
/-- **Frage:** Sie haben seit zwei Jahren eine niederösterreichische Jagdkarte und die schriftliche Zustimmung des
    Jagdausübungsberechtigten, aber keinen Schulungskurs. Dürfen Sie Wildschweine mit einem Nachtzielgerät bejagen?
    **Antwort:** Nein, ohne drei Jahre durchgehenden Besitz braucht es den Schulungskurs (§ 95 Abs 4). Mit Kurs wäre es, bei Jagdkarte
    und schriftlicher Zustimmung, erlaubt, und zwar nur mit den Geräten, die eine Verordnung zulässt. -/
theorem frage_noe_nachtziel :
    jagdhilfeVerboten .schwarzwild false true ⟨true, 2, false, true⟩ = true ∧
    jagdhilfeVerboten .schwarzwild false true ⟨true, 2, true, true⟩ = false := by
  decide

/-! ## Oberösterreich -/

open OoeJagdG.Abschuss in
/-- **Frage:** In Ihrem Jagdgebiet in Oberösterreich kommt Rotwild nur als Wechselwild vor. In den letzten drei Jahren wurden drei Stück
    Kahlwild erlegt, aber kein Alttier. Ist damit die Schranke für die Entnahme eines Hirsches der Klasse I erfüllt?
    **Antwort:** Nein, ohne Alttier ist ein weiteres Stück nötig; mit einem vierten Stück, oder mit einem Alttier unter den drei,
    wäre sie erfüllt (§ 45 Abs 2). Vom Abschussplan befreit die Schranke den Hirsch nicht. -/
theorem frage_ooe_hirsch :
    hirschEntnahmeSchranke 3 0 = false ∧ hirschEntnahmeSchranke 4 0 = true ∧ hirschEntnahmeSchranke 3 1 = true := by
  decide

open OoeJagdG.Abschuss in
/-- **Frage:** Sie haben am 1. Oktober 2027 in Oberösterreich ein Reh erlegt. Reicht die Meldung am 15. Oktober, und was ist am 16.?
    **Antwort:** Ja, zwei Wochen enden am 15. Oktober (ein Freitag). Am 16. Oktober ist die Meldung verspätet (§ 46 Abs 1); die
    Strafe geht bis 10 000 Euro (§ 89 Abs 1 Z 12, **Lesart**). -/
theorem frage_ooe_meldung :
    meldungSchalenwild ⟨2027, 10, 1⟩ ⟨2027, 10, 15⟩ = some .ja ∧
    meldungSchalenwild ⟨2027, 10, 1⟩ ⟨2027, 10, 16⟩ = some .nein ∧ strafrahmen .fristversaeumnis = (10000, 7) := by
  decide +kernel

open OoeJagdG.Verbote in
/-- **Frage:** Darf man in Oberösterreich ein Wildschwein mit Postenschuss erlegen, und ein Reh?
    **Antwort:** Ja beim Wildschwein, Nein beim Reh: Das Schrot- und Postenverbot auf Schalenwild erfasst den Postenschuss auf
    Schwarzwild nicht; der Schrotschuss bleibt auch dort verboten (§ 60 Abs 1 Z 1). Das gilt ohne Ausnahmebescheid und für den Schuss, der kein
    Fangschuss ist. -/
theorem frage_ooe_posten :
    schrotVerbot .schwarzwild true false = false ∧ schrotVerbot .rehwild true false = true ∧
    schrotVerbot .schwarzwild false false = true := by
  decide

/-! ## Burgenland -/

open BgldJagdG.Abschuss in
/-- **Frage:** Ihr Mindestabschuss im Burgenland sind 6 Rehgeißen. Dürfen Sie 8 erlegen?
    **Antwort:** Ja, gerechnet über alle anzurechnenden Stücke samt Fallwild (§ 84 Abs 2): 20 % darüber, aufgerundet auf ganze Stücke, sind 8 Stück; 9 wären zu viel (§ 84 Abs 1), außer eines davon war ein
    kümmerndes, krankes oder verletztes Stück nach § 84 Abs 3 (**Lesart** zum Zusammenspiel der Abs 2 und 3). -/
theorem frage_bgld_toleranz :
    erfuellung .mindestabschuss 6 8 0 = .eingehalten ∧ erfuellung .mindestabschuss 6 9 0 = .ueberschritten := by
  decide

open BgldJagdG.Verbote in
/-- **Frage:** Darf man im Burgenland 50 Meter von der Reviergrenze einen festen Hochstand aufstellen, wenn der Nachbarpächter nicht
    zugestimmt hat?
    **Antwort:** Nein, unter 100 Metern braucht es seine Zustimmung (§ 95 Abs 1 Z 11), außer an einer Grenze zu einem anderen
    Bundesland oder Staat ohne gleiche Regel und ohne Gegenseitigkeit. -/
theorem frage_bgld_hochstand :
    hochstandVerboten ⟨50, false, false, false, false, false, false, false⟩ = true ∧
    hochstandVerboten ⟨50, true, false, false, false, false, false, false⟩ = false := by
  decide

/-! ## Vorarlberg -/

open VbgJagdG.Abschuss in
/-- **Frage:** Die Vorarlberger Landesregierung sieht für eine Wildregion 100 Stück Rotwild Mindestabschuss vor. Darf die
    Bezirkshauptmannschaft nur 94 festsetzen?
    **Antwort:** Nein, höchstens 5 % darunter, also mindestens 95 (§ 38 Abs 4). -/
theorem frage_vbg_fuenf_prozent :
    unterschreitungZulaessig 100 94 = false ∧ unterschreitungZulaessig 100 95 = true := by
  decide

open VbgJagdG.Abschuss in
/-- **Frage:** Sie haben in Vorarlberg am Montag, dem 4. Oktober 2027, einen zweijährigen Rehbock erlegt. Müssen Sie den Abschuss bis
    11. Oktober melden, und müssen Sie den Bock auch vorzeigen?
    **Antwort:** Ja, die Meldung ist binnen einer Woche zu machen (§ 42 Abs 2). Nein, männliches Schalenwild über einem Jahr muss
    nicht vorgezeigt werden, außer es ist einjähriges Rotwild, das vor dem 1. August erlegt wurde. -/
theorem frage_vbg_meldung :
    meldungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 11⟩ = some .ja ∧
    meldungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 12⟩ = some .nein ∧
    vorzeigenNoetig ⟨true, true, false, false, false, false⟩ = false := by
  decide +kernel

end AustrianLawLean.Fragen.JagdAbschussNoeOoeBgldVbg
