import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Volksabstimmungsgesetz: Antrag, Anordnung, Stimmzettel, Ergebnis und Anfechtung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Volksabstimmungsgesetz (Landesgesetz vom 4. Oktober 1982, Gesetzesnummer 10000148), Gesamtfassung
in Kraft am 29. Dezember 2026, abgerufen am 28. Dezember 2026, CC BY 4.0. Fassung je Bestimmung: § 1 `LBG40005536`, § 4 `LBG40005539`,
§ 6 `LBG40005541`, § 7 `LBG40024219`, § 8 `LBG12002570`, § 9 `LBG40005542`, § 10 `LBG40024220`, § 12 `LBG40005545`, § 15 `LBG40005548`,
§ 16 `LBG40005549`, § 21 `LBG40005551`, § 22 `LBG40005552`.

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

## Geltungsbeginn

Modelliert ist die Fassung vom 29. Dezember 2026. Seit 27. Juli 2005 gelten § 1, § 4, § 6, § 9, § 12, § 15, § 16, § 21 und § 22 in dieser
Form (RIS „ab“); § 7 seit 23. Dezember 2021 (davor die Fassung von 1982, nicht verglichen); § 8 unverändert seit 4. Oktober 1982. Frühere
Fassungen sind nicht verglichen. Die Funktionen gelten für heutige Abstimmungen; für Abstimmungen vor diesen Daten sagen sie nichts.

## Lesarten

* **Ergebnis (§ 1 Abs 1 gegen § 22):** Gezählt werden gültige „ja“ und „nein“; ob ungültige Stimmen zu den „abgegebenen“ gehören, ist offen. § 1 Abs 1 verlangt die „Mehrheit der abgegebenen Stimmen“, § 22 die „Mehrheit der Stimmberechtigten“
  mit „ja“. Beide Sätze stehen im selben Gesetz und sind nicht gleich. Das Modell führt beide Lesarten getrennt
  (`mehrheitDerAbgegebenen`, `mehrheitDerStimmberechtigten`); `kundmachungWortlaut` gibt `offen`, wo sie verschieden ausgehen. Der Wortlaut
  entscheidet nicht, welche gilt. Keine Rechtsprechung gefunden (siehe Rechtsprechung).
* **Fristen (§§ 6, 7, 21):** Der Tag des Ereignisses wird nicht mitgezählt (`Datum.plusTage` um die Zahl der Tage). Das Ende einer
  Behördenfrist wird nur über `rechtzeitigMitOderOhneVerschiebung` geprüft, also mit offener Lesart, ob ein Fristende auf einen freien Tag
  rückt (§ 33 Abs 2 AVG oder keine Verschiebung): ein Höchstfrist-Satz fällt dort nicht still zusammen.
* **Ruhetag (§ 7 Abs 2 lit a):** Für einen Tag, der nicht Sonntag ist, hängt die Zulässigkeit an einem öffentlichen Ruhetag. Das Modell
  nimmt den gesetzlichen Feiertag als Lesart und übergibt das Ergebnis als Eingabe (`ruhetagFeiertag`, ohne Voreinstellung).
* **Wahltag (§ 7 Abs 3):** Ob an dem Tag eine Wahl in einen allgemeinen Vertretungskörper stattfindet, ist eine Tatsache und Eingabe.
* **Anzahl der Unterschriften (§ 4 Abs 4):** Mehrere unabhängig voneinander eingebrachte Anträge werden zusammengezählt; das Modell
  addiert die gültigen Unterschriften und sagt nichts darüber, ob die Anträge unabhängig waren (Eingabe).
* **Gültigkeit (§ 15 und § 16):** Die Kategorien sind Tatsachen der Stimmzettel. Mehrere Zettel in einem Kuvert (§ 15 Abs 3) und die
  Mehrfachfragen (§ 16 Abs 2) sind nicht modelliert.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur`, Rechtssätze und Entscheidungstexte): Norm ‚Burgenländisches Volksabstimmungsgesetz‘
bei Vfgh, Vwgh und Lvwg: null Treffer. Suchworte ‚Volksabstimmung Burgenland‘ bei Vfgh: ein Treffer, E3130/2022 (ECLI:AT:VFGH:2023:E3130.2022),
betrifft das Gemeindevolksrechtegesetz, nicht dieses Gesetz. Für die Modellierung bedeutet das: keine Rechtssätze zu den Fristen, zum Ergebnis oder
zur Anfechtung. Eine Abfrage beim Justiz entfällt (Volksabstimmung nach Landesrecht, keine Zivilsache).

## Befunde

* **Zwei Mehrheiten im selben Gesetz** (`kundmachungWortlaut`): Bei 10 Stimmberechtigten, 3 „ja“ und 2 „nein“ ist die Mehrheit der
  abgegebenen Stimmen mit „ja“ erreicht, aber nicht die der Stimmberechtigten (`spannung_beispiel`). Der Wortlaut sagt nicht, welche Regel
  die Kundmachung nach § 22 bestimmt. Das ist eine Wortlautfrage ohne eigenen Rechtssatz.
* **Gleichstand** verneint die Kundmachung im geprüften Fall 4 zu 4 bei 100 Stimmberechtigten (`gleichstand_nein`).
* **Frist der Anfechtung (§ 21):** Die eine Woche nach dem Kundmachungstag endet am 7. Tag danach; ein Fristende auf einen freien Tag hat eine
  Grenze an Montag und Dienstag (`anfechtung_grenze_verschiebung`); ein Endtag auf einem freien Tag ist nicht geprüft.
* **Entscheidung innerhalb von vier Wochen (§ 6):** Der 28. Tag nach dem Eingang ist die letzte Frist (`entscheidung_grenze`), und ein
  Sonntag als Fristende ist offen, wenn die Verschiebung gilt (`entscheidung_sonntag_offen`).

## Nicht modelliert

* § 1 Abs 2 (Ausnahmen: Katastrophen, bundesrechtliche Frist, überwiegend Abgabenrecht): nicht modelliert; das Modell behandelt jede Volksabstimmung als nicht ausgenommen (Annahme). Die Form der Unterstützungen (§ 5) und die Quoren des § 8 (halbe Mitglieder) und des § 9 (ein Drittel, 1.500) haben keinen eigenen Grenzsatz.
* § 2 (Wahlbehörden nach der Landtagswahlordnung), § 2a (Datenschutz), §§ 3 und 5 (Einleitung, Antragslisten, nur Form), § 10 (Stimmberechtigte:
  Wahlrecht zum Landtag bis zum Tag der Abstimmung, Eingabe), § 11 und § 12 (Stimmlisten und Auflage: nur Zeitpunkte, ohne eigene Rechtsfolge),
  § 13 und § 14 (Abstimmungsverfahren, Form der Stimmzettel), § 14a (Kuverts), § 15 Abs 3 und § 16 (mehrere Zettel), § 17 bis § 20 (Ermittlung und
  Kundmachung), § 23 (Strafen: Verwaltungsübertretung, bis 220 Euro), § 24 (verweist auf §§ 88 bis 91 LTWO 1995), § 25 (Inkrafttreten).
* Die Verweise auf die Landtagswahlordnung 1995 (§§ 2, 11, 13, 17, 24) sind nicht geprüft.
* § 9 Abs 2 verweist auf § 4 (sinngemäß): nicht gesondert modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 4, 6, 7, 8, 9, 15, 21, 22 Bgld VolksabstG, keine Rechtssätze | `spannung_beispiel`, `gleichstand_nein`, `entscheidung_grenze`

namespace AustrianLawLean.BgldVolksabstG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 4 Abs 1: mindestens 12 000 zum Landtag Wahlberechtigte (auch § 1 Abs 1 und § 9 Abs 1 nennen diese Zahl für den Landtagsbeschluss). -/
def antragsSchwelle : Nat := 12000

/-- § 6 Abs 2: „Dem Antrag ist stattzugeben, wenn die nach §§ 4 und 5 geforderten Voraussetzungen erfüllt sind.“ Die Zahl der gültigen
    Unterschriften ist eine Eingabe; die Form (§ 4 Abs 2 und 3, § 5) ist `formRichtig` (ohne Voreinstellung). Unter der Schwelle ist die
    Entscheidung `nein`. -/
def antragStattzugeben (gueltigeUnterschriften : Nat) (formRichtig : Wertung) : Wertung :=
  if gueltigeUnterschriften < antragsSchwelle then .nein else formRichtig

/-- § 4 Abs 4: unabhängige Anträge werden zusammengezählt (Lesart: die Anträge sind unabhängig). -/
theorem zusammenzaehlen_reicht : antragStattzugeben (7000 + 5000) .ja = .ja := by decide +kernel

/-- § 6 Abs 1 Satz 1: „innerhalb von vier Wochen“. Lesart: Der Tag des Eingangs zählt nicht mit, die Frist endet am 28. Tag danach. Die Verschiebung
    eines Fristendes auf den nächsten Werktag ist offen (`rechtzeitigMitOderOhneVerschiebung`). -/
def entscheidungRechtzeitig (eingang entscheid : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (AustrianLawLean.Grundlagen.Datum.plusTage eingang 28) entscheid

/-- Ein Tag ist als Abstimmungstag zulässig, wenn er ein Sonntag ist (§ 7 Abs 2 lit a). Ist er keiner, entscheidet der öffentliche Ruhetag
    (Lesart: gesetzlicher Feiertag), eine Eingabe. Zusätzlich darf an dem Tag keine Wahl in einen allgemeinen Vertretungskörper stattfinden
    (§ 7 Abs 3, Eingabe `wahltag`). -/
def abstimmungstagZulaessig (tag : AustrianLawLean.Grundlagen.Datum) (ruhetagFeiertag wahltag : Wertung) : Wertung :=
  Wertung.und (if tag.wochentag = 6 then .ja else ruhetagFeiertag) (Wertung.nicht wahltag)

/-- § 8: Die Frist zwischen dem Beharrungsbeschluss und dem Abstimmungstag beträgt höchstens vier Monate (Monatsrechnung nach
    `Datum.plusMonate`, Lesart). -/
def beharrungFristEingehalten (beharrung abstimmung : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  Wertung.ofBool (AustrianLawLean.Grundlagen.Datum.le abstimmung (AustrianLawLean.Grundlagen.Datum.plusMonate beharrung 4))

/-- § 9 Abs 1: Die Anzeige erfolgt innerhalb einer Woche nach der Beschlussfassung (Lesart: der siebte Tag danach zählt mit). -/
def aufschubAngezeigtRechtzeitig (beschluss anzeige : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (AustrianLawLean.Grundlagen.Datum.plusTage beschluss 7) anzeige

/-- § 9 Abs 1: frühestens acht Wochen nach dem Tag der Beschlussfassung (56 Tage danach). -/
def kundmachungFruehestens (beschluss : AustrianLawLean.Grundlagen.Datum) : AustrianLawLean.Grundlagen.Datum :=
  AustrianLawLean.Grundlagen.Datum.plusTage beschluss 56

/-- § 12 Abs 1: die Kundmachung am vierzehnten Tag vor dem Abstimmungstag, geprüft vorwärts: Kundmachung + 14 Tage = Abstimmungstag. -/
def kundmachungAmVierzehnTage (abstimmung kundmachung : AustrianLawLean.Grundlagen.Datum) : Bool :=
  decide (AustrianLawLean.Grundlagen.Datum.plusTage kundmachung 14 = abstimmung)

/-- § 15 Abs 2 und § 16 Abs 1 (gemeinsam): die Kategorien eines einzelnen Stimmzettels. `unklar` fasst § 16 Abs 1 Nr 2 und Nr 5 zusammen
    (nicht unzweideutig erkennbar). -/
inductive Stimmzettel where
  | ja
  | nein
  | beides
  | unbekennzeichnet
  | unklar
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
    Gehen sie verschieden aus, ist das Ergebnis `offen`: der Wortlaut entscheidet die Frage nicht. -/
def kundmachungWortlaut (stimmberechtigte ja nein : Nat) : Wertung :=
  match mehrheitDerAbgegebenen ja nein, mehrheitDerStimmberechtigten stimmberechtigte ja with
  | true, true => .ja
  | false, false => .nein
  | _, _ => .offen

/-- § 21 Satz 1: innerhalb einer Woche vom Tag der Kundmachung an (Lesart: das Ende ist der siebte Tag danach, Verschiebung offen). -/
def anfechtungRechtzeitig (kundmachung eingang : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (AustrianLawLean.Grundlagen.Datum.plusTage kundmachung 7) eingang

/-- § 21 Satz 2: mindestens 200 Stimmberechtigte unterstützen die Anfechtung (Zahl ist Eingabe). Die Anfechtung ist zulässig, wenn beides erfüllt ist. -/
def anfechtungZulaessig (unterstuetzer : Nat) (rechtzeitig : Wertung) : Wertung :=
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
def anfechtungZulaessigAb (stichtag kundmachung eingang : AustrianLawLean.Grundlagen.Datum) (unterstuetzer : Nat) : Option Wertung :=
  mitFassung ⟨2005, 7, 27⟩ stichtag (anfechtungZulaessig unterstuetzer (anfechtungRechtzeitig kundmachung eingang))

/-- § 9 Abs 1 (Fassung seit 27. Juli 2005): Aufschub bei Anzeige. -/
def aufschubAngezeigtRechtzeitigAb (stichtag beschluss anzeige : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2005, 7, 27⟩ stichtag (aufschubAngezeigtRechtzeitig beschluss anzeige)

/-- Beispiele der Fassungsgrenze: ein Verfahren von 2004 hat noch keine Antwort; ab dem 27. Juli 2005 gilt die Regel. -/
theorem fassung_grenze :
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
theorem antrag_grenze : antragStattzugeben 12000 .ja = .ja ∧ antragStattzugeben 11999 .ja = .nein := by decide +kernel

/-- Grenze der Anfechtung: 200 Unterstützer reichen, 199 nicht. -/
theorem anfechtung_unterstuetzung_grenze :
    anfechtungZulaessig 200 .ja = .ja ∧ anfechtungZulaessig 199 .ja = .nein := by decide +kernel

/-- Entscheidungsfrist (§ 6 Abs 1): Eingang am Montag 4. Jänner 2027, der 28. Tag ist der Montag 1. Februar 2027, der 29. ist zu spät. -/
theorem entscheidung_grenze :
    entscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by
  decide +kernel

/-- Fällt das Ende der Entscheidungsfrist auf einen Sonntag (10. Jänner 2027), ist der Montag 11. Jänner offen: nach der Verschiebung
    des § 33 Abs 2 AVG rechtzeitig, ohne Verschiebung nicht. -/
theorem entscheidung_sonntag_offen :
    entscheidungRechtzeitig ⟨2026, 12, 13⟩ ⟨2027, 1, 11⟩ = .offen := by decide +kernel

/-- Die Anfechtungsfrist (§ 21): Kundmachung am 4. Jänner 2027, das Ende ist der 11. Jänner 2027, der 12. Jänner zu spät. -/
theorem anfechtung_grenze_verschiebung :
    anfechtungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = .ja ∧ anfechtungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = .nein := by
  decide +kernel

/-- § 12 Abs 1: Beispiel: Abstimmungstag Sonntag 10. Jänner 2027, Kundmachung am 27. Dezember 2026. -/
theorem kundmachung_vierzehn_tage : kundmachungAmVierzehnTage ⟨2027, 1, 10⟩ ⟨2026, 12, 27⟩ = true := by decide +kernel

/-- § 7 Abs 2 lit a: Ein Sonntag ist als Abstimmungstag zulässig, auch wenn der Ruhetag offen ist. -/
theorem sonntag_zulaessig : abstimmungstagZulaessig ⟨2027, 1, 10⟩ .offen .nein = .ja := by decide +kernel

/-- § 7 Abs 3: Eine Wahl am Sonntag schließt den Abstimmungstag aus. -/
theorem wahltag_ausgeschlossen : abstimmungstagZulaessig ⟨2027, 1, 10⟩ .ja .ja = .nein := by decide +kernel

/-- § 15 Abs 2: eindeutig beantwortete Zettel sind gültig, die übrigen nicht. -/
theorem gueltig_grenze : gueltig .ja = true ∧ gueltig .beides = false := by decide +kernel

end AustrianLawLean.BgldVolksabstG
