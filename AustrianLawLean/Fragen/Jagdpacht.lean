import AustrianLawLean.VbgJagdG.Jagdgebiet
import AustrianLawLean.VbgJagdG.Pacht
import AustrianLawLean.BgldJagdG.Jagdgebiet
import AustrianLawLean.BgldJagdG.Pacht
import AustrianLawLean.StmkJagdG.Jagdgebiet
import AustrianLawLean.StmkJagdG.Pacht
import AustrianLawLean.TirJagdG.Jagdgebiet
import AustrianLawLean.TirJagdG.Pacht

/-!
# Fragen: Jagdgebiete und Jagdpacht in vier Bundesländern

Beispielfragen an die Module `Jagdgebiet` und `Pacht` der Jagdgesetze von Vorarlberg, Burgenland, Steiermark und Tirol. Die Antworten
gelten mit den im Dateikopf der Module genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Jagdpacht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Vorarlberg -/

open VbgJagdG.Jagdgebiet in
/-- **Frage:** Mir gehören in Vorarlberg zusammenhängend 116 Hektar, davon 4 Hektar Straße und eingezäunte Fläche. Reicht das nach dem
    Vorarlberger Jagdgesetz für eine Eigenjagd?
    **Antwort:** Nein. Gemeinde-, Landes- und Bundesstraßen und Flächen, die wegen eines Zauns vom Schalenwild nicht erreicht
    werden (außer Waldflächen, die nur vorübergehend gegen Wildschäden eingezäunt sind), zählen hier nicht (§ 6 Abs 4), es bleiben 112 Hektar statt der nötigen
    115 Hektar (§ 6 Abs 2). -/
theorem frage_vbg_eigenjagd_flaeche :
    flaecheReicht .eigenjagd ⟨1120000, 40000, 0, 0⟩ = false := by decide

open VbgJagdG.Pacht in
/-- **Frage:** Wir wollen in Vorarlberg eine Eigenjagd auf zwölf Jahre pachten. Lässt das Vorarlberger Jagdgesetz das zu, und gilt das
    auch für eine Genossenschaftsjagd?
    **Antwort:** Ja, bei der Eigenjagd sind sechs oder zwölf Jahre möglich (§ 20 Abs 2 Vorarlberger Jagdgesetz). Eine neue Genossenschaftsjagd wird auf
    sechs Jahre verpachtet; endet sie vorzeitig, nur für den Rest dieser Zeit. -/
theorem frage_vbg_pachtzeit_zwoelf :
    pachtzeitZulaessig ⟨2026, 12, 25⟩ .eigenjagd 12 = some true ∧ pachtzeitZulaessig ⟨2026, 12, 25⟩ .genossenschaft 12 = some false := by decide

/-! ## Burgenland -/

open BgldJagdG.Pacht in
/-- **Frage:** Ich bin 19, hatte in zwei der letzten zehn Jagdjahre eine burgenländische Jagdkarte und will eine Genossenschaftsjagd im
    Burgenland pachten. Geht das nach dem Burgenländischen Jagdgesetz 2017?
    **Antwort:** Nein, nicht allein, wenn Sie auch keine Jagdkarte eines anderen Bundeslandes hatten: Nötig sind drei Jahre mit Jagdkarte
    (§ 34 Abs 1 Z 2). Als weiteres Mitglied einer Jagdgesellschaft, deren Leitung die Voraussetzungen erfüllt, kann es gehen (§ 35 Abs 2). -/
theorem frage_bgld_paechter_kartenjahre :
    zulassbar ⟨false, 2, 19⟩ false = false ∧ zulassbar ⟨false, 3, 19⟩ false = true := by decide

open BgldJagdG.Jagdgebiet in
/-- **Frage:** Meine Familie hatte im Burgenland in der letzten Jagdperiode eine Eigenjagd mit 150 Hektar, sie ist für diese Periode rechtzeitig angemeldet und festgestellt, nichts wurde verkauft.
    Behalten wir sie nach dem Burgenländischen Jagdgesetz 2017, obwohl neu 300 Hektar nötig sind?
    **Antwort:** Ja, wenn die Fläche zusammenhängt, für die Jagd geeignet gestaltet ist und bei mehreren Eigentümern räumlich
    ungeteilt besessen wird: Die früher anerkannte Eigenjagd bleibt ab
    115 Hektar erhalten (§ 4 Abs 2). -/
theorem frage_bgld_alte_eigenjagd :
    eigenjagd ⟨2026, 12, 25⟩ ⟨1500000, true, ja, true, nein, true, false⟩ = some ja ∧
    eigenjagd ⟨2026, 12, 25⟩ ⟨1500000, true, ja, false, nein, true, false⟩ = some nein := by decide

open BgldJagdG.Pacht in
/-- **Frage:** Drei Freunde wollen im Burgenland gemeinsam 200 Hektar pachten. Erlaubt das Burgenländische Jagdgesetz 2017 drei
    Jagdgesellschafter?
    **Antwort:** Offen. Zwei sind sicher erlaubt, vier sicher nicht. Ob für den dritten die angefangene weitere Stufe von 115 Hektar
    reicht, sagt § 35 Abs 5 nicht. -/
theorem frage_bgld_drei_gesellschafter :
    gesellschaftsgroesse 2000000 3 = offen ∧ gesellschaftsgroesse 2000000 2 = ja ∧ gesellschaftsgroesse 2000000 4 = nein := by decide

/-! ## Steiermark -/

open StmkJagdG.Pacht in
/-- **Frage:** Ich habe erst seit vier Jahren eine Jagdkarte. Darf ich in der Steiermark eine Gemeindejagd pachten?
    **Antwort:** Nein, nicht allein: Das Steiermärkische Jagdgesetz 1986 verlangt fünf Jahre (§ 15 Abs 2). Als Mitglied einer
    Jagdgesellschaft kann es gehen, wenn mindestens die Hälfte der Mitglieder diesen Nachweis hat und alle eine gültige Jagdkarte haben. -/
theorem frage_stmk_paechter :
    personZulassbar true 4 false = false ∧ personZulassbar true 5 false = true ∧ gesellschaftZulassbar 4 2 true = true := by decide

open StmkJagdG.Jagdgebiet in
/-- **Frage:** Wird ein kleines Stück Gemeindejagd in der Steiermark zum Jagdeinschluss, obwohl eine Straße hinführt?
    **Antwort:** Offen. Die Straße allein hindert es nach § 12 Steiermärkisches Jagdgesetz 1986 nicht. Ob ein Einschluss vorliegt, hängt an
    Größe und Lage des Stücks. -/
theorem frage_stmk_einschluss_strasse (f : Nat) (g s : Bool) :
    jagdeinschluss ⟨f, g, s, true⟩ = jagdeinschluss ⟨f, g, s, false⟩ := strasse_hindert_einschluss_nicht f g s

/-! ## Tirol -/

open TirJagdG.Pacht in
/-- **Frage:** Unser Jagdpächter in Tirol zahlt den Pachtzins seit dem 1. Juni 2026 trotz schriftlicher Mahnung nicht. Kann der
    Vertrag am 2. September 2026 nach dem Tiroler Jagdgesetz 2004 aufgelöst werden?
    **Antwort:** Offen. Der Grund des § 20 Abs 1 lit f ist an diesem Tag erfüllt, weil der Verzug länger als drei Monate dauert. Die
    Behörde muss aber nicht auflösen, und die Auflösung muss verhältnismäßig sein. -/
theorem frage_tirol_verzug :
    aufloesungsgrund ⟨2026, 9, 2⟩ { beispielRein with pachtzinsFaellig := some ⟨2026, 6, 1⟩ } = some ja ∧
    aufloesungMoeglich ⟨2026, 9, 2⟩ { beispielRein with pachtzinsFaellig := some ⟨2026, 6, 1⟩ } ja = some offen := by
  decide

open TirJagdG.Pacht in
/-- **Frage:** Wir sind fünf und wollen in Tirol gemeinsam auf 500 Hektar jagen. Reicht die Fläche nach dem Tiroler Jagdgesetz 2004?
    **Antwort:** Nein. Auf 500 Hektar dürfen höchstens vier Personen die Jagd ausüben (§ 11 Abs 8); Jagdschutzorgane und manche
    Jagdgäste zählen dabei nicht mit. -/
theorem frage_tirol_fuenf_jaeger : hoechstzahlAusuebende ⟨2026, 12, 25⟩ 5000000 = some 4 := by decide

end AustrianLawLean.Fragen.Jagdpacht
