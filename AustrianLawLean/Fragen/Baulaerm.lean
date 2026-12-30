import AustrianLawLean.WrBaulaermG.Baulaerm
import AustrianLawLean.KrntWegfreiheitG.Wegfreiheit

/-!
# Fragen: Baulärm in Wien und Absperrung für die Treibjagd in Kärnten

Beispielfragen an `WrBaulaermG/Baulaerm.lean` (Wiener Baulärmgesetz, §§ 2 bis 4 und 6) und `KrntWegfreiheitG/Wegfreiheit.lean`
(Kärntner Gesetz über die Wegfreiheit im Berglande, § 2 Abs 1). Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Baulaerm

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.WrBaulaermG.Baulaerm
open AustrianLawLean.KrntWegfreiheitG.Wegfreiheit

/-- **Frage:** In Wien baut eine Firma von 21.00 bis 23.00 Uhr mit einem Bagger am Nachbarhaus, ohne Bewilligung und ohne Gefahr. Darf sie das?
    **Antwort:** Nein. In Wien ist Baulärm während der Nachtstunden, also zwischen 20.00 Uhr und 6.00 Uhr früh, grundsätzlich verboten. Ausnahmen gibt es nur bei rechtskräftiger Bewilligung (mit einem gesetzlichen Grund), bei einer unmittelbaren Gefahr oder für den Betrieb öffentlicher Leitungen (§ 4 Abs 1, 3 und 5 Wr BaulärmG). -/
theorem frage_nachts_21_uhr :
    nachtarbeitStehtNichtEntgegen ⟨1260, 1380, false, nein, nein, nein⟩ = nein := by
  decide

/-- **Frage:** Eine Baustelle in Wien beginnt um 5.30 Uhr früh. Ist das erlaubt?
    **Antwort:** Nein, wenn keine Ausnahme vorliegt. Um 5.30 Uhr ist die Nachtzeit noch nicht vorbei; in den Nachtstunden ist die Bauarbeit verboten, so wie geplant darf sie also nicht stattfinden (§ 4 Abs 1 Wr BaulärmG). -/
theorem frage_beginn_530 :
    nachtarbeitStehtNichtEntgegen ⟨330, 400, false, nein, nein, nein⟩ = nein := by
  decide

/-- **Frage:** Eine Baustelle in Wien beginnt um 6.00 Uhr früh. Darf sie beginnen?
    **Antwort:** Ja, nach der Nachtregel: die Nachtzeit dauert bis 6.00 Uhr früh (§ 4 Abs 1 Wr BaulärmG). Andere Vorschriften des Gesetzes, etwa eine nötige Ausnahme von den Lärmgrenzwerten (§ 3 Abs 7), und eine Einstellung durch die Behörde können trotzdem entgegenstehen. -/
theorem frage_beginn_sechs_uhr :
    nachtarbeitStehtNichtEntgegen ⟨360, 400, false, nein, nein, nein⟩ = ja := by
  decide

/-- **Frage:** Ein Bauherr in Wien sagt, leisere Maschinen würden sein Projekt um sechs Prozent teurer machen. Bekommt er dann eine Ausnahme von den Lärmgrenzen?
    **Antwort:** Angenommen, die Mehrkosten stehen fest: Das Gesetz nennt eine Belastung von mehr als fünf Prozent der geschätzten Gesamtkosten als „jedenfalls“ unverhältnismäßig. Damit ist der wirtschaftliche Grund da. Ob die Behörde eine Ausnahme erteilt, hängt auch davon ab, ob öffentliche Interessen, etwa die Gesundheit der Nachbarschaft, entgegenstehen. Stellen Sie den Antrag bei der Behörde und beginnen Sie erst, wenn die Ausnahme rechtskräftig erteilt ist (§ 3 Abs 5 bis 7 Wr BaulärmG). -/
theorem frage_kosten_sechs_prozent :
    kostenGrund 6000000 100000000 = ja ∧
    grenzwertAusnahmeNichtAusgeschlossen (ausnahmegrund offen (kostenGrund 6000000 100000000)) offen = offen := by
  decide

/-- **Frage:** Der Bauherr in Wien hat genau fünf Prozent Mehrkosten. Ist damit alles entschieden?
    **Antwort:** Das ist offen. Die Fünf-Prozent-Grenze in § 3 Abs 5 lit b ist nur eine hinreichende Grenze; bei fünf Prozent oder weniger sagt das Gesetz nicht, ob die Kosten unverhältnismäßig sind. -/
theorem frage_kosten_fuenf_prozent :
    kostenGrund 5000000 100000000 = offen := by
  decide

/-- **Frage:** Im Kärntner Bergland sperrt ein Waldbesitzer einen Privatweg, der dem Tourismus offen steht, für eine Treibjagd, die 15 Tage dauert, und sperrt am 5. Tag. Darf er das?
    **Antwort:** Das ist offen. Nach § 2 Abs 1 des Kärntner Gesetzes über die Wegfreiheit im Berglande darf eine Treibjagd höchstens 14 Tage
    dauern; ob bei einer längeren die ganze Sperre entfällt oder die ersten 14 Tage gedeckt sind, sagt der Text nicht. Am 15. Tag ist eine
    Sperre jedenfalls nicht zulässig. -/
theorem frage_kaernten_15_tage :
    absperrungStehtNichtEntgegen ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 15⟩, ⟨2026, 10, 5⟩, ⟨2026, 10, 5⟩, 0, true, true, ja⟩ = offen ∧
    absperrungStehtNichtEntgegen ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 15⟩, ⟨2026, 10, 15⟩, ⟨2026, 10, 15⟩, 0, true, true, ja⟩ = nein := by
  decide

/-- **Frage:** Der Waldbesitzer in Kärnten sperrt einen Privatweg vom 5. Oktober bis 30. November, die Treibjagd dauert vom 1. bis 14. Oktober. Ist das erlaubt?
    **Antwort:** Nein. Die Sperre darf nur in der Zeit der Treibjagd liegen; was danach liegt, ist nicht gedeckt (§ 2 Abs 1 des Kärntner Gesetzes). -/
theorem frage_kaernten_sperre_ueber_jagd :
    absperrungStehtNichtEntgegen ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 14⟩, ⟨2026, 10, 5⟩, ⟨2026, 11, 30⟩, 0, true, true, ja⟩ = nein := by
  decide

/-- **Frage:** Im Juli will der Waldbesitzer in Kärnten zum zweiten Mal im Sommer denselben Weg sperren. Ist das erlaubt?
    **Antwort:** Nein. In Juni, Juli und August darf ein Touristenweg für die Treibjagd nur einmal abgesperrt werden (§ 2 Abs 1 des Kärntner Gesetzes). -/
theorem frage_kaernten_zweite_sommersperre :
    absperrungStehtNichtEntgegen ⟨⟨2026, 7, 1⟩, ⟨2026, 7, 14⟩, ⟨2026, 7, 5⟩, ⟨2026, 7, 5⟩, 1, true, true, ja⟩ = nein := by
  decide

end AustrianLawLean.Fragen.Baulaerm
