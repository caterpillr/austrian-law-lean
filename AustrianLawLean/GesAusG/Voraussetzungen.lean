import AustrianLawLean.AktG.HauptversammlungVerschmelzung221

/-!
# Gesellschafterausschluss: Wer darf ausschließen? (§§ 1, 4, 7, 9 und 10 GesAusG)

Fassung: RIS, Gesellschafter-Ausschlussgesetz (Gesetzesnummer `20004778`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 1 (`NOR40109030`), § 4 (`NOR40078148`), § 7 (`NOR40109033`), § 8 (`NOR40078152`), § 9 (`NOR40109034`), § 10 (`NOR40078154`), § 11 (`NOR40078155`), Art. 11 § 2 (`NOR40109035`).

Verwendet werden auch § 105 Abs 3 AktG (`NOR40130140`), § 189a Z 8 UGB (`NOR40275555`) und der frühere § 228 Abs 3 UGB (`NOR40069943`).

* **Neun Zehntel genügen.** Wer so viel an einer AG oder GmbH hält, kann die anderen gegen Geld hinausdrängen. Einen Grund braucht es nicht.
* **Es muss einer sein.** Drei Gesellschafter mit zusammen 90 Prozent können den vierten nicht ausschließen. Nur die Anteile eines Konzerns zählen zusammen, wenn er seit einem Jahr besteht.
* **Der Vertrag kann es verbieten.** Er kann auch eine höhere Quote verlangen. Beides lässt sich später nur mit allen Stimmen ändern, außer der Vertrag sagt etwas anderes.
* **Nach einem Übernahmeangebot** für alle Aktien geht es leichter: Dann zählen nur die Aktien mit Stimmrecht, und die Satzung kann es nicht verhindern. Dafür sind drei Monate Zeit.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 11 GesAusG (Justiz, VwGH), gelesen als Rechtssätze. Beim VfGH findet die Abfrage nach „GesAusG“ nichts, weil er „Gesellschafter-AusschlussG“ schreibt; mit diesem Kürzel sind es zwei Entscheidungen.

* **VfGH G 30/2017** (27. Juni 2018, `ECLI:AT:VFGH:2018:G30.2017`): Der Ausschluss aus einer GmbH verletzt weder das Eigentum noch die Gleichheit, und auch das Übergangsrecht des § 9 ist in Ordnung. Er dient effizienten Unternehmensstrukturen, und der Ausgeschlossene bekommt eine angemessene Abfindung, die ein Gericht überprüfen kann.
* **VfGH G 13/12** (5. März 2012): Ein Antrag direkt beim VfGH war unzulässig, weil schon ein Prozess über den Beschluss lief.
* **OGH RS0128590** (6 Ob 210/12v): Die neun Zehntel müssen am Tag des Beschlusses erreicht sein. Ob sie es schon waren, als der Ausschluss verlangt wurde, ist egal.
* **OGH RS0124448** (6 Ob 91/08p, zuletzt 6 Ob 56/20h): Der Beschluss »bedarf keiner sachlichen Rechtfertigung« (`GesAusG.Abfindung`).
* **OGH RS0133135** (6 Ob 56/20h): § 1 Abs 2 muss sich nicht an die Übernahmerichtlinie halten. Sie betrifft nur den Fall des § 7.

**Materialien** (1334 BlgNR XXII. GP, Erläuterungen zu BGBl. I Nr. 75/2006): ‚ein Ausschluss durch Mehrheitsbeschluss ist nicht zulässig‘. Verlangen kann den Ausschluss jeder im Konzern, der Anteile hält. Bei § 7 zählen eigene Aktien der Gesellschaft mit. Wer die Schwelle des § 7 verfehlt, kann sich auf § 1 stützen.

## Befunde

* **Mit 85 von 100 Aktien kann der Weg offen sein** (`gesausg_eigene_abziehen`): Eigene Anteile der Gesellschaft werden abgezogen. Hält sie 6, sind 85 von 94 mehr als neun Zehntel.
* **Neun Zehntel zusammen sind nicht neun Zehntel** (`gesausg_allein`): Anteile anderer Gesellschafter zählen nur im Konzern mit.

## Spannungen

### Nach den Erläuterungen kann der Vertrag nur die Schwelle erhöhen
**Art:** Materialien

**Wortlaut:** § 4 Abs 1 GesAusG sagt über den Vertrag, er „kann eine größere Mehrheit und weitere Erfordernisse vorsehen“ (`NOR40078148`).

**Materialien:** 1334 BlgNR XXII. GP, zu § 1: Abgesehen von einer höheren Schwelle können ‚keine zusätzlichen Bedingungen für die Gültigkeit des Beschlusses festgelegt werden‘.

**Modell:** `beschlussAngenommen` fragt nach der Sicht. Den Unterschied zeigt `gesausg_weitere_erfordernisse`.

### Nach den Erläuterungen zählt die Nachfrist des Übernahmeangebots nicht
**Art:** Materialien

**Wortlaut:** § 7 Abs 1 GesAusG verlangt den Beschluss „innerhalb von drei Monaten nach Ablauf der Angebotsfrist“ (`NOR40109033`). Das Übernahmegesetz gibt vielen Aktionären danach noch drei Monate Nachfrist (§ 19 Abs 3). In § 16 Abs 6 und 7 nennt es diese Nachfrist „Verlängerung der Angebotsfrist nach § 19 Abs. 3“ (`NOR40195747`). So gelesen endet die Angebotsfrist erst mit ihr.

**Materialien:** 1334 BlgNR XXII. GP, zu § 7: Das ist so zu verstehen, ‚dass der Ablauf der Nachfrist nicht abgewartet werden kann‘.

**Modell:** `inDreiMonaten` rechnet vom Ende der Angebotsfrist ohne die Nachfrist. Ein Beschluss, der nur mit der Nachfrist rechtzeitig wäre, ist `offen` (`gesausg_drei_monate`).

## Auslegung

* **§ 1 Abs 3:** Das Gesetz verweist auf § 228 Abs 3 UGB. Den gibt es seit 20. Juli 2015 nicht mehr (`site/fehler/gesausg-1-abs-3-verweis-228-ugb.md`). Das Modell liest den Verweis als § 189a Z 8 UGB: verbunden sind das Mutterunternehmen und alle seine Tochterunternehmen. Das ist eine Lesart. Ob Unternehmen verbunden sind, ist eine Eingabe.
* **§ 1 Abs 4 Satz 2:** Nennt der Vertrag eine Mehrheit unter drei Vierteln, ist das nicht erlaubt. Was dann gilt, sagt das Gesetz nicht (`offen`, wenn diese Mehrheit erreicht ist).
* **§ 7 Abs 1:** Die Satzung kann den Ausschluss nach § 7 nicht verhindern. Hat der Bieter das Angebot nach § 19 Abs 1b ÜbG verlängert, zählt das Ende der verlängerten Frist.
* **§ 7 Abs 4:** Die drei Monate stehen in § 105 Abs 3 AktG und gelten daher nur für die AG. Für die GmbH sagt das Gesetz nichts dergleichen (`nichtGeregelt`).
* **§ 9 Abs 2:** Es zählt der Tag der Einberufung, bei der GmbH auch der Tag, an dem die Unterlagen übersendet wurden. Liegt einer davon vor und der andere nach dem 1. August 2009, passen Satz 3 und Satz 4 zugleich, und das Modell gibt kein Ergebnis.

## Zeitlicher Bereich

Das Gesetz gilt seit 20. Mai 2006. `ausschlussMoeglich`, `inDreiMonaten` und `umfang7` geben für Beschlüsse davor kein Ergebnis, `dreiMonateHalten` keines für Einberufungen vor dem 1. August 2009. Die drei Monate des § 7 rechnet das Modell ohne Sonderregel für das Frühjahr 2020.

## Nicht modelliert

* @nicht-modelliert p4/abs1/satz2: Eigene Beschlüsse einzelner Aktiengattungen braucht es nicht; zu rechnen ist nichts.
* @nicht-modelliert p8/t1: Verweise auf andere Gesetze meinen deren geltende Fassung.
* @nicht-modelliert p11/t1: Vollziehung.
* @nicht-modelliert art11p2/t1: Hinweis auf eine umgesetzte Richtlinie.
* Was ein Übernahmeangebot ist und wann es endet (Übernahmegesetz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 4, 7, 9, 10 GesAusG, OGH RS0128590, RS0124448, RS0133135, VfGH G 30/2017 (Ausschluss von Gesellschaftern ab neun Zehnteln, Zusammenrechnung im Konzern, Verbot oder höhere Quote im Vertrag, Mehrheit, Ausschluss nach einem Übernahmeangebot) | `gesausg_neun_zehntel`, `gesausg_eigene_abziehen`, `gesausg_allein`, `gesausg_satzung`, `gesausg_satzung_aendern`, `gesausg_beschluss`, `gesausg_weitere_erfordernisse`, `gesausg_drei_monate`, `gesausg_uebernahme`, `gesausg_drei_monate_halten`, `gesausg_bieter`, `gesausg_uebergang`

namespace AustrianLawLean.GesAusG.Voraussetzungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-- Ab diesem Tag gilt das Gesetz (§ 9 Abs 1).
    * @key p9/abs1 -/
def geltung : Datum := ⟨2006, 5, 20⟩

/-! ## Neun Zehntel (§ 1 Abs 1 bis 3) -/

/-- **§ 1 Abs 3:** Die Anteile, die dem Hauptgesellschafter zählen: seine eigenen und die verbundener Unternehmen. Diese zählen nur, wenn die Verbindung im ganzen letzten Jahr vor dem Beschluss bestand (zweiter Wert).
    * @key p1/abs3 -/
def anteileMitVerbundenen (eigene : Nat) (verbundene : List (Nat × Bool)) : Nat :=
  eigene + ((verbundene.filter (·.2)).map (·.1)).sum

/-- **§ 1 Abs 2:** Gehören ihm am Tag des Beschlusses mindestens neun Zehntel? Anteile, die der Gesellschaft selbst gehören oder für ihre Rechnung gehalten werden (`eigene`), werden vom Kapital abgezogen, nach den Erläuterungen auch Aktien, die ihre Tochtergesellschaften halten. `none`, wenn die Zahlen nicht zusammenpassen.
    * @key p1/abs2/satz1
    * @key p1/abs2/satz2
    * @key p1/abs2/satz3 -/
def hauptgesellschafter (anteile eigene kapital : Nat) : Option Bool :=
  if kapital < anteile + eigene || decide (kapital ≤ eigene) then none else some (decide (9 * (kapital - eigene) ≤ 10 * anteile))

/-- Was der Vertrag oder die Satzung zum Ausschluss sagt. -/
inductive Vertrag where
  | nichts
  /-- Der Ausschluss ist verboten. -/
  | verboten
  /-- Es braucht eine höhere Quote als neun Zehntel (Zähler, Nenner). -/
  | quote (zaehler nenner : Nat)
  deriving DecidableEq, Repr

/-- **§ 1 Abs 1 und Abs 4 Satz 1:** Kann die Versammlung den Ausschluss beschließen? Er muss verlangt sein (`verlangt`), die neun Zehntel müssen erreicht sein, und der Vertrag darf nicht entgegenstehen. Gehört ihm schon alles, gibt es niemanden auszuschließen (`nichtGeregelt`). Eine alte Hürde, die nach § 10 gilt (`alteHuerdeGilt`), gehört in die Eingabe `v`. Mehrheit und Form des Beschlusses prüfen `beschlussAngenommen` und `formInOrdnung`. Beschluss vor dem 20. Mai 2006 oder unmögliche Zahlen: kein Ergebnis.
    * @key p1/abs1
    * @key p1/abs4/satz1 -/
def ausschlussMoeglich (beschluss : Datum) (v : Vertrag) (verlangt : Bool) (anteile eigene kapital : Nat) : Option Ausgang :=
  if Datum.lt beschluss geltung then none
  else (hauptgesellschafter anteile eigene kapital).bind fun neunZehntel =>
    let grund := verlangt && neunZehntel
    if anteile + eigene == kapital then some .nichtGeregelt else
    match v with
    | .nichts => some (if grund then .besteht else .ausgeschlossen)
    | .verboten => some .ausgeschlossen
    | .quote z n => if n == 0 || decide (n < z) then none
      else some (if grund && decide (z * (kapital - eigene) ≤ n * anteile) then .besteht else .ausgeschlossen)

/-- **§ 1 Abs 4 Satz 2:** Kann das Verbot oder die höhere Quote aufgehoben werden? Nur mit Zustimmung aller Gesellschafter. Nennt der Vertrag dafür ausdrücklich eine andere Mehrheit (Zähler, Nenner), genügt sie, aber nicht unter drei Vierteln der abgegebenen Stimmen. `none`: Bruch oder Stimmen unmöglich, auch wenn alle zustimmen und trotzdem jemand dagegen stimmt.
    * @key p1/abs4/satz2 -/
def aufheben (alleStimmenZu : Bool) (andereMehrheit : Option (Nat × Nat)) (dafuer abgegeben : Nat) : Option Ausgang :=
  if abgegeben < dafuer || (alleStimmenZu && dafuer != abgegeben) || andereMehrheit.any (fun m => m.2 < m.1 || m.2 == 0) then none
  else some (if alleStimmenZu then .besteht
    else match andereMehrheit with
      | none => .ausgeschlossen
      | some (z, n) => if abgegeben == 0 || decide (n * dafuer < z * abgegeben) then .ausgeschlossen
        else if 4 * z < 3 * n then .offen else .besteht)

/-- **§ 10:** Gelten Hürden aus einem Vertrag, der älter ist als das Gesetz, auch für diesen Ausschluss? `erschwert`: Der Vertrag erschwert den Ausschluss von Minderheitsgesellschaftern, etwa durch Umwandlung.
    * @key p10/t1 -/
def alteHuerdeGilt (vertrag : Datum) (erschwert : Bool) : Ausgang := if erschwert && Datum.lt vertrag geltung then .besteht else .nichtGeregelt

/-! ## Beschluss (§ 4) -/

/-- Wonach sich richtet, ob der Vertrag weitere Hürden aufstellen kann. -/
inductive Sicht where
  | wortlaut
  | materialien
  deriving DecidableEq, Repr

/-- **§ 4 Abs 1:** Ist der Beschluss angenommen? Mehr Ja als Nein, der Hauptgesellschafter stimmt zu, und eine größere Mehrheit laut Vertrag ist erreicht. Nach dem Wortlaut müssen auch weitere Erfordernisse des Vertrags erfüllt sein (`weitereErfuellt`).
    * @key p4/abs1/satz1 -/
def beschlussAngenommen (s : Sicht) (ja nein : Nat) (hauptgesellschafterStimmtZu : Bool) (mehrheitLautVertrag weitereErfuellt : Wertung) : Wertung :=
  if nein < ja && hauptgesellschafterStimmtZu then
    match s with
    | .wortlaut => Wertung.und mehrheitLautVertrag weitereErfuellt
    | .materialien => mehrheitLautVertrag
  else .nein

/-- **§ 4 Abs 2:** Stimmt die Form? Der Beschluss ist notariell beurkundet, und die Berichte stehen in der Niederschrift oder liegen bei, außer alle haben auf sie verzichtet.
    * @key p4/abs2/satz1
    * @key p4/abs2/satz2 -/
def formInOrdnung (notariell berichteBeigefuegt alleVerzichten : Bool) : Bool := notariell && (berichteBeigefuegt || alleVerzichten)

/-! ## Nach einem Übernahmeangebot (§ 7 Abs 1, 2 und 4) -/

/-- **§ 7 Abs 1:** Ist der Beschluss in den drei Monaten nach der Angebotsfrist gefasst? `angebotsfristEnde`: Ende der Angebotsfrist, auch wenn der Bieter sie verlängert hat. `nachfristEnde`: Ende der Nachfrist nach § 19 Abs 3 ÜbG, wenn es eine gab. Beschluss vor dem 20. Mai 2006 oder vor dem Ende der Angebotsfrist, Nachfrist nicht nach der Angebotsfrist: kein Ergebnis.
    * @key p7/abs1/satz1 -/
def inDreiMonaten (k : Fristkalender) (angebotsfristEnde : KalenderTag) (nachfristEnde : Option KalenderTag) (beschluss : KalenderTag) : Option Wertung :=
  if Datum.lt beschluss.1 geltung || Datum.le beschluss.1 angebotsfristEnde.1 || nachfristEnde.any (fun n => Datum.le n.1 angebotsfristEnde.1) then none
  else
    let ab := fun (d : KalenderTag) => (GmbHG.Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k (d.1.plusMonate 3).toTag).rechtzeitig beschluss.1.toTag
    some (match nachfristEnde with
      | none => ab angebotsfristEnde
      | some n => if ab angebotsfristEnde = .nein && ab n != .nein then .offen else ab angebotsfristEnde)

/-- Beteiligung nach dem Angebot. Eigene Aktien der Gesellschaft werden hier nicht abgezogen (Erläuterungen). -/
structure Beteiligung7 where
  /-- Aktien mit Stimmrecht, die ihm gehören (samt verbundenen Unternehmen). -/
  stimmberechtigte : Nat
  /-- Alle Aktien mit Stimmrecht. -/
  alleStimmberechtigten : Nat
  stimmen : Nat
  alleStimmen : Nat
  /-- Vorzugsaktien ohne Stimmrecht, die ihm gehören. -/
  vorzugsaktien : Nat
  alleVorzugsaktien : Nat
  deriving DecidableEq, Repr

/-- Wen der Ausschluss nach § 7 treffen kann. -/
inductive Umfang where
  | niemand
  /-- Die übrigen Aktien mit Stimmrecht. -/
  | stimmberechtigte
  /-- Auch die Vorzugsaktien ohne Stimmrecht. -/
  | alle
  deriving DecidableEq, Repr

/-- **§ 7 Abs 1 und Abs 2 Satz 1 bis 4:** Auf welche Aktien erstreckt sich der Ausschluss nach § 7? Voraussetzung ist ein Angebot für alle Aktien (`fuerAlleAktien`), mit dem er seine Beteiligung erworben oder erweitert hat (`erworbenOderErweitert`). Die drei Monate prüft `inDreiMonaten`. Hat er schon alle Aktien, trifft es niemanden. Auch mehrere Bieter mit gemeinsamem Angebot zählen zusammen. Beschluss vor dem 20. Mai 2006 oder unmögliche Zahlen: kein Ergebnis.
    * @key p7/abs1/satz1
    * @key p7/abs2/satz1
    * @key p7/abs2/satz2
    * @key p7/abs2/satz3
    * @key p7/abs2/satz4 -/
def umfang7 (beschluss : Datum) (fuerAlleAktien erworbenOderErweitert : Bool) (b : Beteiligung7) : Option Umfang :=
  if Datum.lt beschluss geltung || b.alleStimmberechtigten == 0 || b.alleStimmen == 0 || decide (b.alleStimmberechtigten < b.stimmberechtigte) || decide (b.alleStimmen < b.stimmen) || decide (b.alleVorzugsaktien < b.vorzugsaktien) then none
  else some (
    if !(fuerAlleAktien && erworbenOderErweitert && decide (9 * b.alleStimmberechtigten ≤ 10 * b.stimmberechtigte) && decide (9 * b.alleStimmen ≤ 10 * b.stimmen)) || (b.stimmberechtigte == b.alleStimmberechtigten && b.vorzugsaktien == b.alleVorzugsaktien) then .niemand
    else if 9 * (b.alleStimmberechtigten + b.alleVorzugsaktien) ≤ 10 * (b.stimmberechtigte + b.vorzugsaktien) then .alle
    else if b.stimmberechtigte == b.alleStimmberechtigten then .niemand else .stimmberechtigte)

/-- **§ 7 Abs 2 Satz 4:** Wie viele Aktien bekommt jeder von mehreren gemeinsamen Bietern? Gleich viele, außer die Angebotsunterlage teilt sie anders auf. `none`, wenn die Zahlen nicht aufgehen.
    * @key p7/abs2/satz4 -/
def aktienJeBieter (aufteilungLautAngebot : Option (List Nat)) (aktien bieter : Nat) : Option (List Nat) :=
  match aufteilungLautAngebot with
  | some a => if a.length == bieter && a.sum == aktien then some a else none
  | none => if bieter == 0 || aktien % bieter != 0 then none else some (List.replicate bieter (aktien / bieter))

/-- Auf welchem Weg der Ausschluss läuft. -/
inductive Weg where
  /-- Nach §§ 1 bis 6. -/
  | allgemein
  /-- Nach § 7, im Anschluss an ein Übernahmeangebot. -/
  | uebernahme
  deriving DecidableEq, Repr

/-- **§ 7 Abs 1 Satz 2, § 1 Abs 4:** Kann die Satzung diesen Weg verbieten?
    * @key p7/abs1/satz2 -/
def satzungKannVerbieten : Weg → Bool
  | .allgemein => true
  | .uebernahme => false

/-- Rechtsform der Gesellschaft. -/
inductive Rechtsform where
  | aktiengesellschaft
  | gmbh
  deriving DecidableEq, Repr

/-- **§ 7 Abs 4 mit § 105 Abs 3 AktG:** Muss der Hauptgesellschafter die Anteile schon drei Monate halten, um die Einberufung der Versammlung verlangen zu können? Bei der AG ja, nach einem Übernahmeangebot nicht. Für die GmbH ist nichts geregelt. Kein Ergebnis bei Einberufung vor dem 1. August 2009 und bei der GmbH für den Weg des § 7, den es dort nicht gibt.
    * @key p7/abs4 -/
def dreiMonateHalten (einberufung : KalenderTag) (r : Rechtsform) (w : Weg) : Option Ausgang :=
  if Datum.lt einberufung.1 ⟨2009, 8, 1⟩ then none
  else match r, w with
    | .aktiengesellschaft, .allgemein => some .besteht
    | .aktiengesellschaft, .uebernahme => some .ausgeschlossen
    | .gmbh, .allgemein => some .nichtGeregelt
    | .gmbh, .uebernahme => none

/-! ## Übergang (§ 9) -/

/-- **§ 9 Abs 2:** Gilt schon das Recht vom 1. August 2009? `uebersendung`: bei der GmbH der Tag, an dem die Unterlagen übersendet wurden. Liegt der 1. August 2009 zwischen den beiden Tagen, widersprechen sich Satz 3 und Satz 4: kein Ergebnis.
    * @key p9/abs2/satz1
    * @key p9/abs2/satz2
    * @key p9/abs2/satz3
    * @key p9/abs2/satz4 -/
def neueFassung2009 (einberufung : KalenderTag) (uebersendung : Option KalenderTag) : Option Bool :=
  let neu := fun (d : KalenderTag) => Datum.le ⟨2009, 8, 1⟩ d.1
  if uebersendung.any (fun u => neu u != neu einberufung) then none else some (neu einberufung)

/-! ## Beispiele und Sätze -/

/-- **§ 1 Abs 2:** Mit 90 von 100 Anteilen kann man ausschließen, mit 89 nicht. -/
theorem gesausg_neun_zehntel :
    hauptgesellschafter 90 0 100 = some true ∧ hauptgesellschafter 89 0 100 = some false ∧ hauptgesellschafter 95 6 100 = none ∧ hauptgesellschafter 0 100 100 = none ∧ hauptgesellschafter 94 6 100 = some true := by
  decide

/-- **§ 1 Abs 2 Satz 3:** Hält die Gesellschaft 6 von 100 Anteilen selbst, genügen 85. -/
theorem gesausg_eigene_abziehen : hauptgesellschafter 85 6 100 = some true ∧ hauptgesellschafter 84 6 100 = some false ∧ hauptgesellschafter 85 0 100 = some false := by
  decide

/-- **§ 1 Abs 3:** 60 eigene Anteile und 30 einer Tochter genügen, wenn die Verbindung ein Jahr besteht. Die 30 eines anderen Gesellschafters zählen nie. -/
theorem gesausg_allein :
    hauptgesellschafter (anteileMitVerbundenen 60 [(30, true)]) 0 100 = some true ∧ hauptgesellschafter (anteileMitVerbundenen 60 [(30, false)]) 0 100 = some false ∧
    hauptgesellschafter (anteileMitVerbundenen 60 []) 0 100 = some false ∧ anteileMitVerbundenen 60 [(20, true), (5, false), (9, true)] = 89 := by
  decide

/-- **§ 1 Abs 1 und 4:** Verbietet der Vertrag den Ausschluss, helfen auch 99 Prozent nicht. Verlangt er 95 Prozent, genügen 90 nicht. Eine niedrigere Quote im Vertrag ändert nichts. -/
theorem gesausg_satzung :
    ausschlussMoeglich ⟨2026, 3, 2⟩ .nichts true 90 0 100 = some .besteht ∧ ausschlussMoeglich ⟨2026, 3, 2⟩ .nichts false 90 0 100 = some .ausgeschlossen ∧ ausschlussMoeglich ⟨2026, 3, 2⟩ .nichts true 89 0 100 = some .ausgeschlossen ∧
    ausschlussMoeglich ⟨2026, 3, 2⟩ .verboten true 99 0 100 = some .ausgeschlossen ∧ ausschlussMoeglich ⟨2026, 3, 2⟩ (.quote 95 100) true 94 0 100 = some .ausgeschlossen ∧ ausschlussMoeglich ⟨2026, 3, 2⟩ (.quote 95 100) true 95 0 100 = some .besteht ∧
    ausschlussMoeglich ⟨2026, 3, 2⟩ (.quote 95 100) true 90 6 100 = some .besteht ∧ ausschlussMoeglich ⟨2026, 3, 2⟩ (.quote 80 100) true 85 0 100 = some .ausgeschlossen ∧ ausschlussMoeglich ⟨2026, 3, 2⟩ (.quote 1 0) true 95 0 100 = none ∧
    ausschlussMoeglich ⟨2026, 3, 2⟩ (.quote 100 95) true 99 0 100 = none ∧ ausschlussMoeglich ⟨2026, 3, 2⟩ (.quote 1 1) true 99 0 100 = some .ausgeschlossen ∧
    ausschlussMoeglich ⟨2026, 3, 2⟩ .nichts true 100 0 100 = some .nichtGeregelt ∧ ausschlussMoeglich ⟨2026, 3, 2⟩ .nichts true 94 6 100 = some .nichtGeregelt ∧
    ausschlussMoeglich ⟨2006, 5, 19⟩ .nichts true 90 0 100 = none ∧ ausschlussMoeglich ⟨2006, 5, 20⟩ .nichts true 90 0 100 = some .besteht ∧
    alteHuerdeGilt ⟨2006, 5, 19⟩ true = .besteht ∧ alteHuerdeGilt ⟨2006, 5, 20⟩ true = .nichtGeregelt ∧ alteHuerdeGilt ⟨2000, 1, 3⟩ false = .nichtGeregelt := by
  decide

/-- **§ 1 Abs 4 Satz 2:** Das Verbot fällt nur, wenn alle zustimmen, außer der Vertrag nennt ausdrücklich eine andere Mehrheit von mindestens drei Vierteln. -/
theorem gesausg_satzung_aendern :
    aufheben true none 100 100 = some .besteht ∧ aufheben false none 99 100 = some .ausgeschlossen ∧ aufheben false (some (3, 4)) 75 100 = some .besteht ∧ aufheben false (some (3, 4)) 74 100 = some .ausgeschlossen ∧
    aufheben false (some (4, 5)) 79 100 = some .ausgeschlossen ∧ aufheben false (some (2, 3)) 99 100 = some .offen ∧ aufheben false (some (2, 3)) 66 100 = some .ausgeschlossen ∧ aufheben true none 99 100 = none ∧ aufheben false (some (3, 4)) 0 0 = some .ausgeschlossen ∧
    aufheben true (some (2, 3)) 100 100 = some .besteht ∧ aufheben false none 101 100 = none ∧ aufheben false (some (5, 4)) 90 100 = none ∧ aufheben false (some (0, 0)) 90 100 = none ∧ aufheben false (some (1, 1)) 100 100 = some .besteht := by
  decide

/-- **§ 4:** Es genügt eine Stimme mehr, aber der Hauptgesellschafter muss dabei sein. Fehlt die notarielle Beurkundung, stimmt die Form nicht. -/
theorem gesausg_beschluss :
    beschlussAngenommen .wortlaut 51 50 true .ja .ja = .ja ∧ beschlussAngenommen .wortlaut 50 50 true .ja .ja = .nein ∧ beschlussAngenommen .wortlaut 90 10 false .ja .ja = .nein ∧ beschlussAngenommen .wortlaut 90 10 true .nein .ja = .nein ∧
    formInOrdnung true true false = true ∧ formInOrdnung false true true = false ∧ formInOrdnung true false false = false ∧ formInOrdnung true false true = true := by
  decide

/-- **§ 4 Abs 1:** Verlangt der Vertrag zusätzlich etwas, das nicht erfüllt ist, scheitert der Beschluss nach dem Wortlaut. Nach den Erläuterungen kann der Vertrag nur eine höhere Schwelle verlangen. -/
theorem gesausg_weitere_erfordernisse : beschlussAngenommen .wortlaut 90 10 true .ja .nein = .nein ∧ beschlussAngenommen .materialien 90 10 true .ja .nein = .ja ∧ beschlussAngenommen .materialien 90 10 true .nein .ja = .nein := by
  decide

/-- **§ 7 Abs 1:** Endet die Angebotsfrist am 2. März 2026, muss der Beschluss bis 2. Juni 2026 fallen. Endet eine Nachfrist erst am 15. Juni, ist ein Beschluss danach nicht sicher rechtzeitig. Endet die Angebotsfrist am 25. September, fällt das Ende auf den 25. Dezember; ob auch Montag, der 28., genügt, ist `offen`. -/
theorem gesausg_drei_monate :
    inDreiMonaten (argKalender .offen) (kt 2026 3 2) none (kt 2026 6 2) = some .ja ∧ inDreiMonaten (argKalender .offen) (kt 2026 3 2) none (kt 2026 6 3) = some .nein ∧
    inDreiMonaten (argKalender .offen) (kt 2026 3 2) (some (kt 2026 6 15)) (kt 2026 6 2) = some .ja ∧ inDreiMonaten (argKalender .offen) (kt 2026 3 2) (some (kt 2026 6 15)) (kt 2026 7 1) = some .offen ∧
    inDreiMonaten (argKalender .offen) (kt 2026 3 2) (some (kt 2026 6 15)) (kt 2026 9 16) = some .nein ∧ inDreiMonaten (argKalender .offen) (kt 2026 3 2) none (kt 2026 3 2) = none ∧ inDreiMonaten (argKalender .offen) (kt 2026 3 2) none (kt 2026 3 3) = some .ja ∧
    inDreiMonaten (argKalender .offen) (kt 2026 3 2) (some (kt 2026 3 2)) (kt 2026 5 4) = none ∧ inDreiMonaten (argKalender .offen) (kt 2026 3 2) (some (kt 2026 3 3)) (kt 2026 5 4) = some .ja ∧
    inDreiMonaten (argKalender .offen) (kt 2006 3 2) none (kt 2006 5 19) = none ∧ inDreiMonaten (argKalender .offen) (kt 2006 3 2) none (kt 2006 5 20) = some .ja ∧
    inDreiMonaten (argKalender .offen) (kt 2026 9 25) none (kt 2026 12 25) = some .ja ∧ inDreiMonaten (argKalender .offen) (kt 2026 9 25) none (kt 2026 12 28) = some .offen ∧ inDreiMonaten (argKalender .offen) (kt 2026 9 25) none (kt 2026 12 29) = some .nein := by
  decide +kernel

/-- **§ 7 Abs 2:** 90 von 100 Stammaktien genügen, um die übrigen Stammaktien zu bekommen. Gibt es dazu 50 Vorzugsaktien, von denen ihm keine gehört, bleiben diese verschont. Nach § 1 könnte er hier gar niemanden ausschließen. Hat er durch das Angebot nichts dazubekommen, hilft § 7 nicht. -/
theorem gesausg_uebernahme :
    umfang7 ⟨2026, 3, 2⟩ true true ⟨90, 100, 90, 100, 0, 50⟩ = some .stimmberechtigte ∧ hauptgesellschafter 90 0 150 = some false ∧ umfang7 ⟨2026, 3, 2⟩ true true ⟨90, 100, 90, 100, 45, 50⟩ = some .alle ∧ umfang7 ⟨2026, 3, 2⟩ true true ⟨90, 100, 90, 100, 44, 50⟩ = some .stimmberechtigte ∧
    umfang7 ⟨2026, 3, 2⟩ true true ⟨89, 100, 95, 100, 50, 50⟩ = some .niemand ∧ umfang7 ⟨2026, 3, 2⟩ true true ⟨95, 100, 89, 100, 50, 50⟩ = some .niemand ∧ umfang7 ⟨2026, 3, 2⟩ false true ⟨95, 100, 95, 100, 50, 50⟩ = some .niemand ∧
    umfang7 ⟨2026, 3, 2⟩ true true ⟨0, 0, 0, 100, 0, 0⟩ = none ∧ umfang7 ⟨2026, 3, 2⟩ true true ⟨0, 100, 0, 0, 0, 0⟩ = none ∧ umfang7 ⟨2026, 3, 2⟩ true true ⟨101, 100, 90, 100, 0, 0⟩ = none ∧ umfang7 ⟨2026, 3, 2⟩ true true ⟨90, 100, 101, 100, 0, 0⟩ = none ∧
    umfang7 ⟨2026, 3, 2⟩ true true ⟨90, 100, 90, 100, 1, 0⟩ = none ∧ umfang7 ⟨2026, 3, 2⟩ true true ⟨100, 100, 100, 100, 0, 0⟩ = some .niemand ∧ umfang7 ⟨2026, 3, 2⟩ true true ⟨100, 100, 100, 100, 0, 50⟩ = some .niemand ∧ umfang7 ⟨2026, 3, 2⟩ true true ⟨100, 100, 100, 100, 44, 50⟩ = some .alle ∧ umfang7 ⟨2026, 3, 2⟩ true true ⟨99, 100, 99, 100, 0, 0⟩ = some .alle ∧ umfang7 ⟨2006, 5, 19⟩ true true ⟨90, 100, 90, 100, 0, 50⟩ = none ∧ umfang7 ⟨2006, 5, 20⟩ true true ⟨90, 100, 90, 100, 0, 50⟩ = some .stimmberechtigte ∧
    satzungKannVerbieten .uebernahme = false ∧ satzungKannVerbieten .allgemein = true ∧
    umfang7 ⟨2026, 3, 2⟩ true false ⟨95, 100, 95, 100, 50, 50⟩ = some .niemand := by
  decide

/-- **§ 7 Abs 4:** Wer die Hauptversammlung einer AG verlangt, muss die Aktien drei Monate halten, nach einem Übernahmeangebot nicht. Für die GmbH steht das nirgends. -/
theorem gesausg_drei_monate_halten :
    dreiMonateHalten (kt 2026 3 2) .aktiengesellschaft .allgemein = some .besteht ∧ dreiMonateHalten (kt 2026 3 2) .aktiengesellschaft .uebernahme = some .ausgeschlossen ∧
    dreiMonateHalten (kt 2026 3 2) .gmbh .allgemein = some .nichtGeregelt ∧ dreiMonateHalten (kt 2026 3 2) .gmbh .uebernahme = none ∧
    dreiMonateHalten (kt 2009 7 31) .aktiengesellschaft .allgemein = none ∧ dreiMonateHalten (kt 2009 8 1) .aktiengesellschaft .allgemein = some .besteht := by
  decide

/-- **§ 7 Abs 2 Satz 4:** Zwei Bieter bekommen von 10 Aktien je 5, wenn das Angebot nichts anderes sagt. -/
theorem gesausg_bieter :
    aktienJeBieter none 10 2 = some [5, 5] ∧ aktienJeBieter (some [7, 3]) 10 2 = some [7, 3] ∧ aktienJeBieter (some [7, 4]) 10 2 = none ∧ aktienJeBieter (some [10]) 10 2 = none ∧ aktienJeBieter none 10 3 = none ∧ aktienJeBieter none 10 0 = none ∧
    aktienJeBieter none 10 1 = some [10] ∧ aktienJeBieter none 0 0 = none := by
  decide

/-- **§ 9 Abs 2:** Einberufungen bis 31. Juli 2009 folgen dem alten Text. Wurde bei der GmbH am 20. Juli eingeladen und am 3. August verschickt, sagt das Gesetz beides. -/
theorem gesausg_uebergang :
    neueFassung2009 (kt 2009 7 31) none = some false ∧ neueFassung2009 (kt 2009 8 1) none = some true ∧ neueFassung2009 (kt 2009 7 20) (some (kt 2009 8 3)) = none ∧
    neueFassung2009 (kt 2009 8 3) (some (kt 2009 7 20)) = none ∧ neueFassung2009 (kt 2009 7 20) (some (kt 2009 7 31)) = some false ∧ neueFassung2009 (kt 2009 8 3) (some (kt 2009 8 1)) = some true := by
  decide

end AustrianLawLean.GesAusG.Voraussetzungen
