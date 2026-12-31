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

/-! ## Halten -/

/-- **Frage:** Sie züchten in Salzburg Rinder und wollen einen Embryo selbst übertragen, ohne Tierärztin oder Tierarzt zu sein. Dürfen
    Sie das?
    **Antwort:** Nein. In Salzburg darf nur eine zur Berufsausübung berechtigte Tierärztin oder ein solcher Tierarzt Embryonen
    übertragen. Beauftragen Sie also eine Tierärztin oder einen Tierarzt; auch der Embryo selbst muss die Anforderungen erfüllen
    (§§ 13 und 14 Abs 1 Sbg. TZG 2021). -/
theorem salzburg_embryo_selbst :
    SlbgTZG.Besamung.uebertragungStehtNichtEntgegen SlbgTZG.Besamung.beispielEmbryo false ⟨2026, 3, 1⟩ = some false := by
  decide +kernel

/-- **Frage:** Sie halten in Wien Kühe und den Stier im selben Betrieb. Dürfen Sie die Kühe mit seinem Samen künstlich besamen lassen,
    obwohl für ihn keine Zuchtwertschätzung vorliegt?
    **Antwort:** Ja, das Tierzuchtgesetz steht dem nicht entgegen: Für Tiere desselben Betriebs gilt die Ausnahme. Die
    veterinärrechtlichen Regeln bleiben, und besamen dürfen nur die dafür vorgesehenen Personen (§ 9 Abs 2 und 5 Wr. TZG 2021). -/
theorem wien_samen_selber_betrieb (s : WrTZG.Besamung.Samen) :
    WrTZG.Besamung.verwendungStehtNichtEntgegen s true ⟨2026, 3, 1⟩ = some .ja :=
  WrTZG.Besamung.selber_betrieb_immer s _ (by decide)

/-- **Frage:** Sie wollen in Tirol Samen Ihres Zuchtstiers abgeben, der nur eine Leistungsprüfung hat. Reicht das?
    **Antwort:** Nein. Für Stiersamen braucht es in Tirol eine Zuchtwertschätzung; nur ein noch gar nicht geprüfter Stier darf ohne sie im
    Prüfeinsatz eingesetzt werden. Lassen Sie vorher die Zuchtwertschätzung durchführen (§ 7 lit. c Tir. TZG 2019). -/
theorem tirol_stiersamen :
    TirTZG.Besamung.abgabeStehtNichtEntgegen
        { TirTZG.Besamung.beispielStiersamen with pruefung := ⟨true, false, false, false⟩ } ⟨2026, 3, 1⟩ = some false
      ∧ TirTZG.Besamung.abgabeStehtNichtEntgegen
        { TirTZG.Besamung.beispielStiersamen with pruefung := ⟨false, false, true, false⟩ } ⟨2026, 3, 1⟩ = some true := by
  decide +kernel

/-- **Frage:** Sie wurden wegen Verstößen gegen Tierschutzvorschriften rechtskräftig von der Verwaltungsbehörde bestraft, aber nie von
    einem Gericht. Dürfen Sie in Wien oder Salzburg als Eigenbestandsbesamerin oder Eigenbestandsbesamer beginnen?
    **Antwort:** In Wien nein, wenn Sie in den letzten fünf Jahren mehr als einmal so bestraft wurden; eine einzige Strafe schließt Sie
    nicht schon für sich zwingend aus. In Salzburg ist es offen, weil der gesetzliche Ausschlussgrund die Verurteilung durch ein
    ordentliches Gericht verlangt. In beiden Ländern müssen Sie trotzdem verlässlich sein und die Tätigkeit vorher anzeigen (§ 12 Abs 1,
    3 und 4 Wr. TZG 2021, § 15 Abs 1, 3 und 4 Sbg. TZG 2021). -/
theorem wien_salzburg_verwaltungsstrafen :
    WrTZG.Besamung.taetigkeit
        { WrTZG.Besamung.beispielPerson with verwaltungsstrafen := [⟨2024, 1, 10⟩, ⟨2025, 5, 5⟩] } ⟨2026, 3, 1⟩
        = some .unzulaessig
      ∧ WrTZG.Besamung.taetigkeit WrTZG.Besamung.beispielPerson ⟨2026, 3, 1⟩ = some .keinHindernis
      ∧ ∀ (p : SlbgTZG.Besamung.Person) (tag : Grundlagen.Datum), p.gerichtsurteil = none →
          SlbgTZG.Besamung.zuverlaessig p tag = p.verlaesslich := by
  refine ⟨by decide +kernel, by decide +kernel, fun p tag h => ?_⟩
  unfold SlbgTZG.Besamung.zuverlaessig SlbgTZG.Besamung.verurteilt
  rw [h]
  cases p.verlaesslich <;> rfl

/-- **Frage:** Sie haben in Wien am 10. März 2026 ein weibliches Tier zum Decken zu einem Vatertier gebracht (keine gemeinsame Herde).
    Müssen Sie den Belegschein am 10. März 2031 noch aufbewahren?
    **Antwort:** Ja, mindestens fünf Jahre ab der Belegung. Dasselbe gilt für die Halterin oder den Halter des Vatertiers, auch für die
    Aufzeichnungen (§ 7 Abs 1 und 2 Wr. TZG 2021). -/
theorem wien_belegschein : WrTZG.Besamung.belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true := by
  decide +kernel

/-! ## Zuchtverbände -/

/-- **Frage:** Ihr Zuchtverband sitzt in einem anderen Bundesland und führt dort ein Zuchtprogramm rechtmäßig durch. Sie haben in Wien
    am 2. März 2026 angezeigt, dort tätig zu werden, alle Unterlagen beigelegt, und die Behörde hat keine Einwände erhoben. Gilt die
    Durchführung am 31. März als genehmigt?
    **Antwort:** Ja, sofern das Programm ganz Wien umfasst und kein Grund zur Verweigerung wegen eines Programms für dieselbe Rasse
    besteht. Die Behörde hatte vier Wochen Zeit (§ 3 Abs 6 Wr. TZG 2021). -/
theorem wien_schweigen :
    WrTZG.Verfahren.anzeige Tierzucht.Verfahren.beispielAnzeige ⟨2026, 3, 31⟩ = some .giltAlsGenehmigt := by
  decide +kernel

/-- **Frage:** Ihr Salzburger Zuchtverband hat den Sitz am 15. März 2026 nach Oberösterreich verlegt und dort keinen Antrag auf
    Anerkennung gestellt. Ist er am 1. Oktober 2026 noch in Salzburg anerkannt?
    **Antwort:** Nein. Die Anerkennung endet mit Ablauf des sechsten auf die Verlegung folgenden Monats, hier am 30. September. Ein
    rechtzeitiger Antrag bei der Behörde am neuen Sitz hätte sie bis zur Entscheidung darüber erhalten (§ 2 Abs 5 Z 2 Sbg. TZG 2021). -/
theorem salzburg_sitzverlegung :
    SlbgTZG.Verfahren.nichtDurchVerlegungErloschen SlbgTZG.Verfahren.beispielVerlegung ⟨2026, 10, 1⟩ = some .nein
      ∧ SlbgTZG.Verfahren.nichtDurchVerlegungErloschen
          { SlbgTZG.Verfahren.beispielVerlegung with antragAm := some ⟨2026, 9, 30⟩ } ⟨2026, 10, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Ihr Zuchtverband aus einem anderen Mitgliedstaat will in Tirol tätig sein, die Unterrichtung von der Verweigerung kam
    am 2. März 2026. Ist ein vollständiger Antrag auf Überprüfung, den Sie am 31. März einbringen und nicht früher zur Post geben,
    noch rechtzeitig?
    **Antwort:** Nein, die vier Wochen endeten am 30. März. Die Verweigerung tritt durch diesen Antrag nicht außer Kraft
    (§ 3 Abs 1 lit. e und f Tir. TZG 2019). -/
theorem tirol_ueberpruefung :
    TirTZG.Verfahren.bescheidAusserKraft { Tierzucht.Verfahren.beispielAntrag with eingebracht := ⟨2026, 3, 31⟩ } = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.TierzuchtLaender
