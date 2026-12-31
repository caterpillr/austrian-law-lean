import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburg: Kinder- und Jugendhilfe-Wohnformen-Verordnung, Gesetzesnummer 20000048

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung in Kraft am 31. Dezember 2026 (Gesetzesnummer 20000048, Quelle: Rechtsinformationssystem
des Bundes, CC BY 4.0). Dokumentnummern der geprüften Fassung: Fassung: § 1 (`LSB40027068`), § 4 (`LSB40029399`),
§ 6 (`LSB40020426`), § 7 (`LSB40017800`), § 10 (`LSB40027072`), § 17 (`LSB40024211`), § 20 (`LSB40024215`),
§ 21 (`LSB40024213`).

Ergänzend gelesen (nur für die Fassungsdaten): § 22 in der Fassung seit 4. Juli 2025.

Rechtsprechung: die Titelsuche im RIS (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz. Eine Abfrage je Paragraph ist nicht
erfolgt; das ist offen.

Wortlaut (Auszug): § 4 Abs 3 lit a „acht Betreuungsplätze zu bewilligen“; § 6 Abs 2 „30 m² Wohnnutzfläche nicht über- und
20 m² Wohnnutzfläche nicht unterschritten werden“; § 10 Abs 2 „täglich fünf Stunden in Wohneinrichtungen für Kinder“.

## Geltungsbeginn

Die Funktionen rechnen für den Stichtag, nur für Fassungen, die das Modell kennt. Davor antworten sie `none` oder `offen`:
§ 4 Abs 3 (seit 1. August 2020, § 22 Abs 5), § 6 Abs 2 (seit 1. Jänner 2018), § 7 Abs 2 (Fassung seit 26. November 2015; die frühere ist nicht gelesen),
§ 10 Abs 2 (seit 1. April 2023, § 22 Abs 6, für Abgeltungen ab dem Kalenderjahr 2023), § 17 Abs 2 und § 20 Abs 2
(vor dem 1. August 2020 `none`, weil die früheren Fassungen nicht gelesen sind). § 21 Abs 1 gilt von dem Monat an, der auf die Kundmachung folgt (Eingabe).

## Lesarten (ausdrücklich)

* **Ausnahmen bei den Plätzen (§ 4 Abs 3):** acht (lit a) und sechs (lit d) Plätze sind feste Zahlen „zu bewilligen“;
  genau diese Zahl ist `ja`, eine größere Zahl ist nicht geregelt (`offen`). Unterschritten werden darf nach lit a
  in ländlichen Gebieten mit Bedarf (Wertung `laendlich`) oder bei geringfügigen, vorübergehenden Abweichungen unter
  Bedachtnahme auf die Auslastung (Wertung `geringfuegig`); nach lit d nur im Einzelfall mit dem Kostenvergleich
  (`einzelfall`). Die Wertung `ja` ist die Befugnis, `offen` bleibt `offen`.
* **Wohnnutzfläche über 30 m² (§ 6 Abs 2):** die größere Fläche „darf nur bewilligt werden, wenn“ der Wohnungsaufwand
  nach § 13 nicht überschritten wird. § 13 ist nicht gerechnet; darüber antwortet das Modell `offen`.
* **Auslastung (§ 7 Abs 2):** die Prozentzahl ist die Auslastung, mit der kalkuliert wird („in folgendem Ausmaß“).
  Genau diese Zahl ist `ja`; eine höhere Annahme ist nicht geregelt (`offen`); eine niedrigere ist `nein`, bei der
  Kriseneinrichtung nach dem Schlussteil nur mit der Wertung `krisenNoetig`.
* **Abgabe am 30. Juni (§ 17 Abs 2):** ein Eingang bis zum 30. Juni ist rechtzeitig. Fällt der 30. Juni auf ein
  Wochenende, ist ein Eingang bis zum nächsten Werktag `offen` (Art 5 EuFrÜb gilt für Fristen, vor deren Ablauf eine
  Handlung vorzunehmen ist; ob er diese Frist erfasst, ist nicht entschieden); danach `nein`. Gerechnet mit
  `Grundlagen.Fristende`.
* **Jahrestag bei § 20 Abs 2:** „zumindest alle fünf Jahre“ ist am Jahrestag der letzten Evaluierung fällig (Lesart).
* **Vollzeitanteil (§ 10 Abs 1):** die Jahresarbeitszeit von 1 560 Stunden ist der Nenner; ein Ergebnis, das nicht
  ganz ist, bleibt `none`, weil der Text nichts zur Rundung sagt.

## Inhalt

Modelliert: § 1 Abs 1 (vier Wohnformen), § 4 Abs 3 (Platzzahlen, Obergrenze für Intensiv-Plätze, Ausnahmen), § 6 Abs 2 (Wohnnutzfläche), § 7 Abs 2 (Auslastung), § 10 Abs 1 und 2 (Arbeitszeit,
Beidienst, Nachtstunden), § 17 Abs 2 (Abgabe bis 30. Juni), § 20 Abs 2 (Evaluierung), § 21 Abs 1 (Inkrafttreten).

## Nicht modelliert

* @nicht-modelliert 20000048/p6@LSB40020426/abs1: Lage der Einrichtung (Wertung)
* @nicht-modelliert 20000048/p6@LSB40020426/abs3: Ausstattung der Räume (Wertung)
* @nicht-modelliert 20000048/p6@LSB40020426/abs4: Größe von Küche, Gemeinschafts- und Sanitärräumen (Wertung)
* @nicht-modelliert 20000048/p6@LSB40020426/abs5: Räume für das Personal (Wertung)
* @nicht-modelliert 20000048/p10@LSB40027072/abs3: Stunden für Teamarbeit, Bedarfsrechnung nicht gerechnet
* @nicht-modelliert 20000048/p10@LSB40027072/abs4: Obergrenze des Arbeitszeitbedarfs, hängt an nicht gerechneten Teilen
* @nicht-modelliert 20000048/p10@LSB40027072/abs5: Verschiebungen innerhalb des Bedarfs, nicht gerechnet
* @nicht-modelliert 20000048/p10@LSB40027072/abs6: Bemessung für ambulant betreutes Wohnen, nicht gerechnet
* @nicht-modelliert 20000048/p10@LSB40027072/abs7: zusätzliche Betreuungsstunden, nicht gerechnet

* @nicht-modelliert 20000048/p4/abs1: Inhalt der pädagogischen Konzeption (Wertung)
* @nicht-modelliert 20000048/p4/abs2: Gestaltung und Erziehungsziele (Wertung)
* @nicht-modelliert 20000048/p4/abs4: zusätzliche Betreuungsstunden im Einzelfall (Wertung)
* @nicht-modelliert 20000048/p4/abs5: Zählregel für Elternteil mit Kind ohne Rechnung
* @nicht-modelliert 20000048/p4/abs6: eine Wohneinrichtung je Gebäude mit Ausnahme (Wertung)
* @nicht-modelliert 20000048/p7/abs1: wirtschaftliche Lage (Wertung)
* @nicht-modelliert 20000048/p7/abs3: Bindung von Mehreinnahmen
* @nicht-modelliert 20000048/p7/abs4: Vereinbarung je Kalenderjahr
* @nicht-modelliert 20000048/p20/abs1: Qualitätssicherung nach Vorgaben der Landesregierung
* @nicht-modelliert 20000048/p21/abs2: Übergang für Bestandspersonal, abgelaufen
* @nicht-modelliert 20000048/p21/abs3: Übergang für Bestandseinrichtungen und Tagsätze von 2000

* @nicht-modelliert 20000048/p17/abs1: Rechnungslegung wie Kapitalgesellschaften (Buchführungspflicht)
* @nicht-modelliert 20000048/p17/abs3: Kennzahlen, Berichtsinhalt ohne Rechnung
* @nicht-modelliert 20000048/p17/abs4: Kosten der Bilanzierung
* @nicht-modelliert 20000048/p17/abs5: Guthaben aus Überschüssen, keine Frist in Tagen

* § 1 Abs 2: Kinderdörfer, Sonderwohnformen für minderjährige Fremde, Mutter-Kind- und Säuglingseinrichtungen und weitere sind
  ausgenommen; die Funktionen setzen eine erfasste Einrichtung voraus.
* § 2 (Bewilligungserfordernis, wesentliche Änderungen) und § 3 (Planung der Landesregierung, Bedarf): Verfahren und Wertung.
* § 4 Abs 2 (Gestaltung, Durchschnittsstandard), Abs 4 (zusätzliche Betreuungsstunden in Krisen- und Intensiv-Einrichtungen),
  Abs 5 (minderjähriger Elternteil mit Kind zählt als eineinhalb Minderjährige; eine Zählregel ohne Rechnung), Abs 6 (eine Wohneinrichtung je Gebäude): Wertung oder Zahl ohne Berechnung.
* § 5 (Personal und Fachkräfte; § 5 Abs 3 bis 5 entfallen), § 6 Abs 1, 3 bis 5 (Lage, Ausstattung, Räume).
* § 7 Abs 1, 3 bis 4 (wirtschaftliche Lage, Bindung von Mehreinnahmen, Vereinbarung je Kalenderjahr).
* § 8 bis § 15 (Kostenabgeltung, Tagsätze, Kalkulationsbestandteile, Personalkosten, Entlohnungsschema, Richtsatz,
  zentrale Verwaltungskosten, Wohnungsaufwand): Tarife und Berechnungen mit Beträgen, die aus dem Landesgesetz und dem
  kundgemachten Richtsatz kommen; der Richtsatz ist im Text nicht genannt und wird nicht eingesetzt.
* § 10 Abs 3 bis 7 (22 Stunden wöchentlich für Teamarbeit, Obergrenze für Verschiebungen, Zusatzstunden): Bedarfsrechnung
  ohne Frist, die das Modell rechnet; außer Abs 1 und 2 sind die Stunden nicht gerechnet.
* § 16 (Betriebsvorschriften), § 18 (zweckwidrige Mittel), § 19 (Meldepflichten, „unverzüglich“: keine Frist in Tagen).
* § 21 Abs 2 und 3 (Übergang für Einrichtungen von 2003 und 2005): die Fristen sind abgelaufen.
* § 22 Abs 1 bis 7 außer den genannten Fassungsdaten (Geltungsbeginn der früheren Fassungen).

Keine Rechtsauskunft. Die Funktionen rechnen nach den Eingaben; wo der Text nichts sagt oder eine Eingabe fehlt,
antworten sie `none` oder `offen`, nie `nein`.
-/
-- Modultabelle: §§ 1, 4, 6, 7, 10, 17, 20 und 21 Salzburg Wohnformen-Verordnung | `intensivAnteil_weniger_genuegt`, `abgabeRechtzeitig`

namespace AustrianLawLean.SbgKJHWV

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Fassung seit 1. Jänner 2018 (§ 6 Abs 2, § 22 Abs 4). -/
def fassung2018Ab (stichtag : Datum) : Bool := Datum.le ⟨2018, 1, 1⟩ stichtag

/-- Fassung seit 26. November 2015 (§ 7 Abs 2, Dokumentnummer `LSB40017800`). -/
def fassung2015Ab (stichtag : Datum) : Bool := Datum.le ⟨2015, 11, 26⟩ stichtag

/-- Fassung seit 1. August 2020 (§ 4 Abs 3, § 17 Abs 2, § 20 Abs 2, § 22 Abs 5). -/
def fassung2020Ab (stichtag : Datum) : Bool := Datum.le ⟨2020, 8, 1⟩ stichtag

/-- Fassung seit 1. April 2023 (§ 10 Abs 2 und 3, § 22 Abs 6). -/
def fassung2023Ab (stichtag : Datum) : Bool := Datum.le ⟨2023, 4, 1⟩ stichtag

/-- Formen sozialpädagogischer Einrichtungen nach § 1 Abs 1 lit a bis d. -/
inductive Form where
  | wohngemeinschaft
  | ambulantBetreut
  | kriseneinrichtung
  | intensivBetreut
  deriving DecidableEq, Repr

/-- Einrichtungsart für die Zeiten des § 10 Abs 2: Kinder, Jugendliche und junge Erwachsene, Krisen- und Intensiv-Einrichtungen. -/
inductive Einrichtungsart where
  | kinder
  | jugendliche
  | krisenOderIntensiv
  deriving DecidableEq, Repr

/-- § 4 Abs 3 lit a: je betreuter Wohngemeinschaft für Kinder und Jugendliche „sind acht Betreuungsplätze zu bewilligen“.
    Genau acht `ja`, mehr `offen` (nicht geregelt). Weniger nur bei `laendlich` (ländliches Gebiet mit örtlichem und
    fachlichem Bedarf) oder `geringfuegig` (geringfügige, vorübergehende Abweichung): eines `ja` ergibt `ja`, beide
    `nein` ergeben `nein`, sonst `offen`. Vor dem 1. August 2020 `none`.

@key 20000048/p4/abs3 -/
def plaetzeWohngemeinschaft (stichtag : Datum) (plaetze : Nat) (laendlich geringfuegig : Wertung) : Option Wertung :=
  if fassung2020Ab stichtag = false then none
  else if plaetze = 8 then some .ja
  else if 8 < plaetze then some .offen
  else some (Wertung.oder laendlich geringfuegig)

/-- § 4 Abs 3 lit b: ambulant betreutes Wohnen für Jugendliche, „höchstens zwei Betreuungsplätze je Wohneinheit zulässig“.
    Eine Grenze: zwei ja, drei nein. -/
def plaetzeAmbulant (stichtag : Datum) (jeWohneinheit : Nat) : Option Bool :=
  if fassung2020Ab stichtag = false then none
  else some (decide (jeWohneinheit ≤ 2))

/-- § 4 Abs 3 lit c: Kriseneinrichtung mit mindestens vier Plätzen; darunter nur bei angegliederter Einrichtung
    (Wertung `angegliedert`). Vor dem 1. August 2020 `none`. -/
def plaetzeKrise (stichtag : Datum) (plaetze : Nat) (angegliedert : Wertung) : Option Wertung :=
  if fassung2020Ab stichtag = false then none
  else if 4 ≤ plaetze then some .ja
  else some angegliedert

/-- § 4 Abs 3 lit d: intensiv betreutes Wohnen, „sind sechs Betreuungsplätze zu bewilligen“: genau sechs `ja`, mehr
    `offen`; kleiner nur im Einzelfall (Wertung `einzelfall`, Kostenvergleich mit anderen Betreuungsformen).
    Vor dem 1. August 2020 `none`. -/
def plaetzeIntensiv (stichtag : Datum) (plaetze : Nat) (einzelfall : Wertung) : Option Wertung :=
  if fassung2020Ab stichtag = false then none
  else if plaetze = 6 then some .ja
  else if 6 < plaetze then some .offen
  else some einzelfall

/-- § 4 Abs 3 lit d, zweiter Satz: die Plätze in intensiv betreutem Wohnen dürfen „5 % aller Plätze in sozialpädagogischen
    Einrichtungen nicht übersteigen“. Eine Grenze: genau 5 % ist zulässig. Beide Zahlen in Plätzen. -/
def intensivAnteilOk (intensiv gesamt : Nat) : Bool := decide (100 * intensiv ≤ 5 * gesamt)

/-- § 6 Abs 2: je Bewohnerin oder Bewohner nicht über 30 und nicht unter 20 Quadratmeter Wohnnutzfläche, ausgenommen
    ambulant betreutes Wohnen (`none`). Eingabe in Hundertstel Quadratmeter. Unter 20 m² `nein`; von 20 bis 30 m² `ja`;
    darüber `offen`, weil die größere Fläche nur mit der Grenze des § 13 bewilligt werden darf (nicht gerechnet).
    Vor dem 1. Jänner 2018 `none`.

@key 20000048/p6@LSB40020426/abs2 -/
def flaecheProBewohner (stichtag : Datum) (f : Form) (hundertstelQm : Nat) : Option Wertung :=
  if fassung2018Ab stichtag = false then none
  else match f with
  | .ambulantBetreut => none
  | _ =>
    if hundertstelQm < 2000 then some .nein
    else if hundertstelQm ≤ 3000 then some .ja
    else some .offen

/-- § 7 Abs 2 Z 1 und 2: die gesamten Kosten sind unter Zugrundelegung einer jährlichen Auslastung von 97 %
    (Wohngemeinschaft) bzw. 94 % (übrige Formen) abzudecken. -/
def auslastungMindest : Form → Nat
  | .wohngemeinschaft => 97
  | _ => 94

/-- § 7 Abs 2, Schlussteil: bei Kriseneinrichtungen ist eine geringere Auslastung zulässig, wenn sie zur Sicherstellung
    der Krisenplätze erforderlich ist (Wertung `krisenNoetig`). Eingabe: die angesetzte Auslastung in Prozent, höchstens 100.
    Genau die Zahl ist `ja`, mehr `offen`, weniger `nein` (Krise: `krisenNoetig`).
    Vor dem 26. November 2015 `none`, bei mehr als 100 % `none`.

@key 20000048/p7/abs2 -/
def auslastungOk (stichtag : Datum) (f : Form) (prozent : Nat) (krisenNoetig : Wertung) : Option Wertung :=
  if fassung2015Ab stichtag = false then none
  else if 100 < prozent then none
  else if prozent = auslastungMindest f then some .ja
  else if auslastungMindest f < prozent then some .offen
  else match f with
    | .kriseneinrichtung => some krisenNoetig
    | _ => some .nein

/-- § 10 Abs 2, erster Satz: Beidienst (eine weitere Betreuungsperson) täglich fünf Stunden in Wohneinrichtungen für Kinder
    und täglich vier Stunden in Wohneinrichtungen für Jugendliche. Für Krisen- und Intensiv-Einrichtungen nennt der Absatz
    keine Stundenzahl (`none`). Vor dem 1. April 2023 `none`.

@key 20000048/p10@LSB40027072/abs2 -/
def beidienstStunden (stichtag : Datum) (e : Einrichtungsart) : Option Nat :=
  if fassung2023Ab stichtag = false then none
  else match e with
  | .kinder => some 5
  | .jugendliche => some 4
  | .krisenOderIntensiv => none

/-- § 10 Abs 2 Z 1 bis 3: Zeit zwischen 22:00 und 6:00 Uhr höchstens fünf Stunden (Kinder), sechs (Jugendliche und junge
    Erwachsene), acht (Krisen- und Intensiv-Einrichtungen). Die Eingabe sind die veranschlagten Nachtstunden. -/
def nachtStundenZulaessig (stichtag : Datum) (e : Einrichtungsart) (stunden : Nat) : Option Bool :=
  if fassung2023Ab stichtag = false then none
  else
    let deckel := match e with
      | .kinder => some 5
      | .jugendliche => some 6
      | .krisenOderIntensiv => some 8
    match deckel with
    | some d => some (decide (stunden ≤ d))
    | none => none

/-- § 10 Abs 1: von 1 560 Stunden Netto-Jahresarbeitszeit ausgehen. Ergibt der Bedarf in Stunden einen Anteil in ganzen
    Hundertsteln einer Stelle, ist er eine Zahl; sonst `none` (der Text regelt keine Rundung).

@key 20000048/p10@LSB40027072/abs1 -/
def vollzeitAnteilHundertstel (jahresStunden : Nat) : Option Nat :=
  if (jahresStunden * 100) % 1560 = 0 then some ((jahresStunden * 100) / 1560) else none

/-- § 17 Abs 2: Bilanz, Gewinn- und Verlustrechnung und Bericht „bis jeweils spätestens 30. Juni jeden Jahres“ bei der
    Landesregierung. Eingang bis zum 30. Juni des Jahres `j`: `ja`. Fällt der 30. Juni auf ein Wochenende, ist bis zum
    nächsten Werktag `offen` (Lesart im Kopf). Danach `nein`. Vor dem 1. August 2020 `none`.

@key 20000048/p17/abs2 -/
def abgabeRechtzeitig (stichtag : Datum) (eingang : Datum) (j : Nat) : Option Wertung :=
  if fassung2020Ab stichtag = false then none
  else if Datum.le eingang ⟨j, 6, 30⟩ then some .ja
  else if eingang.toTag ≤ Regel.art5.verschiebe argKalender true (Datum.toTag ⟨j, 6, 30⟩) then some .offen
  else some .nein

/-- § 20 Abs 2: die pädagogische Konzeption ist „zumindest alle fünf Jahre“ zu evaluieren. Lesart: fällig am Jahrestag
    der letzten Evaluierung. Vor dem 1. August 2020 `none`.

@key 20000048/p20/abs2 -/
def evaluierungFaellig (stichtag letzte : Datum) : Option Bool :=
  if fassung2020Ab stichtag = false then none
  else some (Datum.le (Datum.plusJahre letzte 5) stichtag)

/-- § 21 Abs 1: die Verordnung tritt „mit Beginn des auf ihre Kundmachung folgenden Monats“ in Kraft; das ist der erste Tag
    des Monats nach der Kundmachung. Eingabe: das Datum der Kundmachung.

@key 20000048/p21/abs1 -/
def inKraftAb (kundmachung : Datum) : Datum :=
  Datum.plusMonate ⟨kundmachung.jahr, kundmachung.monat, 1⟩ 1

/-! ## Beispiele und Sätze -/

example : plaetzeWohngemeinschaft ⟨2021, 1, 1⟩ 8 .nein .nein = some .ja := by decide
example : plaetzeWohngemeinschaft ⟨2021, 1, 1⟩ 9 .nein .nein = some .offen := by decide
example : plaetzeWohngemeinschaft ⟨2021, 1, 1⟩ 7 .nein .nein = some .nein := by decide
example : plaetzeWohngemeinschaft ⟨2021, 1, 1⟩ 7 .nein .ja = some .ja := by decide
example : plaetzeWohngemeinschaft ⟨2021, 1, 1⟩ 7 .offen .nein = some .offen := by decide
example : plaetzeWohngemeinschaft ⟨2020, 7, 31⟩ 8 .ja .nein = none := by decide

theorem intensivAnteil_weniger_genuegt (i g j : Nat) (hj : j ≤ i) (h : intensivAnteilOk i g = true) :
    intensivAnteilOk j g = true := by
  simp only [intensivAnteilOk, decide_eq_true_eq] at h ⊢
  omega

example : plaetzeAmbulant ⟨2021, 1, 1⟩ 2 = some true := by decide
example : plaetzeAmbulant ⟨2021, 1, 1⟩ 3 = some false := by decide

example : plaetzeKrise ⟨2021, 1, 1⟩ 4 .nein = some .ja := by decide
example : plaetzeKrise ⟨2021, 1, 1⟩ 3 .nein = some .nein := by decide

example : plaetzeIntensiv ⟨2021, 1, 1⟩ 5 .ja = some .ja := by decide

-- Intensiv-Anteil: 5 von 100 Plätzen sind genau die Grenze, 6 von 100 nicht.
example : intensivAnteilOk 5 100 = true := by decide
example : intensivAnteilOk 6 100 = false := by decide

-- Flächen in Hundertstel Quadratmeter: 19,99 m² zu klein, 20 m² und 30 m² zulässig, 30,01 m² offen.
example : flaecheProBewohner ⟨2021, 1, 1⟩ .wohngemeinschaft 1999 = some .nein := by decide
example : flaecheProBewohner ⟨2021, 1, 1⟩ .wohngemeinschaft 2000 = some .ja := by decide
example : flaecheProBewohner ⟨2021, 1, 1⟩ .wohngemeinschaft 3000 = some .ja := by decide
example : flaecheProBewohner ⟨2021, 1, 1⟩ .wohngemeinschaft 3001 = some .offen := by decide
example : flaecheProBewohner ⟨2021, 1, 1⟩ .ambulantBetreut 1000 = none := by decide

example : auslastungOk ⟨2021, 1, 1⟩ .wohngemeinschaft 97 .nein = some .ja := by decide
example : auslastungOk ⟨2021, 1, 1⟩ .wohngemeinschaft 96 .ja = some .nein := by decide
example : auslastungOk ⟨2021, 1, 1⟩ .wohngemeinschaft 98 .nein = some .offen := by decide
example : auslastungOk ⟨2021, 1, 1⟩ .kriseneinrichtung 90 .ja = some .ja := by decide
example : auslastungOk ⟨2021, 1, 1⟩ .kriseneinrichtung 90 .nein = some .nein := by decide
example : auslastungOk ⟨2021, 1, 1⟩ .intensivBetreut 94 .offen = some .ja := by decide
example : auslastungOk ⟨2021, 1, 1⟩ .intensivBetreut 101 .ja = none := by decide

example : beidienstStunden ⟨2024, 1, 1⟩ .kinder = some 5 := by decide
example : beidienstStunden ⟨2024, 1, 1⟩ .jugendliche = some 4 := by decide
example : beidienstStunden ⟨2024, 1, 1⟩ .krisenOderIntensiv = none := by decide

example : nachtStundenZulaessig ⟨2024, 1, 1⟩ .kinder 5 = some true := by decide
example : nachtStundenZulaessig ⟨2024, 1, 1⟩ .kinder 6 = some false := by decide
example : nachtStundenZulaessig ⟨2024, 1, 1⟩ .krisenOderIntensiv 8 = some true := by decide

example : vollzeitAnteilHundertstel 1560 = some 100 := by decide
example : vollzeitAnteilHundertstel 780 = some 50 := by decide
example : vollzeitAnteilHundertstel 1000 = none := by decide

-- Abgabe 2027: der 30. Juni ist ein Mittwoch, ein Tag später ist zu spät. 2024 war er ein Sonntag: am Montag, 1. Juli,
-- offen, am 2. Juli zu spät.
example : abgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ 2027 = some .ja := by decide +kernel
example : abgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ 2027 = some .nein := by decide +kernel
example : abgabeRechtzeitig ⟨2024, 1, 1⟩ ⟨2024, 7, 1⟩ 2024 = some .offen := by decide +kernel
example : abgabeRechtzeitig ⟨2024, 1, 1⟩ ⟨2024, 7, 2⟩ 2024 = some .nein := by decide +kernel
example : abgabeRechtzeitig ⟨2020, 7, 31⟩ ⟨2020, 6, 30⟩ 2020 = none := by decide

example : abgabeRechtzeitig ⟨2021, 1, 1⟩ ⟨2021, 6, 30⟩ 2021 = some .ja := by decide +kernel
-- 2029 ist der 30. Juni ein Samstag: am Montag, 2. Juli, offen.
example : abgabeRechtzeitig ⟨2029, 1, 1⟩ ⟨2029, 7, 2⟩ 2029 = some .offen := by decide +kernel
example : evaluierungFaellig ⟨2026, 12, 31⟩ ⟨2022, 1, 1⟩ = some false := by decide
example : evaluierungFaellig ⟨2026, 12, 31⟩ ⟨2021, 12, 31⟩ = some true := by decide

example : inKraftAb ⟨2025, 12, 31⟩ = ⟨2026, 1, 1⟩ := by decide
example : inKraftAb ⟨2025, 7, 15⟩ = ⟨2025, 8, 1⟩ := by decide

end AustrianLawLean.SbgKJHWV
