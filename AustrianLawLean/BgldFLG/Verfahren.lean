import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Flurverfassung.Zustimmung
import AustrianLawLean.Flurverfassung.Fassung

/-!
# Burgenländisches Flurverfassungs-Landesgesetz: Ausschuss, Verwaltungsausschuss, Teilungs- und Regelungsantrag, Zustimmung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Flurverfassungs-Landesgesetz (Burgenland; Gesetzesnummer 10000082), Gesamtfassung abgerufen am 24. Dezember 2026,
Stammfassung LGBl. Nr. 40/1970. Dokumentnummern: § 9 `LBG40009636`, § 26 `LBG40015841`, § 50 `LBG40024525`, § 62 `LBG12001456`,
§ 81 `LBG12001474`.

Wortlaut (Auszug):

* § 9 Abs 4: „Der Ausschuß ist beschlußfähig, wenn sämtliche Mitglieder ordnungsgemäß zur Sitzung eingeladen wurden und die
  Mehrheit der Mitglieder bei der Beschlußfassung anwesend ist.“
* § 9 Abs 5: „Der Ausschuß beschließt mit einfacher Stimmenmehrheit. Stimmenthaltung gilt als Ablehnung. Bei Stimmengleichheit
  entscheidet die Stimme des Obmannes.“
* § 26 Abs 1 lit e: „mindestens zwei Drittel der nach Köpfen gerechneten Parteien, die Grundabfindungen übernehmen sollen, der
  vorläufigen Übernahme zugestimmt haben; wer keine Erklärung abgibt, hat als zustimmend zu gelten.“
* § 50 Abs 2: „Der Ausschuß besteht bei nicht mehr als 50 Mitgliedern der Agrargemeinschaft aus 5 Mitgliedern, bei 51 bis 100
  Mitgliedern der Agrargemeinschaft aus 7 Mitgliedern, bei 101 bis 150 Mitgliedern der Agrargemeinschaft aus 9 Mitgliedern und
  bei mehr als 150 Mitgliedern der Agrargemeinschaft aus 11 Mitgliedern.“
* § 62 Abs 1: „Ein Teilungsverfahren nach § 60 lit. a und c wird auf Antrag von mindestens zwei Drittel der Anteile der
  Mitglieder der Agrargemeinschaft durch Bescheid eingeleitet.“
* § 81 Abs 2: „Auf Antrag ist das Regelungsverfahren einzuleiten, wenn sich mindestens ein Viertel der nach Anteilen zu
  berechnenden Stimmen der Parteien für die Einleitung des Verfahrens erklärt.“

Modelliert werden fünf Stellen: die Beschlussfähigkeit und die Mehrheit im Ausschuss der Zusammenlegungsgemeinschaft (§ 9
Abs 4 und 5), die Größe des Verwaltungsausschusses einer Agrargemeinschaft (§ 50 Abs 2), das Quorum des Teilungsantrags
(§ 62 Abs 1) und des Regelungsantrags (§ 81 Abs 2) sowie das Zustimmungsquorum zur vorläufigen Übernahme (§ 26 Abs 1 lit e,
im gemeinsamen Baustein `Flurverfassung/Zustimmung.lean`). Die Kostenregel des § 104 Abs 1 ist nicht modelliert; die UVP-Schwellen (§ 16a Abs 2) sind hier nicht angeschlossen (der Baustein `Flurverfassung/UVP.lean` rechnet nur die
Zahlenschwellen).

## Geltungsbeginn

Nach RIS „ab“: § 9 seit 8. September 1979; § 26 seit 1. Jänner 2014 (§ 109 Abs 1 Bgld. FLG: die Fassung des Gesetzes LGBl. Nr. 79/2013
tritt mit 1. Jänner 2014 in Kraft, § 26 Abs 1 ist darin genannt); § 50 Abs 2 seit 1. Jänner 2021 (§ 109 Abs 5, Fassung LGBl. Nr. 83/2020); § 62 und § 81 seit der Stammfassung
(22. Oktober 1970, RIS „ab“). Die Funktionen `zustimmungAm` (vor 2014 `offen`) und `verwaltungsausschussAm` (vor 2021 `none`) prüfen
den Stichtag. Gelesen: § 108 Abs 1 (Übergang von LGBl. Nr. 4/1951) und § 109 Abs 1 bis 6.
Verglichen am 24. Dezember 2026 mit den früheren Fassungen im RIS: § 26 Abs 1 lit e steht seit der Fassung ab 8. September 1979 im selben Wortlaut; die Stufen des § 50 Abs 2 stehen schon in der Fassung ab 22. Oktober 1970.
Beide Funktionen mit Stichtag bleiben vor dem genannten Datum bei `offen` bzw. `none`, weil die früheren Fassungen nicht im Ganzen
modelliert sind. § 9 lautete vor dem 8. September 1979 nur in Abs 1 anders (keine geheime Wahl); zu § 62 und § 81 zeigt das RIS keine
frühere Fassung.

## Lesarten

* **Mehrheit der Mitglieder (Lesart):** „die Mehrheit der Mitglieder bei der Beschlußfassung anwesend“ wird als mehr als die
  Hälfte gelesen (wie Oö. FLG § 9 Abs 3). Der Wortlaut sagt nicht ausdrücklich „mehr als die Hälfte“.
* **Anteile als ganze Zahl (Lesart):** Die Anteile der Mitglieder und die Stimmen nach Anteilen werden in ganzen Einheiten
  eingegeben (etwa Quadratmeter oder Zähler), gleich in Zähler und Nenner.
* **Stimmenthaltung (Wortlaut):** Stimmenthaltung gilt als Ablehnung. Das Modell zählt sie deshalb in `nein`.
* **Stimmen der Parteien (Lesart):** Bei § 81 Abs 2 bildet die Summe der nach Anteilen berechneten Stimmen der Parteien den
  Nenner; das Modell nimmt sie als Eingabe.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Flurverfassungs-Landesgesetz" --gericht Lvwg` (32 Treffer, die ersten zehn gezeigt, alle aus
Burgenland): LVwG Burgenland E 215/03/2019.002/003 (Rechtssatz zu § 51, § 56 und § 57), E 215/03/2017.002/010 (§ 21),
E 215/17/2025.008/014 (§ 1 Abs 1, § 43, § 45). Zu den modellierten Stellen (§ 9 Abs 4/5, § 50 Abs 2, § 62 Abs 1, § 81 Abs 2,
§ 26 Abs 1 lit e) sind darin keine Rechtssätze gezeigt; die übrigen 22 Treffer sind nicht gesichtet. Am 24. Dezember 2026
zusätzlich auf der RIS-Webseite: In den Texten von acht nicht zitierten Entscheidungen des LVwG Burgenland (2016 und 2017) wurde nach
§§ 9, 50, 62 und 81 gesucht (kein Treffer); eines (E 215/03/2015.004/020) betrifft § 26 Abs 5 und 6 (Wertausgleich), nicht Abs 1. Beim
Verwaltungsgerichtshof nach der Norm ‚FlVfLG Bgld 1970‘ gesucht: zu §§ 9, 50, 62 und 81 keine Treffer; zu § 26 elf
Rechtssätze aus 1981 bis 2011, davon zehn gelesen, keiner zum Quorum nach Abs 1 lit e, der älteste nicht gelesen. Die
Wortsuche beim Verwaltungsgerichtshof ist nicht durchgesehen. Das Modell folgt dem Wortlaut.

## Befunde

* **Mehr als die Hälfte (`ausschuss_haelfte_grenze_bgld`):** Bei zehn Mitgliedern genügen sechs Anwesende, fünf nicht. Nach dem
  Burgenländischen Gesetz ohne Obmann-Pflicht; das Kärntner Gesetz verlangt dagegen nur die Hälfte.
* **Stichstimme (`ausschuss_gleichstand_bgld`):** Bei drei zu drei entscheidet die Stimme des Obmannes.
* **Verwaltungsausschuss wächst in Stufen (`verwaltungsausschuss_grenzen`):** 50 Mitglieder ergeben 5, 51 ergeben 7, 101 ergeben 9,
  151 ergeben 11. Der Sprung liegt jeweils genau zwischen 50 und 51, 100 und 101, 150 und 151.
* **Größe nie fallend (`verwaltungsausschuss_monoton`):** Mehr Mitglieder der Agrargemeinschaft ergeben nie einen kleineren
  Verwaltungsausschuss.
* **Teilung mit zwei Dritteln der Anteile (`teilung_grenze`):** Bei sechs Anteilseinheiten genügen vier, drei nicht.
* **Regelung mit einem Viertel (`regelung_grenze`):** Bei acht Stimmeinheiten genügen zwei, eine nicht.

## Nicht modelliert

* § 9 Abs 1 (Wahl des Obmannes; bei Stimmengleichheit entscheidet das Los) und § 9 Abs 3 (Einberufung, Frist von acht Tagen,
  drei Tage Vorlauf): nicht modelliert; das Los ist keine Wertung im Modell.
* § 8 Abs 3 (Einberufung der Vollversammlung auf Verlangen eines Zehntels): nicht modelliert.
* § 17 Abs 2 (Grund für gemeinsame Anlagen nach dem Wert der Grundabfindungen, Befreiung bei geringem Vorteil), § 41 Abs 1
  (Waldzusammenlegung: Aufbringung nach dem Verhältnis der Vorteile) und § 104 Abs 1 (Kosten nach dem Wert der Grundabfindungen, bei
  Regelungsverfahren nach der Größe der Rechte): nicht modelliert.
* § 50 Abs 4 (unter 15 Mitgliedern kann von der Wahl des Ausschusses abgesehen werden; dann nimmt der Obmann dessen Aufgabe wahr):
  nicht modelliert; `verwaltungsausschussAm` nennt dort die Größe für den Fall, dass ein Ausschuss gewählt wird.
* § 50 Abs 2 (Wahl, Neuwahl) im Übrigen, § 50 Abs 3 (Beschlussfassung, Umlaufweg) und § 51 (Obmann der Agrargemeinschaft): nicht modelliert.
* § 62 Abs 2 (Sonderteilung: Zweidrittelmehrheit der übrigen Mitglieder) und § 81 Abs 3 (Regelung von Amts wegen): nicht modelliert.
* § 26 Abs 3 (vorläufige Geldabfindungen): nicht modelliert. § 26 Abs 1, 5 und 6 und die Abfindungsregeln stehen in
  `AustrianLawLean/BgldFLG/Abfindung.lean`.
* Frühere Fassungen: außer den unter Geltungsbeginn genannten nicht untersucht; das Modell gilt für die Fassung vom 24. Dezember 2026.
* § 10 Abs 3 und 4 (Genehmigung von Ausschussbeschlüssen durch die Agrarbehörde): nicht modelliert; `ausschussBeschlossen` sagt
  nichts über die Wirksamkeit.
* § 44 Z 5 (Flurbereinigung ohne Ausschuss): § 9 gilt dort nicht; nicht modelliert.
-/

-- Modultabelle: § 9 Abs 4 und 5, § 26 Abs 1 lit e, § 50 Abs 2, § 62 Abs 1, § 81 Abs 2 Bgld. FLG (Ausschuss, Verwaltungsausschuss, Teilungs- und Regelungsantrag, Zustimmung nach Köpfen) | `ausschuss_haelfte_grenze_bgld`, `verwaltungsausschuss_grenzen`, `verwaltungsausschuss_monoton`, `teilung_grenze`, `regelung_grenze`

namespace AustrianLawLean.BgldFLG.Verfahren

open AustrianLawLean.Flurverfassung.Zustimmung (zweiDrittelZustimmung)

/-- § 9 Abs 4 Bgld. FLG: Beschlussfähigkeit des Ausschusses, wenn alle Mitglieder ordnungsgemäß eingeladen sind und mehr als
die Hälfte der Mitglieder anwesend ist (`mitglieder < 2 · anwesend`, Lesart). `eingeladen` ist eine Tatsache. -/
def ausschussBeschlussfaehig (eingeladen : Bool) (mitglieder anwesend : Nat) : Bool :=
  eingeladen && decide (anwesend ≤ mitglieder ∧ mitglieder < 2 * anwesend)

/-- § 9 Abs 5 Bgld. FLG: einfache Stimmenmehrheit; Stimmenthaltung gilt als Ablehnung (also in `nein` zu zählen); bei
Gleichstand entscheidet die Stimme des Obmannes (`obmannJa`). Enthaltungen zählt der Aufrufer in `nein`; die Stichstimme
setzt voraus, dass `ja + nein` mindestens eins ist (eine leere Abstimmung ist kein Gleichstand im Sinne des Gesetzes). `none`: Gleichstand
ohne bekannte Stimme des Obmannes oder ohne abgegebene Stimme (nur zur leeren Abstimmung schweigt der Text; sonst fehlt die Eingabe). -/
def ausschussBeschlossen (ja nein : Nat) (obmannJa : Option Bool) : Option Bool :=
  if nein < ja then some true else if ja < nein then some false else if ja = 0 then none else obmannJa

/-- § 50 Abs 2 Bgld. FLG: Zahl der Mitglieder des Verwaltungsausschusses einer Agrargemeinschaft nach der Zahl der
Mitglieder der Agrargemeinschaft: bis 50 fünf, 51 bis 100 sieben, 101 bis 150 neun, mehr als 150 elf. `none` bei null Mitgliedern (eine Agrargemeinschaft ohne Mitglieder gibt es nicht). Bei weniger als 15 Mitgliedern kann nach § 50 Abs 4 von der Wahl abgesehen werden; das ist nicht modelliert. -/
def verwaltungsausschussGroesse (mitglieder : Nat) : Option Nat :=
  if mitglieder = 0 then none
  else some (if mitglieder ≤ 50 then 5 else if mitglieder ≤ 100 then 7 else if mitglieder ≤ 150 then 9 else 11)

/-- Größe des Verwaltungsausschusses für einen Stichtag (§ 50 Abs 2): diese Fassung gilt ab dem 1. Jänner 2021 (§ 109 Abs 5 Bgld. FLG, Fassung LGBl. Nr. 83/2020);
davor `none` (die früheren Fassungen sind nicht im Ganzen modelliert, also unbekannt). -/
def verwaltungsausschussAm (stichtag mitglieder : Nat) : Option Nat :=
  if AustrianLawLean.Flurverfassung.Fassung.fassungGilt 20210101 stichtag then
    verwaltungsausschussGroesse mitglieder
  else none

/-- Zustimmungsquorum nach § 26 Abs 1 lit e für einen Stichtag: die Fassung gilt ab dem 1. Jänner 2014 (RIS „ab“); davor `offen`. -/
def zustimmungAm (stichtag ja nein schweigend : Nat) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung 20140101 stichtag
    (AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool (zweiDrittelZustimmung ja nein schweigend))

/-- § 62 Abs 1 Bgld. FLG: Teilungsverfahren nach § 60 lit a und c auf Antrag von mindestens zwei Dritteln der Anteile (`3 · antrag ≥ 2 · gesamt`). -/
def teilungsantragZweiDrittel (anteileAntrag anteileGesamt : Nat) : Bool :=
  decide (0 < anteileGesamt ∧ anteileAntrag ≤ anteileGesamt ∧ 2 * anteileGesamt ≤ 3 * anteileAntrag)

/-- § 81 Abs 2 Bgld. FLG: Regelungsverfahren auf Antrag, wenn sich mindestens ein Viertel der nach Anteilen berechneten Stimmen
dafür erklärt (`4 · dafür ≥ gesamt`). -/
def regelungsantragViertel (anteileDafuer anteileGesamt : Nat) : Bool :=
  decide (0 < anteileGesamt ∧ anteileDafuer ≤ anteileGesamt ∧ anteileGesamt ≤ 4 * anteileDafuer)

/-- Grenze bei mehr als der Hälfte (§ 9 Abs 4): bei zehn Mitgliedern fünf anwesend nein, sechs ja; bei neun vier nein, fünf ja. -/
theorem ausschuss_haelfte_grenze_bgld :
    ausschussBeschlussfaehig true 10 5 = false ∧ ausschussBeschlussfaehig true 10 6 = true ∧
    ausschussBeschlussfaehig true 9 4 = false ∧ ausschussBeschlussfaehig true 9 5 = true := by
  decide

/-- Einladung ist Pflicht (§ 9 Abs 4): ohne ordnungsgemäße Einladung nicht beschlussfähig, auch wenn alle da sind. -/
theorem ausschuss_einladung_pflicht : ausschussBeschlussfaehig false 10 10 = false := by
  decide

/-- Verwaltungsausschuss (§ 50 Abs 2): die Stufen 5, 7, 9, 11 mit den Sprüngen zwischen 50 und 51, 100 und 101, 150 und 151. -/
theorem verwaltungsausschuss_grenzen :
    verwaltungsausschussGroesse 0 = none ∧ verwaltungsausschussGroesse 1 = some 5 ∧
    verwaltungsausschussGroesse 50 = some 5 ∧ verwaltungsausschussGroesse 51 = some 7 ∧
    verwaltungsausschussGroesse 100 = some 7 ∧ verwaltungsausschussGroesse 101 = some 9 ∧
    verwaltungsausschussGroesse 150 = some 9 ∧ verwaltungsausschussGroesse 151 = some 11 := by
  decide

/-- Die Größe des Verwaltungsausschusses wird mit mehr Mitgliedern der Agrargemeinschaft nie kleiner: für alle Zahlen
`m ≤ m'`, zu denen es eine Größe gibt, ist die erste höchstens so groß wie die zweite. -/
theorem verwaltungsausschuss_monoton (m m' a b : Nat) (h : m ≤ m') (ha : verwaltungsausschussGroesse m = some a)
    (hb : verwaltungsausschussGroesse m' = some b) : a ≤ b := by
  unfold verwaltungsausschussGroesse at ha hb
  split at ha
  · cases ha
  split at hb
  · cases hb
  injection ha with ha
  injection hb with hb
  subst ha hb
  repeat' split
  all_goals omega

/-- Beispiel zu `verwaltungsausschuss_monoton`: 50 Mitglieder ergeben 5, 151 ergeben 11. -/
example : (5 : Nat) ≤ 11 :=
  verwaltungsausschuss_monoton 50 151 5 11 (by decide) (by decide) (by decide)

/-- Teilungsantrag (§ 62 Abs 1): sechs Einheiten gesamt, vier genügen (zwei Drittel), drei genügen nicht. -/
theorem teilung_grenze :
    teilungsantragZweiDrittel 4 6 = true ∧ teilungsantragZweiDrittel 3 6 = false := by
  decide

/-- Regelungsantrag (§ 81 Abs 2): acht Einheiten gesamt, zwei genügen (ein Viertel), eine genügt nicht. -/
theorem regelung_grenze :
    regelungsantragViertel 2 8 = true ∧ regelungsantragViertel 1 8 = false := by
  decide

/-- Beschluss im Ausschuss (§ 9 Abs 5, Stimmengleichheit mit Stichstimme): drei zu drei entscheidet allein der Obmann. -/
theorem ausschuss_gleichstand_bgld :
    ausschussBeschlossen 3 3 (some true) = some true ∧ ausschussBeschlossen 3 3 (some false) = some false ∧
    ausschussBeschlossen 4 3 (some false) = some true := by
  decide

/-- Stichtag vor dem 1. Jänner 2021: keine Größe bekannt (`none`), nicht „fünf“ und nicht „elf“. -/
theorem verwaltungsausschuss_vor_2021 : verwaltungsausschussAm 20201231 51 = none := by
  decide

/-- Stichtag ab dem 1. Jänner 2021: 51 Mitglieder ergeben sieben. -/
theorem verwaltungsausschuss_ab_2021 : verwaltungsausschussAm 20210101 51 = some 7 := by
  decide

/-- Stichtag vor 2014: das Zustimmungsquorum ist offen. -/
theorem zustimmung_bgld_vor_2014 : zustimmungAm 20131231 1 0 2 = .offen :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung_vor _

/-- Am 1. Jänner 2014 gilt das Quorum: eine Zustimmung und zwei Schweigende genügen. -/
theorem zustimmung_bgld_ab_2014 : zustimmungAm 20140101 1 0 2 = .ja := by
  decide

/-- Zustimmung nach Köpfen (§ 26 Abs 1 lit e, Baustein): vier von sechs Köpfen genügen, drei von sechs nicht. -/
theorem zustimmung_koepfe :
    zweiDrittelZustimmung 4 2 0 = true ∧ zweiDrittelZustimmung 3 3 0 = false := by
  decide

/-- Ränder des Ausschusses: alle anwesend genügt; ohne Stimme keine Antwort, bei eins zu eins entscheidet der Obmann. -/
theorem bgld_ausschuss_raender :
    ausschussBeschlussfaehig true 10 10 = true ∧
    ausschussBeschlossen 0 0 (some true) = none ∧
    ausschussBeschlossen 3 3 none = none ∧
    ausschussBeschlossen 1 1 (some true) = some true ∧
    ausschussBeschlossen 3 4 (some true) = some false := by
  decide

/-- Ränder der Antragsquoren: alle Anteile genügen, ohne Anteile nichts; ein Fünftel reicht nicht für ein Viertel. -/
theorem bgld_antrag_raender :
    teilungsantragZweiDrittel 1 1 = true ∧
    teilungsantragZweiDrittel 0 0 = false ∧
    regelungsantragViertel 1 1 = true ∧
    regelungsantragViertel 0 0 = false ∧
    regelungsantragViertel 1 5 = false := by
  decide

/-- Am Stichtag ab 2014 auch die Gegenfälle: drei Zustimmungen ja, eine gegen zwei Ablehnungen nein. -/
theorem bgld_zustimmung_stichtag_faelle :
    zustimmungAm 20140101 3 0 0 = .ja ∧
    zustimmungAm 20140101 1 2 0 = .nein := by
  decide

end AustrianLawLean.BgldFLG.Verfahren
