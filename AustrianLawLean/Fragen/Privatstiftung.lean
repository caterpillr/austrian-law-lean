import AustrianLawLean.PSG.Aufloesung
import AustrianLawLean.PSG.Auskunft
import AustrianLawLean.PSG.Entstehung
import AustrianLawLean.PSG.Organe
import AustrianLawLean.PSG.Stiftungserklaerung
import AustrianLawLean.PSG.Stiftungspruefer
import AustrianLawLean.PSG.UmwandlungUebergang

/-!
# Fragen: Wer darf in der Privatstiftung mitreden, und wer kontrolliert sie?

Beispielfragen zum Privatstiftungsgesetz (Errichtung, Vorstand, Prüfer, Aufsichtsrat, Beirat, Auskunft, Änderung, Auflösung, Meldung ans Finanzamt). Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Personen und Unternehmen sind erfunden. Keine Rechtsauskunft. Siehe README.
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

/-! ## Bücher und Auskunft -/

open PSG.Pruefung in
/-- **Frage:** Finden Sie den Jahresabschluss einer Privatstiftung im Firmenbuch, so wie den einer GmbH?
    **Antwort:** Nein. Die Privatstiftung muss Bücher führen und sie prüfen lassen, aber die Regeln über das Einreichen beim Firmenbuch gelten für sie nicht. Begünstigte dürfen den Jahresabschluss bei der Privatstiftung einsehen. (§ 18, § 30 PSG) -/
theorem frage_privatstiftung_jahresabschluss_firmenbuch :
    giltFuerPrivatstiftung ⟨193, false, 0⟩ = true ∧ giltFuerPrivatstiftung ⟨277, false, 0⟩ = false ∧ PSG.Auskunft.anspruch .ja .jahresabschluss .nein = .besteht := by
  decide

open PSG.Auskunft in
/-- **Frage:** Ihre Großmutter hat Sie in der Zusatzurkunde als weitere Begünstigte eingesetzt. Dürfen Sie diese Urkunde sehen?
    **Antwort:** Ja, sobald Sie begünstigt sind. Antwortet die Privatstiftung nicht in angemessener Zeit, können Sie zum Gericht gehen. Sind Sie erst ab Ihrem 30. Geburtstag begünstigt, müssen Sie bis dahin warten. (§ 30 PSG, OGH RS0119643) -/
theorem frage_privatstiftung_zusatzurkunde_sehen :
    anspruch (PSG.Privatstiftung.aktuellBegunstigt .inErklaerungBezeichnet false) .stiftungszusatzurkunde .nein = .besteht ∧
    gerichtKannAnordnen true .ja .stiftungszusatzurkunde .nein .ja = .besteht ∧
    anspruch (PSG.Privatstiftung.aktuellBegunstigt .inErklaerungBezeichnet true) .stiftungszusatzurkunde .nein = .nichtGeregelt := by
  decide

open PSG.Auskunft in
/-- **Frage:** Sie sind begünstigt und glauben, dass der Vorstand Geld veruntreut. Können Sie eine Sonderprüfung beantragen?
    **Antwort:** Nein. Das können nur die Organe der Privatstiftung und ihre Mitglieder, zum Beispiel ein einzelnes Mitglied des Vorstands oder der Stiftungsprüfer. (§ 31 Abs 1 PSG) -/
theorem frage_privatstiftung_sonderpruefung :
    anordnen .begunstigter .ja .unredlichkeit true .ja = .nichtGeregelt ∧ anordnen .mitgliedEinesOrgans .ja .unredlichkeit true .ja = .besteht ∧
    anordnen .stiftungsorgan .ja .unredlichkeit true .ja = .besteht := by
  decide

/-! ## Ändern -/

open PSG.Aenderung in
/-- **Frage:** Sie haben mit Ihrem Mann eine Privatstiftung errichtet und sich beide Änderungen vorbehalten. Ihr Mann ist gestorben. Können Sie die Begünstigten jetzt allein ändern?
    **Antwort:** Nein, außer die Stiftungsurkunde erlaubt es für diesen Fall. Sonst kann nur noch der Vorstand ändern, und zwar nur bei geänderten Verhältnissen, im Rahmen des Zwecks und mit Genehmigung des Gerichts. (§ 3 Abs 2, § 33 Abs 2 PSG) -/
theorem frage_privatstiftung_witwe_aendert :
    stifterAendertDanach .einerVonMehrerenWeggefallen false true .ja .gewoehnlich false = .ausgeschlossen ∧
    stifterAendertDanach .einerVonMehrerenWeggefallen true true .ja .gewoehnlich false = .besteht ∧
    vorstandAendertDanach .einerVonMehrerenWeggefallen false false .ja .ja .ja = .besteht ∧ gilt .besteht .stiftungsvorstand false true = .ausgeschlossen := by
  decide

open PSG.Aenderung in
/-- **Frage:** Sie haben vergessen, sich den Widerruf Ihrer Privatstiftung vorzubehalten. Können Sie das später ergänzen, weil Sie sich Änderungen vorbehalten haben?
    **Antwort:** Nein. Ist die Privatstiftung einmal eingetragen, geht das nicht mehr. (§ 33 Abs 2, § 34 PSG, OGH RS0127006) -/
theorem frage_privatstiftung_widerruf_nachholen :
    stifterAendertDanach .alleVorhanden false true .ja .widerrufsrechtEinfuehren false = .ausgeschlossen ∧
    stifterAendertDanach .alleVorhanden false true .ja .gewoehnlich false = .besteht := by
  decide

/-! ## Das Ende -/

open PSG.Aufloesung ZPO.UebergangRegel in
/-- **Frage:** Eine Privatstiftung, die Ihre Familie versorgen soll, steht seit 2. März 1994 im Firmenbuch. Läuft sie ewig?
    **Antwort:** Nein, nicht von selbst. Nach 100 Jahren, also im März 2094, muss der Vorstand sie auflösen, wenn nicht alle Letztbegünstigten sie verlängern. Verlängern können sie öfter, jedes Mal um höchstens 100 Jahre. (§ 35 Abs 2 Z 3 PSG) -/
theorem frage_privatstiftung_hundert_jahre :
    familienstiftung.vorstandMussAufloesen (kt 2094 3 1) = .nichtGeregelt ∧ familienstiftung.vorstandMussAufloesen (kt 2094 3 3) = .besteht ∧
    { familienstiftung with verlaengerungen := [100] }.vorstandMussAufloesen (kt 2094 3 3) = .nichtGeregelt ∧
    { familienstiftung with verlaengerungen := [100, 100] }.vorstandMussAufloesen (kt 2194 3 3) = .nichtGeregelt := by
  decide +kernel

open PSG.Aufloesung in
/-- **Frage:** Sie widerrufen Ihre Privatstiftung, wie Sie es sich vorbehalten haben. Wer bekommt das Vermögen?
    **Antwort:** Sie selbst, wenn die Stiftungserklärung nichts anderes sagt. Vorher löst der Vorstand die Privatstiftung auf, und die Schulden werden bezahlt. (§ 35 Abs 2 Z 1, § 36 Abs 4 PSG) -/
theorem frage_privatstiftung_widerruf_vermoegen :
    (Rest.mk true false true true false).empfaenger = .stifter ∧ (Rest.mk true true true true false).empfaenger = .letztbegunstigter ∧
    Grund.widerrufDesStifters.aufgeloest true false = .nichtGeregelt := by
  decide

open PSG.Aufloesung ZPO.UebergangRegel in
/-- **Frage:** Eine Privatstiftung wird aufgelöst, am 3. März 2025 erscheint der Aufruf an die Gläubiger. Wann bekommt der Letztbegünstigte das Vermögen frühestens?
    **Antwort:** Am 4. März 2026. Vorher muss ein Jahr vergehen. Ist noch eine Schuld strittig, braucht der Gläubiger außerdem eine Sicherheit. (§ 36 Abs 2 PSG, § 213 AktG) -/
theorem frage_privatstiftung_ein_jahr_warten :
    uebertragungErlaubt (some (kt 2025 3 3)) (kt 2026 3 3) .nein .nein false = some .ausgeschlossen ∧
    uebertragungErlaubt (some (kt 2025 3 3)) (kt 2026 3 4) .nein .nein false = some .nichtGeregelt ∧
    uebertragungErlaubt (some (kt 2025 3 3)) (kt 2026 3 4) .nein .ja false = some .ausgeschlossen := by
  decide +kernel

/-! ## Finanzamt -/

open PSG.UmwandlungUebergang ZPO.UebergangRegel in
/-- **Frage:** Sie sitzen im Stiftungsvorstand und haben beschlossen, dass zwei Enkel des Stifters Geld bekommen. Müssen Sie das jemandem melden?
    **Antwort:** Ja, sofort und elektronisch dem Finanzamt für Großbetriebe. Verschweigen Sie beide, drohen bis zu 40.000 Euro Strafe. (§ 5, § 42 PSG) -/
theorem frage_privatstiftung_meldung_finanzamt :
    meldepflicht (kt 2026 3 2) .durchVorstand = .besteht ∧ meldungAn (kt 2026 3 2) = some .fuerGrossbetriebe ∧
    hoechsteGeldstrafe (kt 2026 3 2) 2 false false = some 40000 := by
  decide

end AustrianLawLean.Fragen.Privatstiftung
