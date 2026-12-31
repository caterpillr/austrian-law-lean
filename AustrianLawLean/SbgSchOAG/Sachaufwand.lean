import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger Schulorganisations-Ausführungsgesetz 1995: Beiträge der Gemeinden und ihre Verrechnung (§ 1 Abs 9 und 11, §§ 37 bis 42)

Keine Rechtsauskunft. Siehe README.

Fassung: § 1 (`LSB40027878`, seit 1. September 2024), § 37 (`LSB40021416`, seit 1. Jänner 2019), § 38 (`LSB40022828`,
seit 1. September 2019), § 39 (`LSB40021417`, seit 1. Jänner 2019), § 41 (`LSB40022829`, seit 1. September 2019), § 42
(`LSB40015665`, seit 1. Jänner 2014). Gesetzesnummer `10000901`, Wortlaut aus dem RIS, Stand 2026-12-30.

Modelliert: § 1 Abs 9 Satz 2 und 6 (Beitrag zu den Schulärzten), Abs 11 Z 3 (Softwarelizenzen), § 37 Abs 2 (Aufteilung 40 und 60
Hundertstel und laufender Aufwand) mit Abs 4 (Schlüssel Schülerzahl), § 38 Abs 3 (Schwerpunktmittelschule), § 39 Abs 4 (keine Beiträge
für die Sonderschulen des Landes), § 40 (Polytechnische Schulen: § 37 gilt sinngemäß; dafür steht `errichtungZaehler`, ohne eigene Zuordnung), § 41 (Gastschulbeiträge), § 42 Abs 2 und 3 (Antrag an die Aufsichtsbehörde, Fälligkeit).

Nicht modelliert: § 1 Abs 9 Satz 1, 3 bis 5 und 7 (Beistellung, Bekanntgabe, Streitentscheidung, Einordnung als Aufwand), Abs 11 Z 1 und
2 (Schuljahre 2021/22 bis 2023/24); § 37 Abs 1 und 3 (neue Schule: Schülerzahl im Zeitpunkt der Bewilligung,
als Eingabe verwendbar); § 39 Abs 5 (Mehrkosten des Zentrums für Inklusiv- und Sonderpädagogik); §§ 40a und 40b (siehe `SbgSchOAG.Schulsachaufwand`), § 42 Abs 1; § 43
(Vereinbarungen) und § 44.

## Zuordnung der nicht modellierten Stellen

@nicht-modelliert p1/abs1: Geltungsbereich
@nicht-modelliert p1/abs1a: nicht Teil des Pakets
@nicht-modelliert p1/abs2: Begriffe, nicht Teil des Pakets
@nicht-modelliert p1/abs3: Begriffe des Schulsachaufwandes; als Beträge Eingaben
@nicht-modelliert p1/abs4: Schulerhalter, als Eingabe verwendet
@nicht-modelliert p1/abs5: nicht Teil des Pakets
@nicht-modelliert p1/abs6: nicht Teil des Pakets
@nicht-modelliert p1/abs7: nicht Teil des Pakets
@nicht-modelliert p1/abs8: nicht Teil des Pakets
@nicht-modelliert p1/abs9/satz1: Das Land stellt die Schulärztinnen und Schulärzte bei; keine Zahl, kein Betrag der Gemeinde
@nicht-modelliert p1/abs9/satz3: Ermittlung und schriftliche Bekanntgabe der Beiträge durch das Land; ohne Frist, die Beitragspflicht steht in Satz 2
@nicht-modelliert p1/abs9/satz4: Im Streitfall entscheidet die Landesregierung mit Bescheid; Zuständigkeit ohne Frist
@nicht-modelliert p1/abs9/satz7: Die Schularztbeiträge sind Erhaltungsaufwand (Abs 3 lit b sublit bb) und werden nach § 37 Abs 2 Z 2 mitaufgeteilt; der Betrag ist Eingabe von `laufendBeitrag`
@nicht-modelliert p1/abs11/satz1: befristete Übernahme von Lizenzkosten durch das Land in den Schuljahren 2021/22 bis 2023/24; seit 2024/25 tragen die Schulerhalter die Kosten (Z 3)
@nicht-modelliert p1/abs11/z1: 50 % der Lizenzkosten für Schulen mit Digitalisierungskonzept, nur 2021/22 bis 2023/24; ausgelaufen
@nicht-modelliert p1/abs11/z2: 50 % der Lizenzkosten für Schulen mit früheren Lizenzen, nur 2021/22 bis 2023/24; ausgelaufen
@nicht-modelliert p37/abs2/satz1: Einleitung der Aufzählung; die Aufteilung steht in Z 1 und 2
@nicht-modelliert p37/abs2/z1/satz1: Einleitung zu lit a und b; die Aufteilung 40 zu 60 rechnet `errichtungZaehler`
@nicht-modelliert p37/abs2/s1: Schlussworte der Aufzählung ohne eigene Regel
@nicht-modelliert p1/abs10: nicht Teil des Pakets
@nicht-modelliert p37/abs1: Kreis der beitragspflichtigen Gemeinden: die Gemeinden des Sprengels, als Eingabe vorausgesetzt
@nicht-modelliert p37/abs3: neu zu errichtende Schule: Schülerzahlen im Zeitpunkt der Bewilligung; der Schlüssel ist als Eingabe verwendbar
@nicht-modelliert p39/abs2: neu zu errichtende Sonderschule: Schülerzahlen im Zeitpunkt der Bewilligung
@nicht-modelliert p39/abs5: Zentrum für Inklusiv- und Sonderpädagogik, nicht Teil des Pakets
@nicht-modelliert p42/abs1: Ermittlung und Bekanntgabe durch den Schulerhalter; die Zustellung ist Eingabe

## Lesarten (nicht im Wortlaut entschieden)

* **Zwei Ebenen beim Errichtungsaufwand.** Die Erhalter-Gemeinde trägt 40 Hundertstel allein und ist außerdem unter den Gemeinden, die
  die 60 Hundertstel teilen (§ 37 Abs 2 Z 1 lit b: ‚zusammen mit den sonst dem Schulsprengel angehörenden Gemeinden‘).
* **Schlüssel.** Die 60 Hundertstel und der laufende Aufwand werden im Verhältnis der Schüler jeder Gemeinde zur Gesamtschülerzahl geteilt
  (§ 37 Abs 4). Die Anteile werden als Zähler über einem gemeinsamen Nenner gerechnet, ohne Rundung.
* **Beträge in Cent.** Geht ein Drittel oder ein Anteil nicht in ganzen Cent auf, ist das Ergebnis `none`, weil der Text keine Rundung
  anordnet.
* **Fälligkeit und Antrag.** Der Antrag nach § 42 Abs 2 ist bei der Aufsichtsbehörde zu stellen; das Ende der sechs Wochen rückt nach § 33
  Abs 2 AVG oder Art 5 EuFrÜb (offen, welche Regel), und eine Berührung der Fristensperre im Frühjahr 2020 gibt `offen`. ‚nicht
  erstreckbar‘ heißt nur, dass die Behörde die Frist nicht verlängern kann.
* **Fälligkeit ohne Antrag.** Die Beiträge werden ‚nach Ablauf von sechs Wochen‘ fällig: der Tag nach dem rechnerischen Ende. Ob auch
  diese Fälligkeit an einem freien Tag rückt, sagt der Text nicht; das Modell lässt die Tage bis zum nächsten Werktag `offen`.

## Geltungsbereich (Annahmen)

Die Schule ist eine Salzburger Pflichtschule im Sinn des § 1 (keine Praxisschule, Abs 1a). Es besteht keine abweichende Vereinbarung der Gemeinden nach § 43. Für Beiträge Salzburger Gemeinden zu Schulen
außerhalb des Landes gilt das Gesetz nicht (§ 44 Abs 2); Gemeinden anderer Länder sind nach § 44 Abs 1 einbezogen.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor dem Beginn der jeweiligen Fassung `none`. Die unmittelbaren Vorfassungen sind gelesen, aber
nicht modelliert: § 37 (1995 bis 2018, `LSB12010121`) hat dieselbe Aufteilung 40 und 60 und denselben Schlüssel, § 38 (`LSB40020906`,
mit Hauptschule), § 39 (`LSB40017563`) und § 41 (`LSB40020907`) dieselben Regeln, § 42 (1995 bis 2013, `LSB12010126`) dieselben sechs
Wochen. § 1 bis August 2024 (`LSB40027877`) hat denselben Abs 9, aber in Abs 11 noch keine Z 3.

## Befunde

* **Die Erhalter-Gemeinde zahlt zweimal in denselben Topf.** Sie trägt 40 Hundertstel des Errichtungsaufwands allein und dazu ihren
  Schüleranteil an den 60 Hundertsteln; mit genau einer Erhalter-Gemeinde und ohne Schüler von außerhalb des
  Sprengels ergeben die Anteile zusammen den ganzen Aufwand (`errichtung_summe`).
* **Keine Beiträge für Sonderschulen des Landes.** § 39 Abs 1 bis 3 gelten für sie nicht (ausgewiesen, entfaltet nur die
  Definition: `sonderschuleLand_kein_beitrag`).

## Spannungen

### Wer im Streit über den Schularzt-Beitrag entscheidet: nach dem Text die Landesregierung, nach dem LVwG die Bildungsdirektion
**Art:** Einschränkung

**Wortlaut:** § 1 Abs 9 Satz 4: „Im Streitfall entscheidet über die Beitragspflicht und -höhe die Landesregierung mit Bescheid.“ (`LSB40027878`)

**Rechtsprechung:** LVwG Salzburg 22. Jänner 2026, 405-10/1693/1/11-2026, ECLI:AT:LVWGSA:2026:405.10.1693.1.11.2026: »Die Vorschreibung von Beitragsleistungen für Schulerhaltungsaufwand (vgl § 1 Abs 9 letzter Satz SchuOG) mit Bescheid ist eine hoheitliche Vollziehung auf dem Gebiet des Schulwesens in einer Angelegenheit nach Art 14 Abs 3 lit a B-VG, für welche seit 01.01.2019 (verfassungsrechtlich) eine sachliche Zuständigkeit der Bildungsdirektion vorgesehen ist«. Die ordentliche Revision wurde zugelassen; ob sie erhoben wurde, ist nicht geprüft.

**Modell:** Die Zuständigkeit ist nicht modelliert; die Funktion `schularztBeitrag` rechnet nur den Betrag.

## Rechtsprechung

VwGH 18. April 2012, 2009/10/0079, versteht »Wohnsitz« in §§ 35 und 41 (damalige Fassung) als Hauptwohnsitz (dort gelesen, siehe
`SbgSchOAG.Schulsachaufwand`). Die Suche im RIS am 30. Dezember 2026 (Normsuche nach dem Gesetz) ergab sonst zu §§ 37 bis 42 keine
Entscheidung. Zu § 1 Abs 9 das genannte
Erkenntnis des LVwG (Spannungen).

-/

-- Modultabelle: §§ 1, 37 bis 42 Salzburger Schulorganisations-Ausführungsgesetz 1995 (Beiträge der Gemeinden, Gastschulbeiträge, Verrechnung) | `errichtung_summe`

namespace AustrianLawLean.SbgSchOAG.Sachaufwand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung von § 1 (`LSB40027878`). -/
def fassung1 : Datum := ⟨2024, 9, 1⟩

/-- Beginn der Fassung von § 37 und § 39. -/
def fassung37 : Datum := ⟨2019, 1, 1⟩

/-- Beginn der Fassung von § 38 und § 41 (LGBl Nr 56/2019). -/
def fassung38 : Datum := ⟨2019, 9, 1⟩

/-- Beginn der Fassung von § 42 (`LSB40015665`). -/
def fassung42 : Datum := ⟨2014, 1, 1⟩

/-- Eine Gemeinde im Schulsprengel: ihre Schüler an der Schule am Ende des vorangegangenen Schuljahres und ob sie Schulerhalter ist. -/
structure Gemeinde where
  /-- Schüler, die in dieser Gemeinde (diesem Teilgebiet) wohnten und die Schule besucht haben. -/
  schueler : Nat
  /-- Gilt als gesetzlicher Schulerhalter (§ 36). -/
  erhalter : Bool
  deriving Repr

/-- Gesamtschülerzahl. -/
def gesamt (gemeinden : List Gemeinde) : Nat := (gemeinden.map (·.schueler)).sum

/-- § 37 Abs 2 Z 1 und Abs 4: Zähler des Anteils am Errichtungs- und Erhaltungsaufwand (§ 1 Abs 3 lit a und lit b sublit aa) über dem
Nenner `5 * gesamt`: die Erhalter-Gemeinde 40 Hundertstel (`2 * gesamt`), jede Gemeinde 60 Hundertstel nach Schülern (`3 * schueler`).
    @key p37/abs2/z1/lita @key p37/abs2/z1/litb @key p37/abs4 -/
def errichtungZaehler (total : Nat) (g : Gemeinde) : Nat := (if g.erhalter then 2 * total else 0) + 3 * g.schueler

/-- § 37 Abs 2 Z 2 und Abs 4: Zähler des Anteils am laufenden Aufwand (§ 1 Abs 3 lit b sublit bb) über dem Nenner `gesamt`. -/
def laufendZaehler (g : Gemeinde) : Nat := g.schueler

/-- Der Beitrag einer Gemeinde zu einem Aufwand in Cent als ganzer Cent-Betrag: `betrag * zaehler / nenner`, `none` wenn es nicht
aufgeht oder der Nenner null ist. -/
def anteilCent (betrag zaehler nenner : Nat) : Option Nat :=
  if nenner = 0 then none
  else if betrag * zaehler % nenner = 0 then some (betrag * zaehler / nenner) else none

/-- § 37 Abs 2 Z 1 und Abs 4: Beitrag einer Gemeinde zu `betrag` Cent Errichtungsaufwand. `gesamtzahl` ist die Gesamtschülerzahl der
Schule (auch mit Schülern von außerhalb des Sprengels, deren Anteil der Text hier niemandem zuweist). `none` vor der Fassung, wenn die
Gemeinde mehr Schüler hätte als die Schule oder wenn der Betrag nicht in Cent aufgeht. -/
def errichtungBeitrag (stichtag : Datum) (betrag gesamtzahl : Nat) (g : Gemeinde) : Option Nat :=
  if !Datum.le fassung37 stichtag || gesamtzahl < g.schueler then none
  else anteilCent betrag (errichtungZaehler gesamtzahl g) (5 * gesamtzahl)

/-- § 37 Abs 2 Z 2 und Abs 4: Beitrag einer Gemeinde zu `betrag` Cent laufendem Aufwand.
    @key p37/abs2/z2 -/
def laufendBeitrag (stichtag : Datum) (betrag gesamtzahl : Nat) (g : Gemeinde) : Option Nat :=
  if !Datum.le fassung37 stichtag || gesamtzahl < g.schueler then none
  else anteilCent betrag (laufendZaehler g) gesamtzahl

/-- Welche Beiträge eine Gemeinde für eine Mittelschule (§ 38) oder eine Sonderschule (§ 39) leistet. -/
inductive Umfang where
  /-- § 38 Abs 2: Beiträge nach § 37 Abs 2 bis 4 sinngemäß (Errichtung und laufender Aufwand). -/
  | voll
  /-- § 39 Abs 1 bis 3: Beiträge nach Schülerzahlen, ohne die 40 Hundertstel der Erhalter-Gemeinde. -/
  | nachSchuelerzahl
  /-- § 38 Abs 3: nur Beiträge zum laufenden Aufwand im Sinn des § 41. -/
  | nurLaufend
  /-- § 39 Abs 4: keine Beiträge nach § 39 Abs 1 bis 3 (§§ 40b und 41 bleiben unberührt). -/
  | keine
  deriving DecidableEq, Repr

/-- § 38 Abs 1 bis 3: bei Besuch einer Schwerpunktmittelschule oder -klasse lediglich Beiträge zum laufenden Aufwand.
    Vorausgesetzt ist, dass die Gemeinde dem Schwerpunktsprengel und nicht dem Schulsprengel angehört und der Schüler
    dort wohnt (§ 38 Abs 3; hier nicht geprüft).
    @key p38/abs1 @key p38/abs2 @key p38/abs3 -/
def mittelschuleUmfang (stichtag : Datum) (schwerpunkt : Bool) : Option Umfang :=
  if !Datum.le fassung38 stichtag then none
  else some (if schwerpunkt then .nurLaufend else .voll)

/-- § 39 Abs 1, 3 und 4: für die im § 1 Abs 4 lit a genannten Sonderschulen keine Beiträge nach Abs 1 bis 3. Als Lesart sind das die
Sonderschulen, deren Erhalter das Land ist (`schuleDesLandes`).
    @key p39/abs1 @key p39/abs3 @key p39/abs4 -/
def sonderschuleUmfang (stichtag : Datum) (schuleDesLandes : Bool) : Option Umfang :=
  if !Datum.le fassung37 stichtag then none
  else some (if schuleDesLandes then .keine else .nachSchuelerzahl)

/-- § 41: die Wohnsitzgemeinde hat Gastschulbeiträge zu leisten, wenn das Kind eine auf Grund seines zuvor begründeten Wohnsitzes
sprengelfremde Pflichtschule besucht (`zuvorSprengelfremd`) und nur zum Schulbesuch oder wegen einer Maßnahme der Jugendwohlfahrt im
Schulsprengel Wohnung bezieht (`beziehtWohnung`) und damit sprengelangehörig wird; bei Schwerpunktmittelschulen wird der erste Zweck
angenommen. ‚Wohnsitz‘ meint nach VwGH 2009/10/0079 (zur damaligen Fassung) den Hauptwohnsitz.
    @key p41/t1 -/
def gastschulbeitrag (stichtag : Datum) (zuvorSprengelfremd beziehtWohnung nurZumSchulbesuch jugendwohlfahrt schwerpunktMS : Bool) :
    Option Bool :=
  if !Datum.le fassung38 stichtag then none
  else some (zuvorSprengelfremd && beziehtWohnung && (nurZumSchulbesuch || jugendwohlfahrt || schwerpunktMS))

/-- § 1 Abs 9 Satz 2 und 6: der gesetzliche Schulerhalter leistet dem Land ein Drittel der Kosten; keine Beitragspflicht, wenn das
Land selbst Schulerhalter ist oder die Leistung nicht im Rahmen schulgesetzlicher Verpflichtungen erbracht wird (dann `some 0`).
`none`: die Kosten sind nicht durch drei teilbar (keine Rundungsregel) oder Stichtag vor der Fassung.
    @key p1/abs9/satz2 @key p1/abs9/satz6 -/
def schularztBeitrag (stichtag : Datum) (kosten : Nat) (landIstErhalter schulgesetzlich : Bool) : Option Nat :=
  if !Datum.le fassung1 stichtag then none
  else if landIstErhalter || !schulgesetzlich then some 0
  else anteilCent kosten 1 3

/-- § 1 Abs 11 Z 3: ab dem Schuljahr 2024/25 (`beginnJahr` = 2024) tragen die Schulerhalter alle Kosten der Lizenzen, geteilt nach der
Zahl der Stammschullehrpersonen an den teilnehmenden Schulen. `eigene` sind die Stammschullehrpersonen an den
teilnehmenden Schulen des Erhalters.
`none`: früheres Schuljahr (Z 1 und 2 sind nicht modelliert), mehr eigene als insgesamt oder nicht in ganzen Cent.
    @key p1/abs11/z3 -/
def softwareAnteil (beginnJahr kosten eigene insgesamt : Nat) : Option Nat :=
  if beginnJahr < 2024 || insgesamt < eigene then none
  else anteilCent kosten eigene insgesamt

/-- § 42 Abs 2: ist der Antrag an die Aufsichtsbehörde am `tag` rechtzeitig? Sechs Wochen ab Zustellung der schriftlichen
Bekanntgabe. `tag` ist der Tag, an dem der Antrag gestellt ist (Postlauf nicht modelliert). `none`: Zustellung vor der Fassung.
    @key p1/abs9/satz5
    @key p42/abs2 -/
def antragRechtzeitig (zustellung tag : Datum) : Option Wertung :=
  if !Datum.le fassung42 zustellung then none
  else some (GrundverkehrFrist.antragsfrist zustellung (Datum.plusTage zustellung 42) tag)

/-- § 42 Abs 3: sind die Beiträge am `tag` fällig? Ohne Antrag nach Ablauf von sechs Wochen, mit Antrag erst mit der Rechtskraft des
Bescheides. `antrag`: ein rechtzeitiger Antrag nach Abs 2; ein verspäteter ändert die Fälligkeit nicht. `rechtskraft` ist im Sinn des § 54 Abs 2 zu
verstehen (seit 2014: kein beim Verwaltungsgericht mehr anfechtbarer Bescheid oder dessen Erkenntnis in der Sache) (`rechtskraft`: Tag der Rechtskraft, `none` solange nicht rechtskräftig). `none` des Ergebnisses: Zustellung vor der
Fassung.
    @key p42/abs3 -/
def faellig (zustellung : Datum) (antrag : Bool) (rechtskraft : Option Datum) (tag : Datum) : Option Wertung :=
  if !Datum.le fassung42 zustellung then none
  else if antrag then
    some (match rechtskraft with
      | none => .nein
      | some r => if Datum.le r tag then .ja else .nein)
  else
    let ende := Datum.plusTage zustellung 42
    some (if Datum.le tag ende then .nein
      else if tag.toTag ≤ Grundlagen.Fristende.werktagAvg ende.toTag then .offen
      else .ja)

/-! ## Sätze -/

/-- Muster: zwei Gemeinden, der Erhalter mit 60 Schülern, die andere mit 40. -/
def musterSprengel : List Gemeinde := [⟨60, true⟩, ⟨40, false⟩]

/-- 100.000 € Errichtungsaufwand: die Erhalter-Gemeinde zahlt 40.000 € plus 60 Hundertstel von 60.000 € = 76.000 €, die andere 24.000 €. -/
example : errichtungBeitrag ⟨2026, 9, 1⟩ 10000000 100 ⟨60, true⟩ = some 7600000 := by decide +kernel
example : errichtungBeitrag ⟨2026, 9, 1⟩ 10000000 100 ⟨40, false⟩ = some 2400000 := by decide +kernel
example : laufendBeitrag ⟨2026, 9, 1⟩ 10000000 100 ⟨60, true⟩ = some 6000000 := by decide +kernel
example : errichtungBeitrag ⟨2018, 12, 31⟩ 10000000 100 ⟨60, true⟩ = none := by decide +kernel
/-- Kommen 20 der 100 Schüler von außerhalb des Sprengels, zahlt die Gemeinde mit 30 Schülern 18.000 €. -/
example : errichtungBeitrag ⟨2026, 9, 1⟩ 10000000 100 ⟨30, false⟩ = some 1800000 := by decide +kernel
example : errichtungBeitrag ⟨2026, 9, 1⟩ 10000 3 ⟨1, false⟩ = some 2000 := by decide +kernel
/-- Ein Drittel von 100 € geht nicht in ganzen Cent auf. -/
example : laufendBeitrag ⟨2026, 9, 1⟩ 10000 3 ⟨1, false⟩ = none := by decide +kernel
example : laufendBeitrag ⟨2026, 9, 1⟩ 10000 3 ⟨4, false⟩ = none := by decide +kernel

/-- Die Summe der Zähler ist `2 * total` je Erhalter-Gemeinde plus `3 * gesamt`. -/
theorem errichtung_zaehler_summe (total : Nat) (l : List Gemeinde) :
    (l.map (errichtungZaehler total)).sum = 2 * total * (l.filter (·.erhalter)).length + 3 * gesamt l := by
  induction l with
  | nil => simp [gesamt]
  | cons g t ih =>
    have hg : gesamt (g :: t) = g.schueler + gesamt t := by simp [gesamt]
    rw [List.map_cons, List.sum_cons, ih, hg, List.filter_cons]
    cases h : g.erhalter <;> simp [errichtungZaehler, h, Nat.mul_add] <;> omega

/-- § 37 Abs 2 Z 1: gibt es genau eine Erhalter-Gemeinde, so ergeben die Anteile aller Gemeinden zusammen den ganzen Aufwand (die
Zähler summieren sich zum Nenner `5 * gesamt`). -/
theorem errichtung_summe (l : List Gemeinde) (h : (l.filter (·.erhalter)).length = 1) :
    (l.map (errichtungZaehler (gesamt l))).sum = 5 * gesamt l := by
  rw [errichtung_zaehler_summe, h]
  omega

example : (musterSprengel.map (errichtungZaehler (gesamt musterSprengel))).sum = 5 * gesamt musterSprengel :=
  errichtung_summe _ (by decide)

/-- § 37 Abs 2 Z 2: die Anteile am laufenden Aufwand summieren sich zur Gesamtschülerzahl, dem Nenner (ausgewiesen). -/
theorem laufend_summe (l : List Gemeinde) : (l.map laufendZaehler).sum = gesamt l := rfl

/-- § 39 Abs 4: für eine Sonderschule des Landes leistet keine Gemeinde Beiträge. -/
theorem sonderschuleLand_kein_beitrag (stichtag : Datum) (h : Datum.le fassung37 stichtag = true) :
    sonderschuleUmfang stichtag true = some .keine := by
  simp [sonderschuleUmfang, h]

example : sonderschuleUmfang ⟨2026, 9, 1⟩ true = some .keine := sonderschuleLand_kein_beitrag _ (by decide +kernel)
example : sonderschuleUmfang ⟨2026, 9, 1⟩ false = some .nachSchuelerzahl := by decide +kernel
example : mittelschuleUmfang ⟨2026, 9, 1⟩ true = some .nurLaufend ∧ mittelschuleUmfang ⟨2026, 9, 1⟩ false = some .voll := by
  decide +kernel
example : mittelschuleUmfang ⟨2019, 8, 31⟩ true = none := by decide +kernel

/-- § 41: ohne früher begründeten sprengelfremden Wohnsitz, ohne Wohnung im Sprengel und ohne einen der Zwecke keine
Gastschulbeiträge. -/
theorem gastschulbeitrag_faelle :
    gastschulbeitrag ⟨2026, 9, 1⟩ true true true false false = some true
      ∧ gastschulbeitrag ⟨2026, 9, 1⟩ true true false true false = some true
      ∧ gastschulbeitrag ⟨2026, 9, 1⟩ true true false false true = some true
      ∧ gastschulbeitrag ⟨2026, 9, 1⟩ true true false false false = some false
      ∧ gastschulbeitrag ⟨2026, 9, 1⟩ true false true true true = some false
      ∧ gastschulbeitrag ⟨2026, 9, 1⟩ false true true true true = some false := by decide +kernel

/-- § 1 Abs 9: 300 € Kosten ergeben 100 € Beitrag, 100 € sind nicht teilbar; das Land als Erhalter zahlt nichts. -/
theorem schularzt_faelle :
    schularztBeitrag ⟨2026, 9, 1⟩ 30000 false true = some 10000
      ∧ schularztBeitrag ⟨2026, 9, 1⟩ 10000 false true = none
      ∧ schularztBeitrag ⟨2026, 9, 1⟩ 30000 true true = some 0
      ∧ schularztBeitrag ⟨2026, 9, 1⟩ 30000 false false = some 0
      ∧ schularztBeitrag ⟨2024, 8, 31⟩ 30000 false true = none := by decide +kernel

/-- § 1 Abs 11 Z 3: 30 von 120 Stammschullehrpersonen tragen ein Viertel; vor 2024/25 nicht modelliert. -/
theorem software_faelle :
    softwareAnteil 2024 400000 30 120 = some 100000 ∧ softwareAnteil 2023 400000 30 120 = none
      ∧ softwareAnteil 2026 400000 121 120 = none ∧ softwareAnteil 2026 100 1 3 = none := by decide +kernel

/-- § 42 Abs 2: Zustellung am 1. März 2027, sechs Wochen enden am 12. April 2027 (Montag); am 13. April ist es zu spät. -/
theorem sbgschoag_antrag_grenzen :
    antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some .ja ∧ antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = some .nein := by
  decide +kernel

/-- Endet die Frist an einem Samstag (Zustellung 6. März 2027, 17. April 2027), so ist der Montag rechtzeitig und der Dienstag nicht. -/
example : antragRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 4, 19⟩ = some .ja := by decide +kernel
example : antragRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 4, 20⟩ = some .nein := by decide +kernel
/-- Zustellung am 1. März 2020: die Frist fällt in die Sperre, nach dem gewöhnlichen Ende bleibt die Antwort offen. -/
example : antragRechtzeitig ⟨2020, 3, 1⟩ ⟨2020, 4, 30⟩ = some .offen := by decide +kernel
example : antragRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 15⟩ = none := by decide +kernel

/-- § 42 Abs 3: ohne Antrag ab dem Tag nach den sechs Wochen, mit Antrag erst mit der Rechtskraft. -/
theorem sbgschoag_faellig_grenzen :
    faellig ⟨2027, 3, 1⟩ false none ⟨2027, 4, 12⟩ = some .nein ∧ faellig ⟨2027, 3, 1⟩ false none ⟨2027, 4, 13⟩ = some .ja
      ∧ faellig ⟨2027, 3, 1⟩ true none ⟨2027, 4, 13⟩ = some .nein
      ∧ faellig ⟨2027, 3, 1⟩ true (some ⟨2027, 6, 1⟩) ⟨2027, 5, 31⟩ = some .nein
      ∧ faellig ⟨2027, 3, 1⟩ true (some ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩ = some .ja := by decide +kernel

/-- Endet die Frist am Samstag, dem 17. April 2027, bleibt der Montag offen. -/
example : faellig ⟨2027, 3, 6⟩ false none ⟨2027, 4, 19⟩ = some .offen := by decide +kernel
example : faellig ⟨2027, 3, 6⟩ false none ⟨2027, 4, 20⟩ = some .ja := by decide +kernel

end AustrianLawLean.SbgSchOAG.Sachaufwand
