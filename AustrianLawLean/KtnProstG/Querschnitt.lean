/-!
# Kärntner Prostitutionsgesetz – K-PRG (Querschnitt: Bordellbewilligung, Abstand, Fristen, Strafrahmen)

Fassung: RIS, Kärntner Prostitutionsgesetz (K-PRG), LGBl. Nr. 58/1990 zuletzt geändert durch LGBl. Nr. 85/2013,
abgefragt am 15. Dezember 2026. Gesetzesnummer 10000126. Dokumentnummern: § 3 LKT40008307, § 4 LKT40008308,
§ 5 LKT40009546, § 6 LKT40009547, § 7 LKT40008311, § 8 LKT40008312, § 9 LKT40008313, § 10 LKT40009548,
§ 16 LKT40009550.

§ 3 Abs 1 lit a K-PRG: „Die Prostitution darf von Personen nicht angebahnt oder ausgeübt werden, die a) nicht
eigenberechtigt sind […]“

§ 5 Abs 4 Satz 1 K-PRG: „Die Bordellbewilligung nach Abs. 1 gilt als erteilt, wenn die Behörde nicht binnen
einer Entscheidungsfrist von sechs Monaten den Bescheid erlässt.“

§ 6 Abs 3 lit c K-PRG: Verlässlichkeit ist nicht gegeben, wenn „der Bewilligungswerber bereits mehr als zweimal
wegen einer Übertretung dieses Gesetzes oder vergleichbarer Gesetze anderer Länder bestraft wurde“.

§ 7 lit b K-PRG: „im Umkreis von 300 m um den beantragten Standort keine der folgenden Einrichtungen befindet:
Schulen, Kindergärten, Heime für Kinder oder Jugendliche, Jugendzentren, Sportstätten, Kinderspielplätze,
Gebäude, die religiösen Zwecken gewidmet sind, Amtsgebäude, Krankenhäuser, Sanatorien, Altenheime,
Pflegeheime, Erholungsheime, Kasernen“.

§ 7 lit h K-PRG: „sich der beantragte Standort nicht in einem Gebiet befindet, das im Flächenwidmungsplan der
Gemeinde als Bauland-Wohngebiet oder Bauland-Dorfgebiet ausgewiesen ist.“

§ 8 Abs 2 lit d Z 1 K-PRG: die Namen der Personen, die die Prostitution ausüben, „einen Tag vor Ausübung der
Prostitution“ dem Bürgermeister und der Behörde (§ 16) schriftlich bekannt zu geben.

§ 9 K-PRG: „Eine Bordellbewilligung erlischt, wenn der Betrieb des Bordells nicht innerhalb eines Jahres nach
dem Eintritt ihrer Rechtskraft aufgenommen oder für mehr als sechs Monate unterbrochen wird.“

§ 10 Abs 2 Satz 1 K-PRG: „hierüber ist jedoch binnen zwei Wochen ein schriftlicher Bescheid zu erlassen,
widrigenfalls die getroffene Maßnahme als aufgehoben gilt.“

§ 16 Abs 1 lit a K-PRG: „mit Geldstrafe von 1800 Euro bis zu 5400 Euro, im Wiederholungsfall mit Geldstrafe
von 3600 Euro bis 7200 Euro, wer ein Bordell (oder eine bordellähnliche Einrichtung) ohne Bewilligung oder
abweichend von der Bewilligung betreibt“; lit b: „mit Geldstrafe bis zu 1800 Euro, im Wiederholungsfall mit
Geldstrafe bis zu 3600 Euro“ für die Verstöße gegen §§ 3 Abs 1 lit a und Abs 2, § 8 Abs 1 und 2 und weitere.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Abgefragt: `ris.py judikatur` mit den Suchworten „Prostitution“ (VfGH, VwGH, LVwG) und „Bordellbewilligung“
  (VwGH, LVwG). In diesen Ergebnissen kommt das K-PRG nicht vor; zur Bordellbewilligung in anderen Ländern siehe
  die Vergleichsdatei `AustrianLawLean/LandesProstitution.lean`. Kein Rechtssatz zu § 3, § 5, § 7 oder § 16 K-PRG.

## Befunde

* **Das Kärntner Gesetz kennt eine Bewilligung statt einer Anzeige:** Ein Bordell darf nur mit Bewilligung
  betrieben werden (§ 4 Abs 1). Ein Standort, bei dem eine der genannten Einrichtungen höchstens 300 Meter
  entfernt ist, scheidet aus (§ 7 lit b; Lesart des Wortes „Umkreis“). Im Modell ist das ein fester Grenzwert: bei 300 m ist der Standort
  noch im Umkreis, bei 301 m nicht mehr (`abstand_grenze`).
* **Die Genehmigung gilt nach sechs Monaten als erteilt (§ 5 Abs 4)**, die Frist ist länger als die drei Monate
  der Steiermark und gilt für die Bordellbewilligung selbst (`fiktion_grenze`).
* **Die Strafen für den Betrieb ohne Bewilligung (§ 16 Abs 1 lit a) sind die höchsten des Gesetzes:** bis
  5.400 Euro, bei Wiederholung bis 7.200 Euro, mit Untergrenzen; alle anderen Verstöße nach lit b sind nur
  nach oben begrenzt (`mindeststrafe_nur_ohne_bewilligung`).
* **Der Bordellinhaber muss die Namen der Ausübenden spätestens einen Tag vorher bekanntgeben (§ 8 Abs 2 lit d Z 1;
  Lesart)**, die Frist ist anders gebaut als die Wiener Wochenfrist (`meldung_ein_tag_grenze`).

## Nicht modelliert

* „Eigenberechtigt“ ist im K-PRG nicht definiert. Das Modell liest es als Volljährigkeit nach § 21 Abs 2 ABGB
  (achtzehn vollendete Lebensjahre) und nimmt Sachwalterschaft und Beschränkungen nach § 21 Abs 1 ABGB nicht auf
  (Lesart, `eigenberechtigt`).
* § 3 Abs 1 lit b (Gesundheitsausweis) und § 8 Abs 1 (Untersuchungsvermerk, AIDS-Test) als Tatsachen; die
  Ausweispflicht selbst ist hier nicht geprüft.
* § 6 Abs 3 lit b (bisheriges Verhalten als Wertung), § 6 Abs 4 und 5 (Geschäftsführer und verantwortliche
  Personen), § 4 Abs 3 und 4 (Antragsinhalt, Belege), § 5 Abs 2 (Befristung und Auflagen), § 7 lit a und c bis g
  (Gemeindeverbot, Wohnwagen, Nachbarschaft, Gebäudenutzung, Hygiene), § 11 (Änderungen), § 12 (Gemeinderatsverordnung), § 13 und § 14 (Überwachung, Bundespolizei), § 10 Abs 1 (Schließung)
  außer der Zuordnung im Dateikopf.
* § 16 Abs 1 lit b Z 1 bis 5 im Einzelnen sowie § 16 Abs 2 (Versuch) und Abs 3 (Auskunftsverweigerung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KtnProstG

/-- Lesart zu § 3 Abs 1 lit a K-PRG („nicht eigenberechtigt“): vollendete Lebensjahre als Eingabe; eigenberechtigt
ist, wer achtzehn Jahre vollendet hat (§ 21 Abs 2 ABGB). Sachwalterschaft wird nicht geprüft. -/
def eigenberechtigt (vollendeteJahre : Nat) : Bool := decide (18 ≤ vollendeteJahre)

/-- Grenze der Eigenberechtigung (Lesart): nicht eigenberechtigt bei 17, eigenberechtigt bei 18. -/
theorem eigenberechtigt_grenze : eigenberechtigt 17 = false ∧ eigenberechtigt 18 = true := by decide

/-- § 7 lit b K-PRG: im Umkreis von 300 m keine der genannten Einrichtungen. Eingabe ist die Entfernung zur
nächsten Einrichtung in Metern; die Einrichtung liegt im Umkreis, wenn sie höchstens 300 m entfernt ist
(Lesart des Wortes „Umkreis“). Ergebnis ist `true`, wenn der Abstand ausreicht. -/
def abstandAusreichend (meterZurNaechstenEinrichtung : Nat) : Bool :=
  decide (300 < meterZurNaechstenEinrichtung)

theorem abstand_grenze :
    abstandAusreichend 300 = false ∧ abstandAusreichend 301 = true := by decide

/-- Verlässlichkeit (§ 6 Abs 3 K-PRG), soweit modelliert: lit a (Verurteilung wegen einschlägiger Straftat, nicht
getilgt) und lit c (mehr als zweimal bestraft). Ob lit b (bisheriges Verhalten) vorliegt, ist eine Wertung und
bleibt hier außen vor. `true` heißt: einer der beiden modellierten Ausschlussgründe greift. -/
def verlaesslichkeitAusgeschlossen (einschlaegigVerurteilt : Bool) (uebertretungenBisher : Nat) : Bool :=
  einschlaegigVerurteilt || decide (2 < uebertretungenBisher)

/-- Grenze § 6 Abs 3 lit c: zwei frühere Strafen sind noch zulässig, die dritte schließt aus. -/
theorem verlaesslichkeit_grenze :
    verlaesslichkeitAusgeschlossen false 2 = false ∧ verlaesslichkeitAusgeschlossen false 3 = true := by decide

/-- Standort einer Bordellbewilligung (§ 7 K-PRG), soweit modelliert: lit a (kein Gemeindeverbot), lit b (Abstand),
lit c (kein Wohnwagen, Mobilheim oder Zelt), lit h (kein Bauland-Wohn- oder Dorfgebiet). Die übrigen lits d bis g
sind Wertungen und fehlen; ein `true` heißt nur, dass die modellierten Kriterien erfüllt sind. -/
structure Standort where
  /-- § 7 lit a: Gemeinde hat für den Standort ein Verbot nach § 12 erlassen. -/
  gemeindeVerbot : Bool
  /-- § 7 lit b: Entfernung zur nächsten Einrichtung in Metern. -/
  meterZurEinrichtung : Nat
  /-- § 7 lit c: Betrieb in Wohnwagen, Wohnmobil, Mobilheim, Zelt. -/
  mobil : Bool
  /-- § 7 lit h: Bauland-Wohngebiet oder Bauland-Dorfgebiet im Flächenwidmungsplan. -/
  baulandWohnOderDorf : Bool

/-- Die modellierten Kriterien des § 7 K-PRG. -/
def Standort.modelliertErfuellt (s : Standort) : Bool :=
  !s.gemeindeVerbot && abstandAusreichend s.meterZurEinrichtung && !s.mobil && !s.baulandWohnOderDorf

/-- Nicht-Leerheit: ein Standort am Stadtrand mit 500 m Abstand erfüllt die modellierten Kriterien. -/
example : (Standort.mk false 500 false false).modelliertErfuellt = true := by decide

/-- Nicht-Leerheit: ein Standort im Bauland-Wohngebiet scheidet aus, auch bei großem Abstand. -/
example : (Standort.mk false 800 false true).modelliertErfuellt = false := by decide

/-- § 8 Abs 2 lit d Z 1 K-PRG: „einen Tag vor Ausübung“. Eingabe: Tage vor der Ausübung. Lesart: die Bekanntgabe
muss spätestens einen Tag vorher erfolgen (ein Tag vorher genügt, das Gesetz nennt keine Obergrenze). -/
def meldungRechtzeitig (tageVorAusuebung : Nat) : Bool := decide (1 ≤ tageVorAusuebung)

theorem meldung_ein_tag_grenze :
    meldungRechtzeitig 1 = true ∧ meldungRechtzeitig 0 = false := by decide

/-- § 5 Abs 4 K-PRG (Fiktion): die Bordellbewilligung gilt als erteilt, wenn in sechs Monaten kein Bescheid ergeht. -/
def fiktionErteilt (monateSeitAntrag : Nat) (bescheidErgangen : Bool) : Bool :=
  !bescheidErgangen && decide (6 ≤ monateSeitAntrag)

theorem fiktion_grenze :
    fiktionErteilt 6 false = true ∧ fiktionErteilt 5 false = false ∧ fiktionErteilt 6 true = false := by
  decide

/-- § 9 K-PRG: Erlöschen nach einem Jahr ohne Aufnahme oder bei mehr als sechs Monaten Unterbrechung.
Gezählt in ganzen Monaten (Lesart). -/
def erloescht (monateBisAufnahme monateUnterbrochen : Nat) : Bool :=
  decide (12 < monateBisAufnahme) || decide (6 < monateUnterbrochen)

theorem erloeschen_grenze :
    erloescht 12 0 = false ∧ erloescht 13 0 = true ∧ erloescht 0 6 = false ∧ erloescht 0 7 = true := by
  decide

/-- § 10 Abs 2 K-PRG: der Bescheid über eine Sofortmaßnahme ist binnen zwei Wochen zu erlassen (Tage). -/
def bescheidInFrist (tageSeitMassnahme : Nat) : Bool := decide (tageSeitMassnahme ≤ 14)

theorem bescheid_grenze : bescheidInFrist 14 = true ∧ bescheidInFrist 15 = false := by decide

/-- Tat nach § 16 K-PRG, mit Höchst- und Untergrenze in Euro. -/
inductive Tat where
  /-- § 16 Abs 1 lit a: Bordell (oder bordellähnliche Einrichtung) ohne Bewilligung oder abweichend davon. -/
  | bordellOhneBewilligung
  /-- § 16 Abs 1 lit b: sonstige Verstöße (Auswahl). -/
  | sonstigerVerstoss
  deriving DecidableEq, Repr

/-- Höchststrafe in Euro; `wiederholt` ist die Tatsache einer früheren Bestrafung. -/
def Tat.hoechststrafe : Tat → Bool → Nat
  | .bordellOhneBewilligung, false => 5400
  | .bordellOhneBewilligung, true => 7200
  | .sonstigerVerstoss, false => 1800
  | .sonstigerVerstoss, true => 3600

/-- Untergrenze: nur für den Bordellbetrieb ohne Bewilligung genannt; für sonstige Verstöße „bis zu“ (`none`). -/
def Tat.mindeststrafe : Tat → Bool → Option Nat
  | .bordellOhneBewilligung, false => some 1800
  | .bordellOhneBewilligung, true => some 3600
  | .sonstigerVerstoss, _ => none

/-- Nicht-Leerheit: Betrieb ohne Bewilligung im Wiederholungsfall zwischen 3.600 und 7.200 Euro. -/
example : Tat.bordellOhneBewilligung.mindeststrafe true = some 3600 ∧
    Tat.bordellOhneBewilligung.hoechststrafe true = 7200 := by decide

/-- Befund: Untergrenzen gibt es nur beim Bordellbetrieb ohne Bewilligung. -/
theorem mindeststrafe_nur_ohne_bewilligung :
    Tat.sonstigerVerstoss.mindeststrafe false = none ∧ Tat.sonstigerVerstoss.mindeststrafe true = none := by
  decide

/-- Die Wiederholung hebt die Höchststrafe beider Tatbestände an. -/
theorem wiederholung_hoeher :
    Tat.bordellOhneBewilligung.hoechststrafe false < Tat.bordellOhneBewilligung.hoechststrafe true ∧
    Tat.sonstigerVerstoss.hoechststrafe false < Tat.sonstigerVerstoss.hoechststrafe true := by decide

end AustrianLawLean.KtnProstG
