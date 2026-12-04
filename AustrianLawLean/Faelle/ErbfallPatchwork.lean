import AustrianLawLean.ABGB.Erbrecht
import AustrianLawLean.ABGB.Testierfaehigkeit

/-!
# Fall 1.2: Patchwork-Nachlass, Pflichtteilsminderung und der kinderlose Onkel

## Sachverhalt

Der Unternehmer Martin hinterlässt eine Verlassenschaft von **360 000 Euro** (`36 000 000` Cent).
Seine Familie ist eine klassische Patchwork-Konstellation:

* seine Ehefrau **Klara** (aufrechte Ehe, lebt in der Ehewohnung),
* die **16-jährige Tochter Lena** aus zweiter Ehe mit Klara,
* die beiden Enkel **Emil und Mia**, Kinder seines vorverstorbenen Sohnes aus erster Ehe,
* den 40-jährigen Sohn **Paul** aus erster Ehe, zu dem seit **22 Jahren bis zu Martins Tod** kein
  familiäres Naheverhältnis bestand (beiderseits bloße Passivität ohne grundloses Meiden oder
  Anlassgeben).

Martin möchte testamentarisch alles Klara hinterlassen und Pauls Pflichtteil mindern. Daneben
stellen sich in derselben Familie zwei klassische Vergleichsfragen:

1. **Martins kinderloser Onkel Anton** stirbt und hinterlässt seine Ehefrau, seine lebende Mutter,
   einen vorverstorbenen Vater und zwei Geschwister.
2. **Tante Berta** (unverheiratet, kinderlos, keine Verwandten in der 1. bis 4. Linie) lebt seit
   fünf Jahren im gemeinsamen Haushalt mit ihrem Lebensgefährten.

## Was der Fall zeigt

Der Fall verknüpft die gesetzliche Erbfolge und das Pflichtteilsrecht (`ABGB/Erbrecht.lean`:
§§ 730–750, 756–760, 776 ABGB samt fünf OGH-Rechtssätzen) mit der Testierfähigkeit Minderjähriger
(`ABGB/Testierfaehigkeit.lean`: §§ 566, 569 ABGB) und rechnet jeden Erb- und Pflichtteil exakt in
Brüchen (`Quote`) und Cent durch.

## Verwendete Normen

* ABGB §§ 730 (`NOR40172956`), 731 (`NOR40172957`), 732 (`NOR40172958`), 733 (`NOR40172959`),
  734 (`NOR40172960`), 735 (`NOR40172961`), 736 (`NOR40172962`), 744 (`NOR40173040`),
  745 (`NOR40173041`), 746 (`NOR40173042`), 748 (`NOR40173044`), 757 (`NOR40172970`),
  758 (`NOR40193076`), 759 (`NOR40172972`), 760 (`NOR40172973`), 776 (`NOR40172990`)
* ABGB §§ 566 (`NOR40172845`), 569 (`NOR40279765`)
* OGH RS0134927 (`ECLI:AT:OGH0002:2024:RS0134927`), RS0133874 (`ECLI:AT:OGH0002:2021:RS0133874`),
  RS0142811 (`ECLI:AT:OGH0002:2026:RS0142811`), RS0134105 (`ECLI:AT:OGH0002:2022:RS0134105`),
  RS0134583 (`ECLI:AT:OGH0002:2023:RS0134583`)

## Nicht modelliert

* Schenkungsanrechnung (§§ 781–791 ABGB), Pflichtteilsstundung (§§ 766–768 ABGB), konkrete
  anteilige Erhöhung übriger Pflichtteilsberechtigter um eine nach § 776 geminderte Hälfte
  (§ 760 Abs 2 ABGB) sowie das Pflegevermächtnis (§ 677 ABGB).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.ErbfallPatchwork

open ABGB.Erbrecht

/-- Nachlasswert in Cent: 360 000 Euro. -/
def nachlassCent : Nat := 36000000

/-- Personen-IDs für Martins Patchwork-Familie:
    `1` = Lena (16), `2` = Emil (Enkel), `3` = Mia (Enkelin), `4` = Paul (40). -/
def martinErbfall (klaraWiederverehelicht : Bool := false) : Erbfall :=
  { ehegatte := some ⟨true, false, false, klaraWiederverehelicht⟩,
    ersteLinie := [.lebend 1, .vorverstorben [.lebend 2, .lebend 3], .lebend 4],
    zweiteLinie := leereZweiteLinie,
    dritteLinie := leereDritteLinie,
    vierteLinie := leereVierteLinie,
    lebensgefaehrte := none }

/-- Teil 1 (Gesetzliche Erbfolge & Stammeserbrecht, §§ 732–734, 744 ABGB):
    **Frage:** Wie teilen sich Martins 360 000 Euro ohne Testament auf Klara, Lena, Paul und die
    beiden Enkel Emil und Mia auf?
    **Antwort:** Klara erhält `1/3` (**120 000 €**); die drei Kinderstämme teilen sich `2/3` zu
    gleichen Teilen (je `2/9` = **80 000 €**): Lena und Paul erhalten je **80 000 €**, die beiden
    Enkel Emil und Mia treten gemeinsam in den Stamm ihres vorverstorbenen Vaters ein und erhalten
    je `1/9` = **40 000 €** (§ 733, § 734 ABGB). Zusammen ergibt das exakt 100 %. -/
theorem martin_gesetzliche_erbfolge :
    let v := gesetzlicheErbfolge (martinErbfall)
    let qKlara := erbquoteVon .ehegatte v
    let qLena := erbquoteVon (.verwandter 1) v
    let qEmil := erbquoteVon (.verwandter 2) v
    let qMia := erbquoteVon (.verwandter 3) v
    let qPaul := erbquoteVon (.verwandter 4) v
    qKlara.gleich Quote.drittel ∧
    qLena.gleich ⟨2, 9, by omega⟩ ∧
    qEmil.gleich ⟨1, 9, by omega⟩ ∧
    qMia.gleich ⟨1, 9, by omega⟩ ∧
    qPaul.gleich ⟨2, 9, by omega⟩ ∧
    qKlara.centAnteil nachlassCent = 12000000 ∧
    qLena.centAnteil nachlassCent = 8000000 ∧
    qEmil.centAnteil nachlassCent = 4000000 ∧
    qPaul.centAnteil nachlassCent = 8000000 := by
  decide

/-- Teil 2 (Pflichtteilsminderung bei 22 Jahren Kontaktabbruch, § 776 ABGB + OGH RS0133874,
    RS0142811, RS0134105):
    **Frage:** Martin setzt Klara als Alleinerbin ein und mindert Pauls Pflichtteil wegen 22 Jahren
    beiderseitiger Funkstille bis zum Tod. Ist die Minderung zulässig — und was wäre, wenn sich
    beide ein Jahr vor dem Tod wieder angenähert hätten?
    **Antwort:** Ja, sofern die Einzelfallwertung das Fehlen eines familiären Naheverhältnisses
    bejaht (`naheverhaeltnisFehlteWertung = true`): Die nach OGH RS0133874 im Regelfall
    erforderliche Mindestdauer von 20 Jahren ist mit 22 Jahren bis zum Tod erreicht, und bloße
    beiderseitige Passivität ohne Anlassgeben ist nach OGH RS0134105 kein „Meiden“ iSd § 776 Abs 2.
    Pauls Pflichtteil halbiert sich dann von `1/9` (**40 000 €**) auf `1/18` (**20 000 €**). Hätte
    das Fehlen des Naheverhältnisses nicht bis zum Tod angedauert, wäre die Minderung nach OGH
    RS0142811 ausgeschlossen. -/
theorem paul_pflichtteilsminderung :
    let m : MinderungsLage :=
      { naheverhaeltnisFehlteWertung := true,
        zuKeinerZeitNaheverhaeltnis := false,
        jahreOhneNaheverhaeltnis := 22,
        ausnahmeKuerzererZeitraum := false,
        bisZumTodAngedauert := true,
        verstorbenerGrundlosGemieden := false,
        verstorbenerBerechtigterAnlass := false,
        letztwilligAngeordnet := true }
    let kinder := [KindPflichtteilsStatus.berechtigt, .berechtigt, .gemindert776]
    let ptLena := pflichtteilStamm true kinder .berechtigt
    let ptPaulGemindert := pflichtteilStamm true kinder .gemindert776
    pflichtteilsminderungZulaessig m = true ∧
    pflichtteilsminderungZulaessig { m with bisZumTodAngedauert := false } = false ∧
    pflichtteilsminderungZulaessig { m with naheverhaeltnisFehlteWertung := false } = false ∧
    ptLena.gleich ⟨1, 9, by omega⟩ ∧
    ptPaulGemindert.gleich ⟨1, 18, by omega⟩ ∧
    ptLena.centAnteil nachlassCent = 4000000 ∧
    ptPaulGemindert.centAnteil nachlassCent = 2000000 := by
  decide

/-- Teil 3 (Testierfähigkeit der 16-jährigen Lena, §§ 566, 569 ABGB):
    **Frage:** Kann die 16-jährige Lena über ihr Erbe von 80 000 Euro ein eigenhändiges Testament
    schreiben?
    **Antwort:** Nein. Als mündige Minderjährige (14–17 Jahre) kann Lena nach § 569 ABGB (in der
    Fassung ab 1. August 2026, `NOR40279765`) außerhalb eines Notfalls (§ 584) nur **mündlich vor
    einem Notar** testieren — ein eigenhändiges Privattestament ist unwirksam. -/
theorem lena_16_testierfaehigkeit :
    ABGB.Testierfaehigkeit.Testament.wirksam ⟨16, true, .eigenhaendig, false, false⟩ = false ∧
    ABGB.Testierfaehigkeit.Testament.wirksam ⟨16, true, .muendlichNotar, true, false⟩ = true := by
  decide

/-- Teil 4 (Klara heiratet zwei Jahre später neu — Vorausvermächtnis, § 745 Abs 1 ABGB,
    OGH RS0134927):
    **Frage:** Behält Klara das gesetzliche Vorausvermächtnis an der Ehewohnung (§ 745 Abs 1 ABGB),
    wenn sie wieder heiratet?
    **Antwort:** Nein. Nach OGH RS0134927 (`5Ob50/24z`) hat das Wohnrecht aus § 745 ABGB
    Unterhaltscharakter und **erlischt bei Wiederverehelichung** des überlebenden Ehepartners
    (§ 747 iVm § 94 ABGB analog). -/
theorem klara_wohnrecht_wiederverehelichung :
    pruefeVorausvermaechtnisWohnrecht (martinErbfall false) = .ehegatteUnbefristet ∧
    pruefeVorausvermaechtnisWohnrecht (martinErbfall true) = .keines := by
  decide

/-- Teil 5 (Kontrastfälle — Onkel Antons 5/6-Falle & Tante Bertas Lebensgefährte, §§ 744 Abs 1
    Satz 2, 745 Abs 2, 748, 757 ABGB):
    **Frage:** (a) Was erben die Geschwister von Onkel Anton (kinderlos, Ehefrau, lebende Mutter,
    vorverstorbener Vater)? (b) Was erbt Tante Bertas 5-jähriger Lebensgefährte ohne Testament —
    und hat er einen Pflichtteil, wenn sie jemand anderen einsetzt?
    **Antwort:** (a) Antons Geschwister erben **0 €**: Der Anteil des vorverstorbenen Vaters
    (`1/6`) fällt nach § 744 Abs 1 Satz 2 ABGB der Ehefrau zu (`5/6` = 300 000 €), die Mutter
    erhält `1/6` (60 000 €). (b) Bertas Lebensgefährte erbt mangels gesetzlicher Erben nach § 748
    Abs 1 ABGB zwar **alles** (`1`), hat aber bei anderslautendem Testament **keinen Pflichtteil**
    (§ 757 ABGB) und nur ein auf **1 Jahr befristetes** Wohnrecht (§ 745 Abs 2 ABGB). -/
theorem anton_fuenf_sechstel_und_berta_lebensgefaehrte :
    let anton : Erbfall :=
      { ehegatte := some ⟨true, false, false, false⟩,
        ersteLinie := [],
        zweiteLinie := ⟨.lebend 10, .vorverstorben [.lebend 11, .lebend 12]⟩,
        dritteLinie := leereDritteLinie,
        vierteLinie := leereVierteLinie,
        lebensgefaehrte := none }
    let berta : Erbfall :=
      { ehegatte := none,
        ersteLinie := [],
        zweiteLinie := leereZweiteLinie,
        dritteLinie := leereDritteLinie,
        vierteLinie := leereVierteLinie,
        lebensgefaehrte := some ⟨true, false⟩ }
    let vAnton := gesetzlicheErbfolge anton
    (erbquoteVon .ehegatte vAnton).centAnteil nachlassCent = 30000000 ∧
    (erbquoteVon (.verwandter 10) vAnton).centAnteil nachlassCent = 6000000 ∧
    (erbquoteVon (.verwandter 11) vAnton).centAnteil nachlassCent = 0 ∧
    (erbquoteVon .lebensgefaehrte (gesetzlicheErbfolge berta)).gleich Quote.eins ∧
    basisPflichtteile berta = [] ∧
    pruefeVorausvermaechtnisWohnrecht berta = .lebensgefaehrteBefristet12Monate := by
  decide

end AustrianLawLean.Faelle.ErbfallPatchwork
