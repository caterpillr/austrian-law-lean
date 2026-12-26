import AustrianLawLean.ArbVG.Versammlung43
import AustrianLawLean.ArbVG.Wahlverfahren51
import AustrianLawLean.ArbVG.Wahlanfechtung59
import AustrianLawLean.ArbVG.Geschaeftsfuehrung66
import AustrianLawLean.ArbVG.Betriebsratsfonds73

/-!
# Fragen: Betriebsrat in der Praxis

Beispielfragen an die Module zu Betriebsversammlung, Wahl und Geschäftsführung des Betriebsrats und zur Betriebsratsumlage
(§§ 43 bis 75 ArbVG). Die Antworten gelten im Modell (siehe Dateikopf der Module); was dem Modell als Wertung oder Tatsache
zugrunde liegt, steht im Sachverhalt der Frage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BetriebsratInDerPraxis

open AustrianLawLean.ArbVG.Versammlung43 in
/-- **Frage:** Reicht es, wenn die Betriebsversammlung in Ihrem Betrieb einmal im Jahr stattfindet?
    **Antwort:** Nein. Die Betriebsversammlung muss in jedem Kalenderhalbjahr mindestens einmal stattfinden. Nur für die
    Betriebshauptversammlung genügt einmal im Kalenderjahr. -/
theorem frage_betriebsversammlung_einmal_im_jahr :
    arbvgMindestzahlErfuellt .betrieb 1 0 = false ∧ arbvgMindestzahlErfuellt .betrieb 1 1 = true ∧
    arbvgMindestzahlErfuellt .haupt 1 0 = true := by
  decide

open AustrianLawLean.ArbVG.Versammlung43 in
/-- **Frage:** Die Betriebsversammlung findet während Ihrer Arbeitszeit statt. Bekommen Sie das Entgelt weiter?
    **Antwort:** Nicht automatisch. Die Teilnahme allein gibt kein Entgelt. Kollektivvertrag oder Betriebsvereinbarung können es
    vorsehen; für Betriebsratsmitglieder gilt Eigenes. -/
theorem frage_entgelt_waehrend_versammlung :
    arbvgEntgeltGrundlage false false = .keine ∧ arbvgEntgeltGrundlage true false = .kollektivvertrag ∧
    arbvgEntgeltGrundlage false true = .betriebsvereinbarung := by
  decide

open AustrianLawLean.ArbVG.Versammlung43 in
/-- **Frage:** Dürfen der Betriebsinhaber oder seine Vertretung im Betrieb an der Betriebsversammlung teilnehmen?
    **Antwort:** Nein, nicht ohne Einladung. Die Versammlung ist nicht öffentlich. Gewerkschaft und Arbeiterkammer dürfen dagegen
    immer Vertreter entsenden. -/
theorem frage_chef_in_der_versammlung :
    arbvgTeilnahme .betriebsinhaber false = false ∧ arbvgTeilnahme .betriebsinhaber true = true ∧
    arbvgTeilnahme .interessenvertretung false = true := by
  decide

open AustrianLawLean.ArbVG.Wahlverfahren51 AustrianLawLean.AVG.Fristen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie sind am Tag der Betriebsratswahl auf Urlaub. Dürfen Sie per Brief wählen?
    **Antwort:** Ja. Beantragen Sie aber rechtzeitig eine Wahlkarte. Der Antrag muss spätestens am achten Tag vor dem ersten Wahltag
    beim Wahlvorstand sein. Der Wahlvorstand kann diese Frist verkürzen oder die Karte von sich aus ausstellen. -/
theorem frage_briefwahl_urlaub :
    arbvgBriefwahlRecht .urlaub ⟨2026, 3, 1⟩ = some ja ∧ arbvgBriefwahlRecht .keiner ⟨2026, 3, 1⟩ = some nein ∧
    arbvgWahlkarteRechtzeitig kalender2026 ⟨2026, 3, 17⟩ ⟨2026, 3, 9⟩ false = ja ∧
    arbvgWahlkarteRechtzeitig kalender2026 ⟨2026, 3, 17⟩ ⟨2026, 3, 10⟩ false = nein := by
  decide +kernel

open AustrianLawLean.ArbVG.Wahlanfechtung59 AustrianLawLean.AVG.Fristen in
/-- **Frage:** Das Wahlergebnis wurde Ihnen am 6. Februar 2026 mitgeteilt. Reicht es, die Anfechtungsklage am 6. März 2026 zur Post
    zu geben?
    **Antwort:** Ja. Die Frist läuft einen Monat ab der Mitteilung, also bis zum 6. März 2026. Es genügt, die Klage am letzten Tag zur
    Post zu geben. Fällt das Ende auf ein Wochenende oder einen Feiertag, gilt der nächste Werktag. -/
theorem frage_wahl_anfechten_frist :
    arbvgAnfechtungsEnde kalender2026 ⟨2026, 2, 6⟩ = .bis ⟨2026, 3, 6⟩ ∧
    arbvgRechtzeitig (.bis ⟨2026, 3, 6⟩) ⟨2026, 3, 11⟩ (some ⟨2026, 3, 6⟩) = .ja ∧
    arbvgRechtzeitig (.bis ⟨2026, 3, 6⟩) ⟨2026, 3, 11⟩ (some ⟨2026, 3, 7⟩) = .nein := by
  decide +kernel

open AustrianLawLean.ArbVG.Geschaeftsfuehrung66 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Reicht die einfache Mehrheit, damit der Betriebsrat einer Kündigung zustimmt?
    **Antwort:** Nein. Die Zustimmung braucht zwei Drittel der abgegebenen Stimmen. Bei sechs Mitgliedern, die alle abstimmen,
    genügen vier Stimmen, drei nicht. Gegenüber einem gutgläubigen Betriebsinhaber kann die Erklärung des Vorsitzenden trotzdem
    wirken. -/
theorem frage_zustimmung_zur_kuendigung :
    arbvgBeschluss .zustimmungZurKuendigungOderEntlassung 6 6 4 2 0 none none = some ja ∧
    arbvgBeschluss .zustimmungZurKuendigungOderEntlassung 6 6 3 2 0 none none = some nein ∧
    arbvgZustimmungGegenueberInhaber nein .vorsitz nein = ja := by
  decide

open AustrianLawLean.ArbVG.Geschaeftsfuehrung66 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ihr Betriebsrat hat zwei Mitglieder und eines ist dagegen. Kommt trotzdem ein Beschluss zustande?
    **Antwort:** Nein. Bei zwei Mitgliedern kommt ein Beschluss nur zustande, wenn beide zustimmen. Auch die Stimme des Vorsitzenden
    entscheidet hier nicht. -/
theorem frage_zwei_mitglieder_uneinig :
    arbvgBeschluss .allgemein 2 2 1 1 0 (some true) none = some nein ∧ arbvgBeschluss .allgemein 2 2 2 0 0 none none = some ja := by
  decide

open AustrianLawLean.ArbVG.Betriebsratsfonds73 in
/-- **Frage:** Darf die Betriebsratsumlage ein Prozent Ihres Bruttoentgelts betragen?
    **Antwort:** Nein. Sie darf höchstens ein halbes Prozent betragen. Bei 3.000 Euro brutto sind das höchstens 15 Euro. -/
theorem frage_umlage_ein_prozent :
    arbvgUmlageZulaessig 3000 300000 = false ∧ arbvgUmlageZulaessig 1500 300000 = true ∧
    arbvgUmlageZulaessig 1501 300000 = false := by
  decide

end AustrianLawLean.Fragen.BetriebsratInDerPraxis
