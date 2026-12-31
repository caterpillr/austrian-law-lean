import AustrianLawLean.ASVG.Heilmittelabgabe350
import AustrianLawLean.ASVG.Kostenerstattung
import AustrianLawLean.ASVG.Krankenbehandlung133
import AustrianLawLean.ASVG.Schiedskommissionen344

/-!
# Fragen: Kassenvertrag, Wahlarzt und Rezept

Beispielfragen an die Module `ASVG/Kostenerstattung.lean` (§ 131 ASVG), `ASVG/Krankenbehandlung133.lean` (§ 131a ASVG), `ASVG/Einzelvertrag343.lean` (§ 343 ASVG),
`ASVG/Schiedskommissionen344.lean` (§ 348 ASVG) und `ASVG/Heilmittelabgabe350.lean` (§ 350 ASVG). Wo der Text schweigt, ist
die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.Kassenvertrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-! ## Arzt ohne Kassenvertrag -/

/-- **Frage:** Ihre Ärztin in Österreich hat keinen Kassenvertrag, andere Ärzte haben weiter Verträge. Bekommen Sie das Honorar zum Teil ersetzt?
    **Antwort:** Ja, wenn sie behandeln darf. Ihre Kasse erstattet 80 % dessen, was sie bei einer Vertragsärztin bezahlt hätte, höchstens aber das bezahlte Honorar (§ 131 ASVG). Den Rest zahlen Sie selbst. Gibt es dagegen gar keine Verträge, bekommen Sie außerhalb der Kasseneinrichtungen so viel wie vorher bei Wahlärzten, und die Kasse darf das erhöhen (§ 131a ASVG). -/
theorem frage_wahlarzt_erstattung :
    Kostenerstattung.erstattung .wahlarzt true false 80 6000 12000 = .erstattung 4800 ∧
    Kostenerstattung.erstattung .wahlarzt true false 80 6000 3000 = .erstattung 3000 ∧
    Kostenerstattung.selbstbehalt 12000 4800 = 7200 ∧
    Krankenbehandlung133.erstattung131a true 4800 none = some 4800 := by decide

/-! ## Kasse und Ärzte einigen sich nicht -/

/-- **Frage:** Kasse und Ärztekammer in Österreich einigen sich nicht, und die Bundesschiedskommission setzt den alten Gesamtvertrag fest. Wie lange gilt der Kassenvertrag Ihrer Hausärztin dann noch?
    **Antwort:** Die Festsetzung gilt höchstens drei Monate ab der Entscheidung, bei einer Beschwerde unter Umständen länger. Mit ihrem Ablauf erlöschen die erfassten Kassenverträge (§ 348 ASVG). -/
theorem frage_vertragsloser_zustand :
    Schiedskommissionen344.geltungsende ⟨2027, 6, 30⟩ true (some ⟨⟨2027, 8, 10⟩, 3⟩) none = some ⟨2027, 11, 10⟩ ∧
    Schiedskommissionen344.einzelvertraegeErloschen true (some ⟨2027, 11, 10⟩) ⟨2027, 11, 11⟩ = some true := by decide +kernel

/-! ## Alter und Kündigung -/

/-- **Frage:** Eine Kassenärztin in Österreich wird am 17. Mai 2028 70 Jahre alt, und der Gesamtvertrag sieht weder eine niedrigere Altersgrenze noch eine Ausnahme vor. Endet ihr Kassenvertrag an diesem Geburtstag?
    **Antwort:** Nein. Er endet erst mit dem Ablauf des 30. Juni 2028, also am Ende des Kalendervierteljahres (§ 343 Abs 2 ASVG). -/
theorem frage_kassenvertrag_altersgrenze :
    Gesamtvertrag341.altersgrenzeJahre none true = some 70 ∧
    Einzelvertrag343.altersende ⟨1958, 5, 17⟩ 70 = some ⟨2028, 6, 30⟩ := by decide +kernel

/-- **Frage:** Darf eine österreichische Krankenkasse den Kassenvertrag eines Arztes ohne Grund kündigen, wenn ein Gesamtvertrag mit der Ärztekammer besteht?
    **Antwort:** Nein. Sie muss schriftlich die Gründe nennen, und es braucht wiederholte, nicht unerhebliche oder schwerwiegende Verletzungen der Pflichten (§ 343 Abs 4 ASVG). Der Arzt selbst braucht keinen Grund. -/
theorem frage_kuendigung_ohne_grund :
    Einzelvertrag343.kuendigungWirksam true { Einzelvertrag343.beispiel with schwerwiegend := nein } = some nein ∧
    Einzelvertrag343.kuendigungWirksam true
      { Einzelvertrag343.beispiel with wer := .arzt, schwerwiegend := nein, gruendeAngegeben := false } = some ja := by
  decide +kernel

/-! ## Rezept und Bewilligung -/

/-- **Frage:** Gilt in Österreich das Rezept eines Wahlarztes in der Apotheke von selbst wie ein Kassenrezept?
    **Antwort:** Nein. Ihre Kasse muss es zuerst bestätigen. Dazu müssen Sie anspruchsberechtigt sein, und das Mittel muss nach den Regeln zum sparsamen Verschreiben zulässig sein (§ 350 Abs 2 ASVG). -/
theorem frage_wahlarztrezept :
    Heilmittelabgabe350.verordnungZulaessig ⟨2027, 3, 1⟩ (.wahlarzt true true false) = some false ∧
    Heilmittelabgabe350.verordnungZulaessig ⟨2027, 3, 1⟩ (.wahlarzt true true true) = some true := by decide

/-- **Frage:** Ihr Medikament braucht in Österreich die chefärztliche Bewilligung. Müssen Sie diese selbst einholen?
    **Antwort:** Nein. Das muss die Person tun, die verschreibt. Sie darf es nicht auf Sie abwälzen (§ 350 Abs 3 ASVG). -/
theorem frage_bewilligung :
    Heilmittelabgabe350.bewilligungEinholen true = some .verordner ∧
    Heilmittelabgabe350.bewilligungEinholen true ≠ some .patient := by decide

end AustrianLawLean.Fragen.Kassenvertrag
