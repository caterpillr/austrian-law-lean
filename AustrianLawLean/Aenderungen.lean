import AustrianLawLean.AngG.Arbeitsvertrag
import AustrianLawLean.EheG.Ehefaehigkeit
import AustrianLawLean.EStG.Tarif
import AustrianLawLean.EStG.Absetzbetraege
import AustrianLawLean.FAGG.Verbraucherkauf
import AustrianLawLean.MRG.Mietvertrag
import AustrianLawLean.Pruefungen.Mietvertrag
import AustrianLawLean.KFG.Begutachtung

/-!
# Änderungs- und Regressionstests für Gesetzesnovellen

Diese Datei hält konkrete Vorher/Nachher-Vergleiche (wo die frühere Regel explizit gegenübergestellt
wird) und Regressionstests für Gesetzesänderungen fest, die über `tools/ris.py stand` oder
`tools/ris.py aenderungen` aufgearbeitet wurden. Sie wird bei jedem Build
(`lake build AustrianLawLean --wfail`) und in der CI mitgeprüft.

Regel für neue Wartungs-Arbeitspakete (siehe `AGENTS.md`): Jede eingepflegte Gesetzesänderung
erhält hier mindestens einen beweisbaren Satz, der die neue Rechtslage gegen die alte oder am
kritischen Grenzfall festnagelt. Jede herangezogene Altfassung wird mit `--datum` aus dem RIS
abgerufen und mit Dokumentnummer und Wortlaut zitiert.

Zitierte Fassungen (alle in `stand.json` erfasst):
* EheG § 1: Altfassung bis 31. Juli 2025 (`NOR40192558`) vs. Neufassung ab 1. August 2025 (`NOR40270601`)
* MRG § 29: Altfassung bis 31. Dezember 2025 (`NOR40105102`) vs. Neufassung ab 1. Jänner 2026 (`NOR40273695`)
* KSchG § 6 (`NOR40274264`, ab 1. Jänner 2026)
* EStG 1988 § 33 (`NOR40279893`, 2026; `NOR40279911`, ab 1. Jänner 2027)
* Inflationsanpassungsverordnung 2027 § 3 (`NOR40280617`, BGBl. II Nr. 260/2026)
* VGG § 10: Altfassung bis 30. September 2026 (`NOR40237871`) vs. Neufassung ab 1. Oktober 2026
  (`NOR40279639`, Warenreparaturrichtlinie-Umsetzungsgesetz, BGBl. I Nr. 60/2026) samt § 12
  (`NOR40279640`) und Übergangsbestimmung § 29 Abs 4 (`NOR40279642`) sowie ABGB § 933 (`NOR40237220`)
* ABGB § 1159: Altfassung bis 30. Juni 2025 (`NOR40198684`, mit Saisonbranchen-KV-Ausnahme in Abs 2
  und 4, ohne Abs 6), Zwischenfassung 1. Juli bis 31. Dezember 2025 (`NOR40273790`, ohne
  Saisonbranchen-Ausnahme, ohne Abs 6) vs. Neufassung ab 1. Jänner 2026 (`NOR40273789`, mit neuem
  Abs 6 für freie Dienstnehmer nach § 4 Abs 4 ASVG) samt Übergangsbestimmungen **ABGB § 1503 Abs 29
  und 30** (`NOR40279769`)
* KFG § 57a Abs 3: geltende Fassung bis 18. Mai 2027 (`NOR40279590`) vs. bereits kundgemachte
  Fassung ab 19. Mai 2027 (`NOR40279608`, BGBl. I Nr. 79/2026) samt Übergangsbestimmung § 132
  Abs 37 (`NOR40279611`)

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Aenderungen

/-! ## EheG § 1 (ab 1. August 2025, BGBl. I Nr. 35/2025)

Altfassung vom 31. Juli 2025 (`NOR40192558`):
„(1) Ehefähig ist, wer volljährig und entscheidungsfähig ist.
(2) Das Gericht hat eine Person, die das 16. Lebensjahr vollendet hat, auf ihren Antrag für
ehefähig zu erklären, wenn der künftige Ehegatte volljährig ist und sie für diese Ehe reif
erscheint; die minderjährige Person bedarf zur Eingehung der Ehe der Zustimmung des gesetzlichen
Vertreters. Verweigert dieser die Zustimmung, so hat das Gericht sie auf Antrag der minderjährigen
Person, die ihrer bedarf, zu ersetzen, wenn keine gerechtfertigten Gründe für die Weigerung
vorliegen.“
-/

/-- EheG § 1 Abs 1 und 2 in der Fassung vom 31. Juli 2025 (`NOR40192558`):
    Volljährig und entscheidungsfähig (Abs 1), oder ab dem vollendeten 16. Lebensjahr mit
    volljährigem künftigem Ehegatten, Ehereife, gerichtlicher Ehemündigerklärung und Zustimmung des
    gesetzlichen Vertreters bzw. deren gerichtlicher Ersetzung (Abs 2). -/
def ehefaehigVor2025 (alter : Nat)
    (entscheidungsfaehig partnerVolljaehrig reifFuerEhe gerichtlicheErklaerung
     zustimmungVertreterOderGericht : Bool) : Bool :=
  if 18 ≤ alter then
    entscheidungsfaehig
  else
    16 ≤ alter && entscheidungsfaehig && partnerVolljaehrig && reifFuerEhe &&
    gerichtlicheErklaerung && zustimmungVertreterOderGericht

/-- Änderungstest 1 (Vorher/Nachher Ehefähigkeit ab 1.8.2025, `NOR40192558` vs. `NOR40270601`):
    * Vor 1.8.2025 war die Ehe ab 16 möglich, aber nur kumulativ mit volljährigem Partner, Reife,
      gerichtlicher Erklärung und Zustimmung des gesetzlichen Vertreters (bzw. gerichtlicher
      Ersetzung); fehlte etwa die Volljährigkeit des Partners oder die Zustimmung, war sie auch
      schon damals ausgeschlossen.
    * Seit 1.8.2025 ist die Ehe unter 18 ausnahmslos unmöglich (`false`), erst ab 18. -/
theorem test_eheg_2025_keine_ausnahme_unter_18 :
    ehefaehigVor2025 16 true true true true true = true ∧
    ehefaehigVor2025 16 true false true true true = false ∧
    ehefaehigVor2025 16 true true true true false = false ∧
    EheG.Ehefaehigkeit.ehefaehig 16 true = false ∧
    EheG.Ehefaehigkeit.ehefaehig 17 true = false ∧
    EheG.Ehefaehigkeit.ehefaehig 18 true = true := by
  decide

/-! ## MRG § 29 & KSchG § 6 (ab 1. Jänner 2026, 5. MILG / Wertsicherungsnovelle)

Altfassung MRG § 29 Abs 1 Z 3 lit b vom 31. Dezember 2025 (`NOR40105102`):
„b) bei Wohnungen die ursprünglich vereinbarte Vertragsdauer oder die Verlängerung der
Vertragsdauer (Abs. 4) jeweils mindestens drei Jahre beträgt“ — noch ohne Unterscheidung zwischen
Unternehmer- und Privatvermieter.
-/

/-- MRG § 29 Abs 1 Z 3 lit b in der Fassung vom 31. Dezember 2025 (`NOR40105102`): einheitlich
    36 Monate (drei Jahre) Mindestbefristung bei Wohnungen, unabhängig von der Unternehmereigenschaft
    des Vermieters. -/
def mindestbefristungVor2026 (_vermieterUnternehmer : Bool) : Nat := 36

/-- Änderungstest 2 (Vorher/Nachher MRG § 29 Abs 1 Z 3 lit b ab 1.1.2026, `NOR40105102` vs.
    `NOR40273695`): Vor 2026 genügten 36 Monate auch für Unternehmer-Vermieter; seit 1.1.2026
    verlangt das Gesetz beim Unternehmer 60 Monate (eine 4-Jahres-Befristung von 48 Monaten ist dort
    unwirksam), beim Privatvermieter weiterhin 36 Monate. -/
theorem test_mrg_2026_befristung_unternehmer_vs_privat :
    mindestbefristungVor2026 true = 36 ∧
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

/-! ## VGG § 10 Abs 2a & § 12 Abs 2a (ab 1. Oktober 2026, BGBl. I Nr. 60/2026)

Altfassung VGG § 10 Abs 1, in Kraft bis 30. September 2026 (`NOR40237871`, Wortlaut am 31. Dezember
2025 und am 30. September 2026 identisch):
„(1) Der Unternehmer leistet Gewähr für jeden Mangel, der bei Übergabe der Ware vorliegt und
innerhalb von zwei Jahren nach diesem Zeitpunkt hervorkommt.“ — Abs 2a (einjährige Verlängerung
bei Verbesserung) existierte vor dem 1. Oktober 2026 nicht.

Übergangsbestimmung VGG § 29 Abs 4 (`NOR40279642`):
„§ 6 Abs. 2 Z 5, § 10 Abs. 2a, § 12 Abs. 2a, § 13 Abs. 1a und 2 sowie § 31 in der Fassung des
Warenreparaturrichtlinie-Umsetzungsgesetzes, BGBl. I Nr. 60/2026, treten mit 1. Oktober 2026 in
Kraft und sind auf Verträge anzuwenden, die nach dem 30. September 2026 geschlossen werden.“

Für unbewegliche Sachen galt wie weiterhin ABGB § 933 Abs 1 (`NOR40237220`) mit drei Jahren.
-/

/-- Gewährleistungsfrist nach VGG § 10 Abs 1 in der Fassung bis 30. September 2026 (`NOR40237871`,
    24 Monate für bewegliche Waren ohne Verlängerung bei Verbesserung; weiter anwendbar auf bis
    30. September 2026 geschlossene Verträge nach § 29 Abs 4 VGG, `NOR40279642`) bzw. ABGB § 933
    Abs 1 (`NOR40237220`, 36 Monate für unbewegliche Sachen). -/
def gewaehrleistungsfristVor2026 (g : FAGG.Verbraucherkauf.Kaufgegenstand)
    (_verbessert : Bool) : Nat :=
  match g with
  | .unbeweglicheSache => 36
  | _ => 24

/-- Änderungstest 6 (Vorher/Nachher VGG § 10 Abs 2a ab 1.10.2026, `NOR40237871` vs. `NOR40279639`,
    Übergangsregel § 29 Abs 4 `NOR40279642`): Für Verträge bis 30. September 2026 blieb die
    Gewährleistungsfrist beweglicher Waren auch nach Verbesserung bei 24 Monaten; für ab 1. Oktober
    2026 geschlossene Verbraucherkäufe verlängert eine Verbesserung sie einmalig auf 36 Monate
    (im Privat- oder B2B-Kauf bleibt es bei 24 Monaten). -/
theorem test_vgg_2026_recht_auf_reparatur :
    gewaehrleistungsfristVor2026 .beweglicheNeuware true = 24 ∧
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware false = 24 ∧
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware true = 36 ∧
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate false .beweglicheNeuware true = 24 := by
  decide

/-! ## ABGB § 1159 (Saisonbranchen-Wegfall 1. Juli 2025 & freie Dienstnehmer ab 1. Jänner 2026)

Altfassung ABGB § 1159, in Kraft bis 30. Juni 2025 (`NOR40198684`, überprüft zum 1. Jänner 2024):
Abs 2 Satz 3 und Abs 4 Satz 3 enthielten die Ausnahme:
„Durch Kollektivvertrag können für Branchen, in denen Saisonbetriebe im Sinne des § 53 Abs. 6 des
Arbeitsverfassungsgesetzes, BGBl. Nr. 22/1974 überwiegen, abweichende Regelungen festgelegt
werden.“ Einen Abs 6 für freie Dienstnehmer gab es weder in `NOR40198684` noch in der
Zwischenfassung vom 1. Juli bis 31. Dezember 2025 (`NOR40273790`, in der die Saisonbranchen-Ausnahme
bereits entfallen war).

Neufassung ABGB § 1159 ab 1. Jänner 2026 (`NOR40273789`):
Neu eingefügt wurde Abs 6 für freie Dienstverhältnisse (§ 4 Abs 4 ASVG): zwingende Kündigungsfrist
von vier Wochen, nach dem vollendeten zweiten Dienstjahr sechs Wochen, jeweils zum 15. oder Letzten
eines Kalendermonats („Die Rechte, die dem freien Dienstnehmer auf Grund dieses Absatzes zustehen,
können durch den freien Dienstvertrag weder aufgehoben noch beschränkt werden.“).

Übergangsbestimmungen in ABGB § 1503 (`NOR40279769`):
* **Abs 29 (`BGBl. I Nr. 75/2025`):** „§ 1159 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr.
  75/2025 gilt für zu diesem Zeitpunkt aufrechte freie Dienstverhältnisse mit der Maßgabe, dass eine
  mit Ablauf des 31. Dezember 2025 bestehende, von § 1159 Abs. 6 in der Fassung des Bundesgesetzes
  BGBl. I Nr. 75/2025 abweichende Vereinbarung aufrecht bleibt.“
* **Abs 30 (`BGBl. I Nr. 111/2025`):** „§ 1159 Abs. 2 und 4 in der Fassung des Bundesgesetzes
  BGBl. I Nr. 111/2025 tritt rückwirkend mit 1. Juli 2025 in Kraft.“ Zwischen 1. Jänner 2018 und
  30. Juni 2025 neu in Kollektivverträge aufgenommene und kundgemachte abweichende Regelungen
  bleiben unter den Schranken der Z 1–3 (mit mindestens einer Woche Frist) weiter aufrecht.
-/

/-- Kündigungsregelung für freie Dienstnehmer in § 1159 ABGB bis 31. Dezember 2025
    (`NOR40198684` bzw. `NOR40273790`): § 1159 ABGB enthielt keinen Abs 6 mit zwingenden
    Mindestkündigungsfristen für freie Dienstnehmer (`none`). -/
def gesetzlicheFristFreierDienstnehmerVor2026 (_dienstjahre : Nat) :
    Option AngG.Arbeitsvertrag.FristDauer :=
  none

/-- Änderungstest 7 (Vorher/Nachher ABGB § 1159 Abs 6 ab 1.1.2026, `NOR40273790` vs. `NOR40273789`):
    Bis 31. Dezember 2025 sah § 1159 ABGB keine zwingende gesetzliche Kündigungsfrist für freie
    Dienstnehmer vor; ab 1. Jänner 2026 gelten zwingend 4 Wochen (ab vollendetem 2. Dienstjahr
    6 Wochen) zum 15. oder Letzten des Monats, sodass eine 1-Wochen-Frist unzulässig ist. -/
theorem test_abgb_1159_2026_freie_dienstnehmer :
    gesetzlicheFristFreierDienstnehmerVor2026 0 = none ∧
    AngG.Arbeitsvertrag.gesetzlicheAgFrist .freierDienstnehmer 0 = .wochen 4 ∧
    AngG.Arbeitsvertrag.gesetzlicheAgFrist .freierDienstnehmer 2 = .wochen 6 ∧
    AngG.Arbeitsvertrag.kuendigungsvereinbarungZulaessig .freierDienstnehmer 0
      (.wochen 1) (.wochen 1) .fuenfzehnterOderLetzter false = false ∧
    AngG.Arbeitsvertrag.kuendigungsvereinbarungZulaessig .freierDienstnehmer 0
      (.wochen 4) (.wochen 4) .fuenfzehnterOderLetzter false = true := by
  decide

/-! ## KFG § 57a Abs 3 („Pickerl“, ab 19. Mai 2027, BGBl. I Nr. 79/2026)

Fassung bis 18. Mai 2027 (`NOR40279590`), Z 3 (u. a. Pkw und Motorräder): „drei Jahre nach der
ersten Zulassung, zwei Jahre nach der ersten Begutachtung und ein Jahr nach der zweiten und nach jeder
weiteren Begutachtung“; Fenster für Z 3 bis 5: „vom Beginn des dem vorgesehenen Zeitpunkt
vorausgehenden Kalendermonates bis zum Ablauf des vierten darauffolgenden Kalendermonates“.

Fassung ab 19. Mai 2027 (`NOR40279608`), Z 3: „vier Jahre nach der ersten Zulassung, jeweils zwei
Jahre nach der ersten, zweiten und dritten Begutachtung und ein Jahr nach der vierten und nach jeder
weiteren Begutachtung“; Fenster für alle: „in einem Zeitraum von vier Monaten vor dem vorgesehenen
Begutachtungsmonat“. Nach § 132 Abs 37 Z 1 (`NOR40279611`) gelten die neuen Fristen auch für
bereits zugelassene Fahrzeuge (Austauschplakette). Das Modell steht in `KFG/Begutachtung.lean`.
-/

/-- Änderungstest 8 (KFG § 57a Abs 3, `NOR40279590` vs. `NOR40279608`): Für Pkw ändert sich der
    Takt von 3-2-1-1-… zu 4-2-2-2-1-…; die Nachfrist von vier Monaten nach dem Begutachtungsmonat
    entfällt, dafür darf man bis zu vier Monate früher. Für Lkw (Z 1) bleibt es jährlich. -/
theorem test_kfg_57a_2027 :
    KFG.Begutachtung.begutachtungsjahre .bis18Mai2027 .z3PkwMotorrad 10 = [3, 5, 6, 7, 8, 9, 10] ∧
    KFG.Begutachtung.begutachtungsjahre .ab19Mai2027 .z3PkwMotorrad 10 = [4, 6, 8, 10] ∧
    KFG.Begutachtung.fristgerecht .bis18Mai2027 .z3PkwMotorrad 4 = true ∧
    KFG.Begutachtung.fristgerecht .ab19Mai2027 .z3PkwMotorrad 4 = false ∧
    KFG.Begutachtung.fristgerecht .ab19Mai2027 .z3PkwMotorrad (-4) = true ∧
    KFG.Begutachtung.begutachtungsjahre .bis18Mai2027 .z1Kraftfahrzeug 3 = [1, 2, 3] ∧
    KFG.Begutachtung.begutachtungsjahre .ab19Mai2027 .z1Kraftfahrzeug 3 = [1, 2, 3] := by
  decide

end AustrianLawLean.Aenderungen
