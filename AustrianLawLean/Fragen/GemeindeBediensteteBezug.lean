import AustrianLawLean.SbgGVBG.Entgeltfortzahlung
import AustrianLawLean.SbgGVBG.Urlaub
import AustrianLawLean.SbgGVBG.Ende
import AustrianLawLean.StmkGVBG.Entgeltfortzahlung
import AustrianLawLean.StmkGVBG.Urlaub
import AustrianLawLean.StmkGVBG.Ende

/-!
# Fragen: Krankheit, Urlaub und Abfertigung bei Salzburger und steirischen Gemeinde-Vertragsbediensteten

Beispielfragen an die Module zu Entgeltfortzahlung, Urlaub und Ende des Dienstverhältnisses. Die Antworten gelten im Modell
(siehe Dateikopf der Module) und für die dort genannten Fassungen; die steirischen nicht für Städte mit eigenem Statut
(§ 1 Abs 1 GVBG). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeBediensteteBezug

/-! ## Krankheit -/

open AustrianLawLean.StmkGVBG.Entgeltfortzahlung in
/-- **Frage:** Eine Vertragsbedienstete einer steirischen Gemeinde arbeitet seit sieben Jahren dort und wird im Jänner 2027
ohne eigenes Verschulden krank. Bekommt sie sechs Monate lang das volle Monatsentgelt?
    **Antwort:** Nein, drei Monate (§ 24 Abs 1 GVBG, Dauer ab fünf und unter zehn Jahren). Danach gibt es nach Abs 2 für die
    gleichen Zeiträume einen Zuschuss von 49 vom Hundert. -/
theorem frage_stmk_krankheit_sieben_jahre :
    fortzahlung ⟨2027, 1, 11⟩ .krankheit 2500 84 .nein ⟨false, 0, 0⟩ false = some (.bis (.monate 3) 2 none) := by
  decide

open AustrianLawLean.SbgGVBG.Entgeltfortzahlung in
/-- **Frage:** Ein Vertragsbediensteter einer Salzburger Gemeinde wird zehn Tage nach Dienstantritt krank. Behält er sein
Monatsentgelt?
    **Antwort:** Nein. Bei Krankheit besteht der Anspruch „frühestens 14 Tage nach Dienstantritt“ (§ 113 Abs 1 Gem-VBG); bei
    einem Unfall wäre es anders. -/
theorem frage_sbg_krank_nach_zehn_tagen :
    anspruch ⟨2027, 3, 11⟩ .krankheit 10 0 .nein = some .keiner ∧
    anspruch ⟨2027, 3, 11⟩ .unfall 10 0 .nein = some (.kalendertage 42) := by
  decide

open AustrianLawLean.SbgGVBG.Entgeltfortzahlung in
/-- **Frage:** Ein Salzburger Vertragsbediensteter wird erst am 300. Tag der Dienstverhinderung vom bevorstehenden Ende
verständigt. Endet das Dienstverhältnis mit dem 365. Tag?
    **Antwort:** Nein. Bei später Verständigung müssen nach der Zustellung mindestens weitere 95 Verhinderungstage vergangen
    sein, also frühestens mit dem 395. Tag (§ 113 Abs 9). -/
theorem frage_sbg_spaete_verstaendigung : endeTag (some 300) false = some 395 := by decide

/-! ## Urlaub -/

open AustrianLawLean.StmkGVBG.Urlaub in
/-- **Frage:** Eine steirische Gemeindebedienstete wird am 1. Juli 2028 43 Jahre alt. Hat sie schon 2028 240 Stunden Urlaub?
    **Antwort:** Nein, erst ab 2029; 2028 sind es 200 Stunden (§ 26 Abs 2 GVBG). -/
theorem frage_stmk_urlaub_geburtstag_juli : jahresausmass 2028 ⟨1985, 7, 1⟩ 0 = some 200 ∧
    jahresausmass 2029 ⟨1985, 7, 1⟩ 0 = some 240 := by decide

open AustrianLawLean.SbgGVBG.Urlaub in
/-- **Frage:** Eine Salzburger Gemeindebedienstete hat ihren Urlaub aus 2026 bis Ende 2027 nicht verbraucht; die Gemeinde hat
sie nie dazu aufgefordert. Ist er im Jänner 2028 verfallen?
    **Antwort:** Nein. „Der Verfall tritt nicht ein“, wenn der Dienstgeber nicht rechtzeitig und nachweislich auf die
    Inanspruchnahme hingewirkt hat (§ 43 Abs 5 Gem-VBG). -/
theorem frage_sbg_kein_verfall_ohne_hinweis :
    verfallen ⟨2028, 1, 15⟩ 2026 false none none .nein = some .nein := by decide

open AustrianLawLean.StmkGVBG.Urlaub in
/-- **Frage:** Und in der Steiermark: Urlaub 2027, Ende 2028 nicht verbraucht, keine Aufklärung durch die Gemeinde. Ist er
2029 verfallen?
    **Antwort:** Offen für den Mindesturlaub von vier Wochen: Nach dem Wortlaut des § 26h GVBG ja, nach EuGH C-684/16 verfällt er
    ohne Aufklärung nicht. Der Urlaub darüber hinaus ist nach dem Wortlaut verfallen. -/
theorem frage_stmk_verfall_ohne_aufklaerung :
    verfallen 2027 false 0 true .nein ⟨2029, 1, 15⟩ = some .offen ∧
    verfallen 2027 false 0 false .nein ⟨2029, 1, 15⟩ = some .ja := by decide +kernel

/-! ## Ende des Dienstverhältnisses -/

open AustrianLawLean.StmkGVBG.Ende in
/-- **Frage:** Ein steirischer Vertragsbediensteter tritt ohne wichtigen Grund aus. Bekommt er für das laufende Jahr eine
Urlaubsersatzleistung?
    **Antwort:** Offen. § 27 Abs 3 GVBG sagt Nein, der EuGH (C-233/20) hält eine gleichlautende Regel des Urlaubsgesetzes für
    unionsrechtswidrig; der OGH gibt dort den Ersatz für den Mindesturlaub von vier Wochen (RS0133974). -/
theorem frage_stmk_austritt_urlaubsersatz :
    ersatzJahr ⟨2027, 6, 30⟩ (.austritt false) false 200 0 181 365 = some .unionsrechtOffen := by decide

open AustrianLawLean.SbgGVBG.Ende in
/-- **Frage:** Eine Salzburger Gemeindebedienstete, eingetreten 1998, bekommt ein Kind und kündigt drei Monate nach der
Geburt. Hat sie Anspruch auf Abfertigung?
    **Antwort:** Ja, wenn für dasselbe Kind noch keine Abfertigung in Anspruch genommen wurde, kein Anspruch des anderen
    Elternteils vorgeht und beim Ausscheiden kein weiteres Dienstverhältnis zu einer inländischen Gebietskörperschaft besteht
    (§ 120 Abs 4). Die Kündigung liegt innerhalb der sechs Monate nach der Geburt (§ 120 Abs 3 Z 2). -/
theorem frage_sbg_abfertigung_nach_geburt :
    innerhalbSechsMonate ⟨2027, 1, 10⟩ ⟨2027, 4, 10⟩ = .ja ∧
    abfertigungDemGrunde ⟨2027, 9, 30⟩ ⟨1998, 4, 1⟩ .kuendigungDienstnehmer .ja false = some .ja := by
  decide +kernel

open AustrianLawLean.SbgGVBG.Ende in
/-- **Frage:** Gibt es diese Abfertigung auch, wenn das Dienstverhältnis erst 2005 begonnen hat?
    **Antwort:** Nein, in der Regel nicht nach § 120: Ab 2003 begonnene Dienstverhältnisse fallen unter die Betriebliche
    Mitarbeitervorsorge (§ 120a). Anders, wenn das Dienstverhältnis unmittelbar an ein vor 2003 begonnenes
    Ausbildungsverhältnis zur Gemeinde angeschlossen hat (§ 120 Abs 1a). -/
theorem frage_sbg_abfertigung_ab_2003 :
    abfertigungDemGrunde ⟨2027, 9, 30⟩ ⟨2005, 4, 1⟩ .kuendigungDienstnehmer .ja false = none ∧
    abfertigungDemGrunde ⟨2027, 9, 30⟩ ⟨2005, 4, 1⟩ .kuendigungDienstnehmer .ja true = some .ja := by decide

open AustrianLawLean.StmkGVBG.Ende in
/-- **Frage:** Eine steirische Gemeinde kündigt nach zwölf Jahren. Sind das vier Monatsentgelte Abfertigung, wenn kein
Ausschlussgrund vorliegt?
    **Antwort:** Ja, bei wirksamer Kündigung das Vierfache (§ 38 Abs 4 GVBG, ab zehn und unter fünfzehn
    Jahren). -/
theorem frage_stmk_abfertigung_zwoelf_jahre :
    abfertigungDemGrunde ⟨2027, 6, 30⟩ (.kuendigungDienstgeber false) .nein false = some .ja ∧
    vielfaches 144 = some 4 := by decide

end AustrianLawLean.Fragen.GemeindeBediensteteBezug
