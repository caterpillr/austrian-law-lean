import AustrianLawLean.KtnFLG.Plan
import AustrianLawLean.KtnFLG.Flurbereinigung
import AustrianLawLean.BgldFLG.Plan
import AustrianLawLean.BgldFLG.Flurbereinigung

/-!
# Fragen: Zusammenlegung in Kärnten und im Burgenland (Nachbewertung, Ausgleich, Wald, Flurbereinigung)

Beispielfragen an die Module `KtnFLG.Plan`, `KtnFLG.Flurbereinigung`, `BgldFLG.Plan` und `BgldFLG.Flurbereinigung`. Die
Antworten gelten im Modell und für den 28. Dezember 2026 (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FlurbereinigungPlan

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.KtnFLG.Plan in
/-- **Frage:** In Kärnten ist Ihr neues Grundstück unvermeidbar besonders ungünstig in der Größe (sehr klein), sonst aber gut geformt, und nichts gleicht den
    Nachteil aus. Muss das bei der Bewertung abgezogen werden?
    **Antwort:** Ja. In Kärnten zählt neben der Form auch die Größe. -/
theorem frage_ktn_kleines_grundstueck : wertabschlag ⟨2026, 12, 28⟩ .ja .nein .ja .nein = .ja := by decide

open AustrianLawLean.BgldFLG.Plan in
/-- **Frage:** Im Burgenland hatten Sie schon vor der Zusammenlegung ein ebenso ungünstig geformtes Grundstück. Bekommen Sie
    für das neue, unvermeidbar ungünstig geformte einen Abschlag?
    **Antwort:** Nein. Der Abschlag gilt nur, wenn Sie vorher keine derart ungünstige Form hatten. -/
theorem frage_bgld_alte_form : wertabschlag ⟨2026, 12, 28⟩ .ja .ja .ja = .nein := by decide

open AustrianLawLean.BgldFLG.Plan in
/-- **Frage:** Im Burgenland steigt der Bodenwert Ihres neuen Grundstücks erst, nachdem Sie es übernommen haben, und zwar durch
    gemeinsame Anlagen. Müssen Sie dafür etwas zahlen?
    **Antwort:** Ja. Die Änderung wird gesondert in Geld ausgeglichen, eine Steigerung zahlen Sie an die
    Zusammenlegungsgemeinschaft. -/
theorem frage_bgld_wertsteigerung :
    bodenwertaenderung ⟨2026, 12, 28⟩ true false ⟨2026, 10, 1⟩ (some ⟨2026, 9, 1⟩) = some .inGeld ∧
      geldfluss ⟨2026, 12, 28⟩ true true = some .anGemeinschaft := by decide

open AustrianLawLean.KtnFLG.Plan in
/-- **Frage:** In Kärnten können Sie Ihr neues Grundstück zunächst nur sehr schwer bewirtschaften, stellen aber keinen Antrag.
    Muss die Zusammenlegungsgemeinschaft den Nachteil ausgleichen?
    **Antwort:** Nein. In Kärnten gibt es den Ausgleich nur auf Antrag. -/
theorem frage_ktn_ohne_antrag : nachteilsausgleich ⟨2026, 12, 28⟩ .ja false = .nein := by decide

open AustrianLawLean.BgldFLG.Plan in
/-- **Frage:** Dasselbe im Burgenland: Muss die Gemeinschaft ausgleichen, auch wenn Sie keinen Antrag stellen?
    **Antwort:** Ja. Das burgenländische Gesetz nennt an dieser Stelle keinen Antrag. -/
theorem frage_bgld_ohne_antrag : nachteilsausgleich ⟨2026, 12, 28⟩ .ja = .ja := by decide

open AustrianLawLean.KtnFLG.Flurbereinigung in
/-- **Frage:** Bei einer Waldzusammenlegung in Kärnten soll Ihr Wirtschaftswald von einem Hektar auf 4 999 Quadratmeter
    schrumpfen. Geht das ohne Ihre Zustimmung?
    **Antwort:** Nein. Eine Änderung um mehr als die Hälfte braucht Ihre Zustimmung. -/
theorem frage_ktn_halber_wald : wirtschaftswaldAenderung ⟨2026, 12, 28⟩ 10000 4999 false = some false := by decide

open AustrianLawLean.BgldFLG.Flurbereinigung in
/-- **Frage:** Im Burgenland gelten für die Waldzusammenlegung Nutzungsbeschränkungen. Kann Ihnen aus einem wichtigen Grund, der
    nichts mit dem Forstschutz zu tun hat, eine Ausnahme bewilligt werden?
    **Antwort:** Nein. Im Burgenland zählen nur wichtige Gründe des Forstschutzes, in Kärnten auch andere. -/
theorem frage_bgld_ausnahme : ausnahmeBewilligbar ⟨2026, 12, 28⟩ .nein .ja = .nein := by decide

open AustrianLawLean.KtnFLG.Flurbereinigung in
/-- **Frage:** Sie und Ihre Nachbarin tauschen in Kärnten in einem Flurbereinigungsvertrag Grundstücke, den die Agrarbehörde mit
    Bescheid für die Flurbereinigung erforderlich erklärt hat. Eine Bank, die ein Recht
    daran hat, stimmt nicht zu, hätte aber keinen erheblichen Nachteil. Scheitert der Tausch an der fehlenden Zustimmung der Bank?
    **Antwort:** Nein. Die Agrarbehörde ersetzt die fehlende Einwilligung durch Bescheid. -/
theorem frage_ktn_tausch : grundbuchHandlung ⟨2026, 12, 28⟩ .vertragVerbuecherungsfaehig false true .nein = some .einwilligungErsetzen := by decide

open AustrianLawLean.KtnFLG.Flurbereinigung in
/-- **Frage:** Kann in Kärnten statt der großen Zusammenlegung nur eine Flurbereinigung durchgeführt werden, wenn sie bloß eine
    Zwischenlösung bis zu einer späteren Zusammenlegung ist?
    **Antwort:** Ja, sie kommt in Betracht, wenn die Zwischenlösung zweckmäßig ist und die Ziele des Gesetzes (§ 1) berücksichtigt sind. Eine Pflicht der Behörde ist das nicht. -/
theorem frage_ktn_zwischenloesung :
    flurbereinigung ⟨2026, 12, 28⟩ { Flurverfassung.Plan.musterVorhaben with zwischenloesung := .ja } .ja = .ja := by decide

end AustrianLawLean.Fragen.FlurbereinigungPlan
