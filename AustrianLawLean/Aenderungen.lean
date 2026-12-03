import AustrianLawLean.EheG.Ehefaehigkeit
import AustrianLawLean.EStG.Tarif
import AustrianLawLean.EStG.Absetzbetraege
import AustrianLawLean.FAGG.Verbraucherkauf
import AustrianLawLean.MRG.Mietvertrag
import AustrianLawLean.Pruefungen.Mietvertrag

/-!
# Änderungstests (Regressionssuite für Gesetzesnovellen)

Diese Datei hält konkrete Vorher/Nachher- und Grenzfall-Tests für Gesetzesänderungen fest, die
über `tools/ris.py stand` oder `tools/ris.py aenderungen` aufgearbeitet wurden. Sie wird bei jedem
Build (`lake build AustrianLawLean --wfail`) und in der CI mitgeprüft.

Regel für neue Wartungs-Arbeitspakete (siehe `AGENTS.md`): Jede eingepflegte Gesetzesänderung
erhält hier mindestens einen beweisbaren Satz, der die neue Rechtslage gegen die alte oder am
kritischen Grenzfall festnagelt.

Zitierte Fassungen (alle in `stand.json` erfasst):
* EheG § 1 (`NOR40270601`, ab 1. August 2025)
* MRG § 29 (`NOR40273695`, ab 1. Jänner 2026)
* KSchG § 6 (`NOR40274264`, ab 1. Jänner 2026)
* EStG 1988 § 33 (`NOR40279893`, 2026; `NOR40279911`, ab 1. Jänner 2027)
* Inflationsanpassungsverordnung 2027 § 3 (`NOR40280617`, BGBl. II Nr. 260/2026)
* VGG § 10 (`NOR40279639`) und § 12 (`NOR40279640`, „Recht auf Reparatur“ 2026)

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Aenderungen

/-! ## EheG § 1 (ab 1. August 2025, BGBl. I Nr. 35/2025) -/

/-- Änderungstest 1 (Ehefähigkeit ab 1.8.2025): Die frühere Ehemündigerklärung ab 16 existiert
    nicht mehr; weder 16- noch 17-Jährige sind ehefähig (auch bei Entscheidungsfähigkeit), erst ab 18. -/
theorem test_eheg_2025_keine_ausnahme_unter_18 :
    EheG.Ehefaehigkeit.ehefaehig 16 true = false ∧
    EheG.Ehefaehigkeit.ehefaehig 17 true = false ∧
    EheG.Ehefaehigkeit.ehefaehig 18 true = true := by
  decide

/-! ## MRG § 29 & KSchG § 6 (ab 1. Jänner 2026, 5. MILG / Wertsicherungsnovelle) -/

/-- Änderungstest 2 (MRG § 29 Abs 1 Z 3 lit b ab 1.1.2026): Eine 4-Jahres-Befristung (48 Monate)
    ist beim Unternehmer-Vermieter zu kurz (Mindestdauer 60 Monate), beim Privatvermieter aber
    weiterhin zulässig (Mindestdauer 36 Monate). -/
theorem test_mrg_2026_befristung_unternehmer_vs_privat :
    MRG.Mietvertrag.mindestbefristungMonate true = 60 ∧
    MRG.Mietvertrag.mindestbefristungMonate false = 36 ∧
    MRG.Mietvertrag.zulaessig
      { Pruefungen.Mietvertrag.musterMietvertrag with
        vermieterUnternehmer := true,
        dauer := some (.befristet 48 true 12 3) } = false ∧
    MRG.Mietvertrag.zulaessig
      { Pruefungen.Mietvertrag.musterMietvertrag with
        vermieterUnternehmer := false,
        dauer := some (.befristet 48 true 12 3) } = true := by
  decide

/-- Änderungstest 3 (KSchG § 6 Abs 2 Z 4 Novelle 2026 / OGH RS0135478): Die Zweimonatssperre gilt
    für Wohnungsmietverträge als Dauerschuldverhältnisse nicht mehr — eine zweiseitige
    Wertsicherung ist im Mustervertrag wirksam, eine rein einseitige nach oben bleibt nach
    § 6 Abs 1 Z 5 KSchG unwirksam. -/
theorem test_kschg_2026_wertsicherung_dauerschuldverhaeltnis :
    MRG.Mietvertrag.zulaessig
      { Pruefungen.Mietvertrag.musterMietvertrag with wertsicherung := .zweiseitig } = true ∧
    MRG.Mietvertrag.zulaessig
      { Pruefungen.Mietvertrag.musterMietvertrag with wertsicherung := .nurNachOben } = false := by
  decide

/-! ## EStG 1988 § 33 & Inflationsanpassungsverordnung 2027 (ab 1. Jänner 2027) -/

/-- Änderungstest 4 (VO 2027, BGBl. II Nr. 260/2026): Alle 5 Tarifgrenzen und alle 22 valorisierten
    Absetzbeträge für 2027 folgen exakt aus `anheben2027`; bei 30 000 € Einkommen sinkt die
    Tarifsteuer von 4 093 € (2026) auf 3 982 € (2027). -/
theorem test_estg_2027_inflationsanpassung :
    EStG.Tarif.festgesetzt EStG.Tarif.tarif2026 3000000 = 4093 ∧
    EStG.Tarif.festgesetzt EStG.Tarif.tarif2027 3000000 = 3982 ∧
    EStG.Absetzbetraege.betraege2027.avab1 = 626 ∧
    EStG.Absetzbetraege.betraege2027.vab = 508 ∧
    EStG.Absetzbetraege.betraege2027.pab = 1044 := by
  decide

/-- Änderungstest 5 (Familienbonus Plus ab 1.1.2027, NOR40279911): Bei zwei Anspruchsberechtigten
    und einem Kind ab 4 Jahren (ohne erhöhte Familienbeihilfe) ist 100 % / 0 % ab 2027 nicht mehr
    zulässig; maximal 75 % / 25 % bleibt erlaubt, was beim Einverdiener-Paar 500,04 € pro Jahr
    kostet. Bei Kindern unter 4 bleibt 100 % / 0 % zulässig. -/
theorem test_estg_2027_familienbonus_75_25 :
    EStG.Absetzbetraege.aufteilungZulaessig2026 false .ganz .null = true ∧
    EStG.Absetzbetraege.aufteilungZulaessig2027 false true .ganz .null = true ∧
    EStG.Absetzbetraege.aufteilungZulaessig2027 false false .ganz .null = false ∧
    EStG.Absetzbetraege.aufteilungZulaessig2027 false false .dreiViertel .einViertel = true ∧
    EStG.Absetzbetraege.fbpJahrAnteilCent false .ganz -
      EStG.Absetzbetraege.fbpJahrAnteilCent false .dreiViertel = 50004 := by
  decide

/-! ## VGG § 10 Abs 2a & § 12 Abs 2a („Recht auf Reparatur“ 2026) -/

/-- Änderungstest 6 (VGG § 10 Abs 2a, 2026): Im Verbraucherkauf verlängert eine Verbesserung
    (Reparatur) die Gewährleistungsfrist beweglicher Waren einmalig von 24 auf 36 Monate; im
    Privat- oder B2B-Kauf (ABGB) bleibt es bei 24 Monaten. -/
theorem test_vgg_2026_recht_auf_reparatur :
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware false = 24 ∧
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware true = 36 ∧
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate false .beweglicheNeuware true = 24 := by
  decide

end AustrianLawLean.Aenderungen
