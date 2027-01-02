import AustrianLawLean.GehG.Grundsaetze
import AustrianLawLean.GehG.Einstufung
import AustrianLawLean.GehG.Ausscheiden

/-!
# Fragen: Bezüge der Bundesbeamten

Beispielfragen an die Module zu den §§ 1 bis 13e des Gehaltsgesetzes 1956 (Beamtinnen und Beamte des Bundes, nicht Vertragsbedienstete und nicht Landes-
oder Gemeindebedienstete). Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand ist der 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GehaltBeamteBezuege

/-! ## Kinderzuschuss und Suspendierung -/

open GehG.Grundsaetze in
/-- **Frage:** Sie sind Bundesbeamtin in Österreich. Für Ihr Kind bekommen Sie nur deshalb keine österreichische Familienbeihilfe, weil Sie im Ausland eine gleichartige Beihilfe beziehen. Steht Ihnen trotzdem der Kinderzuschuss zu?
    **Antwort:** Ja. Die ausländische Beihilfe steht der Familienbeihilfe hier gleich (§ 4 Abs 1 Gehaltsgesetz). Keinen Zuschuss gibt es, wenn für dasselbe Kind eine andere Person vorgeht oder Ihr Monatsbezug zur Gänze entfällt. -/
theorem gehg_frage_kinderzuschuss_ausland :
    kinderzuschussGebuehrt { musterKind with familienbeihilfe := false, nurAuslaendischeBeihilfe := true } = .gebuehrt ∧
    kinderzuschussGebuehrt { musterKind with familienbeihilfe := false, nurAuslaendischeBeihilfe := true, andererGehtVor := true } = .gebuehrtNicht ∧
    kinderzuschussGebuehrt { musterKind with familienbeihilfe := false, nurAuslaendischeBeihilfe := true, bezugEntfaellt := true } = .gebuehrtNicht := by
  decide

open GehG.Grundsaetze in
/-- **Frage:** Sie sind Bundesbeamter in Österreich und waren suspendiert, Ihr Bezug war gekürzt. Alle Verfahren sind beendet: Sie wurden strafgerichtlich nicht verurteilt und erhielten nur einen Verweis. Wird die Kürzung nachgezahlt?
    **Antwort:** Ja. Die Kürzung bleibt nur bei einer strafgerichtlichen Verurteilung, bei Geldstrafe oder Entlassung im Disziplinarverfahren oder bei Austritt während eines Verfahrens (§ 13 Gehaltsgesetz). Solange ein Verfahren läuft, steht das noch nicht fest. -/
theorem gehg_frage_suspendierung :
    kuerzungEndgueltig musterSuspendierung = some false ∧ kuerzungEndgueltig { musterSuspendierung with verfahrenBeendet := false } = none := by
  decide

/-! ## Nachzahlung und Urlaub beim Ausscheiden -/

open GehG.Grundsaetze in
/-- **Frage:** Sie sind Bundesbeamtin in Österreich. Ein Anspruch auf eine Geldleistung ist am 1. März 2024 entstanden, und Sie machen ihn erst am 2. März 2027 geltend. Ist er verjährt?
    **Antwort:** Ja, wenn nichts die Frist gehemmt oder unterbrochen hat. Ansprüche auf Leistungen verjähren, wenn sie nicht binnen drei Jahren geltend gemacht werden (§ 13b Gehaltsgesetz). Am 1. März 2027 wäre die Geltendmachung noch rechtzeitig gewesen. -/
theorem gehg_frage_verjaehrung :
    nichtVerjaehrt ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ .nein = .nein ∧ nichtVerjaehrt ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ .nein = .ja := by
  decide +kernel

open GehG.Ausscheiden in
/-- **Frage:** Sie sind Bundesbeamter in Österreich, haben noch Resturlaub und werden unmittelbar in ein anderes Dienstverhältnis zum Bund übernommen. Wird Ihnen der Urlaub ausbezahlt?
    **Antwort:** Nein. Die Urlaubsersatzleistung gebührt beim Ausscheiden nur, wenn Sie nicht unmittelbar in ein anderes Dienstverhältnis zum Bund übernommen werden (§ 13e Abs 1 Gehaltsgesetz). Endet das Dienstverhältnis durch Tod, erhalten sie die Erben. -/
theorem gehg_frage_urlaubsersatz :
    anspruch true true true false = some .gebuehrtNicht ∧ anspruch true true false true = some .erben ∧
    anspruch true true false false = some .gebuehrt := by
  decide

/-! ## Vorbildungsausgleich -/

open GehG.Einstufung in
/-- **Frage:** Sie werden 2027 in Österreich ohne abgeschlossenes Hochschulstudium zum Bundesbeamten der Verwendungsgruppe A 1 ernannt. Wird Ihnen bei der Einstufung wegen des fehlenden Studiums etwas abgezogen?
    **Antwort:** Ja, sieben Jahre. So lange bleiben Ihre anrechenbaren Zeiten beim Besoldungsdienstalter unberücksichtigt (§§ 12, 12a und 40 Gehaltsgesetz). Fünf Jahre sind der allgemeine und zwei der besondere Vorbildungsausgleich. -/
theorem gehg_frage_vorbildungsausgleich : vorbildungsausgleich musterAusgleich = some 84 := by decide

end AustrianLawLean.Fragen.GehaltBeamteBezuege
