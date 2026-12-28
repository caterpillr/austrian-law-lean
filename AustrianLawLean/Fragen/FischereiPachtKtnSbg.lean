import AustrianLawLean.KtnFischG.Reviere
import AustrianLawLean.KtnFischG.Pacht
import AustrianLawLean.KtnFischG.Bewirtschaftung
import AustrianLawLean.SbgFischG.Pacht
import AustrianLawLean.SbgFischG.Bewirtschaftung
import AustrianLawLean.SbgFischG.Verbote

/-!
# Fragen: Fischereirevier, Pacht und Bewirtschaftung in Kärnten und Salzburg

Beispielfragen an die Module `KtnFischG.Reviere`, `KtnFischG.Pacht`, `KtnFischG.Bewirtschaftung`, `SbgFischG.Pacht`,
`SbgFischG.Bewirtschaftung` und `SbgFischG.Verbote`. Die Antworten gelten im Modell (siehe Dateiköpfe der Module), Stand
27. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FischereiPachtKtnSbg

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Kärnten: Revier und Pacht -/

open AustrianLawLean.KtnFischG.Reviere in
/-- **Frage:** Zwei Geschwister halten gemeinsam das einzige Fischereirecht an einem durchgehenden Kärntner Bach, der auch sonst alle Voraussetzungen erfüllt. Kann er ein Eigenrevier sein?
**Antwort:** Ja. Verlangt ist nur ein Fischereirecht, auch wenn es mehreren Personen zusteht. -/
theorem frage_ktn_eigenrevier_zwei_personen : eigenrevierA musterGewaesser 1 2 = ja := by decide

open AustrianLawLean.KtnFischG.Pacht in
/-- **Frage:** Sie wollen ein Kärntner Fischereirevier pachten und haben seit 2. März 2023 ununterbrochen eine Jahresfischerkarte, früher keine. Am 1. März 2026 wollen Sie pachten. Genügt das?
**Antwort:** Nein. Es braucht mindestens drei Jahre ununterbrochen. -/
theorem frage_ktn_pacht_drei_jahre : geeignet musterPaechter ⟨2026, 3, 1⟩ = some false := by decide +kernel

open AustrianLawLean.KtnFischG.Pacht in
/-- **Frage:** Ein Pachtvertrag soll in Kärnten vom 1. Jänner 2026 bis 31. Dezember 2030 laufen. Ist das lange genug?
**Antwort:** Ja. Das sind genau fünf Jahre, die Mindestdauer. -/
theorem frage_ktn_pachtdauer : pachtdauerGenuegt ⟨2026, 1, 1⟩ (some ⟨2030, 12, 31⟩) = some ja := by decide +kernel

open AustrianLawLean.KtnFischG.Pacht in
/-- **Frage:** Sie haben in Kärnten am 2. März 2026 einen Pachtvertrag angezeigt. Am 3. Juni will die Behörde feststellen, dass er nichtig ist. Kann sie das noch?
**Antwort:** Offen. Die Behörde hat in Kärnten drei Monate ab der Anzeige. Ob sie danach noch darf, sagt das Gesetz nicht. -/
theorem frage_ktn_nichtigkeit_nach_fristablauf : feststellungNochMoeglich ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some offen := by
  decide +kernel

/-! ## Kärnten: Besatz und Beiträge -/

open AustrianLawLean.KtnFischG.Bewirtschaftung in
/-- **Frage:** Im Kärntner Gesetz steht ein Mindest-Revierbeitrag von 15 Euro. Ihr Beitrag wird 2026 erstmals festgesetzt, und die Berechnung ergibt 15 Euro. Zahlen Sie so wenig?
**Antwort:** Nein, es sind 22 Euro. Eine Verordnung hat den Mindestbeitrag ab 2026 neu festgesetzt. -/
theorem frage_ktn_mindestbeitrag : revierbeitragCent 2026 1500 = some 2200 := by decide

open AustrianLawLean.KtnFischG.Bewirtschaftung in
/-- **Frage:** Sie sind Fischereiausübungsberechtigter. Dürfen Sie in Kärnten in einen 12 Hektar großen künstlichen Speichersee mit Zustimmung des Fischereiberechtigten fangfähige Fische setzen?
**Antwort:** Ja, eine Genehmigung brauchen Sie nicht, weil der See größer als 10 Hektar ist. Die Fische müssen aber von standortgerechten Arten desselben Einzugsgebietes stammen und dem ursprünglichen Fischbestand im Revier genetisch entsprechen, Sie müssen den Besatz vorher schriftlich mitteilen, und ein Bescheid kann ihn beschränken. -/
theorem frage_ktn_speichersee : fangfaehigeFischeOhneGenehmigung true false 1200 true = true := by decide

open AustrianLawLean.KtnFischG.Bewirtschaftung in
/-- **Frage:** Nach einer eintägigen Überschwemmung in Kärnten liegen Fische auf Ihrem Feld. Das Wasser ist seit neun Tagen abgelaufen und der Fischereiausübungsberechtigte hat nichts getan. Dürfen Sie sie jetzt fangen?
**Antwort:** Ja. Nach einer Woche dürfen Sie als Eigentümer die Fische nehmen. -/
theorem frage_ktn_ueberflutung :
    grundeigentuemerDuerfenFangen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ none ⟨2026, 6, 10⟩ nein = some ja := by decide +kernel

open AustrianLawLean.KtnFischG.Bewirtschaftung in
/-- **Frage:** Ein Kraftwerksbetreiber in Kärnten verständigt vor einer geplanten Stauraumspülung so spät, dass die Fische nicht mehr geborgen werden können. Ist das strafbar?
**Antwort:** Ja. Zu spät steht dem Unterlassen gleich (VwGH, ECLI:AT:VWGH:2024:RA2023030014.L01); auf einen Schaden kommt es nicht an. -/
theorem frage_ktn_spuelung_zu_spaet : uebertretung46 false false true nein nein = ja := by decide

/-! ## Salzburg: Pacht und Bewirtschaftung -/

open AustrianLawLean.SbgFischG.Pacht in
/-- **Frage:** Sie sind volljährig und entscheidungsfähig, haben aber keine Bewirtschaftereignung. Können Sie in Salzburg ein Fischereirecht pachten?
**Antwort:** Ja, wenn ein Bewirtschafter bestellt wird. -/
theorem frage_sbg_pacht_ohne_eignung : verpachtbar (.natuerlich true true false true) true = true := by decide

open AustrianLawLean.SbgFischG.Pacht in
/-- **Frage:** Ein Salzburger Pachtvertrag läuft vom 1. Juni 2026 bis 31. Mai 2035, also neun Jahre. Erfüllt er die Mindestdauer?
**Antwort:** Offen. Verlangt sind neun Kalenderjahre, der Vertrag erfasst aber nur acht volle. -/
theorem frage_sbg_neun_jahre : dauerGenuegt ⟨2026, 6, 1⟩ ⟨2035, 5, 31⟩ true = some offen := by decide

open AustrianLawLean.SbgFischG.Pacht in
/-- **Frage:** Ein Pächter, der einen Bewirtschafter hat, hat am 1. Juni 2026 keine Salzburger Jahresfischerkarte. Kann der Verband den Vertrag deswegen auflösen?
**Antwort:** Offen. Die Karte muss bis 30. April vorliegen; ob das auch für einen Pächter mit Bewirtschafter gilt, der ohne
Karte pachten darf, sagt der Text nicht klar. -/
theorem frage_sbg_keine_karte :
    karteFehlt none 2026 ⟨2026, 6, 1⟩ = some ja ∧ aufloesungMoeglich .keineKarte true true nein = offen := by
  decide +kernel

open AustrianLawLean.SbgFischG.Bewirtschaftung in
/-- **Frage:** Sie haben eine Salzburger Jahresfischerkarte und geben Ihr Fangverzeichnis für 2026 erst am 1. März 2027 ab. Reicht das?
**Antwort:** Nein. Die Frist endet Ende Jänner. -/
theorem frage_sbg_fangverzeichnis : fangverzeichnisRechtzeitig 2026 ⟨2027, 3, 1⟩ = some nein := by decide +kernel

open AustrianLawLean.SbgFischG.Bewirtschaftung in
/-- **Frage:** Darf man in Salzburg einen Bergsee in 2 100 Metern Höhe befischen, für den 2003 kein Fischereirecht eingetragen war?
**Antwort:** Nein, außer die Landesregierung bewilligt es. -/
theorem frage_sbg_bergsee :
    nutzungOberhalbZulaessig true 2100 false false = false ∧ nutzungOberhalbZulaessig true 2100 false true = true := by decide

open AustrianLawLean.SbgFischG.Verbote in
/-- **Frage:** Dürfen Sie in Salzburg einen lebenden Flusskrebs als Köder verwenden?
**Antwort:** Nein. Zehnfußkrebse, etwa Flusskrebse, sind als Köder immer verboten, lebend oder tot. -/
theorem frage_sbg_krebs_koeder : nichtWeidgerecht .decapodenAlsKoeder ja true = ja := rfl

open AustrianLawLean.SbgFischG.Verbote in
/-- **Frage:** Ein Bewirtschafter in Salzburg beantragt eine Bewilligung zur Elektrobefischung für sein eigenes Wasser. Muss er eine Zustimmung nachweisen?
**Antwort:** Nein. Ist der Bewirtschafter selbst Antragsteller, ist kein Nachweis nötig. -/
theorem frage_sbg_elektro_eigen : zustimmungNoetig true false = false := rfl

end AustrianLawLean.Fragen.FischereiPachtKtnSbg
