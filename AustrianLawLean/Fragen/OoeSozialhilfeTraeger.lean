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

/-- **Frage:** Unser Sozialhilfeverband in Oberösterreich hilft seit 2. Jänner 2026 jemandem, der vorher in einem anderen Bezirk gewohnt
    hat. Wir melden das dem anderen Träger erst am 12. Oktober 2026. Bekommen wir noch die Kosten vom Jänner ersetzt?
    **Antwort:** Nein. Wer später als sechs Monate nach Beginn der Hilfe anzeigt, bekommt nur die Kosten ab sechs Monaten vor der
    Anzeige, also etwa ab Mitte April 2026 (§ 43 Abs 2 Oö. SHG). Angenommen ist, dass der andere Träger dem Grunde nach ersatzpflichtig
    ist (§ 41). -/
theorem anzeige_zu_spaet :
    kostenErsatzfaehig ⟨2026, 1, 2⟩ ⟨2026, 10, 12⟩ ⟨2026, 1, 31⟩ = .nein ∧
      kostenErsatzfaehig ⟨2026, 1, 2⟩ ⟨2026, 10, 12⟩ ⟨2026, 5, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Der andere Träger in Oberösterreich hat auf unsere Anzeige, die am 15. Jänner 2026 eingelangt ist, ein halbes Jahr
    lang nicht geantwortet. Muss er zahlen?
    **Antwort:** Ja, dem Grunde nach: Ohne Stellungnahme innerhalb von sechs Monaten gilt der Anspruch als anerkannt (§ 43 Abs 3
    Oö. SHG), auch wenn er erst danach ablehnt. -/
theorem keine_antwort :
    stand ⟨2026, 1, 15⟩ none ⟨2026, 7, 16⟩ = .giltAlsAnerkannt ∧
      stand ⟨2026, 1, 15⟩ (some (.abgelehnt, ⟨2026, 8, 3⟩)) ⟨2026, 9, 1⟩ = .giltAlsAnerkannt := by decide +kernel

/-- **Frage:** Ich möchte in Oberösterreich in meinem Haus vier pflegebedürftige Erwachsene aufnehmen und betreuen, ohne
    anerkanntes Heim zu sein. Kann ich einfach anfangen und die Behörde später informieren?
    **Antwort:** Nein. Eine solche Einrichtung ist spätestens acht Wochen vor Betriebsbeginn der Bezirksverwaltungsbehörde schriftlich zu
    melden (§§ 64a, 64b Oö. SHG). Ohne Meldung drohen bis zu 5 000 Euro, im Wiederholungsfall bis zu 10 000 Euro, und die Behörde kann den
    Betrieb untersagen. Angenommen ist, dass die Einrichtung nicht unter das Oö. Chancengleichheitsgesetz fällt und nicht von der
    Anerkennungspflicht ausgenommen ist. -/
theorem vier_pflegebeduerftige :
    meldepflichtig ⟨false, false, 4, true⟩ ⟨2027, 1, 1⟩ = some true ∧
      hoechststrafeCent .ohneMeldung false ⟨2027, 1, 1⟩ = some 500000 ∧
      hoechststrafeCent .ohneMeldung true ⟨2027, 1, 1⟩ = some 1000000 ∧ darfUntersagen true false false ⟨2027, 1, 1⟩ = some true ∧
      meldungRechtzeitig .aufnahme ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Jemand aus einem anderen Bezirk in Oberösterreich lebt nach Gewalt in der Familie einige Monate in einem Frauenhaus und
    bekommt danach Sozialhilfe. Zählt die Zeit im Frauenhaus dafür, welcher Bezirk zahlt?
    **Antwort:** Nein. Die Zeit im Frauenhaus bleibt bei der Sechsmonatsrechnung außer Betracht, egal ob das Land oder ein
    Sozialhilfeverband den Platz vermittelt hat (§ 41 Abs 3 Z 8 Oö. SHG; VwGH Ro 2014/10/0012). Angenommen ist eine geeignete, notwendige
    Unterbringung. -/
theorem frauenhaus_zaehlt_nicht :
    bleibtAusserBetracht (.gewaltschutzwohnen false) = .ja ∧ bleibtAusserBetracht (.gewaltschutzwohnen true) = .ja := by decide

/-- **Frage:** Unser Verein in Oberösterreich hat mit dem Sozialhilfeverband eine Vereinbarung ohne eigene Kündigungsregel und will
    zum 31. Dezember 2026 aussteigen. Reicht eine Kündigung am 15. September 2026?
    **Antwort:** Nein. Ohne eigene Regel kann nur zum Jahresende mit vier Monaten Frist gekündigt werden, also bis 31. August
    (§ 60 Abs 4 Oö. SHG). Bei Verletzung der Vereinbarung oder von Arbeits- oder Sozialversicherungsrecht geht es jederzeit. -/
theorem kuendigung_im_september :
    kuendigungWirksam false false ⟨2026, 9, 15⟩ ⟨2026, 12, 31⟩ = some .nein ∧
      kuendigungWirksam true false ⟨2026, 9, 15⟩ ⟨2026, 9, 15⟩ = some .ja := by decide +kernel

end AustrianLawLean.Fragen.OoeSozialhilfeTraeger
