import AustrianLawLean.SchVG.Wahl

/-!
# Schülervertretungengesetz: Bundes- und Zentrallehranstaltenschülervertretung (§§ 21 bis 28 SchVG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 25. Dezember 2026, CC BY 4.0. Schülervertretungengesetz – SchVG,
Gesetzesnummer `10009722`. Dokumentnummern (NOR, RIS „gültig ab“): § 21 `NOR40204216` (ab 13. Juli 2018), § 22 `NOR12122946`,
§ 23 `NOR12122947`, § 24 `NOR40204217` (ab 13. Juli 2018), § 25 `NOR40204218` (ab 13. Juli 2018), § 26 `NOR12122950`, § 27
`NOR40204220` (ab 1. Jänner 2019), § 28 `NOR12122952`; ohne Angabe ab 1. September 1990. Frühere Fassungen, gelesen: § 21
`NOR12122945` (dreißig Mitglieder, drei aus den Zentrallehranstalten) und § 25 `NOR12122949` (sechs Mitglieder), § 24
`NOR40150816` und `NOR12122948` (dieselben Zahlen wie heute).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 21 SchVG:** „Der Bundesschülervertretung gehören 29 Mitglieder an […]“
* **§ 22 SchVG:** „Sind weniger als zwei Drittel der Mitglieder zu Sitzungsbeginn anwesend, so können nach dem Verstreichen einer
  Stunde die Wahlen bei Anwesenheit von mindestens der Hälfte der Wahlberechtigten durchgeführt werden, wenn mindestens ein
  Wahlberechtigter aus jedem Schulartbereich anwesend ist.“
* **§ 24 Abs 1 SchVG:** „Zur Abwahl des Bundesschulsprechers ist auf Antrag eines Drittels der Mitglieder der
  Bundesschülervertretung binnen zwei Wochen ab der Antragstellung eine interne Sitzung einzuberufen (§ 30 Abs. 2). Diese interne
  Sitzung hat binnen weiterer zwei Wochen stattzufinden.“
* **§ 24 Abs 2 SchVG:** „Auf eine beabsichtigte Abwahl eines Stellvertreters ist Abs. 1 mit der Maßgabe anzuwenden, daß zur
  Antragstellung nur Mitglieder der Bundesschülervertretung berechtigt sind, die dem Schulartbereich des Abzuwählenden angehören.“
* **§ 24 Abs 3 SchVG:** „Für die Abwahl des Bundesschulsprechers ist die Anwesenheit von zwei Dritteln der Mitglieder der
  Bundesschülervertretung und eine einfache Mehrheit der abgegebenen gültigen Stimmen erforderlich.“
* **§ 27 Abs 2 SchVG:** „Verordnungen zur Festlegung der Frist für die Stimmabgabe sind durch Anschlag an den betreffenden Schulen
  kundzumachen und treten, soweit darin nicht anderes bestimmt ist, mit Ablauf des Tages des Anschlages in der Schule in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (Norm „SchVG“ bei VfGH, VwGH, OGH und BVwG): keine Entscheidung zu den §§ 21 bis 28. Die Volltextsuche ‚Schülervertretungengesetz‘ findet nur die
drei in `SchVG.Wahl` genannten Entscheidungen des BVwG.

## Befunde

* **Liest man das Drittel des § 24 Abs 2 von allen Mitgliedern, erreicht ein Bereich mit neun Mitgliedern nie den Antrag
  (`stellvertreter_antrag_unerreichbar`):** Abs 2 ändert an Abs 1 nur, wer antragsberechtigt ist. Bezieht sich das Drittel weiter
  auf die Mitglieder der Bundesschülervertretung, sind es zehn von 29, ein Bereich hat aus den Ländern aber neun (§ 21 Z 1 bis 3);
  zählen Mitglieder der Zentrallehranstalten zum Bereich, kann er die Zahl erreichen. Näher liegt wohl die Lesart B (ein Drittel
  des Bereichs), weil sonst Abs 2 und 4 kaum Anwendung hätten. Das Modell führt beide und gibt bei Abweichung `offen`.
* **Vor dem 13. Juli 2018 hatte die Bundesschülervertretung 30 Mitglieder (`bundesgroesse`)** und die
  Zentrallehranstaltenschülervertretung sechs statt vier.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 24 Abs 2: Siehe oben. Ob die Mitglieder der Zentrallehranstalten (etwa aus dem Bereich der Höheren technischen Lehranstalten)
  zu einem Schulartbereich des § 6 Abs 1 gehören, sagt § 21 nicht.
* § 24 Abs 1: „binnen weiterer zwei Wochen“ rechnet nach dem Wortlaut ab dem Ende der ersten zwei Wochen oder ab der Einberufung; das
  Modell lässt beides offen (`abwahlSitzungRechtzeitig`).
* § 24 Abs 1 Satz 3: Die vom Ministerium einberufene Sitzung hat „innerhalb weiterer zwei Wochen“ stattzufinden. Das ist derselbe
  Ausdruck wie in Satz 2; `ministerSitzungRechtzeitig` rechnet deshalb wie `abwahlSitzungRechtzeitig`.
* § 22: Die einfache Mehrheit der abgegebenen gültigen Stimmen ist als mehr als die Hälfte gelesen (**Lesart**).

**Annahmen (Lesarten):** (1) „Eines Drittels“ und „zwei Drittel“ heißen mindestens so viele, dass drei mal die Zahl der Anwesenden
(Antragsteller) nicht kleiner als die Zahl beziehungsweise das Doppelte ist. (2) Fristen (zwei Wochen) enden nach § 32 Abs 2
und § 33 Abs 2 AVG mit offener Verschiebung (`Wahl.fristOffen`). (3) Anschläge werden als Tage
gerechnet, nicht als Uhrzeiten. Die Beispiele liegen in 2026 und 2027.

## Nicht modelliert

* Die Vertretung in der Bundesschülervertretung im Verhinderungsfall (§ 7 Abs 4 Satz 3, in `SchVG.Wahl` nur die Nachfolge nach Satz 1),
  die Maßgaben des § 27 Abs 1 zu den §§ 8 bis 18 im Einzelnen (Behörde statt Bildungsdirektion) und die Stimmabgabe durch die
  Post (§ 27 Abs 2 Satz 1).
* § 23 Abs 3 (Zurückgetretene bleiben Mitglieder; § 7 Abs 3 und § 20 sind anzuwenden).

@nicht-modelliert p23/abs3: Fortbestand der Mitgliedschaft ohne eigene Entscheidung; die Verweise auf § 7 Abs 3 und § 20 nicht ausgeführt

@nicht-modelliert p22/t1/satz3: Wahlvorsitz (ältestes Mitglied), keine Rechenregel
@nicht-modelliert p22/t1/satz5: Wahlen bis zum Ende der Sitzung zulässig, keine eigene Funktion
@nicht-modelliert p22/t1/satz6: Sitzungsvorsitz, keine Rechenregel
@nicht-modelliert p23/abs1/satz1: Rücktrittsrecht in einer internen Sitzung, keine Rechenregel
@nicht-modelliert p27/abs2/satz1: Stimmabgabe durch die Post
@nicht-modelliert p27/abs2/satz2: Ermächtigung zur Verordnung über die Frist
@nicht-modelliert p27/abs2/satz4: Hinweis auf die Kundmachung, ohne Zahl oder Frist
@nicht-modelliert p27/abs1: Ersetzung von Behörden und Personen für die §§ 7 bis 20, keine eigene Regel
@nicht-modelliert p28/t1/satz2: Losentscheid wie § 22 (`wahlausgang`)
@nicht-modelliert p28/t1/satz3: Wahlvorsitz, keine Rechenregel
@nicht-modelliert p28/t1/satz5: Wahlen bis zum Ende der Sitzung
@nicht-modelliert p24/abs5: Abgewählte bleiben Mitglieder, Verweis auf § 7 Abs 3

## Geltungsbeginn

§§ 22, 23, 26 und 28 unverändert seit 1. September 1990. §§ 21 und 25 in der heutigen Fassung seit 13. Juli 2018; `bundesMitglieder`
und `zentralMitglieder` rechnen beide Fassungen (Stichtag als Eingabe). § 24 hat seit 1990 dieselben Zahlen. § 27 in der heutigen
Fassung seit 1. Jänner 2019 (die Regel zum Anschlag ist in den früheren Fassungen gleich).
-/
-- Modultabelle: §§ 21 bis 28 SchVG (Bundes- und Zentrallehranstaltenschülervertretung) | `bundesgroesse`, `stellvertreter_antrag_unerreichbar`, `wahlen_nach_einer_stunde`

namespace AustrianLawLean.SchVG.Bund

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.SchVG.Wahl

/-! ## Zusammensetzung (§§ 21, 25 SchVG) -/

/-- Inkrafttreten der heutigen §§ 21 und 25: 13. Juli 2018. -/
def stichtagNeu : Datum := ⟨2018, 7, 13⟩

/-- Inkrafttreten des SchVG (§ 38 Abs 1). -/
def inkrafttreten : Datum := ⟨1990, 9, 1⟩

/-- @key p21
    § 21: neun Landesschulsprecher je Schulartbereich (Z 1 bis 3) und die Mitglieder aus den Zentrallehranstalten (Z 4): zwei
    seit 13. Juli 2018, davor drei (`NOR12122945`). Vor dem Inkrafttreten am 1. September 1990 `none`. -/
def bundesMitglieder (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag inkrafttreten then none
  else some (9 + 9 + 9 + (if Datum.lt stichtag stichtagNeu then 3 else 2))

/-- @key p25
    § 25: je zwei Mitglieder aus den genannten Bereichen, zusammen vier seit 13. Juli 2018, davor sechs (`NOR12122949`). -/
def zentralMitglieder (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag inkrafttreten then none else some (if Datum.lt stichtag stichtagNeu then 6 else 4)

/-- Die Größen vor und nach dem 13. Juli 2018. -/
theorem bundesgroesse :
    bundesMitglieder ⟨2018, 7, 12⟩ = some 30 ∧ bundesMitglieder ⟨2018, 7, 13⟩ = some 29 ∧
      zentralMitglieder ⟨2018, 7, 12⟩ = some 6 ∧ zentralMitglieder ⟨2018, 7, 13⟩ = some 4 ∧
      bundesMitglieder ⟨1990, 8, 31⟩ = none ∧ bundesMitglieder ⟨1990, 9, 1⟩ = some 30 ∧
      zentralMitglieder ⟨1990, 8, 31⟩ = none := by
  decide

/-! ## Wahl des Sprechers (§§ 22, 28 SchVG) -/

/-- Mindestens zwei Drittel von `gesamt`. -/
def zweiDrittel (gesamt n : Nat) : Bool := decide (2 * gesamt ≤ 3 * n)

/-- Mindestens ein Drittel von `gesamt`. -/
def einDrittel (gesamt n : Nat) : Bool := decide (gesamt ≤ 3 * n)

/-- @key p22/t1/satz1, p22/t1/satz4, p28/t1/satz1, p28/t1/satz4, p23/abs1/satz3, p23/abs2/satz3
    § 22 und § 28: Wählen darf die Vertretung bei Anwesenheit von mindestens zwei Dritteln. Waren zu Sitzungsbeginn weniger da,
    darf sie nach dem Verstreichen einer Stunde bei mindestens der Hälfte wählen, wenn jeder Schulartbereich vertreten ist.
    `gesamt` sind alle Mitglieder, `zuBeginn` und `jetzt` die Anwesenden, `minuten` seit Sitzungsbeginn. Mehr Anwesende als
    Mitglieder ist unmöglich (`offen`). § 23 Abs 1 und 2 verweisen für Neuwahlen auf § 22. -/
def wahlenDurchfuehrbar (gesamt zuBeginn jetzt minuten : Nat) (jederBereichVertreten : Bool) : Wertung :=
  if gesamt < jetzt ∨ gesamt < zuBeginn then .offen
  else if zweiDrittel gesamt jetzt ||
      (!zweiDrittel gesamt zuBeginn && decide (60 ≤ minuten) && decide (gesamt ≤ 2 * jetzt) && jederBereichVertreten)
  then .ja else .nein

/-- Mit zwei Dritteln darf immer gewählt werden. -/
theorem wahlen_mit_zwei_dritteln (g z j m : Nat) (b : Bool) (h : 2 * g ≤ 3 * j) (hj : j ≤ g) (hz : z ≤ g) :
    wahlenDurchfuehrbar g z j m b = .ja := by
  have e : ¬ (g < j ∨ g < z) := by omega
  simp [wahlenDurchfuehrbar, zweiDrittel, h, e]

/-- Die 29 Mitglieder der Bundesschülervertretung: 20 sind zwei Drittel, 19 nicht. Mit 15 (die Hälfte) erst nach 60 Minuten und
    nur mit jedem Bereich; mit 14 nie; wer zu Beginn zwei Drittel hatte, bekommt die Erleichterung nicht. -/
theorem wahlen_nach_einer_stunde :
    wahlenDurchfuehrbar 29 20 20 0 false = .ja ∧ wahlenDurchfuehrbar 29 19 19 0 true = .nein ∧
      wahlenDurchfuehrbar 29 15 15 59 true = .nein ∧ wahlenDurchfuehrbar 29 15 15 60 true = .ja ∧
      wahlenDurchfuehrbar 29 15 15 60 false = .nein ∧ wahlenDurchfuehrbar 29 14 14 600 true = .nein ∧
      wahlenDurchfuehrbar 29 20 15 90 true = .nein ∧
      wahlenDurchfuehrbar 29 30 30 0 true = .offen := by
  decide

/-- Die vier Mitglieder der Zentrallehranstaltenschülervertretung (§ 28): drei genügen sofort; mit zwei erst nach einer Stunde und
    mit jedem Bereich. -/
theorem zentral_wahlen :
    wahlenDurchfuehrbar 4 3 3 0 false = .ja ∧ wahlenDurchfuehrbar 4 2 2 59 true = .nein ∧
      wahlenDurchfuehrbar 4 2 2 60 true = .ja ∧ wahlenDurchfuehrbar 4 2 2 60 false = .nein := by
  decide

/-- Ergebnis eines Wahlgangs. -/
inductive Wahlausgang where
  | gewaehlt
  /-- Stimmengleichheit: Das vom Wahlvorsitzenden gezogene Los entscheidet. -/
  | losEntscheidet
  | nichtGewaehlt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- @key p22/t1/satz2
    § 22: einfache Mehrheit der abgegebenen gültigen Stimmen; bei Stimmengleichheit das Los. `stimmen` sind die für den
    Kandidaten, `naechste` die meisten für einen anderen, `gueltig` alle gültigen. Los bei je der Hälfte; ein Gleichstand an der
    Spitze ohne Mehrheit ist `nichtGeregelt` (**Lesart** offen), ebenso unmögliche Eingaben. -/
def wahlausgang (stimmen naechste gueltig : Nat) : Wahlausgang :=
  if gueltig < stimmen + naechste then .nichtGeregelt
  else if gueltig < 2 * stimmen then .gewaehlt
  else if stimmen = naechste ∧ 0 < stimmen then (if 2 * stimmen = gueltig then .losEntscheidet else .nichtGeregelt)
  else .nichtGewaehlt

/-- 11 von 20 gewählt, je 10 Los, 10 gegen 6 nicht, je 8 an der Spitze nicht geregelt; ohne gültige Stimme nicht. -/
theorem wahlausgang_grenzen :
    wahlausgang 11 9 20 = .gewaehlt ∧ wahlausgang 10 10 20 = .losEntscheidet ∧ wahlausgang 10 6 20 = .nichtGewaehlt ∧
      wahlausgang 8 8 20 = .nichtGeregelt ∧ wahlausgang 9 11 20 = .nichtGewaehlt ∧ wahlausgang 0 0 0 = .nichtGewaehlt ∧
      wahlausgang 12 12 20 = .nichtGeregelt := by
  decide

/-! ## Abwahl (§ 24 SchVG) -/

/-- Wen die Abwahl betrifft. -/
inductive Amt where
  | bundesschulsprecher
  | stellvertreter
  deriving DecidableEq, Repr

/-- Antrag nach § 24 Abs 1 und 2: `alle` sind die Mitglieder der Bundesschülervertretung, `bereich` die Mitglieder des
    Schulartbereichs des Abzuwählenden, `antragsteller` die Unterzeichner (beim Stellvertreter nur solche des Bereichs).
    Lesart A: ein Drittel aller Mitglieder, Lesart B: ein Drittel des Bereichs. Beim Bundesschulsprecher gibt es nur eine Lesart. -/
def antragGenuegtLesartA (alle antragsteller : Nat) : Bool := einDrittel alle antragsteller

def antragGenuegtLesartB (amt : Amt) (alle bereich antragsteller : Nat) : Bool :=
  match amt with
  | .bundesschulsprecher => einDrittel alle antragsteller
  | .stellvertreter => einDrittel bereich antragsteller

/-- @key p24/abs1/satz1, p24/abs2
    Antrag auf Abwahl: `ja` oder `nein`, wenn beide Lesarten übereinstimmen, sonst `offen`. Mehr Antragsteller, als es
    Berechtigte gibt, oder ein Bereich, der größer ist als die Vertretung, ist eine unmögliche Eingabe (`offen`). -/
def antragAusreichend (amt : Amt) (alle bereich antragsteller : Nat) : Wertung :=
  if alle < antragsteller ∨ alle < bereich ∨ (amt = .stellvertreter ∧ bereich < antragsteller) then .offen else
  let a := antragGenuegtLesartA alle antragsteller
  let b := antragGenuegtLesartB amt alle bereich antragsteller
  if a == b then (if a then .ja else .nein) else .offen

/-- **Der Antrag auf Abwahl eines Stellvertreters erreicht nach Lesart A nie die Zahl:** Ein Bereich mit neun Mitgliedern hat
    höchstens neun Antragsteller, verlangt werden bei 29 Mitgliedern zehn. -/
theorem stellvertreter_antrag_unerreichbar (antragsteller : Nat) (h : antragsteller ≤ 9) :
    antragGenuegtLesartA ((bundesMitglieder ⟨2026, 12, 25⟩).getD 0) antragsteller = false := by
  have hb : (bundesMitglieder ⟨2026, 12, 25⟩).getD 0 = 29 := by decide
  rw [hb]
  simp only [antragGenuegtLesartA, einDrittel, decide_eq_false_iff_not]
  omega

/-- Beim Stellvertreter: drei von neun sind nach Lesart B genug, nach Lesart A nicht (`offen`); zwei nie; beim
    Bundesschulsprecher braucht es zehn. -/
theorem schvg_antrag_grenzen :
    antragAusreichend .stellvertreter 29 9 3 = .offen ∧ antragAusreichend .stellvertreter 29 9 2 = .nein ∧
      antragAusreichend .stellvertreter 29 11 10 = .ja ∧ antragAusreichend .stellvertreter 29 9 10 = .offen ∧ antragAusreichend .bundesschulsprecher 29 9 9 = .nein ∧
      antragAusreichend .bundesschulsprecher 29 9 10 = .ja := by
  decide

/-- @key p24/abs3, p24/abs4
    Abwahl: beim Bundesschulsprecher Anwesenheit von zwei Dritteln aller Mitglieder und einfache Mehrheit; beim Stellvertreter
    Anwesenheit von zwei Dritteln der Mitglieder des Bereichs, und nur diese stimmen. `anwesend` und `ja`, `gueltig` sind die
    Stimmberechtigten und Stimmen. Unmögliche Zahlen (Bereich größer als die Vertretung, mehr Anwesende als Berechtigte, mehr
    gültige Stimmen als Anwesende, mehr Ja-Stimmen als gültige) sind `offen`. -/
def abgewaehlt (amt : Amt) (alle bereich anwesend ja gueltig : Nat) : Wertung :=
  let basis := match amt with
    | .bundesschulsprecher => alle
    | .stellvertreter => bereich
  if (amt = .stellvertreter ∧ alle < bereich) ∨ basis < anwesend ∨ anwesend < gueltig ∨ gueltig < ja then .offen
  else if zweiDrittel basis anwesend && decide (gueltig < 2 * ja) then .ja else .nein

/-- Bundesschulsprecher: 20 von 29 anwesend und Mehrheit; beim Stellvertreter sechs von neun. Gleichstand wählt nicht ab;
    mehr Anwesende als Berechtigte sind unmöglich. -/
theorem schvg_abwahl_grenzen :
    abgewaehlt .bundesschulsprecher 29 9 20 11 20 = .ja ∧ abgewaehlt .bundesschulsprecher 29 9 19 19 19 = .nein ∧
      abgewaehlt .stellvertreter 29 9 6 4 6 = .ja ∧ abgewaehlt .stellvertreter 29 9 5 5 5 = .nein ∧
      abgewaehlt .bundesschulsprecher 29 9 20 10 20 = .nein ∧ abgewaehlt .stellvertreter 29 9 10 6 10 = .offen ∧
      abgewaehlt .bundesschulsprecher 29 9 20 21 20 = .offen := by
  decide

/-- @key p24/abs1/satz1
    § 24 Abs 1 Satz 1: Einberufung der internen Sitzung binnen zwei Wochen ab der Antragstellung. -/
def abwahlEinberufungRechtzeitig (antrag einberufung : Datum) : Wertung :=
  if unzaehlbar antrag || unzaehlbar einberufung then .offen else
  if Datum.lt einberufung antrag then .nein else
  (fristOffen (antrag.toTag + 14)).rechtzeitig einberufung.toTag

/-- @key p24/abs1/satz2
    § 24 Abs 1 Satz 2: Die Sitzung findet binnen weiterer zwei Wochen statt: gerechnet ab dem Ende der ersten zwei Wochen (bis
    Tag 28 ab Antrag) oder ab der Einberufung; wo die beiden auseinandergehen, `offen`. Eine Sitzung vor der Einberufung ist
    `nein`, eine Einberufung vor dem Antrag unmöglich (`offen`). -/
def abwahlSitzungRechtzeitig (antrag einberufung sitzung : Datum) : Wertung :=
  if unzaehlbar antrag || unzaehlbar einberufung || unzaehlbar sitzung then .offen else
  if Datum.lt einberufung antrag then .offen else
  if Datum.lt sitzung einberufung then .nein else
  let spaet := Regel.avg33.verschiebe (argKalender .offen) true
  let abFrist := (Ende.aus (antrag.toTag + 28) (spaet (spaet (antrag.toTag + 14) + 14))).rechtzeitig sitzung.toTag
  let abEinberufung := (fristOffen (einberufung.toTag + 14)).rechtzeitig sitzung.toTag
  if abFrist = abEinberufung then abFrist else .offen

/-- Antrag am 2. November 2026 (Montag): Einberufung bis 16. November. Wird am 2. November einberufen, sind Sitzungen bis 16.
    November sicher, ab 17. offen, nach dem 30. November zu spät. -/
theorem abwahl_fristen :
    abwahlEinberufungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 16⟩ = .ja ∧
      abwahlEinberufungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 17⟩ = .nein ∧
      abwahlSitzungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2026, 11, 16⟩ = .ja ∧
      abwahlSitzungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2026, 11, 17⟩ = .offen ∧
      abwahlSitzungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2026, 11, 30⟩ = .offen ∧
      abwahlSitzungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ ⟨2026, 12, 1⟩ = .nein ∧
      abwahlSitzungRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ ⟨2027, 1, 11⟩ = .offen ∧
      abwahlEinberufungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 1⟩ = .nein ∧
      abwahlEinberufungRechtzeitig ⟨1999, 11, 2⟩ ⟨1999, 11, 3⟩ = .offen ∧
      abwahlSitzungRechtzeitig ⟨1999, 11, 2⟩ ⟨1999, 11, 3⟩ ⟨1999, 11, 4⟩ = .offen := by
  decide +kernel

/-- @key p24/abs1/satz3
    § 24 Abs 1 Satz 3: Unterbleibt die Einberufung, beruft die Bundesministerin oder der Bundesminister auf Antrag eines Drittels
    ein. `ja`, wenn die Einberufung unterblieben ist und der Antrag genügt. -/
def ministerMussEinberufen (unterblieben : Bool) (antrag : Wertung) : Wertung := if unterblieben then antrag else .nein

/-- @key p24/abs1/satz3
    Die vom Ministerium einberufene Sitzung hat „innerhalb weiterer zwei Wochen“ stattzufinden. Derselbe Ausdruck wie in Satz 2,
    daher dieselbe Rechnung: ab dem Ende der ersten zwei Wochen ab Antrag oder ab der Einberufung, sonst `offen`. -/
def ministerSitzungRechtzeitig (antrag einberufung sitzung : Datum) : Wertung :=
  abwahlSitzungRechtzeitig antrag einberufung sitzung

/-- Ohne Unterbleiben keine Pflicht. Antrag am 2. November 2026, Einberufung durch das Ministerium am 17. November: Sitzung bis
    30. November sicher, am 1. Dezember offen, am 2. Dezember zu spät. -/
theorem minister_beispiele :
    ministerMussEinberufen false .ja = .nein ∧ ministerMussEinberufen true .ja = .ja ∧ ministerMussEinberufen true .offen = .offen ∧
      ministerSitzungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 17⟩ ⟨2026, 11, 30⟩ = .ja ∧
      ministerSitzungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 17⟩ ⟨2026, 12, 1⟩ = .offen ∧
      ministerSitzungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 17⟩ ⟨2026, 12, 2⟩ = .nein ∧
      ministerSitzungRechtzeitig ⟨1999, 11, 2⟩ ⟨1999, 11, 3⟩ ⟨1999, 11, 4⟩ = .offen := by
  decide +kernel

/-! ## Rücktritt des Bundesschulsprechers (§ 23 SchVG) -/

/-- Auf welchem Weg das Amt frei wird. -/
inductive Ausscheiden where
  /-- Rücktritt vom Amt in der Bundesschülervertretung (Abs 1). -/
  | ruecktrittVomAmt
  /-- Rücktritt als Landesschulsprecher (Stellvertreter) (Abs 2). -/
  | ruecktrittImLand
  /-- Ausscheiden aus der Landes- oder Zentrallehranstaltenschülervertretung (Abs 2). -/
  | ausscheiden
  deriving DecidableEq, Repr

/-- @key p23/abs1/satz2, p23/abs2/satz1, p23/abs2/satz2
    § 23: Neuwahl in derselben Sitzung beim Rücktritt vom Amt, sonst in der nächsten internen Sitzung. -/
def neuwahlInDerselbenSitzung : Ausscheiden → Bool
  | .ruecktrittVomAmt => true
  | .ruecktrittImLand => false
  | .ausscheiden => false

/-- @key p23/abs2/satz4
    § 23 Abs 2 Satz 4: Bis zur Neuwahl (Fälle des Abs 2) führt, wen der Zurückgetretene bestimmt; kann er nicht, das Mitglied
    seines Schulartbereichs mit den meisten Wahlpunkten (**Lesart** wie bei § 20: ohne den Zurückgetretenen und ohne den Inhaber eines höheren Amtes,
    `hoeheresAmt`). `none`: nicht
    geregelt (Rücktritt vom Amt, keine Bestimmung trotz Möglichkeit, Gleichstand). -/
def interim {α : Type} [DecidableEq α] (art : Ausscheiden) (kannBestimmen : Bool) (bestimmt : Option α)
    (bereich : List (α × Nat)) (zurueckgetreten : α) (hoeheresAmt : Option α) : Option α :=
  if neuwahlInDerselbenSitzung art then none
  else if kannBestimmen then bestimmt
  else nachfolger bereich zurueckgetreten hoeheresAmt

/-- Abs 1: Neuwahl sofort. Abs 2: der Bestimmte, sonst der Punktbeste ohne den Zurückgetretenen. -/
theorem interim_beispiele :
    neuwahlInDerselbenSitzung .ruecktrittVomAmt = true ∧ neuwahlInDerselbenSitzung .ausscheiden = false ∧
      interim .ruecktrittImLand true (some 3) [(1, 40), (2, 30), (3, 10)] 1 none = some 3 ∧
      interim .ausscheiden false none [(1, 40), (2, 30), (3, 10)] 1 none = some 2 ∧
      interim .ruecktrittVomAmt false none [(1, 40), (2, 30)] 1 none = none ∧
      interim .ausscheiden true none [(1, 40), (2, 30)] 1 none = none ∧
      interim .ausscheiden false none [(1, 40), (2, 30), (3, 10)] 2 (some 1) = some 3 := by
  decide

/-! ## Funktionsdauer und Verordnungen (§§ 26, 27 SchVG) -/

/-- @key p26
    § 26: dieselben Endigungsgründe wie § 7 Abs 3; der Schulwechsel beendet die Funktion nur bei Wechsel des Schulartbereichs
    (§ 25) oder des Zuständigkeitsbereichs. -/
def zentralFunktionEndet (g : SchVG.Landesvertretung.Funktionsende) : Bool := SchVG.Landesvertretung.endetFunktion g

/-- Rücktritt beendet, der Schulwechsel im selben Bereich nicht. -/
theorem zentral_ende :
    zentralFunktionEndet .ruecktritt = true ∧ zentralFunktionEndet .schulwechselOhneBereichswechsel = false := by
  decide

/-- @key p27/abs2/satz3
    § 27 Abs 2: Die Verordnung über die Frist für die Stimmabgabe tritt, soweit darin nicht anderes bestimmt ist, mit Ablauf des
    Tages des Anschlages in Kraft. `abweichend` ist der in der Verordnung bestimmte Tag. -/
def inKraftAb (anschlag : Datum) (abweichend : Option Datum) : Datum :=
  abweichend.getD (Datum.plusTage anschlag 1)

/-- Anschlag am 31. Mai: in Kraft ab 1. Juni, außer die Verordnung bestimmt anderes. -/
theorem inkraft_beispiel :
    inKraftAb ⟨2027, 5, 31⟩ none = ⟨2027, 6, 1⟩ ∧ inKraftAb ⟨2027, 5, 31⟩ (some ⟨2027, 6, 15⟩) = ⟨2027, 6, 15⟩ := by
  decide +kernel

/-! ## Ränder -/

/-- Gleiche Zahlen sind möglich (alle unterschreiben, der Bereich umfasst alle, alle sind da); ein Bereich, der größer ist als
die Vertretung, ist unmöglich. -/
theorem schvg_zahlen_raender :
    antragAusreichend .bundesschulsprecher 29 9 29 = .ja ∧ antragAusreichend .bundesschulsprecher 9 9 3 = .ja ∧
      antragAusreichend .stellvertreter 29 11 11 = .ja ∧
      abgewaehlt .stellvertreter 9 9 6 4 6 = .ja ∧ abgewaehlt .bundesschulsprecher 29 9 29 20 29 = .ja ∧
      abgewaehlt .stellvertreter 9 11 8 6 8 = .offen := by
  decide

/-- Abwahlsitzung: Einberufung vor dem Antrag unmöglich, Sitzung vor der Einberufung `nein`; am Tag der
Einberufung zulässig; jeder Tag vor 2000 macht sie `offen`; Antrag am Samstag, 7. November 2026; vierzehn Tage nach dem 12. Oktober ist der
Nationalfeiertag, die zweite Frist läuft dann ab dem 27. Oktober. -/
theorem schvg_sitzung_raender :
    abwahlSitzungRechtzeitig ⟨2026, 11, 10⟩ ⟨2026, 11, 9⟩ ⟨2026, 11, 20⟩ = .offen ∧
      abwahlSitzungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 10⟩ ⟨2026, 11, 9⟩ = .nein ∧
      abwahlSitzungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 10⟩ ⟨2026, 11, 10⟩ = .ja ∧
      abwahlSitzungRechtzeitig ⟨1999, 11, 2⟩ ⟨2026, 11, 10⟩ ⟨2026, 11, 20⟩ = .offen ∧
      abwahlSitzungRechtzeitig ⟨2026, 11, 2⟩ ⟨1999, 11, 10⟩ ⟨2026, 11, 20⟩ = .offen ∧
      abwahlSitzungRechtzeitig ⟨2026, 11, 7⟩ ⟨2026, 11, 23⟩ ⟨2026, 12, 5⟩ = .ja ∧
      abwahlSitzungRechtzeitig ⟨2026, 11, 7⟩ ⟨2026, 11, 23⟩ ⟨2026, 12, 7⟩ = .offen ∧
      abwahlSitzungRechtzeitig ⟨1999, 11, 2⟩ ⟨2026, 11, 10⟩ ⟨2026, 12, 30⟩ = .offen ∧
      abwahlSitzungRechtzeitig ⟨2026, 10, 12⟩ ⟨2026, 10, 12⟩ ⟨2026, 11, 10⟩ = .offen := by
  decide +kernel

end AustrianLawLean.SchVG.Bund
