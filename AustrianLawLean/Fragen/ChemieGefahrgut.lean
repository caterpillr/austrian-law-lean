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

/-- **Frage:** Darf in Österreich die Gültigkeit Ihres Sprengmittelscheins für den Erwerb bis zum 2. Jänner 2032 reichen, wenn sie
    am 1. Jänner 2027 beginnt?
    **Antwort:** Nein. Sie ist auf höchstens fünf Jahre zu befristen; ob sie noch bis zum 1. Jänner 2032 selbst reichen darf, ist
    offen (§ 24 Abs 3 Sprengmittelgesetz 2010). -/
theorem frage_befristung_fuenf_jahre :
    befristungEingehalten ⟨2027, 1, 1⟩ ⟨2032, 1, 2⟩ = .nein ∧ befristungEingehalten ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = .offen := by
  decide

/-- **Frage:** Sie haben in Österreich gegen eine Pflicht des Sprengmittelgesetzes verstoßen, die in keiner Liste besonderer
    Verstöße steht und kein Gerichtsdelikt ist. Kann eine Verwaltungsstrafe verhängt werden?
    **Antwort:** Ja, eine Geldstrafe bis zu 3 600 Euro (§ 44 Abs 1a Sprengmittelgesetz 2010). -/
theorem frage_sprengmittel_verwaltungsstrafe :
    verwaltung ⟨⟨2026, 3, 1⟩, .nein, .ja, .nein, .keinTatbestand⟩ = .verwaltung1a := by
  decide

/-- **Frage:** Sie haben in Österreich im März 2009 Sprengmittel ohne Schein besessen. Steht fest, welche Strafe dafür gilt?
    **Antwort:** Das ist offen. Das Sprengmittelgesetz 2010 gilt erst seit 1. Jänner 2010; davor galt das Schieß- und
    Sprengmittelgesetz 1935, dessen Strafdrohung hier nicht geprüft ist (§ 47 Abs 1 Sprengmittelgesetz 2010). -/
theorem frage_tat_vor_2010 :
    gerichtlich ⟨⟨2009, 3, 1⟩, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .nichtModelliert := by
  decide

/-- **Frage:** Sie wollen in Österreich ein Erzeugnis mit fluorierten Treibhausgasen anbieten, für das bereits ein EU-Verbot gilt,
    und können nicht nachweisen, dass es vor dem Verbotsdatum erstmals in Verkehr gebracht wurde. Dürfen Sie das?
    **Antwort:** Nein, sobald das für das Erzeugnis festgelegte Datum erreicht ist. Das gilt für die Erzeugnisse der alten Verbotsliste,
    die nach unserem Verständnis heute in Anhang IV der Verordnung (EU) 2024/573 steht; für Erzeugnisse, die erst die neue Verordnung aufgenommen hat, ist es offen (§ 6b Fluorierte Treibhausgase-Gesetz 2009). -/
theorem frage_verkaufsverbot_ohne_nachweis :
    verkaufsverbot ⟨⟨2026, 3, 1⟩, .ja, ⟨2022, 1, 1⟩, .nein⟩ = .verboten := by
  decide

/-- **Frage:** Sah das Gesetz in Österreich für eine 2023 unterlassene vorgeschriebene Dichtheitsprüfung eine Mindeststrafe vor?
    **Antwort:** Ja, wenn die unterlassene Prüfung zu den schwereren Verstößen nach § 7 Abs 1 zählt: dann mindestens 360 Euro und höchstens 19 000 Euro, im Wiederholungsfall bis 38 000 Euro. Ob die Tat inzwischen
    verjährt ist, müssen Sie gesondert prüfen (§ 7 Abs 1 Fluorierte Treibhausgase-Gesetz 2009). -/
theorem frage_treibhausgas_strafe :
    strafrahmen ⟨⟨2023, 3, 1⟩, .ja, .nein, .nein, .offen⟩ = .strafbar ⟨some 36000, 1900000⟩ := by
  decide

/-- **Frage:** Sie haben 2026 in Österreich eine Pflicht der neuen EU-Verordnung über fluorierte Treibhausgase verletzt. Steht fest,
    welche Geldstrafe das österreichische Gesetz dafür vorsieht?
    **Antwort:** Das ist offen. Das Gesetz nennt noch die aufgehobene Verordnung; ob seine Strafdrohung die neue Pflicht erfasst, ist
    nicht entschieden (§ 7 Fluorierte Treibhausgase-Gesetz 2009). -/
theorem frage_treibhausgas_neue_verordnung :
    strafrahmen ⟨⟨2026, 3, 1⟩, .ja, .nein, .nein, .offen⟩ = .offen := by
  decide

/-- **Frage:** Gab es in Österreich für einen 2023 begangenen, nicht besonders aufgezählten Verstoß gegen eine Durchführungsverordnung
    zu den fluorierten Treibhausgasen eine Mindeststrafe?
    **Antwort:** Nein. Das Gesetz sah eine Geldstrafe bis zu 9 000 Euro vor, im Wiederholungsfall bis 18 000 Euro (§ 7 Abs 2
    Fluorierte Treibhausgase-Gesetz 2009). -/
theorem frage_treibhausgas_keine_mindeststrafe :
    strafrahmen ⟨⟨2023, 3, 1⟩, .nein, .ja, .nein, .offen⟩ = .strafbar ⟨none, 900000⟩ := by
  decide

end AustrianLawLean.Fragen.ChemieGefahrgut
