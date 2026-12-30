import AustrianLawLean.StmkFleischUGV.Gebuehren
import AustrianLawLean.KrntFleischUG.Gesetz

/-!
# Fragen: Fleischuntersuchungsgebühren in Kärnten und der Steiermark

Beispielfragen an die Module `StmkFleischUGV.Gebuehren` (StFlUGV 2024, Fassung ab 1. Jänner 2026) und `KrntFleischUG.Gesetz`
(Kärntner Fleischuntersuchungsgebührengesetz 2015). Die Antworten gelten im Modell, Stand 31. Dezember 2026. Beträge in Cent.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fleischuntersuchung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkFleischUGV.Gebuehren
open AustrianLawLean.KrntFleischUG.Gesetz

/-- **Frage:** Die Steiermark, Schlachtung an einem Dienstag um 10 Uhr: Sieben Einheiten in einem Schlachtvorgang, die Untersuchung ist nicht auf Verlangen. Ist das noch eine Pauschale?
    **Antwort:** Nein. Die Pauschale gilt nur bis sechs Einheiten; für mehr gilt die Zeitgebühr (§ 3 Abs 1 Z 1 StFlUGV 2024). -/
theorem frage_fleisch_stmk_sieben_einheiten :
    pauschaleErgebnis ⟨2026, 3, 3⟩ ⟨7, false, false⟩ = .zeitgebuehr := by
  decide

/-- **Frage:** Die Steiermark: Sechs Einheiten, die erste nur zur Hälfte gezahlt, weil höchstens die Hälfte der Tiere dieser Einheit untersucht wird. Was kostet das?
    **Antwort:** 18,80 Euro weniger als die volle Pauschale von 108,60 Euro, also 89,80 Euro (§ 2 Abs 2 und 4). Treffen die Halbierung nach Abs 4 und die Regel für nur die Schlachttieruntersuchung (Abs 5) zusammen, sagt der Text nichts zur Kombination: dann ist es `offen`. -/
theorem frage_fleisch_stmk_halbe_erste :
    pauschaleErgebnis ⟨2026, 3, 3⟩ ⟨6, true, false⟩ = .betrag 8980 ∧
    pauschaleErgebnis ⟨2026, 3, 3⟩ ⟨6, true, true⟩ = .offen := by
  decide

/-- **Frage:** Die Steiermark, Zeitgebühr: Eine Untersuchung dauert 40 Minuten. Wie viel zahlt man je Untersuchungsorgan?
    **Antwort:** 74,40 Euro Zeitgebühr. Mit der Rüstzeit von zehn Minuten sind es 50 Minuten, also drei volle Viertelstunden zu 24,80 Euro (§ 3 Abs 2 und 4). Dazu kommt der Aufwandersatz von 15,20 Euro je Untersuchungsorgan (§ 4 Abs 3), zusammen 89,60 Euro. -/
theorem frage_fleisch_stmk_zeit :
    zeitgebuehr ⟨2026, 3, 3⟩ 1 40 = .betrag 7440 := by
  decide

/-- **Frage:** Die Steiermark, Samstag um 10 Uhr auf Verlangen des Betriebs: Was kostet die Pauschale von 37,60 Euro?
    **Antwort:** 56,40 Euro, also 50 Prozent Zuschlag (§ 2 Abs 7 Z 1). Nachts oder am Sonntag wären es 75,20 Euro. -/
theorem frage_fleisch_stmk_samstag :
    mitZuschlag (zuschlagAufVerlangen true .samstagTag) 3760 = 5640 ∧
    mitZuschlag (zuschlagAufVerlangen true .sonnOderFeiertag) 3760 = 7520 := by
  decide

/-- **Frage:** Kärnten: Die Aufzeichnungen zu einer Untersuchung am 10. März 2026 gehen am 16. April 2026 an die Abgabenbehörde. Wird die Abrechnung aus der Ausgleichskasse gemacht?
    **Antwort:** Das ist offen. Der 15. April ist die Frist (§ 8 Abs 2); am 16. April ist es zu spät, aber ob eine Verschiebung wegen eines Wochenendes oder Feiertags greift, sagt das Gesetz nicht, und eine Verlängerung auf Antrag ist möglich (§ 8 Abs 3). -/
theorem frage_fleisch_ktn_aufzeichnungen :
    uebermittlungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 16⟩ = .offen ∧
    abrechnungAusKasse .offen .nein = .offen := by
  decide

/-- **Frage:** Kärnten: Ein Betrieb nach § 64 Abs 4 LMSVG ist seit mehr als drei Monaten mit den Gebühren im Rückstand. Muss er für die nächste Untersuchung einen Vorschuss zahlen?
    **Antwort:** Ja, wenn der Rückstand seit der Fälligkeit mehr als drei Monate dauert (§ 11 Abs 1). Ein Betrieb außerhalb von § 64 Abs 4 LMSVG braucht keinen Vorschuss. -/
theorem frage_fleisch_ktn_vorschuss :
    vorschussVerlangt true ⟨2026, 1, 5⟩ ⟨2026, 5, 6⟩ = .ja ∧
    vorschussVerlangt false ⟨2026, 1, 5⟩ ⟨2026, 5, 6⟩ = .nein := by
  decide

/-- **Frage:** Kärnten: Wie hoch ist die Geldstrafe für die Hinterziehung von Fleischuntersuchungsgebühren, und gibt es eine Ersatzfreiheitsstrafe?
    **Antwort:** Bis zu 2.500 Euro für Taten nach dem 1. November 2015. Eine Ersatzfreiheitsstrafe darf nicht festgesetzt werden (§ 14 Abs 1 und 3). Für eine Tat vor dem Inkrafttreten ist dieses Gesetz nicht anwendbar (§ 16 Abs 3). -/
theorem frage_fleisch_ktn_strafe :
    strafrahmen ⟨2026, 1, 1⟩ = .hoechstens 250000 ∧
    strafrahmen ⟨2015, 10, 31⟩ = .nichtDiesesGesetz := by
  decide

end AustrianLawLean.Fragen.Fleischuntersuchung
