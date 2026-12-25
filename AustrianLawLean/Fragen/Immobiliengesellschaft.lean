import AustrianLawLean.GrEStG.Anteile
import AustrianLawLean.EStG.Vermietung
import AustrianLawLean.UStG.Vermietung
import AustrianLawLean.PSG.Privatstiftung

/-!
# Fragen: Immobilien in Gesellschaften und Privatstiftungen

Beispielfragen an die Module von AP 23. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Immobiliengesellschaft

/-! ## Anteile an einer GmbH mit Zinshaus kaufen -/

open GrEStG.Anteile in
/-- **Frage:** Ich kaufe 80 Prozent der Anteile an einer GmbH, zu deren Vermögen ein Zinshaus in Wien
    gehört, allein und nicht über andere Gesellschaften. Löst das Grunderwerbsteuer aus, obwohl das
    Haus der GmbH bleibt?
    **Antwort:** Ja, seit 1. Juli 2025 genügen 75 Prozent der Anteile in einer Hand (§ 1 Abs 3 Z 2
    GrEStG); vorher waren es 95 Prozent. -/
theorem frage_achtzig_prozent_der_anteile :
    z2 true 0 [800] false = true := by
  decide

open GrEStG.Anteile in
/-- **Frage:** Löst der Kauf von nur 70 Prozent der Anteile an derselben GmbH für sich schon
    Grunderwerbsteuer nach § 1 Abs 3 aus?
    **Antwort:** Nein, weder die Anteilsvereinigung (Z 2, 75 Prozent) noch ein Gesellschafterwechsel
    (Z 1, ebenfalls 75 Prozent) ist erfüllt; es zählt aber jeder weitere Übergang binnen sieben Jahren
    mit. -/
theorem frage_siebzig_prozent_der_anteile :
    z2 true 0 [700] false = false ∧ z1 true 0 [⟨0, 700, false⟩] = false := by
  decide

open GrEStG.Anteile in
/-- **Frage:** Das Haus hat einen Grundstückswert von 800 000 Euro und einen gemeinen Wert von
    1 000 000 Euro, die GmbH vermietet nur. Wenn ein Fremder 80 Prozent der Anteile kauft: Sind es 35 000
    Euro Grunderwerbsteuer?
    **Antwort:** Ja, 3,5 Prozent vom gemeinen Wert, weil die GmbH eine Immobiliengesellschaft ist und
    nicht alle Gesellschafter zum begünstigten Personenkreis gehören (§ 4 Abs 4, § 7 Abs 1 Z 2 lit c). -/
theorem frage_steuer_fremder_kaeufer :
    steuer ⟨80000000, 100000000, ⟨1000, 1000, .offen⟩, false⟩ ⟨2026, 3, 1⟩ = some 3500000 := by
  decide

/-! ## Vermietung: Umsatzsteuer und Abschreibung -/

open UStG.Vermietung in
/-- **Frage:** Ich vermiete eine normale Wohnung. Kann ich bei dieser Vermietung zur Umsatzsteuer
    optieren (auf die Befreiung verzichten)?
    **Antwort:** Nein, die Vermietung für Wohnzwecke ist gar nicht befreit (§ 6 Abs 1 Z 16 UStG), sie
    unterliegt ohnehin 10 Prozent; eine Option gibt es nur bei befreiter Vermietung, etwa eines Büros. -/
theorem frage_option_bei_wohnung :
    optionZulaessig .wohnzwecke true = false ∧
    behandlung .wohnzwecke true true = .steuerpflichtig .zehn := by
  decide

open EStG.Vermietung in
/-- **Frage:** Ein vermietetes Wohnhaus im Privatvermögen hat einen Gebäudeanteil von 540 000 Euro, ich
    kann die Nutzungsdauer nicht nachweisen. Darf ich im dritten Jahr mehr als 8 100 Euro abschreiben?
    **Antwort:** Nein, ohne Nachweis sind es höchstens 1,5 Prozent im Jahr (§ 16 Abs 1 Z 8 lit d EStG);
    nur im ersten Jahr bis zum Dreifachen, im zweiten bis zum Zweifachen (bei nach dem 30. Juni 2020
    angeschafften Gebäuden). -/
theorem frage_afa_drittes_jahr :
    afaHoechstbetrag true .privatvermoegen 54000000 3 ≤ 810000 := by
  decide

/-! ## Privatstiftung -/

open PSG.Privatstiftung in
/-- **Frage:** Die Privatstiftung ist im Firmenbuch eingetragen. Der Stifter hat sich in der
    Stiftungserklärung nichts vorbehalten. Kann er sie trotzdem widerrufen?
    **Antwort:** Nein, nach dem Entstehen nur, wenn er sich den Widerruf vorbehalten hat (§ 34 PSG). -/
theorem frage_stifter_widerruf_ohne_vorbehalt :
    widerrufZulaessig ⟨true, false, false, false, false, true⟩ = false := by
  decide

end AustrianLawLean.Fragen.Immobiliengesellschaft
