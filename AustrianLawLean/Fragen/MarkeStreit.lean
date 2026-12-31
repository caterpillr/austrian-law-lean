import AustrianLawLean.MarkSchG.Loeschung
import AustrianLawLean.MarkSchG.Verfall
import AustrianLawLean.MarkSchG.Widerspruch
import AustrianLawLean.MarkSchG.Verfahren
import AustrianLawLean.MarkSchG.Schutz
import AustrianLawLean.MarkSchG.Verletzung

/-!
# Fragen: Streit um eine Marke, Widerspruch und Löschung

Fragen kleiner Betriebe und von Privatpersonen: was man gegen eine neu eingetragene ähnliche Marke tun kann und bis wann, was der
Widerspruch kostet, ob die eigene Marke bei Nichtbenutzung gelöscht werden kann und was nach langem Zuwarten gilt (MSchG 1970,
Patentamtsgebührengesetz, Gebührengesetz 1957). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `MarkSchG/`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MarkeStreit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.MarkSchG.Widerspruch AustrianLawLean.MarkSchG.Loeschung AustrianLawLean.MarkSchG.Verfall
  AustrianLawLean.MarkSchG.Verfahren

private def streitfall : Antrag30 where
  antrag := ⟨2027, 1, 4⟩
  frueherAngemeldet := .ja
  doppelteIdentitaet := .nein
  verwechslungsgefahr := .ja
  bekannt := .nein
  unlautereAusnutzung := .nein
  duldung := .nein
  ohneUnterscheidungskraft := .nein
  zuSchwachFuerVerwechslung := .nein
  unbenutzt := .nein
  einwaendeRechtzeitig := true
  zugestimmt := .nein
  nurAnmeldung := false

/-- **Frage:** Jemand hat in Österreich eine Marke eintragen lassen, die meiner älteren Marke ähnelt. Kann ich Widerspruch
    erheben, und bis wann? **Antwort:** Ja, wenn Ihre Marke früher angemeldet ist und Marken und Waren gleich oder ähnlich sind, sodass
    Verwechslungsgefahr besteht (oder alles gleich ist, oder Ihre Marke bekannt ist und unlauter ausgenutzt wird). Die Frist beträgt
    drei Monate ab der Veröffentlichung der Eintragung (§ 29a MSchG). Der Widerspruch braucht eine Begründung und eine rechtzeitig
    veranlasste Gebühr. Ohne Gleichheit, Verwechslungsgefahr oder Bekanntheit trägt Ihre Marke den Widerspruch nicht. -/
theorem frage_aehnliche_marke_widerspruch :
    streitfall.grund = .ja ∧ { streitfall with verwechslungsgefahr := .nein }.grund = .nein ∧
    { streitfall with frueherAngemeldet := .nein }.grund = .nein ∧
    { streitfall with verwechslungsgefahr := .nein, doppelteIdentitaet := .ja }.grund = .ja ∧
    { streitfall with verwechslungsgefahr := .nein, bekannt := .ja, unlautereAusnutzung := .ja }.grund = .ja ∧
    rechtTaugt .aeltereMarke .ja = .ja ∧
    widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 4, 20⟩ = .fristgerecht ∧ widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 4, 21⟩ = .verspaetet ∧
    widerspruchEingebracht .fristgerecht .ja .ja = .ja ∧ widerspruchEingebracht .fristgerecht .nein .ja = .nein ∧
    widerspruchEingebracht .fristgerecht .ja .nein = .nein := by decide +kernel

/-- **Frage:** Kann ich einen Widerspruch gegen eine Marke in Österreich auf meinen Firmennamen stützen? **Antwort:** Nein,
    auf Name oder Firma allein lässt sich kein Widerspruch stützen (§ 29a Abs 1 MSchG). Sie können stattdessen die Löschung beantragen,
    wenn Sie die Bezeichnung schon vor der Anmeldung der Marke in Österreich benutzt haben, die Marke ohne Ihre Zustimmung registriert
    wurde und Verwechslungsgefahr besteht (§ 32). Das gilt nicht, wenn der Inhaber das Zeichen früher als Sie als Unternehmenskennzeichen
    führte oder Sie die Benutzung der Marke fünf Jahre lang gekannt und geduldet haben. -/
theorem frage_widerspruch_mit_firmenname :
    rechtTaugt .unternehmenskennzeichen .ja = .nein ∧ rechtTaugt .unregistriertesZeichen .ja = .nein ∧
    loeschung32 .ja .ja .ja .ja .nein .nein = .ja ∧ loeschung32 .ja .nein .ja .ja .nein .nein = .nein ∧
    loeschung32 .ja .ja .ja .ja .ja .nein = .nein ∧ loeschung32 .ja .ja .ja .ja .nein .ja = .nein := by decide

/-- **Frage:** Was kostet ein Widerspruch gegen eine österreichische Marke? **Antwort:** An das Patentamt 230 Euro; 219 Euro kommen
    nur dazu, wenn Sie selbst eine mündliche Verhandlung beantragen. Ihre Vertretung zahlen Sie selbst, auch wenn Sie gewinnen
    (§ 29b Abs 7 MSchG). Vor der Nichtigkeitsabteilung zahlt dagegen grundsätzlich die unterliegende Seite (§ 122 PatG). Dort kostet ein
    Antrag gegen eine Marke 661 Euro an Gebühren. -/
theorem frage_kosten_widerspruch :
    widerspruchsgebuehrCent = 23000 ∧ muendlicheVerhandlungCent = 21900 ∧ nichtigkeitsantragCent 1 = 66100 ∧
    kosten .widerspruch = .jedeSelbst ∧ kosten .nichtigkeit = .nachErfolg := by decide

/-- **Frage:** Gegen meine österreichische Marke wurde Widerspruch erhoben. Muss ich darauf reagieren? **Antwort:** Ja, äußern Sie sich
    schriftlich in der Frist, die das Patentamt setzt. Sonst wird Ihre Marke ohne weiteres Verfahren aufgehoben, soweit es der Gegner
    beantragt hat (§ 29b Abs 1 MSchG). War die ältere Marke bei Ihrer Anmeldung schon mehr als fünf Jahre registriert, können Sie
    einwenden, dass sie nicht benutzt wird. Auch das geht nur in derselben Frist, sonst braucht der Gegner die Benutzung im
    Widerspruchsverfahren nicht nachzuweisen. -/
theorem frage_widerspruch_gegen_meine_marke :
    widerspruchErfolg .nein .nein .nein .nein = .ja ∧ widerspruchErfolg .ja .nein .nein .nein = .nein ∧
    widerspruchErfolg .ja .ja .ja .nein = .nein ∧
    benutzungsnachweisNoetig ⟨2015, 1, 1⟩ ⟨2027, 1, 1⟩ (some ⟨2015, 4, 1⟩) false = .nein ∧
    benutzungsnachweisNoetig ⟨2015, 1, 1⟩ ⟨2027, 1, 1⟩ (some ⟨2015, 4, 1⟩) true = .ja ∧
    benutzungsnachweisNoetig ⟨2023, 1, 2⟩ ⟨2027, 1, 1⟩ (some ⟨2023, 4, 3⟩) true = .nein := by decide +kernel

/-- **Frage:** Gegen meine österreichische Marke wurde ein Löschungsantrag gestellt. Muss ich darauf reagieren? **Antwort:** Ja, bringen
    Sie in der gesetzten Frist eine Gegenschrift ein, sonst wird antragsgemäß gelöscht (§ 39 Abs 3 MSchG). Einwände
    wie Duldung oder Nichtbenutzung der älteren Marke müssen Sie ausdrücklich in derselben Frist erheben (§ 39 Abs 1a). Kommen sie
    später, zählen sie nicht. -/
theorem frage_loeschungsantrag_gegen_meine_marke :
    mitGegenschrift ⟨2027, 1, 4⟩ false .abweisen = .stattgeben ∧ mitGegenschrift ⟨2027, 1, 4⟩ true .abweisen = .abweisen ∧
    ausgang30 { streitfall with duldung := .ja } = .abweisen ∧
    ausgang30 { streitfall with duldung := .ja, einwaendeRechtzeitig := false } = .stattgeben ∧
    ausgang30 { streitfall with unbenutzt := .ja, einwaendeRechtzeitig := false } = .stattgeben := by decide

/-- **Frage:** Kann meine österreichische Marke gelöscht werden, weil ich sie nicht benutze? **Antwort:** Ja, auf Antrag von jedermann,
    wenn Sie nicht nachweisen, dass Sie sie in den letzten fünf Jahren ernsthaft in Österreich benutzt haben, und das nicht
    rechtfertigen können (§ 33a MSchG). Die ersten fünf Jahre nach Ende der Widerspruchsfrist oder des Widerspruchsverfahrens sind
    geschützt. Benutzen Sie die Marke nach fünf Jahren Pause erst in den letzten drei Monaten vor dem Antrag und erst, weil Sie von
    ihm erfahren haben, zählt das nicht. -/
theorem frage_loeschung_wegen_nichtbenutzung :
    let beginn := schonfristBeginn ⟨2019, 3, 20⟩ .keiner
    verfallWegenNichtbenutzung beginn ⟨2027, 1, 11⟩ .nein (.rechtfertigung .nein) = .ja ∧
    verfallWegenNichtbenutzung beginn ⟨2027, 1, 11⟩ .ja (.rechtfertigung .nein) = .nein ∧
    verfallWegenNichtbenutzung beginn ⟨2027, 1, 11⟩ .nein (.rechtfertigung .ja) = .nein ∧
    verfallWegenNichtbenutzung beginn ⟨2024, 6, 19⟩ .nein (.rechtfertigung .nein) = .nein ∧
    verfallWegenNichtbenutzung (schonfristBeginn ⟨2019, 3, 20⟩ .anhaengig) ⟨2027, 1, 11⟩ .nein (.rechtfertigung .nein) = .nein ∧
    AustrianLawLean.MarkSchG.Schutz.unberuecksichtigt 130
      [{ monat := 128, nachKenntnisVorbereitet := true }] { monat := 128, nachKenntnisVorbereitet := true } = true ∧
    AustrianLawLean.MarkSchG.Schutz.unberuecksichtigt 130
      [{ monat := 100 }, { monat := 128, nachKenntnisVorbereitet := true }] { monat := 128, nachKenntnisVorbereitet := true } = false := by
  decide +kernel

/-- **Frage:** Ich dulde seit Jahren die ähnliche österreichische Marke eines anderen. Kann ich sie noch löschen lassen? **Antwort:**
    Nein, nicht aus Ihrer älteren Marke, wenn Sie die Benutzung der eingetragenen Marke fünf Jahre lang gekannt und geduldet haben und
    der Inhaber das rechtzeitig einwendet (§ 30 Abs 3 MSchG). Vor Ablauf von fünf Jahren ab der Eintragung greift der Einwand nie.
    Er gilt nur für die benutzten Waren und nicht, wenn die jüngere Marke bösgläubig angemeldet wurde. -/
theorem frage_nach_fuenf_jahren_duldung :
    duldungsEinwand (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein = .ja ∧
    duldungsEinwand (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .ja = .nein ∧
    duldungsEinwand (some ⟨2015, 1, 4⟩) ⟨2025, 1, 1⟩ ⟨2027, 1, 4⟩ .nein = .nein ∧
    ausgang30 { streitfall with duldung := duldungsEinwand (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein } = .abweisen ∧
    ausgang30 { streitfall with duldung := .ja, einwaendeRechtzeitig := false } = .stattgeben := by decide

/-- **Frage:** Kann ich in Österreich die Widerspruchsfrist nachholen, wenn ich sie versäumt habe? **Antwort:** Nein, eine
    Wiedereinsetzung in die Widerspruchsfrist gibt es nicht (§ 29a Abs 5 MSchG). Ein Löschungsantrag an die Nichtigkeitsabteilung bleibt
    möglich (§ 29a Abs 6). Auch eine Klage wegen Markenverletzung kommt in Betracht (§§ 51 ff). -/
theorem frage_widerspruchsfrist_versaeumt :
    widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 6, 1⟩ = .verspaetet ∧ widerspruchEingebracht .verspaetet .ja .ja = .nein ∧
    zustaendig .loeschung = .nichtigkeitsabteilung ∧
    AustrianLawLean.MarkSchG.Verletzung.hatVerbotsrecht { zeichen := .gleich, waren := .gleich } = .ja := by decide +kernel

end AustrianLawLean.Fragen.MarkeStreit
