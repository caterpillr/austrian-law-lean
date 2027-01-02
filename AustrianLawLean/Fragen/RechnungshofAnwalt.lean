import AustrianLawLean.TirLRHG.Zustaendigkeit
import AustrianLawLean.TirLRHG.Berichte
import AustrianLawLean.TirLRHG.Direktor
import AustrianLawLean.NOeVAZ.Beschwerde

/-!
# Fragen: Landesrechnungshof Tirol und Volksanwaltschaft Niederösterreich

Beispielfragen an `TirLRHG/Zustaendigkeit.lean`, `TirLRHG/Berichte.lean`, `TirLRHG/Direktor.lean` und `NOeVAZ/Beschwerde.lean`.
Die Antworten gelten im Modell, mit den Lesarten aus dem Dateikopf der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RechnungshofAnwalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Tirol: Landesrechnungshof -/

open AustrianLawLean.TirLRHG in
/-- **Frage:** Darf der Landesrechnungshof Tirol die Gebarung einer Gemeinde mit 9.000 Einwohnern prüfen?
    **Antwort:** Ja (§ 1 Abs 1 lit c Landesrechnungshofgesetz, Gemeinden mit weniger als 10.000 Einwohnern; Fassung ab 24. Mai 2013). -/
theorem frage_tirLRH_gemeinde_9000 : gemeindePruefbarAm ⟨2025, 1, 1⟩ 9000 = .ja := by
  decide

open AustrianLawLean.TirLRHG in
/-- **Frage:** Kann in Tirol ein Viertel der Abgeordneten des Landtages eine Sonderprüfung verlangen, wenn die Abgeordneten aus Wählergruppen
    stammen, die nicht in der Landesregierung sitzen, und das Verlangen schon zwei Mal in diesem Jahr gestellt wurde?
    **Antwort:** Nein, im dritten Verlangen dieser Art im Kalenderjahr nicht mehr (§ 3 Abs 3 lit d: höchstens zweimal im Jahr). Die Zahl 36 ist ein Rechenbeispiel. -/
theorem frage_tirLRH_viertel_dritte_mal : verlangenWirksam 36 (.viertel 9 2) = false := by
  decide

open AustrianLawLean.TirLRHG.Berichte in
/-- **Frage:** Ist in Tirol der Bericht über die Prüfung einer Gemeinde mit 9.000 Einwohnern aus dem Jahr 2025 rechtzeitig, wenn er am 31. Dezember 2025
    dem Gemeinderat und der Landesregierung vorliegt?
    **Antwort:** Ja, der Bericht ist spätestens bis 31. Dezember des Jahres der Prüfung dem Gemeinderat und der Landesregierung vorzulegen
    (§ 7 Abs 4 Landesrechnungshofgesetz). Ein Eingang am 1. Jänner 2026 wäre eine Frage der Verschiebung des Fristendes, die das Modell offen lässt. -/
theorem frage_tirLRH_bericht_jahresende : gemeindeBerichtRechtzeitig 2025 ⟨2025, 12, 31⟩ = .ja := by
  decide

open AustrianLawLean.TirLRHG.Direktor in
/-- **Frage:** Ist der Direktor des Landesrechnungshofes Tirol am 1. Juni 2025 noch im Amt, wenn er am 10. Mai 1960 geboren ist?
    **Antwort:** Nein, er ist nicht mehr im Amt: die Funktion endete mit dem Ablauf des Monats Mai 2025, in dem er 65 Jahre alt wurde
    (§ 9 Abs 7 lit d Landesrechnungshofgesetz Tirol, Fassung ab 25. März 2023). Das gilt nur für diesen Grund. -/
theorem frage_tirLRH_direktor_alter : ausAltersGrund ⟨1960, 5, 10⟩ ⟨2025, 6, 1⟩ = .ja := by
  decide

/-! ## Niederösterreich: Volksanwaltschaft -/

open AustrianLawLean.NOeVAZ in
/-- **Frage:** Kann ich mich bei der Volksanwaltschaft über eine Entscheidung der Landesverwaltung in Niederösterreich beschweren,
    wenn gegen diese Entscheidung noch eine Berufung offen steht?
    **Antwort:** Nein, soweit für diesen Mißstand noch ein Rechtsmittel zur Verfügung steht (§ 2 Abs 1: „soweit ihm ein Rechtsmittel nicht oder nicht mehr
    zur Verfügung steht“). Die Beschwerde ist zulässig, sobald das Rechtsmittel weggefallen ist und Sie betroffen sind. -/
theorem frage_noeVAZ_rechtsmittel_offen : beschwerdeZulaessig true true true = .nein := by
  rfl

open AustrianLawLean.NOeVAZ in
/-- **Frage:** Muss in Niederösterreich die Landesregierung auf eine Empfehlung der Volksanwaltschaft antworten, die am 1. März 2024 zugegangen ist, und ist die Antwort am 26. April 2024 rechtzeitig?
    **Antwort:** Ja, sie muss binnen acht Wochen entweder folgen und mitteilen oder schriftlich begründen, warum nicht (§ 3 Abs 1). Nach der Lesart,
    dass die Frist am Tag nach dem Zugang beginnt, ist eine Antwort am 26. April 2024 rechtzeitig. -/
theorem frage_noeVAZ_antwort_frist : antwortRechtzeitig ⟨2024, 3, 1⟩ ⟨2024, 4, 26⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.RechnungshofAnwalt
