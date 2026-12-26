import AustrianLawLean.BAO.GesamtschuldUndHaftung6
import AustrianLawLean.BAO.HaftungUndNachfolge12
import AustrianLawLean.BAO.ErmessenUndZurechnung20
import AustrianLawLean.BAO.GewerbeUndBetriebsstaette28
import AustrianLawLean.BAO.Gemeinnuetzigkeit34

/-!
# Fragen: Wer für Abgaben haftet, Wohnsitz und Gemeinnützigkeit

Beispielfragen zu den Modulen über die §§ 6 bis 41a BAO. Die Antworten gelten im Modell; ob jemand schuldhaft gehandelt hat
oder ein Vertrag anzuerkennen ist, entscheidet die Behörde im Einzelfall.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Abgabenhaftung

open AustrianLawLean
open AustrianLawLean.AVG.Fristen (tagNr)

/-- **Frage:** Sie führen die Geschäfte einer GmbH, die Umsatzsteuer nicht zahlen kann, und Sie haben das verschuldet. Kann
    das Finanzamt Sie in Anspruch nehmen, wenn Sie die Gleichbehandlung aller Gläubiger nicht belegen?
    **Antwort:** Ja. Ohne diesen Nachweis haften Sie bis zum ganzen Ausfall. Belegen Sie, dass das Finanzamt bei gleicher
    Behandlung weniger bekommen hätte, sinkt die Haftung auf diesen Betrag. Bei der Lohnsteuer hilft auch dieser Nachweis
    nicht. -/
theorem frage_bao_geschaeftsfuehrer :
    BAO.GesamtschuldUndHaftung6.bao_haftung9 BAO.GesamtschuldUndHaftung6.musterVertreter = .bis 1000000 ∧
    BAO.GesamtschuldUndHaftung6.bao_haftung9
      { BAO.GesamtschuldUndHaftung6.musterVertreter with gleichbehandlung := some 250000 } = .bis 250000 ∧
    BAO.GesamtschuldUndHaftung6.bao_haftung9
      { BAO.GesamtschuldUndHaftung6.musterVertreter with abgabe := .lohnsteuer, gleichbehandlung := some 250000 } =
      .bis 1000000 := by decide

/-- **Frage:** Sie übernehmen am 15. Juni 2026 einen Betrieb im Ganzen. Haften Sie wegen der Übernahme für die Umsatzsteuer,
    die auf Dezember 2024 entfällt?
    **Antwort:** Nein. Diese Haftung reicht nur bis zum 1. Jänner 2025 zurück. Für die Lohnsteuer von Dezember 2024 kann sie
    greifen, weil diese erst am 15. Jänner 2025 abzuführen war. -/
theorem frage_bao_betriebsuebernahme :
    BAO.HaftungUndNachfolge12.bao_imZeitraum ⟨2026, 6, 15⟩ (tagNr 2024 12 31) = .nein ∧
    BAO.HaftungUndNachfolge12.bao_imZeitraum ⟨2026, 6, 15⟩ (tagNr 2025 1 15) = .ja := by decide

/-- **Frage:** Sie kaufen einen Betrieb aus einer Insolvenzmasse. Haften Sie nach § 14 BAO für die alten Abgabenschulden?
    **Antwort:** Nein. Für Erwerbe aus der Insolvenzmasse gilt diese Haftung nicht. -/
theorem frage_bao_insolvenzerwerb :
    BAO.HaftungUndNachfolge12.bao_haftung14 .insolvenzmasse 1000000 1000000 0 = none := by decide

/-- **Frage:** Sie haben Ihre Wohnung in Österreich vermietet und können sie nicht jederzeit selbst benützen. Haben Sie dort
    noch einen Wohnsitz?
    **Antwort:** Nein. Es fehlt das Innehaben; daran ändert Ihre Absicht, später zurückzukehren, nichts. Für die
    Einkommensteuer gilt aber: Benützen Sie die Wohnung Ihres in Österreich steuerpflichtigen Partners, kann das einen
    Wohnsitz begründen. -/
theorem frage_bao_vermietete_wohnung :
    BAO.WohnsitzUndSitz26.bao_wohnsitz false .ja true = .nein ∧
    BAO.WohnsitzUndSitz26.bao_zweitwohnsitz 2026 .nein false 0 true .nein = .ja := by decide

/-- **Frage:** Sie halten sich seit 1. März 2026 ununterbrochen in Österreich auf, am 1. Oktober sind Sie noch da. Ab wann gilt
    die Steuerpflicht wegen der Dauer?
    **Antwort:** Schon ab dem 1. März 2026. Dauert der Aufenthalt länger als sechs Monate, wirkt das auf den ersten Tag zurück. -/
theorem frage_bao_sechs_monate :
    BAO.WohnsitzUndSitz26.bao_pflichtBeginn ⟨2026, 3, 1⟩ (tagNr 2026 10 1) = some (tagNr 2026 3 1) := by decide

/-- **Frage:** Sie handeln nebenbei mit Waren, selbständig und nachhaltig, der Gewinn ist für Sie nur ein Nebenzweck. Ist das
    ein Gewerbebetrieb im Sinn der Abgabenvorschriften?
    **Antwort:** Ja, wenn auch die übrigen Voraussetzungen vorliegen und die Tätigkeit über die Verwaltung eigenen Vermögens
    hinausgeht. Ein Nebenzweck genügt für die Gewinnabsicht. -/
theorem frage_bao_nebenzweck :
    BAO.GewerbeUndBetriebsstaette28.bao_gewerbebetrieb
      { BAO.GewerbeUndBetriebsstaette28.musterBetaetigung with gewinn := .nebenzweck } = .ja := by decide

/-- **Frage:** Ihr Verein betreibt eine Kinderbetreuung vorwiegend für die Kinder der Mitarbeiter eines Unternehmens. Ist
    diese Einrichtung gemeinnützig?
    **Antwort:** Nein. Ein solcher Kreis ist nicht die Allgemeinheit. -/
theorem frage_bao_werkseinrichtung :
    BAO.Gemeinnuetzigkeit34.bao_zweckGemeinnuetzig .ja .ja .nein = .nein := by decide

/-- **Frage:** Sie haben mit Ihrem Sohn einen Arbeitsvertrag nur mündlich vereinbart, und nach außen ist davon nichts zu
    erkennen. Erkennt ihn das Finanzamt an?
    **Antwort:** Nein. Verträge zwischen nahen Angehörigen müssen nach außen erkennbar, eindeutig und wie unter Fremden
    geschlossen sein. -/
theorem frage_bao_angehoerige :
    BAO.ErmessenUndZurechnung20.bao_angehoerigenvertrag .nein .ja .ja = .nein := by decide

end AustrianLawLean.Fragen.Abgabenhaftung
