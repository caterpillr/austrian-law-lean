import AustrianLawLean.FSG.Erteilung
import AustrianLawLean.FSG.Mindestalter6
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Antrag auf eine Lenkberechtigung und Wohnsitz (§ 5 FSG)

Wer darf in Österreich den Führerschein beantragen, wo wohnt man, wenn man zwischen zwei Staaten pendelt, und bei wem bringt man den Antrag ein?

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 5 (`NOR40216159`) FSG (in Kraft seit 1. August 2019), Gesetzesnummer `10012723`. Gelesen ist diese Fassung; für frühere Zeiten sagt
das Modell nichts (vor dem 1. August 2019 nannte Abs 1 für die Einbringung bei der Behörde nur den Zahlencode 111). `antragErlaubt` antwortet vor dem 1. März 2017 `offen`, weil erst seither § 6 Abs 2 so
lautet.

§ 5 Abs 1 FSG: „Ein Antrag auf Erteilung einer Lenkberechtigung darf unbeschadet des Abs. 1a nur gestellt werden, wenn der Antragsteller 1. seinen Wohnsitz im Sinne des Art. 12 der Richtlinie
2006/126/EG über den Führerschein […] in Österreich hat (Abs. 2), 2. das für die Absolvierung der Fahrausbildung erforderliche Mindestalter (§ 6 Abs. 2) erreicht hat und 3. noch keine
Lenkberechtigung für die angestrebte Klasse besitzt. […] Die Fahrschule hat den Antrag unverzüglich, spätestens am nächsten Arbeitstag im Führerscheinregister zu erfassen. Mit Erfassen des Antrages
im Führerscheinregister durch die Fahrschule gilt der Antrag als eingelangt.“

§ 5 Abs 1a FSG: „Ein Antrag auf Erteilung und Verlängerung einer Lenkberechtigung darf jedenfalls gestellt werden, wenn der Antragsteller nachweist, dass er für mindestens 185 Tage in Österreich eine
Schule oder Universität besucht oder besucht hat.“

§ 5 Abs 2 FSG: „Ein Wohnsitz in Österreich gemäß Abs. 1 Z 1 liegt vor, wenn sich die betreffende Person aufgrund ihrer persönlichen und – sofern vorhanden – beruflichen Bindungen innerhalb der letzten
zwölf Monate nachweislich während mindestens 185 Tagen in Österreich aufgehalten hat oder glaubhaft macht, dass sie beabsichtigt, sich für mindestens 185 Tage in Österreich aufzuhalten. Als Wohnsitz
eines Führerscheinwerbers oder -besitzers, dessen berufliche Bindungen in einem anderen Staat als seine persönlichen Bindungen liegen, gilt unabhängig von der 185-tägigen Frist der Ort der
persönlichen Bindungen, sofern er regelmäßig dorthin zurückkehrt. Auch wenn die Person nicht regelmäßig an den Ort der persönlichen Bindungen zurückkehrt, gilt der Ort der persönlichen Bindungen als
Wohnsitz, wenn sich die Person in dem anderen Staat nur zur Ausführung eines Auftrages von bestimmter Dauer aufhält. Der Besuch einer Universität oder einer Schule hat keine Verlegung des
Wohnsitzes zur Folge.“

§ 5 Abs 4 FSG: „Die Lenkberechtigung ist zu erteilen, wenn das in den §§ 6 bis 11 angeführte Verfahren ergibt, dass die Voraussetzungen für die Erteilung vorliegen. Sind seit der Einbringung des
Antrages auf Erteilung der angestrebten Lenkberechtigung mehr als 18 Monate verstrichen, so hat die Behörde neuerlich zu prüfen, ob der Antragsteller verkehrszuverlässig ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Rechtssätze zur Norm „FSG 1997 §5 Abs2“ (8 Treffer am 27. Dezember 2026, gelesen, was hier zitiert ist). Die Entscheidung betraf § 30 Abs 2 FSG, der auf § 5 Abs 1 Z 1 verweist.

* **VwGH Ra 2018/11/0122** (6. Juli 2020, `ECLI:AT:VWGH:2020:RA2018110122.L04`): »Wird die Voraussetzung für das Vorliegen eines Wohnsitzes in Österreich gemäß § 5 Abs. 2 erster Satz FSG 1997
  nicht erfüllt, ist zu prüfen, ob der Betroffene dennoch seinen Wohnsitz im Sinne des § 5 Abs. 2 zweiter Satz FSG 1997 in Österreich hat«. So rechnet `wohnsitz`: Ein Weg genügt.
* **VwGH Ra 2018/11/0122** (6. Juli 2020, `ECLI:AT:VWGH:2020:RA2018110122.L05`): Bei persönlichen Beziehungen zu mehreren Wohnorten ist »derjenige Ort für die Bestimmung des Wohnsitzes im Sinne
  des § 5 Abs. 2 FSG 1997 als maßgeblich anzusehen, zu welchem die betreffende Person die überwiegenden persönlichen Beziehungen hat.« Das ist im Modell die Würdigung `persoenlichHier`.

Unionsrecht (CELLAR, CELEX 32006L0126, Art 7 Abs 1 lit e, abgerufen am 27. Dezember 2026): Der Führerschein darf an Bewerber ausgestellt werden, die im Staat ihren ordentlichen Wohnsitz haben
'oder nachweisen können, dass sie während eines Mindestzeitraums von sechs Monaten dort studiert haben'.

## Befunde

**Befund:** Wer mindestens 185 Tage in Österreich eine Schule oder Universität besucht, darf den Antrag auch ohne Wohnsitz stellen; Alter und fehlende Klasse bleiben Voraussetzungen (`fsg_antrag_faelle`).

**Befund:** Für die Erfassung am nächsten Arbeitstag bleibt offen, ob der Samstag zählt (`fsg_erfassung_grenzen`).

## Annahmen

* **Lesart:** § 5 Abs 1a ersetzt nur die Wohnsitzvoraussetzung (Abs 1 Z 1), nicht das Alter und nicht das Fehlen der Klasse. Dafür spricht die Richtlinie, die das Studium neben den Wohnsitz stellt;
  dieselbe Lesart steht in `FSG/Erteilung`.
* **Lesart:** „Arbeitstag“ ist im Gesetz nicht bestimmt. Montag bis Freitag außer Feiertagen zählt sicher; ob auch der Samstag zählt, bleibt offen.

## Nicht modelliert

* @nicht-modelliert 10012723/p5/abs3/satz1: Ermessen der Behörde, gegenüber der Fahrschule Anordnungen zur Abwicklung zu treffen.
* @nicht-modelliert 10012723/p5/abs3/satz2: Pflicht der Fahrschule, diese Anordnungen zu befolgen.
* @nicht-modelliert 10012723/p5/abs4/satz1: Die Erteilung bei erfüllten Voraussetzungen rechnet `FSG/Erteilung` (`pruefe`, `ergebnis`).
* @nicht-modelliert 10012723/p5/abs5/satz1: Befristung, Auflage oder Beschränkung nach dem Ausspruch rechnet `FSG/Erteilung` (`formVon`).
* @nicht-modelliert 10012723/p5/abs5/satz2: Die Einschränkung auf Ausgleichfahrzeuge rechnet `FSG/Erteilung` (`formVon`).
* @nicht-modelliert 10012723/p5/abs6/satz1: Das neue Gutachten bei Ausdehnung rechnet `FSG/Erteilung` (`neuesGutachtenNoetig`).
* @nicht-modelliert 10012723/p5/abs6/satz2: Vorbehalt zugunsten der Stufenregeln des § 18a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 FSG (Antragsvoraussetzungen, Wohnsitz bei Bindungen in zwei Staaten, Studium, Fahrschule, 18 Monate) | `fsg_antrag_faelle`, `fsg_wohnsitz_bindungen`, `fsg_erfassung_grenzen`, `fsg_neupruefung_einlangen`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Antrag5

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Mindestalter (Klasse Ausnahmen)
open AustrianLawLean.FSG.Gutachten (Ausspruch)

/-- Wo liegen die persönlichen und die beruflichen Bindungen? -/
inductive Bindungslage where
  /-- Im selben Staat, oder es gibt keine beruflichen Bindungen. -/
  | zusammen
  /-- Persönlich in Österreich, beruflich in einem anderen Staat. -/
  | persoenlichHier
  /-- Persönlich in einem anderen Staat, beruflich in Österreich. -/
  | persoenlichAnderswo
  deriving DecidableEq, Repr

/-- Die Umstände für den Wohnsitz. -/
structure Lage where
  /-- Nachgewiesene Aufenthaltstage in Österreich in den letzten zwölf Monaten. -/
  tageHier : Nat
  /-- Beruht der Aufenthalt auf persönlichen und, soweit vorhanden, beruflichen Bindungen? -/
  ausBindungen : Wertung
  /-- Glaubhaft gemachte Absicht, mindestens 185 Tage in Österreich zu bleiben. -/
  absicht : Wertung
  bindungen : Bindungslage
  /-- Regelmäßige Rückkehr an den Ort der persönlichen Bindungen. -/
  kehrtZurueck : Wertung
  /-- Aufenthalt im anderen Staat nur zur Ausführung eines Auftrages von bestimmter Dauer. -/
  befristeterAuftrag : Wertung

/-- § 5 Abs 2 Satz 1: 185 Tage aus den Bindungen oder die glaubhafte Absicht.

* @key 10012723/p5/abs2/satz1 -/
def wohnsitzNachTagen (l : Lage) : Wertung :=
  oder (und (ofBool (Erteilung.wohnsitzGenuegt l.tageHier false)) l.ausBindungen) l.absicht

/-- § 5 Abs 2 Satz 2 und 3: Gilt der Ort der persönlichen Bindungen als Wohnsitz? Bei regelmäßiger Rückkehr, sonst bei einem befristeten Auftrag im anderen Staat.

* @key 10012723/p5/abs2/satz2
* @key 10012723/p5/abs2/satz3 -/
def persoenlicherOrtGilt (l : Lage) : Wertung := oder l.kehrtZurueck l.befristeterAuftrag

/-- § 5 Abs 2 Satz 1 bis 3: Wohnsitz in Österreich? Liegen die persönlichen Bindungen hier und die beruflichen anderswo, genügt jeder der beiden Wege. Liegen sie umgekehrt und gilt der Ort der
    persönlichen Bindungen, ist der Wohnsitz im anderen Staat; sonst zählen die Tage.

* @key 10012723/p5/abs1/z1 -/
def wohnsitz (l : Lage) : Wertung :=
  match l.bindungen with
  | .zusammen => wohnsitzNachTagen l
  | .persoenlichHier => oder (persoenlicherOrtGilt l) (wohnsitzNachTagen l)
  | .persoenlichAnderswo => und (nicht (persoenlicherOrtGilt l)) (wohnsitzNachTagen l)

/-- § 5 Abs 2 Satz 4: Der Schul- oder Studienbesuch allein verlegt den Wohnsitz nicht. Wer nur deshalb hier oder dort ist, behält den früheren.

* @key 10012723/p5/abs2/satz4 -/
def wohnsitzBeiStudium (nurStudium : Bool) (frueher jetzt : Wertung) : Wertung :=
  if nurStudium then frueher else jetzt

/-- § 5 Abs 1 und 1a: Darf der Antrag auf Erteilung gestellt werden? Wohnsitz (oder 185 Tage Schule oder Universität), Ausbildungsalter und noch keine Lenkberechtigung für die Klasse.

* @key 10012723/p5/abs1/satz1
* @key 10012723/p5/abs1/z2
* @key 10012723/p5/abs1/z3
* @key 10012723/p5/abs1a -/
def antragErlaubt (wohnsitzHier : Wertung) (schuleUniTage : Nat) (geb tag : Datum) (k : Klasse) (a : Ausnahmen) (lehrling besitztKlasse : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2017, 3, 1⟩ tag (und (oder (ofBool (185 ≤ schuleUniTage)) wohnsitzHier)
    (und (Mindestalter6.ausbildungAlterErfuellt geb tag k a lehrling) (ofBool (!besitztKlasse))))

/-- Bei wem wird der Antrag eingebracht? -/
inductive Einbringung where
  /-- Bei der besuchten Fahrschule mit Sitz im Bundesgebiet; entscheidet die Behörde in deren Sprengel. -/
  | fahrschule
  /-- Bei einer Führerscheinbehörde nach Wahl. -/
  | behoerdeNachWahl
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Schlussteil: Fahrschule, außer eine Fahrschulausbildung ist nicht zwingend vorgeschrieben oder es geht um die Eintragung eines Zahlencodes für eine Zusatzberechtigung.

* @key 10012723/p5/abs1/s1/satz1
* @key 10012723/p5/abs1/s1/satz4
* @key 10012723/p5/abs1/s1/satz5 -/
def einbringen (fahrschuleZwingend zahlencode : Bool) : Einbringung :=
  if !fahrschuleZwingend || zahlencode then .behoerdeNachWahl else .fahrschule

/-- Die Tage nach der Einbringung, an denen die Fahrschule erfassen kann (höchstens zwei Wochen). -/
def folgetage (d : Datum) : List Datum := (List.range 14).map (fun n => Datum.plusTage d (n + 1))

/-- § 5 Abs 1 Schlussteil Satz 2: Wurde der Antrag rechtzeitig erfasst, spätestens am nächsten Arbeitstag? Bis zum ersten Tag von Montag bis Samstag (ohne Feiertag) ja, nach dem ersten sicheren
    Arbeitstag (Montag bis Freitag) nein, dazwischen offen.

* @key 10012723/p5/abs1/s1/satz2 -/
def erfasstRechtzeitig (feiertag : Datum → Bool) (eingebracht erfasst : Datum) : Wertung :=
  let tage := folgetage eingebracht
  match tage.find? (fun d => Datum.wochentag d < 6 && !feiertag d), tage.find? (fun d => Datum.wochentag d < 5 && !feiertag d) with
  | some moeglich, some sicher =>
    if Datum.lt erfasst eingebracht then .offen
    else if Datum.le erfasst moeglich then .ja
    else if Datum.lt sicher erfasst then .nein
    else .offen
  | _, _ => .offen

/-- § 5 Abs 4 Satz 2 mit Abs 1 Schlussteil Satz 3: Muss die Verkehrszuverlässigkeit neu geprüft werden? Der Antrag gilt erst mit dem Erfassen als eingelangt; ergeben Einbringung und Erfassen
    Verschiedenes, bleibt es offen.

* @key 10012723/p5/abs1/s1/satz3
* @key 10012723/p5/abs4/satz2 -/
def neuPruefung (eingebracht erfasst entscheidung : Datum) : Wertung :=
  let a := Erteilung.verkehrszuverlaessigkeitNeuPruefen eingebracht entscheidung
  let b := Erteilung.verkehrszuverlaessigkeitNeuPruefen erfasst entscheidung
  if a == b then ofBool a else .offen

/-- § 5 Abs 5 Satz 3: Muss die Behörde dem Antragsteller Befristungen, Beschränkungen oder Auflagen zur Kenntnis bringen?

* @key 10012723/p5/abs5/satz3 -/
def mitzuteilen (a : Ausspruch) : Bool :=
  match a with
  | .bedingtGeeignet | .beschraenktGeeignet => true
  | .geeignet | .nichtGeeignet => false

/-- § 5 Abs 7: Muss die Behörde im Herkunftsstaat anfragen? Bei Antragstellern aus einem anderen EWR-Staat, die ihren Wohnsitz nach Österreich verlegt haben.

* @key 10012723/p5/abs7 -/
def anfrageNoetig (ausEwrStaat wohnsitzVerlegt : Bool) : Bool := ausEwrStaat && wohnsitzVerlegt

/-- Studierende ohne Wohnsitz dürfen mit 185 Tagen Schule oder Universität beantragen; mit 184 nicht; zu jung oder mit vorhandener Klasse hilft auch das Studium nicht; unbeurteilter Wohnsitz bleibt offen. -/
theorem fsg_antrag_faelle :
    antragErlaubt .nein 185 ⟨2006, 1, 1⟩ ⟨2026, 3, 1⟩ .B Mindestalter.standard false false = .ja ∧
    antragErlaubt .nein 184 ⟨2006, 1, 1⟩ ⟨2026, 3, 1⟩ .B Mindestalter.standard false false = .nein ∧
    antragErlaubt .ja 0 ⟨2006, 1, 1⟩ ⟨2026, 3, 1⟩ .B Mindestalter.standard false false = .ja ∧
    antragErlaubt .nein 200 ⟨2009, 1, 1⟩ ⟨2026, 3, 1⟩ .B Mindestalter.standard false false = .nein ∧
    antragErlaubt .nein 200 ⟨2006, 1, 1⟩ ⟨2026, 3, 1⟩ .B Mindestalter.standard false true = .nein ∧
    antragErlaubt .offen 0 ⟨2006, 1, 1⟩ ⟨2026, 3, 1⟩ .B Mindestalter.standard false false = .offen := by
  decide

/-- Pendler: persönlich hier, beruflich anderswo, regelmäßige Rückkehr: Wohnsitz hier trotz weniger Tage; ohne Rückkehr hilft der befristete Auftrag. Umgekehrt liegt der Wohnsitz dann anderswo. -/
theorem fsg_wohnsitz_bindungen :
    wohnsitz ⟨30, .ja, .nein, .persoenlichHier, .ja, .nein⟩ = .ja ∧
    wohnsitz ⟨30, .ja, .nein, .persoenlichHier, .nein, .ja⟩ = .ja ∧
    wohnsitz ⟨30, .ja, .nein, .persoenlichHier, .nein, .nein⟩ = .nein ∧
    wohnsitz ⟨300, .ja, .nein, .persoenlichHier, .nein, .nein⟩ = .ja ∧
    wohnsitz ⟨300, .ja, .nein, .persoenlichAnderswo, .ja, .nein⟩ = .nein ∧
    wohnsitz ⟨300, .ja, .nein, .persoenlichAnderswo, .nein, .nein⟩ = .ja ∧
    wohnsitz ⟨185, .ja, .nein, .zusammen, .nein, .nein⟩ = .ja ∧
    wohnsitz ⟨184, .ja, .nein, .zusammen, .nein, .nein⟩ = .nein ∧
    wohnsitz ⟨0, .nein, .ja, .zusammen, .nein, .nein⟩ = .ja ∧
    wohnsitz ⟨200, .nein, .nein, .zusammen, .nein, .nein⟩ = .nein := by
  decide

/-- Wer nur zum Studium da ist, behält den früheren Wohnsitz; sonst zählt die Lage jetzt. -/
theorem fsg_wohnsitz_studium :
    wohnsitzBeiStudium true .nein .ja = .nein ∧ wohnsitzBeiStudium true .ja .nein = .ja ∧ wohnsitzBeiStudium false .nein .ja = .ja := by
  decide

/-- Fahrschule oder Behörde. -/
theorem fsg_einbringung :
    einbringen true false = .fahrschule ∧ einbringen false false = .behoerdeNachWahl ∧ einbringen true true = .behoerdeNachWahl := by
  decide

/-- Eingebracht am Freitag, 6. 3. 2026: Samstag und Montag genügen, Dienstag ist zu spät. Eingebracht am Donnerstag: Freitag genügt, Samstag ist offen, Montag zu spät. -/
theorem fsg_erfassung_grenzen :
    erfasstRechtzeitig (fun _ => false) ⟨2026, 3, 6⟩ ⟨2026, 3, 7⟩ = .ja ∧
    erfasstRechtzeitig (fun _ => false) ⟨2026, 3, 6⟩ ⟨2026, 3, 9⟩ = .offen ∧
    erfasstRechtzeitig (fun _ => false) ⟨2026, 3, 6⟩ ⟨2026, 3, 10⟩ = .nein ∧
    erfasstRechtzeitig (fun _ => false) ⟨2026, 3, 5⟩ ⟨2026, 3, 6⟩ = .ja ∧
    erfasstRechtzeitig (fun _ => false) ⟨2026, 3, 5⟩ ⟨2026, 3, 7⟩ = .nein ∧
    erfasstRechtzeitig (fun _ => false) ⟨2026, 3, 5⟩ ⟨2026, 3, 4⟩ = .offen := by
  decide

/-- Am Tag genau 18 Monate nach dem Einbringen ist nichts neu zu prüfen; liegt der Erfassungstag später und ergibt das Verschiedenes, bleibt es offen. -/
theorem fsg_neupruefung_einlangen :
    neuPruefung ⟨2025, 6, 10⟩ ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = .nein ∧
    neuPruefung ⟨2025, 6, 10⟩ ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = .ja ∧
    neuPruefung ⟨2025, 6, 10⟩ ⟨2025, 6, 11⟩ ⟨2026, 12, 11⟩ = .offen := by
  decide

/-- Mitteilung nur bei Einschränkungen; Anfrage nur bei Zuzug aus dem EWR. -/
theorem fsg_mitteilung_und_anfrage :
    mitzuteilen .bedingtGeeignet = true ∧ mitzuteilen .beschraenktGeeignet = true ∧ mitzuteilen .geeignet = false ∧ mitzuteilen .nichtGeeignet = false ∧
    anfrageNoetig true true = true ∧ anfrageNoetig true false = false ∧ anfrageNoetig false true = false := by
  decide

/-- Ränder der Erfassung: 14 Folgetage; am Tag der Einbringung erfasst ist rechtzeitig; nach einem Samstag zählt der Montag; ein Feiertag am Freitag verschiebt auf Samstag; ohne Arbeitstag offen. -/
theorem fsg_erfassung_raender :
    (folgetage ⟨2026, 3, 5⟩).length = 14 ∧
    erfasstRechtzeitig (fun _ => false) ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ = .ja ∧
    erfasstRechtzeitig (fun _ => false) ⟨2026, 3, 7⟩ ⟨2026, 3, 9⟩ = .ja ∧
    erfasstRechtzeitig (fun d => d == ⟨2026, 3, 6⟩) ⟨2026, 3, 5⟩ ⟨2026, 3, 7⟩ = .ja ∧
    erfasstRechtzeitig (fun _ => true) ⟨2026, 3, 5⟩ ⟨2026, 3, 6⟩ = .offen := by
  decide +kernel

/-- Vor dem 1. März 2017 sagt das Modell nichts zum Antrag. -/
theorem fsg_antrag_stichtag :
    antragErlaubt .ja 0 ⟨1990, 1, 1⟩ ⟨2017, 2, 28⟩ .B Mindestalter.standard false false = .offen ∧
    antragErlaubt .ja 0 ⟨1990, 1, 1⟩ ⟨2017, 3, 1⟩ .B Mindestalter.standard false false = .ja := by
  decide +kernel

/-- Vor dem 1. März 2017 sagt das Modell auch dort nichts, wo eine Voraussetzung sicher fehlt (hier der Wohnsitz). -/
theorem fsg_antrag_stichtag_ohne_wohnsitz :
    antragErlaubt .nein 0 ⟨1990, 1, 1⟩ ⟨2017, 2, 28⟩ .B Mindestalter.standard false false = .offen ∧
    antragErlaubt .nein 0 ⟨1990, 1, 1⟩ ⟨2017, 3, 1⟩ .B Mindestalter.standard false false = .nein := by
  decide +kernel

end AustrianLawLean.FSG.Antrag5
