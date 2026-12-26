import AustrianLawLean.ArbVG.KollektivvertragBegriff1
import AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8
import AustrianLawLean.ArbVG.KollektivvertragKundmachung14
import AustrianLawLean.ArbVG.SatzungMindestlohntarif18
import AustrianLawLean.ArbVG.Betriebsbegriff33

/-!
# Fragen: Kollektivvertrag und Betrieb

Beispielfragen an die Module `ArbVG.KollektivvertragBegriff1`, `ArbVG.Kollektivvertragsangehoerigkeit8`, `ArbVG.KollektivvertragKundmachung14`,
`ArbVG.SatzungMindestlohntarif18` und `ArbVG.Betriebsbegriff33` (§§ 1 bis 36 ArbVG).
Die Antworten gelten im Modell (siehe Dateikopf der Module); was dem Modell als Wertung oder Tatsache zugrunde liegt, steht im Sachverhalt der Frage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KollektivvertragUndBetrieb

open AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie sind nicht in der Gewerkschaft, Ihr Arbeitgeber gehört aber zur Vertragspartei des Kollektivvertrags. Gilt er auch für Sie?
    **Antwort:** Ja. Wer beim angehörigen Arbeitgeber arbeitet und selbst nicht angehörig ist, wird trotzdem erfasst (§ 12 Abs 1 ArbVG). Umgekehrt gibt es das nicht:
    Ist der Arbeitgeber nicht angehörig, entsteht für Sie keine Wirkung (OGH RS0050873). -/
theorem frage_aussenseiter : aussenseiterWirkung ja nein = ja ∧ aussenseiterWirkung nein nein = nein := by
  decide

open AustrianLawLean.ArbVG.KollektivvertragBegriff1 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ihr Arbeitsvertrag sieht weniger vor als der Kollektivvertrag. Ist das wirksam?
    **Antwort:** Nein. Eine Sondervereinbarung gilt nur, wenn sie für Sie günstiger ist oder eine Angelegenheit betrifft, die der Kollektivvertrag offen lässt (§ 3 Abs 1 ArbVG).
    Dass sie hier geregelt und nicht günstiger ist, ist Teil des Sachverhalts; verglichen werden zusammenhängende Regelungen (§ 3 Abs 2), nicht einzelne Sätze. -/
theorem frage_weniger_als_kv : sondervereinbarungGueltig true false nein ja = nein := by
  decide

open AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Unser Kollektivvertrag ist seit 1. Jänner 2026 gekündigt und erloschen, einen neuen gibt es nicht. Gilt er am 1. Jänner 2027 für Sie noch?
    **Antwort:** Ja, wenn Sie unmittelbar vorher erfasst waren und seither nichts Neues vereinbart haben. Die Rechtswirkungen bleiben bestehen, bis ein neuer Kollektivvertrag
    wirksam wird oder Sie mit dem Arbeitgeber eine neue Einzelvereinbarung schließen (§ 13 ArbVG). Eine zeitliche Grenze nennt das Gesetz nicht. -/
theorem frage_nachwirkung : nachwirktAm ⟨⟨2026, 1, 1⟩, true, none, offen, none⟩ ⟨2027, 1, 1⟩ = ja := by
  decide

open AustrianLawLean.ArbVG.KollektivvertragBegriff1 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie arbeiten als freie Dienstnehmerin oder freier Dienstnehmer. Erfasst Sie 2026 das Kollektivvertragsrecht?
    **Antwort:** Ja, seit 1. Jänner 2026 fallen freie Dienstnehmer in das erste bis dritte Hauptstück, davor nicht (§ 1 Abs 1 ArbVG). Ob ein bestimmter Kollektivvertrag Sie erfasst,
    ist damit noch nicht gesagt: Sein bisheriger Geltungsbereich bleibt, bis die Parteien ihn ändern (§ 272 Abs 40). -/
theorem frage_freie_dienstnehmer :
    teil1Gilt 1 ⟨2025, 12, 31⟩ offen .freierDienstvertrag = .nichtErfasst ∧ teil1Gilt 1 ⟨2026, 1, 1⟩ offen .freierDienstvertrag = .erfasst ∧
    teil1Gilt 3 ⟨2026, 1, 1⟩ offen .freierDienstvertrag = .erfasst ∧ altKvUnberuehrt false = ja := by
  decide

open AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ein Betrieb ohne abgegrenzte Abteilungen fällt unter zwei Kollektivverträge. Welcher gilt für Sie?
    **Antwort:** Einer für alle: jener des Bereichs mit maßgeblicher wirtschaftlicher Bedeutung (§ 9 Abs 3 ArbVG). Lässt sich das nicht feststellen, entscheidet, welcher mehr
    Arbeitnehmer erfasst (Abs 4). Ob es eine maßgebliche Bedeutung gibt, ist eine Wertung; hier gilt sie als bejaht. -/
theorem frage_mischbetrieb :
    kollision ja .ungegliedert ja false = .massgeblicherBereich ∧ kollision ja .ungegliedert nein false = .groessereArbeitnehmerzahl := by
  decide

open AustrianLawLean.ArbVG.KollektivvertragKundmachung14 AustrianLawLean.AVG.Fristen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ein seit 2025 geltender Kollektivvertrag ohne Regel zur Dauer soll gekündigt werden; die eingeschriebene Kündigung geht am 26. November 2026 zu. Wann endet er?
    **Antwort:** Am 28. Februar 2027. Er ist frühestens nach einem Jahr mit mindestens drei Monaten zum Monatsletzten kündbar, schriftlich und eingeschrieben (§ 17 Abs 1 ArbVG).
    Geht sie am 30. November zu, rückt der Termin nach der Lesart der Module auf den 31. März 2027. -/
theorem frage_kv_kuendigen :
    kuendigung kalender2026 nein ⟨2025, 1, 1⟩ true true ⟨2026, 11, 26⟩ = .wirktZum ⟨2027, 2, 28⟩ ∧
    kuendigung kalender2026 nein ⟨2025, 1, 1⟩ true true ⟨2026, 11, 30⟩ = .wirktZum ⟨2027, 3, 31⟩ ∧
    kuendigung kalender2026 nein ⟨2025, 1, 1⟩ true false ⟨2026, 11, 26⟩ = .unwirksamForm := by
  decide +kernel

open AustrianLawLean.ArbVG.SatzungMindestlohntarif18 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** In Ihrer Branche gibt es keine Arbeitgeberkörperschaft, die einen Kollektivvertrag schließen kann. Kann für Sie ein Mindestlohn festgesetzt werden?
    **Antwort:** Ja. Auf Antrag einer kollektivvertragsfähigen Körperschaft der Arbeitnehmer hat das Bundeseinigungsamt einen Mindestlohntarif festzusetzen, wenn keine Satzung erfolgt ist (§ 22 ArbVG). Gibt es eine Vereinigung,
    der Ihr Arbeitgeber nicht angehört, ist nach dem Modell offen, ob sie das hindert. -/
theorem frage_mindestlohntarif :
    mindestlohntarifZulaessig true .keine false = ja ∧ mindestlohntarifZulaessig true .berufsvereinigungOhneMitgliedschaft false = offen := by
  decide

open AustrianLawLean.ArbVG.Betriebsbegriff33 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie leiten eine Abteilung mit maßgebendem Einfluss auf die Führung des Betriebes. Zählen Sie für den Betriebsrat als Arbeitnehmerin oder Arbeitnehmer?
    **Antwort:** Nein. Leitende Angestellte, denen maßgebender Einfluss auf die Führung des Betriebes zusteht, gelten nicht als Arbeitnehmer im Sinne dieses Teiles (§ 36 Abs 2 Z 3 ArbVG).
    Ob dieser Einfluss besteht, ist eine Wertung und hier als bejaht vorausgesetzt. -/
theorem frage_leitende :
    arbeitnehmerImTeil2 { musterBeschaeftigte with leitendMitEinfluss := ja } = nein := by
  decide

end AustrianLawLean.Fragen.KollektivvertragUndBetrieb
