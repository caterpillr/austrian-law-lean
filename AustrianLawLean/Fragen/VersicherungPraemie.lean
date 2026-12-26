import AustrianLawLean.VersVG.Anzeige
import AustrianLawLean.VersVG.Praemie
import AustrianLawLean.VersVG.Praemienverzug
import AustrianLawLean.VersVG.Vertreter

/-!
# Fragen: Angaben, Risiko und Prämie bei Versicherungen

Beispielfragen zu `VersVG.Anzeigepflicht`, `Gefahrerhoehung`, `Anzeige`, `Praemie`, `Praemienverzug` und `Vertreter` (§§ 16 bis 48 VersVG).
Die Antworten gelten im Modell; Annahmen und offene Punkte stehen im Kopf dieser Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VersicherungPraemie

open AustrianLawLean.Grundlagen (Datum)

open VersVG.Anzeigepflicht in
/-- **Frage:** Sie haben beim Antrag eine alte Knieverletzung angegeben, aber die Rückenschmerzen vergessen, obwohl das Formular genau danach fragt. Jetzt brechen Sie sich beim Skifahren den Arm. Zahlt die Unfallversicherung? **Antwort:** Ja, wenn Sie beweisen, dass der Rücken mit dem Unfall und mit der Höhe der Leistung nichts zu tun hatte.
    Hat er zum Unfall beigetragen, bekommen Sie nichts, auch wenn der Versicherer erst danach davon erfährt. Haben Sie ihn arglistig getäuscht, kann er den Vertrag anfechten und zahlt gar nichts. -/
theorem frage_vorerkrankung_vergessen :
    let a : Angabe := ⟨⟨2025, 3, 3⟩, true, false, .genau, true, false, ⟨.bekannt, .leicht⟩, none⟩
    let r : Option Erklaerung := some ⟨⟨2026, 11, 10⟩, true⟩
    leistung a ⟨2026, 11, 2⟩ ⟨2026, 10, 5⟩ r .keiner = some .voll ∧ leistung a ⟨2026, 11, 2⟩ ⟨2026, 10, 5⟩ r .eintritt = some .nichts ∧
    leistung a ⟨2026, 11, 2⟩ ⟨2026, 10, 5⟩ none .eintritt = some .nichts ∧ leistung a ⟨2026, 11, 2⟩ ⟨2026, 10, 5⟩ r .nurUmfang = some .soweit ∧ nachAnfechtung true .voll = .nichts := by
  decide +kernel

open VersVG.Gefahrerhoehung in
/-- **Frage:** In Ihrem Haus wird das Erdgeschoß jetzt als Lager für Feuerwerk vermietet, das haben Sie erlaubt. Müssen Sie das der Feuerversicherung sagen? **Antwort:** Ja, sofort. Wenn Sie erkennen mussten, dass ein Brand damit wahrscheinlicher wird, verlieren Sie den Schutz sogar gleich, und der Versicherer kann fristlos kündigen.
    Er muss trotzdem zahlen, soweit das Lager mit dem Schaden nichts zu tun hatte oder wenn er davon wusste und nicht binnen eines Monats gekündigt hat. Steigt das Risiko ohne Ihr Zutun, genügt die Meldung, um den Schutz zu behalten; kündigen kann er dann mit einem Monat Frist. -/
theorem frage_risiko_steigt :
    let f : Fall := ⟨.selbstVerschuldet, ⟨2026, 9, 1⟩, ⟨2026, 11, 20⟩, none, none, none, .eintritt⟩
    meldepflicht .selbstVerschuldet ⟨2026, 9, 1⟩ = true ∧ leistung f = some .nichts ∧ leistung { f with einfluss := .keiner } = some .voll ∧
    leistung { f with kenntnis := some ⟨2026, 9, 10⟩ } = some .voll ∧ leistung { f with herkunft := .fremd } = some .voll ∧
    vertragsende .selbstVerschuldet ⟨2026, 9, 14⟩ = ⟨2026, 9, 14⟩ ∧ vertragsende .fremd ⟨2026, 9, 14⟩ = ⟨2026, 10, 14⟩ := by
  decide +kernel

open VersVG.Praemienverzug in
/-- **Frage:** Sie haben die erste Prämie noch nicht bezahlt, und jetzt ist die Waschmaschine ausgelaufen. Sind Sie versichert? **Antwort:** Ja, solange nicht 14 Tage vorbei sind, seit der Vertrag geschlossen ist und Sie zur Zahlung aufgefordert wurden. Fehlt noch die Polizze, die Sie bekommen sollen, oder in der Aufforderung der Hinweis auf die Folgen, bleiben Sie auch danach versichert.
    Sonst zahlt der Versicherer in der Regel nicht, außer Sie waren ohne Ihre Schuld an der Zahlung verhindert oder es fehlt nur ein kleiner Rest von höchstens zehn Prozent der Jahresprämie und höchstens 60 Euro. -/
theorem frage_erste_praemie_offen :
    let e : Erstpraemie := ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, .uebermittelt ⟨2026, 10, 6⟩, some ⟨2026, 10, 6⟩, true, none⟩
    leistungsfreiErst e ⟨2026, 10, 20⟩ ⟨false, false⟩ = some .nein ∧ leistungsfreiErst e ⟨2026, 10, 21⟩ ⟨false, false⟩ = some .ja ∧
    leistungsfreiErst { e with hingewiesen := false } ⟨2026, 10, 21⟩ ⟨false, false⟩ = some .nein ∧
    leistungsfreiErst { e with polizze := .fehlt } ⟨2026, 11, 20⟩ ⟨false, false⟩ = some .nein ∧
    leistungsfreiErst e ⟨2026, 10, 21⟩ ⟨true, false⟩ = some .nein ∧
    leistungsfreiErst e ⟨2026, 10, 21⟩ ⟨false, klein ⟨2026, 10, 21⟩ 6000 60000⟩ = some .nein ∧ klein ⟨2026, 10, 21⟩ 6001 100000 = false := by
  decide +kernel

open VersVG.Praemienverzug in
/-- **Frage:** Die Versicherung hat Ihnen gekündigt, weil Sie trotz Mahnung nicht bezahlt haben. Können Sie den Vertrag noch retten? **Antwort:** Ja, wenn Sie die offene Prämie binnen eines Monats nach der Kündigung nachzahlen und bis dahin nichts passiert ist. Dann gilt die Kündigung nicht mehr.
    Stand die Kündigung schon in der Mahnung, läuft der Monat ab dem Ende der Zahlungsfrist. Für einen Schaden vor der Zahlung bekommen Sie in der Regel nichts. -/
theorem frage_nachzahlen_nach_kuendigung :
    kuendigungFaelltWeg ⟨2026, 10, 22⟩ ⟨2026, 11, 20⟩ none = .ja ∧ kuendigungFaelltWeg ⟨2026, 10, 22⟩ ⟨2026, 11, 24⟩ none = .nein ∧
    kuendigungFaelltWeg ⟨2026, 10, 22⟩ ⟨2026, 11, 20⟩ (some ⟨2026, 11, 15⟩) = .nein := by
  decide +kernel

open VersVG.Praemie in
/-- **Frage:** Sie haben die Prämie am letzten Tag der Frist überwiesen, angekommen ist sie zwei Tage später. War das rechtzeitig? **Antwort:** Ja, es zählt der Tag, an dem Ihre Bank den Auftrag bekommen hat, wenn das Geld dann auch ankommt. Bei Unternehmen gilt das für Verträge ab Februar 2013 nur für den Versicherungsschutz; für Kündigung und Zinsen muss das Geld am letzten Tag da sein. -/
theorem frage_praemie_ueberwiesen :
    let z := fun u x e => zahltag ⟨2020, 1, 1⟩ u x ⟨2026, 10, 20⟩ e
    z false .uebriges (some ⟨2026, 10, 22⟩) = some ⟨2026, 10, 20⟩ ∧ z false .schutz none = none ∧
    z true .schutz (some ⟨2026, 10, 22⟩) = some ⟨2026, 10, 20⟩ ∧ z true .uebriges (some ⟨2026, 10, 22⟩) = some ⟨2026, 10, 22⟩ := by
  decide

open VersVG.Praemie in
/-- **Frage:** Die Versicherung verlangt drei Euro extra, weil Sie mit Erlagschein zahlen. Darf sie das? **Antwort:** Nein, eine Gebühr für die Zahlungsart ist verboten, auch wenn sie im Vertrag steht. Das gilt für Verträge ab November 2009. Für Verträge von 1995 bis Oktober 2009 spricht seit 2013 viel dafür, entschieden ist es nicht. Verlangen darf sie nur den Mehraufwand, den Sie selbst verursacht haben, etwa für eine Mahnung. -/
theorem frage_erlagscheingebuehr :
    gebuehr ⟨2020, 1, 1⟩ ⟨2026, 11, 2⟩ .zahlungsart = some .nein ∧ gebuehr ⟨2020, 1, 1⟩ ⟨2026, 11, 2⟩ .mehraufwand = some .ja ∧
    gebuehr ⟨2005, 6, 1⟩ ⟨2026, 11, 2⟩ .zahlungsart = some .nein ∧ gebuehr ⟨2005, 6, 1⟩ ⟨2012, 11, 2⟩ .zahlungsart = some .offen ∧
    gebuehr ⟨1994, 6, 1⟩ ⟨2026, 11, 2⟩ .zahlungsart = none := by
  decide

open VersVG.Vertreter in
/-- **Frage:** Sie haben dem Versicherungsvertreter die Prämie bar gegeben, und er hat sie behalten. Müssen Sie noch einmal zahlen? **Antwort:** Nein, wenn er ein Agent oder Angestellter des Versicherers ist: Dann gilt das Geld als beim Versicherer angekommen. War er ein unabhängiger Makler, müssen Sie noch einmal zahlen und sich das Geld von ihm holen, außer der Versicherer hat ihm das Kassieren erlaubt. Umgekehrt gilt eine Zahlung über den Agenten an Sie erst, wenn Sie das Geld wirklich haben. -/
theorem frage_praemie_dem_agenten :
    let t : Datum := ⟨2026, 11, 2⟩
    giltAlsGezahlt t .agent .anVersicherer false false false = some .ja ∧ giltAlsGezahlt t .angestellter .anVersicherer false false false = some .ja ∧
    giltAlsGezahlt t .makler .anVersicherer false false false = some .nein ∧ giltAlsGezahlt t .makler .anVersicherer false true false = some .ja ∧
    giltAlsGezahlt t .agent .anKunden false false false = some .nein := by
  decide

open VersVG.Vertreter in
/-- **Frage:** Der Berater hat Ihnen gesagt, dass Hochwasser mitversichert ist. Das stimmt nicht. Haftet die Versicherung dafür? **Antwort:** Ja, wenn ihn ein Verschulden trifft, Sie dadurch einen Nachteil haben und er für die Versicherung tätig war: als Agent, als Angestellter oder als Makler, der wirtschaftlich von ihr abhängt. Dann werden Sie so gestellt, als wären Sie richtig versichert gewesen; haben Sie die Bedingungen nicht beachtet, kann das gekürzt werden.
    Für einen unabhängigen Makler haftet die Versicherung nicht, dann müssen Sie sich an ihn halten. -/
theorem frage_falsche_auskunft_berater :
    let t : Datum := ⟨2026, 11, 2⟩
    mussRichtigstellen true true = true ∧ haftet t .agent .desVersicherers = some .ja ∧ haftet t .angestellter .desVersicherers = some .ja ∧
    haftet t .pseudomakler .desVersicherers = some .ja ∧ haftet t .makler .desVersicherers = some .nein := by
  decide

end AustrianLawLean.Fragen.VersicherungPraemie
