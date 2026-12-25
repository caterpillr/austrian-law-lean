import AustrianLawLean.LandesVergabe.Verfuegung

/-!
# Landes-Vergaberechtsschutz: Fristen und Zulässigkeit der Feststellungsanträge (K, Sbg, Vbg, Bgld, Stmk)

Keine Rechtsauskunft. Siehe README.

Nach dem Zuschlag oder dem Widerruf kann die Entscheidung nicht mehr für nichtig erklärt werden. Der Unternehmer kann aber feststellen
lassen, dass rechtswidrig vergeben wurde (Voraussetzung für Schadenersatz und für Sanktionen). Dieses Modul modelliert für die fünf
Landesgesetze die Antragsfristen, die Weiterführung eines laufenden Nachprüfungsverfahrens als Feststellungsverfahren, die
Unzulässigkeit und die Entscheidungsfristen. Was das Gericht dann mit dem Vertrag tut, steht in `LandesVergabe.Rechtsfolgen`.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `20000328` (K-VergRG 2018): § 25 (`LKT40012407`), § 26 (`LKT40012408`), § 27
(`LKT40012409`), § 13
(`LKT40012395`).

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20001173` (S.VKG 2018): § 23 (`LSB40021363`), § 24 (`LSB40021364`), § 25
(`LSB40021365`), § 9 (`LSB40021349`).

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000369` (Vergabenachprüfungsgesetz): § 8 (`LVB40036009`), § 10
(`LVB40005089`), § 19 (`LVB40005098`), § 4a (`LVB40036020`).

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `20000601` (Bgld. VergRSG): § 12 (`LBG40020118`), § 13 (`LBG40020119`), § 14
(`LBG40020120`), § 20 (`LBG40020126`), § 18b (`LBG40020134`).

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20001432` (StVergRG 2018): § 18 (`LST40022662`), § 19 (`LST40022663`), § 23
(`LST40022667`), § 26 (`LST40022670`).

**§ 26 Abs 2 K-VergRG 2018**: „Anträge gemäß § 25 Abs. 1 sind binnen sechs Monaten ab dem Zeitpunkt einzubringen, in dem der
Antragsteller vom Zuschlag bzw. vom Widerruf Kenntnis erlangt hat oder Kenntnis erlangen hätte können.“

**§ 19 Abs 1 StVergRG 2018** (Auszug): Anträge sind „binnen sechs Wochen ab dem Zeitpunkt einzubringen, in dem die
Antragstellerin/der Antragsteller vom Zuschlag bzw. vom Widerruf Kenntnis erlangt hat oder Kenntnis hätte erlangen können.“

**§ 8 Abs 1 Vergabenachprüfungsgesetz**: „Feststellungsanträge sind innerhalb von 30 Tagen beim Landesverwaltungsgericht
einzubringen.“

**§ 25 Abs 4 K-VergRG 2018** (Auszug): Der Antrag auf Weiterführung ist „binnen sechs Wochen ab dem Zeitpunkt einzubringen, in dem der
Antragsteller vom Zuschlag bzw. vom Widerruf Kenntnis erlangt hat oder Kenntnis erlangen hätte können, längstens jedoch innerhalb
eines Zeitraumes von sechs Monaten, nachdem der Zuschlag erteilt oder das Vergabeverfahren widerrufen wurde. Die Zeit eines
Verfahrens vor dem Verfassungsgerichtshof oder vor dem Verwaltungsgerichtshof ist in die Frist nicht einzurechnen.“

## Geltungsbeginn

Wie in `LandesVergabe.Verfuegung`: `none` für Vergabeverfahren, die vor dem Inkrafttreten des Landesgesetzes eingeleitet wurden. Die
Übergangsbestimmungen (Burgenland § 25 Abs 4, Vorarlberg § 25 Abs 11, Steiermark § 36, Kärnten § 33 Abs 2, Salzburg § 30 Abs 2)
knüpfen an die Einleitung des Vergabeverfahrens an (Kärnten und Salzburg nur für damals schon beim Landesverwaltungsgericht anhängige
Verfahren und beendete Vergabeverfahren; das Modell gibt für früher eingeleitete Verfahren stets `none`). Die Vorarlberger §§ 10 und 19 stammen aus früheren
Novellen (ältere Dokumentnummern) und gelten unverändert weiter.

## COVID-19

Wie in `LandesVergabe.Nachpruefung`: Fällt eine Frist in die Zeit vom 22. März bis 30. April 2020, gibt es kein Ergebnis (`none`,
`covidBetroffen`); beim Höchstrahmen der Weiterführung zählt auch das Fenster ab dem Zuschlag. Die Verlängerung endete nach § 3
COVID-19 Begleitgesetz Vergabe mit 5. April 2020; das Modell gibt auch für später beginnende Fristen bis 30. April kein Ergebnis
(vorsichtig, nicht gerechnet).

## Lesarten

* **Fristende:** Wie im Modul `LandesVergabe.Nachpruefung`: Der Tag der Kenntnis zählt nicht mit, ein Ende an einem freien Tag rückt nach
  § 33 Abs 2 AVG; wo Art 5 EuFrÜb abweicht, ist das Ende eine Spanne.
* **Hemmung bei der Weiterführung (K, Sbg, Bgld):** Die Zeit vor VfGH oder VwGH wird nicht eingerechnet. Ob das auch den Höchstrahmen
  von sechs Monaten verlängert, sagt der Wortlaut nicht („die Frist“): Das Modell rechnet beide Lesarten und gibt dazwischen `offen`.
  In der Steiermark und in Vorarlberg gibt es keinen solchen Höchstrahmen für die Weiterführung.
* **Vorarlberg, 30 Tage:** § 8 Abs 2 Satz 2 lässt die Frist bei Anträgen, die mit einer Unwirksamerklärung verbunden sind, erst mit der
  Veröffentlichung oder Mitteilung beginnen; der Aufrufer setzt diesen Tag als Kenntnis ein.
* **Entscheidungsfristen:** Ordnungsfristen; ein Ende an einem freien Tag ist offen verschoben (`innerhalbMonate`, `innerhalbTage`).
  Vorarlberg nennt keine für Feststellungsanträge (§ 21 nennt Verfahrenshilfe, einstweilige Verfügung und Nichtigerklärung).

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (VwGH, Normtreffer ‚LVergRG Krnt 2018 §25‘, vier Rechtssätze; ‚LVergKG Slbg 2018 §23‘ und ‚§26‘, je der
folgende Rechtssatz; ‚LVergRG Stmk 2018 §19‘ und ‚LVergRSG Bgld 2006 §12‘ ohne Treffer).

* VwGH Ro 2019/04/0017, 23. Jänner 2023, ECLI:AT:VWGH:2023:RO2019040017.J01 (S.VKG 2018): »Solange eine gesondert anfechtbare
  Entscheidung vorliegt oder eine solche innerhalb eines Vergabeverfahrens noch getroffen werden kann, kann daher nicht von einer
  Beendigung des Vergabeverfahrens ausgegangen werden« (eine behauptete Rechtswidrigkeit ist zu einem Zeitpunkt nur in einem der beiden
  Verfahren geltend zu machen).
* VwGH Ra 2022/04/0131, 12. Mai 2025, ECLI:AT:VWGH:2025:RA2022040131.L01 (K-VergRG 2018, § 25 Abs 1 Z 1): Prüfungsmaßstab sind »die in
  der Ausschreibung getätigten Angaben«, die Prüfungsbefugnis ist auf die Beschwerdepunkte begrenzt.
* VwGH Ra 2022/04/0032, 18. Juni 2025, ECLI:AT:VWGH:2025:RA2022040032.L01: Ein Schaden droht schon, wenn die Möglichkeit, am
  Vergabeverfahren teilzunehmen, durch die behauptete Rechtswidrigkeit beeinträchtigt werden kann; eine plausible Behauptung genügt.

Die Entscheidungen zur Antragslegitimation und zum Prüfungsmaßstab sind nicht als Funktion modelliert.

## Befunde

* **Sechs Monate, sechs Wochen, 30 Tage (`vergaberecht_feststellung_fristen_verschieden`):** Am 1. April 2026 ist bei Kenntnis am
  2. März 2026 der Antrag in Kärnten, Salzburg und dem Burgenland noch rechtzeitig, in Vorarlberg (ab 2. April) und der Steiermark
  (ab 14. April) später nicht mehr.
* **Kenntnis erst neun Monate nach dem Zuschlag (`vergaberecht_fortfuehrung_hoechstrahmen`):** Erfährt der Antragsteller erst neun Monate
  nach dem Zuschlag davon, ist die Weiterführung in Kärnten, Salzburg und dem Burgenland ausgeschlossen, in der Steiermark und in
  Vorarlberg nach dem Wortlaut noch möglich.

## Nicht modelliert

* Inhalt des Antrags, Parteien, das Ruhen bis zum Fortführungsantrag und die formlose Einstellung; die Verbindung mehrerer Verfahren.
* Das Interesse am Vertragsabschluss und der entstandene oder drohende Schaden: Sie sind vorausgesetzt und werden nicht geprüft. Ob die
  Rechtswidrigkeit im Nachprüfungsverfahren geltend gemacht werden konnte, ist eine Eingabe.
* Der Fristbeginn nach Abweisung eines Antrags auf Verfahrenshilfe.
* Die Feststellung der Fortführungspflicht (Abs 2, § 18 Abs 3 StVergRG) und die Fristwahrung bei unrichtig angegebener Kontrollbehörde
  (K § 26 Abs 3, S § 24 Abs 3, Bgld § 14 Abs 2, Stmk § 18 Abs 8).
-/

-- Modultabelle: §§ 13, 25 bis 27 K-VergRG 2018, §§ 9, 23 bis 25 S.VKG 2018, §§ 4a, 8, 10, 19 Vergabenachprüfungsgesetz, §§ 12 bis 14, 18b, 20 Bgld. VergRSG, §§ 18, 19, 23, 26 StVergRG 2018: Antragsfristen der Feststellungsanträge, Weiterführung, Unzulässigkeit, Entscheidungsfristen | `vergaberecht_feststellung_fristen_verschieden`, `vergaberecht_fortfuehrung_hoechstrahmen`

namespace AustrianLawLean.LandesVergabe.Feststellung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.LandesVergabe.Nachpruefung
open AustrianLawLean.LandesVergabe.Verfuegung

/-- Die längste Kalenderdauer der Antragsfrist in Tagen, für die Prüfung des COVID-19-Fensters. -/
def antragsfristHoechstTage : Land → Nat
  | .kaernten | .salzburg | .burgenland => 184
  | .steiermark => 42
  | .vorarlberg => 30

/-- K § 26 Abs 2, S § 24 Abs 2, Bgld § 13 (sechs Monate), Stmk § 19 Abs 1 (sechs Wochen), Vbg § 8 Abs 1 (30 Tage): das Ende der
Antragsfrist ab dem Tag `kenntnis`, an dem der Antragsteller vom Zuschlag oder Widerruf wusste oder wissen konnte. -/
def antragsfristEnde (l : Land) (eingeleitet kenntnis : Datum) : Option Fristende.Ende :=
  covidFrei kenntnis (antragsfristHoechstTage l) <| abInkraft l.inkraft eingeleitet
    (match l with
     | .kaernten | .salzburg | .burgenland => Fristende.endeAvgOderArt5 (kenntnis.plusMonate 6)
     | .steiermark => fristende kenntnis 42
     | .vorarlberg => fristende kenntnis 30)

/-- Verfahrenshilfe (K § 13, S § 9, Vbg § 4a, Bgld § 18b, Stmk § 26): Wurde sie innerhalb der Antragsfrist beantragt, beginnt die
Frist für den Feststellungsantrag mit der Zustellung des Beschlusses über die Bestellung der Vertretung samt Unterlagen
(`zustellung`). Für einen später gestellten Antrag auf Verfahrenshilfe gibt es kein Ergebnis. Die Abweisung der Verfahrenshilfe ist
nicht modelliert. -/
def antragsfristEndeNachVerfahrenshilfe (l : Land) (eingeleitet kenntnis vhAntrag zustellung : Datum) : Option Fristende.Ende :=
  if !ab2000 vhAntrag then none else
  (antragsfristEnde l eingeleitet kenntnis).bind fun e =>
    match e.rechtzeitig vhAntrag.toTag with
    | .ja => antragsfristEnde l eingeleitet zustellung
    | _ => none

/-- Ein Feststellungsantrag nach Abs 1 (ohne Verfahrenshilfe, sonst `antragsfristEndeNachVerfahrenshilfe`): fristgerecht und nicht deshalb unzulässig, weil der Verstoß im Nachprüfungsverfahren geltend
gemacht werden konnte (K § 26 Abs 4, S § 24 Abs 4, Bgld § 14 Abs 3, Stmk § 18 Abs 6, Vbg § 10 Abs 2 lit b). `verbessernVersaeumt`: Trotz
Aufforderung nicht ordnungsgemäß vergebührt (Abs 5 bzw. 4, 7, Vbg lit c). `Wertung` für die Rechtsfrage, ob er geltend zu machen war. Interesse am Vertragsabschluss und Schaden sind vorausgesetzt. -/
def antragZulaessig (l : Land) (eingeleitet kenntnis antragstag : Datum) (imNachpruefungsverfahrenGeltendZuMachen : Wertung)
    (verbessernVersaeumt : Bool) : Option Wertung :=
  if !ab2000 antragstag then none else
  (antragsfristEnde l eingeleitet kenntnis).map fun e =>
    if verbessernVersaeumt then .nein
    else (e.rechtzeitig antragstag.toTag).und imNachpruefungsverfahrenGeltendZuMachen.nicht

/-- Die Frist der Weiterführung ohne Höchstrahmen: sechs Wochen (K, Sbg, Bgld, Stmk) bzw. 30 Tage (Vbg, § 19 Abs 2 mit § 8), dazu die
Tage eines Verfahrens vor VfGH oder VwGH. -/
def fortfuehrungsTage : Land → Nat
  | .vorarlberg => 30
  | _ => 42

/-- Der Höchstrahmen der Weiterführung in K § 25 Abs 4, S § 23 Abs 4 und Bgld § 12 Abs 4: sechs Monate nach dem Zuschlag oder Widerruf. -/
def hatHoechstrahmen : Land → Bool
  | .kaernten | .salzburg | .burgenland => true
  | _ => false

/-- K § 25 Abs 4, S § 23 Abs 4, Bgld § 12 Abs 4, Stmk § 18 Abs 5 mit § 19 Abs 1, Vbg § 19: das Ende der Frist, ein laufendes
Nachprüfungsverfahren als Feststellungsverfahren weiterführen zu lassen. `zuschlag` ist der Tag des Zuschlags oder Widerrufs,
`gerichtshofTage` sind die Tage eines Verfahrens vor VfGH oder VwGH, die nicht eingerechnet werden. -/
def fortfuehrungEnde (l : Land) (eingeleitet kenntnis zuschlag : Datum) (gerichtshofTage : Nat) : Option Fristende.Ende :=
  covidFrei kenntnis (fortfuehrungsTage l + gerichtshofTage) <|
  (if hatHoechstrahmen l then covidFrei zuschlag (184 + gerichtshofTage) else id) <| abInkraft l.inkraft eingeleitet
    (let wochen := fristende kenntnis (fortfuehrungsTage l + gerichtshofTage)
     if hatHoechstrahmen l then
       -- Lesart A: der Rahmen läuft unverändert; Lesart B: auch er ruht während des Gerichtshofverfahrens.
       let fest := Fristende.endeAvgOderArt5 (zuschlag.plusMonate 6)
       let mit := Fristende.endeAvgOderArt5 ((zuschlag.plusMonate 6).plusTage gerichtshofTage)
       Fristende.Ende.aus (min wochen.frueh fest.frueh) (min wochen.spaet mit.spaet)
     else wochen)

/-- K § 27 Abs 2, Stmk § 23 (zwei Monate), S § 25 Abs 2, Bgld § 20 Abs 3 (sechs Wochen): Ist die Feststellung innerhalb der Frist nach
dem Einlangen getroffen? Vorarlberg nennt keine (`none`). -/
def entscheidungInnerhalb (l : Land) (eingeleitet einlangen entscheidung : Datum) : Option Wertung :=
  if l = .vorarlberg then none else
  if !ab2000 einlangen || !ab2000 entscheidung then none else
  covidFrei einlangen 70 <| abInkraft l.inkraft eingeleitet
    (match l with
     | .salzburg | .burgenland => innerhalbTage einlangen entscheidung 42
     | _ => innerhalbMonate einlangen entscheidung 2)

/-! ## Sätze -/

/-- Kenntnis am Montag, 2. März 2026: Die Antragsfrist endet in Kärnten, Salzburg und Burgenland am 2. September, in der Steiermark am
13. April, in Vorarlberg am 1. April (jeweils ein Werktag). -/
theorem vergaberecht_feststellung_fristen_verschieden :
    antragsfristEnde .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ = some (.am (⟨2026, 9, 2⟩ : Datum).toTag) ∧
    antragsfristEnde .salzburg ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ = some (.am (⟨2026, 9, 2⟩ : Datum).toTag) ∧
    antragsfristEnde .burgenland ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ = some (.am (⟨2026, 9, 2⟩ : Datum).toTag) ∧
    antragsfristEnde .steiermark ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ = some (.am (⟨2026, 4, 13⟩ : Datum).toTag) ∧
    antragsfristEnde .vorarlberg ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ = some (.am (⟨2026, 4, 1⟩ : Datum).toTag) := by
  decide +kernel

/-- Am Tag des Fristendes rechtzeitig, am Tag danach nicht; offen bleibt nur, ob der Verstoß im Nachprüfungsverfahren geltend zu
machen war. -/
theorem vergaberecht_feststellung_grenzen :
    antragZulaessig .steiermark ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ .nein false = some .ja ∧
    antragZulaessig .steiermark ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ .nein false = some .nein ∧
    antragZulaessig .steiermark ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ .offen false = some .offen ∧
    antragZulaessig .steiermark ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ .ja false = some .nein ∧
    antragZulaessig .steiermark ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ .nein true = some .nein := by
  decide +kernel

/-- Zuschlag am 2. März 2026, Kenntnis erst am 1. Dezember 2026: In Kärnten, Salzburg und Burgenland ist der Höchstrahmen (2. September)
vorbei, in der Steiermark und in Vorarlberg läuft die Frist ab Kenntnis. -/
theorem vergaberecht_fortfuehrung_hoechstrahmen :
    (∀ l, hatHoechstrahmen l = true → fortfuehrungEnde l ⟨2026, 1, 5⟩ ⟨2026, 12, 1⟩ ⟨2026, 3, 2⟩ 0 =
      some (.am (⟨2026, 9, 2⟩ : Datum).toTag)) ∧
    fortfuehrungEnde .steiermark ⟨2026, 1, 5⟩ ⟨2026, 12, 1⟩ ⟨2026, 3, 2⟩ 0 = some (.am (⟨2027, 1, 12⟩ : Datum).toTag) ∧
    fortfuehrungEnde .vorarlberg ⟨2026, 1, 5⟩ ⟨2026, 12, 1⟩ ⟨2026, 3, 2⟩ 0 = some (.am (⟨2026, 12, 31⟩ : Datum).toTag) := by
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  intro l h
  cases l <;> first | exact absurd h (by decide) | decide +kernel

/-- Gerichtshofverfahren von 100 Tagen, Kenntnis am Tag nach dem Zuschlag: Die sechs Wochen werden verlängert; der Höchstrahmen nur in
einer Lesart, darum ist das Ende offen, wenn die verlängerte Wochenfrist darüber hinausreicht. -/
theorem vergaberecht_fortfuehrung_hemmung :
    fortfuehrungEnde .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ 100 =
      some (.am (⟨2026, 7, 23⟩ : Datum).toTag) ∧
    fortfuehrungEnde .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ 200 =
      some (.offen (⟨2026, 9, 2⟩ : Datum).toTag (⟨2026, 11, 2⟩ : Datum).toTag) := by
  decide +kernel

/-- Entscheidungsfristen ab Einlangen am Montag, 2. März 2026: sechs Wochen (Salzburg) bis 13. April, zwei Monate (Kärnten) bis
4. Mai offen, Vorarlberg keine. -/
theorem vergaberecht_feststellung_entscheidungsfrist :
    entscheidungInnerhalb .salzburg ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    entscheidungInnerhalb .salzburg ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein ∧
    entscheidungInnerhalb .burgenland ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein ∧
    entscheidungInnerhalb .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .ja ∧
    entscheidungInnerhalb .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = some .offen ∧
    entscheidungInnerhalb .steiermark ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ = some .ja ∧
    entscheidungInnerhalb .vorarlberg ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = none := by
  decide +kernel

/-- COVID-19: Kenntnis am 2. März 2020, die sechs Monate liefen durch den März und April 2020: kein Ergebnis; Kenntnis am 1. Mai 2020
rechnet das Modell. -/
theorem vergaberecht_feststellung_covid :
    antragsfristEnde .kaernten ⟨2019, 1, 7⟩ ⟨2020, 3, 2⟩ = none ∧
    (antragsfristEnde .kaernten ⟨2019, 1, 7⟩ ⟨2020, 5, 1⟩).isSome = true ∧
    (antragsfristEnde .steiermark ⟨2019, 1, 7⟩ ⟨2019, 10, 1⟩).isSome = true ∧
    fortfuehrungEnde .kaernten ⟨2019, 1, 7⟩ ⟨2020, 5, 1⟩ ⟨2019, 11, 2⟩ 0 = none ∧
    (fortfuehrungEnde .steiermark ⟨2019, 1, 7⟩ ⟨2020, 5, 1⟩ ⟨2019, 11, 2⟩ 0).isSome = true ∧
    entscheidungInnerhalb .salzburg ⟨2019, 1, 7⟩ ⟨2020, 3, 2⟩ ⟨2020, 5, 2⟩ = none := by
  decide +kernel

/-- Verfahrenshilfe in der Steiermark, Kenntnis am 2. März 2026: Am 10. März beantragt und am 4. Mai zugestellt, endet die Frist sechs
Wochen nach dem 4. Mai, am 15. Juni; nach Fristende beantragt, gibt es kein Ergebnis. -/
theorem vergaberecht_verfahrenshilfe :
    antragsfristEndeNachVerfahrenshilfe .steiermark ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ ⟨2026, 5, 4⟩ =
      some (.am (⟨2026, 6, 15⟩ : Datum).toTag) ∧
    antragsfristEndeNachVerfahrenshilfe .steiermark ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ ⟨2026, 5, 4⟩ = none := by
  decide +kernel

/-- Übergang: Vor dem Inkrafttreten gibt es kein Fristende (Steiermark: 9. gegen 10. Juli 2018). -/
theorem vergaberecht_feststellung_geltungsbeginn :
    antragsfristEnde .steiermark ⟨2018, 7, 9⟩ ⟨2019, 1, 7⟩ = none ∧
    (antragsfristEnde .steiermark ⟨2018, 7, 10⟩ ⟨2019, 1, 7⟩).isSome = true ∧
    fortfuehrungEnde .kaernten ⟨2018, 12, 17⟩ ⟨2019, 1, 7⟩ ⟨2019, 1, 2⟩ 0 = none := by
  decide +kernel

end AustrianLawLean.LandesVergabe.Feststellung
