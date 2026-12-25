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
/-- **Frage:** Ich habe am Montag, 1. Juni 2026, bemerkt, dass Wild mein Feld im Burgenland geschädigt hat, und melde es erst
    am 16. Juni nachweislich mit Grundstücksnummern, Verursacher und Ausmaß. Ist der Anspruch weg?
    **Antwort:** Ja, wenn mich kein unvorhergesehenes oder unabwendbares Ereignis ohne eigenes Verschulden gehindert hat: Die zwei
    Wochen enden am 15. Juni (§ 112 Abs 1 und 3 Bgld. Jagdgesetz 2017). -/
theorem frage_bgld_meldung :
    gewahrt {
      wald := false, eintritt := ⟨2026, 6, 1⟩, bekannt := ⟨2026, 6, 1⟩, gemeldet := ⟨2026, 6, 16⟩,
      angabenUndNachweis := true, entschuldigt := .nein } = some .nein := by
  decide +kernel

open BgldJagdG.Wildschaden in
/-- **Frage:** Mein Feld im Burgenland liegt weit von jedem Haus, niemand hat eine Vereinbarung oder Meldepflicht verletzt, niemand kirrt ohne meine
    Zustimmung, und mein Grund ist nicht zu drei Vierteln umfriedet.
    Bekomme ich den ganzen Wildschaden?
    **Antwort:** Nein, 90 %; und nur, soweit die Beiträge des Reviers die Höchsthaftungsgrenze nicht übersteigen (§ 105 Abs 2). -/
theorem frage_bgld_prozent :
    hundertsatz ⟨2026, 6, 1⟩
      { siedlungsnah := false, pachtvertrag := none, bewirtschafterSaeumig := false, jaegerSaeumig := false } = some 90 ∧
    aliquot 1500000 2000000 90000 < 90000 := by
  decide

/-! ## Steiermark -/

open StmkJagdG.Wildschaden in
/-- **Frage:** In der Steiermark hat Rehwild im Juni 2026 bei mir Schaden um genau 100 Euro angerichtet, und ich melde ihn
    sofort schriftlich gegen Empfangsbestätigung. Muss die Jägerin oder der Jäger zahlen?
    **Antwort:** Nein, nach dem Jagdgesetz besteht der Anspruch nur, wenn der Schaden 100 Euro übersteigt (§ 71 Abs 1). -/
theorem frage_stmk_hundert :
    gewahrt {
      schadenstag := ⟨2026, 6, 1⟩, kenntnis := ⟨2026, 6, 1⟩, gemeldet := ⟨2026, 6, 1⟩,
      form := .empfangsbestaetigung, schadenCent := 10000 } = some .nein := by
  decide +kernel

open StmkJagdG.Wildschaden in
/-- **Frage:** Der Schaden entstand auf einem Golfplatz in der Steiermark. Ist damit jeder Ersatz ausgeschlossen?
    **Antwort:** Nein. Ausgeschlossen ist nach dem Jagdgesetz nur der Wildschaden (§ 64 Abs 1 lit b); ein Jagdschaden durch
    Jägerinnen, Jäger, Jagdgäste oder Jagdhunde ist auch dort zu ersetzen (lit a). Für den Wildschaden bleibt eine Haftung wegen
    Verschuldens nach dem ABGB möglich (OGH 9Ob9/11f). -/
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
/-- **Frage:** Ein Wolf, der in Tirol ganzjährig geschont ist, reißt 2026 mein Schaf. Ersetzt das die oder der
    Jagdausübungsberechtigte nach dem Jagdgesetz?
    **Antwort:** Nein, Wildschaden ganzjährig geschonter Tiere ist seit dem 1. April 2022 nicht zu ersetzen (§ 54 Abs 1). Im
    Modell angenommen: der Wolf ist jagdbar und ganzjährig geschont. -/
theorem frage_tirol_geschont :
    ersatz ⟨2026, 6, 1⟩ {
      verursacher := .wild, gegenstand := .hausOderNutztier, vereinbarung := false, jagdbar := true,
      ganzjaehrigGeschont := true, massnahmeUnwirksam := false, vorkehrungenDargetan := .ja } = some .nein := by
  decide

open TirJagdG.Wildschaden in
/-- **Frage:** Rotwild verbeißt in Tirol meine jungen Obstbäume, und ich hatte sie nicht geschützt. Bekomme ich Ersatz?
    **Antwort:** Nein, bei Obstgärten und einzeln stehenden jungen Bäumen muss dargetan sein, dass alle Vorkehrungen getroffen
    waren, mit denen ein ordentlicher Landwirt solche Anpflanzungen schützt (§ 55 Abs 3). -/
theorem frage_tirol_garten :
    ersatz ⟨2026, 6, 1⟩ {
      verursacher := .wild, gegenstand := .gartenKultur, vereinbarung := false, jagdbar := true,
      ganzjaehrigGeschont := false, massnahmeUnwirksam := false, vorkehrungenDargetan := .nein } = some .nein := by
  decide

/-! ## Vorarlberg -/

open VbgJagdG.Wildschaden in
/-- **Frage:** In Vorarlberg fressen Hasen die Rinde meiner jungen Waldbäume. Ist das ersatzpflichtiger Wildschaden nach § 59?
    **Antwort:** Nein, der Schaden durch Hasen und Dachse wird nur an Feldfrüchten ersetzt (§ 59 Abs 1 lit b). Im Modell sind die
    Waldbäume keine Feldfrüchte. -/
theorem frage_vbg_hase :
    ersatz ⟨2026, 6, 1⟩ {
      verursacher := .haseOderDachs, gegenstand := .sonstigerBewuchs, vereinbarung := false,
      gartenOderBaumschule := false, schutzmittelNichtAngebracht := false, massnahmeUnwirksam := false } = some .nein := by
  decide

open VbgJagdG.Wildschaden in
/-- **Frage:** Die Jagdseite und ich haben das Gutachten des Schlichters in Vorarlberg beide am 1. Juni 2026 erhalten, und bis
    zum 2. Juli hat sich niemand gerührt. Gibt es jetzt einen Vergleich?
    **Antwort:** Ja, das gilt als Zustimmung zu einem Vergleich auf der Grundlage des Gutachtens (§ 60 Abs 4). -/
theorem frage_vbg_schweigen : vergleich ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ none none = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.WildschadenWest
