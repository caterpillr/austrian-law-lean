import AustrianLawLean.NOeGBezG.Pension

/-!
# NÖ Gemeinde-Bezügegesetz: wer nach 1998 noch unter dieses Gesetz fällt, Optionsrecht und Hinterbliebene (§§ 14 Abs 1, 20 Abs 5, 21 bis 25)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000131, Gesamttext in Kraft am 1. Jänner 2027.
Fassung: § 14 (`LNO40002068`), § 20 (`LNO40002078`), § 22 (`LNO40002080`), § 23 (`LNO40002081`),
§ 24 (`LNO40002082`), § 25 (`LNO40002083`).

Wörtlich (§ 22 Abs 1): „Einen Anspruch auf Bürgermeisterpension nach diesem Gesetz können nur mehr Bürgermeister erwerben, die
mit Ablauf des 30. Juni 1998 zehn Jahre einer Amtszeit im Sinne des § 12 Abs. 1 aufweisen.“
Wörtlich (§ 24 Abs 2 Satz 2): „Für die Bemessung der Bürgermeisterpension zählen diese Zeiten jedoch nur, soweit sie vor dem
1. Juli 1998 liegen.“
Wörtlich (§ 20 Abs 5): „Hinterbliebenen eines Bürgermeisters, der vor dem 9. März 1991 verstorben oder für tot erklärt worden
ist, gebührt keine Hinterbliebenenpension.“

## Annahmen

* **Tatsachen:** ob jemand am 30. Juni 1998 im Amt war, erstmals danach betraut wurde, die Amtszeit bis zu diesem Tag in
  Monaten und der Tag der schriftlichen Erklärung sind Eingaben. Die Erklärung ist „bis zum Ablauf des 31. Dezember 1998“
  fristgerecht (§ 23); das war ein Donnerstag, eine Verschiebung stellt sich nicht.
* **Zehn Jahre nach § 22 Abs 1 und § 24 Abs 2:** mit der Rundung des § 12 Abs 1 (ab 114 Monaten).
* **Optionssatz (§ 24 Abs 3):** Die „ganzzahlige Anzahl“ der Monate vor dem 1. Juli 1998 ist eine Eingabe. Ob der in Abs 3
  genannte § 12 Abs 1 letzte Satz (Rundung ganzer Jahre) auf diese Monate einwirkt, sagt der Text nicht. Gerechnet wird mit den Monaten (**Lesart**);
  `optionsTausendstelProzentGerundet` ist die Gegenlesart, beide fallen bei 66 Monaten auseinander. Unter beiden bleibt der
  Satz unter 50 v.H.
* **§ 19 bei Hinterbliebenen (Lesart):** Die Hinterbliebenenpension ist eine „laufende Zuwendung“ im Sinne des § 19. Beim Tod
  im Amt ist der Todestag der Tag des Ausscheidens.
* **Optionsbeitrag (§ 24 Abs 6 und 7):** Abs 7 sagt nur „zu runden“, nicht wie. `optionsBeitragssatz` rundet kaufmännisch
  (**Lesart**); `optionsBeitragssatzAbgerundet` ist die Gegenlesart, beide fallen bei 60 Monaten auseinander.
* **Ende der Beitragspflicht (§ 24 Abs 5):** „die im Abs. 2 angeführte Gesamtsumme“ von zehn Jahren kann 120 Monate oder, mit
  der Rundung, 114 Monate sein. Bis zum 114. Monat besteht die Pflicht, ab dem 121. nicht mehr, dazwischen `offen`.

## Befunde

* Für Zeiträume nach dem 30. Juni 1998 (§ 21) tritt das NÖ Landes- und Gemeindebezügegesetz 1997 an die Stelle, wenn jemand
  an diesem Tag Bürgermeister mit weniger als zehn Jahren war und nicht rechtzeitig optiert hat, oder erst danach erstmals
  betraut wurde (§ 25 Abs 1). Wer schon davor mit weniger als zehn Jahren ausgeschieden war, kann nach § 22 Abs 1 keine
  Pension nach diesem Gesetz mehr erwerben.
* Wer optiert, kann mit zehn Jahren insgesamt eine Pension nach diesem Gesetz erwerben, deren Satz aber nur die Monate bis
  Juni 1998 zählt und deshalb stets unter 50 v.H. liegt (`optionsSatz_unter_50`).
* Bei 60 Monaten sind das 24,96 v.H. und ein Beitragssatz von 5,88 v.H. (kaufmännisch gerundet).

## Geltungsbeginn

Nicht festgestellt (das RIS nennt nur den Erfassungsstichtag 1. Jänner 2015). Gelesen sind die Übergangsbestimmungen §§ 20
bis 29: §§ 22 bis 25 gelten nach § 21 für Zeiträume nach dem Ablauf des 30. Juni 1998; diesen Tag und die übrigen Tage,
die der Text nennt (9. März 1991, 31. Dezember 1998), führen die Funktionen als Daten.

## Rechtsprechung

* VwGH 2010/12/0176 vom 20. Oktober 2014, ECLI:AT:VWGH:2014:2010120176.X01 (zum GdBezügeG NÖ 1975): Nach § 23 optierende
  Bürgermeister brauchen zehn Jahre Amtszeit, für die Bemessung zählen nur die Zeiten vor dem 1. Juli 1998, die
  späteren Beiträge zählen nicht, obwohl sie zu leisten sind.
* VwGH 2010/12/0176, ECLI:AT:VWGH:2014:2010120176.X02: Auf Optierende ist das NÖ Landes- und Gemeindebezügegesetz 1997 nicht
  wie bei § 22 Abs 3 Z 1 anzuwenden.
* VwGH 94/12/0077 vom 19. März 1997, ECLI:AT:VWGH:1997:1994120077.X01: Die Hinterbliebenenpension nach § 14 Abs 1 setzt voraus,
  dass der Bürgermeister nach dem Inkrafttreten der vierten Novelle (9. März 1991) verstorben ist. Für den 9. März 1991 selbst
  sagt § 20 Abs 5 („vor dem“) nichts Ausschließendes, der Rechtssatz spricht von „nach“: `offen`.

## Nicht modelliert

* § 22 Abs 3 Z 1 und 2 lit b (die anzuwendenden Bestimmungen des Gesetzes von 1997 und des Abschnitts V), § 22 Abs 4 (der
  Bezug als Bemessungsgrundlage ist die Eingabe).
* § 24 Abs 8 (Anteil der Gemeinde und Kürzung der Bezüge nach dem Gesetz von 1997).
* § 25 Abs 2 bis 4 (Aufzinsung und Überweisungsbeträge).
* § 14 Abs 2, 3, 5 und 6 (Verweise auf die GBDO, Beginn). Die Voraussetzungen des § 14 Abs 2 mit der GBDO sind eine Eingabe
  (`weitereVoraussetzungen`), die Eigenschaft als hinterbliebene Person nach Abs 4 ist eine Eingabe (`hinterbliebenePerson`).

@nicht-modelliert 20000131/p14@LNO40002068/abs2: weitere Voraussetzungen nach der GBDO sind eine Eingabe, die GBDO ist nicht gelesen
@nicht-modelliert 20000131/p14@LNO40002068/abs3: Beginn der Hinterbliebenenpension mit dem Monatsersten nach dem Tod
@nicht-modelliert 20000131/p14@LNO40002068/abs4: Kreis der Hinterbliebenen ist eine Eingabe
@nicht-modelliert 20000131/p14@LNO40002068/abs5: Begriff überlebender eingetragener Partner, Teil der Eingabe
@nicht-modelliert 20000131/p14@LNO40002068/abs6: Begriff früherer eingetragener Partner, Teil der Eingabe
@nicht-modelliert 20000131/p20@LNO40002078/abs1: Aufhebung alter Bescheide beim Verordnungserlass 1991, erledigt
@nicht-modelliert 20000131/p20@LNO40002078/abs2: laufende Zuwendungen bleiben von der Novelle LGBl. 1005-6 unberührt; Folge: Altpensionen werden nicht nach § 13 neu bemessen
@nicht-modelliert 20000131/p20@LNO40002078/abs3: Anpassungsfrist für Verordnungen 1991, abgelaufen
@nicht-modelliert 20000131/p20@LNO40002078/abs4: Übergang für Entschädigungen der Mandatare, nicht modelliert
@nicht-modelliert 20000131/p22@LNO40002080/abs3/satz1: anzuwendendes Recht nach 1998, Aufzählung in den folgenden Ziffern
@nicht-modelliert 20000131/p22@LNO40002080/abs3/z1: NÖ Landes- und Gemeindebezügegesetz 1997 daneben, nicht gelesen
@nicht-modelliert 20000131/p22@LNO40002080/abs3/z2/satz1: Einleitung der Aufzählung
@nicht-modelliert 20000131/p22@LNO40002080/abs3/z2/litb: Abschnitt V, soweit er sich auf Abschnitt III bezieht, nicht modelliert
@nicht-modelliert 20000131/p22@LNO40002080/abs4: Bezug als Bemessungsgrundlage ist eine Eingabe
@nicht-modelliert 20000131/p24@LNO40002082/abs4: Höhe der Hinterbliebenenpension nach Optierenden ist nicht gerechnet
@nicht-modelliert 20000131/p24@LNO40002082/abs8: Bezüge nach dem Gesetz 1997 werden gekürzt; nicht gerechnet
@nicht-modelliert 20000131/p25@LNO40002083/abs2: Aufzinsung der geleisteten Beiträge; Folge: Überweisungsbetrag
@nicht-modelliert 20000131/p25@LNO40002083/abs3: Überweisung an die Pensionsversicherung; Folge: Beitragsmonate
@nicht-modelliert 20000131/p25@LNO40002083/abs4: Restbetrag an Pensionskasse oder Versicherung
-/

-- Modultabelle: §§ 14 Abs 1, 20 Abs 5, 22, 23, 24, 25 Abs 1 NÖ GBezG | `stellung`, `beginn`, `optionsSatz_unter_50`

namespace AustrianLawLean.NOeGBezG.Option

open AustrianLawLean.NOeGBezG.Amtsbezug AustrianLawLean.NOeGBezG.Pension AustrianLawLean.Grundlagen Grundlagen.Wertung

/-- Wie ein Bürgermeister nach dem Übergangsrecht steht (§§ 22 bis 25). -/
inductive Stellung where
  /-- § 22 Abs 1: zehn Jahre Amtszeit mit Ablauf des 30. Juni 1998. -/
  | altfall
  /-- §§ 23, 24: weniger als zehn Jahre, am 30. Juni 1998 im Amt, fristgerecht erklärt. -/
  | optiert
  /-- § 25 Abs 1 Z 1 oder 2: das Gesetz von 1997 tritt an die Stelle dieses Gesetzes. -/
  | gesetz1997
  /-- Weder noch (etwa vor dem 30. Juni 1998 mit weniger als zehn Jahren ausgeschieden): § 25 sagt nicht, welches Recht an die
      Stelle tritt; eine Pension nach diesem Gesetz ist nach § 22 Abs 1 aber nicht mehr zu erwerben. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der letzte Tag der Erklärungsfrist nach § 23. -/
def fristOption : Datum := ⟨1998, 12, 31⟩

/-- Wurde die Erklärung nach § 23 fristgerecht abgegeben? `none`: keine Erklärung. -/
def fristgerecht : Option Datum → Bool
  | none => false
  | some d => d.le fristOption

/-- Stellung nach §§ 22, 23 und 25 Abs 1. `ersteBetrauungNach1998` ist die erstmalige Betrauung nach dem 30. Juni 1998,
    `imAmtAm30Juni1998` die Ausübung des Amtes an diesem Tag, `monateBis1998` die Amtszeit bis dahin. Die Widerspruchsfälle
    (neu betraut und zugleich damals im Amt) sind unmöglich und geben `none`.
    @key 20000131/p22@LNO40002080/abs1 @key 20000131/p23@LNO40002081/t1 @key 20000131/p24@LNO40002082/abs1 @key 20000131/p25@LNO40002083/abs1 -/
def stellung (ersteBetrauungNach1998 imAmtAm30Juni1998 : Bool) (monateBis1998 : Nat) (erklaerung : Option Datum) :
    Option Stellung :=
  if ersteBetrauungNach1998 then
    (if imAmtAm30Juni1998 || monateBis1998 != 0 then none else some .gesetz1997)
  else if 10 ≤ amtsjahre monateBis1998 then some .altfall
  else if imAmtAm30Juni1998 then (if fristgerecht erklaerung then some .optiert else some .gesetz1997)
  else some .nichtGeregelt

/-- Fristgerecht ist die Erklärung vom 31. Dezember 1998, nicht mehr die vom 1. Jänner 1999; ohne Erklärung oder ohne Amt am
    Stichtag gibt es keine Option. -/
example : stellung false true 60 (some ⟨1998, 12, 31⟩) = some .optiert ∧
    stellung false true 60 (some ⟨1999, 1, 1⟩) = some .gesetz1997 ∧ stellung false true 60 none = some .gesetz1997 ∧
    stellung false false 60 (some ⟨1998, 7, 1⟩) = some .nichtGeregelt ∧ stellung false true 114 none = some .altfall ∧
    stellung false true 113 none = some .gesetz1997 ∧ stellung true false 0 none = some .gesetz1997 ∧
    stellung true true 0 none = none := by
  decide

/-- Ergebnis für die Pension nach diesem Gesetz. -/
inductive Anspruch where
  /-- Anspruch dem Grunde nach, mit dem Beginn nach dem Alter. -/
  | besteht (ab : Beginn)
  /-- Nach diesem Gesetz kein Anspruch (weniger als zehn Jahre, § 19 oder § 22 Abs 1). -/
  | keiner
  /-- § 25 Abs 1: das Gesetz von 1997 gilt anstelle dieses Gesetzes. -/
  | nach1997
  deriving DecidableEq, Repr

/-- Anspruch und Beginn: § 12 Abs 1 mit § 22 Abs 1 und § 24 Abs 2, §§ 19 und 27. `monate` ist die gesamte Amtszeit bis zum
    Ausscheiden; ist sie kleiner als `monateBis1998`, ist die Eingabe unmöglich (`none`). Z 3 (Unfähigkeit) ist nicht
    geprüft.
    @key 20000131/p24@LNO40002082/abs2/satz1 -/
def beginn (s : Stellung) (monateBis1998 monate : Nat) (ausscheiden : Datum) (lebensmonate : Nat) : Option Anspruch :=
  if monate < monateBis1998 then none
  else match s with
    | .gesetz1997 => some .nach1997
    | .nichtGeregelt => some .keiner
    | .altfall | .optiert =>
      if amtsjahre monate < 10 then some .keiner
      else match beginnNachAlter ausscheiden lebensmonate with
        | .keinAnspruch => some .keiner
        | b => some (.besteht b)

/-- Wer unter das Gesetz von 1997 fällt, hat nach diesem Gesetz keinen Pensionsbeginn, gleich wie lange er im Amt war. -/
theorem beginn_gesetz1997 (mb m l : Nat) (d : Datum) (h : mb ≤ m) :
    beginn .gesetz1997 mb m d l = some .nach1997 := by
  have h' : ¬ m < mb := by omega
  simp [beginn, h']

example : beginn .gesetz1997 60 400 ⟨2010, 1, 31⟩ 800 = some .nach1997 := beginn_gesetz1997 _ _ _ _ (by decide)

/-- Vor dem 30. Juni 1998 mit weniger als zehn Jahren ausgeschieden: auch mit späteren Jahren keine Pension (§ 22 Abs 1). -/
example : stellung false false 60 none = some .nichtGeregelt ∧
    beginn .nichtGeregelt 60 180 ⟨2010, 1, 31⟩ 800 = some .keiner := by
  decide

example : beginn .optiert 60 120 ⟨2008, 1, 31⟩ 738 = some (.besteht .monatNachAusscheiden) ∧
    beginn .optiert 60 113 ⟨2008, 1, 31⟩ 738 = some .keiner ∧
    beginn .optiert 60 114 ⟨2008, 1, 31⟩ 737 = some (.besteht .mitVollendung) ∧
    beginn .altfall 120 119 ⟨2008, 1, 31⟩ 738 = none ∧ beginn .altfall 120 120 ⟨1974, 6, 30⟩ 738 = some .keiner := by
  decide

/-- Abfindung nach § 11 Abs 1: nur für Ausscheiden nach dem 30. Juni 1974 (§ 19) und vor dem 1. Juli 1998 (§ 22 Abs 3 Z 2
    lit a nimmt § 11 für die Zeit danach aus). `none`: keine Abfindung nach dieser Bestimmung.
    @key 20000131/p22@LNO40002080/abs3/z2/lita -/
def abfindung (ausscheiden : Datum) (monate : Nat) : Option Nat :=
  if ausscheiden.le grenze1974 || (⟨1998, 7, 1⟩ : Datum).le ausscheiden then none else abfindungsFaktor monate

example : abfindung ⟨1974, 7, 1⟩ 60 = some 4 ∧ abfindung ⟨1974, 6, 30⟩ 60 = none ∧ abfindung ⟨1998, 6, 30⟩ 60 = some 4 ∧
    abfindung ⟨1998, 7, 1⟩ 60 = none := by
  decide

/-- Abfindung nach fünf Amtsjahren beim Ausscheiden vor dem 1. Juli 1998: das Vierfache, ab 4 Jahren und 6 Monaten; darunter
    keine. Ob der Anspruch heute noch durchsetzbar ist, regelt die Verjährung (`Verjaehrung.verjaehrt`). -/
theorem noeGBezG_abfindung_fuenfJahre : abfindung ⟨1997, 3, 31⟩ 60 = some 4 ∧ abfindung ⟨1997, 3, 31⟩ 54 = some 4 ∧
    abfindung ⟨1997, 3, 31⟩ 53 = none := by
  decide

/-- Prozentsatz der Optionspension in Tausendstel-Prozent (§ 24 Abs 3): ganzzahlige Monate vor dem 1. Juli 1998 mal 0,416.
    @key 20000131/p24@LNO40002082/abs2/satz2 @key 20000131/p24@LNO40002082/abs3 -/
def optionsTausendstelProzent (monateBis1998 : Nat) : Nat := monateBis1998 * 416

/-- Gegenlesart: erst nach § 12 Abs 1 letzter Satz auf ganze Jahre runden, dann die Monate mal 0,416. -/
def optionsTausendstelProzentGerundet (monateBis1998 : Nat) : Nat := amtsjahre monateBis1998 * 12 * 416

/-- Bei 66 Monaten 27,456 v.H. gegen 29,952 v.H.; bei 60 Monaten dasselbe. -/
example : optionsTausendstelProzent 66 = 27456 ∧ optionsTausendstelProzentGerundet 66 = 29952 ∧
    optionsTausendstelProzentGerundet 60 = optionsTausendstelProzent 60 := by
  decide

/-- Wer optiert, hatte weniger als zehn Jahre; sein Satz liegt stets unter 50 v.H. -/
theorem optionsSatz_unter_50 (m : Nat) (h : amtsjahre m < 10) : optionsTausendstelProzent m < 50000 := by
  have h' : ¬ 114 ≤ m := fun hm => by
    have := (amtsjahre_zehn_genau_ab_114 m).mpr hm
    omega
  unfold optionsTausendstelProzent
  omega

example : optionsTausendstelProzent 113 < 50000 := optionsSatz_unter_50 113 (by decide)

/-- 60 Monate geben 24,96 v.H. -/
example : optionsTausendstelProzent 60 = 24960 := by decide

/-- Optionspension in Cent: Bemessungsgrundlage mal Satz nach § 24 Abs 3, `rundungOffen`, wenn es nicht aufgeht. -/
def optionsPension (bemessungCent monateBis1998 : Nat) : Geld :=
  if (bemessungCent * optionsTausendstelProzent monateBis1998) % 100000 = 0 then
    .cent (bemessungCent * optionsTausendstelProzent monateBis1998 / 100000)
  else .rundungOffen

example : optionsPension 100000 60 = .cent 24960 ∧ optionsPension 100001 60 = .rundungOffen := by
  decide

/-- Beitragssatz nach § 24 Abs 6 und 7 in Hundertstel-Prozent: 11,75 v.H. mal Monate vor dem 1. Juli 1998 durch 120,
    kaufmännisch gerundet (Lesart).
    @key 20000131/p24@LNO40002082/abs6 @key 20000131/p24@LNO40002082/abs7 -/
def optionsBeitragssatz (monateBis1998 : Nat) : Nat := (1175 * monateBis1998 + 60) / 120

/-- Gegenlesart: abgerundet. -/
def optionsBeitragssatzAbgerundet (monateBis1998 : Nat) : Nat := 1175 * monateBis1998 / 120

/-- Bei 60 Monaten 5,88 v.H. gegen 5,87 v.H.; bei 113 Monaten 11,06 v.H. -/
example : optionsBeitragssatz 60 = 588 ∧ optionsBeitragssatzAbgerundet 60 = 587 ∧ optionsBeitragssatz 113 = 1106 ∧
    optionsBeitragssatz 0 = 0 := by
  decide

/-- Der Optionsbeitragssatz liegt bei weniger als zehn Jahren unter den 11,75 v.H. des § 17 Abs 1. -/
theorem optionsBeitragssatz_unter_regel (m : Nat) (h : amtsjahre m < 10) : optionsBeitragssatz m < 1175 := by
  have h' : ¬ 114 ≤ m := fun hm => by
    have := (amtsjahre_zehn_genau_ab_114 m).mpr hm
    omega
  unfold optionsBeitragssatz
  omega

example : optionsBeitragssatz 100 < 1175 := optionsBeitragssatz_unter_regel 100 (by decide)

/-- Besteht für einen Monat nach dem 30. Juni 1998, der der `n`-te Monat der gesamten ruhegenussfähigen Zeit ist (die Monate
    davor mitgezählt), Beitragspflicht (§ 24 Abs 5)? Bis 114 ja, ab 121 nein, dazwischen offen (Kopf).
    @key 20000131/p24@LNO40002082/abs5 -/
def beitragspflichtig (n : Nat) : Wertung :=
  if n ≤ 114 then .ja else if n ≤ 120 then .offen else .nein

example : beitragspflichtig 114 = .ja ∧ beitragspflichtig 115 = .offen ∧ beitragspflichtig 120 = .offen ∧
    beitragspflichtig 121 = .nein := by
  decide

/-- Der Tag der vierten Novelle (§ 20 Abs 5 und VwGH 94/12/0077). -/
def tag1991 : Datum := ⟨1991, 3, 9⟩

/-- Der erste Tag, für den §§ 22 bis 25 gelten (§ 21). -/
def tag1998 : Datum := ⟨1998, 7, 1⟩

/-- Hinterbliebenenpension nach § 14 Abs 1: der Bürgermeister hatte am Sterbetag Anspruch auf die Pension oder die dafür
    erforderliche Amtszeit (`amtszeitOderAnspruch`), ist nach dem 30. Juni 1974 aus dem Amt ausgeschieden (`ausscheiden`, beim
    Tod im Amt der Todestag; § 19, Lesart) und nicht vor dem 9. März 1991 gestorben oder für tot erklärt worden (§ 20 Abs 5).
    Am 9. März 1991 selbst `offen` (Rechtssatz: „nach“). Bei Tod ab dem 1. Juli 1998 zählt zusätzlich die Stellung nach
    §§ 22 bis 25 (§ 22 Abs 2, § 24 Abs 4): ohne Stellung als Altfall oder Optierender `nein` nach diesem Gesetz.
    `hinterbliebenePerson`: die Person gehört zum Kreis des § 14 Abs 4. `weitereVoraussetzungen`: die nach § 14 Abs 2 sinngemäß
    geltenden Bestimmungen der GBDO sind erfüllt (nicht gelesen). Ein `ja` gibt es erst, wenn beide bejaht sind; es ist ein
    Anspruch dem Grunde nach.
    @key 20000131/p14@LNO40002068/abs1 @key 20000131/p20@LNO40002078/abs5 @key 20000131/p22@LNO40002080/abs2 -/
def hinterbliebeneNachTod (ausscheiden tod : Datum) (s : Stellung) (amtszeitOderAnspruch : Bool)
    (hinterbliebenePerson weitereVoraussetzungen : Wertung) : Wertung :=
  let zeitlich : Wertung :=
    if !amtszeitOderAnspruch || ausscheiden.le grenze1974 || tod.lt tag1991 then .nein
    else if tod = tag1991 then .offen
    else if tod.lt tag1998 then .ja
    else match s with
      | .altfall | .optiert => .ja
      | .gesetz1997 | .nichtGeregelt => .nein
  zeitlich.und (hinterbliebenePerson.und weitereVoraussetzungen)

/-- Beide Seiten der Grenzen 1974 (Ausscheiden), 9. März 1991 und 1. Juli 1998 (Tod), mit bejahter Person und Voraussetzungen. -/
example : hinterbliebeneNachTod ⟨1974, 6, 30⟩ ⟨1995, 1, 1⟩ .altfall true .ja .ja = .nein ∧
    hinterbliebeneNachTod ⟨1974, 7, 1⟩ ⟨1995, 1, 1⟩ .altfall true .ja .ja = .ja ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1991, 3, 8⟩ .altfall true .ja .ja = .nein ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1991, 3, 9⟩ .altfall true .ja .ja = .offen ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1991, 3, 10⟩ .gesetz1997 true .ja .ja = .ja ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1998, 6, 30⟩ .nichtGeregelt true .ja .ja = .ja ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1998, 7, 1⟩ .nichtGeregelt true .ja .ja = .nein ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1998, 7, 1⟩ .gesetz1997 true .ja .ja = .nein ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1998, 7, 1⟩ .optiert true .ja .ja = .ja ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨2000, 1, 1⟩ .altfall false .ja .ja = .nein := by
  decide

/-- Ohne Bejahung der Person oder der weiteren Voraussetzungen gibt es kein `ja`; ein Nein zu einer von beiden schließt aus. -/
example : hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1995, 1, 1⟩ .altfall true .offen .ja = .offen ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1995, 1, 1⟩ .altfall true .ja .offen = .offen ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1995, 1, 1⟩ .altfall true .nein .ja = .nein ∧
    hinterbliebeneNachTod ⟨1990, 1, 1⟩ ⟨1995, 1, 1⟩ .altfall true .ja .nein = .nein := by
  decide

end AustrianLawLean.NOeGBezG.Option
