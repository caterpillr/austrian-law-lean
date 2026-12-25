import AustrianLawLean.PSG.Entstehung
import AustrianLawLean.PSG.Organe
import AustrianLawLean.PSG.Stiftungserklaerung
import AustrianLawLean.PSG.Stiftungspruefer

/-!
# Fragen: Wer darf in der Privatstiftung mitreden, und wer kontrolliert sie?

Beispielfragen zu §§ 1 bis 28 PSG (Errichtung, Vorstand, Prüfer, Aufsichtsrat, Beirat). Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Personen und Unternehmen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Privatstiftung

/-! ## Errichten und ändern -/

open PSG.Entstehung in
/-- **Frage:** Sie wollen eine Privatstiftung mit einem Haus im Wert von 200.000 Euro und 10.000 Euro Bargeld gründen. Reicht das, und muss jemand den Wert prüfen?
    **Antwort:** Ja, es reicht. Prüfen muss es ein Gründungsprüfer, weil weniger als 70.000 Euro davon Geld sind. Mit 70.000 Euro Bargeld fiele die Prüfung weg. (§ 4, § 11 Abs 1 PSG) -/
theorem frage_privatstiftung_mit_haus :
    (Widmung.mk 1000000 20000000).genuegt = true ∧ (Widmung.mk 1000000 20000000).gruendungspruefungNoetig = true ∧ (Widmung.mk 7000000 0).gruendungspruefungNoetig = false ∧
    (Widmung.mk 1000000 5999999).genuegt = false := by
  decide

open PSG.Stiftungserklaerung in
/-- **Frage:** Sie wollen Ihre Privatstiftung später widerrufen können, das aber nicht öffentlich machen. Genügt es, wenn das nur in der Zusatzurkunde steht?
    **Antwort:** Nein. Der Widerruf muss in der Stiftungsurkunde vorbehalten sein, und die liegt beim Firmenbuch. Nähere Angaben, etwa weitere Begünstigte, dürfen in die Zusatzurkunde, wenn die Stiftungsurkunde sagt, dass es eine gibt. Wer begünstigt ist oder wer das feststellt, muss schon in der Stiftungsurkunde geregelt sein. (§ 9, § 10 Abs 2, § 34 PSG) -/
theorem frage_privatstiftung_widerruf_zusatzurkunde :
    Regelung.widerrufsvorbehalt.zulaessigIn true .zusatzurkunde = .ausgeschlossen ∧ Regelung.naehereBegunstigte.zulaessigIn true .zusatzurkunde = .besteht ∧
    Regelung.naehereBegunstigte.zulaessigIn false .zusatzurkunde = .ausgeschlossen ∧ Regelung.pflichtinhalt.zulaessigIn true .zusatzurkunde = .ausgeschlossen := by
  decide

/-! ## Vorstand -/

open PSG.Stiftungsvorstand ZPO.UebergangRegel in
/-- **Frage:** Ihre Tochter bekommt Geld aus der Familienstiftung. Dürfen Sie im Stiftungsvorstand sitzen?
    **Antwort:** Nein. Wer selbst begünstigt ist, darf nicht hinein, und auch nicht Ehepartner, Lebensgefährten, Eltern, Großeltern, Kinder, Enkel, Geschwister, Onkel, Tanten, Nichten und Neffen. Eine Cousine dürfte. (§ 15 Abs 2 PSG) -/
theorem frage_privatstiftung_mutter_im_vorstand :
    { unabhaengig with zuBegunstigtem := .geradeLinie }.ausgeschlossen (kt 2026 3 2) = .ja ∧ { unabhaengig with zuBegunstigtem := .seitenlinie 3 }.ausgeschlossen (kt 2026 3 2) = .ja ∧
    { unabhaengig with zuBegunstigtem := .ehegatte }.ausgeschlossen (kt 2026 3 2) = .ja ∧ { unabhaengig with zuBegunstigtem := .lebensgefaehrte }.ausgeschlossen (kt 2026 3 2) = .ja ∧
    { unabhaengig with zuBegunstigtem := .selbst }.ausgeschlossen (kt 2026 3 2) = .ja ∧ { unabhaengig with zuBegunstigtem := .seitenlinie 4 }.ausgeschlossen (kt 2026 3 2) = .nein := by
  decide

open PSG.Stiftungsvorstand in
/-- **Frage:** Die Privatstiftung hat 500.000 Euro Vermögen und 150.000 Euro Schulden. Laut Stiftungserklärung müssen nach Abzug der Schulden immer 100.000 Euro übrig bleiben. Wie viel darf der Vorstand auszahlen?
    **Antwort:** Höchstens 250.000 Euro. Die Schulden müssen gedeckt sein, und zusätzlich müssen die 100.000 Euro übrig bleiben. (§ 17 Abs 2 PSG) -/
theorem frage_privatstiftung_auszahlung :
    hoechsteZuwendung 50000000 15000000 10000000 = 25000000 ∧ glaeubigerschutzGewahrt 25000000 50000000 15000000 10000000 .nein = .ja ∧
    glaeubigerschutzGewahrt 25000001 50000000 15000000 10000000 .nein = .nein := by
  decide

/-! ## Beirat und Aufsichtsrat -/

open PSG.Organe ZPO.UebergangRegel in
/-- **Frage:** Der Beirat Ihrer Familienstiftung hat vier Mitglieder, drei davon sind begünstigt. Alle vier wollen einen Vorstand abberufen, weil er mit der Familie zerstritten ist. Geht das, wenn das ein sachlicher Grund ist?
    **Antwort:** Nein. Bei so einem Grund dürfen Begünstigte und ihre Angehörigen höchstens die Hälfte der Stimmen haben, also zwei von vier. Hätte er seine Pflichten grob verletzt, ginge es. (§ 14 Abs 3 und 4 PSG) -/
theorem frage_privatstiftung_beirat_abberufung :
    abberufungDurchOrgan (kt 2026 3 2) true (.anderer .ja) .ja ⟨4, 4, 0, 0⟩ 3 = some .ausgeschlossen ∧ abberufungDurchOrgan (kt 2026 3 2) true (.anderer .ja) .ja ⟨4, 4, 0, 0⟩ 2 = some .besteht ∧
    abberufungDurchOrgan (kt 2026 3 2) true .grobePflichtverletzung .ja ⟨4, 4, 0, 0⟩ 3 = some .besteht := by
  decide

open PSG.Organe ZPO.UebergangRegel in
/-- **Frage:** Das Gericht hat einen Stiftungsvorstand wegen grober Pflichtverletzung abberufen. Kann ihn der Stifter gleich wieder bestellen?
    **Antwort:** Nein, solange der Grund besteht. Die neue Bestellung wäre unwirksam. (§ 27 Abs 2 PSG, OGH 6 Ob 14/24p) -/
theorem frage_privatstiftung_wiederbestellung :
    gerichtMussAbberufen [.grobePflichtverletzung] = .besteht ∧ wiederbestellungWirksam .nein = .ausgeschlossen := by
  decide

open PSG.Aufsichtsrat ZPO.UebergangRegel in
/-- **Frage:** Ihrer Privatstiftung gehören 60 Prozent einer österreichischen GmbH, die im Vorjahr im Durchschnitt 350 Arbeitnehmer hatte. Braucht die Privatstiftung einen Aufsichtsrat?
    **Antwort:** Ja, wenn sie sich um die GmbH wirklich kümmert. Verwaltet sie nur ihre Anteile, braucht sie keinen. Mit genau 50 Prozent und ohne Leitung der GmbH auch nicht. (§ 22 Abs 1 Z 2 PSG) -/
theorem frage_privatstiftung_aufsichtsrat_gmbh :
    let gmbh : Tochter := ⟨true, .nein, 60, 100, List.replicate 12 350⟩
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (List.replicate 12 2) [gmbh] .nein = some .ja ∧ aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (List.replicate 12 2) [gmbh] .ja = some .nein ∧
    aufsichtsratspflicht (kt 2026 3 2) .nichtUeber300 (List.replicate 12 2) [{ gmbh with anteil := 50 }] .nein = some .nein := by
  decide

open PSG.Aufsichtsrat ZPO.UebergangRegel in
/-- **Frage:** Sie sind im Aufsichtsrat einer Privatstiftung und wollen aufhören. Ihr Brief kommt am 2. Juni 2026 bei der Privatstiftung an und am 9. Juni beim Gericht. Wann sind Sie draußen?
    **Antwort:** Frühestens am 7. Juli. Sie müssen es beiden mindestens vier Wochen vorher schriftlich sagen, und es zählt der spätere Brief. (§ 24 Abs 3 PSG) -/
theorem frage_privatstiftung_aufsichtsrat_ruecktritt :
    ruecktrittWirktAb (some (kt 2026 6 2)) (some (kt 2026 6 9)) = some ⟨2026, 7, 7⟩ ∧ ruecktrittWirktAb (some (kt 2026 6 2)) none = none := by
  decide +kernel

/-! ## Prüfer -/

open PSG.Stiftungspruefer in
/-- **Frage:** Dürfen Sie als Stifter den Stiftungsprüfer selbst aussuchen?
    **Antwort:** Nein. Ihn bestellt das Gericht oder, wenn es einen gibt, der Aufsichtsrat. (§ 20 Abs 1 PSG) -/
theorem frage_privatstiftung_pruefer_aussuchen :
    Amt.stiftungspruefer.besteller false = .gericht ∧ Amt.stiftungspruefer.besteller true = .aufsichtsrat := by
  decide

end AustrianLawLean.Fragen.Privatstiftung
