import AustrianLawLean.TGVG.Erwerber
import AustrianLawLean.TGVG.Pflichten
import AustrianLawLean.TGVG.Fristen

/-!
# Fragen: Grundstückskauf in Tirol (Grundverkehr)

Beispielfragen an die Module des Tiroler Grundverkehrsgesetzes 1996 (`TGVG/Erwerber.lean`, `TGVG/Pflichten.lean`, `TGVG/Fristen.lean`). Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Grundverkehr

/-! ## Wer braucht was? -/

open AustrianLawLean.Grundlagen.Wertung in
open AustrianLawLean.TGVG.Erwerber in
open AustrianLawLean.TGVG.Pflichten in
/-- **Frage:** Ich bin Österreicherin und kaufe im März 2026 in Tirol ein unbebautes Baugrundstück. Muss die Grundverkehrsbehörde den Kauf genehmigen?
    **Antwort:** Nein, eine Genehmigung für Ausländer (§ 12 TGVG) betrifft dich nicht. Du musst aber erklären, dass du das Grundstück rechtzeitig bebauen wirst (Erklärung nach § 9 und § 11 TGVG; in der Regel binnen zehn Jahren, § 11 Abs 2 lit c); diese Pflicht
    gilt unabhängig von der Staatsangehörigkeit (Ausnahmen wie der Erwerb unter nahen Angehörigen nach § 10 TGVG sind hier nicht angenommen; ob eine Genehmigung nach § 4 nötig ist, fragt sich bei Baugrundstücken nicht, § 4 gilt nur für land- oder forstwirtschaftliche Grundstücke). Liegt das Grundstück in einer Vorbehaltsgemeinde, kommt die Erklärung gegen den
    Freizeitwohnsitz dazu (§ 14a Abs 1 TGVG), auch für Österreicherinnen. -/
theorem frage_oesterreicherin_unbebaut :
    pflicht12 ⟨2026, 3, 2⟩ (unterliegtAuslaenderrecht (.natuerlichePerson .oesterreich)) .unbebautesBaugrundstueck .eigentum .keine = .nein ∧
    erklaerungspflicht9 ⟨2026, 3, 2⟩ .unbebautesBaugrundstueck .eigentum .keine = .ja ∧
    erklaerung14a ⟨2026, 3, 2⟩ true false .unbebautesBaugrundstueck .eigentum .keine .keine
      (unterliegtAuslaenderrecht (.natuerlichePerson .oesterreich)) .keine = .ja := by
  decide

open AustrianLawLean.Grundlagen.Wertung in
open AustrianLawLean.TGVG.Erwerber in
open AustrianLawLean.TGVG.Pflichten in
/-- **Frage:** Mein Mann hat die Staatsbürgerschaft eines Staates außerhalb von EU und EWR (nicht die Schweiz) und keinen Aufenthaltstitel
    „Artikel 50 EUV“, ich bin Österreicherin. Er allein erwirbt im März 2026 in Tirol das Eigentum an einem unbebauten Baugrundstück.
    Gilt er als einem Österreicher gleichgestellt, sodass er keine Genehmigung braucht?
    **Antwort:** Offen. Nach dem Verwaltungsgerichtshof (Ra 2024/11/0163, zu einem Wohnungserwerb) folgt aus der Richtlinie 2004/38/EG keine
    Gleichstellung des drittstaatsangehörigen Ehegatten einer Österreicherin nach § 3 Abs 3 TGVG. Ob sie sich in sonstiger Weise aus dem
    Unionsrecht oder aus Staatsverträgen ergibt (etwa je nach seiner Staatsangehörigkeit), hat das Gericht damit nicht entschieden. Ohne
    eine solche Gleichstellung braucht er die Genehmigung für Ausländer (§ 12 TGVG). Die Erklärung zur Bebauung (§ 9 TGVG) braucht er
    in jedem Fall (keine Ausnahme angenommen). EU- und EWR-Staatsangehörige wären nach § 3 Abs 1 TGVG gleichgestellt (dann nein); für
    Schweizer kommt eine Gleichstellung aus dem Freizügigkeitsabkommen über § 3 Abs 3 TGVG in Betracht. -/
theorem frage_ehegatte_drittstaat :
    pflicht12 ⟨2026, 3, 2⟩ (unterliegtAuslaenderrecht (.natuerlichePerson (.sonstige false .offen))) .unbebautesBaugrundstueck
      .eigentum .keine = .offen ∧
    erklaerungspflicht9 ⟨2026, 3, 2⟩ .unbebautesBaugrundstueck .eigentum .keine = .ja := by
  decide

open AustrianLawLean.Grundlagen.Wertung in
open AustrianLawLean.TGVG.Erwerber in
open AustrianLawLean.TGVG.Pflichten in
/-- **Frage:** Ich bin Österreicher und kaufe im März 2026 in einer Tiroler Vorbehaltsgemeinde eine bestehende Wohnung als Zweitwohnung. Muss ich bei der Grundverkehrsbehörde etwas erklären?
    **Antwort:** Ja, die Erklärung, dass du dadurch keinen neuen Freizeitwohnsitz schaffst (§ 14a Abs 1 zweiter Satz TGVG); eine Bebauungserklärung nach § 9 TGVG brauchst du nicht, weil die Wohnung nicht auf einem unbebauten
    Grundstück liegt. Angenommen ist, dass die Gemeinde schon beim
    Abschluss des Kaufvertrags Vorbehaltsgemeinde war (§ 40 Abs 4 TGVG) und keine Ausnahme greift (etwa ein bereits zulässiger
    Freizeitwohnsitz, § 14a Abs 2). -/
theorem frage_wohnung_vorbehaltsgemeinde :
    erklaerung14a ⟨2026, 3, 2⟩ true false .bebautesBaugrundstueck .eigentum .keine .keine
      (unterliegtAuslaenderrecht (.natuerlichePerson .oesterreich)) .keine = .ja ∧
    erklaerungspflicht9 ⟨2026, 3, 2⟩ .bebautesBaugrundstueck .eigentum .keine = .nein := by
  decide

open AustrianLawLean.TGVG.Pflichten in
/-- **Frage:** Ich erbe 2026 als gesetzliche Erbin ein landwirtschaftliches Grundstück in Tirol, ohne dass die Erben von der gesetzlichen Erbfolge oder dem Testament abweichen. Braucht die Übernahme eine Genehmigung?
    **Antwort:** Nein, § 5 lit a TGVG nimmt den Erwerb durch Erben aus dem Kreis der gesetzlichen Erben von der Genehmigungspflicht des § 4 aus. Gehen die Erben durch ein Erbteilungsübereinkommen von der Erbfolge ab,
    greift lit a nicht mehr; dann kommt es auf die anderen Ausnahmen an (etwa lit b: alle Grundstücke ungeteilt an einen nahen Verwandten), die das Modell nicht prüft (Ergebnis offen). -/
theorem frage_erbin_landwirtschaft :
    pflicht4 ⟨2026, 3, 2⟩ .landwirtschaftlich .eigentum (.gesetzlicherErbe true false) = .nein ∧
    pflicht4 ⟨2026, 3, 2⟩ .landwirtschaftlich .eigentum (.gesetzlicherErbe true true) = .offen := by
  decide

/-! ## Fristen -/

open AustrianLawLean.Grundlagen in
open AustrianLawLean.TGVG.Fristen in
/-- **Frage:** Wir haben den Kaufvertrag für ein Baugrundstück in Tirol am 1. März 2026 abgeschlossen; der Kauf braucht eine Erklärung
    oder Genehmigung. Reicht es, ihn am Montag, dem 27. April 2026, bei der Grundverkehrsbehörde anzuzeigen?
    **Antwort:** Ja. Die acht Wochen des § 23 Abs 1 TGVG enden rechnerisch am 26. April 2026, einem Sonntag; nach § 33 Abs 2 AVG ebenso wie
    nach dem Europäischen Fristenübereinkommen (Art 5) zählt dann noch der Montag. Am 28. April wäre es zu spät. Gemeint ist der
    Tag, an dem die Anzeige bei der Behörde einlangt; ob eine Aufgabe zur Post genügt, prüft das Modell nicht. Bei Postaufgabe zählt der Aufgabetag (§ 33 Abs 3 AVG). -/
theorem frage_anzeige_acht_wochen :
    anzeigeRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 4, 27⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 4, 28⟩ = .nein := by
  decide +kernel

open AustrianLawLean.Grundlagen in
open AustrianLawLean.TGVG.Fristen in
/-- **Frage:** Meine Anzeige zum Kauf eines unbebauten Baugrundstücks ist am 16. November 2025 bei der Grundverkehrsbehörde eingegangen.
    Genügt es, wenn ich am 17. November 2035 mit dem Bau fertig bin?
    **Antwort:** Nein, wenn die allgemeine Frist von zehn Jahren gilt (§ 11 Abs 2 lit c TGVG: keine Gewerbeerweiterung, keine
    gemeinnützige Bauvereinigung), das Grundstück nicht in einem Entwicklungsbereich ohne Widmung liegt und kein Zeitraum dazukommt, in
    dem die Bebauung raumordnungsrechtlich unzulässig war: Die Frist endet am Freitag, dem 16. November 2035. -/
theorem frage_bebauung_zehn_jahre :
    rechtzeitigBebaut ⟨2025, 11, 16⟩ .sonstige ⟨2025, 11, 16⟩ 0 ⟨2035, 11, 16⟩ = .ja ∧
    rechtzeitigBebaut ⟨2025, 11, 16⟩ .sonstige ⟨2025, 11, 16⟩ 0 ⟨2035, 11, 17⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.Grundverkehr
