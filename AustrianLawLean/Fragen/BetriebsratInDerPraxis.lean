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
    **Antwort:** Nein. Die Betriebsversammlung muss mindestens einmal in jedem Kalenderhalbjahr stattfinden (§ 43 Abs 1 ArbVG).
    Nur für die Betriebshauptversammlung genügt einmal im Kalenderjahr. -/
theorem frage_betriebsversammlung_einmal_im_jahr :
    arbvgMindestzahlErfuellt .betrieb 1 0 = false ∧ arbvgMindestzahlErfuellt .betrieb 1 1 = true ∧
    arbvgMindestzahlErfuellt .haupt 1 0 = true := by
  decide

open AustrianLawLean.ArbVG.Versammlung43 in
/-- **Frage:** Die Betriebsversammlung findet während Ihrer Arbeitszeit statt. Bekommen Sie das Entgelt weiter?
    **Antwort:** Offen, es kommt auf Kollektivvertrag oder Betriebsvereinbarung an (§ 47 Abs 1 ArbVG). Regelt keiner von beiden
    die Fortzahlung, gibt es im Modell keine Grundlage dafür. Den Anspruch auf Freistellung selbst haben Sie, wenn die Versammlung
    dem Betriebsinhaber während der Arbeitszeit zumutbar ist. -/
theorem frage_entgelt_waehrend_versammlung :
    arbvgEntgeltGrundlage false false = .keine ∧ arbvgEntgeltGrundlage true false = .kollektivvertrag ∧
    arbvgEntgeltGrundlage false true = .betriebsvereinbarung ∧
    arbvgFreistellung .ja true = .ja ∧ arbvgFreistellung .nein true = .nein := by
  decide

open AustrianLawLean.ArbVG.Versammlung43 in
/-- **Frage:** Darf Ihre Chefin oder Ihr Chef an der Betriebsversammlung teilnehmen?
    **Antwort:** Nein, nicht ohne Einladung (§ 48 ArbVG). Die Versammlung ist nicht öffentlich; der Betriebsinhaber kann nur auf
    Einladung der Einberufer teilnehmen. Gewerkschaft und Arbeiterkammer dürfen dagegen immer Vertreter entsenden. -/
theorem frage_chef_in_der_versammlung :
    arbvgTeilnahme .betriebsinhaber false = false ∧ arbvgTeilnahme .betriebsinhaber true = true ∧
    arbvgTeilnahme .interessenvertretung false = true := by
  decide

open AustrianLawLean.ArbVG.Wahlverfahren51 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie sind am Tag der Betriebsratswahl auf Urlaub. Dürfen Sie per Brief wählen?
    **Antwort:** Ja. Wer wegen Urlaubs am Wahltag verhindert ist, hat das Recht auf briefliche Stimmabgabe (§ 56 Abs 3 ArbVG).
    Die Stimme ist im Postweg abzugeben. -/
theorem frage_briefwahl_urlaub :
    arbvgBriefwahlRecht .urlaub = ja ∧ arbvgBriefwahlRecht .keiner = nein := by
  decide

open AustrianLawLean.ArbVG.Wahlanfechtung59 AustrianLawLean.AVG.Fristen in
/-- **Frage:** Das Ergebnis der Betriebsratswahl wurde Ihnen am 6. Februar 2026 mitgeteilt. Bis wann können Sie die Wahl anfechten?
    **Antwort:** Bis einschließlich 6. März 2026, binnen eines Monats ab der Mitteilung (§ 59 ArbVG). Fällt das Ende auf ein
    Wochenende oder einen Feiertag, gilt der nächste Werktag (§ 169 ArbVG mit § 33 Abs 2 AVG). Gemeint ist der Tag des Einlangens
    bei Gericht; den Postlauf rechnet das Modell nicht. -/
theorem frage_wahl_anfechten_frist :
    arbvgAnfechtungsEnde kalender2026 ⟨2026, 2, 6⟩ = .bis ⟨2026, 3, 6⟩ ∧
    arbvgRechtzeitig (.bis ⟨2026, 3, 6⟩) ⟨2026, 3, 6⟩ = .ja ∧ arbvgRechtzeitig (.bis ⟨2026, 3, 6⟩) ⟨2026, 3, 7⟩ = .nein := by
  decide +kernel

open AustrianLawLean.ArbVG.Geschaeftsfuehrung66 in
/-- **Frage:** Reicht die einfache Mehrheit, damit der Betriebsrat einer Kündigung zustimmt?
    **Antwort:** Nein. Die Zustimmung zur Kündigung oder Entlassung braucht zwei Drittel der abgegebenen Stimmen (§ 68 Abs 2 ArbVG).
    Bei sechs Mitgliedern, die alle abstimmen, genügen also vier Stimmen, drei nicht. -/
theorem frage_zustimmung_zur_kuendigung :
    arbvgBeschluss .zustimmungZurKuendigungOderEntlassung 6 6 4 2 0 none = .ja ∧
    arbvgBeschluss .zustimmungZurKuendigungOderEntlassung 6 6 3 2 0 none = .nein ∧
    arbvgBeschluss .allgemein 6 6 4 2 0 none = .ja := by
  decide

open AustrianLawLean.ArbVG.Geschaeftsfuehrung66 in
/-- **Frage:** Ihr Betriebsrat hat zwei Mitglieder und eines ist dagegen. Kommt trotzdem ein Beschluss zustande?
    **Antwort:** Nein. Besteht der Betriebsrat aus zwei Mitgliedern, kommt ein Beschluss nur bei Übereinstimmung beider zustande
    (§ 68 Abs 2 ArbVG). Auch die Stimme des Vorsitzenden entscheidet hier nicht. -/
theorem frage_zwei_mitglieder_uneinig :
    arbvgBeschluss .allgemein 2 2 1 1 0 (some true) = .nein ∧ arbvgBeschluss .allgemein 2 2 2 0 0 none = .ja := by
  decide

open AustrianLawLean.ArbVG.Betriebsratsfonds73 in
/-- **Frage:** Darf die Betriebsratsumlage ein Prozent Ihres Bruttoentgelts betragen?
    **Antwort:** Nein. Sie darf höchstens ein halbes Prozent des Bruttoarbeitsentgelts betragen (§ 73 Abs 1 ArbVG).
    Bei 3.000 Euro brutto sind das höchstens 15 Euro. -/
theorem frage_umlage_ein_prozent :
    arbvgUmlageZulaessig 3000 300000 = false ∧ arbvgUmlageZulaessig 1500 300000 = true ∧
    arbvgUmlageZulaessig 1501 300000 = false := by
  decide

end AustrianLawLean.Fragen.BetriebsratInDerPraxis
