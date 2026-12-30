import AustrianLawLean.WrTZG.Besamung
import AustrianLawLean.WrTZG.Verfahren
import AustrianLawLean.TirTZG.Besamung
import AustrianLawLean.TirTZG.Verfahren
import AustrianLawLean.SlbgTZG.Besamung
import AustrianLawLean.SlbgTZG.Verfahren

/-!
# Fragen: Tierzucht in Wien, Tirol und Salzburg

Alltagsfragen zu Samen, Embryonen, Besamung und Verfahren nach den Tierzuchtgesetzen von Wien, Tirol und Salzburg
(Fassungen: RIS, 29. Dezember 2026). Veterinärrechtliche Vorschriften kommen jeweils dazu.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TierzuchtLaender

open AustrianLawLean

/-- **Frage:** Sie züchten in Salzburg Rinder und wollen einen Embryo selbst übertragen, ohne Tierärztin oder Tierarzt zu sein. Dürfen
    Sie das?
    **Antwort:** Nein. In Salzburg darf nur eine berechtigte Tierärztin oder ein Tierarzt Embryonen übertragen (§ 14 Abs 1 Sbg. TZG 2021). -/
theorem salzburg_embryo_selbst :
    SlbgTZG.Besamung.uebertragungStehtNichtEntgegen SlbgTZG.Besamung.beispielEmbryo false ⟨2026, 3, 1⟩ = some false := by
  decide +kernel

/-- **Frage:** Sie halten in Wien Kühe und den Stier im selben Betrieb. Dürfen Sie mit seinem Samen künstlich besamen lassen, obwohl für
    ihn keine Zuchtwertschätzung vorliegt?
    **Antwort:** Ja, das Tierzuchtgesetz steht dem nicht entgegen: Für Tiere desselben Betriebs gilt die Ausnahme. Die
    veterinärrechtlichen Regeln bleiben, und besamen dürfen nur die dafür vorgesehenen Personen (§ 9 Abs 2 und 5 Wr. TZG 2021). -/
theorem wien_samen_selber_betrieb (s : WrTZG.Besamung.Samen) :
    WrTZG.Besamung.verwendungStehtNichtEntgegen s true ⟨2026, 3, 1⟩ = some .ja :=
  WrTZG.Besamung.selber_betrieb_immer s _ (by decide)

/-- **Frage:** Sie wollen in Tirol Samen eines Zuchtstiers abgeben, der nur eine Leistungsprüfung hat. Reicht das?
    **Antwort:** Nein. Für Stiersamen braucht es in Tirol eine Zuchtwertschätzung (§ 7 lit. c Tir. TZG 2019). -/
theorem tirol_stiersamen :
    TirTZG.Besamung.abgabeStehtNichtEntgegen
      { TirTZG.Besamung.beispielStiersamen with pruefung := ⟨true, false, false, false⟩ } ⟨2026, 3, 1⟩ = some false := by
  decide +kernel

/-- **Frage:** Sie wollen in Tirol einen Embryo eines Zuchtpferds ohne Leistungsprüfung aus einer zugelassenen Station abgeben. Hindert
    Sie die fehlende Prüfung?
    **Antwort:** Nein. Bei Zuchtpferden verlangt das Tiroler Gesetz für Embryonen keine Prüfung (§ 10 lit. b Tir. TZG 2019). -/
theorem tirol_pferdeembryo :
    TirTZG.Besamung.embryoAbgabeStehtNichtEntgegen TirTZG.Besamung.beispielPferdeembryo ⟨2026, 3, 1⟩ = some true := by
  decide +kernel

/-- **Frage:** Sie wurden in Wien in den letzten fünf Jahren zweimal von der Verwaltungsbehörde wegen Verstößen gegen
    Tierschutzvorschriften rechtskräftig bestraft. Dürfen Sie als Eigenbestandsbesamerin oder Eigenbestandsbesamer beginnen?
    **Antwort:** Nein, dann fehlt die Verlässlichkeit. Eine einzige Verwaltungsstrafe genügt dafür nicht, eine Verurteilung durch ein
    Gericht schon (§ 12 Abs 3 Wr. TZG 2021). -/
theorem wien_zwei_strafen :
    WrTZG.Besamung.taetigkeit
      { WrTZG.Besamung.beispielPerson with verwaltungsstrafen := [⟨2024, 1, 10⟩, ⟨2025, 5, 5⟩] } ⟨2026, 3, 1⟩
      = some .unzulaessig := by
  decide +kernel

/-- **Frage:** Sie wurden in Salzburg 2025 nur mit einer Verwaltungsstrafe nach dem Tierschutzrecht belegt. Schließt Sie das als
    Besamungstechnikerin oder Besamungstechniker aus?
    **Antwort:** Das ist offen. Ein gesetzlicher Ausschlussgrund ist nur die Verurteilung durch ein ordentliches Gericht; verlässlich
    müssen Sie trotzdem sein, und das beurteilt die Behörde im Einzelfall (§ 15 Abs 1 und 3 Sbg. TZG 2021). -/
theorem salzburg_verwaltungsstrafe (p : SlbgTZG.Besamung.Person) (tag : Grundlagen.Datum) (h : p.gerichtsurteil = none) :
    SlbgTZG.Besamung.zuverlaessig p tag = p.verlaesslich := by
  unfold SlbgTZG.Besamung.zuverlaessig SlbgTZG.Besamung.verurteilt
  rw [h]
  cases p.verlaesslich <;> rfl

/-- **Frage:** Ihr Zuchtverband sitzt in einem anderen Bundesland und führt dort ein Zuchtprogramm rechtmäßig durch. Sie haben in Wien
    am 2. März 2026 angezeigt, dort tätig zu werden,
    alle Unterlagen beigelegt, und die Behörde hat keine Einwände erhoben. Gilt die Durchführung am 31. März als genehmigt?
    **Antwort:** Ja, sofern das Programm ganz Wien umfasst und kein Grund zur Verweigerung wegen eines Programms für dieselbe Rasse
    besteht. Die Behörde hatte vier Wochen Zeit (§ 3 Abs 6 Wr. TZG 2021). -/
theorem wien_schweigen :
    WrTZG.Verfahren.anzeige Tierzucht.Verfahren.beispielAnzeige ⟨2026, 3, 31⟩ = some .giltAlsGenehmigt := by
  decide +kernel

/-- **Frage:** Ihr Salzburger Zuchtverband hat den Sitz am 15. März 2026 nach Oberösterreich verlegt und dort keinen Antrag auf
    Anerkennung gestellt. Ist er am 1. Oktober 2026 noch in Salzburg anerkannt?
    **Antwort:** Nein. Die Anerkennung endet mit Ablauf des sechsten auf die Verlegung folgenden Monats, hier am 30. September
    (§ 2 Abs 5 Z 2 Sbg. TZG 2021). -/
theorem salzburg_sitzverlegung :
    SlbgTZG.Verfahren.nichtDurchVerlegungErloschen SlbgTZG.Verfahren.beispielVerlegung ⟨2026, 10, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ihr Zuchtverband aus einem anderen Mitgliedstaat will in Tirol tätig sein, die Unterrichtung von der Verweigerung kam
    am 2. März 2026. Ist ein vollständiger Antrag auf Überprüfung, den Sie am 31. März einbringen und nicht früher zur Post geben,
    noch rechtzeitig?
    **Antwort:** Nein, die vier Wochen endeten am 30. März (§ 3 Abs 1 lit. e Tir. TZG 2019). -/
theorem tirol_ueberpruefung :
    TirTZG.Verfahren.bescheidAusserKraft { Tierzucht.Verfahren.beispielAntrag with eingebracht := ⟨2026, 3, 31⟩ } = some .nein := by
  decide +kernel

/-- **Frage:** Sie haben in Wien am 10. März 2026 ein weibliches Tier zum Decken zu einem Vatertier gebracht (keine gemeinsame Herde).
    Müssen Sie den Belegschein am 10. März 2031 noch aufbewahren?
    **Antwort:** Ja, mindestens fünf Jahre ab der Belegung (§ 7 Abs 1 und 2 Wr. TZG 2021). -/
theorem wien_belegschein : WrTZG.Besamung.belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true := by
  decide +kernel

end AustrianLawLean.Fragen.TierzuchtLaender
