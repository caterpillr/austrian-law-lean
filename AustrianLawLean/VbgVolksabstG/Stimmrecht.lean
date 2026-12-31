import AustrianLawLean.VbgVolksabstG.Abstimmung

/-!
# Vorarlberger Landes-Volksabstimmungsgesetz: Stimmrecht und Antragsrecht (§ 2)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landes-Volksabstimmungsgesetz Vorarlberg (Gesetzesnummer 20000076), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
28. Dezember 2026, CC BY 4.0. Fassung: § 2 (`LVB40035772`, LGBl. Nr. 34/2018, seit 1. Jänner 2019).

Wortlaut:

* § 2 Abs 1: „Stimmberechtigt bei Volksbegehren, Volksabstimmungen und Volksbefragungen nach der Landesverfassung (II., IV. und VI. Hauptstück) sind
  alle Personen, die am Stichtag Landesbürger sind, im Abstimmungsgebiet ihren Hauptwohnsitz haben, vom Wahlrecht zum Landtag nicht ausgeschlossen
  sind und spätestens am letzten Tag der Eintragungsfrist für das Volksbegehren, am Tag der Volksabstimmung oder am Abstimmungstag der
  Volksbefragung das 16. Lebensjahr vollendet haben.“ Satz 2: „Neben Landesbürgern sind auch jene Staatsbürger stimmberechtigt, die unmittelbar vor
  Verlegung ihres Hauptwohnsitzes ins Ausland Landesbürger waren (ehemalige Landesbürger), sofern am Stichtag“ … „der Hauptwohnsitz nach wie vor im
  Ausland liegt,“ und „die Verlegung des Hauptwohnsitzes ins Ausland nicht mehr als zehn Jahre zurückliegt.“
* § 2 Abs 2: „Berechtigt zur Antragstellung auf Durchführung eines Volksbegehrens, einer Volksabstimmung oder einer Volksbefragung nach Abs. 1
  (Antragsberechtigte) sind die Landesbürger bzw. die Bürger der Gemeinde, die in die Wählerkartei aufgenommen sind und das 16. Lebensjahr vollendet
  haben.“ Satz 2: „Neben Landesbürgern sind auch jene ehemaligen Landesbürger gemäß Abs. 1 antragsberechtigt, soweit die in Abs. 1 lit. a und b
  genannten Voraussetzungen in Bezug auf den Tag der Antragstellung erfüllt sind.“
* § 2 Abs 3: „Stimmberechtigt bei Volksbegehren, Volksabstimmungen und Volksbefragungen nach dem Gemeindegesetz (III., V. und VII. Hauptstück) sowie
  bei Anhörungen nach dem Gemeindegesetz (VIII. Hauptstück) sind alle Personen, die am Stichtag Landesbürger oder ausländische Unionsbürger sind, im
  Abstimmungsgebiet ihren Hauptwohnsitz haben, vom Wahlrecht zur Gemeindevertretung nicht ausgeschlossen sind und spätestens am letzten Tag der
  Eintragungsfrist für das Volksbegehren, am Tag der Volksabstimmung oder am Abstimmungstag der Volksbefragung oder der Anhörung das 16. Lebensjahr
  vollendet haben.“
* § 2 Abs 4: „Berechtigt zur Antragstellung auf Durchführung eines Volksbegehrens, einer Volksabstimmung oder einer Volksbefragung nach Abs. 3
  (Antragsberechtigte) sind Landesbürger und ausländische Unionsbürger, die ihren Hauptwohnsitz in der Gemeinde haben, in die Wählerkartei
  aufgenommen sind und das 16. Lebensjahr vollendet haben.“

## Geltungsbeginn

§ 2 gilt in dieser Fassung seit 1. Jänner 2019 (§ 96 Abs 2). Die Funktionen zum Stimm- und Antragsrecht geben für einen Stichtag (bei Anträgen: Antragstag) davor `none`; die
früheren Fassungen sind nicht modelliert.

## Lesarten (nicht im Wortlaut entschieden)

* **Bedingungen für ehemalige Landesbürger (Abs 1 Satz 2).** Satz 2 nennt nur lit a und b. Das Modell verlangt auch für sie, dass sie nicht
  ausgeschlossen sind und das Alter aus Satz 1 haben (`ehemaligeStimmberechtigt`). Die Gegenlesart, lit a und b genügten allein, würde auch ein Kind
  stimmberechtigt machen.
* **Zehn Jahre.** Die Verlegung liegt am Jahrestag zehn Jahre danach noch „nicht mehr als zehn Jahre“ zurück, am Tag darauf schon
  (`auslandsfristLandesbuerger`).
* **Vollendung des 16. Lebensjahres (Abs 1 bis 4).** Ab dem 16. Geburtstag `ja`, am Tag davor `offen`, früher `nein` (`sechzehnAm`): Nach VwGH
  95/08/0240 ist das Lebensjahr mit Ablauf dieses Vortags vollendet, nach VwGH 84/03/0354 erst am Geburtstag (siehe die Spannung in
  `Grundlagen.Lebensalter`). Die ältere Funktion `sechzehnJahreAm` folgt nur 95/08/0240 und wird hier nicht verwendet.
* **Tag beim Antrag (Abs 2 und 4).** Der Text nennt keinen Tag für das Alter. Das Modell nimmt den Tag der Antragstellung.
* **Wählerkartei bei ehemaligen Landesbürgern (Abs 2 Satz 2).** Ob das Erfordernis der Aufnahme in die Wählerkartei auch für sie gilt, sagt der
  Satz nicht ausdrücklich: ohne Eintrag `offen`.
* **Wahlausschluss beim Antrag.** Abs 2 und 4 nennen ihn nicht; das Modell prüft ihn dort nicht.

## Befunde

* **Unionsbürger:** Ausländische Unionsbürger sind nur auf Gemeindeebene stimmberechtigt, nie bei Verfahren nach der Landesverfassung
  (§ 2 Abs 1 und 3).
* **Ehemalige Landesbürger:** Wer den Hauptwohnsitz ins Ausland verlegt hat, kann bis zu zehn Jahre danach bei Verfahren nach der Landesverfassung
  stimmen, aber bei Verfahren nach dem Gemeindegesetz nicht (`stimmrecht_zehn_jahre`).

## Nicht modelliert

Die Ausschlussgründe vom Wahlrecht (Eingabe `ausgeschlossen`), die Begriffe Landesbürger, Hauptwohnsitz und Wählerkartei (Eingaben).
-/

-- Modultabelle: § 2 Vbg LVolksabstG: Stimm- und Antragsrecht bei Volksbegehren, Volksabstimmung und Volksbefragung | `stimmrecht_alter_grenze`, `stimmrecht_zehn_jahre`

namespace AustrianLawLean.VbgVolksabstG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 2 Abs 1 bis 4: die Merkmale einer Person, jeweils bezogen auf den Stichtag (bei Anträgen: den Antragstag). Alle Merkmale sind Pflichtfelder.
    `verlegung` zählt nur für ehemalige Landesbürger. -/
structure Stimmperson where
  geburt : Datum
  /-- Landesbürger am Stichtag. -/
  landesbuerger : Wertung
  /-- Ausländische Unionsbürgerin oder ausländischer Unionsbürger am Stichtag. -/
  unionsbuerger : Wertung
  /-- Österreichische Staatsbürgerschaft. -/
  staatsbuerger : Wertung
  /-- Hauptwohnsitz im Abstimmungsgebiet (Abs 4: in der Gemeinde). -/
  hauptwohnsitzImGebiet : Wertung
  /-- Hauptwohnsitz im Ausland. -/
  hauptwohnsitzAusland : Wertung
  /-- Unmittelbar vor der Verlegung des Hauptwohnsitzes ins Ausland Landesbürger. -/
  vorVerlegungLandesbuerger : Wertung
  /-- Tag der Verlegung des Hauptwohnsitzes ins Ausland. -/
  verlegung : Datum
  /-- Vom Wahlrecht zum Landtag (Abs 3: zur Gemeindevertretung) ausgeschlossen. -/
  ausgeschlossen : Wertung
  /-- In die Wählerkartei aufgenommen. -/
  inWaehlerkartei : Wertung

/-- Fassungsdatum des § 2 (LGBl. Nr. 34/2018). -/
def fassungStimmrecht : Datum := ⟨2019, 1, 1⟩

/-- § 2 Abs 1 bis 4: Vollendung des 16. Lebensjahres bis `tag`. Ab dem 16. Geburtstag `ja`, am Vortag `offen` (VwGH 95/08/0240 gegen 84/03/0354),
    früher `nein`. -/
def sechzehnAm (geburt tag : Datum) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geburt tag 16 then .ja
  else if AustrianLawLean.Grundlagen.Datum.vollendetBisAblauf geburt tag 16 then .offen
  else .nein

/-- § 2 Abs 1 Satz 2: ehemalige Landesbürger (Staatsbürgerschaft, lit a und b; Alter und Ausschluss nach Satz 1 als Lesart).
    @key 20000076/p2/abs1 -/
def ehemaligeStimmberechtigt (p : Stimmperson) (stichtag letzterTag : Datum) : Wertung :=
  Wertung.und (Wertung.und p.staatsbuerger
      (auslandsfristLandesbuerger p.vorVerlegungLandesbuerger p.hauptwohnsitzAusland p.verlegung stichtag))
    (Wertung.und (sechzehnAm p.geburt letzterTag) p.ausgeschlossen.nicht)

/-- § 2 Abs 1 Satz 1: Landesbürger mit Hauptwohnsitz im Abstimmungsgebiet. -/
def landesbuergerStimmberechtigt (p : Stimmperson) (letzterTag : Datum) : Wertung :=
  Wertung.und (Wertung.und p.landesbuerger p.hauptwohnsitzImGebiet)
    (Wertung.und (sechzehnAm p.geburt letzterTag) p.ausgeschlossen.nicht)

/-- § 2 Abs 1: Stimmrecht bei Verfahren nach der Landesverfassung. `letzterTag` ist der letzte Tag der Eintragungsfrist, der Tag der
    Volksabstimmung oder der Abstimmungstag der Volksbefragung.
    @key 20000076/p2/abs1 -/
def stimmrechtLand (p : Stimmperson) (stichtag letzterTag : Datum) : Option Wertung :=
  mitFassung fassungStimmrecht stichtag
    (Wertung.oder (landesbuergerStimmberechtigt p letzterTag) (ehemaligeStimmberechtigt p stichtag letzterTag))

/-- § 2 Abs 3: Stimmrecht bei Verfahren nach dem Gemeindegesetz (auch Anhörungen).
    @key 20000076/p2/abs3 -/
def stimmrechtGemeinde (p : Stimmperson) (stichtag letzterTag : Datum) : Option Wertung :=
  mitFassung fassungStimmrecht stichtag
    (Wertung.und (Wertung.und (Wertung.oder p.landesbuerger p.unionsbuerger) p.hauptwohnsitzImGebiet)
      (Wertung.und (sechzehnAm p.geburt letzterTag) p.ausgeschlossen.nicht))

/-- § 2 Abs 2 Satz 2: ehemalige Landesbürger als Antragsberechtigte; lit a und b bezogen auf den Antragstag, Wählerkartei offen. -/
def ehemaligeAntragsberechtigt (p : Stimmperson) (antrag : Datum) : Wertung :=
  Wertung.und (Wertung.und p.staatsbuerger
      (auslandsfristLandesbuerger p.vorVerlegungLandesbuerger p.hauptwohnsitzAusland p.verlegung antrag))
    (Wertung.und (sechzehnAm p.geburt antrag) (Wertung.oder p.inWaehlerkartei .offen))

/-- § 2 Abs 2: Antragsrecht für Verfahren nach der Landesverfassung. Bei Anträgen aus einer Gemeinde nennt Satz 1 ‚die Bürger der Gemeinde‘, die hier
    nicht gesondert geprüft werden.
    @key 20000076/p2/abs2 -/
def antragsrechtLand (p : Stimmperson) (antrag : Datum) : Option Wertung :=
  mitFassung fassungStimmrecht antrag
    (Wertung.oder (Wertung.und (Wertung.und p.landesbuerger p.inWaehlerkartei) (sechzehnAm p.geburt antrag))
      (ehemaligeAntragsberechtigt p antrag))

/-- § 2 Abs 4: Antragsrecht für Verfahren nach dem Gemeindegesetz.
    @key 20000076/p2/abs4 -/
def antragsrechtGemeinde (p : Stimmperson) (antrag : Datum) : Option Wertung :=
  mitFassung fassungStimmrecht antrag
    (Wertung.und (Wertung.und (Wertung.oder p.landesbuerger p.unionsbuerger) p.hauptwohnsitzImGebiet)
      (Wertung.und p.inWaehlerkartei (sechzehnAm p.geburt antrag)))

/-- Landesbürgerin mit Hauptwohnsitz im Gebiet, in der Wählerkartei, nicht ausgeschlossen, geboren am 7. März 2011. -/
def musterLandesbuerger : Stimmperson :=
  ⟨⟨2011, 3, 7⟩, .ja, .nein, .ja, .ja, .nein, .nein, ⟨2000, 1, 1⟩, .nein, .ja⟩

/-- Ehemaliger Landesbürger, Hauptwohnsitz seit 15. Juni 2017 im Ausland, in der Wählerkartei, geboren 1980. -/
def musterAusland : Stimmperson :=
  ⟨⟨1980, 1, 1⟩, .nein, .nein, .ja, .nein, .ja, .ja, ⟨2017, 6, 15⟩, .nein, .ja⟩

/-- Ausländische Unionsbürgerin mit Hauptwohnsitz in der Gemeinde. -/
def musterUnionsbuerger : Stimmperson :=
  ⟨⟨1990, 5, 1⟩, .nein, .ja, .nein, .ja, .nein, .nein, ⟨2000, 1, 1⟩, .nein, .ja⟩

/-- Wer weder Landesbürger noch österreichische Staatsbürgerschaft hat, ist bei keinem Verfahren nach der Landesverfassung stimmberechtigt. Ausgewiesen: folgt im Wesentlichen aus der Definition. -/
theorem unionsbuerger_nicht_land (p : Stimmperson) (s t : Datum) (hs : AustrianLawLean.Grundlagen.Datum.le fassungStimmrecht s = true)
    (hl : p.landesbuerger = .nein) (hb : p.staatsbuerger = .nein) : stimmrechtLand p s t = some .nein := by
  unfold stimmrechtLand mitFassung landesbuergerStimmberechtigt ehemaligeStimmberechtigt
  rw [hs, hl, hb]
  generalize auslandsfristLandesbuerger p.vorVerlegungLandesbuerger p.hauptwohnsitzAusland p.verlegung s = a
  generalize p.hauptwohnsitzImGebiet = h
  generalize p.ausgeschlossen = x
  generalize sechzehnAm p.geburt t = y
  cases a <;> cases h <;> cases x <;> cases y <;> rfl

/-- Beispiel: Unionsbürgerin, Stichtag 1. März 2027: Gemeinde `ja`, Land `nein`. -/
example : stimmrechtGemeinde musterUnionsbuerger ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ = some .ja ∧
    stimmrechtLand musterUnionsbuerger ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ = some .nein := by decide +kernel

/-- Ohne Hauptwohnsitz im Gebiet gibt es nach § 2 Abs 3 kein Stimmrecht auf Gemeindeebene, auch für ehemalige Landesbürger im Ausland. Ausgewiesen: folgt im Wesentlichen aus der Definition. -/
theorem ausland_nicht_gemeinde (p : Stimmperson) (s t : Datum) (hs : AustrianLawLean.Grundlagen.Datum.le fassungStimmrecht s = true)
    (h : p.hauptwohnsitzImGebiet = .nein) : stimmrechtGemeinde p s t = some .nein := by
  unfold stimmrechtGemeinde mitFassung
  rw [hs, h]
  generalize Wertung.oder p.landesbuerger p.unionsbuerger = a
  generalize p.ausgeschlossen = x
  generalize sechzehnAm p.geburt t = y
  cases a <;> cases x <;> cases y <;> rfl

/-- Beispiel: Ehemaliger Landesbürger: Land `ja`, Gemeinde `nein`. -/
example : stimmrechtLand musterAusland ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ = some .ja ∧
    stimmrechtGemeinde musterAusland ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ = some .nein := by decide +kernel

/-- Zehn-Jahre-Grenze: Verlegung am 15. Juni 2017: Stichtag 15. Juni 2027 `ja`, 16. Juni 2027 `nein`. -/
theorem stimmrecht_zehn_jahre :
    stimmrechtLand musterAusland ⟨2027, 6, 15⟩ ⟨2027, 8, 1⟩ = some .ja ∧
      stimmrechtLand musterAusland ⟨2027, 6, 16⟩ ⟨2027, 8, 1⟩ = some .nein := by decide +kernel

/-- Altersgrenze: geboren am 7. März 2011: Abstimmung am 7. März 2027 `ja`, am 6. März `offen` (Vortag des Geburtstags), am 5. März `nein`. -/
theorem stimmrecht_alter_grenze :
    stimmrechtLand musterLandesbuerger ⟨2027, 1, 1⟩ ⟨2027, 3, 7⟩ = some .ja ∧
      stimmrechtLand musterLandesbuerger ⟨2027, 1, 1⟩ ⟨2027, 3, 6⟩ = some .offen ∧
      stimmrechtLand musterLandesbuerger ⟨2027, 1, 1⟩ ⟨2027, 3, 5⟩ = some .nein := by decide +kernel

/-- Antragsalter: ab dem 16. Geburtstag `ja`, am Vortag `offen`, zwei Tage davor `nein`; ehemalige Landesbürger ohne Wählerkartei sind `offen`. -/
theorem antragsrecht_grenze :
    antragsrechtLand musterLandesbuerger ⟨2027, 3, 7⟩ = some .ja ∧ antragsrechtLand musterLandesbuerger ⟨2027, 3, 6⟩ = some .offen ∧
      antragsrechtLand musterLandesbuerger ⟨2027, 3, 5⟩ = some .nein ∧
      antragsrechtLand { musterAusland with inWaehlerkartei := .nein } ⟨2027, 3, 7⟩ = some .offen ∧
      antragsrechtLand musterAusland ⟨2027, 3, 7⟩ = some .ja ∧
      antragsrechtGemeinde musterUnionsbuerger ⟨2027, 3, 7⟩ = some .ja ∧
      antragsrechtGemeinde { musterUnionsbuerger with inWaehlerkartei := .nein } ⟨2027, 3, 7⟩ = some .nein := by decide +kernel

/-- Der Ausschluss vom Wahlrecht steht fest: kein Stimmrecht, auch wenn die übrigen Merkmale offen sind. Und vor 2019 gibt das Modell nichts aus. -/
theorem stimmrecht_ausschluss_und_fassung :
    stimmrechtLand { musterLandesbuerger with landesbuerger := .offen, ausgeschlossen := .ja } ⟨2027, 1, 1⟩ ⟨2027, 5, 2⟩ = some .nein ∧
      stimmrechtGemeinde { musterUnionsbuerger with ausgeschlossen := .ja } ⟨2027, 1, 1⟩ ⟨2027, 5, 2⟩ = some .nein ∧
      stimmrechtLand musterLandesbuerger ⟨2018, 12, 31⟩ ⟨2027, 5, 2⟩ = none ∧
      antragsrechtLand musterLandesbuerger ⟨2018, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.VbgVolksabstG
