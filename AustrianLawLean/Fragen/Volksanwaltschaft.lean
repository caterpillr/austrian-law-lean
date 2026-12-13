import AustrianLawLean.VolksAG.Beschwerde
import AustrianLawLean.VolksAG.Kollegium
import AustrianLawLean.VolksAG.Kommissionen

/-!
# Fragen: Volksanwaltschaft

Beispielfragen an die Module zum Volksanwaltschaftsgesetz 1982 und zu Art 148a und 148g B-VG (`VolksAG/Beschwerde.lean`,
`VolksAG/Kollegium.lean`, `VolksAG/Kommissionen.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Volksanwaltschaft

/-! ## Beschwerde an die Volksanwaltschaft -/

open VolksAG.Beschwerde in
/-- **Frage:** Ein Bescheid einer Bundesbehörde hat mich benachteiligt, aber die Frist für ein Rechtsmittel ist abgelaufen. Muss mich die
    Volksanwaltschaft anhören, wenn ich mich beschwere?
    **Antwort:** Ja: Wer von dem behaupteten Missstand betroffen ist und kein Rechtsmittel „mehr“ hat, dessen Beschwerde ist zu prüfen
    (Art 148a Abs 1 B-VG). Angenommen: Sie sind betroffen, die Behörde gehört zur Verwaltung des Bundes, und es gibt kein weiteres
    ordentliches Rechtsmittel. Das Ergebnis der Prüfung ist Ihnen mitzuteilen; ein Anspruch auf ein bestimmtes Ergebnis folgt daraus nicht. -/
theorem frage_frist_abgelaufen :
    pruefen ⟨.bundesHoheitlich, true, false⟩ = .mussGeprueftWerden := by
  decide

open VolksAG.Beschwerde in
/-- **Frage:** Gegen den Bescheid kann ich noch Beschwerde erheben. Kann ich trotzdem schon zur Volksanwaltschaft gehen?
    **Antwort:** Beschweren können Sie sich, einen Anspruch auf Prüfung haben Sie nach dem Modell aber nicht, solange Ihnen ein Rechtsmittel
    zur Verfügung steht („soweit ihm ein Rechtsmittel nicht oder nicht mehr zur Verfügung steht“). Die Volksanwaltschaft darf einen
    vermuteten Missstand in der Bundesverwaltung allerdings von Amts wegen prüfen (Art 148a Abs 2 B-VG). Lesart: Rechtsmittel meint das
    ordentliche Rechtsmittel gegen die Maßnahme. -/
theorem frage_rechtsmittel_offen :
    pruefen ⟨.bundesHoheitlich, true, true⟩ = .keinePflichtRechtsmittel ∧
    vonAmtsWegenPruefbar .bundesHoheitlich = some true := by
  decide

open VolksAG.Beschwerde in
/-- **Frage:** Das Gericht entscheidet in meinem Verfahren seit Monaten nicht. Kann ich mich bei der Volksanwaltschaft beschweren, obwohl
    ich einen Fristsetzungsantrag stellen könnte?
    **Antwort:** Ja: Bei behaupteter Säumnis eines Gerichts genügt, dass Sie betroffen sind; ein offenes Rechtsmittel steht nicht
    entgegen (Art 148a Abs 4 B-VG: „Unbeschadet des Abs. 1“). Angenommen: Das Verfahren betrifft Sie. -/
theorem frage_gericht_saeumig :
    pruefen ⟨.gerichtssaeumnis, true, true⟩ = .mussGeprueftWerden := by
  decide

open VolksAG.Beschwerde in
/-- **Frage:** Ich habe Probleme mit einem Tabakfachgeschäft, das eine staatliche Konzession hat. Kann ich mich bei der Volksanwaltschaft
    beschweren?
    **Antwort:** Nein, nach dem Modell nicht: Die Tätigkeit eines vom Bund verschiedenen Rechtsträgers gehört nicht zur „Verwaltung des
    Bundes“ (VfGH KV1/91, zu den Monopolkonzessionären). Das Aufsichtsrecht des Bundes über die Konzessionäre bleibt Bundesverwaltung;
    die Einordnung Ihres Falls trifft der Aufrufer, das Modell nicht. -/
theorem frage_konzessionaer :
    pruefen ⟨.andererRechtstraeger, true, false⟩ = .nichtZustaendigAndererRechtstraeger := by
  decide

/-! ## Das Kollegium -/

open VolksAG.Kollegium in
/-- **Frage:** Zwei der drei Volksanwälte stimmen für einen Beschluss, einer ist dagegen. Gilt er?
    **Antwort:** Ja, wenn alle drei an der Beschlussfassung teilnehmen und keine Einstimmigkeitsvorgabe der Geschäftsordnung gilt
    (§ 1 Abs 1 VAG: Anwesenheit aller, Stimmenmehrheit, keine Stimmenthaltung). Fehlt eine Stimme, kommt kein Beschluss zustande. -/
theorem frage_zwei_zu_eins :
    beschluss [.ja, .ja, .nein] false = .angenommen ∧
    beschluss [.ja, .ja] false = .nichtBeschlussfaehig := by
  decide

open VolksAG.Kollegium in
/-- **Frage:** Wie oft hat jedes der drei Mitglieder in der sechsjährigen Funktionsperiode den Vorsitz?
    **Antwort:** Genau zweimal (Art 148g Abs 1 und 3 B-VG: sechs Jahre, jährlicher Wechsel in der Reihenfolge der Mandatsstärke). Lesart:
    Der Wechsel beginnt mit dem Beginn der Funktionsperiode; wer im ersten Jahr beginnt, sagt der Wortlaut nicht. -/
theorem frage_vorsitz :
    ∀ start < mitgliederzahl, ∀ m < mitgliederzahl,
      ((List.range funktionsperiodeJahre).filter (fun j => vorsitz start j == m)).length = 2 :=
  jedes_mitglied_zweimal_vorsitz

open VolksAG.Kommissionen in
/-- **Frage:** Der Menschenrechtsbeirat tagt mit dem Vorsitzenden und sechs weiteren Mitgliedern. Kann er Beschlüsse fassen?
    **Antwort:** Nein, es braucht neben dem Vorsitz oder dem Stellvertreter mindestens sieben weitere Mitglieder oder Ersatzmitglieder
    (§ 16 Abs 1 VAG); mit sieben weiteren ist er beschlussfähig. -/
theorem frage_beirat :
    beirat_beschlussfaehig true 6 = false ∧ beirat_beschlussfaehig true 7 = true := by
  decide

end AustrianLawLean.Fragen.Volksanwaltschaft
