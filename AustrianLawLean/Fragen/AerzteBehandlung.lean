import AustrianLawLean.AerzteG.Ordinationspflichten
import AustrianLawLean.AerzteG.Verschwiegenheit
import AustrianLawLean.AerzteG.Behandlungspflichten
import AustrianLawLean.AerzteG.LaienUebertragung
import AustrianLawLean.AerzteG.Dokumentation
import AustrianLawLean.AerzteG.Aufzeichnungen
import AustrianLawLean.AerzteG.Erloeschen
import AustrianLawLean.AerzteG.Haftpflicht

/-!
# Fragen: Bei der Ärztin und in der Ordination

Fragen an die Module zu §§ 45 bis 65 Ärztegesetz 1998. Die Antworten gelten für die Fassungen, die am 1. Jänner 2027 in Kraft sind.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: 12 Fragen zu Werbung, Zuweisung, Schweigepflicht, Hilfspersonen, Angehörigen, Rücktritt, Unterlagen, Praxisschluss, Haftpflicht | `frage_aerzteg_werbung`, `frage_aerzteg_zuweisungsverguetung`, `frage_aerzteg_schweigepflicht`, `frage_aerzteg_hilfsperson`, `frage_aerzteg_angehoerige_insulin`, `frage_aerzteg_ruecktritt`, `frage_aerzteg_aufbewahrung_fuenf_jahre`, `frage_aerzteg_nachfolger_verwendung`, `frage_aerzteg_praxisschluss`, `frage_aerzteg_verzicht_weiterbehandlung`, `frage_aerzteg_versicherung_auskunft`, `frage_aerzteg_direktanspruch`

set_option autoImplicit false

namespace AustrianLawLean.Fragen.AerzteBehandlung

open AustrianLawLean.AerzteG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Werbung und Zuweisung -/

/-- **Frage:** In Österreich: Ein Arzt wirbt mit einer Behauptung über seine Behandlung, die nicht stimmt. Darf er das?
    **Antwort:** Nein. Unwahre, unsachliche oder das Ansehen des Standes schädigende Informationen sind verboten, auch für Gruppenpraxen
    und andere Personen (§ 53 Abs 1 und 3). Wer Berufspflichten verletzt, begeht ein Disziplinarvergehen (§ 136 Abs 1). Melden Sie die
    Werbung der Ärztekammer; hat Sie die Behauptung Geld gekostet, lassen Sie sich beraten, etwa bei der Patientenanwaltschaft. -/
theorem frage_aerzteg_werbung :
    Ordinationspflichten.informationVerboten .nein .ja .nein = .ja := by
  decide

/-- **Frage:** In Österreich: Darf eine Ärztin Geld dafür verlangen, dass sie Sie an eine bestimmte Praxis oder ein Labor weiterschickt?
    **Antwort:** Nein. Für die Zuweisung von Kranken darf sie weder für sich noch für andere eine Vergütung nehmen oder versprechen lassen
    (§ 53 Abs 2). Ein solches Geschäft ist nichtig, und was darauf gezahlt wurde, kann zurückgefordert werden. Verlangen Sie das
    Geld schriftlich zurück und melden Sie den Fall der Ärztekammer. Ihr normales Honorar für die Behandlung ist damit nicht gemeint. -/
theorem frage_aerzteg_zuweisungsverguetung :
    Ordinationspflichten.zuweisungsverguetungVerboten true = .ja ∧
    Ordinationspflichten.zurueckforderbar true true = .ja := by
  decide

/-! ## Schweigepflicht, Hilfspersonen, Angehörige -/

/-- **Frage:** In Österreich: Ihr Arbeitgeber ruft die Ärztin an und will wissen, woran Sie leiden. Sie haben nichts erlaubt, und keine gesetzliche
Ausnahme greift. Darf sie es sagen?
    **Antwort:** Nein. Die Verschwiegenheit gilt (§ 54 Abs 1). Soll die Ärztin Auskunft geben, müssen Sie sie davon entbinden (Abs 2 Z 3).
    Gesetzliche Meldepflichten und die anderen Ausnahmen des Abs 2 gehen auch ohne Ihre Erlaubnis. -/
theorem frage_aerzteg_schweigepflicht :
    Verschwiegenheit.offenbarung Verschwiegenheit.keinGrund = .verschwiegenheitGilt := by
  decide

/-- **Frage:** In Österreich: Die Hilfskraft einer Ordination soll ohne Aufsicht der Ärztin eine Leistung für sie erbringen. Geht das?
    **Antwort:** Nein. Hilfspersonen dürfen nur nach genauen Anordnungen und unter ständiger Aufsicht mithelfen (§ 49 Abs 2).
    Anders ist es, wenn die Ärztin eine Tätigkeit an Angehörige eines Gesundheitsberufs überträgt: Die Aufsicht entfällt dann, wenn
    dessen Regeln keine verlangen (§ 49 Abs 3). -/
theorem frage_aerzteg_hilfsperson :
    Behandlungspflichten.ausfuehrungZulaessig (.hilfsperson true false) = false ∧
    Behandlungspflichten.aufsichtEntfaellt true false = .ja := by
  decide

/-- **Frage:** In Österreich: Sie leben zu Hause. Darf Ihre Hausärztin Ihrer Tochter zeigen, wie sie Ihnen Insulin spritzt, und ihr das übertragen?
    **Antwort:** Ja, außer in einem Heim oder einer anderen Einrichtung (dort grundsätzlich nicht). Die Ärztin muss Ihre Tochter vorher anleiten,
    sich von ihren Fähigkeiten überzeugen und gesondert darauf hinweisen, dass sie ablehnen kann (§ 50a Abs 1); berufsmäßig darf die
    Tochter es nicht tun (Abs 2). Haben Sie eine 24-Stunden-Betreuung, kann die Ärztin es auch der Betreuungskraft schriftlich und
    befristet übertragen (§ 50b), daneben kommt Hauskrankenpflege in Betracht (§ 49 Abs 3). Bitten Sie die Ärztin um die Anleitung. -/
theorem frage_aerzteg_angehoerige_insulin :
    LaienUebertragung.anNahepersonErlaubt .angehoerige false false ⟨true, true, true⟩ = true := by
  decide

/-! ## Behandlung beenden -/

/-- **Frage:** In Österreich: Darf Ihr Hausarzt die Behandlung beenden?
    **Antwort:** Ja. Er muss den Rücktritt Ihnen oder den Pflegenden rechtzeitig mitteilen, wenn nötig auch Ihrer Aufenthaltsgemeinde
    (§ 50 Abs 1). Bei drohender Lebensgefahr darf er die Erste Hilfe nicht verweigern (§ 48). Hat er einen Kassenvertrag, kann
    dieser ihn stärker binden; fragen Sie dann bei Ihrer Krankenkasse nach. Suchen Sie gleich eine andere Praxis und verlangen Sie eine
    Kopie Ihrer Unterlagen (§ 51 Abs 1). -/
theorem frage_aerzteg_ruecktritt :
    Behandlungspflichten.ruecktrittOrdnungsgemaess true false false .ja = .ja := by
  decide

/-- **Frage:** In Österreich: Ihre Ärztin hat auf ihre Berufsberechtigung verzichtet. Darf sie Sie als Bekannten noch behandeln?
    **Antwort:** Nein. Nach dem Verzicht darf sie nur noch sich selbst, Partner und Familie behandeln, sonstige Verwandte nur bei gemeinsamem
    Haushalt (§ 59 Abs 7). Wechseln Sie zu einer anderen Praxis und lassen Sie sich eine Kopie Ihrer Unterlagen geben. -/
theorem frage_aerzteg_verzicht_weiterbehandlung :
    Erloeschen.darfNochBehandeln .verzicht .fremd = false ∧ Erloeschen.darfNochBehandeln .verzicht .geradeLinie = true := by
  decide

/-! ## Unterlagen -/

/-- **Frage:** In Österreich: Ihre Behandlung endete am 1. Jänner 2027. Darf die Ärztin Ihre Unterlagen am 1. Jänner 2032 vernichten?
    **Antwort:** Nein. Die Dokumentation ist mindestens zehn Jahre aufzubewahren (§ 51 Abs 3). Andere Vorschriften können länger verlangen.
    Wollen Sie eine Kopie, verlangen Sie sie: Die erste ist gratis (§ 51 Abs 1). -/
theorem frage_aerzteg_aufbewahrung_fuenf_jahre :
    Dokumentation.vernichtungZulaessig ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = false := by
  decide +kernel

/-- **Frage:** In Österreich: Eine neue Ärztin übernimmt die Praxis samt Ihren Unterlagen. Darf sie diese ohne Ihre Einwilligung für Ihre
Behandlung verwenden?
    **Antwort:** Nein. Die Nachfolgerin übernimmt die Dokumentation und bewahrt sie auf, verwenden darf sie sie nur mit Ihrer Einwilligung
    (§ 51 Abs 4). Wollen Sie, dass sie darauf zurückgreift, sagen Sie ihr das ausdrücklich. -/
theorem frage_aerzteg_nachfolger_verwendung :
    Aufzeichnungen.nachfolgerDarfVerwenden false = .nein := by
  decide

/-- **Frage:** In Österreich: Die Praxis Ihrer Ärztin schließt ohne Nachfolge. Bleiben Ihre Unterlagen bei ihr?
    **Antwort:** Ja. Sie muss sie für die restliche Aufbewahrungszeit selbst aufbewahren (§ 51 Abs 4). Stirbt sie, ohne dass jemand nachfolgt,
    übergeben die Erben sie an das Amt der Landesregierung oder eine von ihm benannte Stelle (§ 51 Abs 5). Sie können eine erste Kopie
    gratis verlangen (§ 51 Abs 1). -/
theorem frage_aerzteg_praxisschluss :
    Aufzeichnungen.verwahrer false false false = .bisheriger ∧
    Aufzeichnungen.verwahrer false false true = .amtDerLandesregierung := by
  decide

/-! ## Haftpflichtversicherung -/

/-- **Frage:** In Österreich: Sie wollen wissen, bei wem Ihr Arzt haftpflichtversichert ist, und fragen ihn. Muss er Auskunft geben?
    **Antwort:** Ja. Er muss Ihnen oder Ihrem gesetzlichen Vertreter Auskunft über die Versicherung geben, insbesondere den Versicherer nennen
    (§ 52d Abs 7). Wenn nötig, gibt auch die Ärztekammer Auskunft. Fragen Sie schriftlich, dann haben Sie einen Nachweis. -/
theorem frage_aerzteg_versicherung_auskunft :
    Haftpflicht.auskunftGeschuldet true true = .ja := by
  decide

/-- **Frage:** In Österreich: Ihnen steht nach einem Behandlungsfehler Schadenersatz zu. Können Sie ihn auch beim Haftpflichtversicherer der Ärztin
verlangen?
    **Antwort:** Ja, im Rahmen des Versicherungsvertrags; Versicherer und Ärztin haften gemeinsam (§ 52d Abs 6). Fragen Sie nach dem Versicherer
    (§ 52d Abs 7). Eine schriftliche Bitte um Vermittlung an die Patientenanwaltschaft oder eine ärztliche Schlichtungsstelle hemmt die
    Verjährung, höchstens 18 Monate (§ 58a). -/
theorem frage_aerzteg_direktanspruch :
    Haftpflicht.direktanspruch true true = .ja := by
  decide

end AustrianLawLean.Fragen.AerzteBehandlung
