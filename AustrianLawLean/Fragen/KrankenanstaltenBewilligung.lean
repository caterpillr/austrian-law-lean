import AustrianLawLean.OoeKAG.Bewilligung
import AustrianLawLean.OoeKAG.Dienste
import AustrianLawLean.OoeKAG.Aufsicht
import AustrianLawLean.SKAG.Bewilligung
import AustrianLawLean.SKAG.Dienste
import AustrianLawLean.StKAG.Bewilligung
import AustrianLawLean.StKAG.Dienste
import AustrianLawLean.StKAG.Betrieb

/-!
# Fragen: Spitäler bewilligen und führen (Oberösterreich, Salzburg, Steiermark)

Keine Rechtsauskunft. Siehe README.

Die Antworten gelten für die am 28. Dezember 2026 geltenden Fassungen der drei Krankenanstaltengesetze.
-/

namespace AustrianLawLean.Fragen.KrankenanstaltenBewilligung

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean

/-- **Frage:** Sie haben für Ihr privates Spital in Oberösterreich am 9. März 2026 die Errichtungsbewilligung bekommen und bis zum 10. März
2029 nicht zu bauen begonnen. Darf die Landesregierung die Bewilligung zurücknehmen, wenn das für eine bedarfsgerechte
Versorgung geboten ist?
    **Antwort:** Ja. In Oberösterreich darf sie das nach drei Jahren ohne Baubeginn, wenn es zur Sicherung einer dem Bedarf
    entsprechenden Spitalspflege geboten ist. -/
theorem ooe_spaeter_baubeginn : OoeKAG.Bewilligung.zuruecknahmeWegenNichtbeginnsErlaubt ⟨2026, 3, 9⟩ ⟨2029, 3, 10⟩ none .ja = some .ja := by decide +kernel

/-- **Frage:** Sie betreiben in Oberösterreich ein Spital, das weder einer Gebietskörperschaft noch einer öffentlich-rechtlichen
Körperschaft oder deren Gesellschaft gehört. Reicht Ihnen eine Haftpflichtversicherung über 1,5 Millionen Euro je
Versicherungsfall?
    **Antwort:** Nein. In Oberösterreich müssen es mindestens 2 Millionen Euro je Versicherungsfall sein, auch wenn die
    Jahresgrenze hoch ist. -/
theorem ooe_versicherung_klein : OoeKAG.Bewilligung.vertragGenuegt ⟨2026, 12, 28⟩ true 150000000 (some 5000000000) false = some false := by decide +kernel

/-- **Frage:** Ihr privates Spital in Oberösterreich hat 200 Betten, davon 80 in der Sonderklasse, und wurde nicht schon früher gemeinnützig
geführt. Kann es gemeinnützig sein?
    **Antwort:** Nein. In Oberösterreich dürfen es höchstens ein Viertel sein, also 50 Betten. -/
theorem ooe_sonderklasse : OoeKAG.Aufsicht.gemeinnuetzig ⟨2026, 12, 28⟩ false { OoeKAG.Aufsicht.musterAnstalt with sonderklasseBetten := 80 } = some .nein := by decide

/-- **Frage:** Sie führen in Oberösterreich ein Spital mit 320 Betten. Muss die Hygienefachkraft bei Ihnen hauptberuflich tätig sein?
    **Antwort:** Ja. In Oberösterreich gilt das für bettenführende Spitäler mit mehr als 300 Betten. -/
theorem ooe_hygienefachkraft : OoeKAG.Dienste.hygienepflicht ⟨2026, 12, 28⟩ .bettenfuehrend 320 = some (some ⟨true, true, true⟩) := by decide

/-- **Frage:** Sie führen in Salzburg ein privates Spital mit einer bettenführenden Unfallchirurgie. Brauchen Sie eine Opferschutzgruppe?
    **Antwort:** Ja. In Salzburg hängt das an den Abteilungen, nicht am Träger. Ausnahme: Die Kinderschutzgruppe übernimmt die
    Aufgaben mit, oder es gibt eine gemeinsame Gewaltschutzgruppe. -/
theorem sbg_opferschutz_privat : SKAG.Dienste.opferschutzgruppePflicht ⟨2026, 12, 28⟩ true false false = some true := by decide

/-- **Frage:** Sie sollen laut Bescheid mit dem Bau Ihres Spitals in Salzburg bis Montag, 9. März 2026, beginnen und tun es erst am 10.
März. Ist die Bewilligung weg?
    **Antwort:** Ja. In Salzburg erlischt die Errichtungsbewilligung mit Ablauf der Frist, wenn bis dahin nicht begonnen worden
    ist. -/
theorem sbg_baufrist : SKAG.Bewilligung.erloschenWegenNichtbeginns ⟨2026, 3, 9⟩ ⟨2026, 3, 11⟩ (some ⟨2026, 3, 10⟩) = some .ja := by decide +kernel

/-- **Frage:** Ihr Spital in Salzburg dient der Forschung und Lehre einer Medizinischen Universität, und deren gleichwertige Kommission
übernimmt die Aufgaben der Ethikkommission. Ist dann noch die Ethikkommission des Landes zuständig?
    **Antwort:** Nein. Dann wird in Salzburg für dieses Spital keine Kommission nach dem Salzburger Gesetz errichtet. -/
theorem sbg_uni_ethik : SKAG.Dienste.landeskommissionZustaendig ⟨2026, 12, 28⟩ true true = some false := by decide

/-- **Frage:** Sie haben für Ihr privates Spital in der Steiermark am 9. März 2021 die Errichtungsbewilligung bekommen, haben am 11. März
2026 noch keine Betriebsbewilligung und keine Verlängerung beantragt. Ist die Errichtungsbewilligung erloschen?
    **Antwort:** Ja. In der Steiermark erlischt sie nach fünf Jahren ohne Betriebsbewilligung. -/
theorem stmk_fuenf_jahre : StKAG.Betrieb.erloschen ⟨2021, 3, 9⟩ ⟨2026, 3, 11⟩ none 5 .keiner = .ja := by decide +kernel

/-- **Frage:** Sie führen in der Steiermark ein Spital mit Kinder- und Jugendpsychiatrie, aber ohne Kinderheilkunde, Kinderchirurgie und
Gewaltschutzgruppe. Brauchen Sie eine Kinderschutzgruppe?
    **Antwort:** Ja. Die Steiermark nennt die Kinder- und Jugendpsychiatrie ausdrücklich. -/
theorem stmk_kinderpsychiatrie : StKAG.Dienste.kinderschutzgruppePflicht ⟨2026, 12, 28⟩ false false true false = some true := by decide

/-- **Frage:** Sie führen in der Steiermark ein Spital, das Akut- und Erstversorgung nur ambulant anbietet. Brauchen Sie eine
Opferschutzgruppe?
    **Antwort:** Offen. Das steirische Gesetz sagt „im ambulanten und stationären Bereich“ und lässt nicht erkennen, ob ein
    Bereich genügt. -/
theorem stmk_akut_nur_ambulant : StKAG.Dienste.opferschutzgruppePflicht ⟨2026, 12, 28⟩ true false false false = some .offen := by decide

end AustrianLawLean.Fragen.KrankenanstaltenBewilligung
