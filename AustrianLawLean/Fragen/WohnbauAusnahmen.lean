import AustrianLawLean.TirWFG.Gleichstellung
import AustrianLawLean.TirWFG.Nutzung
import AustrianLawLean.VbgWBFG.Antragsberechtigung
import AustrianLawLean.KtnWBFG.Nutzung

/-!
# Fragen: Wohnbauförderung in Tirol, Vorarlberg und Kärnten (Ausnahmen, Gleichstellung, Vermieten, Fristen)

Beispielfragen an die Module `TirWFG.Gleichstellung`, `TirWFG.Nutzung`, `VbgWBFG.Antragsberechtigung` und `KtnWBFG.Nutzung`.
Die Antworten gelten im Modell und nur für die dort modellierten Voraussetzungen; ob eine Förderung tatsächlich gewährt wird,
sagen sie nicht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbauAusnahmen

open AustrianLawLean.Grundlagen (Datum)

/-! ## Tirol -/

open AustrianLawLean.TirWFG.Gleichstellung in
/-- **Frage:** Sie sind Unionsbürger, volljährig, und wohnen erst seit Kurzem in Tirol. Müssen Sie für eine Wohnbeihilfe in Tirol erst fünf Jahre dort gewohnt haben?
    **Antwort:** Nein. In Tirol sind volljährige, entscheidungsfähige Unionsbürger den Österreichern gleichgestellt. Die fünf Jahre gelten nur für andere Personen. Ob Sie die Wohnbeihilfe bekommen, hängt noch von den übrigen Voraussetzungen ab. -/
theorem frage_tirol_unionsbuerger :
    musterEwr.gleichgestellt ⟨2025, 3, 1⟩ = some .ja := by
  decide +kernel

open AustrianLawLean.TirWFG.Gleichstellung in
/-- **Frage:** Sie sind 21, Kind eines Unionsbürgers und bekommen von Ihren Eltern keinen Unterhalt. Sind Sie in Tirol noch als Angehöriger den Österreichern gleichgestellt?
    **Antwort:** Offen. Ohne Unterhalt endet die Gleichstellung als Angehöriger in Tirol mit dem 21. Geburtstag. Es bleiben andere Gründe, etwa Ihre eigene EU-Staatsbürgerschaft oder ein Staatsvertrag. -/
theorem frage_tirol_kind_21 :
    musterKind21.gleichgestellt ⟨2025, 3, 1⟩ = some .offen := by
  decide +kernel

open AustrianLawLean.TirWFG.Nutzung in
/-- **Frage:** Sie haben in Tirol am 1. September 2025 Ihre geförderte Wohnung bezogen und brauchen die alte aus keinem Ausnahmegrund. Genügt es, sie am 2. März 2026 aufzugeben?
    **Antwort:** Ja. In Tirol haben Sie dafür sechs Monate. Sie enden rechnerisch an einem Sonntag, daher reicht der folgende Montag. Am 3. März wäre es zu spät. -/
theorem frage_tirol_alte_wohnung :
    aufgabeRechtzeitig ⟨2025, 9, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧ aufgabeRechtzeitig ⟨2025, 9, 1⟩ ⟨2026, 3, 3⟩ = some .nein := by
  decide +kernel

open AustrianLawLean.TirWFG.Nutzung in
/-- **Frage:** Dürfen Sie Ihre geförderte Wohnung in Tirol an eine begünstigte Person vermieten, die nicht Österreicherin ist?
    **Antwort:** Offen. Eine Staatsbürgerschaft braucht die Mieterin in Tirol nicht, sie muss nur begünstigt sein. Ob Sie vermieten dürfen, hängt aber von weiteren Regeln und Ihrer Zusicherung ab. Nutzen weder Sie noch Ihnen nahestehende Personen die Wohnung selbst, ist der Förderungskredit zu kündigen, außer bei vorübergehender Abwesenheit aus wichtigem Grund. -/
theorem frage_tirol_vermieten :
    mieterImKreis .wohnung (.person .ja) false ⟨2025, 3, 1⟩ = some .ja ∧
    erwerberImKreis .wohnung (.person .ja .nein) ⟨2025, 3, 1⟩ = some .nein := by
  decide +kernel

/-! ## Vorarlberg -/

open AustrianLawLean.VbgWBFG.Antragsberechtigung in
/-- **Frage:** Ihre Gemeinde in Vorarlberg will ein neues Wohnheim vom Bauträger kaufen. Wird dieser Kauf gefördert?
    **Antwort:** Offen. Für Gemeinden in Vorarlberg nennt das Gesetz beim Wohnheim nur die Errichtung, nicht den Ersterwerb. Ausdrücklich verboten ist die Förderung damit aber nicht. Das Land kann im Einzelfall Ausnahmen zulassen. -/
theorem frage_vbg_gemeinde_wohnheim :
    inAbs2Genannt .gemeinde .wohnheim .ersterwerb ⟨2025, 3, 1⟩ = some false := by
  decide +kernel

open AustrianLawLean.VbgWBFG.Antragsberechtigung in
/-- **Frage:** Sie kaufen 2026 in Vorarlberg vom Errichter eine Wohnung, deren Fertigstellung am 4. April 2022 gemeldet wurde. Gilt Ihr Kauf noch als Ersterwerb?
    **Antwort:** Offen. Die Frist von drei Jahren ist abgelaufen. In Härtefällen kann in Vorarlberg aber eine Ausnahme zugelassen werden. Das gilt für Häuser, deren Benützung ab 2002 bewilligt wurde. -/
theorem frage_vbg_ersterwerb_spaet :
    ersterwerb true true false ⟨2022, 4, 4⟩ ⟨2026, 1, 1⟩ = some .offen := by
  decide +kernel

open AustrianLawLean.VbgWBFG.Antragsberechtigung in
/-- **Frage:** Ihr Neubaukredit ist noch nicht zurückgezahlt. Dürfen Sie Ihr gefördertes Haus in Vorarlberg verkaufen, ohne das Land zu fragen?
    **Antwort:** Nein. In Vorarlberg brauchen Sie dafür die schriftliche Zustimmung der Landesregierung. Das gilt für Förderungen ab 1989. -/
theorem frage_vbg_verkauf :
    zustimmungNoetig true ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ = some .ja := by
  decide +kernel

/-! ## Kärnten -/

open AustrianLawLean.KtnWBFG.Nutzung in
/-- **Frage:** Sie müssen aus zwingenden beruflichen Gründen drei Jahre weg. Erfüllen Sie in Kärnten die Voraussetzungen, Ihre geförderte Wohnung befristet an eine begünstigte Person zu vermieten?
    **Antwort:** Ja, wenn der Antrag begründet ist, niemand aus Ihrem Haushalt die Wohnung nutzen kann und die Person Ihnen nicht nahesteht. Das Entgelt darf den Kategoriemietzins A nicht übersteigen. Ob Kärnten genehmigt, bleibt Ermessen. Das gilt für Förderungen, die nach dem 1. Jänner 2018 beantragt wurden. -/
theorem frage_ktn_vermieten :
    vermietungVoraussetzungen musterVermietung ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩ = some .ja := by
  decide +kernel

open AustrianLawLean.KtnWBFG.Nutzung in
/-- **Frage:** Sie haben 2025 in Kärnten eine geförderte Wohnung bezogen, und Ihre volljährige Tochter wohnt in der alten. Dürfen Sie die alte Wohnung ohne Weiteres behalten?
    **Antwort:** Nein. In Kärnten gilt die Ausnahme nur bei einer Dienstnehmerwohnung von selbst. Jede andere Ausnahme braucht die Zustimmung des Landes. -/
theorem frage_ktn_alte_wohnung :
    aufgabePflicht false false .nein true ⟨2023, 1, 1⟩ ⟨2025, 6, 1⟩ = some .ja := by
  decide +kernel

open AustrianLawLean.KtnWBFG.Nutzung in
/-- **Frage:** Sie haben 2023 in Kärnten eine Förderung für Wohnungseigentum beantragt. Können Sie die zweite geförderte Wohnung für Ihre Ehefrau nehmen?
    **Antwort:** Nein. In Kärnten darf eine zweite Wohnung einer nahestehenden Person dienen, aber nicht dem Ehegatten, dem eingetragenen Partner oder dem Lebensgefährten. -/
theorem frage_ktn_zweite_wohnung :
    zweiteWohnungFuer .ehegatte ⟨2023, 1, 1⟩ ⟨2025, 3, 1⟩ = some false := by
  decide +kernel

end AustrianLawLean.Fragen.WohnbauAusnahmen
