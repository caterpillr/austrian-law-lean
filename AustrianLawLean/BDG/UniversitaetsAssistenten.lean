import AustrianLawLean.BDG.UniversitaetsLehrer
import AustrianLawLean.Grundlagen.Datum

/-!
# Bundesbeamte: Universitätsassistenten (§§ 174 bis 189 BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Universitätsassistentinnen und Universitätsassistenten im öffentlich-rechtlichen Dienstverhältnis zum Bund. Neue zeitlich begrenzte
Dienstverhältnisse dieser Art dürfen seit dem 1. Oktober 2001 nicht mehr begründet werden (§ 174 Abs 3). Nicht Assistentinnen und Assistenten nach
dem Universitätsgesetz 2002 oder dem Vertragsbedienstetengesetz.
§ 174 (`NOR40019756`), § 175 (`NOR40274182`), § 175a (`NOR40047335`), § 176 (`NOR40274183`), § 176a (`NOR40019761`), § 177 (`NOR40145379`),
§ 178 (`NOR40274184`), § 178a (`NOR40159636`), § 178b (`NOR40220041`), § 179 (`NOR40047338`), § 180a (`NOR40060974`), § 180b (`NOR40060975`),
§ 181 (`NOR40060976`), § 182 (`NOR12117309`), § 183 (`NOR40047349`), § 184 (`NOR12117311`), § 185 (`NOR40019768`), § 186 (`NOR40047350`),
§ 187 (`NOR40137670`), § 189 (`NOR40019771`).
Eine am 1. Juni 2029 abweichende Fassung dieser Paragrafen zeigt das RIS nicht.

Zitate:
* **§ 174 Abs 3 BDG:** „Ein Dienstverhältnis als Universitätsassistent in einem zeitlich begrenzten öffentlich-rechtlichen Dienstverhältnis darf mit
  Wirksamkeit nach dem 30. September 2001 nicht mehr begründet werden.“
* **§ 177 Abs 3 BDG:** „Bei Nichterfüllung der Definitivstellungserfordernisse endet das Dienstverhältnis des provisorischen Universitätsassistenten mit dem
  Ablauf von sechs Jahren ab der Umwandlung gemäß § 176 von Gesetzes wegen.“
* **§ 178 Abs 3 BDG:** „Wird eine Entscheidung über einen Antrag gemäß Abs. 2 nicht vor dem in § 177 Abs. 3 genannten Zeitpunkt getroffen, so gilt das
  Dienstverhältnis bis zur Entscheidung, längstens aber auf die Dauer von drei Monaten als verlängert.“
* **§ 183 Satz 1 BDG:** „Der Universitätsassistent hat das Recht, eigene wissenschaftliche (künstlerische) Arbeiten selbständig zu veröffentlichen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §178" --gericht Vwgh --text` (94 Treffer, die ersten zehn gelesen).
* **VwGH 2008/12/0081 (ECLI:AT:VWGH:2009:2008120081.X03):** Die Verlängerung nach § 178 Abs 3 ist auf längstens drei Monate begrenzt; ein Recht auf ein
  durchgehendes Dienstverhältnis besteht nicht. So rechnet `endeBeiAnhaengigemVerfahren`.
* Zu den übrigen Paragrafen nicht abgefragt.

## Spannungen

Keine belegte Spannung gefunden; Rechtsprechung nur wie oben abgefragt.

## Befunde

* **Definitivstellung (`bdg_verlaengerung_hoechstens_drei_monate`):** Auch wenn die Behörde über den Antrag nicht rechtzeitig entscheidet, endet das
  Dienstverhältnis spätestens drei Monate nach dem Fristablauf.

## Annahmen

* Dauern in ganzen Monaten; „bis zu sieben Jahre“ (§ 175 Abs 2 Z 1) sind 84 Monate, „bis zu sechs Jahre“ (Z 2) 72 Monate.
* § 180b Abs 7: „über das im Abs. 5 festgesetzte Ausmaß hinaus“ ist auf den Höchstwert von vier Semesterstunden bezogen, nicht auf die zwei weiteren
  Stunden des Abs 5 Satz 2; bei dieser anderen Lesart wären es bis zu zehn statt acht.
* § 189 Abs 3 lit. b und c stehen als Höchstdauer für die Fälle des § 175 Abs 2 Z 1 und Z 2 neben lit. a.

## Nicht modelliert

* @nicht-modelliert 10008470/p174/abs1: Zunächst zeitlich begrenzt; Folge: Dauer nach § 175 (`vertragsdauerMonate`).
* @nicht-modelliert 10008470/p174/abs2: Zweck des Dienstverhältnisses; ohne Rechtsfolge.
* @nicht-modelliert 10008470/p175/abs4: Einrechnung früherer Assistentenzeiten bei gleichem Studium; Folge: die vier Jahre beginnen früher; Eingabe.
* @nicht-modelliert 10008470/p175/abs9: Das Dienstverhältnis endet mit Ablauf des Monats, in dem der Verlängerungszeitraum, vom Ende nach Abs 1 an gerechnet, endet; Folge: Enddatum um die Verlängerung später.
* @nicht-modelliert 10008470/p175/abs10: Keine Verlängerung nach Abs 2 Z 2 lit. b, Abs 3 und 5 für Zeiträume nach dem 30. September 2001; Altfall, die Eingaben sind danach 0.
* @nicht-modelliert 10008470/p175/abs11: Antragsrecht auf Überleitung trotz § 176 Abs 6 bei Verlängerungen über den 1. September 2001; Altfall.
* @nicht-modelliert 10008470/p175/abs12: Verlängerung bis 31. März 2002; Altfall, verbraucht.
* @nicht-modelliert 10008470/p175a: Übernahme in ein befristetes vertragliches Dienstverhältnis für Dienstverhältnisse, die bis 31. August 2005 endeten; Altfall.
* @nicht-modelliert 10008470/p176/abs1: Umwandlung in ein Dienstverhältnis auf unbestimmte Zeit; nach Abs 6 nur noch für Dienstverhältnisse, die bis 1. September 2001 endeten.
* @nicht-modelliert 10008470/p176/abs2: Voraussetzungen der Umwandlung (Antrag sechs Monate vorher, Erfordernisse, Verwendungserfolg); Altfall, siehe Abs 6 (`umwandlungNach176Moeglich`).
* @nicht-modelliert 10008470/p176/abs3: Verfahren der Umwandlung (Gutachten, Fristen); Altfall.
* @nicht-modelliert 10008470/p176/abs4: Verlängerung um höchstens drei Monate bis zur Entscheidung; Altfall.
* @nicht-modelliert 10008470/p176/abs5: Folgen einer aufgehobenen Ablehnung; Altfall.
* @nicht-modelliert 10008470/p176a: Gleichstellung ab 30. September 2001 bei früher erfülltem Erfordernis; Altfall.
* @nicht-modelliert 10008470/p177/abs1: Dienstverhältnis auf unbestimmte Zeit zunächst provisorisch; Folge in `endeProvisorisch`.
* @nicht-modelliert 10008470/p177/abs2: § 10 ohne Probezeit und ohne die Kündigungsgründe Z 1 und 5; Verweis auf `BDG.Ernennung`.
* @nicht-modelliert 10008470/p177/abs6: Ende mit Ablauf des Monats, in dem der Verlängerungszeitraum endet; Folge: Enddatum, hier nur die Dauer.
* @nicht-modelliert 10008470/p177/abs7: Abs 4 Z 1 gilt nicht für Zeiträume nach dem 30. September 2001; Altfall.
* @nicht-modelliert 10008470/p178/abs2/satz1: Antrag auf den Feststellungsbescheid; Folge: Eingabe `feststellungsbescheid`.
* @nicht-modelliert 10008470/p178/abs2/satz3: Gutachten fachzuständiger Professoren; Verfahren.
* @nicht-modelliert 10008470/p178/abs2/satz4: Gutachterlisten; Verfahren.
* @nicht-modelliert 10008470/p178/abs2/satz5: Gutachterinnen in den Listen; Verfahren.
* @nicht-modelliert 10008470/p178/abs2/satz6: Andere Gutachter, wenn keine passen; Ermessen.
* @nicht-modelliert 10008470/p178/abs2/satz7: Recht, Gutachten vorzulegen; Verfahren.
* @nicht-modelliert 10008470/p178/abs2a: Stellungnahme des Kollegialorgans, Entscheidung nach sechs Monaten ohne fehlende Unterlagen, Begründungspflicht; Verfahrensregeln.
* @nicht-modelliert 10008470/p178/abs2b: Übergang für 2001 anhängige Verfahren; verbraucht.
* @nicht-modelliert 10008470/p178/abs2c: Übergang für 2003 anhängige Verfahren; verbraucht.
* @nicht-modelliert 10008470/p178/abs4: Neubegründung nach Aufhebung eines negativen Bescheids; Folge: Dienstverhältnis neu, Zeit dazwischen angerechnet.
* @nicht-modelliert 10008470/p179: Aufgaben ohne Zahl; Lehrumfang nach § 180b.
* @nicht-modelliert 10008470/p180a/abs1: Festlegung der Aufgaben durch den Leiter, möglichst ausgewogen; Maßstab.
* @nicht-modelliert 10008470/p180a/abs3: Zu berücksichtigende Umstände bei der Festlegung; Abwägung.
* @nicht-modelliert 10008470/p180a/abs4: Neufestlegung bei Bedarf; Ermessen.
* @nicht-modelliert 10008470/p180a/abs5: Anhörung vor der Festlegung; Verfahren.
* @nicht-modelliert 10008470/p180a/abs6: Aufsicht des Rektors; Organisation.
* @nicht-modelliert 10008470/p180b/abs1: Rahmen für die Festlegung; die Grenzen in `lehrGrenze`.
* @nicht-modelliert 10008470/p180b/abs2/satz2: Begriff der Mitwirkung (unter Anleitung und Aufsicht).
* @nicht-modelliert 10008470/p180b/abs2/satz3: Entscheidung über die Heranziehung; Zuständigkeit.
* @nicht-modelliert 10008470/p180b/abs6: Ärztinnen in Ausbildung nur so weit wie nötig, Abs 3 erst bei ausreichenden Kenntnissen; Maßstab.
* @nicht-modelliert 10008470/p180b/abs9: Festlegung der Lehrveranstaltungen durch das Rektorat; Zuständigkeit.
* @nicht-modelliert 10008470/p181: Bestandteile und Einteilung der Wochendienstzeit nach § 48; Maßstäbe ohne eigene Zahl, Einhaltung nach Einteilung.
* @nicht-modelliert 10008470/p182: Art und Umfang der Mitarbeit sind in der Veröffentlichung zu bezeichnen; Ordnungsvorschrift.
* @nicht-modelliert 10008470/p184: Namentliche Anführung im Vorlesungsverzeichnis; Ordnungsvorschrift.
* @nicht-modelliert 10008470/p186/abs1/z1: Lenkung der Verwendung; Maßstab der Fürsorge.
* @nicht-modelliert 10008470/p186/abs3: Überstellung in eine andere Besoldungsgruppe: definitiv bei erfüllten Voraussetzungen, sonst provisorisch; Verweis auf §§ 10 bis 12.
* @nicht-modelliert 10008470/p186/abs4: Berücksichtigung wissenschaftlicher Leistungen in der Grundausbildung nach besonderen Vorschriften; nicht gelesen.
* @nicht-modelliert 10008470/p187/abs3: §§ 25 bis 31 gelten doch, wenn eine Verwendung mit Grundausbildung angestrebt wird; Eingabe in `nichtAnwendbarAssistent`.
* @nicht-modelliert 10008470/p189/abs4: Bei der Dienstplanung sind ärztliche Aufgaben und Facharztausbildung zu berücksichtigen; Maßstab.
* @nicht-modelliert 10008470/p175/abs5/satz2: Anmerkung zur Aufhebung von Abs 6; kein Normgehalt.
* @nicht-modelliert 10008470/p180b/abs10-11: Aufgehoben; kein Normgehalt.
* @nicht-modelliert 10008470/p186/abs1/satz1: Einleitung zu Z 1 und 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 174 bis 189 BDG (Universitätsassistentinnen: befristetes Dienstverhältnis, Kündigung, Definitivstellung, Lehrumfang, Titel), VwGH 2008/12/0081 | `bdg_verlaengerung_hoechstens_drei_monate`

namespace AustrianLawLean.BDG.UniversitaetsAssistenten

open AustrianLawLean.BDG.UniversitaetsLehrer (Ausnahme ausgenommen)

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.UniversitaetsLehrer (uebertrittstag)

/-! ## Befristetes Dienstverhältnis (§§ 174 bis 176) -/

/-- § 174 Abs 3: Begründung eines zeitlich begrenzten Dienstverhältnisses als Assistent mit Wirksamkeit nach dem 30. September 2001 ist ausgeschlossen.
    @key p174/abs3 -/
def begruendungZulaessig (wirksamkeit : Datum) : Bool := Datum.le wirksamkeit ⟨2001, 9, 30⟩

example : begruendungZulaessig ⟨2001, 9, 30⟩ = true ∧ begruendungZulaessig ⟨2001, 10, 1⟩ = false := by decide

/-- § 175 Abs 1, 2 und 5: Dauer in Monaten: vier Jahre; Verlängerung um Zeiten nach MSchG und Karenz auf bis zu sieben Jahre (Z 1), um Präsenz-,
    Ausbildungs- oder Zivildienst und vereinbarten Karenzurlaub auf bis zu sechs Jahre (Z 2); beim Zusammentreffen zählen Zeiten nach Z 2 bis zu zwei
    Jahren mit (lit. b). Abs 5 (Freistellung nach §§ 17 bis 19) verlängert zusätzlich, ohne Höchstgrenze. Abs 10: Zeiten nach Abs 2 Z 2 lit. b und
    Abs 5 nur, soweit sie vor dem 1. Oktober 2001 liegen. @key p175/abs1 @key p175/abs2 @key p175/abs5/satz1 -/
def vertragsdauerMonate (mschg dienst karenzurlaub freistellung17bis19 : Nat) : Nat :=
  (if 0 < mschg then min 84 (48 + mschg + min 24 (dienst + karenzurlaub)) else min 72 (48 + dienst + karenzurlaub)) + freistellung17bis19

/-- § 175 Abs 3: Ministerielle Verlängerung aus besonders berücksichtigungswürdigen Gründen auf Antrag, der spätestens vier Monate vor Ende zu stellen ist;
    Ergebnis: Antrag rechtzeitig (`monateVorEnde` ≥ 4). @key p175/abs3 -/
def antragVerlaengerungRechtzeitig (monateVorEnde : Nat) : Bool := decide (4 ≤ monateVorEnde)

/-- § 175 Abs 7 und 8: In den ersten sechs Monaten Kündigung ohne Grund mit einem Monat Frist; danach nur aus den genannten Gründen, drei Monate,
    mit Monatsende. none: keine zulässige Kündigung. Bei genau sechs Monaten passt keiner der beiden Absätze (ebenfalls none).
    @key p175/abs7 @key p175/abs8 -/
def kuendigungsfristAssistent (dauerMonate : Nat) (grundNachAbs8 : Bool) : Option Nat :=
  if dauerMonate < 6 then some 1 else if 6 < dauerMonate && grundNachAbs8 then some 3 else none

/-- § 176 Abs 6: Die Umwandlung in ein Dienstverhältnis auf unbestimmte Zeit gibt es für Dienstverhältnisse, die nach dem 1. September 2001 enden,
    nicht mehr. @key p176/abs6 -/
def umwandlungNach176Moeglich (ende : Datum) : Wertung := if Datum.lt ⟨2001, 9, 1⟩ ende then .nein else .offen

example : antragVerlaengerungRechtzeitig 4 = true ∧
    antragVerlaengerungRechtzeitig 3 = false ∧
    kuendigungsfristAssistent 5 false = some 1 ∧
    kuendigungsfristAssistent 6 true = none ∧
    kuendigungsfristAssistent 7 true = some 3 ∧
    kuendigungsfristAssistent 7 false = none ∧
    umwandlungNach176Moeglich ⟨2001, 9, 1⟩ = .offen ∧
    umwandlungNach176Moeglich ⟨2001, 9, 2⟩ = .nein := by decide

/-! ## Provisorisches Dienstverhältnis und Definitivstellung (§§ 177, 178) -/

/-- § 177 Abs 3 bis 6: Das provisorische Dienstverhältnis endet sechs Jahre nach der Umwandlung; verlängert um Zeiten nach §§ 17 bis 19 und um Zeiten
    nach MSchG, VKG oder Karenz bis drei Jahre (Abs 4). Alle Verlängerungen aus MSchG und Karenz zusammen (auch des befristeten Dienstverhältnisses,
    mschgFrueher) dürfen fünf Jahre nicht übersteigen (Abs 5). Ergebnis: Dauer in Monaten.
    @key p177/abs3 @key p177/abs4 @key p177/abs5 -/
def endeProvisorisch (freistellung17bis19 mschg mschgFrueher : Nat) : Nat :=
  72 + freistellung17bis19 + min (min 36 mschg) (60 - mschgFrueher)

/-- § 178 Abs 1: Die Definitivstellung verlangt den Bescheid über die Erfordernisse der Anlage 1 Z 21.4 (und 21.5), vier Jahre Dienstzeit als
    Assistent nach den Erfordernissen (Z 2 lit. a) und sechs Jahre Gesamtdienstzeit (lit. b) sowie den Antrag. @key p178/abs1 -/
def definitivstellung (antrag feststellungsbescheid : Bool) (dienstzeitNachErfordernisMonate gesamtdienstzeitMonate : Nat) : Bool :=
  antrag && feststellungsbescheid && 48 ≤ dienstzeitNachErfordernisMonate && 72 ≤ gesamtdienstzeitMonate

/-- § 178 Abs 2 Satz 2: Antrag spätestens ein Jahr vor dem Ende nach § 177 Abs 3. @key p178/abs2/satz2 -/
def antragDefinitivRechtzeitig (monateVorEnde : Nat) : Bool := decide (12 ≤ monateVorEnde)

/-- § 178 Abs 3: Ist bis zum Ende nicht entschieden, gilt das Dienstverhältnis bis zur Entscheidung, höchstens drei Monate, als verlängert.
    Ergebnis: Monat (Index), mit dem es endet, wenn in `entscheidung` entschieden wird. @key p178/abs3 -/
def endeBeiAnhaengigemVerfahren (endeMonat : Nat) (entscheidung : Option Nat) : Nat :=
  match entscheidung with
  | none => endeMonat + 3
  | some e => max endeMonat (min e (endeMonat + 3))

/-- Befund: Die Verlängerung wegen eines anhängigen Verfahrens ist nie länger als drei Monate. -/
theorem bdg_verlaengerung_hoechstens_drei_monate (m : Nat) (e : Option Nat) :
    m ≤ endeBeiAnhaengigemVerfahren m e ∧ endeBeiAnhaengigemVerfahren m e ≤ m + 3 := by
  unfold endeBeiAnhaengigemVerfahren
  cases e <;> simp <;> omega

example : endeProvisorisch 0 0 0 = 72 ∧ endeProvisorisch 6 24 0 = 102 ∧ endeProvisorisch 0 40 0 = 108 ∧ endeProvisorisch 0 36 40 = 92 ∧
    definitivstellung true true 48 72 = true ∧ definitivstellung true true 47 72 = false ∧ definitivstellung true true 48 71 = false ∧
    definitivstellung false true 48 72 = false ∧ definitivstellung true false 48 72 = false ∧
    antragDefinitivRechtzeitig 12 = true ∧ antragDefinitivRechtzeitig 11 = false ∧ endeBeiAnhaengigemVerfahren 100 none = 103 ∧
    endeBeiAnhaengigemVerfahren 100 (some 101) = 101 ∧ endeBeiAnhaengigemVerfahren 100 (some 110) = 103 ∧
    endeBeiAnhaengigemVerfahren 100 (some 90) = 100 := by decide

/-! ## Ruhestand (§§ 178a, 178b) -/

/-- § 178a: Ruhestand mit Ablauf des Studienjahres, in dem das 65. Lebensjahr vollendet wird. § 178b: freiwillig ab 65, wie bei den Dozenten
    (`UniversitaetsLehrer.erklaerung65`). @key p178a/t1/satz1 @key p178a/t1/satz2 @key p178b/t1/satz1 @key p178b/t1/satz2 -/
def ruhestandstag (geburt : Datum) : Datum := uebertrittstag geburt

example : ruhestandstag ⟨1962, 10, 1⟩ = ⟨2027, 9, 30⟩ ∧ ruhestandstag ⟨1962, 10, 2⟩ = ⟨2028, 9, 30⟩ := by decide +kernel

/-! ## Verwendung und Lehrverpflichtung (§§ 180a, 180b) -/

/-- § 180a Abs 2: Überwiegende Lehre oder Forschung für höchstens ein Semester je Festlegung; für länger nur im Dienstverhältnis auf unbestimmte Zeit.
    .nein: länger als ein Semester im befristeten Dienstverhältnis. @key p180a/abs2 -/
def ueberwiegendeVerwendung (semester : Nat) (unbestimmteZeit : Bool) : Wertung :=
  if semester ≤ 1 || unbestimmteZeit then .offen else .nein

/-- Dienstlicher Stand für die Lehre: in den ersten zwei Semestern, danach ohne oder mit Doktorat, definitiv. -/
inductive Lehrstand | erstesJahr | danach | doktorat | definitiv
  deriving DecidableEq, Repr

/-- § 180b Abs 2, 3, 5 und 7: Lehrumfang in Semesterstunden (unten, oben). `begruendet` (Abs 2 Satz 1: bis acht; Abs 3 Satz 1: vier),
    zustimmungZurAufstockung (zwei weitere), bei definitiven bis zu vier weitere mit Zustimmung (Abs 7, über den Höchstwert nach Abs 5 hinaus).
    @key p180b/abs2/satz1 @key p180b/abs3/satz1 @key p180b/abs3/satz2 @key p180b/abs5/satz1 @key p180b/abs5/satz2 @key p180b/abs7 -/
def lehrGrenze (s : Lehrstand) (begruendet zustimmungZurAufstockung : Bool) : Nat × Nat :=
  match s with
  | .erstesJahr => (0, if begruendet then 8 else 6)
  | .danach => (2, (if begruendet then 4 else 3) + (if zustimmungZurAufstockung then 2 else 0))
  | .doktorat => (2, 4 + (if zustimmungZurAufstockung then 2 else 0))
  | .definitiv => (2, 4 + (if zustimmungZurAufstockung then 4 else 0))

/-- § 180b Abs 3 Satz 3 und Abs 5 Satz 3: Eine studienrechtlich notwendige Über- oder Unterschreitung in einem Semester ist im anderen Semester des
    Studienjahres auszugleichen: die Summe beider Semester bleibt in den doppelten Grenzen. @key p180b/abs3/satz3 @key p180b/abs5/satz3 -/
def studienjahrAusgeglichen (winter sommer : Nat) (grenze : Nat × Nat) : Bool :=
  2 * grenze.1 ≤ winter + sommer && winter + sommer ≤ 2 * grenze.2

/-- § 180b Abs 4: Wer bei der ersten Bestellung ausreichende Lehrerfahrung hat, fällt von Anfang an unter Abs 3. @key p180b/abs4 -/
def lehrstandErstesJahr (lehrerfahrung : Bool) : Lehrstand := if lehrerfahrung then .danach else .erstesJahr

/-- § 180b Abs 8: Anrechnung in Hundertstel Semesterstunden: wissenschaftlich 100 %, künstlerisch oder praktisch 75 %, künstlerische Assistenz 65 %,
    anleitend oder kontrollierend 50 %. @key p180b/abs8 -/
inductive Lehrart | wissenschaftlich | kuenstlerischOderPraktisch | kuenstlerischeAssistenz | anleitend
  deriving DecidableEq, Repr

def anrechnungHundertstel (a : Lehrart) (stunden : Nat) : Nat :=
  stunden * (match a with
    | .wissenschaftlich => 100 | .kuenstlerischOderPraktisch => 75 | .kuenstlerischeAssistenz => 65 | .anleitend => 50)

example : ueberwiegendeVerwendung 1 false = .offen ∧ ueberwiegendeVerwendung 2 false = .nein ∧ ueberwiegendeVerwendung 2 true = .offen ∧
    lehrGrenze .erstesJahr false false = (0, 6) ∧ lehrGrenze .erstesJahr true false = (0, 8) ∧ lehrGrenze .danach false false = (2, 3) ∧
    lehrGrenze .danach true true = (2, 6) ∧ lehrGrenze .doktorat false false = (2, 4) ∧ lehrGrenze .doktorat false true = (2, 6) ∧
    lehrGrenze .definitiv false true = (2, 8) ∧ studienjahrAusgeglichen 1 3 (2, 3) = true ∧ studienjahrAusgeglichen 3 4 (2, 3) = false ∧
    studienjahrAusgeglichen 1 2 (2, 3) = false ∧ lehrstandErstesJahr true = .danach ∧ lehrstandErstesJahr false = .erstesJahr ∧
    anrechnungHundertstel .wissenschaftlich 4 = 400 ∧ anrechnungHundertstel .kuenstlerischOderPraktisch 4 = 300 ∧
    anrechnungHundertstel .kuenstlerischeAssistenz 4 = 260 ∧ anrechnungHundertstel .anleitend 3 = 150 := by decide

/-! ## Veröffentlichung, Titel, Förderung (§§ 183, 185, 186) -/

/-- § 183: Selbständig veröffentlichen darf man; unter Berufung auf die Zugehörigkeit zu einer Universitätseinrichtung nur mit Zustimmung ihres Leiters.
    Die bloße Dienstadresse ist keine Berufung. true: zulässig. @key p183/t1/satz1 @key p183/t1/satz2 @key p183/t1/satz3 -/
def veroeffentlichungZulaessig (eigeneArbeit berufungAufEinrichtung nurDienstadresse zustimmungLeiter : Bool) : Wertung :=
  if !eigeneArbeit then .offen
  else if berufungAufEinrichtung && !nurDienstadresse then Wertung.ofBool zustimmungLeiter
  else .ja

/-- § 185: Amtstitel. Ärztlich, zahn- oder tierärztlich verwendet: „Assistenzarzt“ statt „Universitätsassistent“. @key p185/abs1 @key p185/abs2 -/
def amtstitel (definitiv aerztlich : Bool) : String :=
  if definitiv then "Assistenzprofessor" else if aerztlich then "Assistenzarzt" else "Universitätsassistent"

/-- § 186 Abs 1 Z 2: Gespräch über Qualifikation und Weiterverwendung mindestens alle zwei Jahre (befristet oder provisorisch). true: überfällig.
    @key p186/abs1/z2 -/
def gespraechUeberfaellig (befristetOderProvisorisch : Bool) (monateSeitLetztem : Nat) : Bool :=
  befristetOderProvisorisch && decide (24 < monateSeitLetztem)

/-- § 186 Abs 2: Vorzug bei der Bewerbung um eine nicht für Universitätslehrer vorgesehene Planstelle (bei mindestens gleicher Eignung): während des
    Dienstverhältnisses und in den vier Jahren danach. @key p186/abs2 -/
def vorzugBewerbung (monateSeitEnde : Nat) (fremdePlanstelle gleichGeeignet : Bool) : Bool :=
  fremdePlanstelle && gleichGeeignet && decide (monateSeitEnde ≤ 48)

example : veroeffentlichungZulaessig true false false false = .ja ∧ veroeffentlichungZulaessig true true false false = .nein ∧
    veroeffentlichungZulaessig true true false true = .ja ∧ veroeffentlichungZulaessig true true true false = .ja ∧
    veroeffentlichungZulaessig false true false true = .offen ∧ amtstitel true true = "Assistenzprofessor" ∧
    amtstitel false true = "Assistenzarzt" ∧ amtstitel false false = "Universitätsassistent" ∧
    gespraechUeberfaellig true 24 = false ∧ gespraechUeberfaellig true 25 = true ∧ gespraechUeberfaellig false 30 = false ∧
    vorzugBewerbung 48 true true = true ∧ vorzugBewerbung 49 true true = false ∧ vorzugBewerbung 0 false true = false ∧
    vorzugBewerbung 0 true false = false := by decide

/-! ## Ausnahmen (§ 187) und Ärztinnen und Ärzte (§ 189) -/

/-- Stand des Assistenten-Dienstverhältnisses. -/
inductive Dienstart | befristet | unbestimmtProvisorisch | unbestimmtDefinitiv
  deriving DecidableEq, Repr

/-- § 187 Abs 1 bis 3: Welche Paragrafen gelten für Assistenten nicht? Zu `n` und `dienstzeitZusatz` siehe
    `UniversitaetsLehrer.nichtAnwendbarProfessor`. Befristet: §§ 10 bis 12, 22, 25 bis 31, 57, 81 bis 90. Unbestimmte Zeit: teilweise §§ 11 und 12,
    ganz §§ 25 bis 31 und 57, die §§ 81 bis 90 nur, solange das Dienstverhältnis nicht definitiv ist. § 48 ist nur teilweise ausgenommen.
    @key p187/abs1 @key p187/abs2 @key p187/abs3 -/
def nichtAnwendbarAssistent (d : Dienstart) (n : Nat) (dienstzeitZusatz grundausbildungAngestrebt : Bool) : Ausnahme :=
  if dienstzeitZusatz then (if n = 47 ∨ n = 48 then .ganz else .keine)
  else if n = 48 then .teilweise
  else if (25 ≤ n ∧ n ≤ 31 ∧ grundausbildungAngestrebt = false) ∨ n = 57 then .ganz
  else match d with
    | .befristet => if (10 ≤ n ∧ n ≤ 12) ∨ n = 22 ∨ (81 ≤ n ∧ n ≤ 90) then .ganz else .keine
    | .unbestimmtProvisorisch => if n = 11 ∨ n = 12 then .teilweise else if 81 ≤ n ∧ n ≤ 90 then .ganz else .keine
    | .unbestimmtDefinitiv => if n = 11 ∨ n = 12 then .teilweise else .keine

example : ausgenommen .ganz (nichtAnwendbarAssistent .befristet · false false) =
      [10, 11, 12, 22, 25, 26, 27, 28, 29, 30, 31, 57, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90] ∧
    ausgenommen .teilweise (nichtAnwendbarAssistent .befristet · false false) = [48] ∧
    ausgenommen .ganz (nichtAnwendbarAssistent .unbestimmtProvisorisch · false false) =
      [25, 26, 27, 28, 29, 30, 31, 57, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90] ∧
    ausgenommen .teilweise (nichtAnwendbarAssistent .unbestimmtProvisorisch · false false) = [11, 12, 48] ∧
    ausgenommen .ganz (nichtAnwendbarAssistent .unbestimmtDefinitiv · false false) = [25, 26, 27, 28, 29, 30, 31, 57] ∧
    ausgenommen .teilweise (nichtAnwendbarAssistent .unbestimmtDefinitiv · false false) = [11, 12, 48] ∧
    ausgenommen .ganz (nichtAnwendbarAssistent .befristet · false true) = [10, 11, 12, 22, 57, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90] ∧
    ausgenommen .ganz (nichtAnwendbarAssistent .befristet · true false) = [47, 48] := by decide +kernel

example : vertragsdauerMonate 0 0 0 0 = 48 ∧ vertragsdauerMonate 1 30 0 0 = 73 ∧ vertragsdauerMonate 12 0 0 0 = 60 ∧ vertragsdauerMonate 48 0 0 0 = 84 ∧
    vertragsdauerMonate 12 30 0 0 = 84 ∧ vertragsdauerMonate 12 10 0 0 = 70 ∧ vertragsdauerMonate 12 10 5 0 = 75 ∧ vertragsdauerMonate 0 12 0 0 = 60 ∧
    vertragsdauerMonate 0 30 0 0 = 72 ∧ vertragsdauerMonate 0 3 4 0 = 55 ∧ vertragsdauerMonate 48 0 0 6 = 90 ∧ vertragsdauerMonate 0 30 0 6 = 78 := by decide

/-- § 189 Abs 1 bis 3: Höchstdauer (Monate) des befristeten Dienstverhältnisses bei Ärztinnen und Ärzten in Facharztausbildung: grundsätzlich bis ein
    Jahr nach Abschluss; höchstens sieben Jahre, in den Fällen des § 175 Abs 2 Z 1 zehn, Z 2 neun; beim Wechsel des Sonderfachs zehn, dreizehn
    oder zwölf Jahre. @key p189/abs1 @key p189/abs3 -/
def hoechstdauerFacharzt (verlaengerungZ1 verlaengerungZ2 sonderfachWechsel : Bool) : Nat :=
  if sonderfachWechsel then (if verlaengerungZ1 then 156 else if verlaengerungZ2 then 144 else 120)
  else (if verlaengerungZ1 then 120 else if verlaengerungZ2 then 108 else 84)

/-- § 189 Abs 1 Z 1: Das befristete Dienstverhältnis verlängert sich bis ein Jahr nach Abschluss der Facharztausbildung, begrenzt durch die Höchstdauer
    (`hoechstdauerFacharzt`); die vier Jahre des § 175 Abs 1 unterschreitet es nie, weil Z 1 nur verlängert. abschlussMonat gerechnet ab Beginn. -/
def dauerMitFacharzt (abschlussMonat : Nat) (z1 z2 wechsel : Bool) : Nat :=
  max 48 (min (abschlussMonat + 12) (hoechstdauerFacharzt z1 z2 wechsel))

/-- § 189 Abs 2: Beginnt die Facharztausbildung später, aber spätestens mit dem dritten Dienstjahr, zählen die Zeiten ohne Facharztausbildung als
    Verlängerungsgrund bis höchstens zwei Jahre. @key p189/abs2 -/
def verlaengerungSpaeterFacharzt (beginnFacharztMonat : Nat) : Option Nat :=
  if beginnFacharztMonat ≤ 24 then some beginnFacharztMonat else none

/-- § 189 Abs 5: Eine Entsendung im Rahmen der Facharztausbildung darf zwölf Monate nicht übersteigen. @key p189/abs5 -/
def entsendungFacharztZulaessig (monate : Nat) : Bool := decide (monate ≤ 12)

example : hoechstdauerFacharzt false false false = 84 ∧
    hoechstdauerFacharzt true false false = 120 ∧
    hoechstdauerFacharzt false true false = 108 ∧
    hoechstdauerFacharzt true false true = 156 ∧
    hoechstdauerFacharzt false true true = 144 ∧
    hoechstdauerFacharzt false false true = 120 ∧
    dauerMitFacharzt 60 false false false = 72 ∧ dauerMitFacharzt 30 false false false = 48 ∧
    dauerMitFacharzt 90 false false false = 84 ∧
    verlaengerungSpaeterFacharzt 24 = some 24 ∧
    verlaengerungSpaeterFacharzt 25 = none ∧
    verlaengerungSpaeterFacharzt 10 = some 10 ∧
    entsendungFacharztZulaessig 12 = true ∧
    entsendungFacharztZulaessig 13 = false := by decide

example : lehrGrenze .definitiv false false = (2, 4) ∧ lehrGrenze .definitiv false true = (2, 8) ∧ studienjahrAusgeglichen 4 4 (2, 4) = true ∧
    studienjahrAusgeglichen 4 5 (2, 4) = false := by decide

end AustrianLawLean.BDG.UniversitaetsAssistenten
