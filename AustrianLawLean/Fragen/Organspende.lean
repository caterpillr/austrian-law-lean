import AustrianLawLean.OTPG.Grundsaetze
import AustrianLawLean.OTPG.Verstorbene
import AustrianLawLean.OTPG.Lebendspende
import AustrianLawLean.OTPG.Strafbestimmungen

/-!
# Fragen: Organspende

Beispielfragen an die Module von AP 74. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Organspende

/-! ## Organe nach dem Tod -/

open OTPG.Verstorbene in
/-- **Frage:** Mein Vater (62) ist nach einem Unfall gestorben, der Tod wurde von einer unbeteiligten
    Ärztin festgestellt. Er hat nie widersprochen und ist nicht im Widerspruchsregister eingetragen,
    wir Angehörigen wollen aber keine Organspende. Dürfen ihm trotzdem Organe entnommen werden?
    **Antwort:** Nach dem Wortlaut des § 5 Abs 1 OTPG ja (keine modellierte Hürde): es zählt als Widerspruch nur die Erklärung der
    oder des Verstorbenen oder die des gesetzlichen Vertreters vor dem Tod; eine Ablehnung der
    Angehörigen nach dem Tod nennt das Gesetz nicht. Die Entnahmeeinheit muss vorher beim
    Widerspruchsregister anfragen (§ 7). Angenommen ist, dass die Entnahmeeinheit geeignet ist (Wertung
    `entnahmeeinheitGeeignet := .ja`); bleibt das offen, meldet das Modell `entnahmeeinheitOffen`. -/
theorem angehoerige_lehnen_ab :
    { todFestgestellt := true, registerAbgefragt := true, entnahmeeinheitGeeignet := .ja,
      widerspruch := { vonAngehoerigen := true } : Entnahme }.ergebnis = .zulaessig := by
  decide

open OTPG.Verstorbene in
/-- **Frage:** Wir haben unseren Sohn (15) schon vor Jahren im Widerspruchsregister eintragen lassen.
    Er ist nun gestorben. Dürfen Organe entnommen werden?
    **Antwort:** Nein, nach § 5 Abs 1 OTPG ist die Entnahme unzulässig, wenn eine Erklärung des
    gesetzlichen Vertreters vor dem Tod vorliegt; sie liegt auch vor, wenn sie im Widerspruchsregister
    eingetragen ist. Ein Mindestalter nennt das Gesetz nicht; Rechtsprechung dazu gibt es im RIS nicht. -/
theorem sohn_im_register :
    { todFestgestellt := true, registerAbgefragt := true,
      widerspruch := { vomVertreterVorTod := true, imRegister := true } : Entnahme }.ergebnis
      = .unzulaessigWiderspruch := by
  decide

open OTPG.Verstorbene in
/-- **Frage:** Ich habe mich vor Jahren ins Widerspruchsregister eintragen lassen, den Widerspruch
    aber später schriftlich widerrufen, die Eintragung ist gelöscht. Gilt mein Widerspruch noch?
    **Antwort:** Nein, der Widerspruch kann jederzeit schriftlich widerrufen werden und die Eintragung
    ist dann unverzüglich zu löschen (§ 6 Abs 4 OTPG). Liegt den Ärzten auch sonst keine Erklärung
    vor, gibt es keinen Widerspruch. -/
theorem widerspruch_widerrufen :
    ({ vomVerstorbenen := true, liegtAerztenVor := false, imRegister := false } : Widerspruch).wirksam
      = false := by
  decide

/-! ## Lebendspende -/

open OTPG.Lebendspende in
/-- **Frage:** Meine Nichte ist 17 und will mir eine Niere spenden; ihre Eltern sind einverstanden, sie
    ist gut aufgeklärt und hat schriftlich eingewilligt. Geht das?
    **Antwort:** Nein, eine Organspende von Personen, die das 18. Lebensjahr noch nicht vollendet haben,
    ist unzulässig (§ 8 Abs 1 OTPG); eine Zustimmung der Eltern ändert daran nichts. Die Altersgrenze
    greift auch dann feststehend, wenn die Wertungsfelder (`freiwillig`, `aufklaerungUmfassend`,
    `ernstesRisiko`) offen bleiben. -/
theorem nichte_17 :
    { vollstaendig with lebensalter := 17 }.ergebnis = .unzulaessigMinderjaehrig ∧
    ({ lebensalter := 17 } : Spende).ergebnis = .unzulaessigMinderjaehrig := by
  decide

/-! ## Geld und Strafen -/

open OTPG.Grundsaetze in
/-- **Frage:** Darf ich einem lebenden Spender den Verdienstentgang für die Tage im Spital ersetzen?
    **Antwort:** Ja, eine angemessene Entschädigung lebender Spender für Verdienstentgang und andere
    Ausgaben ist ausgenommen (§ 4 Abs 3 OTPG). Anders ein Kaufpreis von 20 000 Euro für die Niere: Ein
    finanzieller Gewinn oder Vorteil für die Spende ist verboten und das Geschäft nichtig (§ 4
    Abs 2). -/
theorem verdienstentgang_ja_kaufpreis_nein :
    (Leistung.entschaedigung true).beurteilung true = .erlaubt ∧
    Leistung.gewinnOderVorteil.beurteilung true = .verbotenNichtig := by
  decide

open OTPG.Strafbestimmungen in
/-- **Frage:** Kann ein Verstoß gegen das Verbot, einer Spenderin Geld für ihr Organ zu versprechen,
    mehr als 7 270 Euro Geldstrafe kosten?
    **Antwort:** Ja, das Versprechen eines Vorteils ist ein Fall des § 18 Abs 2 OTPG: Geldstrafe bis
    zu 36 340 Euro. Auch der Versuch ist strafbar (§ 18 Abs 3). -/
theorem vorteil_versprechen_strafrahmen :
    Verstoss.a2z1.hoechststrafe false = 36340 ∧ Verstoss.a2z1.versuchStrafbar = some true := by
  decide

end AustrianLawLean.Fragen.Organspende
