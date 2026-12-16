import AustrianLawLean.ArbVG.BetriebsratsschutzAllaussagen

/-!
# Fragen: Schutz der Betriebsratsmitglieder (Schutzdauer, nachträgliche Zustimmung, Zumutbarkeit)

Beispielfragen an die Module `ArbVG.Betriebsratsschutz` und `ArbVG.BetriebsratsschutzAllaussagen` (§§ 120 bis 122 ArbVG).
Die Antworten gelten im Modell (siehe Dateikopf der Module); was dem Modell als Wertung oder Tatsache zugrunde liegt, steht im Sachverhalt der Frage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Betriebsratsschutz

open AustrianLawLean.Grundlagen AustrianLawLean.ArbVG.Betriebsratsschutz
  AustrianLawLean.ArbVG.BetriebsratsschutzAllaussagen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Meine Mitgliedschaft im Betriebsrat ist am 31. März 2027 erloschen. Bin ich am 30. Juni 2027 noch vor einer Kündigung geschützt, und am 1. Juli 2027? Gilt das ähnlich, wenn die Mitgliedschaft an
    einem anderen Tag erlischt?
    **Antwort:** Ja am 30. Juni, nein am 1. Juli (nach dem Modell; der Betrieb ist nicht dauernd eingestellt). Der Schutz „endet drei Monate nach Erlöschen der Mitgliedschaft zum Betriebsrat“ (§ 120 Abs 3 ArbVG). Das
    Modell zählt die drei Monate wie eine Monatsfrist (§ 169 ArbVG mit § 32 Abs 2 AVG; **Lesart**: der Endtag selbst ist noch geschützt) und verschiebt ein Ende auf einen freien Tag (§ 33 Abs 2 AVG): Hier fällt das Ende auf Mittwoch, den
    30. Juni. Für jedes gültige Datum des Erlöschens ab dem Jahr 2000 und jeden Kalender endet der Schutz frühestens 89 Tage danach und spätestens nach 92 Tagen plus der Verschiebung über freie Tage
    (`schutzende_untergrenze`, `schutzende_obergrenze`; die Verschiebung begrenzt das Modell mit 14 Tagen). Wer an einem Tag geschützt ist, ist auch an jedem früheren Tag ab der Annahme der Wahl geschützt (`schutz_intervall`). -/
theorem frage_schutz_nach_erloeschen :
    brSchutzAm AustrianLawLean.AVG.Fristen.kalender2026 beispielMandat ⟨2027, 6, 30⟩ = true ∧
    brSchutzAm AustrianLawLean.AVG.Fristen.kalender2026 beispielMandat ⟨2027, 7, 1⟩ = false := by
  decide +kernel

open AustrianLawLean.ArbVG.Betriebsratsschutz AustrianLawLean.ArbVG.BetriebsratsschutzAllaussagen in
/-- **Frage:** Der Arbeitgeber hat ein Betriebsratsmitglied entlassen, weil es ihm untreu gewesen sei (§ 122 Abs 1 Z 3), und danach beim Gericht um Zustimmung geklagt. Das Gericht stimmt der Entlassung nachträglich zu. Ist die
    Entlassung jetzt wegen § 120 nicht mehr rechtsunwirksam? Und wenn es um eine Straftat (Z 2) gegangen wäre?
    **Antwort:** Nein bei der Untreue, ja bei der Straftat (nach dem Modell; es zeigt nur, ob § 120 die Entlassung unwirksam macht, nicht andere Mängel). Entlassen darf man ein Mitglied „nur nach vorheriger Zustimmung des Gerichts“ (§ 120 Abs 1); nur „in den Fällen des Abs. 1 Z 2 und 5“ kann die Entlassung
    „gegen nachträgliche Einholung der Zustimmung“ ausgesprochen werden (§ 122 Abs 3). Bei den anderen drei Gründen bleibt es ohne vorherige Zustimmung bei der Rechtsunwirksamkeit
    (`entlassung_nachtraeglich_gdw`, `nachtraeglich_zwei_von_fuenf`); eine Kündigung wird durch eine nachträgliche Zustimmung nie wirksam (`kuendigung_unwirksam_gdw`). -/
theorem frage_nachtraegliche_zustimmung :
    entlassungWirkung120 true .untreueOderVorteile .nachtraeglichErteilt = .rechtsunwirksam ∧
    entlassungWirkung120 true .straftat .nachtraeglichErteilt = .nichtWegenSchutzUnwirksam := by
  decide

open AustrianLawLean.ArbVG.Betriebsratsschutz AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ein Betriebsratsmitglied soll entlassen werden. Ob es den Betriebsinhaber erheblich beleidigt hat, ist noch nicht geklärt, aber die Weiterbeschäftigung wäre dem Betriebsinhaber zumutbar. Darf das Gericht der
    Entlassung zustimmen?
    **Antwort:** Nein. Das Gericht „darf der Entlassung nicht zustimmen, wenn nach den besonderen Umständen des Falles dem Betriebsinhaber die Weiterbeschäftigung des Betriebsratsmitgliedes zumutbar ist“ (§ 122 Abs 2 ArbVG).
    Das Modell gibt dann „Voraussetzung nicht erfüllt“, auch wenn Entlassungsgründe offen sind, denn der Ausschluss steht fest (`zumutbarkeit_schliesst_entlassung_aus`); „offen“ wäre hier irreführend. -/
theorem frage_zumutbar_trotz_offenem_grund :
    voraussetzung122 { ohneEntlassungsgrund with taetlichkeit := offen, weiterbeschaeftigungZumutbar := ja } = .nichtErfuellt := by
  decide

end AustrianLawLean.Fragen.Betriebsratsschutz
