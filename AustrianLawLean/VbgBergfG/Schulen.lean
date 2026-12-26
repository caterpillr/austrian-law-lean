import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VbgBergfG.Befugnis

/-!
# Vorarlberger Bergführergesetz: Schulen für Bergsteigen, Canyoning, Sportklettern oder Wandern (§§ 27, 29 Abs 4, 33, 48 Abs 3)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000436` (Abruf 26. Dezember 2026). Dokumentnummern: § 27 `LVB40039725`,
§ 29 `LVB40039727`, § 33 `LVB40039730`, § 48 `LVB40039739` (je ab 1. März 2020); § 33 in der Fassung davor `LVB40011852`.

## Geltungsbeginn

Jede Funktion mit Stichtag antwortet vor dem 1. März 2020 mit `none`, außer `erloschen`, das auch die Fassung davor (ab 13. Mai 2016:
Erlöschen auch beim Ruhen der Konzession) rechnet.

## Wortlaut

* **§ 27 Abs 2:** „Die Bewilligung für den Betrieb einer Schule nach Abs. 1 darf – abhängig vom Berechtigungsumfang – nur Personen
  erteilt werden, die a) Bergführer, Canyoning-Führer, Sportkletterlehrer oder Wanderführer sind und b) nachweislich mindestens fünf
  Jahre den Beruf des Bergführers, Canyoning-Führers, Sportkletterlehrers oder Wanderführers ausgeübt haben.“
* **§ 27 Abs 5 Satz 1:** „Unterricht in den für Bergsteigen, Canyoning-Touren, Sportklettern oder Bergwandern erforderlichen
  Kenntnissen und Fertigkeiten darf eine Schule nach Abs. 1 – über den eigentlichen Bewilligungsumfang hinaus – nur dann erteilen,
  wenn der Bewilligungsinhaber auch über eine dieser Tätigkeit entsprechende Konzession oder Berechtigung verfügt.“
* **§ 29 Abs 4 Satz 2:** „Der Bewilligungsinhaber hat dem Bergführerverband die Aufnahme der Tätigkeit eines Gehilfen unter Nachweis
  der wesentlichen Gleichwertigkeit dessen Ausbildung im Vorhinein, spätestens jedoch 14 Tage vor Aufnahme der Tätigkeit,
  anzuzeigen.“
* **§ 33 Abs 2:** „Die Bewilligung erlischt, wenn die Konzession des Bewilligungsinhabers als Bergführer, Canyoning-Führer bzw.
  Sportkletterlehrer oder die Berechtigung als Wanderführer endet. Sie kann aber im Falle des Todes des Bewilligungsinhabers zwei Jahre
  lang fortgeführt werden, wenn binnen zwei Monaten ein Stellvertreter gemäß § 28 bestellt wird.“
* **§ 33 Abs 2 Satz 1 in der Fassung bis 29. Februar 2020:** „Die Bewilligung erlischt, wenn die Konzession des Bewilligungsinhabers
  als Bergführer endet oder ruht.“
* **§ 33 Abs 3 lit a:** „der Betrieb länger als ein Jahr nicht aufgenommen oder länger als zwei Jahre unterbrochen worden ist“
* **§ 48 Abs 3:** „Die nach § 27 Abs. 1 in der Fassung vor LGBl.Nr. 5/2020 erteilten Bewilligungen für Bergsteigerschulen gelten als
  Schulen für Bergsteigen gemäß § 27 Abs. 1 in der Fassung LGBl.Nr. 5/2020.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 26. Dezember 2026 (Volltext, VwGH und LVwG): Zum Vorarlberger Bergführergesetz finden sich LVwG Vorarlberg
27. 1. 2025, LVwG-1-1062/2024-R22 (Ausgeben als Sportkletterlehrer oder Bergführer, § 46 Abs 1 lit a und c mit § 3) und VwGH
20. 12. 2024, Ra 2024/08/0138 (Sozialversicherung einer Schluchtenführerin, §§ 13 und 14). Keine der beiden betrifft die hier
modellierten Paragraphen (Einordnung nach Normenangaben und Spruch). Justiz-Rechtssätze zu ‚Wanderführer‘ und ‚Bergsteigerschule‘:
kein Treffer.

## Befunde

* **Ruhen der Konzession beendet die Schulbewilligung seit 2020 nicht mehr (`ruhen_beendet_nicht_mehr`):** Nach der Fassung bis
  29. Februar 2020 erlosch sie auch beim Ruhen.
* **Fristende beim Tod des Inhabers (`stellvertreterRechtzeitig`):** Annahme: Die Bestellung ist eine Handlung bis zum Ende der
  Frist, das an Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt. Offen ist nur, ob das nach § 33 Abs 2 AVG oder
  Art 5 EuFrÜb geschieht, wo beide auseinandergehen (24. Dezember, Karfreitag).
* **Wortlautfrage ohne eigenen Rechtssatz (nicht als Spannung geführt):** § 29 Abs 4 Satz 2 rechnet 14 Tage zurück. Ob ein
  rechnerischer letzter Tag an einem freien Tag auf den vorangehenden Tag rückt oder stehen bleibt, sagt er nicht; die Anzeige geht an
  den Bergführerverband, der behördlich tätig ist (§ 23 Abs 3: Bescheid). `gehilfeAngezeigt` rechnet beide Lesarten
  (`Fristfunktion.rueckwaertsBehoerde`, auch Samstag als freier Tag) und lässt dazwischen `offen`.

## Nicht modelliert

* § 27 Abs 1, 3 Satz 2 zweiter Halbsatz (Verantwortung), Abs 4 (Name) und Abs 6 (Bezeichnungsschutz; die Übertretung nennt § 46
  Abs 1 lit j).
* § 28 (Leitung und Anzeigen), § 29 Abs 1 bis 3 (Lehrkräfte, Anwärter), §§ 30 bis 32 (Pflichten, Versicherung, Lehrstoff).
* § 33 Abs 1 (Verzicht), Abs 4 (Übergang auf die übrigen Inhaber) und Abs 5 (Anhörung).
* § 34 (Ausflugsverkehr): Berechtigungen nach § 21 oder § 23 Abs 4; `VbgBergfG.Wanderfuehrer.ausflugZulaessig`.
* § 48 Abs 4 (Erleichterung für Sportkletterschulen): `VbgBergfG.Befugnis.erleichterungKletterschule`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 29 Abs 4, 33, 48 Abs 3 des Vorarlberger Bergführergesetzes (Schulen) | `ruhen_beendet_nicht_mehr`

namespace AustrianLawLean.VbgBergfG.Schulen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- `some antwort` ab dem Beginn der Fassung, sonst `none`. -/
def ab {α : Type} (beginn tag : Datum) (antwort : α) : Option α :=
  if Datum.le beginn tag then some antwort else none

/-- Beginn der Fassung der Novelle LGBl.Nr. 5/2020. -/
def geltungsbeginn2020 : Datum := ⟨2020, 3, 1⟩

/-! ## Bewilligung (§ 27 Abs 2, 3, 5) -/

/-- Die vier Berufe und Arten von Schulen (§ 27 Abs 1). -/
inductive Fach where
  /-- Bergführer, Schule für Bergsteigen. -/
  | bergsteigen
  /-- Canyoning-Führer, Schule für Canyoning. -/
  | canyoning
  /-- Sportkletterlehrer, Schule für Sportklettern. -/
  | sportklettern
  /-- Wanderführer, Schule für Wandern. -/
  | wandern
  deriving DecidableEq

/-- Eine Person, die die Bewilligung beantragt. -/
structure Inhaber where
  /-- Der Beruf (§ 27 Abs 2 lit a). -/
  beruf : Fach
  /-- Nachgewiesene Jahre der Ausübung des eigenen Berufs `beruf` (ganze Jahre; lit b verlangt mindestens fünf). -/
  praxisJahre : Nat
  /-- Weitere nachgewiesene Jahre in einem anderen der vier Berufe, nicht gleichzeitig mit den eigenen. -/
  andereJahre : Nat

/-- „abhängig vom Berechtigungsumfang“ (§ 27 Abs 2, § 2 Abs 1): Deckt der Beruf die Art der Schule? Der eigene Beruf immer; der
Bergführer auch Sportklettern (§ 2 Abs 1 lit a) und Wandern (Bergwanderungen sind Bergtouren, lit d). Sonst `nein`. **Lesart:** Die
Berechtigung für die Art der Schule muss aus dem Umfang des Berufs folgen. -/
def umfasst : Fach → Fach → Bool
  | .bergsteigen, .sportklettern => true
  | .bergsteigen, .wandern => true
  | a, b => decide (a = b)

/-- § 27 Abs 2 lit b, für eine Sportkletterschule mit der Erleichterung des § 48 Abs 4 (zwei Jahre als Sportkletterlehrer genügen bis
zum Ablauf von fünf Jahren, `VbgBergfG.Befugnis.erleichterungKletterschule`). Ob Jahre in einem anderen der vier Berufe mitzählen,
sagt lit b mit „abhängig vom Berechtigungsumfang“ nicht sicher: Reichen erst beide zusammen, ist das Ergebnis `offen`. -/
def praxisReicht (tag : Datum) (schule : Fach) (p : Inhaber) : Wertung :=
  if 5 ≤ p.praxisJahre then .ja
  else if schule = .sportklettern ∧ p.beruf = .sportklettern then
    Wertung.oder ((VbgBergfG.Befugnis.erleichterungKletterschule tag (decide (2 ≤ p.praxisJahre))).getD .offen)
      (if 5 ≤ p.praxisJahre + p.andereJahre then .offen else .nein)
  else if 5 ≤ p.praxisJahre + p.andereJahre then .offen
  else .nein

/-- § 27 Abs 2 (‚darf nur … erteilt werden, wenn‘): Ist die Bewilligung für die Art der Schule **nicht ausgeschlossen**? Jede der
Personen muss die Voraussetzungen erfüllen (Abs 3). `nein`: sie darf nicht erteilt werden; `ja`: daran scheitert es nicht (etwa § 27
Abs 4 ist nicht geprüft). -/
def bewilligungNichtAusgeschlossen (tag : Datum) (schule : Fach) (personen : List Inhaber) : Option Wertung :=
  ab geltungsbeginn2020 tag <|
    if personen.isEmpty then .nein
    else (personen.map fun p => Wertung.und (Wertung.ofBool (umfasst p.beruf schule)) (praxisReicht tag schule p)).foldl Wertung.und .ja

/-- Vier gegen fünf Jahre, der Umfang, zwei Personen, die Erleichterung für Sportkletterschulen. -/
theorem bewilligung_grenzen :
    bewilligungNichtAusgeschlossen ⟨2026, 6, 1⟩ .wandern [⟨.wandern, 5, 0⟩] = some .ja ∧
    bewilligungNichtAusgeschlossen ⟨2026, 6, 1⟩ .wandern [⟨.wandern, 4, 0⟩] = some .nein ∧
    bewilligungNichtAusgeschlossen ⟨2026, 6, 1⟩ .bergsteigen [⟨.wandern, 9, 0⟩] = some .nein ∧
    bewilligungNichtAusgeschlossen ⟨2026, 6, 1⟩ .wandern [⟨.bergsteigen, 9, 0⟩] = some .ja ∧
    bewilligungNichtAusgeschlossen ⟨2026, 6, 1⟩ .canyoning [⟨.canyoning, 9, 0⟩, ⟨.bergsteigen, 9, 0⟩] = some .nein ∧
    bewilligungNichtAusgeschlossen ⟨2023, 6, 1⟩ .sportklettern [⟨.sportklettern, 2, 0⟩] = some .ja ∧
    bewilligungNichtAusgeschlossen ⟨2023, 6, 1⟩ .sportklettern [⟨.sportklettern, 1, 0⟩] = some .nein ∧
    bewilligungNichtAusgeschlossen ⟨2026, 6, 1⟩ .sportklettern [⟨.sportklettern, 2, 0⟩] = some .nein ∧
    bewilligungNichtAusgeschlossen ⟨2026, 6, 1⟩ .wandern [] = some .nein ∧
    bewilligungNichtAusgeschlossen ⟨2026, 6, 1⟩ .bergsteigen [⟨.bergsteigen, 0, 5⟩] = some .offen ∧
    bewilligungNichtAusgeschlossen ⟨2020, 2, 28⟩ .wandern [⟨.wandern, 9, 0⟩] = none := by decide

/-- § 27 Abs 5: Darf die Schule in diesem Fach unterrichten? `imUmfang`: das Fach liegt in der Bewilligung; `inhaberHatBerechtigung`:
der Bewilligungsinhaber hat die entsprechende Konzession oder Berechtigung. `true`: nach Abs 5 nicht ausgeschlossen. -/
def unterrichtNichtAusgeschlossen (tag : Datum) (imUmfang inhaberHatBerechtigung : Bool) : Option Bool :=
  ab geltungsbeginn2020 tag (imUmfang || inhaberHatBerechtigung)

/-- Außerhalb der Bewilligung nur mit eigener Berechtigung. -/
theorem unterricht_beispiele :
    unterrichtNichtAusgeschlossen ⟨2026, 6, 1⟩ true false = some true ∧
    unterrichtNichtAusgeschlossen ⟨2026, 6, 1⟩ false true = some true ∧
    unterrichtNichtAusgeschlossen ⟨2026, 6, 1⟩ false false = some false := by decide

/-- § 48 Abs 3: Eine vor der Novelle 5/2020 erteilte Bewilligung für eine Bergsteigerschule gilt als Bewilligung einer Schule für
Bergsteigen. `erteilt` ist der Tag der Erteilung; `none`: nach der Novelle erteilt, dann sagt Abs 3 nichts. -/
def altbewilligungGilt (erteilt : Datum) : Option Bool :=
  if Datum.lt erteilt geltungsbeginn2020 then some true else none

/-- Vortag und Tag der Novelle. -/
theorem altbewilligung_grenze :
    altbewilligungGilt ⟨2020, 2, 29⟩ = some true ∧ altbewilligungGilt ⟨2020, 3, 1⟩ = none := by decide

/-! ## Gehilfen an Kletterwänden (§ 29 Abs 4) -/

/-- § 29 Abs 4 Satz 2: Ist die Anzeige spätestens 14 Tage vor der Aufnahme der Tätigkeit erfolgt? Gezählt wird der 14. Tag vor dem
Tag der Aufnahme. Es ist eine zurückberechnete Frist gegenüber dem Bergführerverband (`Fristfunktion.rueckwaertsBehoerde`): Fällt der
Tag auf einen freien Tag (auch Samstag), ist offen, ob er stehen bleibt oder auf den vorangehenden Werktag rückt; er rückt nie nach
hinten. -/
def gehilfeAngezeigt (anzeige aufnahme : Datum) : Option Wertung :=
  ab geltungsbeginn2020 anzeige <|
    (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (aufnahme.toTag - 14)).rechtzeitig anzeige.toTag

/-- Ein gewöhnlicher Mittwoch als 14. Tag (Aufnahme 17. Juni 2026), Fronleichnam (Aufnahme 18. Juni), ein Samstag (Aufnahme 20. Juni)
und ein Sonntag nach Fronleichnam (Aufnahme 21. Juni). -/
theorem gehilfe_grenzen :
    gehilfeAngezeigt ⟨2026, 6, 3⟩ ⟨2026, 6, 17⟩ = some .ja ∧
    gehilfeAngezeigt ⟨2026, 6, 4⟩ ⟨2026, 6, 17⟩ = some .nein ∧
    gehilfeAngezeigt ⟨2026, 6, 3⟩ ⟨2026, 6, 18⟩ = some .ja ∧
    gehilfeAngezeigt ⟨2026, 6, 4⟩ ⟨2026, 6, 18⟩ = some .offen ∧
    gehilfeAngezeigt ⟨2026, 6, 5⟩ ⟨2026, 6, 19⟩ = some .ja ∧
    gehilfeAngezeigt ⟨2026, 6, 6⟩ ⟨2026, 6, 19⟩ = some .nein ∧
    gehilfeAngezeigt ⟨2026, 6, 5⟩ ⟨2026, 6, 20⟩ = some .ja ∧
    gehilfeAngezeigt ⟨2026, 6, 6⟩ ⟨2026, 6, 20⟩ = some .offen ∧
    gehilfeAngezeigt ⟨2026, 6, 5⟩ ⟨2026, 6, 21⟩ = some .ja ∧
    gehilfeAngezeigt ⟨2026, 6, 6⟩ ⟨2026, 6, 21⟩ = some .offen ∧
    gehilfeAngezeigt ⟨2026, 6, 7⟩ ⟨2026, 6, 21⟩ = some .offen ∧
    gehilfeAngezeigt ⟨2026, 6, 8⟩ ⟨2026, 6, 21⟩ = some .nein := by decide

/-! ## Ende der Bewilligung (§ 33) -/

/-- Der Zustand der Konzession oder Berechtigung des Bewilligungsinhabers. -/
inductive Konzession where
  /-- Aufrecht. -/
  | aufrecht
  /-- Ruht. -/
  | ruht
  /-- Beendet. -/
  | beendet
  deriving DecidableEq

/-- § 33 Abs 2 Satz 1: Ist die Bewilligung (abgesehen vom Todesfall) erloschen? Seit 1. März 2020 nur beim Ende, davor (ab
13. Mai 2016) auch beim Ruhen; noch früher `none`. Annahmen: ein alleiniger Bewilligungsinhaber (bei gemeinsamer Bewilligung § 33
Abs 4) und, für Tage ab dem 1. März 2020, kein Ruhen schon davor (dann wäre die Bewilligung nach der alten Fassung erloschen). -/
def erloschen (tag : Datum) (k : Konzession) : Option Bool :=
  if Datum.le geltungsbeginn2020 tag then some (decide (k = .beendet))
  else ab ⟨2016, 5, 13⟩ tag (decide (k = .beendet) || decide (k = .ruht))

/-- Ende, Ruhen und aufrecht in beiden Fassungen. -/
theorem vbgbf_erloschen_grenzen :
    erloschen ⟨2026, 6, 1⟩ .beendet = some true ∧
    erloschen ⟨2026, 6, 1⟩ .ruht = some false ∧
    erloschen ⟨2026, 6, 1⟩ .aufrecht = some false ∧
    erloschen ⟨2020, 2, 28⟩ .ruht = some true ∧
    erloschen ⟨2020, 3, 1⟩ .ruht = some false ∧
    erloschen ⟨2016, 5, 12⟩ .ruht = none := by decide

/-- Das Ruhen beendet die Schulbewilligung seit dem 1. März 2020 an keinem Tag. -/
theorem ruhen_beendet_nicht_mehr (tag : Datum) (h : Datum.le geltungsbeginn2020 tag = true) :
    erloschen tag .ruht = some false := by
  simp [erloschen, h]

example : erloschen ⟨2030, 1, 1⟩ .ruht = some false := ruhen_beendet_nicht_mehr _ (by decide)

/-- § 33 Abs 2 Satz 2: Wurde der Stellvertreter „binnen zwei Monaten“ nach dem Tod bestellt? Das Ende an einem freien Tag ist
nach `rechtzeitigAvgOderArt5` gerechnet (Befunde). -/
def stellvertreterRechtzeitig (tod bestellt : Datum) : Option Wertung :=
  if Datum.lt bestellt tod then none
  else ab geltungsbeginn2020 tod (rechtzeitigAvgOderArt5 (tod.plusMonate 2) bestellt)

/-- § 33 Abs 2 Satz 2 mit § 28 Abs 1: Darf die Schule nach dem Tod am Tag `tag` fortgeführt werden? Mit einem Stellvertreter, der die
Voraussetzungen des § 27 Abs 2 erfüllt, binnen zwei Monaten bestellt, und zwei Jahre lang. War der Stellvertreter schon vor dem Tod
bestellt (§ 28 Abs 1 verlangt ihn für die Verhinderung), sagt der Wortlaut nicht, ob das genügt (`offen`). Den letzten Tag der zwei
Jahre zählt das Modell als noch erfasst (**Lesart**, § 902 Abs 2 ABGB). -/
def fortfuehrung (tod bestellt tag : Datum) (stellvertreterErfuellt27 : Wertung) : Option Wertung :=
  if Datum.lt tag tod then none
  else ab geltungsbeginn2020 tod <|
    let rechtzeitig := if Datum.lt bestellt tod then .offen else (stellvertreterRechtzeitig tod bestellt).getD .offen
    Wertung.und (Wertung.und rechtzeitig stellvertreterErfuellt27) (Wertung.ofBool (Datum.le tag (tod.plusJahre 2)))

/-- Fortführung bis zum zweiten Jahrestag, nicht danach, nicht ohne rechtzeitige Bestellung oder geeigneten Stellvertreter. -/
theorem fortfuehrung_beispiele :
    fortfuehrung ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ ⟨2028, 3, 10⟩ .ja = some .ja ∧
    fortfuehrung ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ ⟨2028, 3, 11⟩ .ja = some .nein ∧
    fortfuehrung ⟨2026, 3, 10⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ .ja = some .nein ∧
    fortfuehrung ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ ⟨2026, 7, 1⟩ .nein = some .nein ∧
    fortfuehrung ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ ⟨2026, 5, 1⟩ .ja = some .offen ∧
    fortfuehrung ⟨2019, 3, 10⟩ ⟨2019, 4, 1⟩ ⟨2019, 5, 1⟩ .ja = none ∧
    fortfuehrung ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ ⟨2026, 1, 1⟩ .ja = none := by decide

/-- Zwei Monate ab dem 10. März 2026 enden rechnerisch am Sonntag, 10. Mai, also am Montag, 11. Mai. -/
theorem vbgbf_stellvertreter_grenzen :
    stellvertreterRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ = some .ja ∧
    stellvertreterRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 12⟩ = some .nein := by decide

/-- § 33 Abs 3: die Umstände eines Widerrufs. -/
structure Betriebslage where
  /-- Der Betrieb ist seit der Bewilligung noch nicht aufgenommen. -/
  nichtAufgenommen : Bool
  /-- Beginn der Zeit, seit der nicht aufgenommen oder unterbrochen ist. -/
  seit : Datum
  /-- Mehrfach Mängel, durch die die Sicherheit von Personen gefährdet oder der Tourismus wesentlich geschädigt oder gefährdet wurde
  (lit b; Wertung). -/
  maengel : Wertung

/-- § 33 Abs 3: Ist die Bewilligung zu widerrufen? lit a: nicht aufgenommen länger als ein Jahr, unterbrochen länger als zwei Jahre
(„länger als“: erst ab dem Tag nach dem Jahrestag). -/
def widerrufen (tag : Datum) (l : Betriebslage) : Option Wertung :=
  if Datum.lt tag l.seit then none
  else ab geltungsbeginn2020 tag <|
    let grenze := if l.nichtAufgenommen then l.seit.plusJahre 1 else l.seit.plusJahre 2
    Wertung.oder (Wertung.ofBool (Datum.lt grenze tag)) l.maengel

/-- Ein Jahr gegen zwei Jahre, je am Jahrestag und danach, und der Mängelgrund. -/
theorem vbgbf_widerruf_grenzen :
    widerrufen ⟨2026, 6, 1⟩ ⟨true, ⟨2025, 6, 1⟩, .nein⟩ = some .nein ∧
    widerrufen ⟨2026, 6, 2⟩ ⟨true, ⟨2025, 6, 1⟩, .nein⟩ = some .ja ∧
    widerrufen ⟨2026, 6, 1⟩ ⟨false, ⟨2024, 6, 1⟩, .nein⟩ = some .nein ∧
    widerrufen ⟨2026, 6, 2⟩ ⟨false, ⟨2024, 6, 1⟩, .nein⟩ = some .ja ∧
    widerrufen ⟨2026, 6, 1⟩ ⟨false, ⟨2026, 1, 1⟩, .offen⟩ = some .offen ∧
    widerrufen ⟨2026, 6, 1⟩ ⟨false, ⟨2026, 1, 1⟩, .ja⟩ = some .ja ∧
    widerrufen ⟨2026, 6, 1⟩ ⟨false, ⟨2030, 1, 1⟩, .nein⟩ = none := by decide

end AustrianLawLean.VbgBergfG.Schulen
