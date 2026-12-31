import AustrianLawLean.LMSVG.Kontrollgebuehren
import AustrianLawLean.ForstG.Bewuchshoehe

/-!
# Fragen: Fleischuntersuchung und junger Wald

Beispielfragen an die Module zur LMSVG-Kontrollgebührenverordnung und zu den Bewuchshöhen nach § 4 ForstG. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Kontrollgebühren und Bewuchshöhen: fünf Fragen | `frage_schlachtung_abgesagt`, `frage_samstagszuschlag`, `frage_probe_ohne_befund`, `frage_birken`, `frage_zirben`

namespace AustrianLawLean.Fragen.Kontrollgebuehren

open AustrianLawLean.LMSVG.Kontrollgebuehren
open AustrianLawLean.ForstG.Bewuchshoehe

/-! ## Fleischuntersuchung -/

/-- **Frage:** Ich führe in Österreich einen großen Schlachtbetrieb und habe eine Schlachtung angemeldet, die dann ausfällt. Muss ich trotzdem etwas für die Fleischuntersuchung bezahlen? **Antwort:** Ja. Bei
    einem Untersuchungsplatz werden zehn Minuten Rüstzeit, verrechnet als angefangene Viertelstunde, und der Verwaltungsaufwand bezahlt. Nach der Kundmachung des Ministeriums sind das 66,70 Euro im Jahr 2026
    und 68,80 Euro im Jahr 2027 (§ 2 Abs 1 und 2 und § 5 Abs 4 LMSVG-Kontrollgebührenverordnung, § 64 Abs 6 LMSVG). -/
theorem frage_schlachtung_abgesagt :
    absageMitKundmachung ⟨2026, 12, 31⟩ = some 6670 ∧ absageMitKundmachung ⟨2027, 1, 1⟩ = some 6880 :=
  ⟨absage_kundgemacht.2.2.1, absage_kundgemacht.2.2.2.1⟩

/-- **Frage:** Ist die Fleischuntersuchung in meinem großen Schlachtbetrieb in Österreich am Samstag teurer als unter der Woche? **Antwort:** Ja. Die Zeitgebühr ist am Samstag zwischen 5.30 und 22 Uhr um die Hälfte höher,
    der Verwaltungsaufwand bleibt gleich. Für die erste Untersucherin oder den ersten Untersucher sind es je Viertelstunde 2026 34,20 statt 22,80 Euro und 2027 35,25 statt 23,50 Euro (§ 2 Abs 1 und 3 LMSVG-Kontrollgebührenverordnung). -/
theorem frage_samstagszuschlag :
    zeitgebuehr saetze2026 ⟨2026, 12, 30⟩ .erstuntersucher false .samstagTag 1 = some 3420 ∧
    zeitgebuehr saetze2026 ⟨2026, 12, 30⟩ .erstuntersucher false .werktagTag 1 = some 2280 ∧
    zeitgebuehr saetze2027 ⟨2027, 1, 4⟩ .erstuntersucher false .samstagTag 1 = some 3525 ∧
    zeitgebuehr saetze2027 ⟨2027, 1, 4⟩ .erstuntersucher false .werktagTag 1 = some 2350 :=
  ⟨kundgemachte_saetze_zeit.2.1, kundgemachte_saetze_zeit.1, kundgemachte_saetze_zeit.2.2.2.1, kundgemachte_saetze_zeit.2.2.1⟩

/-- **Frage:** In meinem großen Schlachtbetrieb in Österreich wurde bei der Fleischuntersuchung wegen eines Verdachts eine Probe genommen, und der Verdacht hat sich nicht bestätigt. Muss ich den Zuschlag für diese Probe bezahlen? **Antwort:** Den Zuschlag für diese Probe in der Regel nicht.
    Die Arbeitszeit für die Probenentnahme wird aber verrechnet. Anders ist es, wenn das Tier außerhalb des Schlachthofes notgeschlachtet wurde oder ein Sonderfall der Fleischuntersuchungsverordnung vorliegt
    (§§ 2 und 3 LMSVG-Kontrollgebührenverordnung). -/
theorem frage_probe_ohne_befund :
    probeZuTragen false false false false = false ∧ probeZuTragen false false false true = true ∧ probeZuTragen false false true false = true := by decide

/-! ## Junger Wald -/

/-- **Frage:** Auf meiner großen Wiese in Österreich sind von selbst Hängebirken (Betula pendula) aufgewachsen, sie bedecken die halbe Fläche und sind vier Meter hoch. Ist daraus schon neuer Wald im Sinn des Forstgesetzes geworden? **Antwort:** Nein. Bei Hängebirken
    kommt es erst ab sechs Metern Höhe darauf an, bei Moorbirken dagegen schon ab einem Meter (Verordnung zu § 4 Abs 1a Forstgesetz). Einzelne Vorschriften zum Schutz des Waldes gelten schon vorher. -/
theorem frage_birken :
    neubewaldungNachArt .birke 50 400 ⟨2026, 12, 30⟩ = some false ∧ neubewaldungNachArt .moorbirke 50 400 ⟨2026, 12, 30⟩ = some true := by decide

/-- **Frage:** Auf meiner Almwiese in Österreich sind von selbst Zirben aufgewachsen. Sie bedecken die Hälfte von 2 000 Quadratmetern, die überall mehr als zehn Meter breit sind, und sind einen Meter hoch. Ist daraus schon neuer
    Wald im Sinn des Forstgesetzes geworden? **Antwort:** Ja, wenn keine gesetzliche Ausnahme zutrifft: Für Zirben genügt ein Meter Höhe (§§ 1a und 4 Forstgesetz mit Verordnung zu § 4 Abs 1a). -/
theorem frage_zirben :
    neubewaldungNachArt .zirbe 50 100 ⟨2026, 12, 30⟩ = some true ∧ AustrianLawLean.ForstG.Wald.mindestmassErreicht 2000 0 11 = true :=
  ⟨birke_und_zirbe.2.2.2.1, by decide⟩

end AustrianLawLean.Fragen.Kontrollgebuehren
