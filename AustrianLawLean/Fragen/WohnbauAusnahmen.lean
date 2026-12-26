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
/-- **Frage:** Ich bin Unionsbürger, 30 Jahre alt, und wohne erst seit Kurzem in Tirol. Muss ich für eine Wohnbeihilfe nach dem
    Tiroler Wohnbauförderungsgesetz erst fünf Jahre hier gewohnt haben?
    **Antwort:** Nein: § 17a Abs 1 TWFG 1991 stellt volljährige, entscheidungsfähige Unionsbürger den Österreichern gleich, und die
    fünf Jahre in § 17 Abs 4 gelten nur für „andere“ Personen (Stand März 2025; Lesart: Die Gleichstellung wirkt auch bei den
    Beihilfen). Das ist eine Voraussetzung, noch keine Zusage. -/
theorem frage_tirol_unionsbuerger :
    musterEwr.gleichgestellt ⟨2025, 3, 1⟩ = some .ja := by
  decide +kernel

open AustrianLawLean.TirWFG.Gleichstellung in
/-- **Frage:** Ich bin Kind eines Unionsbürgers, 21 Jahre alt und bekomme von meinen Eltern keinen Unterhalt. Bin ich in Tirol
    weiterhin den Österreichern gleichgestellt?
    **Antwort:** Offen. Als Angehöriger nach § 17a Abs 1 lit b endet die Gleichstellung ohne Unterhalt mit dem 21. Geburtstag.
    Es bleiben andere Gründe, etwa Unionsrecht oder ein Staatsvertrag nach Abs 3 (und lit a, wenn Sie selbst EU-, EWR- oder
    Schweizer Bürger sind). -/
theorem frage_tirol_kind_21 :
    musterKind21.gleichgestellt ⟨2025, 3, 1⟩ = some .offen := by
  decide +kernel

open AustrianLawLean.TirWFG.Nutzung in
/-- **Frage:** Ich habe in Tirol am 1. September 2025 meine geförderte Wohnung bezogen. Meine alte Wohnung brauche ich aus
    keinem der genannten Gründe. Reicht es, sie bis 2. März 2026 aufzugeben?
    **Antwort:** Ja. Die sechs Monate nach § 18 Abs 3 enden rechnerisch am Sonntag, dem 1. März 2026, und rücken auf Montag
    (Lesart: die Fristregel des § 903 ABGB). Am 3. März wäre es zu spät. Eine Ausnahme kann das Land zulassen (die Gründe im
    Gesetz sind nur Beispiele). -/
theorem frage_tirol_alte_wohnung :
    aufgabeRechtzeitig ⟨2025, 9, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧ aufgabeRechtzeitig ⟨2025, 9, 1⟩ ⟨2026, 3, 3⟩ = some .nein := by
  decide +kernel

open AustrianLawLean.TirWFG.Nutzung in
/-- **Frage:** Darf ich meine geförderte Wohnung in Tirol an eine begünstigte Person vermieten, die nicht Österreicherin ist?
    **Antwort:** Offen. Die Mieterin oder der Mieter braucht keine Staatsbürgerschaft, es genügt, begünstigt zu sein (§ 18 Abs 5
    TWFG 1991). Ob Sie überhaupt vermieten dürfen, hängt aber an weiteren Regeln: Nutzen weder Sie noch Ihnen nahestehende Personen
    eine für Ihre eigene Nutzung bestimmte Wohnung, ist der Förderungskredit zu kündigen, außer bei vorübergehender Abwesenheit aus
    wichtigem Grund (§ 23 Abs 2 lit a); auch die Zusicherung kann Grenzen setzen. An eine Privatperson verkaufen dürfen Sie nur, wenn
    sie begünstigt und österreichisch oder gleichgestellt ist. -/
theorem frage_tirol_vermieten :
    mieterImKreis .wohnung (.person .ja) false ⟨2025, 3, 1⟩ = some .ja ∧
    erwerberImKreis .wohnung (.person .ja .nein) ⟨2025, 3, 1⟩ = some .nein := by
  decide +kernel

/-! ## Vorarlberg -/

open AustrianLawLean.VbgWBFG.Antragsberechtigung in
/-- **Frage:** Fördert Vorarlberg eine Gemeinde, die ein neues Wohnheim vom Bauträger kauft?
    **Antwort:** Offen. Vorgesehen ist dieser Fall nicht, ein ausdrückliches Verbot steht aber nicht im Gesetz. § 3 Abs 2 lit b nennt für Gemeinden beim Wohnheim nur die
    Errichtung; der Ersterwerb ist nur bei Mietwohnungen genannt. Ausnahmen im Einzelfall sind möglich (§ 18 Abs 4). -/
theorem frage_vbg_gemeinde_wohnheim :
    inAbs2Genannt .gemeinde .wohnheim .ersterwerb ⟨2025, 3, 1⟩ = some false := by
  decide +kernel

open AustrianLawLean.VbgWBFG.Antragsberechtigung in
/-- **Frage:** Die Fertigstellung des Hauses wurde der Baubehörde am 4. April 2022 gemeldet. Ich kaufe die Wohnung vom
    Errichter erst 2026. Ist mein Kauf in Vorarlberg noch ein Ersterwerb?
    **Antwort:** Offen. Die drei Jahre nach § 3 Abs 3 sind abgelaufen (angenommen, das Haus hat erst nach 2001 die Benützungsbewilligung erhalten), aber die Richtlinien oder das Land im Einzelfall können
    in Härtefällen eine Ausnahme zulassen (§ 18 Abs 3 lit b und Abs 4). -/
theorem frage_vbg_ersterwerb_spaet :
    ersterwerb true true false ⟨2022, 4, 4⟩ ⟨2026, 1, 1⟩ = some .offen := by
  decide +kernel

open AustrianLawLean.VbgWBFG.Antragsberechtigung in
/-- **Frage:** Darf ich mein gefördertes Haus in Vorarlberg verkaufen, ohne das Land zu fragen, obwohl der Neubaukredit noch
    nicht zurückgezahlt ist?
    **Antwort:** Nein. Solange Neubaukredite nicht zurückgezahlt sind, braucht die Eigentumsübertragung die schriftliche
    Zustimmung der Landesregierung (§ 20 Abs 2, Stand seit 1. April 2021; angenommen, die Förderung wurde ab 1989 gewährt). -/
theorem frage_vbg_verkauf :
    zustimmungNoetig true ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ = some .ja := by
  decide +kernel

/-! ## Kärnten -/

open AustrianLawLean.KtnWBFG.Nutzung in
/-- **Frage:** Ich muss aus zwingenden beruflichen Gründen für drei Jahre weg und möchte meine geförderte Wohnung in Kärnten
    befristet an eine begünstigte Person vermieten. Die Förderung habe ich nach dem 1. Jänner 2018 beantragt. Sind die
    Voraussetzungen erfüllt?
    **Antwort:** Ja, wenn der Antrag begründet ist, die Person Ihnen nicht nahesteht, niemand aus Ihrem Haushalt die Wohnung
    nutzen kann und das Entgelt den Kategoriemietzins A nicht übersteigt. Ob das Land genehmigt, ist sein Ermessen („kann“,
    § 33). Laufende Zuschüsse können davon betroffen sein (hier nicht geprüft). -/
theorem frage_ktn_vermieten :
    vermietungVoraussetzungen musterVermietung ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩ = some .ja := by
  decide +kernel

open AustrianLawLean.KtnWBFG.Nutzung in
/-- **Frage:** Ich habe in Kärnten 2025 eine geförderte Wohnung bezogen (Förderung 2023 beantragt). Meine volljährige Tochter wohnt in der alten Wohnung. Darf
    ich sie ohne Weiteres behalten?
    **Antwort:** Nein. Anders als bei einer Dienstnehmerwohnung braucht jede Ausnahme die Zustimmung des Landes (§ 5 Z 21 lit d
    K-WBFG 2017); ohne sie bleibt die Pflicht zur Aufgabe binnen einem halben Jahr. -/
theorem frage_ktn_alte_wohnung :
    aufgabePflicht false false .nein true ⟨2023, 1, 1⟩ ⟨2025, 6, 1⟩ = some .ja := by
  decide +kernel

open AustrianLawLean.KtnWBFG.Nutzung in
/-- **Frage:** Kann ich in Kärnten die zweite geförderte Wohnung (Förderung 2023 beantragt) für meine Ehefrau nehmen?
    **Antwort:** Nein, jedenfalls nicht bei der Förderung der Errichtung von Eigentum. § 14 Abs 2 erlaubt für die zweite Wohnung eine nahestehende begünstigte Person, aber ausdrücklich nicht
    Ehegatten, eingetragene Partner oder Lebensgefährten. -/
theorem frage_ktn_zweite_wohnung :
    zweiteWohnungFuer .ehegatte ⟨2023, 1, 1⟩ ⟨2025, 3, 1⟩ = some false := by
  decide +kernel

end AustrianLawLean.Fragen.WohnbauAusnahmen
