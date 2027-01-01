import AustrianLawLean.BDG.Dienstpflichten
import AustrianLawLean.BDG.Verwendung
import AustrianLawLean.BDG.Urlaub
import AustrianLawLean.BDG.Disziplinar
import AustrianLawLean.BDG.DisziplinarFolgen
import AustrianLawLean.BDG.DisziplinarVerfahren
import AustrianLawLean.BDG.DisziplinarVerhandlung

/-!
# Fragen: Dienstrecht der Bundesbeamten

Beispielfragen an die Module von AP 132 (Beamten-Dienstrechtsgesetz 1979, Bundesbeamte, nicht Vertragsbedienstete, nicht Landes- und
Gemeindebedienstete). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zehn Fragen zum Dienstrecht der Bundesbeamten (Nebenbeschäftigung, Weisung, Versetzung im provisorischen Dienstverhältnis, Urlaub ab dem 43. Geburtstag, Verjährung der Disziplinarverfügung, Suspendierung, Einspruch, Aussage, Kosten, Tilgung) | `frage_nachhilfe_melden`, `frage_weisung_ablehnen`, `frage_provisorisch_versetzung`, `frage_urlaub_43`, `frage_disziplinarverfuegung_sechs_monate`, `frage_suspendierung_bezug`, `frage_disziplinarverfuegung_einspruch`, `frage_disziplinar_aussagen`, `frage_disziplinar_kostenbeitrag`, `frage_disziplinar_alte_strafe`

namespace AustrianLawLean.Fragen.Dienstrecht

/-! ## Dienstrecht: Nebenbeschäftigung und Weisung -/

open BDG.Dienstpflichten in
/-- **Frage:** Ich bin Bundesbeamter in Vollzeit und gebe am Abend gegen Honorar Nachhilfe. Habe ich das zu melden?
    **Antwort:** Ja, wenn die Nachhilfe erwerbsmäßig ist, also nicht nur einmal oder gelegentlich ohne Einnahmeabsicht erfolgt (die Frage nimmt das an):
    Eine erwerbsmäßige Nebenbeschäftigung ist der Dienstbehörde unverzüglich zu melden (§ 56 Abs 3 BDG); eine Genehmigung
    brauche ich nur, wenn meine Wochendienstzeit herabgesetzt ist, ich Teilzeit nach MSchG oder VKG habe oder im Karenzurlaub bin (Abs 4).
    Sie darf den Dienst nicht behindern, keine Befangenheit vermuten lassen und keine wesentlichen dienstlichen Interessen gefährden
    (Abs 2); sonst hat sie die Dienstbehörde mit schriftlicher Weisung zu untersagen (Abs 6). -/
theorem frage_nachhilfe_melden :
    pruefeNebenbeschaeftigung
      { blossesInnehaben := false, behindertDienst := false, vermutungBefangenheit := false, gefaehrdetInteressen := false,
        erwerbsmaessig := true, organEinerGewinngerichtetenPerson := false, herabgesetztOderKarenz := false,
        widerstreitetGrundDerMassnahme := false, nebentaetigkeit := false } = .meldepflichtig := by
  decide

open BDG.Dienstpflichten in
/-- **Frage:** Meine Vorgesetzte weist mich an, eine Liste anders zu führen, als ich es für richtig halte, aber ein Strafgesetz wird nicht verletzt
    und das Organ ist zuständig. Darf ich die Befolgung ablehnen? **Antwort:** Nein, ablehnen darf ich nur bei einem unzuständigen Organ oder wenn
    die Befolgung gegen strafgesetzliche Vorschriften verstieße (§ 44 Abs 2 BDG). Halte ich die Weisung aus anderem Grund für rechtswidrig, muss ich vor der
    Befolgung meine Bedenken mitteilen, außer bei Gefahr im Verzug; die Vorgesetzte hat die Weisung dann schriftlich zu erteilen, sonst gilt sie als
    zurückgezogen (Abs 3). -/
theorem frage_weisung_ablehnen :
    weisungsreaktion false false true false = .bedenkenMitteilenVorBefolgung ∧ weisungNachBedenken false = .giltAlsZurueckgezogen := by
  decide

/-! ## Dienstrecht: Versetzung -/

open BDG.Verwendung in
/-- **Frage:** Ich bin noch im provisorischen Dienstverhältnis. Kann ich ohne wichtiges dienstliches Interesse in eine andere Dienststelle am selben Ort
    versetzt werden? **Antwort:** Ja, während des provisorischen Dienstverhältnisses ist eine Versetzung auch ohne wichtiges dienstliches
    Interesse zulässig (§ 38 Abs 2 Satz 2 BDG). Ein Ressortwechsel braucht aber die Zustimmung der Leiterin oder des Leiters des anderen Ressorts, sonst ist
    der Bescheid nichtig (Abs 5). -/
theorem frage_provisorisch_versetzung :
    pruefeVersetzung
      { provisorisch := true, anlaesse := [], andererDienstort := false, wesentlicherNachteil := false, andererGeeigneterOhneNachteil := false,
        disziplinarOhneRechtskraft := false, anderesRessort := false, zustimmungAnderesRessort := false,
        dienstbereichNachParagraph41 := false } = .zulaessig ∧
    pruefeVersetzung
      { provisorisch := true, anlaesse := [], andererDienstort := false, wesentlicherNachteil := false, andererGeeigneterOhneNachteil := false,
        disziplinarOhneRechtskraft := false, anderesRessort := true, zustimmungAnderesRessort := false,
        dienstbereichNachParagraph41 := false } = .nichtigOhneZustimmungRessort := by
  decide

/-! ## Dienstrecht: Urlaub -/

open BDG.Urlaub in
/-- **Frage:** Ich bin am 1. Juli 1983 geboren. Habe ich 2026 schon 240 Stunden Erholungsurlaub? **Antwort:** Nein, der 43. Geburtstag liegt am 1. Juli 2026
    und damit nicht vor dem 1. Juli; das erhöhte Ausmaß gilt erst ab dem Kalenderjahr 2027 (§ 65 Abs 1 BDG). Wer am 30. Juni 1983 geboren ist, hat es
    schon 2026. -/
theorem frage_urlaub_43 :
    grundausmass ⟨1983, 7, 1⟩ 2026 = 200 ∧ grundausmass ⟨1983, 7, 1⟩ 2027 = 240 ∧ grundausmass ⟨1983, 6, 30⟩ 2026 = 240 := by
  decide

/-! ## Dienstrecht: Disziplinarverfahren -/

open BDG.Disziplinar in
/-- **Frage:** Meine Dienstbehörde hat am 15. Jänner 2027 von einem Vorfall erfahren und erst am 16. Juli 2027 eine Disziplinarverfügung erlassen; eine Anzeige an die
    Bundesdisziplinarbehörde gab es bis dahin nicht. Kann ich noch bestraft werden? **Antwort:** Nein, nach § 94 Abs 1 Z 1 BDG darf die Dienstbehörde nur binnen
    sechs Monaten ab ihrer Kenntnis eine Disziplinarverfügung erlassen (oder Anzeige erstatten); die Frist endete am 15. Juli 2027 (ohne Hemmung). Am 15. Juli 2027
    wäre die Verfügung noch rechtzeitig gewesen. Wäre in der Frist Anzeige erstattet worden, hätte das Disziplinarverfahren weitergeführt werden können (Z 2 und 3). -/
theorem frage_disziplinarverfuegung_sechs_monate :
    pruefeVerjaehrung
      { kenntnis := ⟨2027, 1, 15⟩, ende := ⟨2027, 1, 10⟩, weg := .disziplinarverfuegung, verfuegungOderAnzeige := some ⟨2027, 7, 16⟩,
        einleitung := none, zustellungEinleitung := none, hemmungTage := 0, hemmungAbs2aTage := 0, strafrechtlicheVerjaehrungJahre := none } ⟨2027, 7, 16⟩
      = .verjaehrtZ1SechsMonate ∧
    pruefeVerjaehrung
      { kenntnis := ⟨2027, 1, 15⟩, ende := ⟨2027, 1, 10⟩, weg := .disziplinarverfuegung, verfuegungOderAnzeige := some ⟨2027, 7, 15⟩,
        einleitung := none, zustellungEinleitung := none, hemmungTage := 0, hemmungAbs2aTage := 0, strafrechtlicheVerjaehrungJahre := none } ⟨2027, 7, 15⟩
      = .verfolgbar := by
  decide

open BDG.Disziplinar in
/-- **Frage:** Ich bin Bundesbeamtin und wurde vorläufig suspendiert. Bekomme ich weniger Gehalt? **Antwort:** Während der vorläufigen Suspendierung
    wird noch voll ausbezahlt. Verfügt die Bundesdisziplinarbehörde oder das Bundesverwaltungsgericht die Suspendierung, sinkt der Monatsbezug auf zwei
    Drittel, und was vorher zu viel ausbezahlt wurde, wird hereingebracht. Erreicht das Gesamteinkommen Ihrer Familie den gesetzlichen
    Mindestsatz nicht, ist die Kürzung auf Antrag oder von Amts wegen zu vermindern oder aufzuheben. Eine erwerbsmäßige Nebenbeschäftigung während der Suspendierung kann die Kürzung erhöhen. -/
theorem frage_suspendierung_bezug :
    auszahlung 300000 .vorlaeufig false none = 300000 ∧ auszahlung 300000 .verfuegt false none = 200000 ∧
    rueckforderungJeMonat 300000 false none = 100000 ∧ verminderungDerKuerzung 100000 100000 130839 = 30839 ∧
    auszahlung 300000 .verfuegt true (some 150000) = 150000 := by
  decide

open BDG.DisziplinarVerfahren in
/-- **Frage:** Meine Dienstbehörde hat mir als Bundesbeamtem eine Disziplinarverfügung zugestellt. Wie lange habe ich für einen Einspruch, und was
    kann darin stehen? **Antwort:** Zwei Wochen ab Zustellung; fällt das Ende auf einen freien Tag, genügt der nächste Werktag. Ein rechtzeitiger
    Einspruch setzt die Verfügung außer Kraft, dann entscheidet die Bundesdisziplinarbehörde, ob ein Verfahren eingeleitet wird. Eine Entlassung kann
    nicht mit Disziplinarverfügung ausgesprochen werden, nur ein Verweis oder eine Geldbuße bis zu einem Monatsbezug. -/
theorem frage_disziplinarverfuegung_einspruch :
    einspruchRechtzeitig .beschuldigter ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true ∧ einspruchRechtzeitig .beschuldigter ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = false ∧
    nachEinspruch true = ⟨true, true⟩ ∧ verfuegungsstrafeZulaessig .entlassung 0 300000 = false ∧
    verfuegungsstrafeZulaessig .geldbusse 300001 300000 = false := by
  decide +kernel

open BDG.DisziplinarVerhandlung in
/-- **Frage:** Muss ich im Disziplinarverfahren gegen mich als Bundesbeamtin aussagen? **Antwort:** Nein. Sie dürfen zur Beantwortung der Fragen nicht
    gezwungen werden. Auf Ihr Verlangen dürfen bis zu drei Bedienstete als Vertrauenspersonen dabei sein. -/
theorem frage_disziplinar_aussagen :
    antwortzwang true = some false ∧ vertrauenspersonenZulaessig true 3 true = true ∧ vertrauenspersonenZulaessig true 4 true = false := by
  decide

open BDG.DisziplinarFolgen in
/-- **Frage:** Ich bin Bundesbeamter mit 4 000 Euro Monatsbezug und bekomme im Disziplinarverfahren eine Geldbuße oder Geldstrafe. Was kostet mich das Verfahren?
    **Antwort:** Die Verfahrenskosten trägt der Bund, Sie leisten aber einen Beitrag von mindestens 400 Euro und höchstens 500 Euro. Ihren Verteidiger
    zahlen Sie selbst. Bei Einstellung oder Freispruch zahlen Sie keinen Beitrag. Das gilt für Verfahren, die ab 2023 eingeleitet wurden. -/
theorem frage_disziplinar_kostenbeitrag :
    kostenbeitrag ⟨2027, 1, 1⟩ (.geld 200000) 400000 = some ⟨400000, 400000⟩ ∧
    kostenbeitrag ⟨2027, 1, 1⟩ (.geld 2000000) 400000 = some ⟨500000, 500000⟩ ∧
    kostentragung .freispruch = .bund ∧ kostentragung .eingestellt = .bund ∧ verteidigerkostenTraegtBeamter .strafeDurchDisziplinarbehoerde = true := by
  decide

open BDG.DisziplinarFolgen in
/-- **Frage:** Ich wurde als Bundesbeamtin rechtskräftig disziplinär bestraft. Wird mir das später noch vorgehalten? **Antwort:** Nicht in einem
    weiteren Disziplinarverfahren, wenn Sie drei Jahre nach der Rechtskraft keine Dienstpflichtverletzung begangen haben. Über die Strafe hinaus darf
    die Verletzung keine dienstrechtlichen Nachteile bringen. -/
theorem frage_disziplinar_alte_strafe :
    beruecksichtigungAusgeschlossen ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ false = some true ∧
    beruecksichtigungAusgeschlossen ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ false = none ∧
    beruecksichtigungAusgeschlossen ⟨2027, 3, 1⟩ ⟨2031, 1, 1⟩ true = none ∧ weitererDienstrechtlicherNachteilErlaubt = false := by
  decide +kernel

end AustrianLawLean.Fragen.Dienstrecht
