import AustrianLawLean.VoBG.Eintragung
import AustrianLawLean.VAbstG.Volksabstimmung

/-!
# Fragen: Volksbegehren

Beispielfragen an die Module von AP 85. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Volksbegehren

/-! ## Wer darf ein Volksbegehren unterschreiben? -/

open VoBG.Eintragung in
/-- **Frage:** Ich werde am 11. Mai 2027 sechzehn, das ist der letzte Tag der Eintragungswoche eines
    Volksbegehrens (Stichtag 1. März 2027). Ich bin Österreicherin und in der Wählerevidenz. Darf ich
    unterschreiben?
    **Antwort:** Ja, stimmberechtigt ist, wer am letzten Tag des Eintragungszeitraums das Wahlrecht zum
    Nationalrat hat und zum Stichtag in der Wählerevidenz steht (Art 41 Abs 2 B-VG, § 7 VoBG); wer erst am
    12. Mai sechzehn wird, nicht. -/
theorem frage_sechzehn_am_letzten_tag :
    stimmberechtigt ⟨2027, 3, 1⟩ ⟨2027, 5, 11⟩
      { nummer := 1, land := 0, staatsbuerger := true, geburt := ⟨2011, 5, 11⟩ } = true ∧
    stimmberechtigt ⟨2027, 3, 1⟩ ⟨2027, 5, 11⟩
      { nummer := 2, land := 0, staatsbuerger := true, geburt := ⟨2011, 5, 12⟩ } = false := by
  decide

open VoBG.Eintragung in
/-- **Frage:** Ich bin Österreicherin, lebe seit Jahren in der Schweiz und habe nie beantragt, in die
    Wählerevidenz eingetragen zu werden. Zählt meine Unterschrift bei einem Volksbegehren?
    **Antwort:** Nein, Auslandsösterreicher stehen nur auf Antrag in der Wählerevidenz (§ 3 Abs 1 WEviG),
    ohne Eintragung zum Stichtag sind sie nicht stimmberechtigt (§ 7 VoBG); mit Antrag schon. -/
theorem frage_schweiz_ohne_antrag :
    stimmberechtigt ⟨2027, 3, 1⟩ ⟨2027, 5, 11⟩
      { nummer := 3, land := 0, staatsbuerger := true, geburt := ⟨1990, 1, 1⟩,
        hauptwohnsitzImInland := false, auslandsAntrag := false } = false ∧
    stimmberechtigt ⟨2027, 3, 1⟩ ⟨2027, 5, 11⟩
      { nummer := 3, land := 0, staatsbuerger := true, geburt := ⟨1990, 1, 1⟩,
        hauptwohnsitzImInland := false, auslandsAntrag := true } = true := by
  decide

/-! ## Wie viele Unterschriften braucht ein Volksbegehren? -/

open VoBG.Eintragung in
/-- **Frage:** Eine Initiative hat in der Eintragungswoche 99 999 gültige Eintragungen, in keinem Land
    ein Sechstel der Stimmberechtigten. Muss der Nationalrat sich damit befassen?
    **Antwort:** Nein, nötig sind 100 000 Stimmberechtigte oder je ein Sechstel der Stimmberechtigten
    dreier Länder (Art 41 Abs 2 B-VG); mit einer weiteren Unterschrift, also 100 000, wäre das
    Volksbegehren dem Nationalrat vorzulegen. -/
theorem frage_99999_unterschriften :
    feststellung [6000000, 400000, 400000] [99999, 0, 0] = .liegtNichtVor ∧
    feststellung [6000000, 400000, 400000] [100000, 0, 0] = .vorliegtBundesweit := by
  decide

open VoBG.Eintragung in
/-- **Frage:** Habe ich als Bevollmächtigter Geld zurückbekommen, wenn mein Volksbegehren die
    Schwelle erreicht hat (Beträge nach dem Stand vom 1. Mai 2026: 685,40 Euro bei der Anmeldung, 3 085
    Euro für die Durchführung)?
    **Antwort:** Ja, wenn die Feststellung nicht erfolgreich angefochten wurde, wird das Fünffache beider
    Beträge überwiesen, das sind 18 852 Euro (§ 17 Abs 2 VoBG); bei 99 999 Eintragungen nichts. -/
theorem frage_kostenbeitrag_zurueck :
    rueckerstattungCent kostenbeitragDurchfuehrungCent VoBG.Einleitung.kostenbeitragAnmeldungCent
      .vorliegtBundesweit false = 1885200 ∧
    rueckerstattungCent kostenbeitragDurchfuehrungCent VoBG.Einleitung.kostenbeitragAnmeldungCent
      .liegtNichtVor false = 0 := by
  decide

/-! ## Volksabstimmung -/

open VAbstG.Volksabstimmung in
/-- **Frage:** Ich war am letzten Tag der Eintragungswoche (11. Mai 2027) noch fünfzehn und werde am
    1. Juni sechzehn. Darf ich bei der Volksabstimmung am 10. Oktober 2027 mitstimmen?
    **Antwort:** Ja, bei der Volksabstimmung zählt das Wahlrecht zum Nationalrat am Abstimmungstag (Art 46
    Abs 2 B-VG); beim Volksbegehren hätte ich nicht unterschreiben dürfen. -/
theorem frage_volksabstimmung_mit_sechzehn :
    stimmberechtigt ⟨2027, 10, 10⟩
      { nummer := 1, land := 0, staatsbuerger := true, geburt := ⟨2011, 6, 1⟩ } = true ∧
    VoBG.Eintragung.stimmberechtigt ⟨2027, 3, 1⟩ ⟨2027, 5, 11⟩
      { nummer := 1, land := 0, staatsbuerger := true, geburt := ⟨2011, 6, 1⟩ } = false := by
  decide

end AustrianLawLean.Fragen.Volksbegehren
