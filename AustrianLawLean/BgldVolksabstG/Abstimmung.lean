import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Volksabstimmungsgesetz: Antrag, Anordnung, Stimmzettel, Ergebnis und Anfechtung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Volksabstimmungsgesetz (LGBl. Nr. 44/1981, Gesetzesnummer 10000148), Gesamtfassung
in Kraft am 29. Dezember 2026, abgerufen am 28. Dezember 2026, CC BY 4.0. Fassung je Bestimmung: § 1 `LBG40005536`, § 4 `LBG40005539`,
§ 6 `LBG40005541`, § 7 `LBG40024219`, § 8 `LBG12002570`, § 9 `LBG40005542`, § 10 `LBG40024220`, § 12 `LBG40005545`, § 15 `LBG40005548`,
§ 16 `LBG40005549`, § 21 `LBG40005551`, § 22 `LBG40005552`. Dazu § 88 Landtagswahlordnung 1995 `LBG40024405` (über § 24) und
Art 33 Bgld. L-VG `LBG40005499`.

Wortlaut (Auszug):

* § 1 Abs 1: „wenn es der Landtag beschließt oder von mindestens 12 000 zum Landtag wahlberechtigten Bürgerinnen und Bürgern schriftlich
  verlangt wird.“ Und: „wenn die Mehrheit der abgegebenen Stimmen ergeben hat, daß der Gesetzesbeschluß des Landtages Gesetzeskraft erhalten
  soll.“
* § 4 Abs 1: „Mindestens 12 000 zum Landtag wahlberechtigte Bürgerinnen und Bürger können bei der Landesregierung die Durchführung einer
  Volksabstimmung beantragen.“
* § 6 Abs 1: „Die Landesregierung hat über den Antrag auf Durchführung einer Volksabstimmung innerhalb von vier Wochen zu entscheiden.“
* § 6 Abs 2: „Dem Antrag ist stattzugeben, wenn die nach §§ 4 und 5 geforderten Voraussetzungen erfüllt sind.“
* § 7 Abs 2 lit a: „der ein Sonntag oder ein anderer öffentlicher Ruhetag sein muß“.
* § 7 Abs 3: „Die Durchführung einer Volksabstimmung oder Volksbefragung darf aber nicht auf einen Tag festgelegt werden, an dem eine Wahl
  in einen allgemeinen Vertretungskörper stattfindet.“
* § 8: „… hat die Landesregierung eine Volksabstimmung nur anzuordnen, wenn der Landtag bei Anwesenheit von mindestens der Hälfte der
  Mitglieder den Gesetzesbeschluß wiederholt. Zwischen dem Tag, an dem der Beharrungsbeschluß gefaßt wurde und dem Abstimmungstag darf kein
  längerer Zeitraum als vier Monate liegen.“
* § 9 Abs 1 (Verfassungsbestimmung): „… von mindestens einem Drittel der Mitglieder des Landtages oder von mindestens 1.500 zum Landtag
  wahlberechtigten Bürgerinnen und Bürgern innerhalb einer Woche nach Fassung des Gesetzesbeschlusses im Landtag der Landesregierung angezeigt,
  so darf dieser Gesetzesbeschluß frühestens acht Wochen nach dem Tag der Beschlußfassung im Landtag vom Landeshauptmann kundgemacht werden.“
* § 12 Abs 1: „Am vierzehnten Tag vor dem Tag der Volksabstimmung ist die in § 7 vorgesehene Kundmachung …“
* § 15 Abs 2 (Gültigkeit): „Der Stimmzettel ist gültig ausgefüllt, wenn aus ihm der Wille der oder des Abstimmenden eindeutig zu erkennen ist.“
* § 21: „Innerhalb einer Woche vom Tag der Kundmachung (§ 20 Absatz 2) an kann die Feststellung der Landeswahlbehörde wegen Rechtswidrigkeit
  des Verfahrens beim Verfassungsgerichtshof angefochten werden. Eine solche Anfechtung muß von mindestens 200 Stimmberechtigten unterstützt sein.“
* § 22: „Hat die Mehrheit der Stimmberechtigten die im Stimmzettel angeführte Frage mit „ja“ beantwortet, hat die Landeshauptfrau oder der
  Landeshauptmann die Kundmachung des Gesetzesbeschlusses im Landesgesetzblatt unter Berufung auf das Ergebnis der Volksabstimmung unverzüglich
  zu veranlassen.“

* § 88 Abs 1 LTWO 1995 (über § 24): „Der Beginn und der Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Samstage, Sonntage,
  Feiertage oder den Karfreitag nicht behindert. Fällt das Ende einer Frist auf einen solchen Tag, ist der nächste Werktag als letzter Tag
  der Frist anzusehen.“
* Art 33 Abs 1 Bgld. L-VG: „wenn die Mehrheit der abgegebenen Stimmen ergeben hat, daß der Gesetzesbeschluß des Landtages Gesetzeskraft
  erhalten soll.“

## Geltungsbeginn

Modelliert ist die Fassung vom 29. Dezember 2026. Seit 27. Juli 2005 gelten § 1, § 4, § 6, § 9, § 12, § 15, § 16, § 21 und § 22 in dieser
Form (RIS „ab“); § 7 seit 23. Dezember 2021; § 8 unverändert seit 4. Oktober 1982. Frühere Fassungen sind nicht verglichen. Nur die mit
`…Ab` gekennzeichneten Funktionen geben vor dem Datum `none`; die übrigen rechnen nach der heutigen Fassung.

## Lesarten

* **Ergebnis (§ 1 Abs 1, Art 33 Abs 1 Bgld. L-VG, § 22):** Gezählt werden gültige „ja“ und „nein“; ob ungültige Stimmen zu den
  „abgegebenen“ gehören, ist offen. § 1 Abs 1 und Art 33 Abs 1 L-VG nennen die Mehrheit der abgegebenen Stimmen als notwendige Bedingung
  („erst dann“): Fehlt sie, gibt `kundmachungWortlaut` `nein`. § 22 ordnet die Kundmachung an, wenn die Mehrheit der Stimmberechtigten „ja“
  gesagt hat: dann `ja`. Dazwischen ordnet das Gesetz selbst die Kundmachung nicht an; Art 33 Abs 4 L-VG verlangt sie für Beschlüsse, die auf
  einer Volksabstimmung beruhen, sagt aber nicht, wann das der Fall ist. Das Modell gibt dort `offen`.
* **Fristen (§§ 6, 9, 21):** § 24 erklärt die §§ 88 bis 91 LTWO 1995 über Fristen für sinngemäß anwendbar. Der Tag des Ereignisses zählt nicht
  mit; ein Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag rückt auf den nächsten Werktag, der 24. Dezember zählt nicht dazu
  (`fristende`). Die Tage des Postenlaufes werden eingerechnet (§ 88 Abs 3 LTWO): Die Eingabe ist der Tag des Einlangens. Lesart: § 24
  erfasst auch die Entscheidungsfrist der Landesregierung (§ 6) und die Anfechtung (§ 21).
* **Frühjahr 2020:** Ob die Fristen dieses Gesetzes unter das COVID-19-Verwaltungsrechtliche Begleitgesetz oder die Regeln für den
  Verfassungsgerichtshof fielen, ist nicht entschieden: Lief eine Frist über den 22. März bis 30. April 2020, wird aus `nein` bis zum
  verlängerten Ende `offen`, `ja` bleibt.
* **Vier Monate (§ 8):** Lesart: Zwischen dem verschobenen und dem rechnerischen Ende ist offen, ob § 88 LTWO den Höchstabstand verlängert.
* **Anfechtung (§ 21):** `anfechtungFristUndUnterstuetzung` prüft nur Frist und Zahl der Unterstützer; die Form der Unterstützungserklärungen,
  den Bevollmächtigten und den Anfechtungsgrund setzt es voraus (Annahme).
* **Ruhetag (§ 7 Abs 2 lit a):** Für einen Tag, der nicht Sonntag ist, hängt die Zulässigkeit an einem öffentlichen Ruhetag. Das Modell
  nimmt den gesetzlichen Feiertag als Lesart und übergibt das Ergebnis als Eingabe (`ruhetagFeiertag`, ohne Voreinstellung).
* **Wahltag (§ 7 Abs 3):** Ob an dem Tag eine Wahl in einen allgemeinen Vertretungskörper stattfindet, ist eine Tatsache und Eingabe.
* **Anzahl der Unterschriften (§ 4 Abs 4):** Mehrere unabhängig voneinander eingebrachte Anträge werden zusammengezählt; die Eingabe ist
  die Summe der gültigen Unterschriften. Ob die Anträge unabhängig waren, prüft das Modell nicht.
* **Gültigkeit (§ 15 und § 16):** Die Kategorien sind Tatsachen der Stimmzettel. Mehrere Zettel in einem Kuvert (§ 15 Abs 3) und die
  Mehrfachfragen (§ 16 Abs 2) sind nicht modelliert.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur`, Rechtssätze und Entscheidungstexte): Norm ‚Burgenländisches Volksabstimmungsgesetz‘
bei Vfgh, Vwgh und Lvwg: null Treffer. Suchworte ‚Volksabstimmung Burgenland‘ bei Vfgh: ein Treffer, E3130/2022 (ECLI:AT:VFGH:2023:E3130.2022),
betrifft das Gemeindevolksrechtegesetz, nicht dieses Gesetz. Für die Modellierung bedeutet das: keine Rechtssätze zu den Fristen, zum Ergebnis oder
zur Anfechtung. Eine Abfrage beim Justiz entfällt (Volksabstimmung nach Landesrecht, keine Zivilsache).

## Befunde

* **Zwei Mehrheiten** (`kundmachungWortlaut`): Bei 10 Stimmberechtigten, 3 „ja“ und 2 „nein“ ist die Mehrheit der abgegebenen Stimmen mit
  „ja“ erreicht, aber nicht die der Stimmberechtigten (`spannung_beispiel`).
* **Gleichstand** verneint die Kundmachung (4 zu 4 bei 100 Stimmberechtigten, `gleichstand_nein`): Die Mehrheit der abgegebenen Stimmen fehlt.
* **Fristende an freien Tagen (§ 24):** Eine Anfechtung zur Kundmachung am 17. Dezember 2026 endet am 24. Dezember; ein Eingang am
  28. Dezember ist zu spät (`anfechtung_grenze`). Endet die Entscheidungsfrist an einem Sonntag, genügt der Montag
  (`entscheidung_sonntag`).

## Wortlautfragen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 22 nennt die Mehrheit der Stimmberechtigten, § 1 Abs 1 und Art 33 Abs 1 L-VG die Mehrheit der abgegebenen Stimmen (siehe Lesarten).

## Nicht modelliert

* § 1 Abs 2 (Ausnahmen: Katastrophen, bundesrechtliche Frist, überwiegend Abgabenrecht): nicht modelliert; das Modell behandelt jede Volksabstimmung als nicht ausgenommen (Annahme). Die Form der Unterstützungen (§ 5) und die Quoren des § 8 (halbe Mitglieder) und des § 9 (ein Drittel, 1.500) sind nicht modelliert.
* § 2 (Wahlbehörden nach der Landtagswahlordnung), § 2a (Datenschutz), §§ 3 und 5 (Einleitung, Antragslisten, nur Form), § 10 (Stimmberechtigte:
  Wahlrecht zum Landtag bis zum Tag der Abstimmung, Eingabe), § 11 (Stimmlisten; Abs 3: Auflage spätestens am 21. Tag, nicht modelliert) und § 12 Abs 2 bis 4 (nur § 12 Abs 1 Zeitpunkt modelliert),
  § 13 und § 14 (Abstimmungsverfahren, Form der Stimmzettel), § 14a (Kuverts), § 15 Abs 3 und § 16 Abs 2 (mehrere Zettel), § 17 bis § 20 (Ermittlung und
  Kundmachung), § 23 (Strafen: Verwaltungsübertretung, bis 220 Euro), §§ 89 bis 91 LTWO 1995 (über § 24; nur die Fristregel des § 88 ist modelliert), § 25 (Inkrafttreten).
* Die Verweise auf die Landtagswahlordnung 1995 (§§ 2, 11, 13, 17) sind nicht geprüft.
* § 9 Abs 2 verweist auf § 4 (sinngemäß): nicht gesondert modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 4, 6, 7 Abs 1 bis 3, 8, 9, 12, 15, 16, 21, 22, 24 Bgld VolksabstG, keine Rechtssätze | `spannung_beispiel`, `gleichstand_nein`, `entscheidung_grenze_bgld_abst`

namespace AustrianLawLean.BgldVolksabstG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (offenBis beruehrt2020 verlaengertAntrag verlaengertEntscheidung spaeter)

/-! ## Fristende -/

/-- § 24 mit § 88 Abs 1 LTWO 1995: Fällt das rechnerische Ende auf einen Samstag, Sonntag, Feiertag oder den Karfreitag, ist der nächste Werktag der letzte Tag;
der 24. Dezember zählt nicht dazu. Diese freien Tage sind dieselben wie in § 126 Abs 2 ZPO, daher die Regel `zpo126`. -/
def fristende (rechnerisch : AustrianLawLean.Grundlagen.Datum) : AustrianLawLean.Grundlagen.Datum :=
  if rechnerisch.jahr < 2000 then rechnerisch  -- die Tageszählung beginnt 2000; `binnen` gibt davor `offen`
  else AustrianLawLean.Grundlagen.Datum.ofTag (Regel.zpo126.verschiebe (argKalender .offen) true rechnerisch.toTag)

/-- Frühjahr 2020: ein `nein` für eine Frist, die am `ab` begann und über den 22. März bis 30. April 2020 lief, wird `offen`, solange
`tag` nicht nach dem spätesten verlängerten Ende liegt (`GrundverkehrFrist.offenBis`). `verlaengert` ist das nach § 2 Abs 1
COVID-19-VwBG verlängerte Ende; dazu kommt der Neubeginn am 1. Mai 2020 nach § 1 Abs 1. Vor dem Ereignis bleibt es `nein`. -/
def mitFruehjahr2020 (ab : AustrianLawLean.Grundlagen.Datum) (tage : Nat) (verlaengert tag : AustrianLawLean.Grundlagen.Datum)
    (w : Wertung) : Wertung :=
  let ende := AustrianLawLean.Grundlagen.Datum.plusTage ab tage
  if AustrianLawLean.Grundlagen.Datum.lt tag ab then w
  else offenBis w (beruehrt2020 ab ende)
    (AustrianLawLean.Grundlagen.GrundverkehrFrist.endeAvgOderArt5
      (spaeter verlaengert (AustrianLawLean.Grundlagen.Datum.plusTage ⟨2020, 5, 1⟩ tage))) tag

/-- Die Rechnung ohne das Frühjahr 2020: rechtzeitig zwischen dem Ereignis `ab` (einschließlich) und dem verschobenen Ende. -/
def binnenRechnerisch (ab : AustrianLawLean.Grundlagen.Datum) (tage : Nat) (tag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  Wertung.ofBool (AustrianLawLean.Grundlagen.Datum.le ab tag &&
    AustrianLawLean.Grundlagen.Datum.le tag (fristende (AustrianLawLean.Grundlagen.Datum.plusTage ab tage)))

/-- Frist für ein Anbringen: Rechtzeitig zwischen dem Ereignis und dem verschobenen Ende; im Frühjahr 2020 statt `nein` `offen`
bis zum verlängerten Ende. Für Ereignisse vor 2000 rechnet das Modell nicht (`offen`). -/
def binnen (ab : AustrianLawLean.Grundlagen.Datum) (tage : Nat) (tag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if ab.jahr < 2000 then .offen
  else mitFruehjahr2020 ab tage (verlaengertAntrag ab (AustrianLawLean.Grundlagen.Datum.plusTage ab tage)) tag (binnenRechnerisch ab tage tag)

/-- Wie `binnen` für eine Frist der Behörde (Entscheidung, Auflage): im Frühjahr 2020 nach § 2 Abs 1 Z 2 verlängert. -/
def binnenBehoerde (ab : AustrianLawLean.Grundlagen.Datum) (tage : Nat) (tag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if ab.jahr < 2000 then .offen
  else mitFruehjahr2020 ab tage (verlaengertEntscheidung ab (AustrianLawLean.Grundlagen.Datum.plusTage ab tage)) tag
    (binnenRechnerisch ab tage tag)

/-- § 4 Abs 1: mindestens 12 000 zum Landtag Wahlberechtigte (dieselbe Zahl wie in § 1 Abs 1). -/
def antragsSchwelle : Nat := 12000

/-- § 6 Abs 2: „Dem Antrag ist stattzugeben, wenn die nach §§ 4 und 5 geforderten Voraussetzungen erfüllt sind.“ Die Zahl der gültigen
    Unterschriften ist eine Eingabe; die Form (§ 4 Abs 2 und 3, § 5) ist `formRichtig` (ohne Voreinstellung). Unter der Schwelle ist die
    Entscheidung `nein`. -/
def antragStattzugeben (gueltigeUnterschriften : Nat) (formRichtig : Wertung) : Wertung :=
  if gueltigeUnterschriften < antragsSchwelle then .nein else formRichtig

/-- Ausgewiesen: Beispiel zu § 4 Abs 4, die Summe ist Eingabe. Unabhängige Anträge werden zusammengezählt (Lesart: die Anträge sind unabhängig). -/
theorem zusammenzaehlen_reicht : antragStattzugeben (7000 + 5000) .ja = .ja := by decide +kernel

/-- § 6 Abs 1 Satz 1: „innerhalb von vier Wochen“. Der Tag des Eingangs zählt nicht mit, die Frist endet am 28. Tag danach, verschoben nach
    `fristende`. Eine Entscheidung vor dem Eingang ist `nein`. -/
def entscheidungRechtzeitig (eingang entscheid : AustrianLawLean.Grundlagen.Datum) : Wertung := binnenBehoerde eingang 28 entscheid

/-- § 7 Abs 1: Die Landesregierung ordnet die Volksabstimmung innerhalb von zwei Wochen ab Rechtskraft der Entscheidung nach § 6
    Abs 2 durch Verordnung an (Fristende wie oben; im Frühjahr 2020 `offen` statt `nein`). -/
def anordnungRechtzeitig (rechtskraft verordnung : AustrianLawLean.Grundlagen.Datum) : Wertung := binnenBehoerde rechtskraft 14 verordnung

/-- § 7 Abs 1 (Fassung seit 23. Dezember 2021). -/
def anordnungRechtzeitigAb (stichtag rechtskraft verordnung : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  if AustrianLawLean.Grundlagen.Datum.le ⟨2021, 12, 23⟩ stichtag then some (anordnungRechtzeitig rechtskraft verordnung) else none

/-- § 7 Abs 1: Rechtskraft am 4. Jänner 2027, der 14. Tag ist Montag, der 18. Jänner. -/
theorem anordnung_grenze :
    anordnungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = .ja ∧ anordnungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = .nein := by
  decide +kernel

/-- Ein Tag ist als Abstimmungstag zulässig, wenn er ein Sonntag ist (§ 7 Abs 2 lit a). Ist er keiner, entscheidet der öffentliche Ruhetag
    (Lesart: gesetzlicher Feiertag), eine Eingabe. Zusätzlich darf an dem Tag keine Wahl in einen allgemeinen Vertretungskörper stattfinden
    (§ 7 Abs 3, Eingabe `wahltag`). -/
def abstimmungstagZulaessig (tag : AustrianLawLean.Grundlagen.Datum) (ruhetagFeiertag wahltag : Wertung) : Wertung :=
  Wertung.und (if tag.wochentag = 6 then .ja else ruhetagFeiertag) (Wertung.nicht wahltag)

/-- § 8: Zwischen Beharrungsbeschluss und Abstimmungstag liegen höchstens vier Monate (`Datum.plusMonate`, Lesart). Der Abstimmungstag liegt
    nach dem Beschluss; zwischen dem rechnerischen und dem verschobenen Ende ist das Ergebnis `offen`. -/
def beharrungFristEingehalten (beharrung abstimmung : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  let ende := AustrianLawLean.Grundlagen.Datum.plusMonate beharrung 4
  if !(AustrianLawLean.Grundlagen.Datum.lt beharrung abstimmung) then .nein
  else if AustrianLawLean.Grundlagen.Datum.le abstimmung ende then .ja
  else if AustrianLawLean.Grundlagen.Datum.le abstimmung (fristende ende) then .offen
  else .nein

/-- § 9 Abs 1: Anzeige innerhalb einer Woche nach der Beschlussfassung (Ende nach `fristende`, nie vor dem Beschluss). -/
def aufschubAngezeigtRechtzeitig (beschluss anzeige : AustrianLawLean.Grundlagen.Datum) : Wertung := binnen beschluss 7 anzeige

/-- § 9 Abs 1: frühestens acht Wochen nach dem Tag der Beschlussfassung (56 Tage danach). -/
def kundmachungFruehestens (beschluss : AustrianLawLean.Grundlagen.Datum) : AustrianLawLean.Grundlagen.Datum :=
  AustrianLawLean.Grundlagen.Datum.plusTage beschluss 56

/-- § 12 Abs 1: die Kundmachung am vierzehnten Tag vor dem Abstimmungstag, geprüft vorwärts: Kundmachung + 14 Tage = Abstimmungstag. -/
def kundmachungAmVierzehnTage (abstimmung kundmachung : AustrianLawLean.Grundlagen.Datum) : Bool :=
  decide (AustrianLawLean.Grundlagen.Datum.plusTage kundmachung 14 = abstimmung)

/-- § 15 Abs 2 und § 16 Abs 1 (gemeinsam): die Kategorien eines einzelnen Stimmzettels; `nichtamtlich` ist § 16 Abs 1 Z 1. `unklar` fasst § 16 Abs 1 Nr 2 und Nr 5 zusammen
    (nicht unzweideutig erkennbar). -/
inductive Stimmzettel where
  | ja
  | nein
  | beides
  | unbekennzeichnet
  | unklar
  | nichtamtlich
  deriving DecidableEq, Repr

/-- Gültig ist ein Stimmzettel nur, wenn er eindeutig mit „ja“ oder „nein“ beantwortet ist (§ 15 Abs 2 und § 16 Abs 1 Nr 4 und Nr 3). -/
def gueltig : Stimmzettel → Bool
  | .ja => true
  | .nein => true
  | _ => false

/-- § 1 Abs 1 (Mehrheit der abgegebenen Stimmen): mehr gültige „ja“ als „nein“. -/
def mehrheitDerAbgegebenen (ja nein : Nat) : Bool := nein < ja

/-- § 22 (Mehrheit der Stimmberechtigten): mehr als die Hälfte der Stimmberechtigten hat „ja“ gestimmt. -/
def mehrheitDerStimmberechtigten (stimmberechtigte ja : Nat) : Bool := stimmberechtigte < 2 * ja

/-- Die Kundmachung (§ 22 oder § 1 Abs 1). Beide Lesarten gehen gleich aus: `ja` bei Zustimmung nach beiden, `nein` bei Nichterreichen nach beiden.
    Gehen sie verschieden aus, ist das Ergebnis `offen`: der Wortlaut entscheidet die Frage nicht. Mehr Stimmen als Stimmberechtigte sind
    unmöglich und bekommen keine Antwort (`offen`). -/
def kundmachungWortlaut (stimmberechtigte ja nein : Nat) : Wertung :=
  if stimmberechtigte < ja + nein then .offen
  else match mehrheitDerAbgegebenen ja nein, mehrheitDerStimmberechtigten stimmberechtigte ja with
  | true, true => .ja
  | false, false => .nein
  | _, _ => .offen

/-- § 21 Satz 1: innerhalb einer Woche vom Tag der Kundmachung an (Ende nach `fristende`, nie vor der Kundmachung). -/
def anfechtungRechtzeitig (kundmachung eingang : AustrianLawLean.Grundlagen.Datum) : Wertung := binnen kundmachung 7 eingang

/-- § 21 Satz 2: mindestens 200 Stimmberechtigte unterstützen die Anfechtung (Zahl ist Eingabe). Geprüft sind nur Frist und Zahl. -/
def anfechtungFristUndUnterstuetzung (unterstuetzer : Nat) (rechtzeitig : Wertung) : Wertung :=
  Wertung.und rechtzeitig (Wertung.ofBool (decide (200 ≤ unterstuetzer)))

/-! ## Fassungsgrenzen: Stichtag des Verfahrens -/

/-- Die modellierte Fassung gilt für Verfahren ab dem Datum `fassung`. Vor diesem Datum gibt es keine Antwort (`none`). -/
def mitFassung {α : Type} (fassung stichtag : AustrianLawLean.Grundlagen.Datum) (x : α) : Option α :=
  if AustrianLawLean.Grundlagen.Datum.le fassung stichtag then some x else none

/-- § 4, § 6 Abs 2 (Fassung seit 27. Juli 2005). -/
def antragStattzugebenAb (stichtag : AustrianLawLean.Grundlagen.Datum) (gueltigeUnterschriften : Nat) (formRichtig : Wertung) :
    Option Wertung :=
  mitFassung ⟨2005, 7, 27⟩ stichtag (antragStattzugeben gueltigeUnterschriften formRichtig)

/-- § 6 Abs 1 (Fassung seit 27. Juli 2005). -/
def entscheidungRechtzeitigAb (stichtag eingang entscheid : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2005, 7, 27⟩ stichtag (entscheidungRechtzeitig eingang entscheid)

/-- § 7 Abs 2 lit a (Fassung seit 23. Dezember 2021). -/
def abstimmungstagZulaessigAb (stichtag tag : AustrianLawLean.Grundlagen.Datum) (ruhetagFeiertag wahltag : Wertung) : Option Wertung :=
  mitFassung ⟨2021, 12, 23⟩ stichtag (abstimmungstagZulaessig tag ruhetagFeiertag wahltag)

/-- § 1 Abs 1 und § 22 (Fassung seit 27. Juli 2005). -/
def kundmachungWortlautAb (stichtag : AustrianLawLean.Grundlagen.Datum) (stimmberechtigte ja nein : Nat) : Option Wertung :=
  mitFassung ⟨2005, 7, 27⟩ stichtag (kundmachungWortlaut stimmberechtigte ja nein)

/-- § 21 (Fassung seit 27. Juli 2005). -/
def anfechtungFristUndUnterstuetzungAb (stichtag kundmachung eingang : AustrianLawLean.Grundlagen.Datum) (unterstuetzer : Nat) : Option Wertung :=
  mitFassung ⟨2005, 7, 27⟩ stichtag (anfechtungFristUndUnterstuetzung unterstuetzer (anfechtungRechtzeitig kundmachung eingang))

/-- § 9 Abs 1 (Fassung seit 27. Juli 2005): Aufschub bei Anzeige. -/
def aufschubAngezeigtRechtzeitigAb (stichtag beschluss anzeige : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2005, 7, 27⟩ stichtag (aufschubAngezeigtRechtzeitig beschluss anzeige)

/-- Beispiele der Fassungsgrenze: ein Verfahren von 2004 hat noch keine Antwort; ab dem 27. Juli 2005 gilt die Regel. -/
theorem fassung_grenze_bgld_abst :
    antragStattzugebenAb ⟨2004, 12, 31⟩ 12000 .ja = none ∧ antragStattzugebenAb ⟨2005, 7, 27⟩ 12000 .ja = some .ja := by
  decide +kernel

/-! ## Beispiele und Sätze -/

/-- Ein Beispiel, das die Lesarten auseinanderzieht: 10 Stimmberechtigte, 3 „ja“, 2 „nein“. -/
theorem spannung_beispiel : kundmachungWortlaut 10 3 2 = .offen := by decide +kernel

/-- Eindeutig: 10 Stimmberechtigte, 6 „ja“, 2 „nein“ erfüllen beide Lesarten. -/
theorem eindeutig_ja : kundmachungWortlaut 10 6 2 = .ja := by decide +kernel

/-- Gleichstand (4 zu 4 unter 100 Stimmberechtigten) ist nach beiden Lesarten `nein`. -/
theorem gleichstand_nein : kundmachungWortlaut 100 4 4 = .nein := by decide +kernel

/-- Grenze der Unterschriften: 12 000 gültige reichen, 11 999 nicht. -/
theorem antrag_grenze_bgld_abst : antragStattzugeben 12000 .ja = .ja ∧ antragStattzugeben 11999 .ja = .nein := by decide +kernel

/-- Grenze der Anfechtung: 200 Unterstützer reichen, 199 nicht. -/
theorem anfechtung_unterstuetzung_grenze :
    anfechtungFristUndUnterstuetzung 200 .ja = .ja ∧ anfechtungFristUndUnterstuetzung 199 .ja = .nein := by decide +kernel

/-- Entscheidungsfrist (§ 6 Abs 1): Eingang am Montag 4. Jänner 2027, der 28. Tag ist der Montag 1. Februar 2027, der 29. ist zu spät. -/
theorem entscheidung_grenze_bgld_abst :
    entscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by
  decide +kernel

/-- Endet die Entscheidungsfrist am Sonntag 10. Jänner 2027, ist der Montag 11. Jänner noch rechtzeitig, der 12. nicht. -/
theorem entscheidung_sonntag :
    entscheidungRechtzeitig ⟨2026, 12, 13⟩ ⟨2027, 1, 11⟩ = .ja ∧ entscheidungRechtzeitig ⟨2026, 12, 13⟩ ⟨2027, 1, 12⟩ = .nein := by
  decide +kernel

/-- § 21: Zur Kundmachung am Donnerstag 17. Dezember 2026 endet die Woche am Donnerstag 24. Dezember; der 24. Dezember verschiebt nicht,
    der 28. ist zu spät. Zur Kundmachung am Samstag 19. Dezember endet sie am Samstag 26. und rückt auf Montag 28. Dezember. Ein Eingang vor
    der Kundmachung ist `nein`. -/
theorem anfechtung_grenze :
    anfechtungRechtzeitig ⟨2026, 12, 17⟩ ⟨2026, 12, 24⟩ = .ja ∧ anfechtungRechtzeitig ⟨2026, 12, 17⟩ ⟨2026, 12, 28⟩ = .nein ∧
    anfechtungRechtzeitig ⟨2026, 12, 19⟩ ⟨2026, 12, 28⟩ = .ja ∧ anfechtungRechtzeitig ⟨2026, 12, 19⟩ ⟨2026, 12, 29⟩ = .nein ∧
    anfechtungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = .nein := by
  decide +kernel

/-- Frühjahr 2020: Kundmachung am 16. März 2020, eine Woche später Ende: eine Anfechtung am 30. April ist `offen`, am 1. September
    `nein`; die Anzeige vom 15. März (vor dem Beschluss) bleibt `nein`. -/
theorem fruehjahr2020_beispiel :
    anfechtungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 4, 30⟩ = .offen ∧ anfechtungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 9, 1⟩ = .nein ∧
    aufschubAngezeigtRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 3, 15⟩ = .nein ∧ entscheidungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 4, 30⟩ = .offen := by
  decide +kernel

/-- § 8: Ein Abstimmungstag vor dem Beharrungsbeschluss ist keiner. -/
theorem beharrung_grenze :
    beharrungFristEingehalten ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧ beharrungFristEingehalten ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧
    beharrungFristEingehalten ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = .nein := by
  decide +kernel

/-- § 9 Abs 1: Eine Anzeige vor der Beschlussfassung ist keine. -/
theorem aufschub_grenze :
    aufschubAngezeigtRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = .nein ∧ aufschubAngezeigtRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = .ja ∧
    aufschubAngezeigtRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = .nein := by
  decide +kernel

/-- § 12 Abs 1: Beispiel: Abstimmungstag Sonntag 10. Jänner 2027, Kundmachung am 27. Dezember 2026. -/
theorem kundmachung_vierzehn_tage : kundmachungAmVierzehnTage ⟨2027, 1, 10⟩ ⟨2026, 12, 27⟩ = true ∧
    kundmachungAmVierzehnTage ⟨2027, 1, 10⟩ ⟨2026, 12, 28⟩ = false := by decide +kernel

/-- § 7 Abs 2 lit a: Ein Sonntag ist als Abstimmungstag zulässig, auch wenn der Ruhetag offen ist. -/
theorem sonntag_zulaessig : abstimmungstagZulaessig ⟨2027, 1, 10⟩ .offen .nein = .ja := by decide +kernel

/-- § 7 Abs 3: Eine Wahl am Sonntag schließt den Abstimmungstag aus. -/
theorem wahltag_ausgeschlossen_bgld_abst : abstimmungstagZulaessig ⟨2027, 1, 10⟩ .ja .ja = .nein := by decide +kernel

/-- § 15 Abs 2: eindeutig beantwortete Zettel sind gültig, die übrigen nicht. -/
theorem gueltig_grenze_bgld_abst : gueltig .ja = true ∧ gueltig .beides = false := by decide +kernel

/-- Ränder: am Tag des Ereignisses rechtzeitig, vor 2000 `offen`; § 7 Abs 1 ab dem 23. Dezember 2021; im Frühjahr 2020 reicht das
    `offen` bei der Anfechtung bis 8. Mai, bei der Entscheidung bis 22. Juni 2020 (40 Tage und Verlängerung um 28 Tage). -/
theorem frist_raender_bgld_abst :
    anfechtungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ = .ja ∧ anfechtungRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 5⟩ = .offen ∧
    anfechtungRechtzeitig ⟨2000, 1, 3⟩ ⟨2000, 1, 4⟩ = .ja ∧ entscheidungRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 5⟩ = .offen ∧
    entscheidungRechtzeitig ⟨2000, 1, 3⟩ ⟨2000, 1, 3⟩ = .ja ∧
    anordnungRechtzeitigAb ⟨2021, 12, 22⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = none ∧
    anordnungRechtzeitigAb ⟨2021, 12, 23⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    anfechtungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 5, 8⟩ = .offen ∧ anfechtungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 5, 9⟩ = .nein ∧
    entscheidungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 6, 22⟩ = .offen ∧ entscheidungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 6, 23⟩ = .nein ∧
    anordnungRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 19⟩ = .ja ∧ anordnungRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ = .nein ∧
    entscheidungRechtzeitig ⟨2020, 4, 15⟩ ⟨2020, 6, 8⟩ = .offen ∧ anordnungRechtzeitig ⟨2020, 4, 24⟩ ⟨2020, 5, 20⟩ = .offen := by
  decide +kernel

end AustrianLawLean.BgldVolksabstG
