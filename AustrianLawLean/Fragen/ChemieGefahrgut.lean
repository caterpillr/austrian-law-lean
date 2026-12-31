import AustrianLawLean.SprengmG.Besitz
import AustrianLawLean.FGasG.Strafen

/-!
# Fragen: Sprengmittel und fluorierte Treibhausgase

Beispielfragen an die Module `SprengmG.Besitz` (Sprengmittelgesetz 2010, Sprengmittel-Teil) und `FGasG.Strafen`
(Fluorierte Treibhausgase-Gesetz 2009). Die Antworten gelten für Österreich; die Tatfragen sind als Annahme gesetzt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ChemieGefahrgut

open AustrianLawLean.SprengmG.Besitz AustrianLawLean.FGasG.Strafen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie besitzen in Österreich Sprengmittel und haben dafür keinen Sprengmittelschein. Ist das gerichtlich strafbar?
    **Antwort:** Ja, außer eine Ausnahme greift, etwa für Beschäftigte eines befugten Unternehmens, beim befugten Transport oder für
    Erben. Sonst drohen bis zu ein Jahr Freiheitsstrafe oder bis zu 360 Tagessätze, auch bei Fahrlässigkeit (§§ 2, 6, 43
    Sprengmittelgesetz 2010). -/
theorem frage_besitz_ohne_schein :
    gerichtlich ⟨⟨2026, 3, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .strafbar := by
  decide

/-- **Frage:** Sie haben in Österreich einen Sprengmittelschein und geben Sprengmittel an eine Person weiter, die sie besitzen darf.
    Werden Sie dafür vom Strafgericht bestraft?
    **Antwort:** Nein. Darf die Person die Sprengmittel nur mit Schein erwerben, müssen Sie aber Name, Art, Bezeichnung, Menge und
    Datum auf dem Schein vermerken, sonst droht eine Verwaltungsstrafe bis 3 600 Euro (§§ 28, 43, 44 Sprengmittelgesetz 2010). -/
theorem frage_weitergabe_befugt :
    gerichtlich ⟨⟨2026, 3, 1⟩, .nein, .nein, .ja, .nein, .nein, .nein, .nein⟩ = .keinTatbestand ∧
      verwaltung ⟨⟨2026, 3, 1⟩, .nein, .ja, .nein, .keinTatbestand⟩ = .verwaltung1a := by
  decide

/-- **Frage:** Sie haben in Österreich Sprengmittel ohne Schein und geben sie freiwillig bei der Behörde ab, bevor Polizei oder
    Staatsanwaltschaft von Ihrer Tat erfahren haben. Werden Sie dafür vom Strafgericht bestraft?
    **Antwort:** Nein. Es genügt auch, der Behörde bekanntzugeben, wo sich die Sprengmittel befinden. Eine Verwaltungsstrafe ist damit
    nicht sicher ausgeschlossen (§ 43 Abs 2
    Sprengmittelgesetz 2010). -/
theorem frage_freiwillige_uebergabe :
    gerichtlich ⟨⟨2026, 3, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .ja⟩ = .straflosFreiwillig := by
  decide

/-- **Frage:** Sie sind in Österreich über 21 Jahre alt, verlässlich, haben die Fachkenntnisse, ein berechtigtes Interesse und eine sichere Lagerung. Bekommen Sie einen Sprengmittelschein?
    **Antwort:** Ja. Sind alle vier Voraussetzungen des § 24 Abs 2 erfüllt, ist der Schein auszustellen. Die Höchstmenge und die Auflagen
    nach § 24 Abs 3 sind hier nicht geprüft. -/
theorem frage_schein_voraussetzungen :
    anspruchSprengmittelschein ⟨.verlaesslich, .ja, .ja, .ja, .ja⟩ = .ja := by
  decide

/-- **Frage:** Sie haben in Österreich gegen eine Pflicht des Sprengmittelgesetzes verstoßen, die in keiner Liste besonderer
    Verstöße steht und kein Gerichtsdelikt ist. Kann eine Verwaltungsstrafe verhängt werden?
    **Antwort:** Ja, eine Geldstrafe bis zu 3 600 Euro (§ 44 Abs 1a Sprengmittelgesetz 2010). -/
theorem frage_sprengmittel_verwaltungsstrafe :
    verwaltung ⟨⟨2026, 3, 1⟩, .nein, .ja, .nein, .keinTatbestand⟩ = .verwaltung1a := by
  decide

/-- **Frage:** Sie wollen in Österreich ein Erzeugnis mit fluorierten Treibhausgasen verkaufen, das seit mehr als einem Jahr unter einem
    EU-Verbot steht, und können nicht nachweisen, dass es vor dem Verbotsdatum erstmals in Verkehr gebracht wurde. Dürfen Sie das?
    **Antwort:** Nein, wenn das Erzeugnis in der früheren Verbotsliste stand, die nach unserem Verständnis heute Anhang IV der
    Verordnung (EU) 2024/573 ist. Im ersten Jahr nach dem Verbotsdatum ist es offen, weil die EU-Verordnung den Nachweis erst danach
    verlangt. Offen ist es auch für Erzeugnisse, die erst die neue Verordnung aufgenommen hat. Ausnahmen gibt es unter anderem für
    Militärausrüstung und für Teile zur Reparatur (§ 6b Fluorierte Treibhausgase-Gesetz 2009; Art 11 Verordnung (EU) 2024/573). -/
theorem frage_verkaufsverbot_ohne_nachweis :
    verkaufsverbot ⟨⟨2026, 3, 1⟩, .ja, ⟨2022, 1, 1⟩, .nein⟩ = .verboten ∧
      verkaufsverbot ⟨⟨2026, 3, 1⟩, .ja, ⟨2025, 6, 1⟩, .nein⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.ChemieGefahrgut
