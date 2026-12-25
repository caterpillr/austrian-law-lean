import AustrianLawLean.GmbHG.Ausschuesse30g
import AustrianLawLean.PSG.Aufsichtsrat

/-!
# Organe der Privatstiftung: Beirat, Abberufung und Beschlüsse (§§ 14, 27 und 28 PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 14 (`NOR40124536`), § 27 (`NOR12037033`), § 28 (`NOR40124539`).

* **Drei Organe** kennt das Gesetz: Vorstand, Prüfer und manchmal einen Aufsichtsrat. Der Stifter kann weitere einrichten, meist einen Beirat.
* **Ein Beirat darf kontrollieren und beraten,** aber den Vorstand nicht nach Belieben austauschen. Sitzen dort mehrheitlich Begünstigte, darf er auch nicht bestimmen, was der Vorstand verdient.
* **Will er ein Mitglied des Vorstands abberufen,** braucht er drei Viertel der Stimmen, und er muss einen sachlichen Grund haben. Begünstigte dürfen dabei meist nicht die Mehrheit haben.
* **Das Gericht** besetzt leere Plätze und beruft ab, wer seine Pflichten grob verletzt.
* **Beschlüsse:** Es zählt die Mehrheit aller Mitglieder, nicht nur der anwesenden. Bei Gleichstand entscheidet der Vorsitz.

Zum Vergleich mit früher dienen § 14 (`NOR12037020`) und § 28 (`NOR12037034`).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 14, 27 und 28 (Justiz). 6 Ob 42/09h, 6 Ob 195/10k, 6 Ob 42/13i, 6 Ob 139/13d und 6 Ob 14/24p sind in den hier wichtigen Teilen im Volltext gelesen, die übrigen als Rechtssätze.

* **OGH RS0116028:** Sagt die Stiftungsurkunde nichts darüber, wie ein Gremium aufgebaut ist und was es tut, ist es »jedenfalls dann nicht Organ«.
* **OGH RS0117121:** Dass Stifter gemeinsam Mitglieder des Vorstands abberufen dürfen, macht sie allein noch nicht zum Organ.
* **OGH RS0115029:** Die Stiftungsurkunde kann vorsehen, dass Dritte den Vorstand abberufen, aber nur aus sachlichen Gründen. Für Organe der Privatstiftung sagt das 6 Ob 14/24p ebenso.
* **OGH RS0107655:** Ein Beirat aus Begünstigten ist unzulässig, wenn er den Vorstand ohne wichtigen Grund abberufen oder dessen Vergütung bestimmen darf. Nach 6 Ob 139/13d (Punkt 4.3 und 5.1) gilt das auch bei einer bloßen Mehrheit der Begünstigten und nach der Novelle 2010. Umgesetzt in `beiratsbesetzungZulaessig`.
* **OGH 6 Ob 42/13i:** Ein Beirat kann aus einem einzigen Mitglied bestehen.
* **OGH 6 Ob 42/09h und 6 Ob 139/13d:** Hat ein Beirat etwa die Aufgaben eines Aufsichtsrats, dürfen auch dort Begünstigte nicht die Mehrheit haben. Daran hat die Novelle 2010 nichts geändert. Umgesetzt in `beiratsbesetzungZulaessig`.
* **OGH RS0112248:** Die Stiftungserklärung kann Gründe hinzufügen, die Abberufung aus wichtigem Grund aber nicht verbieten.
* **OGH RS0114598:** Auch ein Interessenkonflikt kann ein wichtiger Grund sein.
* **OGH RS0129850:** Das Gericht kann auch abberufen, wenn ein anderes Organ zuständig wäre und noch nicht entschieden hat.
* **OGH 6 Ob 14/24p:** Die Abberufung durch das Gericht wirkt sofort mit der Zustellung. Wird dieselbe Person gleich wieder bestellt, obwohl der Grund fortbesteht, ist das unwirksam. Umgesetzt in `wiederbestellungWirksam`.

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 14, 27 und 28, ErläutRV 981 BlgNR XXIV. GP zu Art. 28.

## Befunde

* **Im Beirat mit drei Mitgliedern kann einer alles blockieren** (`psg_abberufung_mehrheit`): Bei weniger als vier Mitgliedern muss der Beschluss einstimmig sein.
* **Beraten ja, Gehalt festsetzen nein** (`psg_beirat`): Ein Beirat, in dem Begünstigte die Mehrheit haben, ist auch dann unzulässig, wenn er sonst nur berät, aber die Vergütung des Vorstands bestimmt.
* **Die Hälfte der Stimmen dürfen Begünstigte haben** (`psg_abberufung_begunstigte`). Bei grober Pflichtverletzung, Unfähigkeit und Insolvenz gibt es keine Grenze.
* **Gleichstand mit Enthaltung: offen** (`psg_beschluss`). Stimmen zwei von fünf dafür, zwei dagegen und einer gar nicht, sagt § 28 nicht klar, ob der Vorsitz entscheidet.
* **Ein Mitglied kann einen schriftlichen Beschluss verhindern, eine Sitzung nicht** (`psg_beschluss_schriftlich`).

## Auslegung

* **§ 14 Abs 3:** Ob eine Enthaltung eine „abgegebene“ Stimme ist, sagt das Gesetz nicht. Kommt es darauf an, ist das Ergebnis offen. Das gilt auch für die Einhelligkeit.
* **§ 14 Abs 3, weniger als vier Mitglieder:** Ob alle Mitglieder zustimmen müssen oder nur alle, die abstimmen, sagt „Stimmeneinhelligkeit“ nicht. Stimmt einer von dreien dafür und schweigen die anderen, ist das Ergebnis offen.
* **§ 14 Abs 3 und § 28 Z 2:** § 28 gilt „unbeschadet des § 14 Abs. 3“. Für die Abberufung genügen also drei Viertel der abgegebenen Stimmen, auch wenn das nicht die Mehrheit aller Mitglieder ist.
* **§ 27 Abs 1:** Sieht die Stiftungserklärung vor, dass jemand anderer leere Plätze besetzt, kommt das Gericht nach den Erläuterungen erst, wenn der es nicht tut. Beim Aufsichtsrat bestellt immer das Gericht (§ 24 Abs 1).
* **§ 27 Abs 2:** „insbesondere“ lässt weitere Gründe zu. Was das Gesetz nicht nennt, ist offen.
* **Vor 31. Dezember 2010** gab es § 14 Abs 3 und 4 nicht. Für diese Zeit regelt das Gesetz die Mehrheit im Beirat nicht.

## Zeitlicher Bereich

Das Gesetz gilt seit 1. September 1993. § 14 Abs 3 und 4 gelten seit 31. Dezember 2010. § 28 ist sonst inhaltlich gleich geblieben.

## Nicht modelliert

* @nicht-modelliert p14/abs1: Welche Organe es gibt; eine Aufzählung.
* Wer einen Antrag an das Gericht stellen darf und das Verfahren (§ 40 PSG). Das Gericht handelt auch von Amts wegen.
* Die Klage gegen eine unwirksame Abberufung (OGH RS0129638).
* § 35 Abs 2 PSG, der für die Auflösung Einstimmigkeit verlangt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 27 und 28 PSG, OGH RS0107655, RS0112248, RS0115029, RS0116028, RS0129850, 6 Ob 14/24p (weitere Organe und Beirat, Abberufung des Vorstands, Bestellung und Abberufung durch das Gericht, Beschlüsse) | `psg_beirat`, `psg_abberufung_mehrheit`, `psg_abberufung_begunstigte`, `psg_abberufung_beirat`, `psg_gericht_bestellt`, `psg_wichtiger_grund`, `psg_wiederbestellung`, `psg_beschluss`, `psg_beschluss_schriftlich`, `psg_vorsitz`

namespace AustrianLawLean.PSG.Organe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Ausschuesse30g (Vorsitz30g MangelVorsitz30g maengelVorsitz30g)

/-! ## Weitere Organe (§ 14 Abs 2) -/

/-- **§ 14 Abs 2 mit OGH RS0116028:** Ist ein Gremium ein Organ der Privatstiftung? Aufbau und Aufgaben müssen wenigstens in Grundzügen in der Stiftungsurkunde stehen,
    und es muss den Stiftungszweck wahren.
    * @key p14/abs2 -/
def istWeiteresOrgan (grundzuegeInStiftungsurkunde wahrtStiftungszweck : Wertung) : Wertung := und grundzuegeInStiftungsurkunde wahrtStiftungszweck

/-- Was ein Beirat darf, soweit es für seine Besetzung zählt. -/
structure Beiratsbefugnisse where
  /-- Hat er Aufgaben wie ein Aufsichtsrat (OGH 6 Ob 42/09h)? -/
  aufsichtsratsaehnlich : Wertung
  /-- Darf er Mitglieder des Vorstands abberufen, ohne auf wichtige Gründe beschränkt zu sein? -/
  beruftOhneWichtigenGrundAb : Wertung
  /-- Bestimmt er, was der Vorstand bezahlt bekommt? -/
  bestimmtVorstandsverguetung : Wertung
  deriving DecidableEq, Repr

/-- **§ 23 Abs 2 sinngemäß, OGH RS0107655, 6 Ob 42/09h und 6 Ob 139/13d:** Darf ein Beirat so besetzt sein? Eine Mehrheit der Begünstigten schadet, wenn er einem
    Aufsichtsrat ähnlich ist, den Vorstand ohne wichtigen Grund abberufen oder dessen Vergütung bestimmen darf. Vor dem 1. September 1993 `none`.
    * @key p14/abs2 -/
def beiratsbesetzungZulaessig (b : Beiratsbefugnisse) (tag : KalenderTag) (mitglieder : List Aufsichtsrat.Mitglied) : Option Wertung :=
  if Datum.lt tag.1 ⟨1993, 9, 1⟩ then none
  else some (nicht (und (oder b.aufsichtsratsaehnlich (oder b.beruftOhneWichtigenGrundAb b.bestimmtVorstandsverguetung))
    (Aufsichtsrat.mehrheitDerBegunstigten tag mitglieder)))

/-! ## Abberufung des Vorstands durch ein weiteres Organ (§ 14 Abs 3 und 4) -/

/-- Eine Abstimmung (Zahl der Stimmen). -/
structure Abstimmung where
  mitglieder : Nat
  dafuer : Nat
  dagegen : Nat
  /-- Ausdrückliche Enthaltungen. -/
  enthaltungen : Nat
  deriving DecidableEq, Repr

/-- Mehr Stimmen als Mitglieder oder kein Mitglied: unmöglich. -/
def Abstimmung.moeglich (a : Abstimmung) : Bool := decide (0 < a.mitglieder) && decide (a.dafuer + a.dagegen + a.enthaltungen ≤ a.mitglieder)

/-- Beginn des § 14 Abs 3 und 4. -/
def beginnAbs3 : Datum := ⟨2010, 12, 31⟩

/-- **§ 14 Abs 3:** Ist die nötige Mehrheit erreicht? Drei Viertel der abgegebenen Stimmen, bei weniger als vier Mitgliedern Einhelligkeit:
    Eine Gegenstimme genügt zum Nein. Haben nicht alle dafür gestimmt, ist es offen.
    * @key p14/abs3 -/
def Abstimmung.reichtFuerAbberufung (a : Abstimmung) : Wertung :=
  if a.dafuer = 0 then .nein
  else if a.mitglieder < 4 then
    if 0 < a.dagegen then .nein else if a.dafuer = a.mitglieder then .ja else .offen
  else if 3 * (a.dafuer + a.dagegen + a.enthaltungen) ≤ 4 * a.dafuer then .ja
  else if 3 * (a.dafuer + a.dagegen) ≤ 4 * a.dafuer then .offen
  else .nein

/-- Warum jemand abberufen werden soll. -/
inductive Abberufungsgrund where
  /-- § 27 Abs 2 Z 1. -/
  | grobePflichtverletzung
  /-- § 27 Abs 2 Z 2. -/
  | unfaehigkeit
  /-- § 27 Abs 2 Z 3: Insolvenzverfahren eröffnet. -/
  | insolvenzEroeffnet
  /-- § 27 Abs 2 Z 3: Insolvenzverfahren abgewiesen, weil das Vermögen nicht einmal die Kosten deckt. -/
  | insolvenzAbgewiesen
  /-- § 27 Abs 2 Z 3: erfolglose Exekutionen. -/
  | erfolgloseExekutionen (anzahl : Nat)
  /-- § 27 Abs 2 Satz 1: ein Grund, den die Stiftungserklärung nennt. -/
  | inStiftungserklaerungVorgesehen
  /-- Etwas anderes; `wichtig`: Gefährdet es den Stiftungszweck (OGH RS0112248)? -/
  | anderer (wichtig : Wertung)
  deriving DecidableEq, Repr

/-- § 27 Abs 2 Z 1 bis 3: Nennt das Gesetz den Grund selbst? „mehrfache“ Exekution heißt mindestens zwei.
    * @key p27/abs2/z1
    * @key p27/abs2/z2
    * @key p27/abs2/z3 -/
def Abberufungsgrund.imGesetzGenannt : Abberufungsgrund → Bool
  | .grobePflichtverletzung | .unfaehigkeit | .insolvenzEroeffnet | .insolvenzAbgewiesen => true
  | .erfolgloseExekutionen n => decide (2 ≤ n)
  | .inStiftungserklaerungVorgesehen | .anderer _ => false

/-- **§ 14 Abs 4:** Verhindert die Stimmenzahl der Begünstigten, ihrer Angehörigen und Beauftragten die Abberufung? Sie dürfen zusammen nicht die Mehrheit haben, außer der
    Grund steht in § 27 Abs 2 Z 1 bis 3.
    * @key p14/abs4 -/
def zuVieleStimmenDerBegunstigten (g : Abberufungsgrund) (stimmenDerBegunstigten alleStimmen : Nat) : Bool :=
  !g.imGesetzGenannt && Aufsichtsrat.istMehrheit stimmenDerBegunstigten alleStimmen

/-- **§ 14 Abs 3 und 4 mit OGH RS0115029:** Kann das Organ den Vorstand oder ein Mitglied wirksam abberufen? Es braucht das Recht dazu, einen sachlichen Grund, die Mehrheit
    und darf nicht von Begünstigten beherrscht sein. Vor dem 31. Dezember 2010 regelte das Gesetz die Mehrheit nicht: Dann entscheidet nur der Grund, und das Ergebnis
    ist sonst offen. `none` bei unmöglichen Zahlen und vor dem 1. September 1993.
    * @key p14/abs3
    * @key p14/abs4 -/
def abberufungDurchOrgan (tag : KalenderTag) (hatDasRecht : Bool) (g : Abberufungsgrund) (sachlicherGrund : Wertung) (a : Abstimmung)
    (stimmenDerBegunstigten : Nat) : Option Ausgang :=
  if Datum.lt tag.1 ⟨1993, 9, 1⟩ || !a.moeglich || a.mitglieder < stimmenDerBegunstigten then none
  else if !hatDasRecht then some .ausgeschlossen
  else
    let voraussetzung := und sachlicherGrund
      (if Datum.lt tag.1 beginnAbs3 then .offen
       else und a.reichtFuerAbberufung (ofBool (!zuVieleStimmenDerBegunstigten g stimmenDerBegunstigten a.mitglieder)))
    some (match voraussetzung with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-! ## Das Gericht (§ 27) -/

/-- Wer nach der Stiftungserklärung leere Plätze besetzt. -/
inductive Zustaendig where
  /-- Niemand ist genannt. -/
  | niemand
  /-- Jemand ist genannt und kann noch handeln. -/
  | anderer
  /-- Jemand ist genannt, handelt aber nicht. -/
  | andererUntaetig
  deriving DecidableEq, Repr

/-- **§ 27 Abs 1:** Muss das Gericht ein fehlendes Mitglied bestellen? `aufsichtsrat`: Es geht um ein Mitglied des Aufsichtsrats (§ 24 Abs 1).
    * @key p27/abs1 -/
def gerichtMussBestellen (vorgeschrieben imAmt : Nat) (aufsichtsrat : Bool) (z : Zustaendig) : Ausgang :=
  if vorgeschrieben ≤ imAmt then .nichtGeregelt
  else if z = .anderer && !aufsichtsrat then .nichtGeregelt
  else .besteht

/-- **§ 27 Abs 2:** Ist das ein wichtiger Grund? Eine einzige erfolglose Exekution ist nicht „mehrfach“; ob sie trotzdem genügt, ist offen.
    * @key p27/abs2/satz1
    * @key p27/abs2/satz2 -/
def Abberufungsgrund.wichtig (g : Abberufungsgrund) : Wertung :=
  if g.imGesetzGenannt then .ja
  else match g with
    | .inStiftungserklaerungVorgesehen => .ja
    | .erfolgloseExekutionen 0 => .nein
    | .anderer w => w
    | _ => .offen

/-- **§ 27 Abs 2:** Muss das Gericht das Mitglied abberufen? Auf Antrag oder von Amts wegen, sobald einer der Gründe zutrifft.
    * @key p27/abs2/satz1 -/
def gerichtMussAbberufen (gruende : List Abberufungsgrund) : Ausgang := folgeWenn (gruende.foldl (fun w g => oder w g.wichtig) .nein)

/-- **§ 27 Abs 2, OGH 6 Ob 14/24p:** Das Gericht hat jemanden abberufen. Ist seine neue Bestellung durch eine andere Stelle wirksam? Nicht, solange der Grund besteht. -/
def wiederbestellungWirksam (grundWeggefallen : Wertung) : Ausgang := notwendigeBedingung grundWeggefallen

/-! ## Beschlüsse (§ 28) -/

/-- **§ 28 Z 1:** Was am Vorsitz fehlt, wenn das Organ mindestens drei Mitglieder hat: ein Vorsitzender und mindestens ein Stellvertreter aus der eigenen Mitte
    (`maengelVorsitz30g`). Für kleinere Organe sagt § 28 nichts (`none`).
    * @key p28/t1/satz1
    * @key p28/z1 -/
def maengelDesVorsitzes (mitglieder : Nat) (v : Vorsitz30g) : Option (List MangelVorsitz30g) := if mitglieder < 3 then none else maengelVorsitz30g v

/-- Wie der Vorsitzende abgestimmt hat. -/
inductive Vorsitzstimme where
  | dafuer
  | dagegen
  | keine
  deriving DecidableEq, Repr

/-- **§ 28 Z 2:** Ist der Beschluss gefasst, wenn die Stiftungserklärung nichts anderes sagt? Es braucht die Mehrheit aller Mitglieder; bei Gleichstand entscheidet die Stimme
    des Vorsitzenden. Haben nicht alle abgestimmt, ist der Gleichstand offen. `none` bei weniger als drei Mitgliedern oder unmöglichen Zahlen.
    * @key p28/z2 -/
def Abstimmung.gefasst (a : Abstimmung) (vorsitz : Vorsitzstimme) : Option Wertung :=
  if a.mitglieder < 3 || !a.moeglich || (vorsitz = .dafuer && a.dafuer = 0) || (vorsitz = .dagegen && a.dagegen = 0) then none
  else if a.mitglieder < 2 * a.dafuer then some .ja
  else if a.dafuer = a.dagegen && vorsitz = .dafuer then some (if 2 * a.dafuer = a.mitglieder then .ja else .offen)
  else some .nein

/-- **§ 28 Z 3:** Kann ein Organ mit mindestens drei Mitgliedern schriftlich beschließen? Nur wenn niemand widerspricht. `none` bei kleineren Organen.
    * @key p28/z3 -/
def schriftlichMoeglich (mitglieder widersprechende : Nat) : Option Ausgang :=
  if mitglieder < 3 || mitglieder < widersprechende then none else some (if widersprechende = 0 then .besteht else .ausgeschlossen)

/-! ## Sätze und Beispiele -/

private def begunstigter : Aufsichtsrat.Mitglied := ⟨true, false, .begunstigterOderAngehoeriger, 0⟩

private def beraet : Beiratsbefugnisse := ⟨.nein, .nein, .nein⟩

/-- **§ 14 Abs 2, OGH RS0107655 und 6 Ob 42/09h:** Ein Beirat nur aus Begünstigten ist möglich, wenn er bloß berät. Hat er Aufgaben wie ein Aufsichtsrat, setzt er die
    Vergütung des Vorstands fest oder kann er ihn frei abberufen, nicht. Was nur in der Zusatzurkunde steht, macht kein Organ. -/
theorem psg_beirat :
    let drei : List Aufsichtsrat.Mitglied := [begunstigter, begunstigter, begunstigter]
    beiratsbesetzungZulaessig beraet (kt 2026 3 2) drei = some .ja ∧
    beiratsbesetzungZulaessig { beraet with aufsichtsratsaehnlich := .ja } (kt 2026 3 2) drei = some .nein ∧
    beiratsbesetzungZulaessig { beraet with beruftOhneWichtigenGrundAb := .ja } (kt 2026 3 2) drei = some .nein ∧
    beiratsbesetzungZulaessig { beraet with bestimmtVorstandsverguetung := .ja } (kt 2026 3 2) drei = some .nein ∧
    beiratsbesetzungZulaessig { beraet with aufsichtsratsaehnlich := .offen } (kt 2026 3 2) drei = some .offen ∧
    beiratsbesetzungZulaessig ⟨.ja, .ja, .ja⟩ (kt 2026 3 2) [begunstigter, { begunstigter with lager := .unabhaengig }] = some .ja ∧
    beiratsbesetzungZulaessig beraet (kt 1993 9 1) drei = some .ja ∧ beiratsbesetzungZulaessig beraet (kt 1993 8 31) drei = none ∧
    istWeiteresOrgan .ja .ja = .ja ∧ istWeiteresOrgan .nein .ja = .nein ∧ istWeiteresOrgan .ja .nein = .nein ∧ istWeiteresOrgan .ja .offen = .offen := by
  decide

/-- **§ 14 Abs 3:** Bei vier Mitgliedern reichen drei Stimmen gegen eine. Bei drei Mitgliedern genügt eine Gegenstimme zum Nein. Stimmt nur einer
    von dreien ab oder kommt es auf eine Enthaltung an, ist es offen. -/
theorem psg_abberufung_mehrheit :
    (Abstimmung.mk 4 3 1 0).reichtFuerAbberufung = .ja ∧ (Abstimmung.mk 4 2 1 0).reichtFuerAbberufung = .nein ∧ (Abstimmung.mk 4 2 0 2).reichtFuerAbberufung = .offen ∧
    (Abstimmung.mk 4 3 0 1).reichtFuerAbberufung = .ja ∧ (Abstimmung.mk 7 5 2 0).reichtFuerAbberufung = .nein ∧ (Abstimmung.mk 8 6 2 0).reichtFuerAbberufung = .ja ∧
    (Abstimmung.mk 8 3 1 0).reichtFuerAbberufung = .ja ∧ (Abstimmung.mk 3 2 1 0).reichtFuerAbberufung = .nein ∧ (Abstimmung.mk 3 3 0 0).reichtFuerAbberufung = .ja ∧
    (Abstimmung.mk 3 2 0 1).reichtFuerAbberufung = .offen ∧ (Abstimmung.mk 1 1 0 0).reichtFuerAbberufung = .ja ∧ (Abstimmung.mk 4 0 0 0).reichtFuerAbberufung = .nein ∧
    (Abstimmung.mk 3 0 0 0).reichtFuerAbberufung = .nein ∧ (Abstimmung.mk 3 1 0 0).reichtFuerAbberufung = .offen ∧ (Abstimmung.mk 3 1 1 0).reichtFuerAbberufung = .nein ∧ (Abstimmung.mk 8 3 1 1).reichtFuerAbberufung = .offen := by
  decide

/-- **§ 14 Abs 4:** Zwei von vier Stimmen dürfen Begünstigte haben, drei nicht. Bei grober Pflichtverletzung zählt das nicht. -/
theorem psg_abberufung_begunstigte :
    zuVieleStimmenDerBegunstigten (.anderer .ja) 2 4 = false ∧ zuVieleStimmenDerBegunstigten (.anderer .ja) 3 4 = true ∧
    zuVieleStimmenDerBegunstigten .inStiftungserklaerungVorgesehen 3 4 = true ∧ zuVieleStimmenDerBegunstigten .grobePflichtverletzung 4 4 = false ∧
    zuVieleStimmenDerBegunstigten (.erfolgloseExekutionen 1) 4 4 = true ∧ zuVieleStimmenDerBegunstigten (.erfolgloseExekutionen 2) 4 4 = false := by
  decide

/-- **§ 14 Abs 3 und 4, OGH RS0115029:** Alle Voraussetzungen müssen zusammenkommen. Ohne sachlichen Grund hilft auch Einstimmigkeit nicht, weder heute noch vor 2011. -/
theorem psg_abberufung_beirat :
    let alle : Abstimmung := ⟨4, 4, 0, 0⟩
    abberufungDurchOrgan (kt 2026 3 2) true .grobePflichtverletzung .ja alle 4 = some .besteht ∧
    abberufungDurchOrgan (kt 2026 3 2) true (.anderer .ja) .ja alle 3 = some .ausgeschlossen ∧ abberufungDurchOrgan (kt 2026 3 2) true (.anderer .ja) .ja alle 2 = some .besteht ∧
    abberufungDurchOrgan (kt 2026 3 2) true (.anderer .nein) .nein alle 0 = some .ausgeschlossen ∧ abberufungDurchOrgan (kt 2010 12 30) true (.anderer .nein) .nein alle 0 = some .ausgeschlossen ∧
    abberufungDurchOrgan (kt 2010 12 30) true (.anderer .ja) .ja alle 3 = some .offen ∧ abberufungDurchOrgan (kt 2010 12 31) true (.anderer .ja) .ja alle 3 = some .ausgeschlossen ∧
    abberufungDurchOrgan (kt 2026 3 2) false .grobePflichtverletzung .ja alle 0 = some .ausgeschlossen ∧
    abberufungDurchOrgan (kt 1993 9 1) true .grobePflichtverletzung .ja alle 0 = some .offen ∧ abberufungDurchOrgan (kt 1993 8 31) true .grobePflichtverletzung .ja alle 0 = none ∧
    abberufungDurchOrgan (kt 2026 3 2) true .grobePflichtverletzung .ja ⟨4, 2, 2, 0⟩ 0 = some .ausgeschlossen ∧
    abberufungDurchOrgan (kt 2026 3 2) true .grobePflichtverletzung .offen alle 0 = some .offen ∧
    abberufungDurchOrgan (kt 2026 3 2) true .grobePflichtverletzung .ja ⟨4, 4, 1, 0⟩ 0 = none ∧ abberufungDurchOrgan (kt 2026 3 2) true .grobePflichtverletzung .ja alle 5 = none ∧
    abberufungDurchOrgan (kt 2026 3 2) true .grobePflichtverletzung .ja ⟨4, 3, 0, 2⟩ 0 = none ∧
    abberufungDurchOrgan (kt 2026 3 2) true .grobePflichtverletzung .ja ⟨1, 1, 0, 0⟩ 0 = some .besteht ∧
    abberufungDurchOrgan (kt 2026 3 2) true .grobePflichtverletzung .ja ⟨0, 0, 0, 0⟩ 0 = none := by
  decide

/-- **§ 27 Abs 1:** Fehlt im Vorstand das dritte Mitglied, bestellt es das Gericht. Soll das ein Beirat tun, kommt das Gericht erst, wenn er untätig bleibt. Beim Aufsichtsrat
    bestellt immer das Gericht. -/
theorem psg_gericht_bestellt :
    gerichtMussBestellen 3 2 false .niemand = .besteht ∧ gerichtMussBestellen 3 3 false .niemand = .nichtGeregelt ∧ gerichtMussBestellen 3 2 false .anderer = .nichtGeregelt ∧
    gerichtMussBestellen 3 2 false .andererUntaetig = .besteht ∧ gerichtMussBestellen 3 2 true .anderer = .besteht := by
  decide

/-- **§ 27 Abs 2:** Grobe Pflichtverletzung, Unfähigkeit, Insolvenz und zwei erfolglose Exekutionen sind wichtige Gründe, ebenso, was die Stiftungserklärung nennt. Bei
    anderem kommt es auf den Einzelfall an. -/
theorem psg_wichtiger_grund :
    gerichtMussAbberufen [.grobePflichtverletzung] = .besteht ∧ gerichtMussAbberufen [.unfaehigkeit] = .besteht ∧ gerichtMussAbberufen [.insolvenzEroeffnet] = .besteht ∧
    gerichtMussAbberufen [.insolvenzAbgewiesen] = .besteht ∧ gerichtMussAbberufen [.erfolgloseExekutionen 2] = .besteht ∧ gerichtMussAbberufen [.erfolgloseExekutionen 1] = .offen ∧
    gerichtMussAbberufen [.erfolgloseExekutionen 0] = .nichtGeregelt ∧ gerichtMussAbberufen [.inStiftungserklaerungVorgesehen] = .besteht ∧
    gerichtMussAbberufen [.anderer .offen] = .offen ∧ gerichtMussAbberufen [.anderer .nein] = .nichtGeregelt ∧ gerichtMussAbberufen [] = .nichtGeregelt ∧
    gerichtMussAbberufen [.anderer .nein, .unfaehigkeit] = .besteht ∧ gerichtMussAbberufen [.unfaehigkeit, .anderer .nein] = .besteht := by
  decide

/-- **§ 27 Abs 2, OGH 6 Ob 14/24p:** Wer vom Gericht abberufen ist, kann nicht am nächsten Tag wieder bestellt werden, solange der Grund besteht. Fällt er weg, steht § 27 der
    Bestellung nicht mehr entgegen. -/
theorem psg_wiederbestellung :
    wiederbestellungWirksam .nein = .ausgeschlossen ∧ wiederbestellungWirksam .ja = .nichtGeregelt ∧ wiederbestellungWirksam .offen = .offen := by
  decide

/-- **§ 28 Z 2:** Im Vorstand mit fünf Mitgliedern braucht es drei Stimmen, auch wenn nur drei kommen. Bei zwei zu zwei unter vieren entscheidet der Vorsitz. -/
theorem psg_beschluss :
    (Abstimmung.mk 5 3 0 0).gefasst .keine = some .ja ∧ (Abstimmung.mk 5 2 1 0).gefasst .dafuer = some .nein ∧ (Abstimmung.mk 4 2 2 0).gefasst .dafuer = some .ja ∧
    (Abstimmung.mk 4 2 2 0).gefasst .dagegen = some .nein ∧ (Abstimmung.mk 4 2 2 0).gefasst .keine = some .nein ∧ (Abstimmung.mk 5 2 2 1).gefasst .dafuer = some .offen ∧
    (Abstimmung.mk 5 2 2 1).gefasst .dagegen = some .nein ∧ (Abstimmung.mk 4 2 1 1).gefasst .dafuer = some .nein ∧ (Abstimmung.mk 3 2 1 0).gefasst .dagegen = some .ja ∧
    (Abstimmung.mk 2 2 0 0).gefasst .dafuer = none ∧ (Abstimmung.mk 3 0 1 0).gefasst .dafuer = none ∧ (Abstimmung.mk 3 1 0 0).gefasst .dagegen = none ∧
    (Abstimmung.mk 3 3 1 0).gefasst .dafuer = none := by
  decide

/-- **§ 28 Z 3:** Widerspricht ein Mitglied, muss es eine Sitzung geben. -/
theorem psg_beschluss_schriftlich :
    schriftlichMoeglich 3 0 = some .besteht ∧ schriftlichMoeglich 3 1 = some .ausgeschlossen ∧ schriftlichMoeglich 2 0 = none ∧ schriftlichMoeglich 3 4 = none ∧
    schriftlichMoeglich 3 3 = some .ausgeschlossen := by
  decide

/-- **§ 28 Z 1:** Ein Vorstand aus drei Mitgliedern braucht einen Vorsitz und eine Stellvertretung aus den eigenen Reihen. -/
theorem psg_vorsitz :
    maengelDesVorsitzes 3 ⟨.ausDerMitte, 1, 1⟩ = some [] ∧ maengelDesVorsitzes 3 ⟨.ausDerMitte, 0, 0⟩ = some [.keinStellvertreter] ∧
    maengelDesVorsitzes 3 ⟨.keiner, 1, 1⟩ = some [.keinVorsitzender] ∧ maengelDesVorsitzes 2 ⟨.keiner, 0, 0⟩ = none := by
  decide

end AustrianLawLean.PSG.Organe
