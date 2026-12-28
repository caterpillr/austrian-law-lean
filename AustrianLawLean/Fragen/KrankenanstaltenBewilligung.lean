import AustrianLawLean.OoeKAG.Bewilligung
import AustrianLawLean.OoeKAG.Dienste
import AustrianLawLean.OoeKAG.Aufsicht
import AustrianLawLean.SKAG.Bewilligung
import AustrianLawLean.SKAG.Dienste
import AustrianLawLean.StKAG.Bewilligung
import AustrianLawLean.StKAG.Dienste

/-!
# Fragen: Spitäler bewilligen und führen (Oberösterreich, Salzburg, Steiermark)

Keine Rechtsauskunft. Siehe README.

Die Antworten gelten für die am 28. Dezember 2026 geltenden Fassungen der drei Krankenanstaltengesetze.
-/

namespace AustrianLawLean.Fragen.KrankenanstaltenBewilligung

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean

/-- **Frage:** Ein privates Spital in Oberösterreich hat am 9. März 2026 die Errichtungsbewilligung bekommen und bis zum 10. März 2029 nicht zu bauen begonnen. Darf die Landesregierung die Bewilligung zurücknehmen, wenn das für eine bedarfsgerechte Versorgung geboten ist?
    **Antwort:** Ja. In Oberösterreich darf sie das nach drei Jahren ohne Baubeginn, wenn es zur Sicherung einer dem Bedarf entsprechenden Spitalspflege geboten ist. -/
theorem ooe_spaeter_baubeginn : OoeKAG.Bewilligung.zuruecknahmeWegenNichtbeginnsErlaubt ⟨2026, 3, 9⟩ ⟨2029, 3, 10⟩ none .ja = some .ja := by decide +kernel

/-- **Frage:** Ein Spital in Oberösterreich wird weder von einer Gebietskörperschaft noch von einer öffentlich-rechtlichen Körperschaft oder deren Gesellschaft betrieben. Reicht ihm eine Haftpflichtversicherung über 1,5 Millionen Euro je Versicherungsfall?
    **Antwort:** Nein. In Oberösterreich müssen es mindestens 2 Millionen Euro je Versicherungsfall sein, auch wenn die Jahresgrenze hoch ist. -/
theorem ooe_versicherung_klein : OoeKAG.Bewilligung.vertragGenuegt ⟨2026, 12, 28⟩ true 150000000 (some 5000000000) false = some false := by decide +kernel

/-- **Frage:** Ein privates Spital in Oberösterreich hat 200 Betten, davon 80 in der Sonderklasse, und wurde nicht schon früher gemeinnützig geführt. Kann es gemeinnützig sein?
    **Antwort:** Nein. In Oberösterreich dürfen es höchstens ein Viertel sein, also 50 Betten. -/
theorem ooe_sonderklasse : OoeKAG.Aufsicht.gemeinnuetzig ⟨2026, 12, 28⟩ false { OoeKAG.Aufsicht.musterAnstalt with sonderklasseBetten := 80 } = some .nein := by decide

/-- **Frage:** Muss die Hygienefachkraft in einem Spital in Oberösterreich mit 320 Betten hauptberuflich tätig sein?
    **Antwort:** Ja. In Oberösterreich gilt das für bettenführende Spitäler mit mehr als 300 Betten. -/
theorem ooe_hygienefachkraft : OoeKAG.Dienste.hygienepflicht ⟨2026, 12, 28⟩ .bettenfuehrend 320 = some (some ⟨true, true, true⟩) := by decide

/-- **Frage:** Muss ein privates Spital in Salzburg mit einer bettenführenden Unfallchirurgie eine Opferschutzgruppe haben?
    **Antwort:** Ja. In Salzburg hängt das an den Abteilungen, nicht am Träger. Ausnahme: Die Kinderschutzgruppe übernimmt die Aufgaben mit, oder es gibt eine gemeinsame Gewaltschutzgruppe. -/
theorem sbg_opferschutz_privat : SKAG.Dienste.opferschutzgruppePflicht ⟨2026, 12, 28⟩ true false false = some true := by decide

/-- **Frage:** Ein Spital in Salzburg soll laut Bescheid bis Montag, 9. März 2026, mit dem Bau beginnen und tut es erst am 10. März. Ist die Bewilligung weg?
    **Antwort:** Ja. In Salzburg erlischt die Errichtungsbewilligung mit Ablauf der Frist, wenn bis dahin nicht begonnen worden ist. -/
theorem sbg_baufrist : SKAG.Bewilligung.erloschenWegenNichtbeginns ⟨2026, 3, 9⟩ ⟨2026, 3, 11⟩ (some ⟨2026, 3, 10⟩) = some .ja := by decide +kernel

/-- **Frage:** Ist die Ethikkommission des Landes Salzburg für ein Spital zuständig, wenn es der Forschung und Lehre einer Medizinischen Universität dient und deren gleichwertige Kommission die Aufgaben übernimmt?
    **Antwort:** Nein. Dann wird für dieses Spital keine Kommission nach dem Salzburger Gesetz errichtet. -/
theorem sbg_uni_ethik : SKAG.Dienste.landeskommissionZustaendig ⟨2026, 12, 28⟩ true true = some false := by decide

/-- **Frage:** Ein privates Spital in der Steiermark hat am 9. März 2020 die Errichtungsbewilligung bekommen und am 11. März 2025 noch keine Betriebsbewilligung; eine Verlängerung wurde nicht beantragt. Ist die Errichtungsbewilligung erloschen?
    **Antwort:** Ja. In der Steiermark erlischt sie nach fünf Jahren ohne Betriebsbewilligung. -/
theorem stmk_fuenf_jahre : StKAG.Bewilligung.erloschenOhneBetriebsbewilligung ⟨2020, 3, 9⟩ ⟨2025, 3, 11⟩ none .keine = some (some true) := by decide +kernel

/-- **Frage:** Muss ein Spital in der Steiermark mit Kinder- und Jugendpsychiatrie, aber ohne Kinderheilkunde und Kinderchirurgie und ohne Gewaltschutzgruppe, eine Kinderschutzgruppe haben?
    **Antwort:** Ja. Die Steiermark nennt die Kinder- und Jugendpsychiatrie ausdrücklich. -/
theorem stmk_kinderpsychiatrie : StKAG.Dienste.kinderschutzgruppePflicht ⟨2026, 12, 28⟩ false false true false = some true := by decide

/-- **Frage:** Muss ein Spital in der Steiermark, das Akut- und Erstversorgung nur ambulant anbietet, eine Opferschutzgruppe haben?
    **Antwort:** Offen. Das Gesetz sagt „im ambulanten und stationären Bereich“ und lässt nicht erkennen, ob ein Bereich genügt. -/
theorem stmk_akut_nur_ambulant : StKAG.Dienste.opferschutzgruppePflicht ⟨2026, 12, 28⟩ true false false false = some .offen := by decide

end AustrianLawLean.Fragen.KrankenanstaltenBewilligung
