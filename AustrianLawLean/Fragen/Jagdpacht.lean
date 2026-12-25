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
/-- **Frage:** Ihnen gehören in Vorarlberg zusammenhängend 116 Hektar, davon sind 4 Hektar eine Landesstraße. Reicht das für eine Eigenjagd?
    **Antwort:** Nein. Die Straße zählt nicht mit, es bleiben 112 Hektar statt der nötigen 115 Hektar. -/
theorem frage_vbg_eigenjagd_flaeche :
    flaecheReicht .eigenjagd ⟨1120000, 40000, 0, 0⟩ = false ∧ flaecheReicht .eigenjagd ⟨1150000, 0, 0, 0⟩ = true := by decide

open VbgJagdG.Pacht in
/-- **Frage:** Sie wollen in Vorarlberg eine Jagd auf zwölf Jahre pachten. Geht das bei einer Eigenjagd und bei einer Genossenschaftsjagd?
    **Antwort:** Bei der Eigenjagd ja, bei der Genossenschaftsjagd nein. Die Eigenjagd kann für sechs oder zwölf Jahre verpachtet werden,
    die Genossenschaftsjagd nur für sechs. -/
theorem frage_vbg_pachtzeit_zwoelf :
    pachtzeitZulaessig ⟨2026, 12, 25⟩ .eigenjagd 12 = some true ∧ pachtzeitZulaessig ⟨2026, 12, 25⟩ .eigenjagd 6 = some true ∧
    pachtzeitZulaessig ⟨2026, 12, 25⟩ .genossenschaft 12 = some false ∧
    pachtzeitZulaessig ⟨2026, 12, 25⟩ .genossenschaft 6 = some true := by decide

/-! ## Burgenland -/

open BgldJagdG.Pacht in
/-- **Frage:** Sie sind 19, hatten in zwei der letzten zehn Jagdjahre eine Jagdkarte und wollen allein eine Genossenschaftsjagd im
    Burgenland pachten. Geht das?
    **Antwort:** Nein. Nötig sind drei Jahre mit Jagdkarte. -/
theorem frage_bgld_paechter_kartenjahre :
    zulassbar ⟨false, 2, 19⟩ false = false ∧ zulassbar ⟨false, 3, 19⟩ false = true := by decide

open BgldJagdG.Jagdgebiet in
/-- **Frage:** Ihre Familie hatte im Burgenland in der letzten Jagdperiode eine Eigenjagd mit 150 Hektar, die für die neue Periode
    angemeldet und festgestellt ist. Behalten Sie sie, obwohl heute 300 Hektar nötig sind?
    **Antwort:** Ja, wenn die Fläche zusammenhängt, sich für die Jagd eignet und nicht wesentlich verkauft wurde. Eine früher anerkannte
    Eigenjagd bleibt ab 115 Hektar erhalten. -/
theorem frage_bgld_alte_eigenjagd :
    eigenjagd ⟨2026, 12, 25⟩ ⟨1500000, true, ja, true, nein, true, false⟩ = some ja ∧
    eigenjagd ⟨2026, 12, 25⟩ ⟨1500000, true, ja, false, nein, true, false⟩ = some nein := by decide

open BgldJagdG.Pacht in
/-- **Frage:** Sie wollen im Burgenland zu dritt 200 Hektar pachten. Ist eine Jagdgesellschaft mit drei Mitgliedern erlaubt?
    **Antwort:** Offen. Zwei Mitglieder sind sicher erlaubt und vier sicher nicht. Ob für das dritte ein nur angefangener weiterer Schritt
    von 115 Hektar reicht, sagt das Gesetz nicht. -/
theorem frage_bgld_drei_gesellschafter :
    gesellschaftsgroesse 2000000 3 = offen ∧ gesellschaftsgroesse 2000000 2 = ja ∧ gesellschaftsgroesse 2000000 4 = nein := by decide

/-! ## Steiermark -/

open StmkJagdG.Pacht in
/-- **Frage:** Sie haben erst seit vier Jahren eine Jagdkarte. Dürfen Sie in der Steiermark allein eine Gemeindejagd pachten?
    **Antwort:** Nein, allein nicht: Nötig sind fünf Jahre. Eine Jagdgesellschaft kann zugelassen werden, wenn mindestens die Hälfte der
    Mitglieder diesen Nachweis hat und alle eine gültige Jagdkarte haben. -/
theorem frage_stmk_paechter :
    personZulassbar true 4 false = false ∧ personZulassbar true 5 false = true ∧ gesellschaftZulassbar 4 2 true = some true ∧
    gesellschaftZulassbar 4 1 true = some false ∧ gesellschaftZulassbar 4 2 false = some false := by decide

open StmkJagdG.Jagdgebiet in
/-- **Frage:** Ein Stück Gemeindejagd in der Steiermark mit 50 Hektar ist ringsum von Eigenjagden umschlossen. Ist das ein
    Jagdeinschluss?
    **Antwort:** Ja. Das Stück ist kleiner als 115 Hektar und ganz umschlossen. -/
theorem frage_stmk_einschluss :
    jagdeinschluss ⟨500000, true, false⟩ = true ∧ jagdeinschluss ⟨1150000, true, false⟩ = false ∧
    jagdeinschluss ⟨500000, false, false⟩ = false := by decide

/-! ## Tirol -/

open TirJagdG.Pacht in
/-- **Frage:** Ihr Jagdpächter in Tirol zahlt den Pachtzins seit dem 1. Juni 2026 trotz schriftlicher Mahnung nicht. Kann der
    Vertrag am 2. September 2026 aufgelöst werden?
    **Antwort:** Offen. Der Grund ist erfüllt, weil der Verzug länger als drei Monate dauert. Die Behörde muss aber nicht auflösen, und
    die Auflösung muss verhältnismäßig sein. -/
theorem frage_tirol_verzug :
    aufloesungsgrund ⟨2026, 9, 2⟩ { beispielRein with pachtzinsFaellig := some ⟨2026, 6, 1⟩ } = some ja ∧
    aufloesungMoeglich ⟨2026, 9, 2⟩ { beispielRein with pachtzinsFaellig := some ⟨2026, 6, 1⟩ } ja = some offen := by
  decide

open TirJagdG.Pacht in
/-- **Frage:** Sie sind zu fünft und wollen in Tirol auf 500 Hektar jagen. Dürfen alle fünf die Jagd ausüben?
    **Antwort:** Nein. Auf 500 Hektar dürfen höchstens vier Personen die Jagd ausüben. -/
theorem frage_tirol_fuenf_jaeger : hoechstzahlAusuebende ⟨2026, 12, 25⟩ 5000000 = some 4 := by decide

end AustrianLawLean.Fragen.Jagdpacht
