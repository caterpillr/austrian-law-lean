import AustrianLawLean.ArbVG.KollektivvertragBegriff1
import AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8
import AustrianLawLean.ArbVG.KollektivvertragKundmachung14
import AustrianLawLean.ArbVG.SatzungMindestlohntarif18
import AustrianLawLean.ArbVG.Betriebsbegriff33

/-!
# Fragen: Kollektivvertrag und Betrieb

Beispielfragen an die Module `ArbVG.KollektivvertragBegriff1`, `ArbVG.Kollektivvertragsangehoerigkeit8`, `ArbVG.KollektivvertragKundmachung14`,
`ArbVG.SatzungMindestlohntarif18` und `ArbVG.Betriebsbegriff33` (§§ 1 bis 36 ArbVG).
Die Antworten gelten unter dem, was die Frage selbst als gegeben nennt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KollektivvertragUndBetrieb

open AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie sind nicht in der Gewerkschaft, Ihr Arbeitgeber gehört aber zur Vertragspartei des Kollektivvertrags. Gilt er auch für Sie?
    **Antwort:** Ja, wenn Sie in seinen Geltungsbereich fallen, also etwa als Arbeiterin beim Vertrag für Arbeiter. Die fehlende Mitgliedschaft schadet Ihnen dann nicht. Gehört Ihr Arbeitgeber nicht zur Vertragspartei, gilt er auf diesem Weg nicht. -/
theorem frage_arbvg_aussenseiter :
    aussenseiterWirkung ja ⟨ja, ja, ja⟩ false = ja ∧ aussenseiterWirkung ja ⟨ja, ja, nein⟩ false = nein ∧
    aussenseiterWirkung nein ⟨ja, ja, ja⟩ false = nein := by
  decide

open AustrianLawLean.ArbVG.KollektivvertragBegriff1 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ihr Arbeitsvertrag regelt etwas schlechter als der Kollektivvertrag. Ist das wirksam?
    **Antwort:** Nein. Eine abweichende Vereinbarung gilt nur, wenn sie für Sie günstiger ist oder etwas betrifft, das der Kollektivvertrag offen lässt. Verglichen werden dabei zusammengehörende Regelungen, nicht einzelne Sätze. -/
theorem frage_arbvg_weniger_als_kv : sondervereinbarungGueltig true false nein ja = nein := by
  decide

open AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ihr Kollektivvertrag ist mit 1. Jänner 2026 erloschen, einen neuen gibt es nicht. Gilt er am 1. Jänner 2027 für Sie noch?
    **Antwort:** Ja, wenn Sie unmittelbar vorher erfasst waren und seither nichts Neues vereinbart haben. Die Regeln bleiben, bis ein neuer Kollektivvertrag wirkt oder Sie mit dem Arbeitgeber neu vereinbaren. Eine zeitliche Grenze gibt es nicht. -/
theorem frage_arbvg_nachwirkung : nachwirktAm ⟨⟨2026, 1, 1⟩, true, none, offen, none⟩ ⟨2027, 1, 1⟩ = ja := by
  decide

open AustrianLawLean.ArbVG.KollektivvertragBegriff1 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie arbeiten als freie Dienstnehmerin oder freier Dienstnehmer. Gilt für Sie seit 2026 das Recht der Kollektivverträge?
    **Antwort:** Nicht unbedingt. Es gilt, wenn Sie sozialversicherungsrechtlich als freier Dienstnehmer gelten, aber nicht in Land- und Forstbetrieben, die unter das Landarbeitsgesetz fallen. Ein bestimmter alter Kollektivvertrag erfasst Sie nicht von selbst, solange ihn die Parteien nicht ändern. -/
theorem frage_arbvg_freie_dienstnehmer :
    teil1Gilt 1 ⟨2025, 12, 31⟩ offen .freierDienstvertrag = .nichtErfasst ∧ teil1Gilt 1 ⟨2026, 1, 1⟩ offen .freierDienstvertrag = .erfasst ∧
    teil1Gilt 1 ⟨2026, 1, 1⟩ offen .landForstArbeit = .nichtErfasst ∧ altKvUnberuehrt false = ja := by
  decide

open AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ihr Betrieb hat keine abgegrenzten Abteilungen, und der Arbeitgeber gehört zu zwei Kollektivverträgen. Gilt nur einer davon?
    **Antwort:** Nicht unbedingt. Erfassen beide dieselben Arbeitnehmergruppen, gilt meist einer: jener des wirtschaftlich wichtigeren Bereichs, sonst jener, der mehr Arbeitnehmer erfasst. Gibt es je einen Vertrag für Arbeiter und für Angestellte, gelten beide. -/
theorem frage_arbvg_mischbetrieb :
    kollision ja .ungegliedert ja ja false = .massgeblicherBereich ∧ kollision ja .ungegliedert ja nein false = .groessereArbeitnehmerzahl ∧
    kollision ja .ungegliedert nein ja false = .keineKollision := by
  decide

open AustrianLawLean.ArbVG.KollektivvertragKundmachung14 AustrianLawLean.AVG.Fristen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ein seit 1. Jänner 2025 geltender Kollektivvertrag ohne Regel zur Dauer soll gekündigt werden. Die eingeschriebene Kündigung geht am 26. November 2026 zu. Endet er am 28. Februar 2027?
    **Antwort:** Ja. Mindestens drei Monate zum Monatsletzten sind eingehalten. Geht die Kündigung erst am 30. November zu, fällt das Fristende auf ein Wochenende und es ist offen, ob der Vertrag erst Ende März endet. Kündigen Sie deshalb besser einen Monat früher. -/
theorem frage_arbvg_kv_kuendigen :
    kuendigung kalender2026 nein ⟨2025, 1, 1⟩ true true ⟨2026, 11, 26⟩ = .wirktZum ⟨2027, 2, 28⟩ ∧
    kuendigung kalender2026 nein ⟨2025, 1, 1⟩ true true ⟨2026, 11, 30⟩ = .offen := by
  decide +kernel

open AustrianLawLean.ArbVG.SatzungMindestlohntarif18 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** In Ihrer Branche gibt es auf Arbeitgeberseite niemanden, der einen Kollektivvertrag schließen kann. Kann für Sie ein Mindestlohn festgesetzt werden?
    **Antwort:** Ja. Eine dazu fähige Arbeitnehmervertretung muss ihn beantragen, und es darf noch keine Regelung der Mindestentgelte durch eine Satzung geben. Gibt es eine freiwillige Arbeitgebervereinigung, der Ihr Arbeitgeber nicht angehört, ist offen, ob sie das hindert. -/
theorem frage_arbvg_mindestlohntarif :
    mindestlohntarifZulaessig true .keine false = ja ∧ mindestlohntarifZulaessig true .keine true = nein ∧
    mindestlohntarifZulaessig true .berufsvereinigungOhneMitgliedschaft false = offen := by
  decide

open AustrianLawLean.ArbVG.Betriebsbegriff33 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie leiten eine Abteilung und haben maßgebenden Einfluss auf die Führung des Betriebes. Zählen Sie bei der Betriebsratswahl als Arbeitnehmerin oder Arbeitnehmer?
    **Antwort:** Nein. Leitende Angestellte mit maßgebendem Einfluss auf die Betriebsführung zählen nicht. Ob Ihr Einfluss so groß ist, hängt von Ihren tatsächlichen Befugnissen ab. -/
theorem frage_arbvg_leitende :
    arbeitnehmerImTeil2 { musterBeschaeftigte with leitendMitEinfluss := ja } = nein := by
  decide

end AustrianLawLean.Fragen.KollektivvertragUndBetrieb
