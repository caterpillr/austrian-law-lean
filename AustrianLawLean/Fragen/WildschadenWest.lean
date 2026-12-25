import AustrianLawLean.BgldJagdG.Wildschaden
import AustrianLawLean.StmkJagdG.Wildschaden
import AustrianLawLean.TirJagdG.Wildschaden
import AustrianLawLean.VbgJagdG.Wildschaden

/-!
# Fragen: Wildschaden in Burgenland, Steiermark, Tirol und Vorarlberg

Beispielfragen an die Module `…JagdG.Wildschaden`. Die Antworten gelten im Modell, für die genannten Daten und Annahmen
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WildschadenWest

/-! ## Burgenland -/

open BgldJagdG.Wildschaden in
/-- **Frage:** Sie haben am 1. Juni 2026 Wildschaden auf Ihrem Feld im Burgenland bemerkt. Sie melden ihn erst am 16.
    Juni, nachweislich und mit allen Angaben. Ist Ihr Anspruch verloren?
    **Antwort:** Ja, wenn Sie nichts ohne eigenes Verschulden an der Meldung gehindert hat. Für ein Feld haben Sie im
    Burgenland nur zwei Wochen, hier bis 15. Juni. -/
theorem frage_bgld_meldung :
    gewahrt {
      wald := false, eintritt := ⟨2026, 6, 1⟩, bekannt := ⟨2026, 6, 1⟩, gemeldet := ⟨2026, 6, 16⟩,
      nachweislich := true, angaben := true, entschuldigt := .nein } = some .nein := by
  decide +kernel

open BgldJagdG.Wildschaden in
/-- **Frage:** Wild hat im Burgenland Ihr Feld geschädigt, das weit von bewohnten Häusern liegt und nicht eingezäunt ist.
    Sie und die Jagdseite haben alle Pflichten eingehalten. Bekommen Sie den ganzen Schaden ersetzt?
    **Antwort:** Nein, in der Regel nur 90 Prozent. Reicht die jährliche Höchstgrenze des Jagdgebiets nicht für alle, wird
    Ihr Betrag zusätzlich gekürzt. -/
theorem frage_bgld_prozent :
    hundertsatz ⟨2026, 6, 1⟩
      { siedlungsnah := false, pachtvertrag := none, bewirtschafterSaeumig := false, jaegerSaeumig := false } = some 90 ∧
    aliquot 1500000 2000000 90000 < 90000 := by
  decide

/-! ## Steiermark -/

open StmkJagdG.Wildschaden in
/-- **Frage:** Rehwild hat in der Steiermark im Juni 2026 bei Ihnen Schaden von genau 100 Euro angerichtet. Sie melden ihn
    sofort schriftlich und lassen den Empfang bestätigen. Muss die Jagdseite zahlen?
    **Antwort:** Nicht nach dem Jagdgesetz, denn dafür muss der Schaden mehr als 100 Euro betragen. Bei Verschulden kann
    nach dem allgemeinen Schadenersatzrecht Ersatz möglich sein. -/
theorem frage_stmk_hundert :
    gewahrt {
      schadenstag := ⟨2026, 6, 1⟩, kenntnis := ⟨2026, 6, 1⟩, gemeldet := ⟨2026, 6, 1⟩,
      form := .empfangsbestaetigung, schadenCent := 10000 } = some .nein := by
  decide +kernel

open StmkJagdG.Wildschaden in
/-- **Frage:** Wild hat in der Steiermark einen Golfplatz beschädigt. Ist damit jeder Ersatz ausgeschlossen?
    **Antwort:** Nein, das Jagdgesetz schließt dort nur den Schaden durch das Wild selbst aus. Schäden durch Jäger,
    Jagdgäste oder Jagdhunde sind auch auf dem Golfplatz zu ersetzen. Für den Wildschaden bleibt Ersatz bei
    Verschulden nach dem allgemeinen Schadenersatzrecht möglich. -/
theorem frage_stmk_golfplatz :
    haftet ⟨2026, 6, 1⟩ {
      verursacher := .wild, anGrundOderErzeugnissen := true, imJagdgebiet := true, jagdRuht := false,
      golfplatz := true, wildMitJagdzeit := true } = some .nichtNachJagdgesetz ∧
    haftet ⟨2026, 6, 1⟩ {
      verursacher := .jagdpersonen, anGrundOderErzeugnissen := true, imJagdgebiet := true, jagdRuht := false,
      golfplatz := true, wildMitJagdzeit := true } = some .nachJagdgesetz := by
  decide

/-! ## Tirol -/

open TirJagdG.Wildschaden in
/-- **Frage:** Ein Wolf reißt 2026 in Tirol Ihr Schaf. Angenommen, der Wolf ist dort ein jagdbares, ganzjährig geschontes
    Tier. Muss die Jagdseite nach dem Jagdgesetz zahlen?
    **Antwort:** Nein, nicht nach dem Jagdgesetz. In Tirol ist Schaden durch ganzjährig geschonte Tiere seit April 2022
    davon ausgenommen. -/
theorem frage_tirol_geschont :
    ersatz ⟨2026, 6, 1⟩ {
      verursacher := .wild, gegenstand := .hausOderNutztier, vereinbarung := false, jagdbar := true,
      ganzjaehrigGeschont := true, massnahmeUnwirksam := false, vorkehrungenDargetan := .ja } = some .nein := by
  decide

open TirJagdG.Wildschaden in
/-- **Frage:** Rotwild verbeißt in Tirol Ihre einzeln stehenden jungen Obstbäume, die Sie nicht geschützt hatten. Bekommen
    Sie Ersatz nach dem Jagdgesetz?
    **Antwort:** Nein, nicht nach dem Jagdgesetz. Für solche Bäume müssen Sie den Schutz angebracht haben, mit dem ein
    ordentlicher Landwirt sie üblicherweise sichert. -/
theorem frage_tirol_garten :
    ersatz ⟨2026, 6, 1⟩ {
      verursacher := .wild, gegenstand := .gartenKultur, vereinbarung := false, jagdbar := true,
      ganzjaehrigGeschont := false, massnahmeUnwirksam := false, vorkehrungenDargetan := .nein } = some .nein := by
  decide

/-! ## Vorarlberg -/

open VbgJagdG.Wildschaden in
/-- **Frage:** Hasen fressen in Vorarlberg die Rinde Ihrer jungen Waldbäume. Muss die Jagdseite diesen Schaden ersetzen?
    **Antwort:** Nein, nicht nach dem Jagdgesetz. Schäden durch Hasen und Dachse werden in Vorarlberg nur an Feldfrüchten
    ersetzt. -/
theorem frage_vbg_hase :
    ersatz ⟨2026, 6, 1⟩ {
      verursacher := .haseOderDachs, gegenstand := .sonstigerBewuchs, vereinbarung := false,
      gartenOderBaumschule := false, schutzmittelNichtAngebracht := false, massnahmeUnwirksam := false } = some .nein := by
  decide

open VbgJagdG.Wildschaden in
/-- **Frage:** Ein Schlichter hat in Vorarlberg Ihren Wildschaden begutachtet. Sie und die Jagdseite haben sein Gutachten
    am 1. Juni 2026 erhalten. Bis 2. Juli hat niemand widersprochen. Ist damit ein Vergleich zustande gekommen?
    **Antwort:** Ja. Wer innerhalb eines Monats nicht widerspricht, gilt als mit dem Gutachten einverstanden. -/
theorem frage_vbg_schweigen : vergleich ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ none none = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.WildschadenWest
