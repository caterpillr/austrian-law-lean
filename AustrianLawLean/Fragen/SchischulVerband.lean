import AustrianLawLean.TSchischG.Ausflugsverkehr
import AustrianLawLean.TSchischG.Fortbildung
import AustrianLawLean.TSchischG.Verband
import AustrianLawLean.TSchischG.Disziplin
import AustrianLawLean.TSchischG.Aufsicht

/-!
# Fragen: Gastschilehrer, Fortbildung und Schilehrerverband in Tirol

Beispielfragen an die Module `TSchischG/Ausflugsverkehr.lean`, `TSchischG/Fortbildung.lean`, `TSchischG/Verband.lean`,
`TSchischG/Disziplin.lean` und `TSchischG/Aufsicht.lean`. Die Antworten gelten im Modell (siehe die Dateiköpfe, besonders die als Lesart
markierten Rechnungen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchischulVerband

open TSchischG.Ausflugsverkehr in
/-- **Frage:** Eine Schischule aus Deutschland kommt mit ihren Gästen für ein Wochenende nach Tirol. Ihre Haftpflichtversicherung deckt Tirol, aber
    nur den Betrieb, nicht die Lehrkräfte. Ist das zulässig? **Antwort:** Nein. Beim Ausflugsverkehr einer Schischule muss die Versicherung auch
    die eingesetzten Lehrkräfte umfassen (§ 4a Abs 1 lit b TSchischG), gleich wie die übrigen Voraussetzungen ausgehen. -/
theorem frage_versicherung_ohne_lehrkraefte (e : Einsatz) (hs : e.alsSchischule = true) (hl : e.haftpflichtMitLehrkraeften = false) :
    e.zulaessig = .nein := by
  unfold Einsatz.zulaessig Einsatz.versichert
  rw [hs, hl]
  simp only [Bool.not_true, Bool.false_or, Bool.and_false, Bool.false_and]
  cases e.voruebergehendUndGelegentlich <;> cases e.vorpraxisErfuellt <;> cases e.fachlichBefaehigt <;> cases e.deutschAusreichend <;> rfl

open TSchischG.Ausflugsverkehr in
example : ({ musterEinsatz with haftpflichtMitLehrkraeften := false }).zulaessig = .nein := frage_versicherung_ohne_lehrkraefte _ rfl rfl

open TSchischG.Ausflugsverkehr in
/-- **Frage:** Meine Schischule hat ihren Sitz außerhalb Tirols. Ich will mit einer Gruppe am 9. Jänner 2027 erstmals in Tirol unterrichten. Reicht es, wenn die Meldung am 19. Dezember 2026 beim
    Tiroler Schilehrerverband einlangt? **Antwort:** Offen. Drei Wochen vorher ist Samstag, der 19. Dezember 2026; ob eine zurückgerechnete
    Frist dann schon am Freitag davor endet, sagt das Gesetz nicht (§ 4a Abs 4). Am 18. Dezember wäre es sicher rechtzeitig, am
    20. Dezember sicher zu spät. -/
theorem frage_meldung_vor_wochenende :
    meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2026, 12, 19⟩ = .offen ∧ meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2026, 12, 18⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2026, 12, 20⟩ = .nein := by decide +kernel

open TSchischG.Ausflugsverkehr in
/-- **Frage:** Meine Schischule hat ihren Sitz außerhalb Tirols und ich habe am 15. Jänner 2027 Gäste in Tirol unterrichtet. Muss die Jahresmeldung über Gemeinden, Zeiten und Gruppen bis 31. Mai 2027
    erstattet sein? **Antwort:** Ja. Der Bericht erfasst die Zeit vom 1. Mai 2026 bis 30. April 2027 (§ 4b Abs 2). Eine Tätigkeit am 1. Mai 2027
    gehört in den Bericht bis 31. Mai 2028. -/
theorem frage_jahresmeldung :
    berichtsFrist ⟨2027, 1, 15⟩ = ⟨2027, 5, 31⟩ ∧ berichtsFrist ⟨2027, 5, 1⟩ = ⟨2028, 5, 31⟩ := by decide +kernel

open TSchischG.Ausflugsverkehr in
/-- **Frage:** Ich habe nur eine Ausbildung unter Diplomniveau und komme als Gast nach Tirol. Darf ich allein, ohne einen qualifizierten Kollegen vor
    Ort, unterrichten? **Antwort:** Nein. Ohne die Kenntnisse einer Ausbildung auf Diplomniveau ist die Tätigkeit nur zulässig, wenn ein so
    qualifizierter Schilehrer vor Ort ist und die Aufsicht wahrnimmt (§ 4b Abs 4). -/
theorem frage_ohne_diplom_allein :
    ({ diplomniveau := .nein, qualifizierterVorOrt := false, aufsichtWahrgenommen := false } : Lehrkraft).darfAusueben = .nein := by decide

open TSchischG.Fortbildung in
/-- **Frage:** Ich leite eine Schischule in Tirol und war zuletzt am 20. November 2023 bei der Fortbildung. Bin ich im Jänner 2027 noch rechtzeitig?
    **Antwort:** Nein, wenn keine Verhinderung nach § 40 Abs 3 vorlag. Schischulinhaber müssen alle drei Jahre teilnehmen (§ 40 Abs 2); Ende November 2026 war der dritte Jahrestag, bis
    Ende 2026 ist die Zählweise offen, 2027 ist auch nach Kalenderjahren zu spät. -/
theorem frage_inhaber_fortbildung :
    eingehalten 3 ⟨2023, 11, 20⟩ ⟨2027, 1, 15⟩ = .nein ∧ eingehalten 3 ⟨2023, 11, 20⟩ ⟨2026, 12, 15⟩ = .offen := by decide +kernel

open TSchischG.Fortbildung in
/-- **Frage:** Ich bin in Tirol Diplomschilehrerin, unterrichte aber nicht mehr. Muss ich an der Fortbildung teilnehmen? **Antwort:** Nein. Die Pflicht zur
    Teilnahme alle fünf Jahre trifft die geprüften Lehrkräfte, „die eine Tätigkeit als Lehrkraft ausüben“ (§ 40 Abs 2); berechtigt zur
    Teilnahme bleiben Sie. -/
theorem frage_nicht_taetig :
    pflicht .gepruefteLehrkraft false = none ∧ berechtigt .gepruefteLehrkraft = some true := by decide

open TSchischG.Verband in
/-- **Frage:** Der Landesausschuss des Tiroler Schilehrerverbandes soll in einem dringenden Fall im Umlaufweg beschließen. Von den neun übrigen Mitgliedern schreiben drei Ja,
    eines Nein, fünf antworten nicht. Ist der Beschluss gefasst? **Antwort:** Nein. Eine nicht fristgerechte Stimmabgabe gilt als Ablehnung
    (§ 45 Abs 6); es stehen drei Ja gegen sechs. In einer Sitzung, in der die fünf sich enthalten, wäre derselbe Antrag angenommen
    (§ 45 Abs 5). -/
theorem frage_umlauf :
    angenommenImUmlauf true 9 ⟨3, 1, 0⟩ = some false ∧ angenommen ⟨3, 1, 5⟩ = true := by decide

open TSchischG.Verband in
/-- **Frage:** Mein festgesetzter Mitgliedsbeitrag beim Tiroler Schilehrerverband ist 120 Euro, ich habe aber mit dem Schiunterricht nur 1.000 Euro netto verdient. Muss ich 120 Euro
    zahlen? **Antwort:** Nein. Der Beitrag ist auf 5 v. H. des Jahresnettoeinkommens aus der Tätigkeit begrenzt (§ 41 Abs 7), hier 50 Euro. -/
theorem frage_beitragsdeckel :
    beitragCent .ordentlich 12000 100000 = some 5000 := by decide

open TSchischG.Disziplin in
/-- **Frage:** Ein Mitglied des Tiroler Schilehrerverbandes hat am 3. März 2025 seine Pflichten gegenüber dem Verband verletzt. Kann der Disziplinarausschuss noch am 4. März 2028
    eine Geldstrafe verhängen? **Antwort:** Nein. Wenn seit der Begehung der Tat mehr als drei Jahre verstrichen sind, darf keine Disziplinarstrafe
    mehr verhängt werden (§ 50 Abs 9); auch eine schon verhängte darf nicht mehr vollstreckt werden. -/
theorem frage_disziplinar_verjaehrung :
    musterVerfahren.strafeVerhaengbar (.geldstrafe 50000) ⟨2028, 3, 4⟩ = .nein ∧ vollstreckbar ⟨2025, 3, 3⟩ ⟨2028, 3, 4⟩ = false := by
  decide +kernel

open TSchischG.Disziplin in
/-- **Frage:** Kann der Ausschluss aus dem Tiroler Schilehrerverband für acht Jahre ausgesprochen werden? **Antwort:** Nein. Er kann befristet bis zu fünf Jahren oder
    auf Dauer verhängt werden (§ 50 Abs 7). -/
theorem frage_ausschluss_acht_jahre :
    Strafe.zulaessig (.ausschlussBefristet 96) = false ∧ Strafe.zulaessig .ausschlussDauernd = true := by decide

open TSchischG.Aufsicht in
/-- **Frage:** Ich habe bis 4. Jänner 2026 eine Schischule in Tirol geführt. Kann ich am 3. Jänner 2027 zum Aufsichtsorgan bestellt werden? **Antwort:** Nein.
    Wer in dem der Bestellung unmittelbar vorangegangenen Jahr eine Schischulbewilligung besessen hat, darf nicht bestellt werden
    (§ 52 Abs 1 lit d). Am 5. Jänner 2027 ist es offen: Ob ‚das Jahr davor‘ das Kalenderjahr 2026 oder die zwölf Monate
    davor meint, sagt das Gesetz nicht. Ab 2028 ist es möglich. -/
theorem frage_aufsichtsorgan_karenz :
    ({ musterBewerber with bewilligungBis := some ⟨2026, 1, 4⟩ }).bestellbar ⟨2027, 1, 3⟩ = .nein ∧
    ({ musterBewerber with bewilligungBis := some ⟨2026, 1, 4⟩ }).bestellbar ⟨2027, 1, 5⟩ = .offen ∧
    ({ musterBewerber with bewilligungBis := some ⟨2026, 1, 4⟩ }).bestellbar ⟨2028, 1, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.Fragen.SchischulVerband
