import AustrianLawLean.WG.Aufschub
import AustrianLawLean.ZDG.Verlaengerung

/-!
# Zivildiensterklärung: Recht, Ruhen, Mängel, Wirksamkeit (§§ 1, 5, 5a ZDG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, Gesetzesnummer `10005603`. ZDG § 1 (`NOR40282446`), § 5
(`NOR40282449`), § 5a (`NOR40211678`), § 6 Abs 6 (`NOR40211696`). Die Änderungen des § 1 durch BGBl. I Nr. 126/2026 (Verlängerung,
Teilung: Abs 5a bis 7) stehen in `ZDG.Verlaengerung`. Zum Vergleich: § 5 in der bis 28. Dezember 2026
geltenden Fassung (`NOR40263248`, Waffenverbot 15 Jahre).

Zitate:
* **§ 1 Abs 1 ZDG** (Verfassungsbestimmung): „Wehrpflichtige im Sinne des Wehrgesetzes 2001 – WG 2001,
  BGBl. I Nr. 146, die zum Wehrdienst tauglich befunden wurden, können erklären
  (Zivildiensterklärung), 1. die Wehrpflicht nicht erfüllen zu können, weil sie es – von den Fällen
  der persönlichen Notwehr oder Nothilfe abgesehen – aus Gewissensgründen ablehnen, Waffengewalt gegen
  Menschen anzuwenden, und daher bei Leistung des Wehrdienstes in Gewissensnot geraten würden und 2.
  deshalb Zivildienst leisten zu wollen.“
* **§ 1 Abs 2 ZDG:** „Die Ausübung dieses Rechtes ist dem Wehrpflichtigen mindestens sechs Monate nach
  Abschluß jenes Stellungsverfahrens, bei dem er erstmals für den Wehrdienst tauglich befunden wurde,
  gewährleistet, es sei denn, der Wehrpflichtige hätte darauf ausdrücklich und schriftlich verzichtet.
  Das Recht ruht vom zweiten Tag vor einer Einberufung zum Präsenzdienst bis zur Entlassung aus diesem
  oder bis zur Behebung des Einberufungsbefehls. Wird nach der Einberufung zum Grundwehrdienst dieser
  vollständig geleistet, ruht das Recht darüber hinaus drei Jahre, gerechnet vom Tage, für den der
  Wehrpflichtige einberufen war. Die für die Einberufung zum Grundwehrdienst zuständige Behörde hat den
  Wehrpflichtigen mindestens 21 Tage vor Zustellung des Einberufungsbefehls über dessen bevorstehende
  Erlassung zu informieren.“
* **§ 1 Abs 3 Satz 1 ZDG:** „Die Zivildiensterklärung darf nicht an Vorbehalte und Bedingungen
  gebunden werden; ihr sind Angaben zum Lebenslauf (Schul- und Berufsausbildung sowie beruflicher
  Werdegang) anzuschließen.“
* **§ 1 Abs 4 ZDG:** „Mit Einbringung einer mängelfreien Zivildiensterklärung wird der Wehrpflichtige
  von der Wehrpflicht befreit und zivildienstpflichtig; er hat nach Maßgabe dieses Bundesgesetzes
  Zivildienst zu leisten. Bei Wehrpflichtigen, die den Grundwehrdienst bereits vollständig geleistet
  haben, tritt diese Wirkung erst nach Ablauf eines Jahres ein; der Ablauf dieser Frist wird durch die
  Einberufung zum Einsatzpräsenzdienst (§ 24 Abs. 3 WG 2001) oder zu außerordentlichen Übungen (§ 24
  Abs. 4 WG 2001) bis zur Entlassung des Wehrpflichtigen gehemmt.“
* **§ 5 Abs 4 Satz 1 ZDG:** „Die Zivildienstserviceagentur hat ohne unnötigen Aufschub mit Bescheid
  festzustellen, ob Zivildienstpflicht eingetreten ist.“
* **§ 5 Abs 5 Satz 1 und 2 ZDG** (Verfassungsbestimmung): „Zivildienstpflichtigen, für die nach dem 30. September 2005 eine Feststellung
  gemäß Abs. 4 getroffen wird, sind der Erwerb und der Besitz von verbotenen Waffen, Kriegsmaterial und genehmigungspflichtigen
  Schusswaffen sowie das Führen von Schusswaffen für die Dauer von 20 Jahren untersagt. Die Frist beginnt mit Eintritt der
  Zivildienstpflicht.“
* **§ 5a Abs 1 Z 2 und 3 ZDG:** „Das Recht, eine Zivildiensterklärung abzugeben, ist ausgeschlossen
  […] 2. wenn der Wehrpflichtige einem Wachkörper (Art. 78d B-VG) angehört, oder 3. während es gemäß
  § 1 Abs. 2, § 6 Abs. 6 oder § 76a ruht.“ (Z 1: rechtskräftige Verurteilung wegen bestimmter
  Vorsatztaten mit Waffengewalt oder Waffen, außer getilgt.)
* **§ 5a Abs 3 ZDG:** „Eine Zivildiensterklärung ist mangelhaft, wenn 1. feststeht, daß der
  Wehrpflichtige für den Wehrdienst nicht tauglich ist (§ 1 Abs. 1), oder 2. die Zivildiensterklärung
  unvollständig ist (§ 1 Abs. 1 und 3), oder 3. die Zivildiensterklärung unter Vorbehalten oder
  Bedingungen abgegeben wird (§ 1 Abs. 3), oder 4. ein Ausschlußgrund nach Abs. 1 vorliegt.“
* **§ 5a Abs 4 Satz 1 ZDG:** „Weist eine Zivildiensterklärung Mängel auf, ist mit Bescheid festzustellen
  (§ 5 Abs. 4), daß die Zivildienstpflicht nicht eingetreten ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ZDG 1986 §1"` beim VwGH (11 Treffer).
* **VwGH 2013/11/0099** (Rechtssatz, `ECLI:AT:VWGH:2013:2013110099.X02`): »[…] in § 1 Abs. 2 zweiter
  Satz ZDG 1986 [ist] unter „Einberufung“ die Zustellung des Einberufungsbefehls – und nicht etwa der
  Einberufungstermin – zu verstehen« (umgesetzt: `zustellung` ist der Bezugspunkt in `Lage`).
* **VwGH 2013/11/0099** (Rechtssatz, `…X03`): Unter der „Behebung“ des Einberufungsbefehls ist „nur eine
  ersatzlose Behebung zu verstehen“; wird der Einberufungstermin durch einen Bescheid nach § 68 Abs 2
  AVG auf einen späteren Zeitpunkt verlegt, „so kommt es zu keinem Ende des Ruhens“ (umgesetzt: `ende`
  ist nur Entlassung oder ersatzlose Behebung; `verlegung_beendet_ruhen_nicht`). Dasselbe VwGH Ra
  2021/11/0124 (`ECLI:AT:VWGH:2021:RA2021110124.L01`).
* **VwGH 2010/03/0106** (Rechtssatz, `ECLI:AT:VWGH:2013:2010030106.X01`): »Zivildienstpflichtig kann
  demnach nur der taugliche Wehrpflichtige werden«; eine Erklärung ist mangelhaft, wenn feststeht, dass
  der Wehrpflichtige nicht tauglich ist (umgesetzt: `Mangel.nichtTauglich`).
* **VwGH 2008/03/0028** (Rechtssatz, `ECLI:AT:VWGH:2010:2008030028.X01`): Die Zivildienstpflicht »tritt
  […] an die Stelle der Wehrpflicht«; man unterscheide sie von der Ableistung des ordentlichen oder
  außerordentlichen Zivildienstes (Dauer: `ZDG.Dauer`).

## Befunde

* **Das Recht, die Erklärung abzugeben, ruht ab dem zweiten Tag vor der Zustellung des
  Einberufungsbefehls (`ruhen_beginnt_zwei_tage_vor_zustellung`).** Wer am Tag der Zustellung oder
  einen Tag davor erklärt, ist zu spät; wer drei Tage vorher erklärt, nicht. Ein späterer
  Einberufungstermin allein öffnet das Recht nicht wieder (`verlegung_beendet_ruhen_nicht`).
* **Wer den Grundwehrdienst vollständig geleistet hat, kann drei Jahre ab dem Einberufungstag nicht
  mehr erklären (`nach_gwd_drei_jahre`),** danach wieder, und die Wirkung tritt erst ein Jahr nach der
  Erklärung ein (`nach_gwd_wirkung_nach_einem_jahr`).
* **Eine Erklärung wirkt nie, solange ein Mangel besteht (`mangel_keine_zivildienstpflicht`),** und
  auch nie für Untaugliche (`untauglich_keine_zivildienstpflicht`). Das Ergebnis nennt dann die Mängel
  (§ 5a Abs 3), statt „keine Zivildienstpflicht“ stumm zu liefern.
* **Waffenverbot (`waffenverbot_20_jahre`):** Ab Eintritt der Zivildienstpflicht gilt 20 Jahre lang ein Waffenverbot (Feststellung nach
  dem 30. September 2005), bis 28. Dezember 2026 waren es 15 Jahre. Läuft die alte Frist am 29. Dezember 2026 noch, gilt die neue Dauer.
  War sie schon abgelaufen, sagt der Text nicht, ob das Verbot wieder auflebt: das Ergebnis ist dann `abgelaufenOffen`. Das knüpft an
  `NOeJagdG.Jagdkarte` (Jagdkarte, § 61 Abs 1 Z 2a) an.

**Annahmen:** (1) Tage sind Kalendertage, der Tag der Entlassung gilt als letzter Tag des Ruhens, das
Fristende der Drei-Jahres- und Ein-Jahres-Frist nach § 32 Abs 2 AVG (`Datum.plusMonate`). (2) Verzicht
(§ 1 Abs 2 Satz 1) wirkt nur auf die Gewährleistung, nicht auf Ruhen oder Wirksamkeit; das Modell
berechnet die Gewährleistung (`gewaehrleistetBis`), ohne sie zur Voraussetzung zu machen. (3) Die
Hemmung der Einjahresfrist durch Einsatzpräsenzdienst ist nicht modelliert. (4) Nach § 1 Abs 4 Satz 2 tritt
die Wirkung „nach Ablauf eines Jahres“ ein; `wirksamAb` nennt den Tag des Fristendes (`Datum.plusMonate`
um zwölf Monate), streng nach dem Wortlaut wäre es der darauffolgende Tag. Die Abweichung beträgt einen
Tag.

## Nicht modelliert

* Verbesserungsauftrag bei unvollständiger Erklärung (§ 5a Abs 4 Satz 2, § 13 Abs 3 AVG), die
  Zuständigkeiten (§ 5 Abs 2, 3), Information im Stellungsverfahren (§ 5 Abs 1), Zuweisungswunsch,
  Ruhen nach § 76a, Widerruf der Befreiung (§ 6 ff).
* Ob die Gewissensgründe echt sind: nach § 1 Abs 1 wird die Erklärung nicht auf Gewissensgründe
  geprüft; das Modell tut es auch nicht.
* Die Ausnahmen vom Waffenverbot (§ 5 Abs 5 Satz 3); die Meldung an das Militärkommando binnen zwei Wochen (§ 5 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 5, 5a ZDG, VwGH 2013/11/0099, 2010/03/0106 | `ruhen_beginnt_zwei_tage_vor_zustellung`, `verlegung_beendet_ruhen_nicht`, `mangel_keine_zivildienstpflicht`

namespace AustrianLawLean.ZDG.Zivildiensterklaerung

open Grundlagen
open WG.Stellung (Eignung)

/-- Was für die Beurteilung einer Zivildiensterklärung zu wissen ist. -/
structure Lage where
  /-- § 1 Abs 1: Wehrpflichtiger im Sinne des WG 2001. -/
  wehrpflichtig : Bool := true
  /-- § 1 Abs 1: Beschluss der Stellungskommission. -/
  eignung : Eignung := .tauglich
  /-- § 1 Abs 3 und § 5a Abs 3 Z 2: Angaben zum Lebenslauf angeschlossen (Erklärung vollständig). -/
  vollstaendig : Bool := true
  /-- § 1 Abs 3 und § 5a Abs 3 Z 3: an Vorbehalte oder Bedingungen gebunden. -/
  mitVorbehalt : Bool := false
  /-- § 5a Abs 1 Z 1: ein Ausschluss wegen Verurteilung liegt vor (siehe `waffenAusschluss`): rechtskräftig wegen bestimmter Waffendelikte verurteilt, die
      Verurteilung weder getilgt noch in der Auskunft aus dem Strafregister beschränkt. -/
  verurteiltWaffendelikt : Bool := false
  /-- § 5a Abs 1 Z 2: gehört einem Wachkörper an. -/
  wachkoerper : Bool := false
  /-- § 1 Abs 2 Satz 2: Zustellung des Einberufungsbefehls zum Präsenzdienst (VwGH 2013/11/0099). -/
  zustellung : Option Datum := none
  /-- § 1 Abs 2 Satz 2: Entlassung aus dem Präsenzdienst oder ersatzlose Behebung des
      Einberufungsbefehls (nicht schon die Verlegung des Termins, VwGH 2013/11/0099). -/
  ende : Option Datum := none
  /-- § 1 Abs 2 Satz 3: Tag, für den zum Grundwehrdienst einberufen war, wenn dieser vollständig
      geleistet wurde. -/
  gwdEinberufungstag : Option Datum := none
  /-- § 6 Abs 6: Tag, an dem eine Widerrufserklärung eingebracht oder die Zivildienstpflicht aufgehoben wurde. -/
  widerrufAm : Option Datum := none
  deriving DecidableEq, Repr

/-- § 5a Abs 1 Z 1: Die Verurteilung wegen eines Waffendelikts schließt aus, außer sie ist getilgt oder unterliegt der Beschränkung der Auskunft aus dem
    Strafregister.
    @key 10005603/p5a/abs1/z1/satz1 -/
def waffenAusschluss (verurteilt getilgt auskunftBeschraenkt : Bool) : Bool := verurteilt && !getilgt && !auskunftBeschraenkt

example : waffenAusschluss true false false = true ∧ waffenAusschluss false false false = false ∧ waffenAusschluss true true false = false ∧
    waffenAusschluss true false true = false := by decide

/-- § 1 Abs 2 Satz 2: Ruhen vom zweiten Tag vor der Zustellung des Einberufungsbefehls bis zur
    Entlassung oder ersatzlosen Behebung. -/
def ruhtWegenEinberufung (l : Lage) (t : Datum) : Bool :=
  match l.zustellung with
  | none => false
  | some z =>
    Datum.toTag z ≤ Datum.toTag t + 2 &&
      (match l.ende with
        | none => true
        | some e => Datum.toTag t ≤ Datum.toTag e)

/-- § 1 Abs 2 Satz 3: Wurde der Grundwehrdienst nach der Einberufung vollständig geleistet, ruht das
    Recht darüber hinaus drei Jahre ab dem Einberufungstag. -/
def ruhtNachGrundwehrdienst (l : Lage) (t : Datum) : Bool :=
  match l.zustellung, l.gwdEinberufungstag with
  | some z, some d => Datum.toTag z ≤ Datum.toTag t + 2 && Datum.toTag t ≤ Datum.toTag (Datum.plusMonate d 36)
  | _, _ => false

/-- § 6 Abs 6: Das Recht ruht ein Jahr lang nach Widerruf oder Aufhebung.
    @key 10005603/p6/abs6 -/
def ruhtNachWiderruf (l : Lage) (t : Datum) : Bool :=
  match l.widerrufAm with
  | none => false
  | some w => Datum.toTag w ≤ Datum.toTag t && Datum.toTag t ≤ Datum.toTag (Datum.plusMonate w 12)

/-- § 1 Abs 2 Satz 2 und 3 und § 6 Abs 6: Das Recht ruht am Tag `t`. -/
def ruht (l : Lage) (t : Datum) : Bool := ruhtWegenEinberufung l t || ruhtNachGrundwehrdienst l t || ruhtNachWiderruf l t

/-- § 1 Abs 2 Satz 1: Bis zu diesem Tag ist die Ausübung mindestens gewährleistet (sechs Monate nach
    Abschluss des Stellungsverfahrens, bei dem man erstmals tauglich befunden wurde), außer bei
    ausdrücklichem schriftlichen Verzicht. -/
def gewaehrleistetBis (stellungAbgeschlossen : Datum) : Datum := Datum.plusMonate stellungAbgeschlossen 6

/-- § 1 Abs 2 Satz 4: Die Behörde muss mindestens 21 Tage vor Zustellung informieren. -/
def informationRechtzeitig (information zustellung : Datum) : Bool :=
  Datum.toTag information + 21 ≤ Datum.toTag zustellung

/-- Die Mängel einer Zivildiensterklärung (§ 5a Abs 1 und 3). -/
inductive Mangel where
  /-- § 5a Abs 3 Z 1: Wehrpflichtiger ist nicht tauglich (§ 1 Abs 1). -/
  | nichtTauglich
  /-- § 5a Abs 3 Z 2: unvollständig (§ 1 Abs 1 und 3). -/
  | unvollstaendig
  /-- § 5a Abs 3 Z 3: unter Vorbehalten oder Bedingungen. -/
  | vorbehalt
  /-- § 5a Abs 3 Z 4 mit Abs 1 Z 1: Verurteilung wegen Waffendelikts. -/
  | ausschlussVerurteilung
  /-- § 5a Abs 3 Z 4 mit Abs 1 Z 2: Angehöriger eines Wachkörpers. -/
  | ausschlussWachkoerper
  /-- § 5a Abs 3 Z 4 mit Abs 1 Z 3: das Recht ruht (§ 1 Abs 2). -/
  | ausschlussRuhen
  deriving DecidableEq, Repr

/-- Alle Mängel einer am Tag `t` abgegebenen Erklärung nach § 5a Abs 1 und 3. -/
def maengel (l : Lage) (t : Datum) : List Mangel :=
  (if l.eignung = .tauglich then [] else [Mangel.nichtTauglich]) ++
  (if l.vollstaendig then [] else [Mangel.unvollstaendig]) ++
  (if l.mitVorbehalt then [Mangel.vorbehalt] else []) ++
  (if l.verurteiltWaffendelikt then [Mangel.ausschlussVerurteilung] else []) ++
  (if l.wachkoerper then [Mangel.ausschlussWachkoerper] else []) ++
  (if ruht l t then [Mangel.ausschlussRuhen] else [])

/-- § 1 Abs 4 Satz 2: Wirkung der Erklärung: sofort, nach vollständig geleistetem Grundwehrdienst erst
    nach Ablauf eines Jahres (ohne Hemmung durch Einsatzpräsenzdienst). -/
def wirksamAb (abgabe : Datum) (grundwehrdienstVollstaendig : Bool) : Datum :=
  if grundwehrdienstVollstaendig then Datum.plusMonate abgabe 12 else abgabe

/-- Ergebnis einer am Tag der Abgabe eingebrachten Erklärung. -/
inductive Ausgang where
  /-- § 1 Abs 1: keine Wehrpflicht, daher keine Zivildiensterklärung im Sinne des Gesetzes. -/
  | keineWehrpflicht
  /-- § 5a Abs 4: Bescheid, dass die Zivildienstpflicht nicht eingetreten ist, mit den Mängeln. -/
  | nichtEingetreten (maengel : List Mangel)
  /-- § 1 Abs 4: Zivildienstpflicht ab diesem Tag; bis dahin besteht die Wehrpflicht fort. -/
  | zivildienstpflichtAb (tag : Datum)
  deriving DecidableEq, Repr

/-- Ausgang einer Zivildiensterklärung, abgegeben am Tag `t`. -/
def ausgang (l : Lage) (t : Datum) : Ausgang :=
  if !l.wehrpflichtig then .keineWehrpflicht
  else if maengel l t = [] then .zivildienstpflichtAb (wirksamAb t l.gwdEinberufungstag.isSome)
  else .nichtEingetreten (maengel l t)

/-- Ergebnis zum Waffenverbot des § 5 Abs 5. -/
inductive Waffenverbot where
  /-- Feststellung bis 30. September 2005: kein Verbot nach § 5 Abs 5. -/
  | keines
  /-- Verbot bis zu diesem Tag. -/
  | bis (ende : Datum)
  /-- Die 15 Jahre der alten Fassung liefen vor dem 29. Dezember 2026 ab; ob die neuen 20 Jahre (bis `neuesEnde`) das Verbot wieder
      aufleben lassen, sagt der Text nicht. -/
  | abgelaufenOffen (altesEnde neuesEnde : Datum)
  deriving DecidableEq, Repr

/-- § 5 Abs 5: Waffenverbot am Tag `stichtag` für einen Bescheid vom Tag `feststellung` und eine Zivildienstpflicht seit `eintritt`
    (20 Jahre; vor dem 29. Dezember 2026 15 Jahre). -/
def waffenverbot (stichtag feststellung eintritt : Datum) : Waffenverbot :=
  if !decide (Datum.toTag ⟨2005, 9, 30⟩ < Datum.toTag feststellung) then .keines
  else
    let alt := Datum.plusMonate eintritt 180
    let neu := Datum.plusMonate eintritt 240
    if Datum.lt stichtag Verlaengerung.abNovelle2026 then .bis alt
    else if Datum.lt alt Verlaengerung.abNovelle2026 then .abgelaufenOffen alt neu
    else .bis neu

/-- Beispiel: Zustellung des Einberufungsbefehls am 1. März 2027. Das Recht ruht ab 27. Februar (zweiter
    Tag davor) bis zur Entlassung am 31. August 2027. -/
def beispielLage : Lage := { zustellung := some ⟨2027, 3, 1⟩, ende := some ⟨2027, 8, 31⟩ }

/-- Beispiele für alle Ausgänge: ohne Einberufung wirksam sofort; im Ruhen mangelhaft; vollständig
    geleisteter Grundwehrdienst: ein Jahr später; untauglich; nicht wehrpflichtig. -/
example :
    ausgang {} ⟨2026, 12, 5⟩ = .zivildienstpflichtAb ⟨2026, 12, 5⟩ ∧
    ausgang beispielLage ⟨2027, 2, 27⟩ = .nichtEingetreten [.ausschlussRuhen] ∧
    ausgang { gwdEinberufungstag := some ⟨2020, 1, 1⟩ } ⟨2026, 12, 5⟩ = .zivildienstpflichtAb ⟨2027, 12, 5⟩ ∧
    ausgang { eignung := .untauglich } ⟨2026, 12, 5⟩ = .nichtEingetreten [.nichtTauglich] ∧
    ausgang { wehrpflichtig := false } ⟨2026, 12, 5⟩ = .keineWehrpflicht := by
  decide

/-- Befund: Das Recht ruht ab dem zweiten Tag vor der Zustellung (27. Februar), nicht am Tag davor
    (26. Februar), und endet mit der Entlassung. -/
theorem ruhen_beginnt_zwei_tage_vor_zustellung :
    ruht beispielLage ⟨2027, 2, 26⟩ = false ∧ ruht beispielLage ⟨2027, 2, 27⟩ = true ∧
    ruht beispielLage ⟨2027, 3, 1⟩ = true ∧ ruht beispielLage ⟨2027, 8, 31⟩ = true ∧
    ruht beispielLage ⟨2027, 9, 1⟩ = false := by
  decide

/-- Befund (VwGH 2013/11/0099): Ein späterer Einberufungstermin ist keine ersatzlose Behebung und
    beendet das Ruhen nicht: ohne `ende` ruht das Recht ab dem zweiten Tag vor der Zustellung für
    alle späteren Tage. -/
theorem verlegung_beendet_ruhen_nicht (z t : Datum) (hz : Datum.toTag z ≤ Datum.toTag t + 2) :
    ruht { zustellung := some z, ende := none } t = true := by
  simp [ruht, ruhtWegenEinberufung, hz]

/-- Befund: Nach vollständig geleistetem Grundwehrdienst (einberufen für den 1. Juli 2026) ruht das Recht
    noch bis 1. Juli 2029, auch nach der Entlassung am 31. Dezember 2026; danach nicht mehr. -/
theorem nach_gwd_drei_jahre :
    let l : Lage := { zustellung := some ⟨2026, 6, 1⟩, ende := some ⟨2026, 12, 31⟩,
                      gwdEinberufungstag := some ⟨2026, 7, 1⟩ }
    ruht l ⟨2027, 1, 1⟩ = true ∧ ruht l ⟨2029, 7, 1⟩ = true ∧ ruht l ⟨2029, 7, 2⟩ = false := by
  decide

/-- Befund: Wirkt die Erklärung nach vollständig geleistetem Grundwehrdienst, dann ein Jahr nach der
    Abgabe; sonst sofort. -/
theorem nach_gwd_wirkung_nach_einem_jahr :
    wirksamAb ⟨2030, 1, 15⟩ true = ⟨2031, 1, 15⟩ ∧ wirksamAb ⟨2030, 1, 15⟩ false = ⟨2030, 1, 15⟩ := by
  decide

/-- Befund: Ist die Erklärung mangelhaft, tritt keine Zivildienstpflicht ein. -/
theorem mangel_keine_zivildienstpflicht (l : Lage) (t : Datum) (hw : l.wehrpflichtig = true)
    (h : maengel l t ≠ []) : ∀ d, ausgang l t ≠ .zivildienstpflichtAb d := by
  intro d
  simp [ausgang, hw, h]

/-- Befund (VwGH 2010/03/0106): Für einen nicht Tauglichen tritt keine Zivildienstpflicht ein. -/
theorem untauglich_keine_zivildienstpflicht (l : Lage) (t : Datum) (hw : l.wehrpflichtig = true)
    (h : l.eignung ≠ .tauglich) : ∀ d, ausgang l t ≠ .zivildienstpflichtAb d := by
  apply mangel_keine_zivildienstpflicht l t hw
  simp [maengel, h]

/-- Befund: 20 Jahre Waffenverbot ab Eintritt der Zivildienstpflicht; vor dem 29. Dezember 2026 waren es 15; vor dem Stichtag 2005
    keines; wessen 15 Jahre vor der Novelle abliefen, für den ist es offen. -/
theorem waffenverbot_20_jahre :
    waffenverbot ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .bis ⟨2047, 3, 1⟩ ∧
    waffenverbot ⟨2026, 12, 28⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .bis ⟨2041, 3, 1⟩ ∧
    waffenverbot ⟨2027, 3, 1⟩ ⟨2005, 9, 30⟩ ⟨2005, 9, 30⟩ = .keines ∧
    waffenverbot ⟨2027, 3, 1⟩ ⟨2011, 6, 1⟩ ⟨2011, 6, 1⟩ = .abgelaufenOffen ⟨2026, 6, 1⟩ ⟨2031, 6, 1⟩ ∧
    waffenverbot ⟨2027, 3, 1⟩ ⟨2011, 12, 29⟩ ⟨2011, 12, 29⟩ = .bis ⟨2031, 12, 29⟩ := by
  decide +kernel

/-- Beispiele: Die Gewährleistung reicht sechs Monate nach dem Stellungsverfahren; die
    Informationsfrist von 21 Tagen. -/
example :
    gewaehrleistetBis ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩ ∧
    informationRechtzeitig ⟨2027, 2, 8⟩ ⟨2027, 3, 1⟩ = true ∧
    informationRechtzeitig ⟨2027, 2, 9⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-! ## Nicht modellierte Absätze

@nicht-modelliert 10005603/p5/abs1: Information im Stellungsverfahren.
@nicht-modelliert 10005603/p5/abs2: Wohin und wie die Erklärung geht, nur im Text der Bäume.
@nicht-modelliert 10005603/p5/abs3: Weiterleitung durch die Behörden.
@nicht-modelliert 10005603/p5/abs4: Bescheid; Ergebnis in `ausgang`.
@nicht-modelliert 10005603/p5/abs5: Waffenverbot, in `waffenverbot` ohne Ausnahmen.
@nicht-modelliert 10005603/p5a/abs1: Ausschlussgründe, als Felder der Lage.
@nicht-modelliert 10005603/p5a/abs3: Mängel, in `maengel`.
@nicht-modelliert 10005603/p5a/abs4: Bescheid über Mängel. -/

/-! Grenztage zum Ruhen nach Widerruf (§ 6 Abs 6). -/
example : ruht { widerrufAm := some ⟨2027, 3, 1⟩ } ⟨2027, 2, 28⟩ = false ∧ ruht { widerrufAm := some ⟨2027, 3, 1⟩ } ⟨2027, 3, 1⟩ = true ∧
    ruht { widerrufAm := some ⟨2027, 3, 1⟩ } ⟨2028, 3, 1⟩ = true ∧ ruht { widerrufAm := some ⟨2027, 3, 1⟩ } ⟨2028, 3, 2⟩ = false ∧
    ausgang { widerrufAm := some ⟨2027, 3, 1⟩ } ⟨2027, 6, 1⟩ = .nichtEingetreten [.ausschlussRuhen] := by decide +kernel

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : waffenverbot ⟨2026, 12, 29⟩ ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ = .bis ⟨2040, 1, 1⟩ ∧
    waffenverbot ⟨2026, 12, 28⟩ ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ = .bis ⟨2035, 1, 1⟩ ∧
    waffenverbot ⟨2027, 1, 1⟩ ⟨2005, 10, 1⟩ ⟨2020, 1, 1⟩ = .bis ⟨2040, 1, 1⟩ ∧
    waffenverbot ⟨2027, 1, 1⟩ ⟨2005, 9, 30⟩ ⟨2020, 1, 1⟩ = .keines := by decide +kernel

end AustrianLawLean.ZDG.Zivildiensterklaerung
