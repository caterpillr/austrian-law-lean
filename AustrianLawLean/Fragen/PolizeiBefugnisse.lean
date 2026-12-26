import AustrianLawLean.SPG.Betretungsverbot
import AustrianLawLean.SPG.BetretungsverbotAblauf
import AustrianLawLean.SPG.Durchsuchung
import AustrianLawLean.SPG.Festnahme
import AustrianLawLean.SPG.Fundamt
import AustrianLawLean.SPG.Identitaet
import AustrianLawLean.SPG.Platzverbot
import AustrianLawLean.SPG.Sicherstellung
import AustrianLawLean.SPG.Sportveranstaltung
import AustrianLawLean.SPG.Wegweisung
import AustrianLawLean.SPG.Zwang

/-!
# Fragen: Was die Polizei darf, vom Ausweis bis zur Wohnungstür

Beispielfragen zu den §§ 35 bis 50 SPG. Die Antworten gelten im Modell; Annahmen und offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PolizeiBefugnisse

open AustrianLawLean.Grundlagen.Wertung.Wertung

open SPG.Identitaet in
/-- **Frage:** Müssen Sie der Polizei Ihren Ausweis zeigen? **Antwort:** Nur wenn sie einen Grund aus dem Gesetz hat, etwa weil Sie verdächtig oder Zeuge sind oder sich an einem Ort mit dringendem Verdacht auf schwere Straftaten aufhalten. Dann müssen Sie in Österreich Name, Geburtsdatum und Adresse nennen; ein Ausweis ist nicht vorgeschrieben, macht es aber leichter. Fragen Sie nach dem Grund. Wer ein Kraftfahrzeug lenkt oder ohne Pass aus der EU, dem EWR oder der Schweiz auf den Aufenthalt kontrolliert wird, muss Papiere zeigen. -/
theorem frage_ausweis_zeigen :
    mussMitwirken .verlangen (darfFeststellen (.gefaehrlicherAngriff nein ja) ja) = ja ∧ mussMitwirken .verlangen (darfFeststellen (.ortMitStraftaten ja (some 60)) ja) = ja ∧
    darfFeststellen .keiner ja = nein ∧ mussMitwirken .bitte ja = nein ∧ Angaben.festgestellt ⟨true, true, true, ja⟩ = ja := by decide

open SPG.Wegweisung in
/-- **Frage:** Darf die Polizei Sie von einem öffentlichen Platz wegschicken, nur weil Sie dort sitzen? **Antwort:** Nein, bloßes Sitzen reicht in Österreich nicht. Sie müssen sich so verhalten, dass es zu Recht Ärgernis erregt und die öffentliche Ordnung stört. Ob Sie nach einer Wegweisung später wiederkommen dürfen, sagt das Gesetz nicht; stören Sie dann nicht wieder. -/
theorem frage_platz_wegschicken :
    darfWegweisen (.stoerung nein nein nein) ja = nein ∧ darfWegweisen (.stoerung ja nein nein) ja = nein ∧ darfWegweisen (.stoerung ja ja nein) ja = ja ∧ Danach.kommtZurueck.verletzt = offen := by decide

open SPG.Wegweisung in
/-- **Frage:** Sie filmen einen Unfall. Darf die Polizei Sie wegschicken? **Antwort:** Ja, wenn Sie nicht beteiligt sind und die Helfer behindern oder die Privatsphäre der Opfer unzumutbar verletzen. Das gilt in Österreich auch gleich neben dem Unfallort. Bleiben Sie trotz Abmahnung und stören weiter, droht eine Geldstrafe bis 750 Euro. -/
theorem frage_unfall_filmen :
    darfWegweisen (.amUnfallort true nein ja) ja = ja ∧ darfWegweisen (.amUnfallort true ja nein) ja = ja ∧ darfWegweisen (.amUnfallort true nein nein) ja = nein := by decide

open SPG.Durchsuchung in
/-- **Frage:** Darf die Polizei ohne Gerichtsbeschluss in Ihre Wohnung? **Antwort:** Ja, wenn das nötig ist, um jemandem zu helfen oder einen gefährlichen Angriff abzuwehren. Dann darf sie in Österreich auch die Tür aufbrechen. Für eine Befragung oder eine Zustellung darf sie ohne Ihre Zustimmung nicht hinein. Nach Beweisen suchen darf sie nach diesem Gesetz nicht. -/
theorem frage_polizei_wohnung_betreten :
    (Zweck.hilfeleistung ja).betretenErlaubt = ja ∧ (Zweck.angriffAbwehren ja).betretenErlaubt = ja ∧ Zweck.anderer.betretenErlaubt = nein ∧
    durchsuchenErlaubt .anderes .vorOderWaehrendDesAngriffs ja ja = nein ∧ SPG.Zwang.gegenSachen (Zweck.hilfeleistung ja).betretenErlaubt ja ja = ja := by decide

open SPG.Durchsuchung in
/-- **Frage:** Darf die Polizei bei einer Kontrolle Ihren Rucksack durchsuchen? **Antwort:** Nicht einfach so. Sind Sie nicht festgenommen, braucht sie in Österreich Hinweise, dass Sie mit einem gefährlichen Angriff zu tun haben und etwas Gefährliches bei sich haben. Eigene Regeln gelten etwa in Waffenverbotszonen, am Stadioneingang und bei der Suche nach Beweisen. -/
theorem frage_rucksack_durchsuchen :
    (Person.andere nein nein).durchsuchen ja = nein ∧ (Person.andere ja nein).durchsuchen ja = nein ∧ (Person.andere ja ja).durchsuchen ja = ja ∧ (Person.festgenommen ja).durchsuchen ja = ja := by decide

open SPG.Platzverbot in
/-- **Frage:** Dürfen Sie ein neu gekauftes Küchenmesser durch eine Waffenverbotszone heimtragen? **Antwort:** Ja, solange nach den Umständen klar ist, dass es nicht für Gewalt gedacht ist. Lassen Sie es in Österreich am besten verpackt und heben Sie die Rechnung auf. Verboten sind Waffen im Sinn des Waffengesetzes, außer im Beruf oder mit einer passenden Bewilligung. -/
theorem frage_messer_waffenverbotszone :
    (Mitgefuehrt.gegenstand ja nein).verboten = nein ∧ (Mitgefuehrt.gegenstand ja ja).verboten = ja ∧ (Mitgefuehrt.gegenstand ja offen).verboten = offen ∧ (Mitgefuehrt.waffe nein nein).verboten = ja ∧ (Mitgefuehrt.waffe ja nein).verboten = nein := by decide

open SPG.Festnahme in
/-- **Frage:** Ihr 13-jähriges Kind ist um 2 Uhr früh allein in der Stadt. Darf die Polizei es heimbringen? **Antwort:** Ja, sie muss es sogar, wenn es dort Angriffen besonders ausgesetzt wäre. Das gilt in Österreich zwischen 0 und 5 Uhr für Kinder unter 14. Erreicht sie niemanden, der für das Kind sorgt, entscheidet die Kinder- und Jugendhilfe. Ausgehzeiten regelt zusätzlich der Jugendschutz Ihres Landes. -/
theorem frage_kind_nachts_polizei :
    nachtsHeimbringen 13 120 true true ja = ja ∧ nachtsHeimbringen 14 120 true true ja = nein ∧ nachtsHeimbringen 13 120 true true nein = nein ∧ wohin false false false = .jugendhilfeEntscheidet := by decide

open SPG.BetretungsverbotAblauf in
/-- **Frage:** Kann die Polizei Sie aus Ihrer eigenen Wohnung weisen? **Antwort:** Ja, wenn zu erwarten ist, dass Sie dort jemanden angreifen, und der Eingriff verhältnismäßig ist. Sie müssen in Österreich Ihre Schlüssel abgeben, dürfen aber dringend Benötigtes mitnehmen. Melden Sie sich binnen fünf Tagen bei einer Beratungsstelle für Gewaltprävention; das ist Pflicht, solange die Behörde das Verbot nicht aufhebt. Nennen Sie eine Adresse für Post, sonst darf Post dazu ohne Zustellversuch hinterlegt werden. Beschweren können Sie sich beim Landesverwaltungsgericht binnen sechs Wochen, gerechnet ab dem Tag, an dem Sie von der Rechtsverletzung erfahren. -/
theorem frage_eigene_wohnung_verlassen :
    eigeneWohnung ja ja = ja ∧ eigeneWohnung nein ja = nein ∧ (Lage.schritte ⟨true, true⟩).contains .schluesselAbnehmen = true ∧ (Lage.schritte ⟨true, true⟩).contains .packenLassen = true ∧
    hinterlegungOhneVersuch true false = true ∧ beschwerdeMoeglich .persoenlich false = true ∧
    SPG.Betretungsverbot.kontaktfristEnde 0 = 5 ∧ SPG.Betretungsverbot.beratungsFolge 0 true ⟨none, false⟩ = .entfaellt := by decide

open SPG.Sicherstellung in
/-- **Frage:** Die Polizei hat bei einem Streit Ihren Baseballschläger mitgenommen. Bekommen Sie ihn zurück? **Antwort:** Ja, sobald keine Gefahr mehr besteht. Halten Sie schon die Abnahme für rechtswidrig, haben Sie in Österreich nur sechs Wochen für die Beschwerde beim Landesverwaltungsgericht, gerechnet ab dem Tag, an dem Sie von der Rechtsverletzung erfahren. Die Rückgabe beantragen Sie innerhalb von sechs Monaten ab der Abnahme. Sonst verfällt die Sache von selbst, wenn sie noch gefährlich ist oder die Behörde keinen Eigentümer kennt. Lassen Sie sich die Abnahme bestätigen. -/
theorem frage_sache_abgenommen :
    (Grund.angriff ja).verbleib false true = .ausfolgen ∧ (Grund.angriff ja).bestaetigung = true ∧ Hindernis.verfall ⟨true, false, none, false⟩ ⟨2026, 1, 10⟩ ⟨2026, 7, 11⟩ = .durchZeitablauf ∧
    Hindernis.verfall ⟨true, false, some ⟨2026, 3, 1⟩, false⟩ ⟨2026, 1, 10⟩ ⟨2026, 7, 11⟩ = .keiner := by
  decide +kernel

open SPG.Fundamt in
/-- **Frage:** Sie haben eine Sache um 80 Euro beim Fundamt abgegeben, und niemand hat sich gemeldet. Wie lange können Sie sie holen? **Antwort:** Sechs Wochen, sobald seit der Anzeige ein halbes Jahr vorbei ist. Haben Sie den Fund in Österreich am 10. Jänner 2026 angezeigt, geht das vom 11. Juli bis 21. August 2026. Danach verfällt er, und eine Warnung schreibt das Gesetz nur bei mehr als 100 Euro vor. Tragen Sie sich den Termin also ein. -/
theorem frage_fund_abholen :
    finder ⟨2026, 1, 10⟩ 8000 none ⟨2026, 7, 10⟩ = .nochNicht ∧ finder ⟨2026, 1, 10⟩ 8000 none ⟨2026, 7, 11⟩ = .abholbar ∧ finder ⟨2026, 1, 10⟩ 8000 none ⟨2026, 8, 21⟩ = .abholbar ∧
    finder ⟨2026, 1, 10⟩ 8000 none ⟨2026, 8, 22⟩ = .verfallen ∧ finder ⟨2026, 1, 10⟩ 30000 none ⟨2027, 6, 1⟩ = .abholbar := by
  decide +kernel

open SPG.Zwang in
/-- **Frage:** Darf die Polizei Ihnen bei jeder Festnahme Handschellen anlegen? **Antwort:** Nein, nur wenn es nötig ist, etwa weil Sie sich wehren oder flüchten könnten. Vorher muss sie in Österreich den Zwang ankündigen, außer sie muss einen Angriff sofort abwehren. War schon die Festnahme rechtswidrig, sind es auch die Handschellen. Wehren Sie sich nicht, sondern beschweren Sie sich beim Landesverwaltungsgericht; dafür haben Sie sechs Wochen ab dem Tag, an dem Sie von der Rechtsverletzung erfahren. -/
theorem frage_handschellen :
    Zwangslage.erlaubt ⟨ja, false, nein, ja⟩ = nein ∧ Zwangslage.erlaubt ⟨ja, false, ja, ja⟩ = ja ∧ Zwangslage.erlaubt ⟨nein, false, ja, ja⟩ = nein ∧ mussAndrohen true false nein = ja ∧ mussAndrohen true true ja = nein := by decide

open SPG.Sportveranstaltung in
/-- **Frage:** Sie müssen sich während eines Fußballspiels bei der Polizei melden und haben Beschwerde erhoben. Dürfen Sie zu Hause bleiben? **Antwort:** Nein, die Beschwerde schiebt die Pflicht in Österreich nicht auf. Nur Krankheit oder ein anderes begründetes Hindernis entschuldigt Sie. Sonst kann die Polizei Sie vorführen, wenn der Bescheid das angedroht hat. -/
theorem frage_meldeauflage_stadion :
    Meldelage.folge ⟨true, false, false, true, true⟩ = .mussErscheinen ∧ Meldelage.folge ⟨true, false, true, true, true⟩ = .vorfuehrungMoeglich ∧ Meldelage.folge ⟨true, true, true, true, true⟩ = .keinePflicht := by decide

end AustrianLawLean.Fragen.PolizeiBefugnisse
