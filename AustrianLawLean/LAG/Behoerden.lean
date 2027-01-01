import AustrianLawLean.LAG.Geltung
import AustrianLawLean.ArbVG.Einigungsamt141
import AustrianLawLean.ArbVG.SeStrafbestimmungen252

/-!
# Landarbeitsgesetz 2021: Obereinigungskommission, Schlichtungsstelle, Koalitionsfreiheit, Strafen, Rechte und Gebühren (§§ 421 bis 427 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 421 (`NOR40233040`), § 422 (`NOR40233041`), § 423 (`NOR40233042`), § 424 (`NOR40233043`), § 425 (`NOR40233044`), § 426 (`NOR40233045`), § 427 (`NOR40233046`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Für Taten davor antworten die Funktionen mit `offen` bzw. `none` (§ 428 Abs 2, 11: `LAG.Uebergang`).

Zitate:
* **§ 423:** „Jede Beeinträchtigung der Koalitionsfreiheit ist verboten.“
* **§ 424 Abs 1 Schlussteil Satz 1:** „sofern die Tat nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“
* **§ 424 Abs 3 Satz 1:** „sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“
* **§ 425:** „nur insoweit aufgehoben oder beschränkt werden, als dieses Bundesgesetz ausdrücklich abweichende Vereinbarungen zulässt.“

## Rechtsprechung

Volltextsuche „Koalitionsfreiheit“ UND „Landarbeit*“ (Justiz): drei Treffer (9 ObA 137/21v, 9 ObA 116/21f, 9 ObA 113/14d); keiner betrifft § 423, das LAG wird dort nur am Rand erwähnt. Zu den §§ 416, 423, 424 unter „LAG 2021 §…“ keine Treffer (2027-01-01). VwGH und VfGH nicht abgefragt.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 424 Abs 1 bestraft, „sofern die Tat nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“; Abs 3, 5 und 7 sagen an derselben Stelle „sofern die Tat nicht nach anderen“. So steht es schon im Bundesgesetzblatt (BGBl. I Nr. 78/2021; `site/fehler/lag-424-abs-1-strengere-strafe.md`). **Rechtsprechung:** nicht gefunden. **Modell:** Welche Lesart gilt, ist Eingabe (`mitNicht`); der Satz `lag_straf_lesart` zeigt, dass beide Lesarten verschieden antworten.

## Vergleich mit dem ArbVG

§ 421 folgt §§ 141, 153 bis 158 ArbVG (Schiedsspruch und Vereinbarung: `ArbVG.Einigungsamt141`), § 424 Abs 7 und 8 dem § 253 ArbVG (`ArbVG.SeStrafbestimmungen252`). Abweichend: § 253 Abs 1 ArbVG nimmt auch gerichtlich strafbare Taten aus, § 424 Abs 7 LAG nennt nur die strengere Verwaltungsstrafe.

## Annahmen

* § 424 Abs 1 Z 1 und 2 werden nach Paragraf und Absatz abgefragt; Ziffern (§ 199 Abs 1 Z 1 und 2) sind nicht unterschieden, dort `offen`.

## Nicht modelliert

* `@nicht-modelliert 20011524/p421/abs2/satz1: Vermittlungsauftrag ohne eigene Rechtsfolge`
* `@nicht-modelliert 20011524/p424/abs5/s1/satz2: Bemessung im Ermessen der Behörde`
* `@nicht-modelliert 20011524/p424/abs4/s1/satz2: Anwendung von § 56 Abs 2 und 3 VStG auf das Verfahren`
* `@nicht-modelliert 20011524/p426/abs1: Verweisung auf die jeweils geltende Fassung`
* `@nicht-modelliert 20011524/p426/abs2: Auslegungsregel für Verweise auf das LAG 1984`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 421 bis 427 LAG (Obereinigungskommission, Koalitionsfreiheit, Strafen, Strafantrag, Gebühren) | `lag_straf_lesart`, `lag_straf_rahmen`, `lag_straf_antrag_rand`, `lag_koalition`

namespace AustrianLawLean.LAG.Behoerden

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Einigungsamt141 (arbvgSchiedsspruchZulaessig arbvgVereinbarungIstKv)
open AustrianLawLean.ArbVG.SeStrafbestimmungen252 (Tatbestand Antragsteller arbvgMbAntragsteller253 arbvgMbFristBeginn253 arbvgMbFristEnde253)
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 rechtzeitigMitPostlauf)
open AustrianLawLean.LAG.Geltung (Person familieneigen landarbeiter)

/-! ## Obereinigungskommission (§ 421) und Schlichtungsstelle (§ 422) -/

/-- Die Aufgaben nach § 421 Abs 1 Z 1 bis 8. -/
inductive OekAufgabe where
  | mitwirkungKvVerhandlung
  | einigungUndSchiedsspruch
  | registrierungKv
  | registrierungErloeschen
  | satzungBeschluss
  | kvFaehigkeit
  | gutachten
  | kataster
  deriving DecidableEq, Repr

/-- Wodurch die Kommission befasst ist. -/
inductive Anlass where
  | antragPartei
  | antragBehoerde
  | ersuchenGerichtOderBehoerde
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- § 421 Abs 1: Wird die Kommission tätig? Z 1 und 2 nur auf Antrag einer Partei oder Behörde, Z 7 nur auf Ersuchen eines Gerichts oder einer Verwaltungsbehörde, sonst auch von Amts wegen.
    @key 20011524/p421/abs1/satz1, 20011524/p421/abs1/z1, 20011524/p421/abs1/z2, 20011524/p421/abs1/z3, 20011524/p421/abs1/z4
    @key 20011524/p421/abs1/z5, 20011524/p421/abs1/z6, 20011524/p421/abs1/z7, 20011524/p421/abs1/z8 -/
def lag_oekTaetig (aufgabe : OekAufgabe) (anlass : Anlass) : Bool :=
  match aufgabe with
  | .mitwirkungKvVerhandlung | .einigungUndSchiedsspruch => anlass == .antragPartei || anlass == .antragBehoerde
  | .gutachten => anlass == .ersuchenGerichtOderBehoerde
  | _ => true

/-- § 421 Abs 2 Satz 2: Schiedsspruch nur, wenn beide Streitteile sich vorher schriftlich unterworfen haben.
    @key 20011524/p421/abs2/satz2 -/
def lag_oekSchiedsspruch (unterwerfungSchriftlich : List Bool) : Bool := arbvgSchiedsspruchZulaessig unterwerfungSchriftlich

/-- § 421 Abs 3: Schriftliche Vereinbarungen und Schiedssprüche gelten als Kollektivvertrag; bei mündlichen sagt der Absatz nichts.
    @key 20011524/p421/abs3 -/
def lag_oekVereinbarungIstKv (schriftlich : Bool) : Wertung := arbvgVereinbarungIstKv schriftlich

/-- Worüber gestritten wird. -/
inductive Streitart where
  | abschluss
  | aenderung
  | aufhebung
  | auslegung
  deriving DecidableEq, Repr

/-- § 422 Abs 1: Zuständig für Abschluss, Änderung und Aufhebung von Betriebsvereinbarungen in den gesetzlich vorgesehenen Fällen; zur Auslegung sagt der Absatz nichts.
    @key 20011524/p422/abs1 -/
def lag_schlichtungZustaendig (gesetzlichVorgesehen : Bool) (streit : Streitart) : Wertung :=
  if streit == .auslegung then offen else ofBool gesetzlichVorgesehen

/-- § 422 Abs 2: Entscheidet die Stelle? Nur in vorgesehenen Fällen, ohne Einigung und soweit erforderlich.
    @key 20011524/p422/abs2 -/
def lag_schlichtungEntscheidet (vorgesehen einigung : Bool) (erforderlich : Wertung) : Wertung :=
  if !vorgesehen || einigung then nein else erforderlich

/-! ## Koalitionsfreiheit (§ 423) -/

/-- Ergebnis zu § 423. -/
inductive Koalition where
  | verboten
  /-- § 423 ist auf die Person nicht anzuwenden (§ 1 Abs 4, § 2 Abs 1 bis 4) oder sie ist keine Landarbeiterin. -/
  | paragrafGiltNicht
  | nichtBeeintraechtigt
  | offen
  deriving DecidableEq, Repr

/-- § 423: Beeinträchtigung der Koalitionsfreiheit. Nicht für Angestellte (§ 2 Abs 1), Familieneigene (§ 2 Abs 3, 4), die Genossenschaftsverarbeitung nach § 2 Abs 2 und Gebietskörperschaften.
    @key 20011524/p423/t1/satz1, 20011524/p423/t1/satz2 -/
def lag_koalitionsfreiheit (stichtag : Datum) (p : Person) (beeintraechtigung : Bool) : Koalition :=
  if Datum.lt stichtag ⟨2021, 7, 1⟩ then .offen
  else if p.traeger == .gebietskoerperschaft || p.genossenschaftsVerarbeitung || p.angestellt then .paragrafGiltNicht
  else
    let besondere : Wertung := match p.traeger with
      | .koerperschaftOderFonds b => .nicht b
      | _ => ja
    match (landarbeiter p).und (besondere.und (.nicht (familieneigen p))) with
    | .nein => .paragrafGiltNicht
    | .offen => .offen
    | .ja => if beeintraechtigung then .verboten else .nichtBeeintraechtigt

/-! ## Strafen (§ 424) -/

/-- § 424 Abs 1 Z 1 und 2: Steht die Bestimmung in der Liste? Nach Paragraf und Absatz; zu Z 2 gehören auch die Verordnungen dazu. § 199 Abs 1 ist nur zum Teil erfasst (`offen`). Behinderung der Inspektion und § 198 durch Beschäftigte: `lag_abs1Satz2`.
    @key 20011524/p424/abs1/satz1, 20011524/p424/abs1/z1, 20011524/p424/abs1/z2 -/
def lag_abs1Norm (paragraf absatz : Nat) : Wertung :=
  let z1 := paragraf == 104 || decide (153 ≤ paragraf ∧ paragraf ≤ 165) || paragraf == 168 || paragraf == 169
    || (paragraf == 170 && (absatz == 1 || absatz == 2 || absatz == 4)) || (paragraf == 171 && (absatz == 1 || absatz == 2)) || paragraf == 172
    || (paragraf == 173 && absatz == 2) || decide (174 ≤ paragraf ∧ paragraf ≤ 176) || paragraf == 181 || paragraf == 182 || paragraf == 184
    || (paragraf == 257 && absatz == 3) || (paragraf == 258 && absatz == 2) || (paragraf == 259 && absatz == 3) || (paragraf == 270 && absatz == 2)
    || paragraf == 423
  let z2 := paragraf == 183 || (paragraf == 186 && (absatz == 4 || absatz == 5 || absatz == 7)) || decide (187 ≤ paragraf ∧ paragraf ≤ 189)
    || decide (191 ≤ paragraf ∧ paragraf ≤ 193) || (paragraf == 194 && decide (4 ≤ absatz ∧ absatz ≤ 7)) || decide (195 ≤ paragraf ∧ paragraf ≤ 197)
    || (paragraf == 199 && absatz == 3) || decide (200 ≤ paragraf ∧ paragraf ≤ 242) || (paragraf == 243 && (absatz == 2 || absatz == 3))
    || paragraf == 244 || (paragraf == 245 && (absatz == 1 || absatz == 2 || absatz == 5 || absatz == 7))
    || (paragraf == 246 && (absatz == 7 || absatz == 9)) || paragraf == 247 || (paragraf == 248 && decide (2 ≤ absatz ∧ absatz ≤ 5))
    || paragraf == 249 || paragraf == 250 || paragraf == 254
  if z1 || z2 then ja else if paragraf == 199 && absatz == 1 then offen else nein

/-- § 424 Abs 1 Schlussteil Satz 2: Behinderung der Land- und Forstwirtschaftsinspektion oder Verstoß gegen § 198 Abs 1 bis 5 durch Beschäftigte.
    @key 20011524/p424/abs1/s1/satz2 -/
def lag_abs1Satz2 (behindertInspektion verstoss198AlsArbeitnehmer : Bool) : Bool := behindertInspektion || verstoss198AlsArbeitnehmer

/-- § 424 Abs 1 Schlussteil Satz 1: Bestrafung trotz oder wegen einer strengeren anderen Strafe. `mitNicht`: die Lesart wie in Abs 3, 5 und 7; sonst der Wortlaut.
    @key 20011524/p424/abs1/s1/satz1 -/
def lag_abs1Anwendbar (mitNicht : Bool) (strengerAnderswo : Wertung) : Wertung :=
  if mitNicht then .nicht strengerAnderswo else strengerAnderswo

/-- Die Strafrahmen des § 424. -/
inductive Strafgruppe where
  | abs1
  | abs3
  | abs5z1
  | abs5z2
  | abs5z3
  | abs7
  deriving DecidableEq, Repr

/-- § 424 Abs 5 Z 1 bis 3: Welche Strafgruppe gilt bei der Überlassung für diese Bestimmung (Paragraf, Absatz)? `none`: in Abs 5 nicht genannt. -/
def lag_abs5Gruppe (paragraf absatz : Nat) : Option Strafgruppe :=
  if (paragraf == 70 && decide (2 ≤ absatz ∧ absatz ≤ 4)) || paragraf == 71 || paragraf == 78 then some .abs5z1
  else if paragraf == 77 && absatz == 2 then some .abs5z2
  else if paragraf == 75 || (paragraf == 77 && (absatz == 1 || absatz == 5)) || (paragraf == 80 && decide (2 ≤ absatz ∧ absatz ≤ 4)) then some .abs5z3
  else none

/-- § 424: Strafrahmen in Cent (Mindest-, Höchstbetrag). Nur Abs 5 unterscheidet Wiederholung.
    @key 20011524/p424/abs5/satz1, 20011524/p424/abs5/z1, 20011524/p424/abs5/z2, 20011524/p424/abs5/z3, 20011524/p424/abs5/s1/satz1 -/
def lag_strafrahmen (g : Strafgruppe) (wiederholung : Bool) : Nat × Nat :=
  match g, wiederholung with
  | .abs1, _ => (15000, 110000)
  | .abs3, _ => (15000, 220000)
  | .abs5z1, false => (100000, 500000)
  | .abs5z1, true => (200000, 1000000)
  | .abs5z2, false => (50000, 500000)
  | .abs5z2, true => (100000, 1000000)
  | .abs5z3, false => (0, 100000)
  | .abs5z3, true => (50000, 200000)
  | .abs7, _ => (0, 218000)

/-- § 424 Abs 3, 5, 7: Entfällt die Strafe, weil anderswo eine strengere droht?
    @key 20011524/p424/abs3/satz1, 20011524/p424/abs7 -/
def lag_subsidiaer (strengerAnderswo : Wertung) : Wertung := .nicht strengerAnderswo

/-- § 424 Abs 2: Bei Verstoß gegen die Aufzeichnungspflichten (§§ 168, 184) je Beschäftigtem eine Strafe, wenn die Arbeitszeit nicht oder nur unzumutbar feststellbar ist (`none`: dann gilt Abs 2 nicht).
    @key 20011524/p424/abs2 -/
def lag_abs2Faelle (feststellungUnmoeglichOderUnzumutbar : Bool) (beschaeftigte : Nat) : Option Nat :=
  if feststellungUnmoeglichOderUnzumutbar then some beschaeftigte else none

/-- § 424 Abs 3 Satz 2: Betriebsratsmitglieder, die § 362 Abs 4 (Verschwiegenheit) verletzen, werden ebenso bestraft.
    @key 20011524/p424/abs3/satz2 -/
def lag_betriebsratVerschwiegenheit (betriebsratsmitglied verletzt362 : Bool) : Bool := betriebsratsmitglied && verletzt362

/-- Wer den Strafantrag zu den Übertretungen nach § 424 Abs 3 stellt. -/
inductive Privatanklaeger where
  | wahlvorstand
  | betriebsrat
  | organNach360
  | betriebsinhaber
  deriving DecidableEq, Repr

/-- Tatbestand nach § 424 Abs 3. `p347`: nur Abs 3 und 4; `p358`: nur Abs 1 Z 2 und Abs 2. -/
inductive Tat3 where
  | p297abs3
  | p123
  | p334z3
  | p347
  | p351
  | p352abs1
  | p364
  | p357abs3
  | p358
  | p362abs4
  deriving DecidableEq, Repr

/-- § 424 Abs 4: Privatankläger je Tatbestand.
    @key 20011524/p424/abs4/satz1, 20011524/p424/abs4/z1, 20011524/p424/abs4/z2, 20011524/p424/abs4/z3, 20011524/p424/abs4/z4 -/
def lag_privatanklaeger : Tat3 → Privatanklaeger
  | .p297abs3 => .wahlvorstand
  | .p123 | .p334z3 | .p347 | .p351 | .p352abs1 | .p364 => .betriebsrat
  | .p357abs3 | .p358 => .organNach360
  | .p362abs4 => .betriebsinhaber

/-- § 424 Abs 4 und 8: Strafantrag des richtigen Antragstellers binnen sechs Wochen ab Kenntnis von Übertretung und Täter (der Postlauf wird nicht eingerechnet, § 33 Abs 3 AVG). `none`: Kenntnis vor dem 1. Juli 2021, Antrag vor der Kenntnis oder Aufgabe nach dem Einlangen.
    @key 20011524/p424/abs4/s1/satz1 -/
def lag_strafantrag (k : Kalender) (kenntnisUebertretung kenntnisTaeter : Datum) (richtigerAntragsteller : Bool) (eingelangt aufgabe : Option Datum) : Option Bool :=
  if Datum.lt (arbvgMbFristBeginn253 kenntnisUebertretung kenntnisTaeter) ⟨2021, 7, 1⟩ then none
  else match eingelangt with
  | none => some false
  | some a =>
    if Datum.lt a (aufgabe.getD a) || Datum.lt (aufgabe.getD a) (arbvgMbFristBeginn253 kenntnisUebertretung kenntnisTaeter) then none
    else some (richtigerAntragsteller && rechtzeitigMitPostlauf (arbvgMbFristEnde253 k kenntnisUebertretung kenntnisTaeter).toTag (aufgabe.getD a).toTag)

/-- Ort, in dessen Sprengel eine grenzüberschreitende Überlassung als begangen gilt. -/
inductive Tatort where
  | arbeitsort
  | kontrollort
  deriving DecidableEq, Repr

/-- § 424 Abs 6: Wo gilt eine grenzüberschreitende Überlassung als begangen?
    @key 20011524/p424/abs6 -/
def lag_tatort (wechselndeEinsatzorte : Bool) : Tatort := if wechselndeEinsatzorte then .kontrollort else .arbeitsort

/-- § 424 Abs 7 und 8: Welche Vorschrift (ArbVG-Gegenstück `Tatbestand`) wer anzeigen muss: wie § 253 Abs 2 ArbVG.
    @key 20011524/p424/abs8/satz1, 20011524/p424/abs8/z1, 20011524/p424/abs8/z2, 20011524/p424/abs8/z3, 20011524/p424/abs8/z4
    @key 20011524/p424/abs8/s1/satz1, 20011524/p424/abs8/s1/satz2 -/
def lag_abs8Antragsteller (t : Tatbestand) : Antragsteller := arbvgMbAntragsteller253 t

/-- LAG-Bestimmung des § 424 Abs 7 als ArbVG-Tatbestand: (Paragraf, Absatz bzw. Ziffer). `none`: nicht in der Liste. -/
def lag_abs7Tatbestand : Nat → Nat → Option Tatbestand
  | 375, 1 => some .p213z1
  | 375, 2 => some .p213z2
  | 377, 3 => some .p215abs3
  | 378, 5 => some .p216abs5
  | 381, 1 => some .p219abs1
  | 381, 4 => some .p219abs4
  | 387, 2 => some .p225abs2
  | 389, 3 => some .p227abs3
  | 390, 3 => some .p228abs3
  | 393, 2 => some .p231abs2
  | 397, 1 => some .p235abs1
  | 411, 1 => some .p250abs1
  | 414, 2 => some .p252abs4
  | _, _ => none

/-! ## Rechte und Gebühren (§§ 425, 427) -/

/-- § 425: Kollektive Regelung oder Arbeitsvertrag darf Rechte nur aufheben oder beschränken, wenn das Gesetz das ausdrücklich zulässt.
    @key 20011524/p425/t1 -/
def lag_abweichungZulaessig (beschraenktRecht ausdruecklichZugelassen : Bool) : Wertung :=
  if beschraenktRecht && !ausdruecklichZugelassen then nein else offen

/-- Schriftstücke des § 427. -/
inductive Schriftstueck where
  /-- Abs 1: Registrierung, Kundmachung, Satzungserklärung; Schlichtungsstelle; Land- und Forstwirtschaftsinspektion. -/
  | verfahrenNachAbs1
  | dienstschein
  | bestaetigung43oder46
  | zeugnis170
  | lehrzeugnis
  | lehrvertrag
  | sonstiges
  deriving DecidableEq, Repr

inductive Abgabe where
  | stempelOderRechtsgebuehr
  | bundesverwaltungsabgabe
  deriving DecidableEq, Repr

/-- § 427: Ist das Schriftstück befreit? Verfahrensschriften nach Abs 1 nur von Stempel- und Rechtsgebühren des Bundes.
    @key 20011524/p427/abs1, 20011524/p427/abs2 -/
def lag_gebuehrenfrei : Schriftstueck → Abgabe → Wertung
  | .verfahrenNachAbs1, .stempelOderRechtsgebuehr => ja
  | .verfahrenNachAbs1, .bundesverwaltungsabgabe => offen
  | .sonstiges, _ => offen
  | _, _ => ja

/-! ## Sätze -/

/-- Wortlaut und Lesart „nicht“ antworten verschieden. -/
theorem lag_straf_lesart :
    lag_abs1Anwendbar false nein = nein ∧ lag_abs1Anwendbar true nein = ja ∧ lag_abs1Anwendbar false ja = ja ∧ lag_abs1Anwendbar true ja = nein ∧
    lag_subsidiaer ja = nein ∧ lag_subsidiaer nein = ja ∧ lag_subsidiaer offen = offen := by decide

/-- Rahmen in Cent, auch bei Wiederholung. -/
theorem lag_straf_rahmen :
    lag_strafrahmen .abs1 false = (15000, 110000) ∧ lag_strafrahmen .abs1 true = (15000, 110000) ∧ lag_strafrahmen .abs3 false = (15000, 220000) ∧
    lag_strafrahmen .abs5z1 false = (100000, 500000) ∧ lag_strafrahmen .abs5z1 true = (200000, 1000000) ∧
    lag_strafrahmen .abs5z2 false = (50000, 500000) ∧ lag_strafrahmen .abs5z2 true = (100000, 1000000) ∧
    lag_strafrahmen .abs5z3 false = (0, 100000) ∧ lag_strafrahmen .abs5z3 true = (50000, 200000) ∧ lag_strafrahmen .abs7 false = (0, 218000) := by decide

/-- Die Strafgruppen der Überlassung nach Abs 5. -/
theorem lag_straf_ueberlassung :
    lag_abs5Gruppe 70 1 = none ∧ lag_abs5Gruppe 70 2 = some .abs5z1 ∧ lag_abs5Gruppe 70 4 = some .abs5z1 ∧ lag_abs5Gruppe 70 5 = none ∧
    lag_abs5Gruppe 71 1 = some .abs5z1 ∧ lag_abs5Gruppe 78 1 = some .abs5z1 ∧ lag_abs5Gruppe 77 1 = some .abs5z3 ∧ lag_abs5Gruppe 77 2 = some .abs5z2 ∧
    lag_abs5Gruppe 77 3 = none ∧ lag_abs5Gruppe 77 5 = some .abs5z3 ∧ lag_abs5Gruppe 75 1 = some .abs5z3 ∧ lag_abs5Gruppe 76 1 = none ∧
    lag_abs5Gruppe 80 1 = none ∧ lag_abs5Gruppe 80 2 = some .abs5z3 ∧ lag_abs5Gruppe 80 4 = some .abs5z3 ∧ lag_abs5Gruppe 80 5 = none := by decide

/-- Die Liste des Abs 1 an ihren Rändern. -/
theorem lag_straf_liste :
    lag_abs1Norm 104 1 = ja ∧ lag_abs1Norm 152 1 = nein ∧ lag_abs1Norm 153 1 = ja ∧ lag_abs1Norm 165 1 = ja ∧ lag_abs1Norm 166 1 = nein ∧
    lag_abs1Norm 170 3 = nein ∧ lag_abs1Norm 170 4 = ja ∧ lag_abs1Norm 171 3 = nein ∧ lag_abs1Norm 176 1 = ja ∧ lag_abs1Norm 177 1 = nein ∧
    lag_abs1Norm 186 6 = nein ∧ lag_abs1Norm 186 7 = ja ∧ lag_abs1Norm 190 1 = nein ∧ lag_abs1Norm 194 3 = nein ∧ lag_abs1Norm 194 8 = nein ∧
    lag_abs1Norm 199 1 = offen ∧ lag_abs1Norm 199 2 = nein ∧ lag_abs1Norm 200 1 = ja ∧ lag_abs1Norm 242 1 = ja ∧ lag_abs1Norm 243 1 = nein ∧
    lag_abs1Norm 248 1 = nein ∧ lag_abs1Norm 248 5 = ja ∧ lag_abs1Norm 254 1 = ja ∧ lag_abs1Norm 423 1 = ja ∧ lag_abs1Norm 424 1 = nein := by decide +kernel

/-- Sechs Wochen ab der späteren Kenntnis (2. März 2026: letzter Tag 13. April); ohne Antrag nicht zu verfolgen. -/
theorem lag_straf_antrag_rand :
    lag_strafantrag kalender2026 ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 4, 13⟩) none = some true ∧
    lag_strafantrag kalender2026 ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 4, 14⟩) none = some false ∧
    lag_strafantrag kalender2026 ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 4, 20⟩) (some ⟨2026, 4, 13⟩) = some true ∧
    lag_strafantrag kalender2026 ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 3, 1⟩) none = none ∧
    lag_strafantrag kalender2026 ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 3, 2⟩) none = some true ∧
    lag_strafantrag kalender2026 ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ false (some ⟨2026, 4, 13⟩) none = some false ∧
    lag_strafantrag kalender2026 ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ true none none = some false ∧
    lag_strafantrag kalender2026 ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 4, 13⟩) (some ⟨2026, 4, 14⟩) = none ∧
    lag_strafantrag kalender2026 ⟨2021, 6, 30⟩ ⟨2021, 6, 30⟩ true (some ⟨2021, 7, 1⟩) none = none ∧
    lag_strafantrag kalender2026 ⟨2021, 6, 30⟩ ⟨2021, 7, 1⟩ true (some ⟨2021, 7, 1⟩) none = some true := by decide +kernel

/-- Angestellte, Familie, Gebietskörperschaft und Genossenschaftsverarbeitung fallen heraus; sonst ist jede Beeinträchtigung verboten. -/
theorem lag_koalition :
    let p : Person := ⟨true, ja, false, .privat, false, .keine, false, ja⟩
    lag_koalitionsfreiheit ⟨2027, 1, 1⟩ p true = .verboten ∧ lag_koalitionsfreiheit ⟨2027, 1, 1⟩ p false = .nichtBeeintraechtigt ∧
    lag_koalitionsfreiheit ⟨2027, 1, 1⟩ { p with angestellt := true } true = .paragrafGiltNicht ∧
    lag_koalitionsfreiheit ⟨2027, 1, 1⟩ { p with traeger := .gebietskoerperschaft } true = .paragrafGiltNicht ∧
    lag_koalitionsfreiheit ⟨2027, 1, 1⟩ { p with genossenschaftsVerarbeitung := true } true = .paragrafGiltNicht ∧
    lag_koalitionsfreiheit ⟨2027, 1, 1⟩ { p with verwandtschaft := .ehegatte, hausgemeinschaft := true } true = .paragrafGiltNicht ∧
    lag_koalitionsfreiheit ⟨2027, 1, 1⟩ { p with traeger := .koerperschaftOderFonds offen } true = .offen ∧
    lag_koalitionsfreiheit ⟨2027, 1, 1⟩ { p with arbeitsvertrag := false } true = .paragrafGiltNicht ∧
    lag_koalitionsfreiheit ⟨2021, 6, 30⟩ p true = .offen ∧ lag_koalitionsfreiheit ⟨2021, 7, 1⟩ p true = .verboten := by decide +kernel

/-- Kommission und Stelle: Antragserfordernis, Auslegung offen, keine Entscheidung nach Einigung. -/
theorem lag_straf_stellen :
    lag_oekTaetig .mitwirkungKvVerhandlung .vonAmtsWegen = false ∧ lag_oekTaetig .einigungUndSchiedsspruch .antragBehoerde = true ∧
    lag_oekTaetig .gutachten .antragPartei = false ∧ lag_oekTaetig .gutachten .ersuchenGerichtOderBehoerde = true ∧ lag_oekTaetig .kataster .vonAmtsWegen = true ∧
    lag_oekSchiedsspruch [true] = false ∧ lag_oekSchiedsspruch [true, true] = true ∧
    lag_schlichtungZustaendig true .abschluss = ja ∧ lag_schlichtungZustaendig false .aenderung = nein ∧ lag_schlichtungZustaendig true .auslegung = offen ∧
    lag_schlichtungEntscheidet true false ja = ja ∧ lag_schlichtungEntscheidet true true ja = nein ∧ lag_schlichtungEntscheidet false false ja = nein ∧
    lag_abweichungZulaessig true false = nein ∧ lag_abweichungZulaessig true true = offen ∧
    lag_privatanklaeger .p297abs3 = .wahlvorstand ∧ lag_privatanklaeger .p362abs4 = .betriebsinhaber ∧ lag_privatanklaeger .p358 = .organNach360 ∧
    lag_tatort true = .kontrollort ∧ lag_tatort false = .arbeitsort ∧
    lag_abs7Tatbestand 381 4 = some .p219abs4 ∧ lag_abs7Tatbestand 376 1 = none ∧
    lag_gebuehrenfrei .verfahrenNachAbs1 .bundesverwaltungsabgabe = offen ∧ lag_gebuehrenfrei .dienstschein .bundesverwaltungsabgabe = ja := by decide +kernel

/-- Die Liste des § 424 Abs 1 an jedem Bereich und Absatz. -/
theorem lag_straf_liste_voll :
    lag_abs1Norm 168 1 = ja ∧ lag_abs1Norm 169 1 = ja ∧ lag_abs1Norm 170 1 = ja ∧ lag_abs1Norm 170 2 = ja ∧ lag_abs1Norm 170 5 = nein ∧
    lag_abs1Norm 171 1 = ja ∧ lag_abs1Norm 171 2 = ja ∧ lag_abs1Norm 172 1 = ja ∧ lag_abs1Norm 173 1 = nein ∧ lag_abs1Norm 173 2 = ja ∧
    lag_abs1Norm 174 1 = ja ∧ lag_abs1Norm 175 1 = ja ∧ lag_abs1Norm 181 1 = ja ∧ lag_abs1Norm 182 1 = ja ∧ lag_abs1Norm 184 1 = ja ∧
    lag_abs1Norm 183 1 = ja ∧ lag_abs1Norm 180 1 = nein ∧ lag_abs1Norm 185 1 = nein ∧ lag_abs1Norm 186 4 = ja ∧ lag_abs1Norm 186 5 = ja ∧
    lag_abs1Norm 186 3 = nein ∧ lag_abs1Norm 187 1 = ja ∧ lag_abs1Norm 189 1 = ja ∧ lag_abs1Norm 191 1 = ja ∧ lag_abs1Norm 193 1 = ja ∧
    lag_abs1Norm 194 4 = ja ∧ lag_abs1Norm 194 7 = ja ∧ lag_abs1Norm 195 1 = ja ∧ lag_abs1Norm 197 1 = ja ∧ lag_abs1Norm 198 1 = nein ∧
    lag_abs1Norm 199 3 = ja ∧ lag_abs1Norm 243 2 = ja ∧ lag_abs1Norm 243 3 = ja ∧ lag_abs1Norm 243 4 = nein ∧ lag_abs1Norm 244 1 = ja ∧
    lag_abs1Norm 245 1 = ja ∧ lag_abs1Norm 245 2 = ja ∧ lag_abs1Norm 245 5 = ja ∧ lag_abs1Norm 245 7 = ja ∧ lag_abs1Norm 245 3 = nein ∧
    lag_abs1Norm 246 7 = ja ∧ lag_abs1Norm 246 9 = ja ∧ lag_abs1Norm 246 8 = nein ∧ lag_abs1Norm 247 1 = ja ∧ lag_abs1Norm 248 2 = ja ∧
    lag_abs1Norm 248 6 = nein ∧ lag_abs1Norm 249 1 = ja ∧ lag_abs1Norm 250 1 = ja ∧ lag_abs1Norm 251 1 = nein ∧ lag_abs1Norm 253 1 = nein ∧
    lag_abs1Norm 255 1 = nein ∧ lag_abs1Norm 257 3 = ja ∧ lag_abs1Norm 257 2 = nein ∧ lag_abs1Norm 258 2 = ja ∧ lag_abs1Norm 258 3 = nein ∧
    lag_abs1Norm 259 3 = ja ∧ lag_abs1Norm 259 2 = nein ∧ lag_abs1Norm 270 2 = ja ∧ lag_abs1Norm 270 1 = nein := by decide +kernel

/-- Die Vorschriften des Abs 7, Abs 2, Abs 3 Satz 2, Satz 2 des Abs 1 und die Privatankläger. -/
theorem lag_straf_faelle :
    lag_abs7Tatbestand 375 1 = some .p213z1 ∧ lag_abs7Tatbestand 375 2 = some .p213z2 ∧ lag_abs7Tatbestand 377 3 = some .p215abs3 ∧
    lag_abs7Tatbestand 378 5 = some .p216abs5 ∧ lag_abs7Tatbestand 381 1 = some .p219abs1 ∧ lag_abs7Tatbestand 387 2 = some .p225abs2 ∧
    lag_abs7Tatbestand 389 3 = some .p227abs3 ∧ lag_abs7Tatbestand 390 3 = some .p228abs3 ∧ lag_abs7Tatbestand 393 2 = some .p231abs2 ∧
    lag_abs7Tatbestand 397 1 = some .p235abs1 ∧ lag_abs7Tatbestand 411 1 = some .p250abs1 ∧ lag_abs7Tatbestand 414 2 = some .p252abs4 ∧
    lag_abs1Satz2 true false = true ∧ lag_abs1Satz2 false true = true ∧ lag_abs1Satz2 false false = false ∧
    lag_abs2Faelle true 3 = some 3 ∧ lag_abs2Faelle false 3 = none ∧
    lag_betriebsratVerschwiegenheit true true = true ∧ lag_betriebsratVerschwiegenheit true false = false ∧ lag_betriebsratVerschwiegenheit false true = false ∧
    lag_privatanklaeger .p123 = .betriebsrat ∧ lag_privatanklaeger .p334z3 = .betriebsrat ∧ lag_privatanklaeger .p347 = .betriebsrat ∧
    lag_privatanklaeger .p351 = .betriebsrat ∧ lag_privatanklaeger .p352abs1 = .betriebsrat ∧ lag_privatanklaeger .p364 = .betriebsrat ∧
    lag_privatanklaeger .p357abs3 = .organNach360 ∧
    lag_oekTaetig .mitwirkungKvVerhandlung .antragPartei = true ∧ lag_oekTaetig .mitwirkungKvVerhandlung .antragBehoerde = true ∧
    lag_oekTaetig .einigungUndSchiedsspruch .antragPartei = true ∧ lag_oekTaetig .einigungUndSchiedsspruch .ersuchenGerichtOderBehoerde = false ∧
    lag_oekVereinbarungIstKv true = ja ∧ lag_oekVereinbarungIstKv false = offen ∧
    lag_gebuehrenfrei .sonstiges .bundesverwaltungsabgabe = offen ∧ lag_gebuehrenfrei .lehrvertrag .stempelOderRechtsgebuehr = ja ∧
    lag_gebuehrenfrei .verfahrenNachAbs1 .stempelOderRechtsgebuehr = ja := by decide

end AustrianLawLean.LAG.Behoerden
