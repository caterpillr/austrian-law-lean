import AustrianLawLean.ABGB.Erbrecht
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Erbunwürdigkeit, Enterbung und grober Undank (§§ 539–542, 770–773, 948–949 ABGB; § 166 StGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026.
* ABGB §§ 539 (`NOR40172824`), 540 (`NOR40172825`), 541 (`NOR40172826`), 542 (`NOR40172827`):
  Gründe für die Erbunwürdigkeit und Eintrittsrecht der Nachkommen
* ABGB §§ 770 (`NOR40172983`), 771 (`NOR40172984`), 772 (`NOR40172985`), 773 (`NOR40172986`):
  Enterbungsgründe, Enterbung in guter Absicht, Form/Ursächlichkeit, Widerruf und Verzeihung
* ABGB §§ 948 (`NOR12018674`), 949 (`NOR12018675`): Widerruf einer Schenkung wegen groben Undanks
* StGB § 166 (`NOR40177266`): Begehung im Familienkreis (wichtig für die 1-Jahres-Schwelle des
  § 539 ABGB nach OGH RS0134679)

Zitate (gekürzt, vollständiger Wortlaut im RIS):
* **ABGB § 539:** „Wer gegen den Verstorbenen oder die Verlassenschaft eine gerichtlich strafbare
  Handlung begangen hat, die nur vorsätzlich begangen werden kann und mit mehr als einjähriger
  Freiheitsstrafe bedroht ist, ist erbunwürdig, sofern der Verstorbene nicht zu erkennen gegeben
  hat, dass er ihm verziehen hat.“
* **ABGB § 540:** „Wer absichtlich die Verwirklichung des wahren letzten Willens des Verstorbenen
  vereitelt oder zu vereiteln versucht hat […] ist erbunwürdig, sofern der Verstorbene nicht zu
  erkennen gegeben hat, dass er ihm verziehen hat.“
* **ABGB § 541:** Wer (Z 1) gegen Ehegatte, EP, Lebensgefährte oder Verwandte in gerader Linie des
  Verstorbenen eine nur vorsätzlich begehbare Straftat (> 1 Jahr) begeht, (Z 2) dem Verstorbenen in
  verwerflicher Weise schweres seelisches Leid zufügt oder (Z 3) Eltern-Kind-Pflichten gröblich
  vernachlässigt, „ist erbunwürdig, wenn der Verstorbene aufgrund seiner Testierunfähigkeit, aus
  Unkenntnis oder aus sonstigen Gründen nicht in der Lage war, ihn zu enterben, und er auch nicht zu
  erkennen gegeben hat, dass er ihm verziehen hat.“
* **ABGB § 542:** „Bei gesetzlicher Erbfolge treten die Nachkommen der erbunwürdigen Person an deren
  Stelle, auch wenn diese den Verstorbenen überlebt hat.“
* **ABGB § 770:** Enterbungsgründe Z 1 (nur vorsätzliche Straftat > 1 Jahr gegen Verstorbenen), Z 2
  (gegen Ehegatte/EP/Lebensgefährte/Verwandte in gerader Linie/Geschwister samt deren Kindern und
  Partnern/Stiefkinder), Z 3 (Vereitelung des letzten Willens, § 540), Z 4 (schweres seelisches Leid
  in verwerflicher Weise), Z 5 (gröbliche Vernachlässigung familienrechtlicher Pflichten), Z 6
  (Verurteilung zu lebenslanger oder 20-jähriger Freiheitsstrafe wegen vorsätzlicher Straftaten).
* **ABGB § 771:** „Wenn auf Grund der Verschuldung oder des verschwenderischen Lebensstils eines
  Pflichtteilsberechtigten die Gefahr besteht, dass der ihm gebührende Pflichtteil ganz oder
  größtenteils seinen Kindern entgehen wird, kann ihm der Pflichtteil zugunsten seiner Kinder
  entzogen werden.“
* **ABGB § 772:** „(1) Die Enterbung kann ausdrücklich oder stillschweigend durch Übergehung in der
  letztwilligen Verfügung erfolgen. (2) Der Enterbungsgrund muss für die Enterbung durch den
  Verstorbenen ursächlich gewesen sein.“
* **ABGB § 773:** „(1) Die Enterbung kann widerrufen werden, und zwar ausdrücklich oder
  stillschweigend durch die nachträgliche letztwillige Bedenkung des vorher Enterbten oder durch den
  Widerruf der letztwilligen Verfügung, welche die Enterbung anordnet. (2) Konnte der Verstorbene die
  Enterbung auf Grund fehlender Testierfähigkeit nicht mehr widerrufen, so ist die Enterbung
  unwirksam, wenn der Verstorbene zu erkennen gegeben hat, dass er dem Enterbten verziehen hat.“
* **ABGB § 948:** „Wenn der Beschenkte sich gegen seinen Wohlthäter eines groben Undankes schuldig
  macht, kann die Schenkung widerrufen werden. Unter grobem Undanke wird eine Verletzung am Leibe,
  an Ehre, an Freyheit, oder am Vermögen verstanden, welche von der Art ist, daß gegen den Verletzer
  von Amts wegen, oder auf Verlangen des Verletzten nach dem Strafgesetze verfahren werden kann.“
* **ABGB § 949:** „Der Undank macht den Undankbaren für seine Person zum unredlichen Besitzer, und
  gibt selbst dem Erben des Verletzten, in so fern der letztere den Undank nicht verziehen hat, und
  noch etwas von dem Geschenke in Natur oder Werthe vorhanden ist, ein Recht zur Widerrufungsklage
  auch gegen den Erben des Verletzers.“
* **StGB § 166 Abs 1:** Vermögensdelikte (u. a. Sachbeschädigung, Diebstahl außer §§ 129 Abs 2 Z 2,
  131, Betrug) zum Nachteil von Ehegatte, EP, Verwandtem in gerader Linie, Bruder oder Schwester —
  oder eines anderen Angehörigen bei Hausgemeinschaft — sind mit höchstens 3 Monaten (bzw. 6 Monaten,
  wenn die Tat sonst ≥ 3 Jahre bedroht wäre) zu bestrafen; Vormund, Kurator und bestellter
  Sachwalter sind nicht begünstigt.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0134679** (`2Ob200/23k; 2Ob88/24s; 2Ob184/25k`, 20. Jänner 2026,
  `ECLI:AT:OGH0002:2024:RS0134679`, Norm: `ABGB §539`): Bei Begehung einer gerichtlich strafbaren
  Handlung gegen den Erblasser ist im Rahmen des § 539 ABGB die Privilegierung des **§ 166 StGB**
  zu beachten; bei Taten gegen die Verlassenschaft ist § 539 ABGB teleologisch dahin zu reduzieren,
  dass Erbunwürdigkeit nur eintritt, wenn auch die Tat gegen den Erblasser unter Beachtung des
  § 166 StGB dazu führen würde (`familiendiebstahl_166_keine_erbunwuerdigkeit_539`).
* **OGH RS0133137** (`2Ob100/19y; 2Ob174/20g`, 28. Jänner 2021, `ECLI:AT:OGH0002:2020:RS0133137`,
  Norm: `ABGB §539`): Ein **strafbefreiender Rücktritt vom Versuch** (§ 16 StGB) steht der Annahme
  von Erbunwürdigkeit im Sinn des § 539 ABGB entgegen (`strafbefreiender_ruecktritt_verhindert_539`).
* **OGH RS0012838** (`4Ob555/79`, 29. April 1980, `ECLI:AT:OGH0002:1980:RS0012838`, Norm:
  `ABGB §770`): Eine Enterbung ist in jedem Fall an die **Form einer letztwilligen Verfügung**
  gebunden (`ohne_testament_keine_enterbung`).
* **OGH RS0014984** (`6Ob182/64`, 4. November 1964, `ECLI:AT:OGH0002:1964:RS0014984`, Norm:
  `ABGB §770`): Die Erstattung einer **begründeten Strafanzeige** des Noterben gegen den Erblasser
  stellt keinen Enterbungsgrund dar (`begruendete_strafanzeige_kein_enterbungsgrund`).
* **OGH RS0079468** (`ECLI:AT:OGH0002:1953:RS0079468`), **OGH RS0079373**
  (`ECLI:AT:OGH0002:1975:RS0079373`) und **OGH RS0018970** (`ECLI:AT:OGH0002:1989:RS0018970`,
  Norm: `ABGB §948`): Grober Undank setzt eine strafrechtlich verfolgbare Tat voraus (eine
  strafgerichtliche Verurteilung ist nicht erforderlich; das Zivilgericht prüft sie als Vorfrage),
  muss aber schwer genug für die Entziehung des Geschenks sein und das Bewusstsein der Kränkung
  umfassen (`undank_braucht_kraenkungsbewusstsein`).

## Befunde

* **Grober Undank gehört ins Schenkungsrecht (§ 948 ABGB), nicht direkt ins Erbrecht:**
  Ein bloßer Undank ohne strafbare Handlung rechtfertigt weder Schenkungswiderruf noch Enterbung.
  Und selbst ein wirklicher grober Undank nach § 948 ABGB (z. B. einfache Körperverletzung § 83
  Abs 1 StGB oder Familiendiebstahl nach § 166 StGB) begründet noch keine Erbunwürdigkeit nach
  § 539 ABGB, weil dort eine Handlung vorausgesetzt wird, „die nur vorsätzlich begangen werden
  kann und mit mehr als einjähriger Freiheitsstrafe bedroht ist“!
* **Die §-166-StGB-Überraschung im Erbrecht (`familiendiebstahl_166_keine_erbunwuerdigkeit_539`):**
  Stiehlt ein Sohn seiner Mutter 10 000 € (sonst schwerer Diebstahl § 128 Abs 1 Z 5: bis 3 Jahre),
  drückt § 166 Abs 1 StGB die Strafdrohung für Verwandte in gerader Linie auf höchstens **6 Monate** —
  damit entfällt nach OGH RS0134679 die Erbunwürdigkeit nach § 539 ABGB! Eine frühere Schenkung
  bleibt dagegen nach §§ 948, 949 ABGB wegen groben Undanks widerrufbar. Erst bei einem von § 166
  ausgenommenen Delikt (etwa Diebstahl mit Waffe nach § 129 Abs 2 Z 2) greift § 539 ABGB.
* **Asymmetrie der Verzeihung (`verzeihung_heilt_erbunwuerdigkeit_immer`,
  `verzeihung_enterbung_testierfaehig_vs_unfaehig`):** Bei Erbunwürdigkeit (§§ 539–541 ABGB) heilt
  jede zu erkennen gegebene Verzeihung sofort. Bei einer testamentarischen Enterbung (§ 773 ABGB)
  hebt eine bloße Verzeihung die Enterbung dagegen **nur** auf, wenn der Verstorbene sie wegen
  **fehlender Testierfähigkeit** nicht mehr widerrufen konnte (§ 773 Abs 2); war er noch
  testierfähig, bleibt sie ohne Widerruf nach Abs 1 wirksam!
* **Enkel haften nicht für die Erbunwürdigkeit des Vaters (§ 542 ABGB,
  `erbunwuerdigkeit_leitet_auf_enkel_um`, `enkel_treten_bei_erbunwuerdigkeit_ein`):** Über
  `stammNachErbunwuerdigkeit` ist `pruefeErbunwuerdigkeit` direkt mit `gesetzlicheErbfolge`
  verbunden: Wird ein lebender Sohn erbunwürdig, treten seine Kinder kraft § 542 ABGB
  (`.erbunwuerdigLebend`) an seine Stelle, während er selbst nichts erhält.

## Nicht modelliert

* Verjährung der Schenkungswiderrufsklage (3 Jahre ab Kenntnis des Undanks, § 1487 ABGB, OGH
  RS0018928) und Rückabwicklungsdetails bei bebauten Liegenschaften (OGH RS0011108).
* Unterscheidung zwischen gesetzlichem und bestelltem Erwachsenenvertreter in § 166 Abs 1 Satz 2
  StGB (OGH RS0135387: gesetzlicher Erwachsenenvertreter bleibt privilegiert) als eigener Typ —
  im Modell als Parameter `istBestellterKuratorOderSachwalter` geführt.
* Unbestimmte Wertungen wie „schweres seelisches Leid in verwerflicher Weise“ (§ 541 Z 2, § 770 Z 4),
  „gröbliche Vernachlässigung familienrechtlicher Pflichten“ (§ 541 Z 3, § 770 Z 5) oder
  „hinreichende Schwere für Geschenk-Entziehung“ (OGH RS0079468) — alle ehrlich als Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Erbunwuerdigkeit

open StGB.AllgemeinerTeil StGB.Delikte ABGB.Erbrecht

/-! ## § 166 Abs 1 StGB: Privilegierung bei Begehung im Familienkreis -/

/-- Angehörigenverhältnis im Sinn des § 166 Abs 1 StGB (`NOR40177266`). -/
inductive FamilienkreisBeziehung where
  /-- Ehegatte, eingetragener Partner, Verwandter in gerader Linie (Kind, Elternteil, Enkel),
      Bruder oder Schwester: nach Wortlaut des § 166 Abs 1 auch *ohne* Hausgemeinschaft begünstigt. -/
  | naherAngehoeriger
  /-- Anderer Angehöriger (z. B. Neffe, Onkel, Cousin): nur bei Hausgemeinschaft begünstigt. -/
  | andererAngehoeriger (inHausgemeinschaft : Bool)
  /-- Kein Angehöriger im Sinn des § 166 StGB. -/
  | keinAngehoeriger
  deriving DecidableEq, Repr

/-- Strafdrohung unter Berücksichtigung der Familienprivilegierung des § 166 Abs 1 StGB
    (`NOR40177266`):
    * Greift bei privilegierten Vermögensdelikten (u. a. §§ 125–128, 129 Abs 1 & Abs 2 Z 1,
      §§ 146–147; *nicht* bei § 129 Abs 2 Z 2 Waffendiebstahl, § 131 räuberischem Diebstahl,
      Raub § 142 oder Körperverletzungsdelikten §§ 83 ff), wenn `beziehung` begünstigt ist und der
      Täter kein bestellter Vormund, Kurator oder Sachwalter (§ 166 Abs 1 Satz 2) ist.
    * Rechtsfolge: Höchststrafe sinkt auf 6 Monate (wenn Basisdrohung ≥ 3 Jahre = 36 Monate),
      sonst auf 3 Monate. -/
def strafrahmenImFamilienkreis166 (basis : Strafdrohung)
    (von166ErfasstesVermoegensdelikt : Bool)
    (beziehung : FamilienkreisBeziehung)
    (istBestellterVormundKuratorSachwalter : Bool) : Strafdrohung :=
  let begünstigt :=
    match beziehung with
    | .naherAngehoeriger => true
    | .andererAngehoeriger inHg => inHg
    | .keinAngehoeriger => false
  if von166ErfasstesVermoegensdelikt && begünstigt && !istBestellterVormundKuratorSachwalter then
    match basis with
    | .freiheitsstrafeMonate _ maxM =>
      if 36 ≤ maxM then .freiheitsstrafeMonate 0 6 else .freiheitsstrafeMonate 0 3
    | .lebenslang => .freiheitsstrafeMonate 0 6
    | s => s
  else
    basis

/-- Prüft die strafrechtliche Schwelle des § 539 und § 770 Z 1–2 ABGB:
    „eine gerichtlich strafbare Handlung […], die nur vorsätzlich begangen werden kann und mit mehr
    als einjähriger Freiheitsstrafe bedroht ist“ (> 12 Monate), unter Beachtung von OGH RS0133137
    (kein strafbefreiender Rücktritt vom Versuch nach § 16 StGB) und OGH RS0134679 (Strafdrohung
    nach § 166 StGB). -/
def erfuelltStraftatSchwelle539 (nurVorsaetzlich : Bool)
    (versuch : VersuchsErgebnis) (effektiveStrafdrohung : Strafdrohung) : Bool :=
  let strafbar :=
    match versuch with
    | .strafbarVollendet => true
    | .strafbarVersuch => true
    | _ => false
  let mehrAlsEinJahr :=
    match effektiveStrafdrohung with
    | .lebenslang => true
    | .freiheitsstrafeMonate _ maxM => 12 < maxM
    | _ => false
  nurVorsaetzlich && strafbar && mehrAlsEinJahr

/-! ## Erbunwürdigkeit (§§ 539–542 ABGB, OGH RS0134679, RS0133137) -/

/-- Sachverhalt zur Prüfung der Erbunwürdigkeit (§§ 539–541 ABGB). -/
structure ErbunwuerdigkeitSachverhalt where
  /-- § 539: Liegt eine Straftat gegen den Verstorbenen oder die Verlassenschaft vor? -/
  tatGegenVerstorbenenOderNachlass : Bool
  /-- § 541 Z 1: Liegt eine Straftat gegen Ehegatte/EP/Lebensgefährte oder Verwandte in gerader
      Linie des Verstorbenen vor? -/
  tatGegenNahenAngehoerigen541 : Bool
  /-- Kann das Delikt *nur vorsätzlich* begangen werden (§ 539, § 541 Z 1)? -/
  deliktNurVorsaetzlich : Bool
  /-- Versuchsergebnis nach `StGB.AllgemeinerTeil.pruefeVersuch` (OGH RS0133137: `.straflosRuecktritt`
      schließt § 539 aus!). -/
  versuch : VersuchsErgebnis
  /-- Effektive Strafdrohung (nach OGH RS0134679 bereits unter Beachtung des § 166 StGB!). -/
  effektiveStrafdrohung : Strafdrohung
  /-- § 540: Absichtliche (auch versuchte) Vereitelung des wahren letzten Willens? -/
  vereitelungLetzterWille540 : Bool
  /-- § 541 Z 2: Schweres seelisches Leid in verwerflicher Weise zugefügt? -/
  schweresSeelischesLeid541 : Bool
  /-- § 541 Z 3: Pflichten aus dem Eltern-Kind-Rechtsverhältnis gröblich vernachlässigt? -/
  groeblichePflichtverletzungElternKind541 : Bool
  /-- § 541: War der Verstorbene (wegen Testierunfähigkeit, Unkenntnis o. ä.) *nicht* in der Lage,
      den Täter zu enterben? -/
  verstorbenerKonnteNichtEnterben541 : Bool
  /-- §§ 539–541: Hat der Verstorbene zu erkennen gegeben, dass er verziehen hat? -/
  verziehen : Bool
  deriving DecidableEq, Repr

/-- Ehrliches Ergebnis der Erbunwürdigkeitsprüfung (§§ 539–541 ABGB). -/
inductive ErbunwuerdigkeitErgebnis where
  | nichtErbunwuerdig
  | geheiltDurchVerzeihung
  /-- § 541: Relativer Grund läge vor, aber der Verstorbene hätte selbst enterben können. -/
  | nichtErbunwuerdigWeilEnterbungMoeglich541
  | erbunwuerdig539
  | erbunwuerdig540
  | erbunwuerdig541
  deriving DecidableEq, Repr

/-- Prüfung der gesetzlichen Erbunwürdigkeit nach §§ 539, 540, 541 ABGB (samt OGH RS0134679 und
    OGH RS0133137). -/
def pruefeErbunwuerdigkeit (s : ErbunwuerdigkeitSachverhalt) : ErbunwuerdigkeitErgebnis :=
  let schwelle := erfuelltStraftatSchwelle539 s.deliktNurVorsaetzlich s.versuch s.effektiveStrafdrohung
  let grund539 := s.tatGegenVerstorbenenOderNachlass && schwelle
  let grund540 := s.vereitelungLetzterWille540
  let grund541 :=
    (s.tatGegenNahenAngehoerigen541 && schwelle) ||
    s.schweresSeelischesLeid541 ||
    s.groeblichePflichtverletzungElternKind541
  if grund539 then
    if s.verziehen then .geheiltDurchVerzeihung else .erbunwuerdig539
  else if grund540 then
    if s.verziehen then .geheiltDurchVerzeihung else .erbunwuerdig540
  else if grund541 then
    if s.verziehen then .geheiltDurchVerzeihung
    else if s.verstorbenerKonnteNichtEnterben541 then .erbunwuerdig541
    else .nichtErbunwuerdigWeilEnterbungMoeglich541
  else
    .nichtErbunwuerdig

/-- Ist die Person im Ergebnis erbunwürdig? -/
def istErbunwuerdig : ErbunwuerdigkeitErgebnis → Bool
  | .erbunwuerdig539 => true
  | .erbunwuerdig540 => true
  | .erbunwuerdig541 => true
  | _ => false

/-- Wendet das Ergebnis von `pruefeErbunwuerdigkeit` (§§ 539–541 ABGB) nach § 542 ABGB auf den
    Stamm einer lebenden Person `id` mit Nachkommen `kinder` an: Ist sie erbunwürdig, entsteht
    `.erbunwuerdigLebend id kinder` (sodass ihre Nachkommen eintreten); andernfalls bleibt sie
    selbst als `.lebend id` Erbe. -/
def stammNachErbunwuerdigkeit (id : Nat) (kinder : List Stamm)
    (s : ErbunwuerdigkeitSachverhalt) : Stamm :=
  if istErbunwuerdig (pruefeErbunwuerdigkeit s) then
    .erbunwuerdigLebend id kinder
  else
    .lebend id

/-- Allgemeiner Satz zu § 542 ABGB: Sobald `pruefeErbunwuerdigkeit s` Erbunwürdigkeit ergibt,
    verteilt `verteileStamm` den Stamm der lebenden Person `id` exakt so wie bei einem
    vorverstorbenen Elternteil an ihre Nachkommen `kinder`. -/
theorem erbunwuerdigkeit_leitet_auf_enkel_um (anteil : Quote) (id : Nat) (kinder : List Stamm)
    (s : ErbunwuerdigkeitSachverhalt) (he : istErbunwuerdig (pruefeErbunwuerdigkeit s) = true) :
    verteileStamm anteil (stammNachErbunwuerdigkeit id kinder s) =
    verteileStamm anteil (.vorverstorben kinder) := by
  simp [stammNachErbunwuerdigkeit, he, stamm_erbunwuerdig_wie_vorverstorben]

/-! ## Enterbung / Pflichtteilsentziehung (§§ 770–773 ABGB, OGH RS0012838, RS0014984) -/

/-- Konkreter Enterbungsgrund nach § 770 Z 1–6 oder § 771 ABGB. -/
inductive Enterbungsgrund where
  /-- Kein gesetzlicher Enterbungsgrund (auch bloßer „Undank“ ohne Tatbestand). -/
  | keiner
  /-- OGH RS0014984 (`6Ob182/64`): Erstattung einer *begründeten* Strafanzeige gegen den Erblasser
      stellt keinen Enterbungsgrund dar. -/
  | begruendeteStrafanzeige
  /-- § 770 Z 1 oder Z 2: nur vorsätzliche Straftat > 1 Jahr gegen Verstorbenen oder geschützten
      Angehörigenkreis. -/
  | straftat770Z1oder2 (nurVorsaetzlich : Bool) (versuch : VersuchsErgebnis) (strafdrohung : Strafdrohung)
  /-- § 770 Z 3: absichtliche (auch versuchte) Vereitelung des letzten Willens (§ 540). -/
  | vereitelungLetzterWille770Z3
  /-- § 770 Z 4: Zufügung schweren seelischen Leids in verwerflicher Weise. -/
  | schweresSeelischesLeid770Z4
  /-- § 770 Z 5: gröbliche Vernachlässigung familienrechtlicher Pflichten. -/
  | groeblichePflichtverletzung770Z5
  /-- § 770 Z 6: Verurteilung zu lebenslanger oder 20-jähriger Freiheitsstrafe wegen Vorsatztaten. -/
  | verurteilung20JahreOderLebenslang770Z6
  /-- § 771: Enterbung in guter Absicht wegen Verschuldung/Verschwendung zugunsten der Kinder. -/
  | guteAbsicht771 (hatKinder : Bool) (gefahrFuerPflichtteil : Bool)
  deriving DecidableEq, Repr

/-- Vollständiger Sachverhalt einer testamentarischen Enterbung (§§ 770–773 ABGB). -/
structure EnterbungsSachverhalt where
  grund : Enterbungsgrund
  /-- OGH RS0012838 (`4Ob555/79`) und § 772 Abs 1: Liegt eine formgültige letztwillige Verfügung
      (ausdrücklich oder stillschweigend durch Übergehung) vor? -/
  letztwilligeVerfuegungFormgueltig : Bool
  /-- § 772 Abs 2: War der Enterbungsgrund für die Enterbung ursächlich? -/
  grundUrsaechlich772Abs2 : Bool
  /-- § 773 Abs 1: Wurde die Enterbung ausdrücklich, durch Widerruf des Testaments oder durch
      nachträgliche letztwillige Bedenkung widerrufen? -/
  widerrufen773Abs1 : Bool
  /-- § 773 Abs 2: Hat der Verstorbene zu erkennen gegeben, dass er dem Enterbten verziehen hat? -/
  verziehen : Bool
  /-- § 773 Abs 2: Konnte der Verstorbene die Enterbung wegen *fehlender Testierfähigkeit* nicht
      mehr widerrufen? -/
  widerrufUnmoeglichWegenTestierunfaehigkeit : Bool
  deriving DecidableEq, Repr

/-- Ehrliches Ergebnis der Enterbungsprüfung (§§ 770–773 ABGB). -/
inductive EnterbungsErgebnis where
  | keinEnterbungsgrund
  | formunwirksamOhneLetztwilligeVerfuegung
  | nichtUrsaechlich772Abs2
  | widerrufen773Abs1
  | unwirksamVerzeihungBeiTestierunfaehigkeit773Abs2
  | wirksamEnterbt770
  | wirksamEnterbtInGuterAbsicht771
  deriving DecidableEq, Repr

/-- Prüfung einer Enterbung nach §§ 770–773 ABGB samt OGH RS0012838 und OGH RS0014984. -/
def pruefeEnterbung (e : EnterbungsSachverhalt) : EnterbungsErgebnis :=
  let (hatGrund, istGuteAbsicht) :=
    match e.grund with
    | .keiner => (false, false)
    | .begruendeteStrafanzeige => (false, false)   -- OGH RS0014984
    | .straftat770Z1oder2 nv v st => (erfuelltStraftatSchwelle539 nv v st, false)
    | .vereitelungLetzterWille770Z3 => (true, false)
    | .schweresSeelischesLeid770Z4 => (true, false)
    | .groeblichePflichtverletzung770Z5 => (true, false)
    | .verurteilung20JahreOderLebenslang770Z6 => (true, false)
    | .guteAbsicht771 hk gf => (hk && gf, true)
  if !hatGrund then
    .keinEnterbungsgrund
  else if !e.letztwilligeVerfuegungFormgueltig then
    .formunwirksamOhneLetztwilligeVerfuegung       -- OGH RS0012838
  else if !e.grundUrsaechlich772Abs2 then
    .nichtUrsaechlich772Abs2                       -- § 772 Abs 2
  else if e.widerrufen773Abs1 then
    .widerrufen773Abs1                             -- § 773 Abs 1
  else if e.verziehen && e.widerrufUnmoeglichWegenTestierunfaehigkeit then
    .unwirksamVerzeihungBeiTestierunfaehigkeit773Abs2 -- § 773 Abs 2
  else if istGuteAbsicht then
    .wirksamEnterbtInGuterAbsicht771
  else
    .wirksamEnterbt770

/-! ## Schenkungswiderruf wegen groben Undanks (§§ 948, 949 ABGB, OGH RS0079468, RS0079373, RS0018970) -/

/-- Sachverhalt eines Schenkungswiderrufs wegen groben Undanks (§§ 948, 949 ABGB). -/
structure UndankSachverhalt where
  /-- § 948 Satz 2: Liegt eine Verletzung an Leib, Ehre, Freiheit oder Vermögen vor, gegen die
      von Amts wegen oder auf Verlangen des Verletzten nach dem Strafgesetz verfahren werden kann?
      (Nach OGH RS0079468 / RS0018970 ist keine tatsächliche strafgerichtliche Verurteilung nötig!) -/
  strafrechtlichVerfolgbareVerletzung948 : Bool
  /-- OGH RS0079468: Ist die Verfehlung schwer genug, um die Entziehung des Geschenks zu
      rechtfertigen (Einzelfallwertung als Parameter)? -/
  schwerGenugFuerEntziehung : Bool
  /-- OGH RS0079373: Hatte der Beschenkte das Bewusstsein, dem Schenker Kränkung zuzufügen? -/
  bewusstseinKraenkung : Bool
  /-- § 949: Hat der Schenker den Undank verziehen? -/
  verziehen : Bool
  /-- Lebt der Schenker noch (true) oder klagt sein Erbe nach § 949 ABGB (false)? -/
  schenkerLebtNoch : Bool
  /-- § 949: Ist vom Geschenk noch etwas in Natur oder im Wert vorhanden (für Erbenklage)? -/
  nochInNaturOderWertVorhanden949 : Bool
  deriving DecidableEq, Repr

/-- Ehrliches Ergebnis der Prüfung des Schenkungswiderrufs wegen groben Undanks (§§ 948, 949 ABGB). -/
inductive UndankWiderrufErgebnis where
  | keinGroberUndank
  | ausgeschlossenDurchVerzeihung
  | ausgeschlossenNichtsMehrVorhanden949
  | widerrufbarDurchSchenker948
  | widerrufbarDurchErben949
  deriving DecidableEq, Repr

/-- Prüfung des Schenkungswiderrufs wegen groben Undanks nach §§ 948, 949 ABGB (samt OGH RS0079468,
    RS0079373 und RS0018970). Beachte: Anders als § 539 und § 770 Z 1 ABGB verlangt § 948 **keine**
    mehr als einjährige Freiheitsstrafdrohung! -/
def pruefeSchenkungswiderrufUndank (u : UndankSachverhalt) : UndankWiderrufErgebnis :=
  if !(u.strafrechtlichVerfolgbareVerletzung948 && u.schwerGenugFuerEntziehung && u.bewusstseinKraenkung) then
    .keinGroberUndank
  else if u.verziehen then
    .ausgeschlossenDurchVerzeihung
  else if u.schenkerLebtNoch then
    .widerrufbarDurchSchenker948
  else if u.nochInNaturOderWertVorhanden949 then
    .widerrufbarDurchErben949
  else
    .ausgeschlossenNichtsMehrVorhanden949

/-! ## Hauptsätze und Rechtsprechungssätze -/

/-- Rechtsprechungssatz (OGH RS0133137, `2Ob100/19y; 2Ob174/20g`, `ECLI:AT:OGH0002:2020:RS0133137`):
    Ein strafbefreiender Rücktritt vom Versuch (§ 16 StGB, `pruefeVersuch = .straflosRuecktritt`)
    schließt die strafrechtliche Schwelle des § 539 ABGB und damit Erbunwürdigkeit wegen einer
    Straftat nach § 539 ABGB ausnahmslos aus. -/
theorem strafbefreiender_ruecktritt_verhindert_539 (s : ErbunwuerdigkeitSachverhalt)
    (hr : s.versuch = .straflosRuecktritt) :
    pruefeErbunwuerdigkeit s ≠ .erbunwuerdig539 := by
  simp [pruefeErbunwuerdigkeit, erfuelltStraftatSchwelle539, hr]
  split
  · split <;> decide
  · split
    · split
      · decide
      · split <;> decide
    · decide

/-- Rechtsprechungssatz (OGH RS0134679, `2Ob200/23k; 2Ob88/24s; 2Ob184/25k`,
    `ECLI:AT:OGH0002:2024:RS0134679`, iVm StGB § 128 Abs 1 Z 5, § 129 Abs 2 Z 2 und § 166 Abs 1):
    * Stiehlt ein Sohn seiner Mutter 10 000 € (ohne Waffe/Raub), sinkt die Strafdrohung wegen
      § 166 Abs 1 StGB von 3 Jahren auf 6 Monate → **keine** Erbunwürdigkeit nach § 539 ABGB,
      wohl aber möglicher **Schenkungswiderruf wegen groben Undanks** (§§ 948, 949 ABGB)!
    * Begeht derselbe Sohn hingegen einen Diebstahl mit Waffe (§ 129 Abs 2 Z 2 StGB, von § 166
      ausgenommen: 6 Monate bis 5 Jahre), greift **Erbunwürdigkeit nach § 539 ABGB**! -/
theorem familiendiebstahl_166_keine_erbunwuerdigkeit_539 :
    let rahmen10k := strafrahmenImFamilienkreis166 (.freiheitsstrafeMonate 0 36) true .naherAngehoeriger false
    let rahmenWaffe := strafrahmenImFamilienkreis166 (.freiheitsstrafeMonate 6 60) false .naherAngehoeriger false
    let basis : ErbunwuerdigkeitSachverhalt :=
      { tatGegenVerstorbenenOderNachlass := true,
        tatGegenNahenAngehoerigen541 := false,
        deliktNurVorsaetzlich := true,
        versuch := .strafbarVollendet,
        effektiveStrafdrohung := rahmen10k,
        vereitelungLetzterWille540 := false,
        schweresSeelischesLeid541 := false,
        groeblichePflichtverletzungElternKind541 := false,
        verstorbenerKonnteNichtEnterben541 := false,
        verziehen := false }
    let undank : UndankSachverhalt :=
      { strafrechtlichVerfolgbareVerletzung948 := true,
        schwerGenugFuerEntziehung := true,
        bewusstseinKraenkung := true,
        verziehen := false,
        schenkerLebtNoch := false,
        nochInNaturOderWertVorhanden949 := true }
    rahmen10k = .freiheitsstrafeMonate 0 6 ∧
    pruefeErbunwuerdigkeit basis = .nichtErbunwuerdig ∧
    pruefeErbunwuerdigkeit { basis with effektiveStrafdrohung := rahmenWaffe } = .erbunwuerdig539 ∧
    pruefeSchenkungswiderrufUndank undank = .widerrufbarDurchErben949 := by
  decide

/-- Befund (Asymmetrie der Verzeihung — §§ 539–541 vs. § 773 Abs 1 und 2 ABGB):
    * Bei gesetzlicher **Erbunwürdigkeit** (§§ 539–541) macht eine zu erkennen gegebene Verzeihung
      die Erbunwürdigkeit **immer** unwirksam (`istErbunwuerdig = false`), unabhängig von der
      Testierfähigkeit.
    * Bei einer testamentarischen **Enterbung** (§ 773) macht eine bloße formlose Verzeihung ohne
      Widerruf die Enterbung **nur** unwirksam, wenn der Verstorbene wegen fehlender
      Testierfähigkeit nicht mehr widerrufen konnte (§ 773 Abs 2); war er noch testierfähig, bleibt
      die Enterbung wirksam! -/
theorem verzeihung_heilt_erbunwuerdigkeit_immer (s : ErbunwuerdigkeitSachverhalt)
    (hv : s.verziehen = true) :
    istErbunwuerdig (pruefeErbunwuerdigkeit s) = false := by
  unfold pruefeErbunwuerdigkeit
  simp only [hv, ite_true]
  split
  · rfl
  · split
    · rfl
    · split <;> rfl

/-- Befund zu § 773 Abs 1 vs. Abs 2 ABGB (Gegenprobe zur Verzeihung bei testamentarischer Enterbung):
    Bleibt der Erblasser testierfähig und widerruft das Testament nicht, bleibt die wirksame
    Enterbung trotz mündlicher Verzeihung aufrecht; bei Testierunfähigkeit hebt die Verzeihung sie
    dagegen auf. -/
theorem verzeihung_enterbung_testierfaehig_vs_unfaehig :
    let e : EnterbungsSachverhalt :=
      { grund := .schweresSeelischesLeid770Z4,
        letztwilligeVerfuegungFormgueltig := true,
        grundUrsaechlich772Abs2 := true,
        widerrufen773Abs1 := false,
        verziehen := true,
        widerrufUnmoeglichWegenTestierunfaehigkeit := false }
    pruefeEnterbung e = .wirksamEnterbt770 ∧
    pruefeEnterbung { e with widerrufUnmoeglichWegenTestierunfaehigkeit := true } =
      .unwirksamVerzeihungBeiTestierunfaehigkeit773Abs2 := by
  decide

/-- Rechtsprechungssatz (OGH RS0012838, `4Ob555/79`, `ECLI:AT:OGH0002:1980:RS0012838`):
    Ohne formgültige letztwillige Verfügung ist eine Enterbung niemals wirksam. -/
theorem ohne_testament_keine_enterbung (e : EnterbungsSachverhalt)
    (hf : e.letztwilligeVerfuegungFormgueltig = false) :
    pruefeEnterbung e ≠ .wirksamEnterbt770 ∧
    pruefeEnterbung e ≠ .wirksamEnterbtInGuterAbsicht771 := by
  unfold pruefeEnterbung
  simp only [hf, Bool.not_false, ite_true]
  split <;> exact ⟨by split <;> decide, by split <;> decide⟩

/-- Modellierung von OGH RS0014984 (`6Ob182/64`, `ECLI:AT:OGH0002:1964:RS0014984`):
    Die Erstattung einer begründeten Strafanzeige gegen den Erblasser stellt keinen Enterbungsgrund
    dar (im Modell unmittelbar über den eigenen Konstruktor `.begruendeteStrafanzeige` festgehalten). -/
theorem begruendete_strafanzeige_kein_enterbungsgrund (e : EnterbungsSachverhalt)
    (hg : e.grund = .begruendeteStrafanzeige) :
    pruefeEnterbung e = .keinEnterbungsgrund := by
  simp [pruefeEnterbung, hg]

/-- Rechtsprechungssatz (OGH RS0079373, `ECLI:AT:OGH0002:1975:RS0079373`):
    Fehlt dem Beschenkten das Bewusstsein, dem Schenker Kränkung zuzufügen, liegt kein grober
    Undank im Sinn des § 948 ABGB vor. -/
theorem undank_braucht_kraenkungsbewusstsein (u : UndankSachverhalt)
    (hk : u.bewusstseinKraenkung = false) :
    pruefeSchenkungswiderrufUndank u = .keinGroberUndank := by
  simp [pruefeSchenkungswiderrufUndank, hk]

/-- Befund (StGB § 83 Abs 1 vs. § 84 Abs 4 im Zusammenspiel mit ABGB § 539 und § 948):
    * Eine einfache vorsätzliche Körperverletzung am Erblasser (§ 83 Abs 1: bis 1 Jahr = 12 Monate)
      überschreitet *nicht* die Schwelle „mit mehr als einjähriger Freiheitsstrafe bedroht ist“
      (> 12 Monate) des § 539 ABGB — wohl aber kann sie groben Undank nach § 948 ABGB begründen!
    * Eine schwere vorsätzliche Körperverletzung (§ 84 Abs 4: 6 Monate bis 5 Jahre) überschreitet
      die Schwelle und begründet sowohl Erbunwürdigkeit (§ 539) als auch Enterbung (§ 770 Z 1).
      Hinweis zur Auslegung: `deliktNurVorsaetzlich := true` beruht darauf, dass § 84 Abs 4 ein
      vorsätzliches Grunddelikt (§ 83 Abs 1: Verletzungsvorsatz) voraussetzt und kein bloßes
      Fahrlässigkeitsdelikt (§ 88) ist, auch wenn für die schwere Folge nach § 7 Abs 2 StGB
      Fahrlässigkeit genügt. -/
theorem einfache_vs_schwere_kv_erbunwuerdigkeit :
    let kvEinfach : Koerperverletzung :=
      { schuld := .verletzungsvorsatz, gesundheitsschaedigungTage := 10, anSichSchwer := false,
        geschuetzteBerufsgruppe := false, beamterZeugeSachverstaendiger := false,
        qualifikation84Abs5 := false, opferAngehoeriger := false,
        taeterGesundheitsberuf := false, groessereZahlMenschen := false }
    let kvSchwer := { kvEinfach with gesundheitsschaedigungTage := 30 }
    erfuelltStraftatSchwelle539 true .strafbarVollendet (strafrahmenKv kvEinfach) = false ∧
    erfuelltStraftatSchwelle539 true .strafbarVollendet (strafrahmenKv kvSchwer) = true := by
  decide

/-- Konkreter Satz zu § 542 ABGB (echte Verbindung von `pruefeErbunwuerdigkeit` und
    `gesetzlicheErbfolge` über `stammNachErbunwuerdigkeit`):
    * Bei schwerer vorsätzlicher Körperverletzung (§ 84 Abs 4) wird der lebende Sohn (id = 2)
      erbunwürdig → er selbst erhält `0`, seine beiden Kinder (id = 20, 21) treten an seine Stelle
      und erhalten je `1/4`, seine Schwester (id = 1) erhält `1/2`.
    * Bei bloß einfacher Körperverletzung (§ 83 Abs 1) tritt keine Erbunwürdigkeit ein → der Sohn
      erbt selbst `1/2`, seine Kinder erhalten `0`. -/
theorem enkel_treten_bei_erbunwuerdigkeit_ein :
    let euBasis : ErbunwuerdigkeitSachverhalt :=
      { tatGegenVerstorbenenOderNachlass := true, tatGegenNahenAngehoerigen541 := false,
        deliktNurVorsaetzlich := true, versuch := .strafbarVollendet,
        effektiveStrafdrohung := .freiheitsstrafeMonate 0 12,
        vereitelungLetzterWille540 := false, schweresSeelischesLeid541 := false,
        groeblichePflichtverletzungElternKind541 := false,
        verstorbenerKonnteNichtEnterben541 := false, verziehen := false }
    let euSchwer := { euBasis with effektiveStrafdrohung := .freiheitsstrafeMonate 6 60 }
    let fall (s : ErbunwuerdigkeitSachverhalt) : Erbfall :=
      { ehegatte := none,
        ersteLinie := [.lebend 1, stammNachErbunwuerdigkeit 2 [.lebend 20, .lebend 21] s],
        zweiteLinie := leereZweiteLinie,
        dritteLinie := leereDritteLinie,
        vierteLinie := leereVierteLinie,
        lebensgefaehrte := none }
    let vSchwer := gesetzlicheErbfolge (fall euSchwer)
    let vLeicht := gesetzlicheErbfolge (fall euBasis)
    (erbquoteVon (.verwandter 1) vSchwer).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 2) vSchwer).gleich Quote.null ∧
    (erbquoteVon (.verwandter 20) vSchwer).gleich Quote.viertel ∧
    (erbquoteVon (.verwandter 21) vSchwer).gleich Quote.viertel ∧
    (erbquoteVon (.verwandter 2) vLeicht).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 20) vLeicht).gleich Quote.null := by
  decide

end AustrianLawLean.ABGB.Erbunwuerdigkeit
