import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# K-ChG: Kostenersatz (§§ 19, 19a, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Abruf vom 29. Dezember 2026 (Gesetzesnummer 20000218). § 19 (`LKT40018042`, seit 1. 5. 2023), § 19a
(`LKT40015487`, seit 3. 3. 2021), § 20 (`LKT40015199`, seit 1. 1. 2021).

## Geltungsbeginn

`ersatzBezieher` gibt für Leistungen vor dem 1. 5. 2023 `none` (Beginn der gelesenen Fassung des § 19), `fristEnde` für
Leistungsjahre vor 2023. Für Leistungen bis zum Inkrafttreten des LGBl 23/2021 (3. 3. 2021) gelten nach Anlage 1 die alten
Bestimmungen: `uebergangErfasst` und `geschenknehmerErsatz` sind bei einem Leistungsbeginn vor dem 1. 4. 2021 `offen`.
`ersatzErben` gibt wie `ersatzBezieher` für Leistungen vor dem 1. 5. 2023 `none`. `unterhaltsErsatz`, `uebergangHoehe`,
`nothilfeErfasst` und `nothilfeHoehe` prüfen kein Datum der Leistung und geben den geltenden Wortlaut. Die Hemmung von Fristen im Frühjahr 2020 (COVID-19-Gesetze) braucht das Modell nicht: Es rechnet
keine Frist, die in diese Zeit fällt.

## Lesarten

* Die „letzten 36 Monate“ (§ 19 Abs 1) sagen nicht, ab welchem Tag zurückgerechnet wird: die Kosten darin sind Eingabe.
* „nach Ablauf von drei Jahren nach Ende der Leistung“ (Abs 1 lit b): Der Jahrestag zählt noch dazu.
* § 19a Abs 1: „seit Ablauf des Jahres“: letzter Tag ist der 31. Dezember des dritten Folgejahres; fällt er auf einen freien
  Tag, ist bis zum nächsten Werktag `offen` (Verjährungsfrist, nicht still verschoben).
* § 19a Abs 1 zweiter Halbsatz: Bei Schenkung endet die Frist drei Jahre nach der Schenkung, dem Wortlaut nach auch dann, wenn
  die Leistung erst später erbracht wird. Endet diese Frist schon vor dem Ende des Leistungsjahres, ist nach ihr bis zum
  allgemeinen Ende (31. 12. drei Jahre danach) `offen`: Der Anspruch entsteht erst mit der Leistung, was der Satz dafür
  anordnet, sagt er nicht.
* § 19 Abs 3: Ersatz aus Unterhalt besteht nur „im Rahmen der sie treffenden Verpflichtungen“. Ob der Unterhaltsanspruch
  besteht und nach den wirtschaftlichen Verhältnissen und Sorgepflichten (§ 19a Abs 2) reicht, ist die Wertung
  `unterhaltspflicht`; ohne sie ist das Ergebnis nie `ja`.
* § 19 Abs 2: Satz 1 lässt die Pflicht auch bei erst nachträglich bekanntem Einkommen oder Vermögen (lit c, d) auf den Nachlass
  übergehen, Satz 2 nennt als Grenze nur das „innerhalb der Frist“ erworbene Vermögen. In diesem Fall ist `ersatzErben` `none`,
  soweit das Erworbene die Grenze senken würde.
* Die „sechs Monate vor Erstattung der Anzeige“ (§ 19 Abs 6) und die Monate des § 20 Abs 2 werden nach der Zahl des Tages
  zurückgerechnet; ist der Tag der letzte des Monats, ist der Zeitraum bis zum letzten Tag des Zielmonats `offen`.

## Befunde

* **§ 19a Abs 1 nennt § 19 Abs 1 lit d nicht.** Die Drei-Jahres-Grenze gilt nach dem Wortlaut für Ansprüche nach § 19 Abs 1 lit b
  und c, Abs 2, 3, 4 und 7. Ansprüche wegen nachträglich bekannten hinreichenden Einkommens (lit d) sind nicht genannt
  (`fristEnde .litd = none`: keine Frist in § 19a, nicht ‚keine Frist‘).
* **Vermögen aus eigener Erwerbstätigkeit muss nicht zurückgezahlt werden** (Abs 1 lit b), ebenso wenig das, was später als drei
  Jahre nach Ende der Leistung kommt.
* **Kinder, Enkel und Großeltern zahlen aus gesetzlichem Unterhalt nichts** (Abs 3a lit d Z 1), Eltern nichts für die Zeit nach der
  Volljährigkeit (Z 2).

## Fristen und Postlauf

§ 19a Abs 1 ist eine materielle Verjährungsfrist („nicht mehr gestellt werden“, mit Unterbrechung nach § 1497 ABGB): Der
Tag `gestellt` ist der Tag, an dem die Geltendmachung beim Verpflichteten oder bei der Behörde einlangt; § 33 Abs 3 AVG
(Postlauf) wird nicht angewendet (Lesart). § 19 Abs 6 rechnet ebenso vom Tag der Anzeige, die erst mit ihrem Einlangen beim
Dritten wirkt.

## Pflegeregress

§ 330a ASVG (Verfassungsbestimmung) verbietet im Rahmen der Sozialhilfe den Zugriff auf das Vermögen von in stationären
Pflegeeinrichtungen aufgenommenen Personen, deren Angehörigen, Erben und Geschenknehmern zur Abdeckung der Pflegekosten.
Stationäre Leistungen sind nach § 19 Abs 2a ohnehin vom Ersatz nach Abs 1 und 2 ausgenommen, und der Ersatz der
Geschenknehmer betrifft nur Leistungen nach § 8 (Lebensunterhalt). Ob § 330a die Ansprüche nach § 19 Abs 3 berührt, ist
nicht geprüft.

## Rechtsprechung

Abfrage nach dem Gesetzestitel (VwGH, LVwG, VfGH, Justiz) am 29. 12. 2026; zu den hier modellierten Bestimmungen keine
Entscheidung übernommen. Eine Abfrage je Paragraph fehlt.

## Nicht modelliert

* Die Kostenersatzansprüche, die nicht gesetzlicher Unterhalt sind, gegen „sonstige Personen“ (Abs 3): Umfang aus der jeweiligen
  Verpflichtung.
* Der Unterhaltsverzicht im Vergleich (Abs 3c), der Anspruchsübergang dem Grunde nach (Abs 4), die Rücksicht auf die
  wirtschaftlichen Verhältnisse (§ 19a Abs 2), Vereinbarung und Verwaltungsweg (Abs 4, 5), die Unterbrechung der Verjährung
  nach § 1497 ABGB.
* § 20 Abs 4 (Verwaltungsweg).
* @nicht-modelliert 20000218/p19/abs3b: entfallen
* @nicht-modelliert 20000218/p19/abs3c: Unterhaltsverzicht im Vergleich; Glaubhaftmachung, keine Rechenregel
* @nicht-modelliert 20000218/p19a/abs2: Bedachtnahme auf wirtschaftliche Verhältnisse; Wertung
* @nicht-modelliert 20000218/p19a/abs3: entfallen
* @nicht-modelliert 20000218/p19a/abs4: Vereinbarung mit Vergleichswirkung
* @nicht-modelliert 20000218/p19a/abs5: Verwaltungsweg
* @nicht-modelliert 20000218/p20@LKT40015199/abs4: Entscheidung im Verwaltungsweg
-/

-- Modultabelle: §§ 19, 19a, 20 K-ChG: Kostenersatz, Erben, Geschenknehmer, Fristen | `erben_hoechstens_nachlass`, `litd_keine_frist`

namespace AustrianLawLean.KtnChancG.Ersatz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der gelesenen Fassung des § 19. -/
def fassung19 : Datum := ⟨2023, 5, 1⟩

/-- Die Art des Leistungsbezugs (§ 19 Abs 1). -/
inductive Bezug where
  /-- Dauerleistungen (§ 7 Abs 5a). -/
  | dauerleistung
  /-- Aufeinanderfolgende Leistungen nach § 8. -/
  | paragraph8 (aufeinanderfolgende : Nat)
  /-- Leistungen nach §§ 12 oder 16 oder nicht stationäre nach § 13a: ausgenommen. -/
  | ausgenommen
  /-- Stationäre oder teilstationäre Leistungen nach §§ 13 oder 13a: ausgenommen (Abs 2a). -/
  | stationaer
  deriving Repr, DecidableEq

/-- Ist der Bezieher ersatzpflichtig dem Grunde nach (Abs 1 Eingang, Abs 2a)? -/
def erfasst : Bezug → Bool
  | .dauerleistung => true
  | .paragraph8 n => decide (3 ≤ n)
  | .ausgenommen => false
  | .stationaer => false

/-- Der Anlass nach § 19 Abs 1 (lit a ist entfallen). -/
inductive Anlass where
  /-- lit b: verwertbares Vermögen erlangt. -/
  | vermoegenErlangt (ausEigenerErwerbstaetigkeit : Bool) (endeLeistung erworben : Datum)
  /-- lit c: nachträglich bekannt: hatte oder hat hinreichendes Vermögen. -/
  | vermoegenBekannt
  /-- lit d: nachträglich bekannt: hatte oder hat hinreichendes Einkommen. -/
  | einkommenBekannt

/-- Ob der Anlass die Ersatzpflicht auslöst. Vermögen aus eigener Erwerbstätigkeit und nach drei Jahren seit Ende der Leistung
    erworbenes zählt bei lit b nicht. -/
def anlassTraegt : Anlass → Bool
  | .vermoegenErlangt eigen ende erworben => !eigen && Datum.le erworben (Datum.plusJahre ende 3)
  | _ => true

/-- **§ 19 Abs 1:** Ersatz in Cent, „wenn und insoweit“: höchstens die Kosten der letzten 36 Monate, höchstens das Vermögen oder
    Einkommen, das den Anlass gibt (`hinreichend`). `none` für Leistungen vor dem 1. 5. 2023.
    @key 20000218/p19/abs1
    @key 20000218/p19/abs2a -/
def ersatzBezieher (leistungSeit : Datum) (b : Bezug) (a : Anlass) (kosten36 hinreichend : Nat) : Option Nat :=
  if Datum.lt leistungSeit fassung19 then none
  else some (if erfasst b && anlassTraegt a then min kosten36 hinreichend else 0)

/-- **§ 19 Abs 2:** Die Pflicht zum Ersatz „für alle Leistungen nach Abs. 1“ geht auf den Nachlass über. Die Erben haften nur bis
    zum Wert des innerhalb der Frist erworbenen Vermögens und nur bis zur Höhe des Nachlasses. Ein Bezug, der nicht nach Abs 1
    ersatzpflichtig ist (§§ 12, 16, nicht stationär § 13a, weniger als drei Leistungen nach § 8), und stationäre Leistungen
    (Abs 2a) geben 0. `none` für Leistungen vor dem 1. 5. 2023 und wenn der Anspruch auf erst nachträglich Bekanntem beruht
    (lit c, d) und das Erworbene weniger wäre.
    @key 20000218/p19/abs2 -/
def ersatzErben (leistungSeit : Datum) (b : Bezug) (nachtraeglichBekannt : Bool) (kosten erworben nachlass : Nat) : Option Nat :=
  if Datum.lt leistungSeit fassung19 then none
  else if !erfasst b then some 0
  else if nachtraeglichBekannt && decide (erworben < min kosten nachlass) then none
  else some (min kosten (min erworben nachlass))

/-- Wer ist nach Abs 3 aus gesetzlichem Unterhalt ersatzpflichtig? -/
inductive Unterhaltspflichtiger where
  | kindEnkelOderGrosselternteil
  /-- Elternteil; die Kosten beziehen sich auf Leistungen nach der Volljährigkeit oder nicht. -/
  | elternteil (nachVolljaehrigkeit : Bool)
  /-- Andere gesetzlich Unterhaltspflichtige (etwa Ehegatten). -/
  | andere

/-- Die Umstände der Ausnahmen nach Abs 3a. -/
structure Unterhalt where
  wer : Unterhaltspflichtiger
  /-- lit a: wegen des Verhaltens des Menschen mit Behinderung sittlich nicht gerechtfertigt. -/
  sittlichNichtGerechtfertigt : Wertung
  /-- lit b: soziale Härte. -/
  sozialeHaerte : Wertung
  /-- lit c: einmalige Leistung. -/
  einmaligeLeistung : Bool
  /-- lit d Z 3: Leistung nach §§ 9 bis 16. -/
  paragraph9bis16 : Bool
  /-- Abs 3, § 19a Abs 2: Es besteht ein Unterhaltsanspruch, und er reicht nach den wirtschaftlichen Verhältnissen und den
      sonstigen Sorgepflichten. -/
  unterhaltspflicht : Wertung

/-- **§ 19 Abs 3 und 3a:** Besteht die Verpflichtung aus gesetzlichem Unterhalt (im Rahmen der Unterhaltspflicht)? `nein` durch
    jede Ausnahme und ohne Unterhaltspflicht, `offen`, solange lit a, b oder die Unterhaltspflicht offen ist.
    @key 20000218/p19/abs3
    @key 20000218/p19/abs3a -/
def unterhaltsErsatz (u : Unterhalt) : Wertung :=
  let fest : Bool := u.einmaligeLeistung || u.paragraph9bis16 ||
    (match u.wer with
     | .kindEnkelOderGrosselternteil => true
     | .elternteil n => n
     | .andere => false)
  if fest then .nein else u.unterhaltspflicht.und (u.sittlichNichtGerechtfertigt.oder u.sozialeHaerte).nicht

/-- Der Tag `n` Monate vor `d`, mit Untergrenze und Obergrenze. Die Obergrenze weicht ab, wenn `d` der letzte Tag seines Monats
    ist und der Zielmonat länger. -/
def monateZurueck (d : Datum) (n : Nat) : Datum × Datum :=
  let unten := Datum.plusMonate ⟨d.jahr - 1, d.monat, d.tag⟩ (12 - n)
  let oben : Datum :=
    if d.tag = Datum.tageImMonat d.jahr d.monat then ⟨unten.jahr, unten.monat, Datum.tageImMonat unten.jahr unten.monat⟩
    else unten
  (unten, oben)

/-- Liegt `tag` innerhalb der letzten `n` Monate vor `stichtag`? -/
def innerhalbMonate (stichtag tag : Datum) (n : Nat) : Wertung :=
  if Datum.le (monateZurueck stichtag n).2 tag then .ja
  else if Datum.lt tag (monateZurueck stichtag n).1 then .nein
  else .offen

/-- **§ 19 Abs 6:** Geht der Anspruch für Aufwendungen am Tag `aufwand` durch die Anzeige auf das Land über (wirksam mit Einlangen
    beim Dritten)? Ab der Erbringung der Leistung, höchstens aber sechs Monate vor Erstattung der Anzeige (`erstattet`), bis zur
    Beendigung der Leistungserbringung (`ende`, `none`: läuft noch).
    @key 20000218/p19/abs6 -/
def uebergangErfasst (leistungsbeginn erstattet : Datum) (ende : Option Datum) (aufwand : Datum) : Wertung :=
  if Datum.lt leistungsbeginn ⟨2021, 4, 1⟩ then .offen
  else if Datum.lt aufwand leistungsbeginn then .nein
  else if (ende.map fun e => Datum.lt e aufwand) == some true then .nein
  else innerhalbMonate erstattet aufwand 6

/-- **§ 19 Abs 5 und 4:** Der Übergang darf nur insoweit bewirkt werden, als bei rechtzeitiger Leistung des Verpflichteten die
    Leistung nicht oder nicht im erbrachten Umfang gewährt worden wäre, und höchstens bis zur Höhe der Aufwendungen.
    @key 20000218/p19/abs4
    @key 20000218/p19/abs5 -/
def uebergangHoehe (anspruch aufwendungen ersparteLeistung : Nat) : Nat := min anspruch (min aufwendungen ersparteLeistung)

/-- **§ 19 Abs 7 und 8:** Ersatz durch Geschenknehmer (oder Erwerber um eine grob unangemessene Gegenleistung) für Leistungen nach
    § 8: Zuwendung innerhalb von drei Jahren vor Beginn, während oder innerhalb von drei Jahren nach der Inanspruchnahme. Genau
    drei Jahre davor oder danach ist `offen` (wie bei § 6a Abs 5). `zuwendungErfasst` sagt, ob geschenkt (auch auf den Todesfall) oder nur gegen eine in grobem
    Missverhältnis stehende Gegenleistung übertragen wurde. Die drei Gründe des Abs 8 heben die Pflicht je für sich auf.
    @key 20000218/p19/abs7
    @key 20000218/p19/abs8 -/
def geschenknehmerErsatz (beginn ende zuwendung : Datum)
    (zuwendungErfasst glaubhaftOhneAbsicht sozialeHaerte unverhaeltnismaessig : Wertung) : Wertung :=
  if Datum.lt beginn ⟨2021, 4, 1⟩ then .offen
  else if Datum.lt (Datum.plusJahre zuwendung 3) beginn || Datum.lt (Datum.plusJahre ende 3) zuwendung then .nein
  else
    let jahrestag : Wertung :=
      if Datum.plusJahre zuwendung 3 = beginn ∨ Datum.plusJahre ende 3 = zuwendung then .offen else .ja
    jahrestag.und (zuwendungErfasst.und (glaubhaftOhneAbsicht.oder (sozialeHaerte.oder unverhaeltnismaessig)).nicht)

/-- Die Ansprüche, für die § 19a Abs 1 eine Grenze nennt, und lit d, die er nicht nennt. -/
inductive Anspruch where
  | litb
  | litc
  | litd
  | nachlass
  | dritte
  | geschenknehmer
  deriving DecidableEq, Repr

/-- **§ 19a Abs 1:** Rechnerisch letzter Tag, an dem der Anspruch gestellt werden kann: 31. Dezember drei Jahre nach dem Jahr der
    Leistung nach § 8; für den Geschenknehmer bei Schenkung oder Übertragung drei Jahre nach ihr (`schenkung`; bei den
    anderen Ansprüchen unbeachtlich). `none` für lit d: § 19a nennt keine Frist;
    `none` auch für Leistungsjahre vor 2023 und Schenkungen vor dem 1. 5. 2020 (nicht geprüft, Frühjahr 2020).
    @key 20000218/p19a/abs1 -/
def fristEnde (a : Anspruch) (leistungsjahr : Nat) (schenkung : Option Datum) : Option Datum :=
  if leistungsjahr < 2023 then none
  else match a, schenkung with
    | .litd, _ => none
    | .geschenknehmer, some s => if Datum.lt s ⟨2020, 5, 1⟩ then none else some (Datum.plusJahre s 3)
    | _, _ => some ⟨leistungsjahr + 3, 12, 31⟩

/-- Kann der Anspruch am Tag `gestellt` (Einlangen) noch gestellt werden? `none` für lit d. Fällt das rechnerische Ende auf einen
    freien Tag, ist bis zum nächsten Werktag `offen`. Endet die Frist nach der Schenkung schon vor dem 31. 12. des
    Leistungsjahres, ist nach ihr bis zum allgemeinen Ende `offen` (Lesart im Kopf). -/
def rechtzeitigGestellt (a : Anspruch) (leistungsjahr : Nat) (schenkung : Option Datum) (gestellt : Datum) : Option Wertung :=
  (fristEnde a leistungsjahr schenkung).map fun e =>
    match Fristende.rechtzeitigMitOderOhneVerschiebung e gestellt with
    | .ja => .ja
    | w =>
        if Datum.lt e ⟨leistungsjahr, 12, 31⟩ then
          (match Fristende.rechtzeitigMitOderOhneVerschiebung ⟨leistungsjahr + 3, 12, 31⟩ gestellt with
           | .nein => .nein
           | _ => .offen)
        else w

/-- **§ 20 Abs 2 und 3:** Kosten einer dringend ohne Benachrichtigung geleisteten Hilfe: ersetzbar die innerhalb von drei Monaten
    (Krankenanstalt: fünf) vor der Geltendmachung entstandenen Kosten; später entstandene nur, soweit sie vor der Entscheidung
    aufgewendet wurden (`vorEntscheidung`). `dringend` ist die Voraussetzung des Abs 1: so dringend, dass die Behörde nicht vorher
    benachrichtigt werden konnte.
    @key 20000218/p20@LKT40015199/abs1
    @key 20000218/p20@LKT40015199/abs2 -/
def nothilfeErfasst (dringend : Wertung) (geltendmachung entstanden : Datum) (krankenanstalt vorEntscheidung : Bool) : Wertung :=
  dringend.und <|
    if Datum.lt geltendmachung entstanden then (if vorEntscheidung then .ja else .nein)
    else innerhalbMonate geltendmachung entstanden (if krankenanstalt then 5 else 3)

/-- Abs 3: höchstens der Betrag, der bei Leistung durch den Träger selbst angefallen wäre.
    @key 20000218/p20@LKT40015199/abs3 -/
def nothilfeHoehe (kosten traegerKosten : Nat) : Nat := min kosten traegerKosten

/-! ## Sätze -/

/-- Die Erben haften nie über den Nachlass hinaus. -/
theorem erben_hoechstens_nachlass (l : Datum) (bz : Bezug) (b : Bool) (k e n x : Nat)
    (h : ersatzErben l bz b k e n = some x) : x ≤ n ∧ x ≤ e := by
  unfold ersatzErben at h
  split at h
  · cases h
  · split at h
    · injection h; omega
    · split at h
      · cases h
      · injection h; omega

/-- Ein Bezug, der nicht nach Abs 1 ersatzpflichtig ist, belastet auch die Erben nicht. -/
theorem erben_nicht_erfasst (l : Datum) (bz : Bezug) (b : Bool) (k e n : Nat) (hl : Datum.lt l fassung19 = false)
    (h : erfasst bz = false) : ersatzErben l bz b k e n = some 0 := by
  simp [ersatzErben, hl, h]

/-- Vermögen aus eigener Erwerbstätigkeit löst nach lit b keine Ersatzpflicht aus. -/
theorem erwerb_eigen_kein_ersatz (l ende erw : Datum) (b : Bezug) (k h : Nat) (hl : Datum.lt l fassung19 = false) :
    ersatzBezieher l b (.vermoegenErlangt true ende erw) k h = some 0 := by
  simp [ersatzBezieher, hl, anlassTraegt]

/-- § 19a nennt für lit d keine Frist: die Funktion sagt nichts. -/
theorem litd_keine_frist (j : Nat) (s : Option Datum) : fristEnde .litd j s = none := by
  unfold fristEnde; split <;> cases s <;> rfl

/-- Für stationäre Leistungen gibt es keinen Ersatz nach § 19 Abs 1 (Abs 2a; die Ansprüche nach Abs 3 und 7 bleiben). -/
theorem stationaer_kein_ersatz (l : Datum) (a : Anlass) (k h : Nat) (hl : Datum.lt l fassung19 = false) :
    ersatzBezieher l .stationaer a k h = some 0 := by
  simp [ersatzBezieher, hl, erfasst]

/-! ## Beispiele -/

example : ersatzBezieher ⟨2027, 1, 1⟩ (.paragraph8 3) .vermoegenBekannt 500000 300000 = some 300000 := by decide
example : ersatzBezieher ⟨2027, 1, 1⟩ (.paragraph8 2) .vermoegenBekannt 500000 300000 = some 0 := by decide
example : ersatzBezieher ⟨2027, 1, 1⟩ .dauerleistung .einkommenBekannt 200000 300000 = some 200000 := by decide
example : ersatzBezieher ⟨2023, 4, 30⟩ .dauerleistung .vermoegenBekannt 1 1 = none := by decide
/-- Ende der Leistung 31. 8. 2027: Erwerb am 31. 8. 2030 zählt, am 1. 9. 2030 nicht. -/
example : anlassTraegt (.vermoegenErlangt false ⟨2027, 8, 31⟩ ⟨2030, 8, 31⟩) = true := by decide
example : anlassTraegt (.vermoegenErlangt false ⟨2027, 8, 31⟩ ⟨2030, 9, 1⟩) = false := by decide
example : ersatzErben ⟨2027, 1, 1⟩ .dauerleistung false 900000 500000 300000 = some 300000 := by decide
example : ersatzErben ⟨2023, 5, 1⟩ (.paragraph8 3) false 100000 500000 300000 = some 100000 := by decide
example : ersatzErben ⟨2027, 1, 1⟩ .dauerleistung true 900000 0 300000 = none := by decide
example : ersatzErben ⟨2027, 1, 1⟩ .dauerleistung true 100000 100000 300000 = some 100000 := by decide
example : ersatzErben ⟨2027, 1, 1⟩ .stationaer false 900000 500000 300000 = some 0 := by decide
example : ersatzErben ⟨2027, 1, 1⟩ .ausgenommen false 900000 500000 300000 = some 0 := by decide
example : ersatzErben ⟨2027, 1, 1⟩ (.paragraph8 2) false 900000 500000 300000 = some 0 := by decide
example : ersatzErben ⟨2023, 4, 30⟩ .dauerleistung false 900000 500000 300000 = none := by decide

example : unterhaltsErsatz ⟨.andere, .nein, .nein, false, false, .ja⟩ = .ja := by decide
example : unterhaltsErsatz ⟨.kindEnkelOderGrosselternteil, .nein, .nein, false, false, .ja⟩ = .nein := by decide
example : unterhaltsErsatz ⟨.elternteil true, .nein, .nein, false, false, .ja⟩ = .nein := by decide
example : unterhaltsErsatz ⟨.elternteil false, .nein, .nein, false, false, .ja⟩ = .ja := by decide
example : unterhaltsErsatz ⟨.andere, .offen, .nein, false, false, .ja⟩ = .offen := by decide
example : unterhaltsErsatz ⟨.andere, .offen, .ja, false, false, .ja⟩ = .nein := by decide
example : unterhaltsErsatz ⟨.andere, .nein, .nein, true, false, .ja⟩ = .nein := by decide
example : unterhaltsErsatz ⟨.andere, .nein, .nein, false, true, .ja⟩ = .nein := by decide
example : unterhaltsErsatz ⟨.andere, .nein, .nein, false, false, .offen⟩ = .offen := by decide
example : unterhaltsErsatz ⟨.andere, .nein, .nein, false, false, .nein⟩ = .nein := by decide
example : unterhaltsErsatz ⟨.kindEnkelOderGrosselternteil, .nein, .nein, false, false, .offen⟩ = .nein := by decide

/-- Anzeige am 15. 9. 2027: Aufwand ab 15. 3. 2027 erfasst. -/
example : uebergangErfasst ⟨2026, 1, 1⟩ ⟨2027, 9, 15⟩ none ⟨2027, 3, 15⟩ = .ja := by decide
example : uebergangErfasst ⟨2026, 1, 1⟩ ⟨2027, 9, 15⟩ none ⟨2027, 3, 14⟩ = .nein := by decide
/-- Anzeige am 30. 9. 2027 (Monatsletzter): 30. 3. bis 31. 3. ist offen. -/
example : uebergangErfasst ⟨2026, 1, 1⟩ ⟨2027, 9, 30⟩ none ⟨2027, 3, 30⟩ = .offen := by decide
example : uebergangErfasst ⟨2026, 1, 1⟩ ⟨2027, 9, 30⟩ none ⟨2027, 3, 31⟩ = .ja := by decide
/-- Vor Beginn der Leistung geht nichts über. -/
example : uebergangErfasst ⟨2027, 9, 1⟩ ⟨2027, 9, 15⟩ none ⟨2027, 8, 31⟩ = .nein := by decide
/-- Nach Ende der Leistungserbringung entsteht nichts mehr, das übergehen könnte. -/
example : uebergangErfasst ⟨2026, 1, 1⟩ ⟨2027, 9, 15⟩ (some ⟨2027, 4, 30⟩) ⟨2027, 5, 1⟩ = .nein := by decide
example : uebergangHoehe 100000 80000 50000 = 50000 := by decide

example : geschenknehmerErsatz ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2024, 1, 2⟩ .ja .nein .nein .nein = .ja := by decide
example : geschenknehmerErsatz ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2024, 1, 1⟩ .ja .nein .nein .nein = .offen := by decide
example : geschenknehmerErsatz ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2023, 12, 31⟩ .ja .nein .nein .nein = .nein := by decide
example : geschenknehmerErsatz ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2030, 7, 1⟩ .ja .nein .nein .nein = .nein := by decide
example : geschenknehmerErsatz ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 1⟩ .ja .nein .ja .nein = .nein := by decide

/-- Leistung im Jahr 2027: 31. 12. 2030 ist ein Dienstag, danach nicht mehr. -/
example : fristEnde .litb 2027 none = some ⟨2030, 12, 31⟩ := by decide
example : rechtzeitigGestellt .litb 2027 none ⟨2030, 12, 31⟩ = some .ja := by decide +kernel
example : rechtzeitigGestellt .litb 2027 none ⟨2031, 1, 1⟩ = some .nein := by decide +kernel
example : rechtzeitigGestellt .litd 2027 none ⟨2040, 1, 1⟩ = none := by decide
example : fristEnde .litb 2022 none = none := by decide
example : fristEnde .dritte 2027 (some ⟨2024, 1, 1⟩) = some ⟨2030, 12, 31⟩ := by decide
example : fristEnde .geschenknehmer 2023 (some ⟨2020, 4, 30⟩) = none := by decide
/-- Schenkung am 4. 5. 2027: die Frist endet drei Jahre danach (Samstag, 4. 5. 2030): bis Montag offen. -/
example : rechtzeitigGestellt .geschenknehmer 2027 (some ⟨2027, 5, 4⟩) ⟨2030, 5, 6⟩ = some .offen := by decide +kernel
example : rechtzeitigGestellt .geschenknehmer 2027 (some ⟨2027, 5, 4⟩) ⟨2030, 5, 7⟩ = some .nein := by decide +kernel
/-- Schenkung 1. 6. 2024, Leistung 2028: die Frist nach der Schenkung (1. 6. 2027) läge vor der Leistung. Danach ist `offen`,
    bis zum allgemeinen Ende am 31. 12. 2031. -/
example : rechtzeitigGestellt .geschenknehmer 2028 (some ⟨2024, 6, 1⟩) ⟨2027, 6, 1⟩ = some .ja := by decide +kernel
example : rechtzeitigGestellt .geschenknehmer 2028 (some ⟨2024, 6, 1⟩) ⟨2029, 1, 2⟩ = some .offen := by decide +kernel
example : rechtzeitigGestellt .geschenknehmer 2028 (some ⟨2024, 6, 1⟩) ⟨2031, 12, 31⟩ = some .offen := by decide +kernel
example : rechtzeitigGestellt .geschenknehmer 2028 (some ⟨2024, 6, 1⟩) ⟨2032, 1, 2⟩ = some .nein := by decide +kernel
/-- Endet die Frist nach der Schenkung erst im Leistungsjahr am 31. 12. oder später, gilt sie. -/
example : rechtzeitigGestellt .geschenknehmer 2027 (some ⟨2024, 12, 31⟩) ⟨2028, 1, 4⟩ = some .nein := by decide +kernel
example : rechtzeitigGestellt .geschenknehmer 2027 (some ⟨2024, 12, 30⟩) ⟨2028, 1, 4⟩ = some .offen := by decide +kernel

example : nothilfeErfasst .ja ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ false false = .ja := by decide
example : nothilfeErfasst .ja ⟨2027, 6, 15⟩ ⟨2027, 3, 14⟩ false false = .nein := by decide
example : nothilfeErfasst .ja ⟨2027, 6, 15⟩ ⟨2027, 1, 15⟩ true false = .ja := by decide
example : nothilfeErfasst .ja ⟨2027, 6, 15⟩ ⟨2027, 7, 1⟩ false true = .ja := by decide
example : nothilfeErfasst .ja ⟨2027, 6, 15⟩ ⟨2027, 7, 1⟩ false false = .nein := by decide
example : geschenknehmerErsatz ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 1⟩ .offen .nein .nein .nein = .offen := by decide

example : nothilfeErfasst .nein ⟨2027, 6, 15⟩ ⟨2027, 6, 1⟩ false false = .nein := by decide
example : nothilfeHoehe 120000 100000 = 100000 := by decide

end AustrianLawLean.KtnChancG.Ersatz
