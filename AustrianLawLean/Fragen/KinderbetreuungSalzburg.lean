import AustrianLawLean.SbgKBBG.Bewilligung
import AustrianLawLean.SbgKBBG.Dienstzeit
import AustrianLawLean.SbgKBBG.Tageseltern

/-!
# Fragen: Kinderbetreuung in Salzburg (Genehmigung, Dienstzeit, Tagesmütter und Tagesväter)

Beispielfragen an die Module zum Salzburger Kinderbildungs- und -betreuungsgesetz 2019. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbetreuungSalzburg

open AustrianLawLean.Grundlagen

open AustrianLawLean.SbgKBBG.Bewilligung in
/-- **Frage:** Sie wollen in Salzburg am 1. September 2027 einen Kindergarten eröffnen. Reicht es, wenn Sie den Antrag auf Genehmigung am
    2. April 2027 stellen?
    **Antwort:** Nein. Sie müssen den Antrag spätestens fünf Monate vorher stellen (§ 9 Abs 1); nur bei dringendem Bedarf kann die
    Landesregierung davon absehen (§ 9 Abs 2). -/
theorem frage_antrag_fuenf_monate :
    antragGenehmigung ⟨2027, 4, 2⟩ ⟨2027, 9, 1⟩ ⟨2027, 4, 2⟩ .nein .nein = some .nein ∧
    antragGenehmigung ⟨2027, 4, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 4, 1⟩ .nein .nein = some .ja := by
  decide

open AustrianLawLean.SbgKBBG.Bewilligung in
/-- **Frage:** Sie führen in Salzburg einen Kindergarten mit einer Genehmigung aus 2026 oder später, der seit 15. März 2027 geschlossen, aber
    nicht aufgelassen ist. Können Sie ihn am 16. März 2032 ohne neuen Antrag wieder öffnen?
    **Antwort:** Nein. Nach mehr als fünf Jahren gilt er als aufgelassen (§ 11 Abs 2). Am 15. März 2032 wäre es noch ohne neuen Antrag
    gegangen (§ 11 Abs 1). -/
theorem frage_wiederaufnahme_nach_fuenf_jahren :
    wiederaufnahmeOhneAntrag ⟨2032, 3, 16⟩ musterEinstellung ⟨2032, 3, 16⟩ true = some .nein ∧
    wiederaufnahmeOhneAntrag ⟨2032, 3, 15⟩ musterEinstellung ⟨2032, 3, 15⟩ true = some .ja := by
  decide

open AustrianLawLean.SbgKBBG.Dienstzeit in
/-- **Frage:** Sie führen in Salzburg in Vollzeit eine öffentliche Kindergartengruppe mit nur 12 Plätzen. Stehen für die Gruppenführung
    wöchentlich mindestens 7 Stunden ohne Gruppenarbeit zu?
    **Antwort:** Ja. Im Kindergarten gelten die Werte der großen Gruppen, gleich wie viele Plätze die Gruppe hat (§ 32 Abs 2). Die Stunden
    stehen je Gruppe zu; der Rechtsträger teilt sie zu und kann ein Jahreskontingent festlegen (§ 32 Abs 3). -/
theorem frage_kindergarten_sieben_stunden :
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨true, 12⟩ .gruppenfuehrend 10000 0 = some (.genau 7) := by
  decide

open AustrianLawLean.SbgKBBG.Dienstzeit in
/-- **Frage:** Sie betreuen als Sonderpädagogin oder Sonderpädagoge mit 50 % in einem öffentlichen Kindergarten in Salzburg vier Kinder mit
    Entwicklungsbedarf. Steht fest, wie viele Stunden ohne Gruppenarbeit Sie haben?
    **Antwort:** Nein. Es sind vier bis sieben Stunden. Das Gesetz sagt nicht, ob der Zusatz für jedes Kind oder nur für die Kinder über drei
    gilt (§ 32 Abs 2a). -/
theorem frage_sonderpaedagogin_zusatz :
    gruppenarbeitsfrei ⟨2027, 1, 4⟩ true ⟨true, 20⟩ .sonderpaedagogisch 5000 4 = some (.zwischen 4 7) := by
  decide

open AustrianLawLean.SbgKBBG.Tageseltern in
/-- **Frage:** Dürfen Sie als Tagesmutter oder Tagesvater in Salzburg fünf Kinder betreuen, die alle noch nicht in die Schule gehen?
    **Antwort:** In der Regel nein. Bei nicht schulpflichtigen Kindern sind es höchstens vier (§ 42 Abs 1 Z 1). Ausnahmen gibt es durch
    den Bescheid, mittags (§ 42 Abs 2) und im Vertretungsfall (§ 42 Abs 3). -/
theorem frage_fuenf_kleine_kinder :
    zahlZulaessig ⟨5, 0, 0, false, false, 0, 0⟩ = .nein ∧ zahlZulaessig ⟨4, 0, 0, false, false, 0, 0⟩ = .ja := by
  decide

open AustrianLawLean.SbgKBBG.Tageseltern in
/-- **Frage:** Sie betreuen als Tagesvater oder Tagesmutter in Salzburg vier Tageskinder. Zählt Ihr eigenes fünfjähriges Kind bei der
    Höchstzahl mit?
    **Antwort:** Ja. Eigene Kinder unter 12 Jahren werden angerechnet (§ 42 Abs 1), damit sind es fünf. -/
theorem frage_eigenes_kind_zaehlt :
    zahlZulaessig ⟨4, 0, 1, false, false, 0, 0⟩ = .nein ∧ zahlZulaessig ⟨4, 0, 0, false, false, 0, 0⟩ = .ja := by
  decide

end AustrianLawLean.Fragen.KinderbetreuungSalzburg
