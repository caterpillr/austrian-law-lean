import AustrianLawLean.NOeLVBG.Nebengebuehren
import AustrianLawLean.NOeLVBG.Freistellung
import AustrianLawLean.NOeLVBG.Gesundheit
import AustrianLawLean.NOeLVBG.Sondergruppen

/-!
# Fragen: Niederösterreichische Landes-Vertragsbedienstete (Nebengebühren, Freistellung, Gesundheit, Lehrpersonen)

Beispielfragen an die Module `NOeLVBG.Nebengebuehren`, `NOeLVBG.Freistellung`, `NOeLVBG.Gesundheit` und `NOeLVBG.Sondergruppen`. Die Antworten gelten
im Modell und nur für Dienstverhältnisse, auf die das NÖ Landes-Vertragsbedienstetengesetz anzuwenden ist (nicht für Beschäftigte nach dem
NÖ Landes-Bedienstetengesetz). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NOeLvbgRegeln

open AustrianLawLean.Grundlagen (Datum)

open AustrianLawLean.NOeLVBG.Nebengebuehren in
/-- **Frage:** Sie haben als Vertragsbedienstete oder Vertragsbediensteter des Landes Niederösterreich nach dem alten Vertragsbedienstetenrecht Rufbereitschaft. Bekommen Sie für eine Stunde am Sonntag mehr als für eine Stunde am Werktag?
    **Antwort:** Ja. Am Sonntag oder Feiertag sind es 0,7 vom Tausend des maßgeblichen Gehalts je Stunde, am Werktag 0,5 (§ 36 Abs 4 NÖ LVBG). -/
theorem frage_noe_rufbereitschaft_sonntag :
    rufbereitschaft 400000 0 1 > rufbereitschaft 400000 1 0 := by decide

open AustrianLawLean.NOeLVBG.Nebengebuehren in
/-- **Frage:** Sie arbeiten beim Land Niederösterreich nach dem alten Vertragsbedienstetenrecht, bekommen eine Reisebeihilfe aus einer anderen als den ersten vier Gruppen der Liste im Gesetz und werden krank. Wird die Beihilfe weitergezahlt?
    **Antwort:** Nein. Sie ist schon mit dem ersten Tag der Abwesenheit einzustellen; nur in den ersten vier Gruppen erst nach sechs Wochen (§ 36 Abs 10 NÖ LVBG). -/
theorem frage_noe_reisebeihilfe_krank :
    gebuehrtBeiKrankheit false none 1 = false := by decide

open AustrianLawLean.NOeLVBG.Freistellung in
/-- **Frage:** Sie sind als Vertragsbedienstete oder Vertragsbediensteter des Landes Niederösterreich nach dem alten Vertragsbedienstetenrecht angestellt und wurden in den Gemeinderat gewählt. Werden Sie deshalb ganz vom Dienst freigestellt?
    **Antwort:** Nein. Sie bekommen die freie Zeit, die Sie für das Mandat brauchen (§ 50 Abs 3 NÖ LVBG). -/
theorem frage_noe_gemeinderat_freizeit :
    anspruch .gemeindemandat = .freieZeit := by decide

open AustrianLawLean.NOeLVBG.Freistellung in
/-- **Frage:** Sie sind als Vertragsbedienstete oder Vertragsbediensteter des Landes Niederösterreich nach dem alten Recht in den Nationalrat gewählt, bekommen dafür einen Bezug im Sinn des § 50 Abs 7 und bleiben im Dienst. Wird Ihr Gehalt vom Land gekürzt?
    **Antwort:** Ja, um ein Viertel, für die Zeit, für die Ihnen ein Bezug als Abgeordnete oder Abgeordneter im Sinn der Bestimmung gebührt; bestimmte Nebengebühren werden nicht gekürzt (§ 50 Abs 7 NÖ LVBG). -/
theorem frage_noe_nationalrat_kuerzung :
    bezuege .nationalratOderBundesrat .offen .ja 400000 0 ⟨2027, 1, 1⟩ = some (400000 * 75) := by decide

open AustrianLawLean.NOeLVBG.Gesundheit in
/-- **Frage:** Sie können Ihre Arbeit beim Land Niederösterreich aus gesundheitlichen Gründen nicht mehr machen und haben am 15. Jänner 2027 schriftlich eine andere angeboten bekommen. Ohne besondere Gründe für eine Verlängerung: Reicht Ihre Stellungnahme am 16. Februar noch?
    **Antwort:** Nein. Die Monatsfrist endete am 15. Februar 2027 (§ 58 Abs 1 NÖ LVBG). -/
theorem frage_noe_stellungnahme_spaet :
    rechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ .nein = some .nein := by decide +kernel

open AustrianLawLean.NOeLVBG.Gesundheit in
/-- **Frage:** Sie haben als gesundheitlich nicht mehr geeignete Vertragsbedienstete oder Vertragsbediensteter des Landes Niederösterreich ein Angebot für eine andere zumutbare Arbeit und lassen die Frist, die am 15. Februar 2027 endet, ohne Stellungnahme verstreichen. Endet Ihr Dienstverhältnis?
    **Antwort:** Ja, mit Ende Februar 2027, also mit dem Ablauf des Monats (§ 60 Abs 1 lit e NÖ LVBG). -/
theorem frage_noe_schweigen_ende :
    endetNachLitE .ja .nein .ja = .ja ∧ endeMitMonat ⟨2027, 2, 15⟩ = ⟨2027, 2, 28⟩ := by decide

open AustrianLawLean.NOeLVBG.Gesundheit in
/-- **Frage:** Sie sind unkündbar beim Land Niederösterreich und erfüllen am 15. Mai 2027 mit Ihrem 45. Geburtstag alle Voraussetzungen für den Ersatz der Höherversicherungsbeiträge. Läuft der Ersatz schon ab diesem Tag?
    **Antwort:** Nein. Der Zeitraum von 120 Monaten beginnt erst am 1. Juli 2027 (§ 59 Abs 3 NÖ LVBG). -/
theorem frage_noe_hoeherversicherung_beginn :
    ersatzbeginn ⟨2027, 5, 15⟩ = some ⟨2027, 7, 1⟩ := by decide

open AustrianLawLean.NOeLVBG.Sondergruppen in
/-- **Frage:** Sie unterrichten seit 2010 als Vertragslehrperson an einer Privatschule des Landes Niederösterreich. Gilt für Sie das Urlaubsausmaß der übrigen Vertragsbediensteten?
    **Antwort:** Nein. Die Bestimmungen über den Erholungsurlaub sind für Vertragslehrpersonen ausgenommen; sinngemäß gilt nach dem Gesetz die Regelung über Ferien und Urlaub des Bundes, die das Modell nicht rechnet (§ 69 Abs 2 und 3 NÖ LVBG). -/
theorem frage_noe_lehrer_urlaub :
    giltFuerVertragslehrer .p44 .einsL ⟨2010, 9, 1⟩ ⟨2027, 1, 15⟩ = some false := by decide

open AustrianLawLean.NOeLVBG.Sondergruppen in
/-- **Frage:** Sie werden beim Land Niederösterreich nach dem alten Vertragsbedienstetenrecht im Entlohnungsschema I ohne Dienstprüfung aufgenommen, ohne Sondervertrag, und sollen sie nachholen. Genügt es, wenn Ihnen dafür ein Jahr eingeräumt wird?
    **Antwort:** Nein. Die Frist muss mindestens 18 Monate ab Dienstantritt betragen (§ 5 Abs 2 NÖ LVBG). -/
theorem frage_noe_dienstpruefung_frist :
    pruefungsfristReicht false ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = some false := by decide

end AustrianLawLean.Fragen.NOeLvbgRegeln
