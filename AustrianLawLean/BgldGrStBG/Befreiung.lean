import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Grundsteuerbefreiungsgesetz 1995 (§§ 1 bis 5, § 7)

Gesetzesnummer `10000392`. Keine Rechtsauskunft. Siehe README.

Fassung: § 1 (`LBG40027468`), § 2 (`LBG40027469`), § 3 (`LBG40027470`), § 4 (`LBG12005311`), § 5 (`LBG40007684`), § 6 (`LBG12005313`),
§ 7 (`LBG40027471`), § 8 (`LBG40027472`); geltende Fassungen am 31. Dezember 2026 (RIS). Seit 19. Dezember 2024 gelten § 1, § 2, § 3, § 7
und § 8 in dieser Fassung, § 4 seit 1. Jänner 1996, § 5 seit 1. Jänner 2007, § 6 seit 1. Jänner 1996 (das Gesetz selbst seit 1. Jänner 1996).

Für das Modell gelesene Vorfassungen (RIS, Abfrage am 31. Dezember 2026, jeweils zum genannten Stichtag): § 1 (`LBG12005308`, 1. Juni 2006;
`LBG40007681`, 1. Jänner 2019; `LBG40021060`, 1. Jänner 2024), § 2 (`LBG12005309`, `LBG40007682`, `LBG40021061`), § 3 (`LBG12005310`,
`LBG40009951`), § 5 (`LBG12005312`), § 7 (`LBG12005314`). Die Dauer (§ 2 Abs 1), die Folge der Verspätung (§ 2 Abs 3), die Sechsmonatsfrist
(§ 3 Abs 2) und die Regel für Bescheide vor 1996 (§ 7 Abs 1) lauten in allen gelesenen Fassungen in der Sache gleich; § 2 Abs 2 unterscheidet
sich in den Verweisen auf das Bewertungsgesetz. § 1 Abs 2 gibt es in der Fassung zum 1. Juni 2006 nicht; er nennt in den Fassungen zum
1. Jänner 2019 und 1. Jänner 2024 keine Frist. Die 24 Monate und der Maßstab nach dem Wohnbauförderungsgesetz 2018 kamen mit LGBl. Nr. 99/2024.

Zitate (wörtlich, RIS):

§ 2 Abs 1 Bgld. GStBefG 1995: „Die Grundsteuerbefreiung wird auf die Dauer von 15 Jahren gewährt.“

§ 2 Abs 3 Bgld. GStBefG 1995: „Wird der Antrag auf Grundsteuerbefreiung nicht fristgerecht eingebracht (§ 3 Abs. 2), so kann die
Steuerbefreiung nur mit Wirksamkeit von dem auf die Einbringung des Antrages nächstfolgenden 1. Jänner für die restliche Dauer des
Befreiungszeitraumes gemäß Abs.1 und 2 gewährt werden.“

§ 3 Abs 2 Bgld. GStBefG 1995: „Der Antrag auf Grundsteuerbefreiung ist innerhalb von sechs Monaten ab Datum der Ausstellung des
Einheitswert- und Grundsteuermessbescheides (§ 2 Abs. 2) bei der Gemeinde einzubringen.“

§ 4 Abs 2 Bgld. GStBefG 1995: „Für die Ermittlung des Hundertsatzes ist das Verhältnis des Einheitswertes des gesamten Steuergegenstandes
(Bodenwert und Gebäudewert) zum Einheitswert der begünstigten Bauführung maßgebend. Der so ermittelte Hundertsatz ist auf eine ganze Zahl
aufzurunden.“

§ 5 Abs 1 Bgld. GStBefG 1995 (Auszug): „so erlischt die Grundsteuerbefreiung mit Ablauf des Kalenderjahres, in dem die genannten
Maßnahmen wirksam werden.“

§ 7 Abs 1 Bgld. GStBefG 1995: „Für Neubauten und Aufbauten gemäß § 1, für die der Einheitswert- und Grundsteuermessbescheid vor dem
1. Jänner 1996 wirksam wurde, kann die Grundsteuerbefreiung nur mit Wirksamkeit von dem auf die Einbringung des Antrages nächstfolgenden
1. Jänner für die restliche Dauer des Befreiungszeitraumes gemäß § 2 Abs. 1 und 2 gewährt werden.“

## Rechtsprechung

Abfrage am 31. Dezember 2026 (Leser, RIS-Website): Verfassungsgerichtshof, Suchwort „Grundsteuerbefreiung“ (16 Treffer), einschlägig
VfGH 20. 9. 2024, G3/2024 u. a., ECLI:AT:VFGH:2024:G3.2024, Rechtssatz JFR_20240920_24G00003_01: »Unzulässigkeit des Antrags des LVwG
Burgenland auf Aufhebung des § 1 Abs. 2 Bgld GrundsteuerbefreiungsG 1995 idF LGBl 21/2007 wegen zu engen Anfechtungsumfangs.«
Die Anträge wurden zurückgewiesen, weil § 1 Abs 2 mit § 1 Abs 1 untrennbar zusammenhängt. Die Entscheidung betrifft die Fassung von
2007; der Wortlaut des § 1 Abs 2 ist seit der Änderung LGBl 99/2024 ein anderer. Dieses Modell rechnet die heutige Fassung; die
Entscheidung ist deshalb nur Quelle für die Entstehungsgeschichte, nicht für eine Aussage zum geltenden Text.
Beim VwGH ergab dasselbe Suchwort 36 Treffer, zum Burgenland nur zwei aus den Jahren 1956 und 1983, also zum Vorgängerrecht (nicht
gelesen). Keine Entscheidung des Landesverwaltungsgerichts Burgenland konnte abgefragt werden (Suchformular nur per Postback).

## Spannungen

Keine erfasst.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 1996 (§ 8 Abs 1). Materialien (ErläutRV) sind nicht im RIS und nicht gelesen; der Ausschussbericht zur
Fassung 2007 ist nicht gelesen. Die Änderungen des § 1 Abs 2, § 2 Abs 2, § 3 Abs 2 und § 7 Abs 1 (Fassung LGBl. Nr. 99/2024, § 8 Abs 6)
gelten laut RIS seit 19. Dezember 2024 (`fassung2024`). Ältere Bescheide rechnet `befreitImJahr`, weil die gerechneten Regeln vorher in der
Sache gleich lauteten (siehe oben). Nur beim Weg nach § 1 Abs 2 wirkt die Fassung: Vor dem 19. Dezember 2024 gab es keine Antragsfrist,
vor dem 1. Jänner 2007 keinen Weg ohne Förderzusage. Liegt die Baufreigabe vor dem 19. Dezember 2024 und der Antrag danach, ist eine
Versäumung der 24 Monate `offen` (keine Übergangsbestimmung, Lesart). Die Frühjahrs-2020-Hemmung ist in `rechtzeitigBis` vereinfacht
berücksichtigt (Lesart).

## Befunde

* Der Wortlaut des § 4 Abs 2 nennt das Verhältnis „des Einheitswertes des gesamten Steuergegenstandes (Bodenwert und Gebäudewert) zum Einheitswert der
  begünstigten Bauführung“, also gesamt zu begünstigt. Dieses Verhältnis ist mindestens 1 und, auf ganze Zahlen aufgerundet, ein Hundertsatz von mindestens 100. Ob dieses Verhältnis selbst die Kürzung ‚um den Hundertsatz‘ sein soll, sagt „maßgebend“ nicht; die Formel ist unvollständig. Das Modell rechnet deshalb den Anteil der begünstigten Bauführung am
  gesamten Steuergegenstand (siehe `hundertsatz`). Das ist eine Lesart; der Wortlaut ist für die Kürzung nicht eindeutig.

## Annahmen

* Bei Postsendung zählt für die Sechsmonatsfrist der Tag der Aufgabe (§ 108 Abs 4 BAO: „Die Tage des Postenlaufes werden in die Frist nicht
  eingerechnet.“, `NOR12043881`); `postAufgabe`. Für die Wirkung eines verspäteten Antrags (§ 2 Abs 3, „Einbringung“) zählt das Einlangen.
* Die Frühjahrs-2020-Hemmung ist als Lesart übernommen; ob sie für Fristen der BAO gilt, ist nicht belegt.
* Der Befreiungszeitraum von 15 Jahren sind 15 Kalenderjahre, beginnend mit dem Kalenderjahr, mit dem der Bescheid wirksam wird (§ 2 Abs 2),
  also das Beginnjahr bis einschließlich Beginnjahr + 14 (`letztesJahr`). Lesart.
* Ein Antrag vor der Ausstellung des Bescheids zählt als rechtzeitig (Lesart).
* Die Sechsmonatsfrist des § 3 Abs 2 wird nach Monaten gezählt: der Tag der Ausstellung zählt nicht mit, das Ende ist der gleiche Tag des
  sechsten Monats danach (`Datum.plusMonate`, Klemmregel). Die Verschiebung eines Endes auf einen Werktag nach § 108 Abs 3 BAO gilt nach
  § 3 Abs 4 für das Verfahren. Liegt der Eingang zwischen dem rechnerischen und dem verschobenen Ende, ist die Rechtzeitigkeit `offen`
  (`rechtzeitigBis`); die Entscheidung über diese Lesart liegt beim Leser. Vor 2010 galt die Landesabgabenordnung (§ 3 Abs 4 in der
  Vorfassung `LBG12005310`); deren Verschiebungsregel ist nicht gelesen, der Zwischenraum bleibt `offen`.
* Die Frist von 24 Monaten des § 1 Abs 2 wird ebenso behandelt: Zählung nach Monaten, Verschiebung offen.
* Erlöschen nach § 5: Das Jahr, in dem die Maßnahme wirksam wird, ist noch befreit (Lesart von „mit Ablauf des Kalenderjahres“);
  ab dem Folgejahr nicht mehr.
* Ob eine Förderungszusicherung erteilt wurde (`zusicherung`) und ob die Landesregierung die Förderbarkeit festgestellt hat
  (`foerderbar`), sind Tatsachen beziehungsweise Wertungen, die die Eingabe liefert. Das Modell entscheidet keines davon.
* Die Zusage nach § 1 Abs 1 setzt eine Zusicherung nach einem der dort genannten Wohnbauförderungsgesetze voraus; welches Gesetz
  maßgeblich ist, ist Eingabe, keine Rechtsfrage des Modells.

## Nicht modelliert

* § 1 Abs 1 und 2, „Neubauten von Eigenheimen, Wohnungen und Wohnheimen sowie für Aufbauten bestehender Bauten“: nur als Tatsache `neubauOderAufbau`.
* § 4 Abs 1 und Abs 3: Der Steuerbefreiungsbescheid und die Neufestsetzung des Ausmaßes bei Änderung der Berechnungsgrundlage. Die
  Kürzung in Euro wird nicht gerechnet (der Text sagt nicht, wie zu runden ist).
* § 5 Abs 1 Satz 2 und § 6: Mitteilungspflicht der Landesregierung; die Zuständigkeit der Gemeinde (eigener Wirkungsbereich, Lage
  des Steuergegenstandes), ohne Rechtsfolge in diesem Modell.
* § 7 Abs 2 bis 4: anhängige Verfahren nach dem Gesetz 1952 und 1950 sowie die Altbefreiungen (§ 7 Abs 3). Der Wegfall der Wohnnutzung nach
  § 7 Abs 4 wird nicht modelliert.
* § 8 Abs 2 bis 6: Außerkrafttreten und Änderungsgesetze. Außer der Geltung der Fassung von 2024 (§ 8 Abs 6) bleibt das ungerechnet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 bis 5, § 7 Bgld. GStBefG 1995 (Burgenland) | `befreitImJahr`, `hundertsatz`, `wirksamImJahr`

namespace AustrianLawLean.BgldGrStBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Der Weg zur Befreiung: § 1 Abs 1 (Zusicherung der Förderung) oder § 1 Abs 2 (Feststellung der Förderbarkeit). -/
inductive Weg where
  | zusage
  | feststellung
  deriving DecidableEq, Repr

/-- Entzug der Förderung nach § 5 Abs 1 und 2. `keiner` heißt: geprüft, die Förderung ist nicht entzogen. -/
inductive Entzug where
  | keiner
  | wirksamIm (jahr : Nat)
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Befreiungsfalls. -/
structure Fall where
  /-- § 1 Abs 1 und 2: Neubau oder Aufbau, durch den eine neue Wohnung entsteht (Tatsache). -/
  neubauOderAufbau : Bool
  /-- Der Weg nach § 1 Abs 1 oder Abs 2. -/
  weg : Weg
  /-- § 1 Abs 1: Die Zusicherung der Förderung ist erteilt (maßgeblich für `weg = zusage`). -/
  zusicherung : Bool
  /-- § 1 Abs 2: Die Landesregierung hat festgestellt, dass die Voraussetzungen der Förderbarkeit vorliegen (Wertung). -/
  foerderbar : Wertung := .offen
  /-- Baufreigabe oder Baubewilligung; ab ihr laufen die 24 Monate des § 1 Abs 2. -/
  baufreigabe : Datum
  /-- Eingang des Antrags auf Feststellung der Förderbarkeit (§ 1 Abs 2). -/
  feststellungsAntrag : Datum
  /-- Ausstellung des Einheitswert- und Grundsteuermessbescheids (§ 3 Abs 2, Beginn der Sechsmonatsfrist). -/
  bescheidAusgestellt : Datum
  /-- Kalenderjahr, mit dem dieser Bescheid wirksam wird (§ 2 Abs 2). -/
  bescheidWirksamJahr : Nat
  /-- Einlangen des Antrags auf Grundsteuerbefreiung bei der Gemeinde (§ 3 Abs 2). -/
  antragEingebracht : Datum
  /-- § 108 Abs 4 BAO: Tag der Aufgabe bei der Post; `none`: nicht mit der Post geschickt. -/
  postAufgabe : Option Datum
  /-- Entzug der Förderung (§ 5). -/
  entzug : Entzug

/-- Die Lage eines Eingangs zu einer Frist. `von` ist der Beginn der Frist, `rechnerisch` ihr Ende ohne Verschiebung, `eingebracht`
    der Eingang. Liegt der Eingang nach dem rechnerischen Ende, aber bis zum Ende nach § 108 Abs 3 BAO (nächster Werktag), ist
    die Lage `offen` (Lesart). Läuft die Frist durch das Frühjahr 2020 (COVID-19-Hemmung, vereinfacht: 22. März bis 30. April 2020),
    kann sich das Ende verlängert haben: ein `nein` wird dann `offen`. Ein `ja` bleibt `ja`.     @key p3/abs4
    -/
def rechtzeitigBis (von rechnerisch eingebracht : Datum) : Wertung :=
  let r : Wertung := if Datum.le eingebracht rechnerisch then .ja
    else if Datum.le eingebracht (fristendeBao108 rechnerisch) then .offen
    else .nein
  if Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (fristendeBao108 rechnerisch) then
    (match r with
      | .nein => .offen
      | x => x)
  else r

/-- Die Fassung LGBl. Nr. 99/2024 (§ 1 Abs 2 mit Antragsfrist) gilt seit dem 19. Dezember 2024 (§ 8 Abs 6). -/
def fassung2024 : Datum := ⟨2024, 12, 19⟩

/-- Den Weg ohne Förderzusage (§ 1 Abs 2) gibt es seit dem 1. Jänner 2007 (§ 8 Abs 3, LGBl. Nr. 21/2007). -/
def abs2Seit : Datum := ⟨2007, 1, 1⟩

/-- § 1 Abs 1 und 2: Liegt der Gegenstand der Befreiung vor (Neubau oder Aufbau mit Zusage oder Feststellung der Förderbarkeit)?
    Beim Weg nach Abs 2 zählt seit dem 19. Dezember 2024 auch die Frist von 24 Monaten ab Baufreigabe (`rechtzeitigBis`); für Anträge davor
    nannte Abs 2 keine Frist, vor 2007 gab es ihn nicht. Liegt die Baufreigabe vor dem 19. Dezember 2024 und der Antrag danach zu spät,
    ist das `offen` (keine Übergangsbestimmung).
    @key p1/abs1
    @key p1/abs2 -/
def gegenstand (f : Fall) : Wertung :=
  if f.neubauOderAufbau then
    match f.weg with
    | .zusage => ofBool f.zusicherung
    | .feststellung =>
      if Datum.lt f.feststellungsAntrag abs2Seit then .nein
      else if Datum.lt f.feststellungsAntrag fassung2024 then f.foerderbar
      else
        let r := rechtzeitigBis f.baufreigabe (f.baufreigabe.plusMonate 24) f.feststellungsAntrag
        und f.foerderbar (if Datum.lt f.baufreigabe fassung2024 ∧ r ≠ .ja then .offen else r)
  else .nein

/-- § 2 Abs 1: Der Befreiungszeitraum umfasst 15 Kalenderjahre ab dem Beginnjahr; `letztesJahr` ist das letzte (Lesart,
    siehe Annahmen).
    @key p2/abs1 -/
def letztesJahr (beginn : Nat) : Nat := beginn + 14

/-- § 7 Abs 1: Der Bescheid wurde vor dem 1. Jänner 1996 wirksam.
    @nicht-modelliert 10000392/p7/abs2: anhängige Verfahren vor dem Inkrafttreten 1996; kein Fall der Eingabe.
    @nicht-modelliert 10000392/p7/abs3: Altbefreiungen nach altem Recht, nicht Gegenstand des Modells.
    @nicht-modelliert 10000392/p7/abs4: Wegfall der Wohnnutzung bei Bauten nach dem Gesetz 1952; die Eingabe kennt diesen Umstand nicht.
    @key p7/abs1 -/
def altbescheid (f : Fall) : Bool := decide (f.bescheidWirksamJahr < 1996)

/-- § 108 Abs 4 BAO: Der für die Sechsmonatsfrist maßgebende Tag ist bei Postsendung die Aufgabe. `none`, wenn die Aufgabe nach dem
    Einlangen läge (unmögliche Eingabe). -/
def fristTag (f : Fall) : Option Datum :=
  match f.postAufgabe with
  | none => some f.antragEingebracht
  | some a => if Datum.le a f.antragEingebracht then some a else none

/-- Die Rechtzeitigkeit des Antrags nach § 3 Abs 2 (`offen` bei unmöglicher Eingabe). -/
def antragRechtzeitig (f : Fall) : Wertung :=
  match fristTag f with
  | none => .offen
  | some t => rechtzeitigBis f.bescheidAusgestellt (f.bescheidAusgestellt.plusMonate 6) t

/-- § 2 Abs 2 und 3, § 3 Abs 2 und § 7 Abs 1: Wirkt die Befreiung im Jahr `j`? Ohne rechtzeitigen Antrag (§ 3 Abs 2) und bei
    Altbescheiden (§ 7 Abs 1) wirkt sie erst vom 1. Jänner nach der Einbringung an, für die restliche Dauer. Ist die Rechtzeitigkeit
    `offen`, ist es das auch für die Jahre von Beginn bis zu diesem 1. Jänner.
    @key p2/abs2
    @key p2/abs3
    @key p3/abs2
    @key p7/abs1 -/
def wirksamImJahr (f : Fall) (j : Nat) : Wertung :=
  let beginn := f.bescheidWirksamJahr
  let spaet := f.antragEingebracht.jahr + 1
  if j < beginn ∨ letztesJahr beginn < j then .nein
  else if altbescheid f then (if spaet ≤ j then .ja else .nein)
  else match antragRechtzeitig f with
    | .ja => .ja
    | .nein => if spaet ≤ j then .ja else .nein
    | .offen => if spaet ≤ j then .ja else .offen

/-- § 1, § 2, § 3 Abs 2 und § 5: Die Befreiung gilt im Jahr `j`: Gegenstand, Wirkung nach Antragslage und kein Entzug
    (das Jahr des Entzugs zählt noch als befreit, Lesart).
    @nicht-modelliert 10000392/p3/abs1: Form des schriftlichen Antrags, ohne Rechtsfolge im Modell.
    @nicht-modelliert 10000392/p3/abs3: Unterlagen, die dem Antrag anzuschließen sind; die Eingabe unterstellt sie.
    @key p5/abs1
    @key p5/abs2 -/
def befreitImJahr (f : Fall) (j : Nat) : Wertung :=
  let entzogen : Bool := match f.entzug with
    | .keiner => false
    | .wirksamIm e => decide (e < j)
  und (und (gegenstand f) (wirksamImJahr f j)) (ofBool (!entzogen))

/-- § 4 Abs 2: Der Hundertsatz der Kürzung des Jahresbetrags ist der Anteil der begünstigten Bauführung am gesamten
    Steuergegenstand, aufgerundet auf eine ganze Zahl (Lesart, siehe Befunde). Beträge in ganzen Cent. Unmögliche Eingaben
    (kein Gesamtwert, begünstigter Teil größer als das Ganze) ergeben `none`.
    @nicht-modelliert 10000392/p4/abs3: Neufestsetzung nach Änderung der Berechnungsgrundlage braucht einen Ereignisgrund, den die Eingabe nicht liefert.
    @nicht-modelliert 10000392/p4/abs1: die Festsetzung des Ausmaßes im Bescheid; gerechnet wird nur der Hundertsatz (Abs 2).
    @key p4/abs2 -/
def hundertsatz (gesamt begunstigt : Nat) : Option Nat :=
  if 0 < gesamt ∧ begunstigt ≤ gesamt then some ((100 * begunstigt + gesamt - 1) / gesamt) else none

/-! ## Sätze und Beispiele -/

/-- Beispiel: Gebäude mit Förderungszusage, Bescheid vom 13. März 2025 (wirksam 2025), Antrag am Samstag, 13. September 2025, dem letzten
    Tag der sechs Monate. -/
def beispielAntrag : Fall :=
  { neubauOderAufbau := true, weg := .zusage, zusicherung := true, foerderbar := .offen,
    baufreigabe := ⟨2024, 5, 4⟩, feststellungsAntrag := ⟨2024, 6, 1⟩,
    bescheidAusgestellt := ⟨2025, 3, 13⟩, bescheidWirksamJahr := 2025,
    antragEingebracht := ⟨2025, 9, 13⟩, postAufgabe := none, entzug := .keiner }

/-- Der Antrag am letzten Tag der Sechsmonatsfrist ist rechtzeitig (Befreiung ab 2025). -/
theorem frist_letzter_tag_rechtzeitig : befreitImJahr beispielAntrag 2025 = .ja := by decide +kernel

/-- Der Antrag am Dienstag, 16. September 2025, also nach dem verschobenen Ende (Montag, 15. September): die Befreiung beginnt
    erst am 1. Jänner 2026. -/
def beispielSpaet : Fall := { beispielAntrag with antragEingebracht := ⟨2025, 9, 16⟩ }

theorem frist_einen_tag_spaeter : befreitImJahr beispielSpaet 2025 = .nein ∧ befreitImJahr beispielSpaet 2026 = .ja := by
  decide +kernel

/-- Der Befreiungszeitraum endet mit dem 15. Kalenderjahr: 2039 ist das letzte Jahr, 2040 nicht mehr befreit. -/
theorem befreiung_letztes_jahr : befreitImJahr beispielAntrag 2039 = .ja ∧ befreitImJahr beispielAntrag 2040 = .nein := by
  decide +kernel

/-- Die Sechsmonatsfrist ab 13. März 2025 endet nach Monaten am Samstag, 13. September 2025. Der Werktag danach ist Montag,
    der 15. September. Eingänge am 13. sind rechtzeitig, am 14. und 15. September `offen` (Lesart der Verschiebung), ab dem
    16. September nicht rechtzeitig. -/
theorem fristende_verschoben_offen :
    rechtzeitigBis ⟨2025, 3, 13⟩ ((⟨2025, 3, 13⟩ : Datum).plusMonate 6) ⟨2025, 9, 13⟩ = .ja ∧
    rechtzeitigBis ⟨2025, 3, 13⟩ ((⟨2025, 3, 13⟩ : Datum).plusMonate 6) ⟨2025, 9, 14⟩ = .offen ∧
    rechtzeitigBis ⟨2025, 3, 13⟩ ((⟨2025, 3, 13⟩ : Datum).plusMonate 6) ⟨2025, 9, 15⟩ = .offen ∧
    rechtzeitigBis ⟨2025, 3, 13⟩ ((⟨2025, 3, 13⟩ : Datum).plusMonate 6) ⟨2025, 9, 16⟩ = .nein := by
  decide +kernel

/-- Nach dem letzten Jahr des Befreiungszeitraums ist die Befreiung ausgeschlossen (für jeden Fall). -/
theorem nach_letztem_jahr_nein (f : Fall) (j : Nat) (h : letztesJahr f.bescheidWirksamJahr < j) :
    wirksamImJahr f j = .nein := by
  unfold wirksamImJahr
  simp [h]

/-- Vor dem Beginnjahr ist die Befreiung ausgeschlossen (für jeden Fall). -/
theorem vor_beginn_nein (f : Fall) (j : Nat) (h : j < f.bescheidWirksamJahr) :
    wirksamImJahr f j = .nein := by
  unfold wirksamImJahr
  simp [h]

/-- Hundertsatz: 1000 Cent gesamt, 333 begünstigt, ergibt 33,3 Prozent, aufgerundet 34. -/
theorem hundertsatz_aufrunden : hundertsatz 1000 333 = some 34 := by decide

/-- Der Unterschied zur Lesart nach dem Wortlaut (gesamt zu begünstigt): dort ergäbe sich 301 Prozent. -/
theorem hundertsatz_lesart : hundertsatz 1000 333 = some 34 ∧ (100 * 1000 + 332) / 333 = 301 := by decide

theorem hundertsatz_ganz : hundertsatz 1000 500 = some 50 ∧ hundertsatz 1000 501 = some 51 ∧ hundertsatz 1000 1000 = some 100 := by
  decide

theorem hundertsatz_unmoeglich : hundertsatz 0 0 = none ∧ hundertsatz 1000 1001 = none := by decide

/-- Der Entzug im Jahr 2028: das Jahr 2028 zählt noch als befreit (Lesart), ab 2029 nicht mehr. -/
def beispielEntzug : Fall := { beispielAntrag with entzug := .wirksamIm 2028 }

theorem bgld_entzug_ende : befreitImJahr beispielEntzug 2028 = .ja ∧ befreitImJahr beispielEntzug 2029 = .nein := by
  decide +kernel

/-- Altbescheid vor 1996 (§ 7 Abs 1): der Antrag im Jahr 1996 wirkt erst ab 1997 (Regel der Wirkung, ohne Gate). -/
def beispielAlt : Fall :=
  { beispielAntrag with bescheidWirksamJahr := 1995, bescheidAusgestellt := ⟨1995, 3, 1⟩, antragEingebracht := ⟨1996, 3, 1⟩ }

theorem altbescheid_spaet : wirksamImJahr beispielAlt 1996 = .nein ∧ wirksamImJahr beispielAlt 1997 = .ja := by
  decide +kernel

/-- Ein älterer Bescheid (2010) wird gerechnet: rechtzeitiger Antrag: befreit von 2010 bis 2024, 2025 nicht mehr. Verspäteter Antrag
    2011: erst ab 2012. -/
def beispielAlt2010 : Fall :=
  { beispielAntrag with bescheidAusgestellt := ⟨2010, 3, 15⟩, bescheidWirksamJahr := 2010, antragEingebracht := ⟨2010, 9, 15⟩ }

theorem bgld_alter_bescheid : befreitImJahr beispielAlt2010 2010 = .ja ∧ befreitImJahr beispielAlt2010 2024 = .ja ∧
    befreitImJahr beispielAlt2010 2025 = .nein ∧
    befreitImJahr { beispielAlt2010 with antragEingebracht := ⟨2011, 9, 15⟩ } 2011 = .nein ∧
    befreitImJahr { beispielAlt2010 with antragEingebracht := ⟨2011, 9, 15⟩ } 2012 = .ja := by
  decide +kernel

/-- Der Altbescheid vor 1996 (§ 7 Abs 1) wird auch über `befreitImJahr` gerechnet. -/
theorem altbescheid_befreit : befreitImJahr beispielAlt 1996 = .nein ∧ befreitImJahr beispielAlt 1997 = .ja := by
  decide +kernel

/-- **Die Aufgabe bei der Post wahrt die Frist:** Die Frist endet am 13. September 2025; der Brief geht am 13. auf und langt am 18. ein:
    rechtzeitig. Ohne Post ist es zu spät. Aufgabe nach dem Einlangen ist unmöglich (`offen`). -/
theorem postaufgabe_wahrt_frist :
    befreitImJahr { beispielAntrag with antragEingebracht := ⟨2025, 9, 18⟩, postAufgabe := some ⟨2025, 9, 13⟩ } 2025 = .ja ∧
    befreitImJahr { beispielAntrag with antragEingebracht := ⟨2025, 9, 18⟩ } 2025 = .nein ∧
    befreitImJahr { beispielAntrag with postAufgabe := some ⟨2025, 9, 14⟩ } 2025 = .offen := by
  decide +kernel

/-! ## Weg nach § 1 Abs 2 -/

/-- Feststellung der Förderbarkeit: ist sie nicht festgestellt (Wertung `offen`), bleibt der Gegenstand `offen`. -/
def beispielFeststellung : Fall :=
  { beispielAntrag with weg := .feststellung, feststellungsAntrag := ⟨2026, 5, 4⟩ }

theorem feststellung_offen : gegenstand beispielFeststellung = .offen := by
  decide +kernel

/-- § 1 Abs 2 nach der Fassung: Antrag 2006: den Weg gab es nicht. Antrag 2020: keine Frist, es entscheidet die Feststellung. Antrag 2025 mit
    Baufreigabe im Dezember 2024 nach dem 19.: 24 Monate gelten. Baufreigabe 2022 und Antrag 2025 zu spät: `offen`. -/
theorem abs2_fassungen :
    gegenstand { beispielFeststellung with foerderbar := .ja, feststellungsAntrag := ⟨2006, 12, 31⟩ } = .nein ∧
    gegenstand { beispielFeststellung with foerderbar := .ja, baufreigabe := ⟨2015, 1, 10⟩, feststellungsAntrag := ⟨2020, 6, 2⟩ } = .ja ∧
    gegenstand { beispielFeststellung with foerderbar := .ja, baufreigabe := ⟨2024, 12, 19⟩, feststellungsAntrag := ⟨2026, 12, 18⟩ } = .ja ∧
    gegenstand { beispielFeststellung with foerderbar := .ja, baufreigabe := ⟨2024, 12, 19⟩, feststellungsAntrag := ⟨2027, 3, 1⟩ } = .nein ∧
    gegenstand { beispielFeststellung with foerderbar := .ja, baufreigabe := ⟨2022, 1, 10⟩, feststellungsAntrag := ⟨2025, 6, 2⟩ } = .offen := by
  decide +kernel

set_option maxRecDepth 100000 in
/-- Die Stichtage 1. Jänner 2007 und 19. Dezember 2024, die 24 Monate, die Aufgabe am Tag des Einlangens und der erste
    1. Jänner nach einer offenen Frist. -/
theorem bgld_stichtage :
    gegenstand { beispielAntrag with weg := .feststellung, foerderbar := .ja, baufreigabe := ⟨2022, 1, 1⟩, feststellungsAntrag := ⟨2006, 12, 31⟩ } = .nein ∧
    gegenstand { beispielAntrag with weg := .feststellung, foerderbar := .ja, baufreigabe := ⟨2022, 1, 1⟩, feststellungsAntrag := ⟨2007, 1, 1⟩ } = .ja ∧
    gegenstand { beispielAntrag with weg := .feststellung, foerderbar := .ja, baufreigabe := ⟨2022, 1, 1⟩, feststellungsAntrag := ⟨2024, 12, 18⟩ } = .ja ∧
    gegenstand { beispielAntrag with weg := .feststellung, foerderbar := .ja, baufreigabe := ⟨2022, 1, 1⟩, feststellungsAntrag := ⟨2024, 12, 19⟩ } = .offen ∧
    gegenstand { beispielAntrag with weg := .feststellung, foerderbar := .ja, baufreigabe := ⟨2025, 3, 3⟩, feststellungsAntrag := ⟨2027, 3, 3⟩ } = .ja ∧
    gegenstand { beispielAntrag with weg := .feststellung, foerderbar := .ja, baufreigabe := ⟨2025, 3, 3⟩, feststellungsAntrag := ⟨2027, 3, 4⟩ } = .nein ∧
    gegenstand { beispielAntrag with weg := .feststellung, foerderbar := .ja, baufreigabe := ⟨2024, 12, 19⟩, feststellungsAntrag := ⟨2027, 3, 4⟩ } = .nein ∧
    gegenstand { beispielAntrag with neubauOderAufbau := false } = .nein ∧
    fristTag { beispielAntrag with postAufgabe := some ⟨2025, 9, 13⟩ } = some ⟨2025, 9, 13⟩ ∧
    wirksamImJahr { beispielAntrag with antragEingebracht := ⟨2025, 9, 14⟩ } 2025 = .offen ∧
    wirksamImJahr { beispielAntrag with antragEingebracht := ⟨2025, 9, 14⟩ } 2026 = .ja := by
  decide +kernel

end AustrianLawLean.BgldGrStBG
