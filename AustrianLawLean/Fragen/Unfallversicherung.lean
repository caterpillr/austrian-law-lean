import AustrianLawLean.ASVG.Arbeitsunfall
import AustrianLawLean.ASVG.Versehrtenrente
import AustrianLawLean.ASVG.Dienstgeberhaftung

/-!
# Fragen: Unfallversicherung

Beispielfragen an die Module von AP 82. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Unfallversicherung

/-! ## Arbeitsunfall und Wegunfall -/

open ASVG.Arbeitsunfall in
/-- **Frage:** Ich bringe morgens meinen vierjährigen Sohn in den Kindergarten und fahre von dort
    weiter ins Büro. Auf dem Weg zum Kindergarten stürze ich mit dem Rad. Ist das ein
    Arbeitsunfall?
    **Antwort:** Ja. Das Bringen eines Kindes zu einer Kinderbetreuungseinrichtung auf dem Weg zur
    Arbeitsstätte ist nach § 175 Abs 2 Z 10 ASVG versichert, wenn Ihnen für das Kind eine
    Aufsichtspflicht zukommt. Ohne Aufsichtspflicht (etwa bei fremden Kindern) wäre es das nicht. -/
theorem frage_kindergartenweg :
    wegGeschuetzt { stueck := .kinderbringen, aufsichtspflicht := true } = true ∧
    wegGeschuetzt { stueck := .kinderbringen, aufsichtspflicht := false } = false := by
  decide

open ASVG.Arbeitsunfall in
/-- **Frage:** Auf dem Heimweg von der Arbeit gehe ich zum Einkaufen in einen Supermarkt, der in der
    Gegenrichtung liegt. Auf dem Weg dorthin habe ich einen Unfall. Zahlt die Unfallversicherung?
    **Antwort:** Nein. Ein eindeutig abtrennbares privates Wegstück ist nicht versichert; Hin- und
    Rückweg zu einer eigenwirtschaftlichen Tätigkeit stehen nicht unter Schutz (RS0084858,
    RS0114906). Ein bloß kurzes Einschieben im Vorübergehen kann den Schutz dagegen erhalten
    (RS0124749). -/
theorem frage_einkauf_umweg :
    wegGeschuetzt { stueck := .eigenwirtschaftlich } = false ∧
    wegGeschuetzt { stueck := .geringfuegigeUnterbrechung } = true := by
  decide

open ASVG.Arbeitsunfall in
/-- **Frage:** Ich arbeite im Homeoffice und stürze auf dem Weg zum Drucker im Arbeitszimmer.
    Ist das ein Arbeitsunfall?
    **Antwort:** Ja. Bei Telearbeit gibt es einen Arbeitsunfall, wenn zeitlicher und ursächlicher
    Zusammenhang mit der Beschäftigung bestehen; maßgeblich ist, ob die Handlungstendenz
    ausschließlich dienstlich war (§ 175 Abs 1a ASVG, RS0133633). Dienten Sie gerade privaten
    Zwecken (etwa dem Wäscheaufhängen), wäre es kein Arbeitsunfall. -/
theorem frage_homeoffice :
    telearbeitUnfall true true = true ∧ telearbeitUnfall true false = false := by
  decide

/-! ## Versehrtenrente -/

open ASVG.Versehrtenrente in
/-- **Frage:** Nach einem Arbeitsunfall bleibt eine Minderung meiner Erwerbsfähigkeit von 15
    Prozent, auch nach einem halben Jahr. Bekomme ich eine Versehrtenrente?
    **Antwort:** Nein. Anspruch besteht erst bei einer Minderung der Erwerbsfähigkeit von
    mindestens 20 Prozent über drei Monate nach dem Unfall hinaus (§ 203 Abs 1 ASVG). Bei 20
    Prozent und sechs Monaten gäbe es sie. -/
theorem frage_rente_schwelle :
    anspruch false 15 6 = false ∧ anspruch false 20 6 = true := by
  decide

/-! ## Haftung des Dienstgebers -/

open ASVG.Dienstgeberhaftung in
/-- **Frage:** Ich habe mich bei einem Arbeitsunfall verletzt, weil mein Chef eine
    Sicherheitsvorschrift grob fahrlässig missachtet hat. Kann ich von ihm Schmerzengeld verlangen?
    **Antwort:** Nein. Der Dienstgeber haftet für Personenschäden aus einem Arbeitsunfall nur, wenn
    er den Unfall vorsätzlich verursacht hat (§ 333 Abs 1 ASVG); das gilt auch für Schmerzengeld.
    Grob fahrlässig reicht nicht. -/
theorem frage_schmerzengeld_chef :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .grob } 500000 0 0 = .keinErsatz := by
  decide

open ASVG.Dienstgeberhaftung in
/-- **Frage:** Bei demselben Unfall ist meine Brille zerbrochen. Gilt für den Ersatz der Brille
    dieselbe Haftungsbeschränkung des Dienstgebers?
    **Antwort:** Nein. Das Haftungsprivileg des § 333 ASVG betrifft nur den Schaden aus einer
    Verletzung am Körper, nicht Sachschäden. Für die Brille gelten die allgemeinen Regeln. -/
theorem frage_brille :
    ergebnis { schaden := .sache, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .leicht } 30000 0 0 = .allgemeineRegeln none := by
  decide

end AustrianLawLean.Fragen.Unfallversicherung
