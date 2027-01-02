import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Disziplinarrat, Disziplinaranwalt, Zuständigkeit (§§ 140 bis 149)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 140 (`NOR40258981`), § 141 (`NOR40190752`), § 142 (`NOR40023186`), § 143 (`NOR12142781`), § 144 (`NOR12142782`),
§ 145 (`NOR12142783`), § 146 (`NOR40150161`), § 147 (`NOR40150162`), § 148 (`NOR40150163`), § 149 (`NOR40258982`).

Wie die Disziplinarkommissionen besetzt sind, wer nicht mitwirken darf, welche Kommission zuständig ist und wann das Verfahren
übertragen wird.

Übergang (§ 253 Abs 1, Fassung BGBl I 195/2023): Die Bestellung der Vorsitzenden und ihrer Stellvertreter für die Funktionsperiode 2022 bis 2027 wurde mit
dem 1. Jänner 2024 aufgehoben; anhängige Verfahren führen die neu zusammengesetzten Kommissionen fort. Anlass war das
Erkenntnis des VfGH G237/2022.

Zitate:
* **§ 142** (Auszug): „… eine Freiheitsstrafe oder eine Geldstrafe von zumindest 360 Tagessätzen oder eine Geldstrafe von mehr
  als 36 340 Euro oder von einer Disziplinarbehörde eine Disziplinarstrafe verhängt worden ist, kann vor deren Tilgung nicht
  zum Mitglied einer Disziplinarkommission oder zum Disziplinaranwalt bestellt werden.“
* **§ 147 Abs 2 Satz 1:** „Der Beschuldigte und der Disziplinaranwalt müssen einen solchen Antrag spätestens zwei Wochen nach
  Zustellung des Einleitungsbeschlusses bei der zuständigen Disziplinarkommission einbringen.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 unter ‚ÄrzteG 1998 §N‘ bei VwGH und VfGH (§ 140: 4 und 3 Treffer, § 141: 10 und 0, § 145: 1 und 1,
§ 146: 1 und 0, § 147: 0 und 1, §§ 142 bis 144, 148, 149: keine); Justiz keiner. Die Treffer zu §§ 145 und 147 sind
Ro 2015/09/0002 (siehe `Disziplinarvergehen`) und G237/2022 (unten). Rechtssätze gelesen.
* **VfGH G237/2022 ua** (2023-03-06, `ECLI:AT:VFGH:2023:G237.2022`): Aufgehoben wurde die Bestellung der Vorsitzenden durch den
  Bundesminister in § 140 Abs 3 (Frist bis 30. September 2024); ebenso G144/2023, G146/2023; E2420/2022 zum Anlassfall.
* **VwGH Ra 2025/09/0043**, **Ra 2024/09/0079** (2025), **Ra 2023/09/0036** (2024): Erkenntnisse einer nach der Aufhebung unrichtig
  zusammengesetzten Behörde sind nicht nichtig, sondern vernichtbar; Verfahrensfolgen, nicht gerechnet.
* **VwGH Ra 2018/09/0147** (2019): Die Entscheidung über Ausschließung oder Befangenheit ist nicht gesondert anfechtbar.
* **VwGH Ro 2014/09/0064** (2015), **Ra 2021/09/0075** (2021), **Ra 2024/09/0064** (2024): Disziplinaranwalt vor dem VwGH nur mit
  eigener Revision Partei; kein Kostenersatz für ihn (`disziplinaranwalt`).

## Spannungen

### Eine Freiheitsstrafe jeder Dauer

**Art:** Wortlaut. **Wortlaut:** § 142 nennt eine Freiheitsstrafe ohne Dauer, § 136 Abs 2 Z 2 verlangt mehr als sechs Monate.
**Modell:** `bestellbar` schließt nach dem Wortlaut jede Freiheitsstrafe wegen vorsätzlicher Taten aus.

### Weiter im Amt trotz eigenen Verfahrens

**Art:** Wortlaut. **Wortlaut:** § 146 Abs 2 Satz 2 erlaubt die weitere Amtsausübung, „sofern keine Suspendierung nach § 146 Abs. 1
des Richterdienstgesetzes verfügt oder in einem gegen den Betroffenen anhängigen Disziplinarverfahren kein Einleitungsbeschluss
gefasst worden ist“. Dem „oder“ nach genügte es, dass eines der beiden Hindernisse fehlt; dem Sinn nach dürfen beide nicht vorliegen.
**Modell:** `weiteramtierenZulaessig`: ohne beide Hindernisse ja, mit beiden nein, mit genau einem offen.

## Annahmen

* Hat ein Arzt einen Berufssitz in einem und einen Dienstort in einem anderen Sprengel, gilt § 145 Abs 2 (Lesart: „Berufssitze oder
  Dienstorte in verschiedenen Disziplinarsprengeln“ erfasst auch das Zusammentreffen). Nach Abs 1 Z 1 allein wäre der Berufssitz
  maßgeblich, weil Z 2 nur gilt, wenn jemand nur mit Dienstort eingetragen ist.
* Die zwei Wochen des § 147 Abs 2 und 3 werden nach § 84 StPO gerechnet (§ 167d Abs 1, Lesart ‚sinngemäß‘): Fällt das Ende auf
  ein Wochenende oder einen Feiertag des Kalenders, gilt der nächste Werktag (`StPO.Fristberechnung84.wochenfristEnde`).

## Nicht modelliert

* `@nicht-modelliert 10011138/p140/abs1: Zuständigkeit des Disziplinarrats der Österreichischen Ärztekammer ohne eigenes Merkmal`
* `@nicht-modelliert 10011138/p143/t1: Barauslagen und Sitzungsgebühr; die Höhe setzt die Vollversammlung fest (§ 122 Z 5)`
* `@nicht-modelliert 10011138/p140/abs2/satz3: Untersuchungsführerliste; Bestellung durch den Vorstand`
* `@nicht-modelliert 10011138/p140/abs4: Gelöbnis der ärztlichen Beisitzer`
* `@nicht-modelliert 10011138/p140/abs5: Ort der Tätigkeit und Kostentragung der Landesärztekammer (Ermächtigung)`
* `@nicht-modelliert 10011138/p145/abs5/satz2: Anhörung des Disziplinaranwalts vor Entscheidungen`
* `@nicht-modelliert 10011138/p145/abs6: gleiche Sorgfalt bei Belastendem und Entlastendem`
* `@nicht-modelliert 10011138/p149/t1: Aktenübersendung an Disziplinarrat und Disziplinaranwalt auf Ersuchen`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 140 bis 149 ÄrzteG (Besetzung der Disziplinarkommission, Ausschluss, Zuständigkeit, Übertragung) | `aerzteg_kommission_rechtskundiger_vorsitz`, `aerzteg_uebertragung_zwei_wochen`, `aerzteg_zustaendig_nach_zeitpunkt_der_kenntnis`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Disziplinarrat

open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.StPO.Fristberechnung84 (wochenfristEnde)

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Einrichtung und Besetzung (§§ 140, 141, 143, 144) -/

/-- @key 10011138/p140/abs2/satz1, 10011138/p140/abs2/satz2
    § 140 Abs 2: Für jeden OLG-Sprengel mindestens eine Kommission; mehrere mit örtlich verschiedenem Wirkungsbereich sind
    zulässig. Anzahl der Kommissionen in einem Sprengel und ob die Wirkungsbereiche verschieden sind. -/
def sprengelBesetzungZulaessig (kommissionen : Nat) (bereicheVerschieden : Bool) : Bool :=
  1 ≤ kommissionen && (kommissionen = 1 || bereicheVerschieden)

/-- Besetzung einer Disziplinarkommission samt Stellvertretern. -/
structure Besetzung where
  /-- Vorsitzende oder Vorsitzender. -/
  vorsitz : Nat
  /-- Der Vorsitz ist rechtskundig. -/
  vorsitzRechtskundig : Bool
  /-- Ärztliche Beisitzerinnen und Beisitzer. -/
  beisitzerAerzte : Nat
  /-- Rechtskundige Stellvertreter des Vorsitzes. -/
  stellvertreterVorsitz : Nat
  /-- Stellvertreter der ärztlichen Beisitzer. -/
  stellvertreterBeisitzer : Nat
  /-- Ein Mitglied gehört dem Vorstand der Österreichischen Ärztekammer an. -/
  vorstandsmitgliedDabei : Bool
  /-- Vom Vorstand der Österreichischen Ärztekammer bestellt. -/
  vomVorstandBestellt : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p140/abs3/satz1, 10011138/p140/abs3/satz2, 10011138/p140/abs3/satz3, 10011138/p140/abs3/satz4
    § 140 Abs 3: ein rechtskundiger Vorsitz mit zwei rechtskundigen Stellvertretern, zwei ärztliche Beisitzer mit vier
    Stellvertretern, Bestellung durch den Vorstand, kein Vorstandsmitglied in der Kommission. -/
def besetzungRichtig (b : Besetzung) : Bool :=
  b.vorsitz == 1 && b.vorsitzRechtskundig && b.beisitzerAerzte == 2 && b.stellvertreterVorsitz == 2 &&
    b.stellvertreterBeisitzer == 4 && !b.vorstandsmitgliedDabei && b.vomVorstandBestellt

/-- Eine richtige Besetzung. -/
def musterBesetzung : Besetzung :=
  { vorsitz := 1, vorsitzRechtskundig := true, beisitzerAerzte := 2, stellvertreterVorsitz := 2,
    stellvertreterBeisitzer := 4, vorstandsmitgliedDabei := false, vomVorstandBestellt := true }

/-- Was der Disziplinaranwalt darf und muss. -/
structure Anwalt where
  /-- Parteistellung vor Disziplinarrat und Verwaltungsgericht des Landes. -/
  partei : Bool
  /-- Recht der Revision. -/
  revision : Bool
  /-- Pflicht zur Verfolgung und zu Rechtsmitteln auf Weisung. -/
  weisungPflicht : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p141/t1/satz1, 10011138/p141/t1/satz2
    § 141: Der Disziplinaranwalt ist Partei vor dem Disziplinarrat und dem Verwaltungsgericht, darf Revision erheben und muss
    auf Weisung des Präsidenten der Österreichischen Ärztekammer verfolgen und Rechtsmittel ergreifen. -/
def disziplinaranwalt (weisungDesPraesidenten : Bool) : Anwalt := ⟨true, true, weisungDesPraesidenten⟩

/-- @key 10011138/p141/t1/satz3
    § 141 Satz 3: Anwalt und Stellvertreter müssen rechtskundig sein und vom Vorstand bestellt werden. -/
def anwaltBestellbar (rechtskundig vomVorstandBestellt : Bool) : Bool := rechtskundig && vomVorstandBestellt

/-- Eine frühere Strafe, die für die Bestellbarkeit zählt. -/
structure Vorstrafen where
  /-- Gericht: Freiheitsstrafe wegen vorsätzlicher Taten, auch im Ausland. -/
  freiheitsstrafeVorsatz : Bool
  /-- Gericht: Geldstrafe wegen vorsätzlicher Taten in Tagessätzen. -/
  tagessaetze : Nat
  /-- Gericht: Geldstrafe wegen vorsätzlicher Taten in Cent. -/
  geldstrafeCent : Nat
  /-- Disziplinarstrafe einer Disziplinarbehörde. -/
  disziplinarstrafe : Bool
  /-- Die Strafe ist schon getilgt. -/
  getilgt : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p142/t1
    § 142: Wer wegen vorsätzlicher Taten eine Freiheitsstrafe, mindestens 360 Tagessätze oder mehr als 36 340 Euro oder eine
    Disziplinarstrafe erhalten hat, ist bis zur Tilgung nicht bestellbar. -/
def bestellbar (v : Vorstrafen) : Bool :=
  v.getilgt || !(v.freiheitsstrafeVorsatz || 360 ≤ v.tagessaetze || 3634000 < v.geldstrafeCent || v.disziplinarstrafe)

/-- @key 10011138/p144/t1
    § 144: Die Amtsdauer der Mitglieder, des Anwalts und der Untersuchungsführer entspricht jener des Vorstandes: im Amt sind sie
    vom ersten bis zum letzten Tag seiner Funktionsperiode. -/
def imAmt (vorstandBeginn vorstandEnde tag : Datum) : Bool := Datum.le vorstandBeginn tag && Datum.le tag vorstandEnde

/-! ## Örtliche Zuständigkeit (§ 145) -/

/-- Womit der Beschuldigte zur Zeit der Kenntnis in der Ärzteliste steht. -/
inductive Bezug where
  /-- Berufssitz. -/
  | berufssitz (sprengel : Nat)
  /-- Nur Dienstort. -/
  | dienstort (sprengel : Nat)
  /-- Wohnsitzarzt. -/
  | wohnsitz (sprengel : Nat)
  deriving DecidableEq, Repr

/-- Der Sprengel eines Bezugs. -/
def Bezug.sprengel : Bezug → Nat
  | .berufssitz s | .dienstort s | .wohnsitz s => s

/-- Sprengelzugehörigkeit, Tatort und Zuvorkommen. -/
structure Lage where
  /-- Berufssitze oder Dienstorte (bei Wohnsitzärzten der Wohnsitz) zur Zeit der Kenntnis. -/
  bezuege : List Bezug
  /-- Sprengel, in dem die Tat begangen wurde (nicht: wo der Erfolg eintrat). -/
  begehungsSprengel : Option Nat
  /-- Sprengel der Kommission mit der ersten Verfolgungshandlung. -/
  ersteVerfolgung : Option Nat
  /-- Arzt nach § 36 oder § 37 oder außerordentlicher Kammerangehöriger. -/
  nurNachTatort : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p145/abs1/satz1, 10011138/p145/abs1/z1, 10011138/p145/abs1/z2, 10011138/p145/abs1/z3, 10011138/p145/abs2/satz1, 10011138/p145/abs2/satz2, 10011138/p145/abs3
    § 145 Abs 1 bis 3: Zuständig ist die Kommission des Sprengels des Berufssitzes, Dienstorts oder Wohnsitzes; bei mehreren
    Sprengeln die des Tatorts, im Zweifel die mit der ersten Verfolgungshandlung. Bei Ärzten nach §§ 36, 37 und
    außerordentlichen Mitgliedern zählt allein der Tatort. `none`: nicht bestimmbar. -/
def zustaendigerSprengel (l : Lage) : Option Nat :=
  if l.nurNachTatort then l.begehungsSprengel
  else match l.bezuege.map Bezug.sprengel with
    | [] => none
    | s :: rest =>
      if rest.all (fun t => t == s) then some s
      else match l.begehungsSprengel with
        | some t => some t
        | none => l.ersteVerfolgung

/-- @key 10011138/p145/abs4
    § 145 Abs 4: Ein späterer Wechsel der Kammerzugehörigkeit ändert die Zuständigkeit nicht; maßgeblich sind die Bezüge im
    Zeitpunkt der Kenntnis. -/
def zustaendigNachKenntnis (beiKenntnis _spaeter : Lage) : Option Nat := zustaendigerSprengel beiKenntnis

/-- @key 10011138/p145/abs5/satz1
    § 145 Abs 5 Satz 1: Der Disziplinarrat schreitet von Amts wegen ein, sobald er Kenntnis erhält; auf eine Anzeige kommt es
    nicht an. -/
def vonAmtsWegen (kenntnisDesDisziplinarrats _anzeigeVorhanden : Bool) : Wertung :=
  if kenntnisDesDisziplinarrats then .ja else .offen

/-- Das Einschreiten braucht keine Anzeige. -/
theorem aerzteg_einschreiten_ohne_anzeige (k : Bool) : vonAmtsWegen k true = vonAmtsWegen k false := rfl

/-! ## Ausschluss, Ruhen des Amtes, Ablehnung (§ 146) -/

/-- Wie ein Mitglied mit dem Fall verbunden ist. -/
inductive Naehe where
  /-- Selbst durch das Vergehen betroffen. -/
  | selbstBetroffen
  /-- Selbst Anzeiger. -/
  | anzeiger
  /-- Gesetzlicher Vertreter des Betroffenen oder Anzeigers. -/
  | gesetzlicherVertreter
  /-- Angehöriger (§ 72 StGB) ist Beschuldigter, Anzeiger oder Betroffener. -/
  | angehoeriger
  /-- Untersuchungsführer in diesem Fall. -/
  | untersuchungsfuehrer
  deriving DecidableEq, Repr

/-- @key 10011138/p146/abs1/satz1, 10011138/p146/abs1/z1, 10011138/p146/abs1/z2, 10011138/p146/abs1/z3, 10011138/p146/abs6
    § 146 Abs 1 und 6: Wer betroffen, Anzeiger, gesetzlicher Vertreter, Angehöriger eines Beteiligten oder Untersuchungsführer
    ist, ist ausgeschlossen (der Untersuchungsführer von Verhandlung und Entscheidung). -/
def ausgeschlossen (naehe : List Naehe) : Bool := !naehe.isEmpty

/-- Ein gegen das Mitglied oder den Anwalt eingeleitetes Verfahren. -/
structure EigenesVerfahren where
  /-- StPO-Verfahren wegen Vorsatztaten mit Freiheitsstrafe bedroht. -/
  vorsatzMitFreiheitsstrafeBedroht : Bool
  /-- Höchstmaß der angedrohten Geldstrafe in Tagessätzen. -/
  bedrohtTagessaetze : Nat
  /-- Angedrohte Geldstrafe in Cent. -/
  bedrohtCent : Nat
  /-- Disziplinarverfahren nach diesem oder einem anderen Bundesgesetz. -/
  disziplinarverfahren : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p146/abs2/satz1
    § 146 Abs 2 Satz 1: Gegen wen ein Verfahren nach der StPO wegen Vorsatztaten, die mit Freiheitsstrafe oder mindestens 360
    Tagessätzen oder mehr als 36 340 Euro bedroht sind, oder ein Disziplinarverfahren eingeleitet ist, darf das Amt bis zum Ende
    des Verfahrens nicht ausüben (Ausnahme in Satz 2, siehe `darfAmtAusueben`). Anders als § 142 stellt er auf die Drohung ab, nicht auf die verhängte Strafe. -/
def amtRuht (v : EigenesVerfahren) : Bool :=
  v.disziplinarverfahren || v.vorsatzMitFreiheitsstrafeBedroht || 360 ≤ v.bedrohtTagessaetze || 3634000 < v.bedrohtCent

/-- @key 10011138/p146/abs2/satz2
    § 146 Abs 2 Satz 2: Der Disziplinarrat kann beschließen, dass der Betroffene weiter amtiert, sofern keine Suspendierung nach
    § 146 Abs 1 RStDG verfügt und im eigenen Disziplinarverfahren kein Einleitungsbeschluss gefasst ist. Liegt genau eines der
    beiden Hindernisse vor, ist das Ergebnis wegen des „oder“ offen (siehe Spannungen). -/
def weiteramtierenZulaessig (beschlossen richterSuspendiert einleitungsbeschlussGefasst : Bool) : Wertung :=
  if !beschlossen || (richterSuspendiert && einleitungsbeschlussGefasst) then .nein
  else if richterSuspendiert || einleitungsbeschlussGefasst then .offen else .ja

/-- § 146 Abs 2 als Ganzes: Wer kein solches Verfahren hat, ist durch Abs 2 nicht gehindert; sonst kommt es auf den Beschluss des
    Disziplinarrats an. -/
def darfAmtAusueben (v : EigenesVerfahren) (beschlossen richterSuspendiert einleitungsbeschlussGefasst : Bool) : Wertung :=
  if amtRuht v then weiteramtierenZulaessig beschlossen richterSuspendiert einleitungsbeschlussGefasst else .ja

/-- @key 10011138/p146/abs3
    § 146 Abs 3: Beschuldigter und Anwalt dürfen Mitglieder wegen Befangenheit ablehnen, wenn sie Gründe angeben, die die volle
    Unbefangenheit in Zweifel setzen. -/
def ablehnungZulaessig (beschuldigterOderAnwalt : Bool) (gruende : Wertung) : Wertung :=
  if !beschuldigterOderAnwalt then .nein else gruende

/-- @key 10011138/p146/abs4
    § 146 Abs 4: Mitglieder und Anwalt müssen sie betreffende Ausschließungs- und Befangenheitsgründe unverzüglich dem
    Vorsitzenden melden. -/
def meldepflichtBeiBefangenheit (betrifftSelbst grundBekannt : Bool) : Wertung :=
  if betrifftSelbst && grundBekannt then .ja else .offen

/-- Wer über Ausschluss und Befangenheit entscheidet. -/
inductive Entscheider where
  /-- Der Vorsitzende der Kommission. -/
  | vorsitzender
  /-- Der an Lebensjahren älteste Vorsitzende aller anderen Kommissionen. -/
  | aeltesterVorsitzenderAnderer
  /-- Die Kommission durch Beschluss. -/
  | kommission
  deriving DecidableEq, Repr

/-- @key 10011138/p146/abs5/satz1, 10011138/p146/abs5/satz2, 10011138/p146/abs5/satz3
    § 146 Abs 5: Der Vorsitzende; betrifft es ihn selbst, der älteste andere Vorsitzende; nach Beginn der Verhandlung die
    Kommission. Betrifft es nach Verhandlungsbeginn den Vorsitzenden selbst, gilt Satz 3 (Lesart: er ist die speziellere
    Regel für die Zeit). -/
def entscheidetUeberBefangenheit (vorsitzenderBetroffen verhandlungBegonnen : Bool) : Entscheider :=
  if verhandlungBegonnen then .kommission
  else if vorsitzenderBetroffen then .aeltesterVorsitzenderAnderer else .vorsitzender

/-! ## Übertragung (§ 147) -/

/-- Wer die Übertragung beantragt. -/
inductive Antragsteller where
  /-- Der Beschuldigte. -/
  | beschuldigter
  /-- Der Disziplinaranwalt. -/
  | anwalt
  /-- Die Kommission selbst. -/
  | kommission
  deriving DecidableEq, Repr

/-- @key 10011138/p147/abs1/satz1, 10011138/p147/abs1/satz2
    § 147 Abs 1: Übertragung wegen Befangenheit oder anderer wichtiger Gründe, auf Antrag nach Anhörung der anderen Seite; der
    älteste Vorsitzende der anderen Kommissionen entscheidet ohne mündliche Verhandlung. -/
def uebertragungZulaessig (wichtigerGrund : Wertung) (andereAngehoert : Bool) : Wertung :=
  (Wertung.ofBool andereAngehoert).und wichtigerGrund

/-- Die Zeiten eines Übertragungsantrags. -/
structure Antrag where
  /-- Antragsteller. -/
  wer : Antragsteller
  /-- Zustellung des Einleitungsbeschlusses. -/
  zustellung : Datum
  /-- Tag des Antrags. -/
  antrag : Datum
  /-- Tag, an dem die Tatsachen eintraten oder bekannt wurden (nur wenn später als die Frist). -/
  bekannt : Option Datum
  /-- Die Tatsachen und der Zeitpunkt des Bekanntwerdens sind glaubhaft gemacht. -/
  glaubhaft : Bool
  /-- Schon einmal abgelehnter Antrag (§ 147 Abs 3): Tag der Entscheidung. -/
  abgelehnt : Option Datum
  deriving DecidableEq, Repr

/-- @key 10011138/p147/abs2/satz1, 10011138/p147/abs2/satz2, 10011138/p147/abs2/satz3
    § 147 Abs 2: zwei Wochen ab Zustellung des Einleitungsbeschlusses, sonst binnen zwei Wochen ab Bekanntwerden, mit
    glaubhaft gemachtem Zeitpunkt. Die Kommission selbst ist an die Frist nicht gebunden. -/
def erstantragRechtzeitig (k : Fristkalender) (a : Antrag) : Bool :=
  if a.wer == .kommission then true
  else decide (a.antrag.toTag ≤ wochenfristEnde k a.zustellung.toTag 2) ||
    match a.bekannt with
    | none => false
    | some t => a.glaubhaft && decide (wochenfristEnde k a.zustellung.toTag 2 < t.toTag) &&
        decide (a.antrag.toTag ≤ wochenfristEnde k t.toTag 2)

/-- @key 10011138/p147/abs3/satz1, 10011138/p147/abs3/satz2, 10011138/p147/abs4
    § 147 Abs 3 und 4: Nach Ablehnung ist ein neuer Antrag nur zulässig, wenn die Tatsachen erst nach der Entscheidung
    eingetreten oder bekannt wurden, binnen zwei Wochen ab Bekanntwerden; sonst ist er zurückzuweisen. -/
def antragZulaessig (k : Fristkalender) (a : Antrag) : Bool :=
  match a.abgelehnt with
  | none => erstantragRechtzeitig k a
  | some e =>
    match a.bekannt with
    | none => false
    | some t => a.glaubhaft && Datum.lt e t && decide (a.antrag.toTag ≤ wochenfristEnde k t.toTag 2)

/-- Kalender der Beispiele: nur Wochenenden und die festen Feiertage. -/
def ohneFeiertage : Fristkalender := argKalender .offen

/-! ## Anzeige und Unterbrechung (§ 148) -/

/-- @key 10011138/p148/abs1
    § 148 Abs 1: Begründet das einem Kammermitglied angelastete Vergehen den Verdacht einer von Amts wegen zu verfolgenden
    Straftat, hat der Vorsitzende die Staatsanwaltschaft anzuzeigen; zu Nichtmitgliedern schweigt der Satz. -/
def anzeigeAnStaatsanwaltschaft (kammermitglied : Bool) (offizialdeliktVerdacht : Wertung) : Wertung :=
  if kammermitglied then offizialdeliktVerdacht else .offen

/-- @key 10011138/p148/abs2
    § 148 Abs 2: Läuft ein Strafverfahren zum selben Sachverhalt, kann bis zu seinem rechtskräftigen Abschluss unterbrochen
    werden. -/
def unterbrechungMoeglich (strafverfahrenAnhaengig rechtskraeftigAbgeschlossen : Bool) : Bool :=
  strafverfahrenAnhaengig && !rechtskraeftigAbgeschlossen

/-! ## Sätze und Beispiele -/

/-- Eine Kommission braucht den rechtskundigen Vorsitz und zwei ärztliche Beisitzer, und niemand aus dem Vorstand. -/
theorem aerzteg_kommission_rechtskundiger_vorsitz :
    besetzungRichtig musterBesetzung = true ∧
    besetzungRichtig { musterBesetzung with vorsitzRechtskundig := false } = false ∧
    besetzungRichtig { musterBesetzung with beisitzerAerzte := 3 } = false ∧
    besetzungRichtig { musterBesetzung with vorstandsmitgliedDabei := true } = false := by decide

/-- Der Übertragungsantrag ist am 14. Tag nach der Zustellung rechtzeitig, am 15. nicht. -/
theorem aerzteg_uebertragung_zwei_wochen :
    antragZulaessig ohneFeiertage ⟨.beschuldigter, ⟨2027, 3, 1⟩, ⟨2027, 3, 15⟩, none, false, none⟩ = true ∧
    antragZulaessig ohneFeiertage ⟨.beschuldigter, ⟨2027, 3, 1⟩, ⟨2027, 3, 16⟩, none, false, none⟩ = false := by decide +kernel

/-- Ein späterer Wechsel des Berufssitzes ändert die Zuständigkeit nicht. -/
theorem aerzteg_zustaendig_nach_zeitpunkt_der_kenntnis (b s : Lage) : zustaendigNachKenntnis b s = zustaendigerSprengel b := rfl

example : sprengelBesetzungZulaessig 0 true = false ∧ sprengelBesetzungZulaessig 1 false = true ∧
    sprengelBesetzungZulaessig 2 false = false ∧ sprengelBesetzungZulaessig 2 true = true := by decide
example : besetzungRichtig { musterBesetzung with vorsitz := 2 } = false ∧
    besetzungRichtig { musterBesetzung with stellvertreterVorsitz := 1 } = false ∧
    besetzungRichtig { musterBesetzung with stellvertreterBeisitzer := 3 } = false ∧
    besetzungRichtig { musterBesetzung with vomVorstandBestellt := false } = false := by decide
example : disziplinaranwalt true = ⟨true, true, true⟩ ∧ disziplinaranwalt false = ⟨true, true, false⟩ := by decide
example : anwaltBestellbar true true = true ∧ anwaltBestellbar false true = false ∧ anwaltBestellbar true false = false := by
  decide
example : bestellbar ⟨false, 359, 3634000, false, false⟩ = true ∧ bestellbar ⟨false, 360, 0, false, false⟩ = false ∧
    bestellbar ⟨false, 0, 3634001, false, false⟩ = false ∧ bestellbar ⟨true, 0, 0, false, false⟩ = false ∧
    bestellbar ⟨false, 0, 0, true, false⟩ = false ∧ bestellbar ⟨true, 360, 3634001, true, true⟩ = true := by decide
example : imAmt ⟨2027, 7, 1⟩ ⟨2032, 6, 30⟩ ⟨2027, 6, 30⟩ = false ∧ imAmt ⟨2027, 7, 1⟩ ⟨2032, 6, 30⟩ ⟨2027, 7, 1⟩ = true ∧
    imAmt ⟨2027, 7, 1⟩ ⟨2032, 6, 30⟩ ⟨2032, 6, 30⟩ = true ∧ imAmt ⟨2027, 7, 1⟩ ⟨2032, 6, 30⟩ ⟨2032, 7, 1⟩ = false := by decide
example : zustaendigerSprengel ⟨[.berufssitz 1], none, none, false⟩ = some 1 ∧
    zustaendigerSprengel ⟨[.dienstort 2], some 3, none, false⟩ = some 2 ∧
    zustaendigerSprengel ⟨[.wohnsitz 4], none, none, false⟩ = some 4 ∧
    zustaendigerSprengel ⟨[.berufssitz 1, .dienstort 2], some 2, some 1, false⟩ = some 2 ∧
    zustaendigerSprengel ⟨[.berufssitz 1, .berufssitz 2], none, some 2, false⟩ = some 2 ∧
    zustaendigerSprengel ⟨[.berufssitz 1, .berufssitz 2], some 3, some 1, false⟩ = some 3 ∧
    zustaendigerSprengel ⟨[.berufssitz 1, .berufssitz 2], none, none, false⟩ = none ∧
    zustaendigerSprengel ⟨[.berufssitz 1], some 3, none, true⟩ = some 3 ∧
    zustaendigerSprengel ⟨[], some 3, none, false⟩ = none := by decide
example : vonAmtsWegen true false = .ja ∧ vonAmtsWegen false true = .offen := by decide
example : ausgeschlossen [] = false ∧ ausgeschlossen [.selbstBetroffen] = true ∧ ausgeschlossen [.anzeiger] = true ∧
    ausgeschlossen [.gesetzlicherVertreter] = true ∧ ausgeschlossen [.angehoeriger] = true ∧
    ausgeschlossen [.untersuchungsfuehrer] = true := by decide
example : amtRuht ⟨false, 359, 3634000, false⟩ = false ∧ amtRuht ⟨false, 360, 0, false⟩ = true ∧
    amtRuht ⟨false, 0, 3634001, false⟩ = true ∧ amtRuht ⟨true, 0, 0, false⟩ = true ∧ amtRuht ⟨false, 0, 0, true⟩ = true := by
  decide
example : weiteramtierenZulaessig true false false = .ja ∧ weiteramtierenZulaessig false false false = .nein ∧
    weiteramtierenZulaessig true true false = .offen ∧ weiteramtierenZulaessig true false true = .offen ∧
    weiteramtierenZulaessig true true true = .nein := by decide
example : darfAmtAusueben ⟨false, 0, 0, false⟩ false false false = .ja ∧ darfAmtAusueben ⟨true, 0, 0, false⟩ false false false = .nein ∧
    darfAmtAusueben ⟨false, 0, 0, true⟩ true false false = .ja ∧ darfAmtAusueben ⟨false, 0, 0, true⟩ true false true = .offen := by
  decide
example : ablehnungZulaessig true .ja = .ja ∧ ablehnungZulaessig false .ja = .nein ∧ ablehnungZulaessig true .offen = .offen := by
  decide
example : meldepflichtBeiBefangenheit true true = .ja ∧ meldepflichtBeiBefangenheit false true = .offen ∧
    meldepflichtBeiBefangenheit true false = .offen := by decide
example : entscheidetUeberBefangenheit false false = .vorsitzender ∧
    entscheidetUeberBefangenheit true false = .aeltesterVorsitzenderAnderer ∧
    entscheidetUeberBefangenheit false true = .kommission ∧ entscheidetUeberBefangenheit true true = .kommission := by decide
example : uebertragungZulaessig .ja true = .ja ∧ uebertragungZulaessig .ja false = .nein ∧
    uebertragungZulaessig .offen true = .offen := by decide
example : antragZulaessig ohneFeiertage ⟨.anwalt, ⟨2027, 3, 1⟩, ⟨2027, 4, 14⟩, some ⟨2027, 4, 1⟩, true, none⟩ = true ∧
    antragZulaessig ohneFeiertage ⟨.anwalt, ⟨2027, 3, 1⟩, ⟨2027, 4, 16⟩, some ⟨2027, 4, 1⟩, true, none⟩ = false ∧
    antragZulaessig ohneFeiertage ⟨.anwalt, ⟨2027, 3, 1⟩, ⟨2027, 4, 14⟩, some ⟨2027, 4, 1⟩, false, none⟩ = false ∧
    antragZulaessig ohneFeiertage ⟨.anwalt, ⟨2027, 3, 1⟩, ⟨2027, 3, 16⟩, some ⟨2027, 3, 15⟩, true, none⟩ = false ∧
    antragZulaessig ohneFeiertage ⟨.kommission, ⟨2027, 3, 1⟩, ⟨2027, 9, 1⟩, none, false, none⟩ = true := by decide +kernel
example : antragZulaessig ohneFeiertage ⟨.beschuldigter, ⟨2027, 3, 1⟩, ⟨2027, 5, 14⟩, some ⟨2027, 5, 1⟩, true, some ⟨2027, 4, 1⟩⟩ = true ∧
    antragZulaessig ohneFeiertage ⟨.beschuldigter, ⟨2027, 3, 1⟩, ⟨2027, 5, 14⟩, some ⟨2027, 4, 1⟩, true, some ⟨2027, 4, 1⟩⟩ = false ∧
    antragZulaessig ohneFeiertage ⟨.beschuldigter, ⟨2027, 3, 1⟩, ⟨2027, 5, 19⟩, some ⟨2027, 5, 1⟩, true, some ⟨2027, 4, 1⟩⟩ = false ∧
    antragZulaessig ohneFeiertage ⟨.beschuldigter, ⟨2027, 3, 1⟩, ⟨2027, 3, 5⟩, none, true, some ⟨2027, 3, 2⟩⟩ = false := by decide +kernel
example : anzeigeAnStaatsanwaltschaft true .ja = .ja ∧ anzeigeAnStaatsanwaltschaft true .nein = .nein ∧
    anzeigeAnStaatsanwaltschaft false .ja = .offen := by decide
example : unterbrechungMoeglich true false = true ∧ unterbrechungMoeglich true true = false ∧
    unterbrechungMoeglich false false = false := by decide

example : erstantragRechtzeitig ohneFeiertage ⟨.beschuldigter, ⟨2027, 3, 1⟩, ⟨2027, 3, 30⟩, some ⟨2027, 3, 16⟩, true, none⟩ = true ∧
    antragZulaessig ohneFeiertage ⟨.anwalt, ⟨2027, 3, 1⟩, ⟨2027, 4, 16⟩, some ⟨2027, 4, 2⟩, true, some ⟨2027, 4, 1⟩⟩ = true ∧
    antragZulaessig ohneFeiertage ⟨.anwalt, ⟨2027, 3, 1⟩, ⟨2027, 4, 14⟩, some ⟨2027, 4, 1⟩, true, some ⟨2027, 4, 1⟩⟩ = false := by
  decide +kernel

end AustrianLawLean.AerzteG.Disziplinarrat
