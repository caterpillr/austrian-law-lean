import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Zeitwertkonto (§ 25c)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
30. Dezember 2026, CC BY 4.0. § 25c (`LOO40022562`, seit 1. August 2021), § 88 (`LOO40022575`). Die Fassung davor (`LOO40015968`, ab 1. Jänner 2015)
wurde gelesen; §§ 84 und 88 Oö. LVBG (Übergang) wurden gelesen.

Zitate:
* **§ 25c Abs 1**: „und die das 60. Lebensjahr noch nicht vollendet haben“
* **§ 25c Abs 2**: „je nach Ansuchen um 2 bis 25 ganze Prozentpunkte“
* **§ 25c Abs 3**: „ist gemeinsam mit den angesparten Bezugswerten der vergangenen Jahre jährlich mit dem Faktor 1,0075 zu
  vervielfachen, auf zwei Dezimalstellen zu runden“
* **§ 25c Abs 4**: „Das Ansuchen ist spätestens sechs Monate (Einlangen) vor dem beabsichtigten Beginn zu stellen“
* **§ 25c Abs 5**: „durch die Zahl 14 und durch die Anzahl der Ausgleichswochenstunden.“
* **§ 25c Abs 6**: „multipliziert mit 4,33 ergibt.“
* **§ 88 Abs 1**: „erstmals mit Wirksamkeit ab 1. Jänner 2022 erhöht werden.“

## Geltungsbeginn

Die Funktionen mit einem Tag und einem Ergebnis `Option` geben vor dem 1. Jänner 2015 `none` (ältere Fassungen nicht gelesen);
`ansparEnde` ist eine reine Datumsrechnung. Bis zum 31. Juli 2021 waren
höchstens 15 Prozentpunkte möglich. Von August bis Dezember 2021 sind mehr als 15 offen: § 88 Abs 1 erlaubt eine Erhöhung erst ab
2022, zu einem neuen Konto sagt er nichts.

## Rechtsprechung

Abgefragt am 30. 12. 2026 (‚Oö. LVBG §25c‘ bei Justiz und VwGH, dazu ‚Zeitwertkonto‘ beim VwGH, nur Rechtssätze, keine
Entscheidungstexte): kein Treffer.

## Befunde

* **Vierzehn Monatsbezüge reichen für ein Jahr** (`vierzehn_bezuege_ein_jahr`): Wer alle Wochenstunden aus dem Konto nimmt, bekommt
  für ein Guthaben von vierzehn Monatsbezügen zwölf Monate Freistellung.
* **Monate und Tage zusammen** (`dauer_gerundet_auf_tage`): Die volle Monatszahl mit den aufgerundeten Resttagen ist die auf ganze
  Tage aufgerundete Dauer.
* **Die Gutschrift verliert nie** (`gutschrift_nie_weniger`).

## Lesarten

* Ein Alter ist mit dem Beginn des Geburtstags vollendet (§ 902 ABGB).
* Fällt der 31. Oktober auf Samstag, Sonn- oder Feiertag, zählt der nächste Werktag (§ 903 ABGB, für den Samstag Art 5 EuFrÜb). Bei der rückwärts gerechneten
  Frist von sechs Monaten ist offen, ob der vorangehende Werktag an die Stelle des Tages tritt.
* Gerundet wird kaufmännisch; das Gesetz nennt keine Art der Rundung.
* Monatsbezug je Wochenstunde: Monatsbezug durch die Wochenstunden des letzten Monats. Ein „Monat“ der Konsumationsphase hat für die
  Resttage 30 Tage (§ 25c Abs 5 Satz 2).

## Spannungen

**Die Zeitwertzulage nach § 25c Abs 6 zählt die Wochen je Monat zweimal.**

* Wörtlich: Monatsbezug je Wochenstunde mal Ausgleichswochenstunden mal 4,33. Bei 4 000 Euro Monatsbezug, 40 Wochenstunden und
  10 Ausgleichswochenstunden sind das 4 330 Euro Zulage im Monat, neben dem Bezug für die Teilzeit.
* Ohne den Faktor 4,33: 1 000 Euro. So rechnet Abs 6 Satz 1 und 2 bei der Freistellung, und die Dauer nach Abs 5 passt dazu
  (mit 4,33 wäre das Guthaben rund 4,33-mal so schnell verbraucht wie nach Abs 5 gerechnet).
* Denselben Wortlaut haben § 112b Abs 6 Oö. GDG 2002, § 70d Abs 6 Oö. LBG 1993 und § 70b Abs 6 Oö. StGBG 1992; keiner erklärt den
  Faktor. Materialien nicht gelesen, Rechtsprechung: kein Treffer.

`zeitwertzulage` gibt deshalb beide Rechnungen aus und entscheidet sich für keine.

## Nicht modelliert

* Die COVID-19-Sonderregeln für Fristen vom Frühjahr 2020 (es sind keine Behördenfristen).
* § 25c Abs 2 Satz 3 und 5 (Aussetzen aus schwerwiegenden Gründen, Nebengebühren), Abs 2a (Dienstgeberbeiträge; § 84 Abs 4 und
  § 88 Abs 2 nennen dafür verschiedene Wirksamkeiten), Abs 4 (Anspruch auf die Konsumation selbst, Angaben im Ansuchen, teilweise Konsumation), Abs 6 Satz 4 bis 8
  (Zulage als Teil des Monatsbezugs, Nebengebühren), Abs 7 (Verbrauch, Urlaub, Abfertigung), Abs 10 (Überweisung an die Pensionskasse).
* § 15 Oö. GG 2001 und der Bezug nach § 15 Oö. LVBG: Gehalt, Monatsbezug und Höchstbeträge sind Eingaben.
-/

-- Modultabelle: § 25c Oö. LVBG (Zeitwertkonto: Genehmigung, Ausmaß, Bezugswerte, Konsumation, Auszahlung) | `vierzehn_bezuege_ein_jahr`, `dauer_gerundet_auf_tage`

namespace AustrianLawLean.OoeLVBG.Zeitwertkonto

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende (argKalender Regel vorangehenderWerktag)

/-! ## Genehmigung (Abs 1) -/

/-- Ein Ansuchen auf Bildung eines Zeitwertkontos. -/
structure Ansuchen where
  stichtag : Datum
  /-- Beginn des ununterbrochenen Dienstes beim Land Oberösterreich. -/
  dienstSeit : Datum
  /-- In ein unbefristetes Dienstverhältnis zum Land übernommen. -/
  uebernommen : Bool
  geburt : Datum
  /-- Rahmenzeit einer Freistellung gegen Kürzung der Bezüge (§ 25b) oder Altersteilzeit nach dem AlVG. -/
  inRahmenOderAltersteilzeit : Bool
  dienstlicheGruende : Wertung
  deriving Repr

inductive Grund where
  | zuKurz
  | zuAlt
  | rahmenOderAltersteilzeit
  | dienstlicheGruende
  deriving DecidableEq, Repr

inductive Ergebnis where
  | ausgeschlossen (grund : Grund)
  /-- „kann … genehmigt werden“: kein Anspruch. -/
  | imErmessen
  | offen
  deriving DecidableEq, Repr

/-- § 25c Abs 1: ob ein Zeitwertkonto genehmigt werden kann.
@key 10000420/p25c/abs1
@nicht-modelliert 10000420/p25c/abs2a: Dienstgeberbeiträge statt Jubiläumszuwendung, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000420/p25c/abs7: Folgen während der Konsumation (Verbrauch, Verhinderung, Urlaub, Abfertigung), nicht ausgearbeitet
@nicht-modelliert 10000420/p25c/abs10: Überführung in die Pensionskasse auf Antrag bei Pensionsende, nicht ausgearbeitet -/
def genehmigung (a : Ansuchen) : Option Ergebnis :=
  if Datum.lt a.stichtag ⟨2015, 1, 1⟩ then none
  else some <|
    if !a.uebernommen && Datum.lt a.stichtag (a.dienstSeit.plusJahre 2) then .ausgeschlossen .zuKurz
    else if Datum.vollendetAmAnfang a.geburt a.stichtag 60 then .ausgeschlossen .zuAlt
    else if a.inRahmenOderAltersteilzeit then .ausgeschlossen .rahmenOderAltersteilzeit
    else match a.dienstlicheGruende with
      | .ja => .ausgeschlossen .dienstlicheGruende
      | .offen => .offen
      | .nein => .imErmessen

/-- Dienst seit 1. März 2020, geboren 1980. -/
def musterAnsuchen : Ansuchen :=
  { stichtag := ⟨2027, 1, 15⟩, dienstSeit := ⟨2020, 3, 1⟩, uebernommen := false, geburt := ⟨1980, 5, 2⟩,
    inRahmenOderAltersteilzeit := false, dienstlicheGruende := .nein }

/-- Beide Seiten der Zweijahresfrist und der Altersgrenze. -/
theorem ooelvbg_genehmigung_grenzen :
    genehmigung musterAnsuchen = some .imErmessen ∧
    genehmigung { musterAnsuchen with dienstSeit := ⟨2025, 1, 15⟩ } = some .imErmessen ∧
    genehmigung { musterAnsuchen with dienstSeit := ⟨2025, 1, 16⟩ } = some (.ausgeschlossen .zuKurz) ∧
    genehmigung { musterAnsuchen with dienstSeit := ⟨2027, 1, 1⟩, uebernommen := true } = some .imErmessen ∧
    genehmigung { musterAnsuchen with geburt := ⟨1967, 1, 16⟩ } = some .imErmessen ∧
    genehmigung { musterAnsuchen with geburt := ⟨1967, 1, 15⟩ } = some (.ausgeschlossen .zuAlt) ∧
    genehmigung { musterAnsuchen with inRahmenOderAltersteilzeit := true } =
      some (.ausgeschlossen .rahmenOderAltersteilzeit) ∧
    genehmigung { musterAnsuchen with dienstlicheGruende := .offen } = some .offen ∧
    genehmigung { musterAnsuchen with dienstlicheGruende := .ja } = some (.ausgeschlossen .dienstlicheGruende) ∧
    genehmigung { musterAnsuchen with stichtag := ⟨2014, 12, 31⟩ } = none := by
  decide +kernel

/-! ## Ansparphase (Abs 2 und 3) -/

/-- § 25c Abs 2 Satz 1, § 88 Abs 1: ob ein Abzug von `punkte` ganzen Prozentpunkten mit Wirksamkeit am Tag möglich ist.
@key 10000420/p25c/abs2/satz1-2 -/
def abzugZulaessig (wirksam : Datum) (punkte : Nat) : Option Wertung :=
  if Datum.lt wirksam ⟨2015, 1, 1⟩ then none
  else some <|
    if punkte < 2 || 25 < punkte then .nein
    else if punkte ≤ 15 then .ja
    else if Datum.lt wirksam ⟨2021, 8, 1⟩ then .nein
    else if Datum.lt wirksam ⟨2022, 1, 1⟩ then .offen
    else .ja

theorem abzug_grenzen :
    abzugZulaessig ⟨2027, 1, 1⟩ 1 = some .nein ∧ abzugZulaessig ⟨2027, 1, 1⟩ 2 = some .ja ∧
    abzugZulaessig ⟨2027, 1, 1⟩ 25 = some .ja ∧ abzugZulaessig ⟨2027, 1, 1⟩ 26 = some .nein ∧
    abzugZulaessig ⟨2021, 7, 31⟩ 15 = some .ja ∧ abzugZulaessig ⟨2021, 7, 31⟩ 16 = some .nein ∧
    abzugZulaessig ⟨2021, 12, 31⟩ 16 = some .offen ∧ abzugZulaessig ⟨2022, 1, 1⟩ 16 = some .ja ∧
    abzugZulaessig ⟨2014, 12, 31⟩ 5 = none := by
  decide

/-- § 25c Abs 2 Satz 4: Bei einem Beschäftigungsausmaß bis zu einem Viertel der Vollzeit werden die Beiträge ausgesetzt. Die Stunden
sind Minuten je Woche; unmögliche Angaben ergeben `none`.
@key 10000420/p25c/abs2/satz4
@nicht-modelliert 10000420/p25c/abs2/satz3: Aussetzen aus schwerwiegenden persönlichen Gründen ab dem Folgemonat auf Ansuchen; die Gründe und das Ansuchen sind nicht Teil der Eingaben
@nicht-modelliert 10000420/p25c/abs2/satz5-6: Nebengebühren ungekürzt, Wochendienstzeit unverändert; ohne eigene Rechnung
@nicht-modelliert 10000420/p25c/abs2/satz7-8: Änderungsvermerk -/
def beitraegeAusgesetzt (ausmassMin vollzeitMin : Nat) : Option Bool :=
  if vollzeitMin = 0 || vollzeitMin < ausmassMin then none else some (4 * ausmassMin ≤ vollzeitMin)

theorem ausgesetzt_grenzen :
    beitraegeAusgesetzt 600 2400 = some true ∧ beitraegeAusgesetzt 601 2400 = some false ∧
    beitraegeAusgesetzt 2401 2400 = none ∧ beitraegeAusgesetzt 0 0 = none := by
  decide

/-- § 25c Abs 2 Satz 1 und 2: Ein Ansuchen, den Abzug zu ändern oder auszusetzen, wirkt für das Kalenderjahr `jahr`, wenn es bis zum
31. Oktober des Vorjahres einlangt. -/
def aenderungRechtzeitig (eingang : Datum) (jahr : Nat) : Option Wertung :=
  if eingang.jahr < 2015 || jahr < 2016 then none
  else some ((Regel.zivilrecht.ende (argKalender .offen) (⟨jahr - 1, 10, 31⟩ : Datum).toTag).rechtzeitig eingang.toTag)

/-- 2027: 31. Oktober 2027 ist ein Sonntag, der 1. November Feiertag; 2026: der 31. Oktober ist ein Samstag. -/
theorem ooelvbg_aenderung_grenzen :
    aenderungRechtzeitig ⟨2025, 10, 31⟩ 2026 = some .ja ∧ aenderungRechtzeitig ⟨2025, 11, 1⟩ 2026 = some .nein ∧
    aenderungRechtzeitig ⟨2026, 11, 2⟩ 2027 = some .ja ∧ aenderungRechtzeitig ⟨2026, 11, 3⟩ 2027 = some .nein ∧
    aenderungRechtzeitig ⟨2014, 10, 1⟩ 2016 = none := by
  decide +kernel

/-- § 25c Abs 3 Satz 1 und 2: die Bezugswerte eines Jahres in Hundertsteln. Ein Bezugswert ist ein Prozent des Gehalts der
Gehaltsstufe 2 der Dienstklasse V im Monat der Zuführung. Beträge in Cent.
@key 10000420/p25c/abs3/satz1-2 -/
def bezugswerte (beitragCent gehaltCent : Nat) : Option Nat :=
  if gehaltCent = 0 then none else some ((20000 * beitragCent + gehaltCent) / (2 * gehaltCent))

/-- § 25c Abs 3 Satz 2: die jährliche Gutschrift in Hundertsteln: alte und neue Bezugswerte mal 1,0075, auf zwei Stellen gerundet.
@key 10000420/p25c/abs3/satz2 -/
def gutschrift (alt neu : Nat) : Nat := ((alt + neu) * 10075 + 5000) / 10000

/-- Der Stand des Kontos nach den Jahreswerten in zeitlicher Reihenfolge. -/
def kontostand (jahre : List Nat) : Nat := jahre.foldl gutschrift 0

/-- Die Gutschrift ist nie kleiner als das, was gutgeschrieben wird. -/
theorem gutschrift_nie_weniger (alt neu : Nat) : alt + neu ≤ gutschrift alt neu := by
  unfold gutschrift
  omega

/-- Anwendung auf zwei Jahre. -/
example : 1000 + 500 ≤ gutschrift 1000 500 := gutschrift_nie_weniger _ _

/-- § 25c Abs 3 Satz 3: das Gesamtguthaben in Cent: Bezugswerte mal ein Prozent des Gehalts im letzten Dienstmonat. Eine Rundung auf
Cent ordnet das Gesetz nicht an.
@key 10000420/p25c/abs3/satz3
@nicht-modelliert 10000420/p25c/abs3/satz4-5: Änderungsvermerk -/
def gesamtguthaben (hundertstel gehaltCent : Nat) : Rat := (hundertstel : Rat) * gehaltCent / 10000

/-- Zwei Jahre mit je 3 000 Euro Beiträgen bei 3 000 Euro Vergleichsgehalt: 100 Bezugswerte je Jahr, mit Zinsen 202,26. -/
theorem konto_beispiel :
    bezugswerte 300000 300000 = some 10000 ∧ bezugswerte 100 300000 = some 3 ∧ bezugswerte 1 0 = none ∧
    kontostand [10000] = 10075 ∧ kontostand [10000, 10000] = 20226 ∧
    gesamtguthaben 20226 300000 = 606780 := by
  decide +kernel

/-! ## Konsumationsphase (Abs 4 bis 6) -/

/-- Ob ein Ansuchen auf Konsumation rechtzeitig ist. Ein verspätetes muss nach dem Text nicht mehr berücksichtigt werden. -/
inductive Antragsfrist where
  | rechtzeitig
  | darfUnberuecksichtigtBleiben
  | offen
  deriving DecidableEq, Repr

/-- § 25c Abs 4 Satz 2 und 9: Einlangen spätestens sechs Monate vor dem beabsichtigten Beginn; ein verspätetes Ansuchen muss nicht
berücksichtigt werden.
@key 10000420/p25c/abs4/satz2
@key 10000420/p25c/abs4/satz9
@nicht-modelliert 10000420/p25c/abs4/satz1: Anspruch auf die Konsumation selbst; Frist und Ausmaß sind gerechnet, eine Gesamtprüfung nicht
@nicht-modelliert 10000420/p25c/abs4/satz7: Zustimmung ohne Auflösungsansuchen liegt im Ermessen
@nicht-modelliert 10000420/p25c/abs4/satz8: teilweise Konsumation liegt im Ermessen
@nicht-modelliert 10000420/p25c/abs4/satz10-11: Änderungsvermerk -/
def konsumationsAnsuchen (eingang beginn : Datum) : Option Antragsfrist :=
  if Datum.lt eingang ⟨2015, 1, 1⟩ then none
  else if beginn.jahr < 2000 || Datum.lt beginn eingang then none
  else
    let letzter := monateZurueck beginn 6
    some <|
      if eingang.toTag ≤ vorangehenderWerktag (argKalender .offen) letzter.toTag then .rechtzeitig
      else if Datum.lt letzter eingang then .darfUnberuecksichtigtBleiben
      else .offen

/-- § 25c Abs 4 Satz 3: Die Ansparphase endet mit dem dritten Kalendermonat vor dem Beginn der Konsumationsphase; Ergebnis ist der
letzte Tag dieses Monats.
@key 10000420/p25c/abs4/satz3 -/
def ansparEnde (beginnJahr beginnMonat : Nat) : Datum :=
  let m := monateZurueck ⟨beginnJahr, beginnMonat, 1⟩ 3
  ⟨m.jahr, m.monat, Datum.tageImMonat m.jahr m.monat⟩

/-- Sechs Monate vor dem 1. September 2027 ist der 1. März 2027, ein Montag; vor dem 1. Juli 2027 der 1. Jänner 2027, ein Feiertag. -/
theorem konsumation_frist_grenzen :
    konsumationsAnsuchen ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = some .rechtzeitig ∧
    konsumationsAnsuchen ⟨2027, 2, 26⟩ ⟨2027, 9, 1⟩ = some .rechtzeitig ∧
    konsumationsAnsuchen ⟨2027, 3, 2⟩ ⟨2027, 9, 1⟩ = some .darfUnberuecksichtigtBleiben ∧
    konsumationsAnsuchen ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = some .offen ∧
    konsumationsAnsuchen ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩ = some .rechtzeitig ∧
    ansparEnde 2027 7 = ⟨2027, 4, 30⟩ ∧ ansparEnde 2028 1 = ⟨2027, 10, 31⟩ ∧ ansparEnde 2028 5 = ⟨2028, 2, 29⟩ := by
  decide +kernel

/-- § 25c Abs 4 Satz 4 bis 6: ob die Ausgleichswochenstunden zulässig sind. `tatsaechlichMin` sind die daneben zu leistenden
Wochenminuten, bei einer Freistellung null.
@key 10000420/p25c/abs4/satz4-6 -/
def ausgleichZulaessig (freistellung : Bool) (ausgleichMin tatsaechlichMin : Nat) : Option Bool :=
  if freistellung && tatsaechlichMin != 0 then none
  else if ausgleichMin = 0 then some false
  else some (decide (900 ≤ ausgleichMin + tatsaechlichMin ∧ ausgleichMin + tatsaechlichMin ≤ 2400))

theorem ooelvbg_ausgleich_grenzen :
    ausgleichZulaessig true 900 0 = some true ∧ ausgleichZulaessig true 899 0 = some false ∧
    ausgleichZulaessig true 2400 0 = some true ∧ ausgleichZulaessig true 2401 0 = some false ∧
    ausgleichZulaessig false 300 600 = some true ∧ ausgleichZulaessig false 300 599 = some false ∧
    ausgleichZulaessig false 1200 1201 = some false ∧ ausgleichZulaessig true 900 60 = none ∧ ausgleichZulaessig false 0 1200 = some false := by
  decide

/-- Zähler der Dauer in Monaten: Guthaben mal 12 mal Wochenminuten. -/
def zaehler (guthabenCent wochenMin : Nat) : Nat := guthabenCent * 12 * wochenMin

/-- Nenner: Monatsbezug mal 14 mal Ausgleichsminuten. -/
def nenner (bezugCent ausgleichMin : Nat) : Nat := bezugCent * 14 * ausgleichMin

/-- § 25c Abs 5: Dauer der Konsumationsphase als ganze Monate und Tage. Die Tage sind der Rest mal 30, aufgerundet.
@key 10000420/p25c/abs5 -/
def konsumationsDauer (guthabenCent bezugCent wochenMin ausgleichMin : Nat) : Option (Nat × Nat) :=
  let d := nenner bezugCent ausgleichMin
  let z := zaehler guthabenCent wochenMin
  if d = 0 || wochenMin = 0 then none else some (z / d, (z % d * 30 + d - 1) / d)

/-- Monate zu 30 Tagen und die Resttage ergeben zusammen die auf ganze Tage aufgerundete Dauer. -/
theorem dauer_gerundet_auf_tage (z d : Nat) (hd : 0 < d) :
    30 * (z / d) + (z % d * 30 + d - 1) / d = (z * 30 + d - 1) / d := by
  have h := Nat.div_add_mod z d
  have h2 : z * 30 + d - 1 = (z % d * 30 + d - 1) + d * (30 * (z / d)) := by
    have : d * (30 * (z / d)) = 30 * (d * (z / d)) := Nat.mul_left_comm _ _ _
    omega
  rw [h2, Nat.add_mul_div_left _ _ hd]
  omega

/-- Anwendung: ein Zähler von 100 und ein Nenner von 7. -/
example : 30 * (100 / 7) + (100 % 7 * 30 + 7 - 1) / 7 = (100 * 30 + 7 - 1) / 7 := dauer_gerundet_auf_tage _ _ (by decide)

/-- Wer alle Wochenstunden ausgleicht, bekommt für ein Guthaben von vierzehn Monatsbezügen zwölf Monate. -/
theorem vierzehn_bezuege_ein_jahr (m h : Nat) (hm : 0 < m) (hh : 0 < h) :
    konsumationsDauer (14 * m) m h h = some (12, 0) := by
  have hz : zaehler (14 * m) h = nenner m h * 12 := by
    unfold zaehler nenner
    simp only [Nat.mul_comm, Nat.mul_left_comm]
  have hd : 0 < nenner m h := Nat.mul_pos (Nat.mul_pos hm (by decide)) hh
  have h1 : (nenner m h - 1) / nenner m h = 0 := Nat.div_eq_of_lt (by omega)
  simp [konsumationsDauer, hz, Nat.mul_div_cancel_left _ hd, Nat.ne_of_gt hd, Nat.ne_of_gt hh, h1]

/-- Anwendung: 4 000 Euro Monatsbezug bei 40 Wochenstunden. -/
example : konsumationsDauer (14 * 400000) 400000 2400 2400 = some (12, 0) :=
  vierzehn_bezuege_ein_jahr _ _ (by decide) (by decide)

/-- § 25c Abs 6 Satz 1 und 2: während der Freistellung der Teil des bisherigen Monatsbezugs, der den Ausgleichswochenstunden entspricht,
in Cent.
@key 10000420/p25c/abs6/satz1-2 -/
def freistellungsBezug (bezugCent wochenMin ausgleichMin : Nat) : Option Rat :=
  if wochenMin = 0 then none else some ((bezugCent : Rat) * ausgleichMin / wochenMin)

/-- Die beiden Rechnungen der Zeitwertzulage in Cent (`## Spannungen`). -/
structure Zulage where
  /-- Wörtlich, mit dem Faktor 4,33. -/
  woertlich : Rat
  /-- Ohne den Faktor. -/
  ohneFaktor : Rat
  deriving DecidableEq, Repr

/-- § 25c Abs 6 Satz 3: die Zeitwertzulage bei Teilzeit in Cent: Monatsbezug je Wochenstunde mal Ausgleichsstunden, wörtlich mal 4,33.
Der Wortlaut ergibt einen Betrag, der nicht zur Freistellung und zur Dauer passt; welche Rechnung gilt, ist offen.
@key 10000420/p25c/abs6/satz3
@nicht-modelliert 10000420/p25c/abs6/satz4-5: die Zulage gilt als Teil des Monatsbezugs; Folge für andere Ansprüche, nicht ausgearbeitet
@nicht-modelliert 10000420/p25c/abs6/satz6-8: Nebengebühren einstellen oder anpassen, nicht ausgearbeitet -/
def zeitwertzulage (bezugCent wochenMin ausgleichMin : Nat) : Option Zulage :=
  if wochenMin = 0 then none else
    some ⟨(bezugCent : Rat) / wochenMin * ausgleichMin * 433 / 100, (bezugCent : Rat) / wochenMin * ausgleichMin⟩

theorem ooelvbg_dauer_beispiele :
    konsumationsDauer 2800000 400000 2400 1200 = some (12, 0) ∧
    konsumationsDauer 1000000 400000 2400 2400 = some (2, 5) ∧
    konsumationsDauer 1000000 0 2400 2400 = none ∧
    zeitwertzulage 400000 2400 600 = some ⟨433000, 100000⟩ ∧
    zeitwertzulage 400000 0 600 = none ∧
    freistellungsBezug 400000 2400 1200 = some 200000 ∧ freistellungsBezug 400000 0 600 = none := by
  decide +kernel

/-! ## Auszahlung (Abs 8 und 9) -/

/-- Die Lage für eine Auszahlung des Gesamtguthabens. -/
structure Lage where
  stichtag : Datum
  geburt : Datum
  /-- Z 1 lit a bis d: Karenz oder Karenzurlaub, Außerdienststellung, gänzliche Dienstfreistellung oder Ende ohne Übernahme. -/
  z1Grund : Bool
  /-- Z 1: die Konsumation ist deshalb voraussichtlich bis zum Regelpensionsalter nicht möglich. -/
  dauerhaftUnmoeglich : Wertung
  altersteilzeitAntragUndVoraussetzungen : Bool
  ansuchen : Bool
  zustimmung : Bool
  schwerwiegendeGruende : Wertung
  dienstUeber65Verlaengert : Bool
  /-- § 25c Abs 9: die Konsumationsphase hat schon begonnen; dann gebührt nur der Rest, den das Modell nicht rechnet. -/
  konsumationBegonnen : Bool
  deriving Repr

/-- Der letzte Tag des Monats eines Datums. -/
def monatsEnde (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 25c Abs 8 Z 4: nach Ablauf des Monats, in dem das 65. Lebensjahr vollendet wurde. Wer am Monatsersten geboren ist, vollendet
das Jahr je nach Zählweise noch im Vormonat; dazwischen ist es offen. -/
def nach65 (geburt stichtag : Datum) : Wertung :=
  let g := geburt.plusJahre 65
  if Datum.lt (monatsEnde g) stichtag then .ja
  else if Datum.lt (monatsEnde g.vortag) stichtag then .offen
  else .nein

/-- § 25c Abs 8: ob das Gesamtguthaben auszubezahlen ist.
@key 10000420/p25c/abs8 -/
def auszuzahlen (l : Lage) : Option Wertung :=
  if Datum.lt l.stichtag ⟨2015, 1, 1⟩ || l.konsumationBegonnen then none
  else
    let z1 := if l.z1Grund then l.dauerhaftUnmoeglich else .nein
    let z2 := Wertung.ofBool (l.altersteilzeitAntragUndVoraussetzungen && l.ansuchen && l.zustimmung)
    let z3 := if l.ansuchen && l.zustimmung then l.schwerwiegendeGruende else .nein
    let z4 := if l.dienstUeber65Verlaengert then .nein else nach65 l.geburt l.stichtag
    some (z1.oder (z2.oder (z3.oder z4)))

def musterLage : Lage :=
  { stichtag := ⟨2027, 1, 15⟩, geburt := ⟨1980, 5, 2⟩, z1Grund := false, dauerhaftUnmoeglich := .nein,
    altersteilzeitAntragUndVoraussetzungen := false, ansuchen := false, zustimmung := false, schwerwiegendeGruende := .nein,
    dienstUeber65Verlaengert := false, konsumationBegonnen := false }

theorem ooelvbg_auszahlung_beispiele :
    auszuzahlen musterLage = some .nein ∧
    auszuzahlen { musterLage with z1Grund := true, dauerhaftUnmoeglich := .ja } = some .ja ∧
    auszuzahlen { musterLage with z1Grund := true, dauerhaftUnmoeglich := .offen } = some .offen ∧
    auszuzahlen { musterLage with altersteilzeitAntragUndVoraussetzungen := true, ansuchen := true, zustimmung := true } = some .ja ∧
    auszuzahlen { musterLage with altersteilzeitAntragUndVoraussetzungen := true, ansuchen := true } = some .nein ∧
    auszuzahlen { musterLage with schwerwiegendeGruende := .ja, ansuchen := true, zustimmung := true } = some .ja ∧
    auszuzahlen { musterLage with schwerwiegendeGruende := .ja, ansuchen := true } = some .nein ∧
    auszuzahlen { musterLage with geburt := ⟨1962, 1, 2⟩, stichtag := ⟨2027, 1, 31⟩ } = some .nein ∧
    auszuzahlen { musterLage with geburt := ⟨1962, 1, 2⟩, stichtag := ⟨2027, 2, 1⟩ } = some .ja ∧
    auszuzahlen { musterLage with geburt := ⟨1962, 1, 1⟩, stichtag := ⟨2027, 1, 15⟩ } = some .offen ∧
    auszuzahlen { musterLage with geburt := ⟨1962, 1, 2⟩, stichtag := ⟨2027, 2, 1⟩, dienstUeber65Verlaengert := true } = some .nein ∧
    auszuzahlen { musterLage with konsumationBegonnen := true } = none ∧
    auszuzahlen { musterLage with stichtag := ⟨2014, 12, 31⟩ } = none := by
  decide +kernel

/-- § 25c Abs 9: Endet das Dienstverhältnis in der Konsumationsphase, ist der Teil für die offene Zeit auf Cent gerundet
auszubezahlen. `offen` und `gesamt` sind Zeiten in derselben Einheit.
@key 10000420/p25c/abs9 -/
def restAuszahlung (guthabenCent offen gesamt : Nat) : Option Nat :=
  if gesamt = 0 || gesamt < offen then none else some ((2 * guthabenCent * offen + gesamt) / (2 * gesamt))

/-- Die ganze offene Zeit ergibt das ganze Guthaben. -/
theorem rest_ganz (g n : Nat) (hn : 0 < n) : restAuszahlung g n n = some g := by
  have h : (2 * g * n + n) / (2 * n) = g := by
    have : 2 * g * n + n = n + 2 * n * g := by
      rw [Nat.add_comm, Nat.mul_right_comm]
    rw [this, Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt (by omega)]
    omega
  simp [restAuszahlung, Nat.ne_of_gt hn, h]

/-- Anwendung: 360 offene von 360 Tagen. -/
example : restAuszahlung 606780 360 360 = some 606780 := rest_ganz _ _ (by decide)

theorem ooelvbg_rest_beispiele :
    restAuszahlung 100000 1 3 = some 33333 ∧ restAuszahlung 100000 2 3 = some 66667 ∧
    restAuszahlung 100000 0 3 = some 0 ∧ restAuszahlung 100000 4 3 = none := by
  decide

end AustrianLawLean.OoeLVBG.Zeitwertkonto
