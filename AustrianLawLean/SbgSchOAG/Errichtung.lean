import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Salzburger Schulorganisations-Ausführungsgesetz 1995: Schulcluster, Teilung und Stilllegung, Enteignung (§§ 21, 28c, 46)

Keine Rechtsauskunft. Siehe README.

Fassung: § 21 (`LSB40021397`, seit 1. Jänner 2019), § 28c (`LSB40021410`, seit 1. September 2018, erste Fassung), § 46
(`LSB40022830`, seit 1. September 2019). Gesetzesnummer `10000901`, Wortlaut aus dem RIS, Stand 2026-12-30.

Modelliert: § 28c Abs 1 Satz 1 (höchstens acht Schulen), Abs 2, Abs 3 (‚anzustreben‘), Abs 4 (Zustimmungen), Abs 5 Schlussteil
(Zustimmung der Zentralausschüsse), § 46 Abs 1 (Teilung), Abs 2 Satz 2 und 3 (Dauer der Stilllegung), § 21 Abs 4 Z 2 erster Satz
(Jahresfrist für das Gericht), Z 3 (Aufhebung des Enteignungsbescheides).

Nicht modelliert: § 28c Abs 1 Satz 2 und 3, Abs 5 Z 1 bis 4 (Inhalt der Verordnung), Abs 6; § 46 Abs 2 Satz 1 (Auflassung, verweist auf
§§ 4, 7, 10, 13), Abs 3 und 4 (Bewilligung, Kosten); § 21 Abs 1 bis 3, Abs 4 Z 1, Z 2 Satz 2 bis 4 (Verfahren vor Gericht,
Hinterlegung).

## Zuordnung der nicht modellierten Stellen

@nicht-modelliert p21/abs1: Gegenstand und Voraussetzungen der Enteignung, nicht Teil des Pakets
@nicht-modelliert p21/abs2: Verfahren der Enteignung, nicht Teil des Pakets
@nicht-modelliert p21/abs3: Entschädigung samt Naturalentschädigung, nicht Teil des Pakets
@nicht-modelliert p21/abs4/satz1: Verweis auf das Eisenbahn-Enteignungsentschädigungsgesetz mit Abweichungen; Verfahren und Höhe vor Gericht richten sich danach, das hier nicht modelliert ist
@nicht-modelliert p21/abs4/z1/satz1: Inhalt des Enteignungsbescheides; `gerichtlicheFestsetzung` setzt die Bestimmung der Höhe voraus
@nicht-modelliert p21/abs4/z1/satz2: Schätzung durch zwei beeidete Sachverständige; die Höhe der Entschädigung ist Eingabe
@nicht-modelliert p21/abs4/z2/satz2: Mit der Anrufung des Gerichtes tritt der Bescheid hinsichtlich der Höhe außer Kraft; gerechnet wird nur die Rechtzeitigkeit
@nicht-modelliert p21/abs4/z2/satz3: Zurückziehung nur mit Zustimmung der Gegenpartei; der Antrag lässt sich nicht einseitig zurücknehmen
@nicht-modelliert p21/abs4/z2/satz4: Hinterlegung bei Gericht als Voraussetzung der Vollstreckung vor Rechtskraft; wegen des Widerspruchs Bezirks- und Landesgericht nicht gerechnet
@nicht-modelliert p21/abs4/z3/satz2: gebundene Stattgabe; wer nach Satz 1 berechtigt beantragt, hat Anspruch auf Aufhebung, `aufhebungsberechtigt` gibt nur die Antragsberechtigung aus
@nicht-modelliert p28c/abs1/satz2: Sollvorschrift über die Mischung der Schularten; kein Ausschlussgrund
@nicht-modelliert p28c/abs1/satz3: Sollvorschrift über die Einbeziehung von Sonderschulen; kein Ausschlussgrund
@nicht-modelliert p28c/abs5/satz1: Der Cluster entsteht erst durch Verordnung der Bildungsdirektion nach Anhörung der Schulerhalter; erfüllte Voraussetzungen allein bilden keinen Cluster
@nicht-modelliert p28c/abs5/satz2: Einleitung zum Inhalt der Verordnung
@nicht-modelliert p28c/abs5/z1: Inhalt der Verordnung (Bezeichnung); keine Voraussetzung der Bildung
@nicht-modelliert p28c/abs5/z2: Inhalt der Verordnung (Schulen); keine Voraussetzung der Bildung
@nicht-modelliert p28c/abs5/z3: Inhalt der Verordnung (Wirksamkeit); der Wirkungszeitpunkt steht in der Verordnung, nicht im Gesetz
@nicht-modelliert p28c/abs5/z4: Inhalt der Verordnung (Sitz der Clusterleitung)
@nicht-modelliert p46/abs2/satz1: Auflassung ist ein ‚kann‘ und setzt den Wegfall der Bestandsvoraussetzungen der §§ 4, 7, 10, 13 voraus, die nicht modelliert sind
@nicht-modelliert p28c/abs6: Befugnis (‚können‘) zu Verbund oder Campus, ohne eigene Zahl oder Frist
@nicht-modelliert p46/abs3: Bewilligung der Bildungsdirektion, Antrag und Anhörung: Verfahren, nicht Teil des Pakets
@nicht-modelliert p46/abs4: Kosten: sinngemäße Geltung der §§ 36 bis 44, nicht Teil des Pakets

## Lesarten (nicht im Wortlaut entschieden)

* **‚in zwei oder mehrere Schulen teilen‘ und ‚durch einen ununterbrochenen Zeitraum von drei Jahren‘ (§ 46 Abs 1).** Die Eingabe ist die
  Klassenzahl je Jahr, die letzten Jahre zuletzt; die Schwelle muss in jedem der letzten drei Jahre überschritten sein. Ob Schuljahre oder
  Kalenderjahre gemeint sind, ist offengelassen (die Liste sagt es nicht).
* **‚nicht weiter als fünf Straßenkilometer voneinander entfernt‘** wird als größte paarweise Entfernung auf der Straße gelesen; die
  Entfernung ist eine Eingabe in Metern.
* **Stilllegung.** ‚auf die Dauer von längstens drei Jahren‘ und die Verlängerung um ‚längstens weitere drei Jahre‘ geben Höchstdauern in
  Monaten (36 und 36); ‚Unter der gleichen Voraussetzung‘ meint die nur vorübergehende Lage, eine Eingabe.
* **Jahresfrist des § 21 Abs 4 Z 2.** ‚innerhalb eines Jahres nach Zustellung‘: letzter Tag ist derselbe Kalendertag ein Jahr später
  (29. Februar: Monatsende, Annahme). Ein freier Tag als Ende rückt auf den nächsten Werktag (ob man die Frist als materielle nach
  § 903 ABGB oder als verfahrensrechtliche nach § 126 ZPO liest, rückt sie). Im Frühjahr 2020 gilt die Hemmung nach § 2 des
  1. COVID-19-JuBG.
* **Aufhebung nach § 21 Abs 4 Z 3.** ‚innerhalb von drei Jahren nach Erlassung … der gesetzliche Schulerhalter …, der Enteignete aber
  nach Ablauf dieser Frist‘ liest das Modell so: innerhalb der Frist der Schulerhalter, danach der Enteignete. Das Fristende ist
  wie bei einer Antragsfrist an die Behörde gerechnet (freier Tag und Frühjahr 2020 `offen`, wo die Regeln auseinandergehen).

## Wortlautfragen ohne eigenen Rechtssatz

§ 21 Abs 4 Z 2 nennt als Gericht für das Begehren das Landesgericht, der letzte Satz aber spricht von einer ‚durch das Bezirksgericht
beantragt[en]‘ Bestimmung der Höhe. Der Satz über die Hinterlegung ist deshalb nicht modelliert.

Schulcluster mit Bundesschulen (§ 28e) richten sich nach dem Schulorganisationsgesetz und sind nicht erfasst.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor dem Beginn der jeweiligen Fassung `none`. Vorfassungen: § 46 (2019) nennt statt der Mittelschule
noch Hauptschule und Neue Mittelschule mit denselben Zahlen (`LSB40021420`, gelesen; ebenso die Fassung 2012 bis 2018,
`LSB40014925`). § 21 in der Fassung 2006 bis 2018 (`LSB40007967`, gelesen) hat dieselbe Jahresfrist und dieselben drei Jahre,
auch das Nebeneinander von Landesgericht und Bezirksgericht.

## Befunde

* **Ein kleiner Cluster braucht die Zentralausschüsse.** Unter 200 Schülern, über 1.300 Schülern oder mit mehr als drei Schulen verlangt
  der Schlussteil des § 28c Abs 5 ihre Zustimmung, auch wenn die Bildung selbst zulässig ist (`zentralausschuss_grenzen`).
* **Teilen erst nach drei Jahren.** Zwei Jahre mit zu vielen Klassen genügen nicht (`sbgschoag_teilung_grenzen`).

## Rechtsprechung

Suche im RIS am 30. Dezember 2026 (Normsuche nach dem Gesetz bei den Höchstgerichten und beim LVwG): zu §§ 21, 28c und 46 keine
Entscheidung gefunden.

-/

-- Modultabelle: §§ 21, 28c, 46 Salzburger Schulorganisations-Ausführungsgesetz 1995 (Schulcluster, Teilung, Stilllegung, Enteignung) | `zentralausschuss_grenzen`, `sbgschoag_teilung_grenzen`

namespace AustrianLawLean.SbgSchOAG.Errichtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung von § 28c (`LSB40021410`). -/
def fassung28c : Datum := ⟨2018, 9, 1⟩

/-- Beginn der Fassung von § 46 (`LSB40022830`). -/
def fassung46 : Datum := ⟨2019, 9, 1⟩

/-- Beginn der Fassung von § 21 (`LSB40021397`). -/
def fassung21 : Datum := ⟨2019, 1, 1⟩

/-- Die Angaben zu einem geplanten Schulcluster. -/
structure Cluster where
  /-- Zahl der beteiligten Schulen. -/
  schulen : Nat
  /-- Schüler aller beteiligten Schulen zusammen. -/
  schueler : Nat
  /-- § 28c Abs 2 Satz 2: die geografische Lage lässt keine sinnvolle Clusterbildung mit mehr als 200 Schülern zu. -/
  lageZulaesstNicht : Wertung := .offen
  /-- § 28c Abs 2 Satz 2: entsprechende Ausstattung und zweckmäßiger Personaleinsatz sind gegeben. -/
  ausstattungUndPersonal : Wertung := .offen
  deriving Repr

/-- § 28c Abs 1 Satz 1 und Abs 2: die Voraussetzungen der Bildung eines Pflichtschulclusters. `nein` bei mehr als acht Schulen,
weniger als zwei Schulen oder mehr als 2.500 Schülern; `ja` im Rahmen 200 bis 2.500; unter 200 nach der Ausnahme. `none`: Stichtag vor der
Fassung.
    @key p28c/abs1/satz1 @key p28c/abs2 -/
def voraussetzungen (stichtag : Datum) (c : Cluster) : Option Wertung :=
  if !Datum.le fassung28c stichtag then none
  else if c.schulen < 2 || 8 < c.schulen || 2500 < c.schueler then some .nein
  else if 200 ≤ c.schueler then some .ja
  else some (Wertung.und c.lageZulaesstNicht c.ausstattungUndPersonal)

/-- § 28c Abs 3: die Kriterien, bei denen die Bildung jedenfalls anzustreben ist. -/
structure Anzustreben where
  /-- Z 1: größte Entfernung der Schulen voneinander auf der Straße in Metern. -/
  entfernungMeter : Nat
  /-- Z 2: kleinste Schülerzahl einer beteiligten Schule. -/
  kleinsteSchule : Nat
  /-- Z 3: Schülerzahl an einer Schule in den letzten drei Jahren tendenziell und merklich gesunken. -/
  ruecklaeufig : Wertung := .offen
  /-- Z 4: Berufsschulen sind beteiligt. -/
  mitBerufsschule : Bool
  /-- Z 4: die Schulkonferenzen und Schulerhalter der Berufsschulen stimmen zu. -/
  berufsschulenStimmenZu : Bool
  deriving Repr

/-- § 28c Abs 3: `ja`, wenn die Voraussetzungen des Abs 2 vorliegen und die Z 1 bis 4 zutreffen. ‚jedenfalls dann‘ ist nur hinreichend:
Fehlt eine Ziffer, ist die Antwort `offen`. `nein` nur, wenn die Voraussetzungen des Abs 2 fehlen.
    @key p28c/abs3 @key p28c/abs3/z1 @key p28c/abs3/z2 @key p28c/abs3/z3 @key p28c/abs3/z4 -/
def anzustreben (stichtag : Datum) (c : Cluster) (a : Anzustreben) : Option Wertung :=
  match voraussetzungen stichtag c with
  | none => none
  | some v =>
    let tat : Bool := decide (a.entfernungMeter ≤ 5000) && decide (a.kleinsteSchule < 100)
      && (!a.mitBerufsschule || a.berufsschulenStimmenZu)
    some (match v with
      | .nein => .nein
      | _ => if tat && a.ruecklaeufig == .ja then v else .offen)

/-- § 28c Abs 4: liegen die Voraussetzungen des Abs 2, nicht aber die des Abs 3 vor, braucht die Bildung die Zustimmung der
Schulkonferenzen und der Schulerhalter und den Entwurf eines Organisationsplans. Das Ergebnis sagt nur, ob Abs 2 und die Z 1 bis 3
erfüllt sind (notwendig; die Bildung bleibt eine Verordnung der Bildungsdirektion).
    @key p28c/abs4 @key p28c/abs4/z1 @key p28c/abs4/z2 @key p28c/abs4/z3 -/
def erfordernisseOhneAbs3 (stichtag : Datum) (c : Cluster) (konferenzen erhalter organisationsplan : Bool) : Option Wertung :=
  match voraussetzungen stichtag c with
  | none => none
  | some v => some (if konferenzen && erhalter && organisationsplan then v else .nein)

/-- § 28c Abs 5 Schlussteil: ist die Zustimmung der Zentralausschüsse für Lehrer erforderlich? Bei weniger als 200 Schülern, mehr
als 1.300 Schülern oder mehr als drei Schulen. `none`: Stichtag vor der Fassung.
    @key p28c/abs5/s1 -/
def zentralausschussNoetig (stichtag : Datum) (c : Cluster) : Option Bool :=
  if !Datum.le fassung28c stichtag then none
  else some (decide (c.schueler < 200) || decide (1300 < c.schueler) || decide (3 < c.schulen))

/-- Die Art einer Schule für § 46 Abs 1. -/
inductive Schulart where
  | volksschule
  | sonderschule
  | polytechnisch
  | mittelschule
  deriving DecidableEq, Repr

/-- § 46 Abs 1: die Klassenzahl, die überschritten sein muss. -/
def klassenGrenze : Schulart → Nat
  | .mittelschule => 16
  | _ => 12

/-- § 46 Abs 1: liegt die Klassenzahl durch drei Jahre ununterbrochen über der Grenze (die Liste gibt die Klassenzahlen je
Jahr, das jüngste zuletzt)? `true` heißt nur, dass die Voraussetzung des ‚kann‘ erfüllt ist: Die Bewilligung nach Abs 3 bleibt
nötig. `none`: weniger als drei Jahre bekannt oder Stichtag vor der Fassung.
    @key p46/abs1 -/
def teilungSchwelle (stichtag : Datum) (art : Schulart) (klassenJeJahr : List Nat) : Option Bool :=
  if !Datum.le fassung46 stichtag then none
  else if klassenJeJahr.length < 3 then none
  else some ((klassenJeJahr.drop (klassenJeJahr.length - 3)).all (fun n => decide (klassenGrenze art < n)))

/-- § 46 Abs 2 Satz 2 und 3: eine Stilllegung von `dauer` Monaten, danach verlängert um `verlaengerung` Monate (0 ohne
Verlängerung). `voruebergehend`: die Voraussetzungen fehlen nur vorübergehend. Höchstens 36 Monate und höchstens weitere 36.
    @key p46/abs2/satz2 @key p46/abs2/satz3 -/
def stilllegung (stichtag : Datum) (voruebergehend : Wertung) (dauer verlaengerung : Nat) : Option Wertung :=
  if !Datum.le fassung46 stichtag then none
  else if 36 < dauer || 36 < verlaengerung then some .nein
  else match voruebergehend with
    | .nein => some .nein
    | _ => some .offen

/-- § 21 Abs 4 Z 2 Satz 1: ist das Begehren an das Landesgericht am `tag` rechtzeitig? Ein Jahr nach der Zustellung des
Enteignungsbescheides. Vorausgesetzt ist, dass der Bescheid eine Entschädigungssumme in Geld bestimmt und die Partei sich durch ihre
Höhe benachteiligt erachtet. Ein freier Tag als Ende rückt, die Fristenhemmung im Frühjahr 2020 (§ 2 1. COVID-19-JuBG) ist eingerechnet.
`none`: Zustellung vor der Fassung.
    @key p21/abs4/z2/satz1 -/
def gerichtlicheFestsetzung (zustellung tag : Datum) : Option Wertung :=
  if !Datum.le fassung21 zustellung then none
  else if Datum.lt tag zustellung then some .nein
  else some ((HemmungFruehjahr2020.endeMonate Fristende.Regel.zpo126 (Fristende.argKalender .offen) zustellung
    (fun d => Datum.plusJahre d 1)).rechtzeitig tag.toTag)

/-- Wer die gänzliche oder teilweise Aufhebung des Enteignungsbescheides beantragen kann. `niemand`: die Enteignung ist vollzogen
und die Entschädigung bezahlt. `offen`: am Rand der Frist (Frühjahr 2020 oder ein freier Tag). -/
inductive Antragsberechtigt where
  | schulerhalter
  | enteigneter
  | niemand
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 4 Z 3 Satz 1: solange die Enteignung nicht vollzogen oder die Entschädigung nicht ausgezahlt oder hinterlegt ist,
kann innerhalb von drei Jahren nach Erlassung des Bescheides der Schulerhalter, danach der Enteignete die Aufhebung beantragen.
`vollzogenUndBezahlt`: Enteignung vollzogen und die Entschädigung ausbezahlt oder hinterlegt. `none`: Erlassung vor der Fassung oder
`tag` vor der Erlassung.
    @key p21/abs4/z3/satz1 -/
def aufhebungsberechtigt (erlassung tag : Datum) (vollzogenUndBezahlt : Bool) : Option Antragsberechtigt :=
  if !Datum.le fassung21 erlassung || Datum.lt tag erlassung then none
  else if vollzogenUndBezahlt then some .niemand
  else some (match GrundverkehrFrist.antragsfrist erlassung (Datum.plusJahre erlassung 3) tag with
    | .ja => .schulerhalter
    | .nein => .enteigneter
    | .offen => .offen)

/-! ## Sätze -/

/-- Muster: Cluster mit drei Schulen und `n` Schülern. -/
def musterCluster (n : Nat) : Cluster := { schulen := 3, schueler := n }

/-- § 28c Abs 2: ab 200 und bis 2.500 Schülern sind die Voraussetzungen erfüllt, darüber nicht. -/
theorem voraussetzungen_grenzen :
    voraussetzungen ⟨2026, 9, 1⟩ (musterCluster 200) = some .ja
      ∧ voraussetzungen ⟨2026, 9, 1⟩ (musterCluster 2500) = some .ja
      ∧ voraussetzungen ⟨2026, 9, 1⟩ (musterCluster 2501) = some .nein
      ∧ voraussetzungen ⟨2026, 9, 1⟩ (musterCluster 199) = some .offen
      ∧ voraussetzungen ⟨2018, 8, 31⟩ (musterCluster 500) = none := by decide +kernel

example : voraussetzungen ⟨2026, 9, 1⟩ { musterCluster 150 with lageZulaesstNicht := .ja, ausstattungUndPersonal := .ja } = some .ja := by
  decide +kernel
example : voraussetzungen ⟨2026, 9, 1⟩ { musterCluster 150 with lageZulaesstNicht := .nein } = some .nein := by decide +kernel
example : voraussetzungen ⟨2026, 9, 1⟩ { musterCluster 500 with schulen := 9 } = some .nein := by decide +kernel
example : voraussetzungen ⟨2026, 9, 1⟩ { musterCluster 500 with schulen := 8 } = some .ja := by decide +kernel
example : voraussetzungen ⟨2026, 9, 1⟩ { musterCluster 500 with schulen := 1 } = some .nein := by decide +kernel

/-- Über 2.500 Schülern steht die Antwort fest, was immer die Ausnahme sagt. -/
theorem zu_gross_nein (stichtag : Datum) (h : Datum.le fassung28c stichtag = true) (c : Cluster) (hc : 2500 < c.schueler) :
    voraussetzungen stichtag c = some .nein := by
  simp [voraussetzungen, h, hc]

example : voraussetzungen ⟨2026, 9, 1⟩ { musterCluster 3000 with lageZulaesstNicht := .ja } = some .nein :=
  zu_gross_nein ⟨2026, 9, 1⟩ (by decide +kernel) _ (by decide)

/-- Muster: die Schulen liegen `m` Meter auseinander, die kleinste hat `k` Schüler, die Zahl ist rückläufig. -/
def musterAnzustreben (m k : Nat) : Anzustreben :=
  { entfernungMeter := m, kleinsteSchule := k, ruecklaeufig := .ja, mitBerufsschule := false, berufsschulenStimmenZu := false }

/-- § 28c Abs 3: bei fünf Kilometern und 99 Schülern ist die Bildung anzustreben; bei 5.001 Metern oder 100 Schülern folgt aus Abs 3
nichts. -/
theorem anzustreben_grenzen :
    anzustreben ⟨2026, 9, 1⟩ (musterCluster 300) (musterAnzustreben 5000 99) = some .ja
      ∧ anzustreben ⟨2026, 9, 1⟩ (musterCluster 300) (musterAnzustreben 5001 99) = some .offen
      ∧ anzustreben ⟨2026, 9, 1⟩ (musterCluster 300) (musterAnzustreben 5000 100) = some .offen
      ∧ anzustreben ⟨2026, 9, 1⟩ (musterCluster 300)
        { musterAnzustreben 100 50 with mitBerufsschule := true } = some .offen
      ∧ anzustreben ⟨2026, 9, 1⟩ (musterCluster 300)
        { musterAnzustreben 100 50 with mitBerufsschule := true, berufsschulenStimmenZu := true } = some .ja
      ∧ anzustreben ⟨2026, 9, 1⟩ (musterCluster 2501) (musterAnzustreben 100 50) = some .nein := by
  decide +kernel

example : erfordernisseOhneAbs3 ⟨2026, 9, 1⟩ (musterCluster 300) true true true = some .ja
    ∧ erfordernisseOhneAbs3 ⟨2026, 9, 1⟩ (musterCluster 300) true false true = some .nein
    ∧ erfordernisseOhneAbs3 ⟨2026, 9, 1⟩ (musterCluster 2501) true true true = some .nein := by decide +kernel

/-- § 28c Abs 5 Schlussteil: 200 bis 1.300 Schüler bei höchstens drei Schulen brauchen die Zentralausschüsse nicht. -/
theorem zentralausschuss_grenzen :
    zentralausschussNoetig ⟨2026, 9, 1⟩ (musterCluster 199) = some true
      ∧ zentralausschussNoetig ⟨2026, 9, 1⟩ (musterCluster 200) = some false
      ∧ zentralausschussNoetig ⟨2026, 9, 1⟩ (musterCluster 1300) = some false
      ∧ zentralausschussNoetig ⟨2026, 9, 1⟩ (musterCluster 1301) = some true
      ∧ zentralausschussNoetig ⟨2026, 9, 1⟩ { musterCluster 500 with schulen := 4 } = some true := by decide +kernel

/-- § 46 Abs 1: drei Jahre mit 13 Klassen an der Volksschule genügen, 16 an der Mittelschule nicht, zwei Jahre reichen nicht. -/
theorem sbgschoag_teilung_grenzen :
    teilungSchwelle ⟨2026, 9, 1⟩ .volksschule [13, 13, 13] = some true
      ∧ teilungSchwelle ⟨2026, 9, 1⟩ .volksschule [13, 12, 13] = some false
      ∧ teilungSchwelle ⟨2026, 9, 1⟩ .mittelschule [16, 16, 16] = some false
      ∧ teilungSchwelle ⟨2026, 9, 1⟩ .mittelschule [17, 17, 17] = some true
      ∧ teilungSchwelle ⟨2026, 9, 1⟩ .volksschule [13, 13] = none
      ∧ teilungSchwelle ⟨2026, 9, 1⟩ .volksschule [8, 13, 13, 13] = some true
      ∧ teilungSchwelle ⟨2019, 8, 31⟩ .volksschule [13, 13, 13] = none := by decide +kernel

/-- § 46 Abs 2: längstens 36 Monate und längstens weitere 36; sonst nein. -/
theorem sbgschoag_stilllegung_grenzen :
    stilllegung ⟨2026, 9, 1⟩ .ja 36 36 = some .offen ∧ stilllegung ⟨2026, 9, 1⟩ .ja 37 0 = some .nein
      ∧ stilllegung ⟨2026, 9, 1⟩ .ja 36 37 = some .nein ∧ stilllegung ⟨2026, 9, 1⟩ .nein 12 0 = some .nein := by
  decide +kernel

/-- § 21 Abs 4 Z 2: Zustellung am 3. Mai 2027, letzter Tag 3. Mai 2028 (Mittwoch), der 4. Mai ist verspätet. -/
theorem gerichtsfrist_grenzen :
    gerichtlicheFestsetzung ⟨2027, 5, 3⟩ ⟨2028, 5, 3⟩ = some .ja
      ∧ gerichtlicheFestsetzung ⟨2027, 5, 3⟩ ⟨2028, 5, 4⟩ = some .nein
      ∧ gerichtlicheFestsetzung ⟨2027, 5, 3⟩ ⟨2027, 5, 2⟩ = some .nein
      ∧ gerichtlicheFestsetzung ⟨2018, 12, 31⟩ ⟨2019, 5, 1⟩ = none := by decide +kernel

/-- Ende am Samstag (Zustellung 6. März 2026, 6. März 2027): der Montag ist rechtzeitig, der Dienstag verspätet. -/
example : gerichtlicheFestsetzung ⟨2026, 3, 6⟩ ⟨2027, 3, 8⟩ = some .ja := by decide +kernel
example : gerichtlicheFestsetzung ⟨2026, 3, 6⟩ ⟨2027, 3, 9⟩ = some .nein := by decide +kernel

/-- Zustellung am 1. April 2019: das Jahr lief in die Hemmung, am 1. Mai 2020 ist das Begehren noch rechtzeitig, 2021 nicht. -/
example : gerichtlicheFestsetzung ⟨2019, 4, 1⟩ ⟨2020, 5, 1⟩ = some .ja := by decide +kernel
example : gerichtlicheFestsetzung ⟨2019, 4, 1⟩ ⟨2021, 1, 4⟩ = some .nein := by decide +kernel

/-- § 21 Abs 4 Z 3: am dritten Jahrestag noch der Schulerhalter, am Tag danach der Enteignete; nach Vollzug und Zahlung niemand. -/
theorem aufhebung_grenzen :
    aufhebungsberechtigt ⟨2027, 2, 1⟩ ⟨2030, 2, 1⟩ false = some .schulerhalter
      ∧ aufhebungsberechtigt ⟨2027, 2, 1⟩ ⟨2030, 2, 2⟩ false = some .enteigneter
      ∧ aufhebungsberechtigt ⟨2027, 2, 1⟩ ⟨2030, 2, 2⟩ true = some .niemand
      ∧ aufhebungsberechtigt ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ false = none
      ∧ aufhebungsberechtigt ⟨2018, 12, 31⟩ ⟨2020, 2, 1⟩ false = none := by decide +kernel

/-- § 46: drei Jahre zählen, nicht zwei; die Fassung beginnt am 1. September 2019. -/
example : teilungSchwelle ⟨2019, 9, 1⟩ .volksschule [13, 13, 13] = some true ∧
    teilungSchwelle ⟨2019, 9, 1⟩ .volksschule [12, 13, 13] = some false ∧
    teilungSchwelle ⟨2019, 8, 31⟩ .volksschule [13, 13, 13] = none := by decide +kernel

end AustrianLawLean.SbgSchOAG.Errichtung
