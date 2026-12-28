import AustrianLawLean.OoeSHG.Traegerersatz
import AustrianLawLean.OoeSHG.Einrichtungen

/-!
# Fragen: Sozialhilfe in Oberösterreich, Kosten zwischen den Trägern und private Pflegeeinrichtungen

Beispielfragen an die Module `OoeSHG.Traegerersatz` und `OoeSHG.Einrichtungen`. Die Antworten gelten im Modell (siehe Dateiköpfe).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeSozialhilfeTraeger

open AustrianLawLean.OoeSHG.Traegerersatz
open AustrianLawLean.OoeSHG.Einrichtungen

/-- **Frage:** Ihr Sozialhilfeverband in Oberösterreich hilft seit 2. Jänner 2026 jemandem aus einem anderen Bezirk und meldet das dem
    zuständigen Träger erst am 12. Oktober 2026. Bekommen Sie noch die Kosten vom Jänner ersetzt?
    **Antwort:** Nein. Wer später als sechs Monate nach Beginn der Hilfe anzeigt, bekommt nur die Kosten ab sechs Monaten vor der
    Anzeige, also etwa ab Mitte April 2026 (§ 43 Abs 2 Oö. Sozialhilfegesetz). -/
theorem anzeige_zu_spaet_ooe_traeger :
    kostenErsatzfaehig ⟨2026, 1, 2⟩ ⟨2026, 10, 12⟩ ⟨2026, 1, 31⟩ = .nein ∧
      kostenErsatzfaehig ⟨2026, 1, 2⟩ ⟨2026, 10, 12⟩ ⟨2026, 5, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Ein anderer Sozialhilfeträger in Oberösterreich hat auf Ihre am 15. Jänner 2026 eingelangte Anzeige ein halbes Jahr
    lang nicht geantwortet. Muss er zahlen?
    **Antwort:** Ja, dem Grunde nach. Ohne Stellungnahme innerhalb von sechs Monaten gilt Ihr Anspruch als anerkannt, auch wenn er
    danach ablehnt (§ 43 Abs 3 Oö. Sozialhilfegesetz). -/
theorem keine_antwort :
    stand ⟨2026, 1, 15⟩ none ⟨2026, 7, 16⟩ = .giltAlsAnerkannt ∧
      stand ⟨2026, 1, 15⟩ (some (.abgelehnt, ⟨2026, 8, 3⟩)) ⟨2026, 9, 1⟩ = .giltAlsAnerkannt := by decide +kernel

/-- **Frage:** Sie wollen in Oberösterreich in Ihrem Haus vier pflegebedürftige Erwachsene aufnehmen, ohne anerkanntes Heim zu sein.
    Können Sie einfach anfangen und die Behörde später informieren?
    **Antwort:** Nein. Sie müssen den Betrieb spätestens acht Wochen vorher schriftlich der Bezirksverwaltungsbehörde melden (§§ 64a,
    64b Oö. Sozialhilfegesetz). Ohne Meldung drohen bis zu 5 000 Euro, im Wiederholungsfall bis zu 10 000 Euro, und die Behörde kann
    den Betrieb untersagen. Anderes gilt für Einrichtungen nach dem Chancengleichheitsgesetz und für ausgenommene Heime. -/
theorem vier_pflegebeduerftige :
    meldepflichtig ⟨false, false, 4, true⟩ ⟨2027, 1, 1⟩ = some true ∧
      hoechststrafeCent .ohneMeldung false ⟨2027, 1, 1⟩ = some 500000 ∧
      hoechststrafeCent .ohneMeldung true ⟨2027, 1, 1⟩ = some 1000000 ∧ darfUntersagen true false false ⟨2027, 1, 1⟩ = some true ∧
      meldungRechtzeitig .aufnahme ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Jemand aus einem anderen Bezirk in Oberösterreich lebt nach Gewalt in der Familie einige Monate in einem Frauenhaus und
    bekommt danach Sozialhilfe. Zählt diese Zeit dafür, welcher Bezirk zahlt?
    **Antwort:** Nein. Die Zeit im Frauenhaus bleibt bei den letzten sechs Monaten außer Betracht, auch wenn das Land oder ein
    Sozialhilfeverband den Platz vermittelt hat (§ 41 Abs 3 Oö. Sozialhilfegesetz). -/
theorem frauenhaus_zaehlt_nicht :
    bleibtAusserBetracht (.gewaltschutzwohnen false) = .ja ∧ bleibtAusserBetracht (.gewaltschutzwohnen true) = .ja := by decide

/-- **Frage:** Ihr Verein in Oberösterreich hat mit dem Sozialhilfeverband eine Vereinbarung ohne eigene Kündigungsregel. Reicht eine
    Kündigung am 15. September 2026, um zum 31. Dezember 2026 auszusteigen?
    **Antwort:** Nein. Ohne eigene Regel kann nur zum Jahresende mit vier Monaten Frist gekündigt werden, also bis 31. August (§ 60
    Abs 4 Oö. Sozialhilfegesetz). Bei Verletzung der Vereinbarung oder von Arbeits- oder Sozialversicherungsrecht geht es jederzeit. -/
theorem kuendigung_im_september :
    kuendigungWirksam false false ⟨2026, 9, 15⟩ ⟨2026, 12, 31⟩ = some .nein ∧
      kuendigungWirksam true false ⟨2026, 9, 15⟩ ⟨2026, 9, 15⟩ = some .ja := by decide +kernel

end AustrianLawLean.Fragen.OoeSozialhilfeTraeger
