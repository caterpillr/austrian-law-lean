import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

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

§ 9 Satz 1 K-PRG: „Eine Bordellbewilligung erlischt, wenn der Betrieb des Bordells nicht innerhalb eines Jahres nach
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
  entfernt ist, scheidet aus (§ 7 lit b; Lesart des Wortes „Umkreis“, `abstand_grenze`: bei 300 m noch im Umkreis, bei 301 m nicht mehr). Ist der
  Abstand nicht angegeben, ist das Ergebnis `offen`, nie „ausreichend“ (`abstand_unbekannt`).
* **Die Genehmigung gilt nach sechs Monaten als erteilt (§ 5 Abs 4 Satz 1)**; die Frist ist länger als die drei Monate der Steiermark und
  gilt für die Bordellbewilligung selbst. Satz 2 erklärt §§ 9 und 10 K-DLG für sinngemäß anwendbar; der Text dieser Vorschriften ist im
  Modell nicht gelesen, ihre Voraussetzungen kommen als Wertung `kdlgVoraussetzungen` (offen) in die Rechnung. Eine Fiktion ohne
  diese Wertung gibt es nicht: ohne sie ist das Ergebnis höchstens `offen` (`fiktion_grenze`, `fiktion_kdlg_nie_ja`).
* **Strafen (§ 16 Abs 1 lit a):** Der Betrieb ohne Bewilligung kostet bis 5.400 Euro, bei Wiederholung bis 7.200 Euro,
  mit Untergrenzen. Im Modell steht für lit b nur der Platzhalter `sonstigerVerstoss` mit den Beträgen „bis zu 1800 Euro“
  und „bis zu 3600 Euro“ ohne Untergrenze; verglichen sind nur diese beiden Tatbestände (Vergleich der Beträge des Wortlauts: `ohne_bewilligung_hoeher_als_sonstige`,
  `mindeststrafe_nur_ohne_bewilligung` entfalten nur die Tabelle). Ob lit a die höchsten Strafen des ganzen Gesetzes enthält, sagt das Modell nicht
  (andere Absätze sind nicht geprüft).
* **Der Bordellinhaber muss die Namen der Ausübenden spätestens einen Tag vorher bekanntgeben (§ 8 Abs 2 lit d Z 1)**: eine zurückgerechnete
  Frist; wo das rechnerische Ende auf einen freien Tag fällt, ist offen, ob es auf den vorangehenden Werktag rückt (`Grundlagen.Fristende`,
  `meldung_ein_tag_grenze`). Die Frist ist anders gebaut als die Wiener Wochenfrist.

## Nicht modelliert

* „Eigenberechtigt“ ist im K-PRG nicht definiert. Das Modell liest es als Volljährigkeit nach § 21 Abs 2 ABGB
  (achtzehn vollendete Lebensjahre) und nimmt Sachwalterschaft und Beschränkungen nach § 21 Abs 1 ABGB nicht auf
  (Lesart, `eigenberechtigt`).
* § 3 Abs 1 lit b (Gesundheitsausweis) und § 8 Abs 1 (Untersuchungsvermerk, AIDS-Test) als Tatsachen; die
  Ausweispflicht selbst ist hier nicht geprüft.
* § 1 (Geltungsbereich: die der Öffentlichkeit gegenüber in Erscheinung tretende Prostitution) und § 2 (Begriffe, Bordell: mehr als
  eine Person); das Modell setzt voraus, dass das Gesetz anwendbar ist.
* § 6 Abs 1 und 1a (Staatsbürgerschaft, Sitz), § 6 Abs 3 lit b (bisheriges Verhalten als Wertung), § 6 Abs 4 und 5 (Geschäftsführer und verantwortliche
  Personen), § 4 Abs 3 und 4 (Antragsinhalt, Belege), § 5 Abs 1 bis 3 (Erteilung, Befristung und Auflagen, Verständigung), § 7 lit d bis g
  (Nachbarschaft, dörflicher Charakter, Gebäudenutzung, Hygiene; Wertungen), § 11 (Änderungen), § 12 (Gemeinderatsverordnung), § 13 und § 14 (Überwachung, Bundespolizei), § 15 (Behörde), § 10 Abs 1 (Schließung)
  außer der Zuordnung im Dateikopf.
* § 17 (Inkrafttreten 1990, Übergang für damals bestehende Bordelle) und die Übergangsbestimmungen der Novellen: Art II Abs 2 der Novelle
  LGBl. Nr. 105/2012 lässt die damals rechtskräftigen Bordellbewilligungen von der Änderung des § 7 lit b und h unberührt, Abs 3 nimmt
  die damals anhängigen Verfahren von § 5 Abs 4 aus. Das Modell prüft neue Bewilligungen nach dem geltenden Text; für solche
  Altbewilligungen gilt `Standort.modelliertErfuellt` nicht.
* § 9 Satz 2 (vorherige Anzeige der Unterbrechung und der beabsichtigten Wiederaufnahme).
* § 16 Abs 1 lit b Z 1 bis 5 im Einzelnen sowie § 16 Abs 2 (Versuch) und Abs 3 (Auskunftsverweigerung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5 Abs 4, 6 Abs 3, 7 lit a bis c und h, 8 Abs 2 lit d, 9, 10 Abs 2, 16 K-PRG, § 21 Abs 2 ABGB (Lesart) | `eigenberechtigt_grenze`, `abstand_grenze`, `verlaesslichkeit_grenze`, `meldung_ein_tag_grenze`, `fiktion_kdlg_nie_ja`, `erloeschen_grenze`, `bescheid_grenze`

namespace AustrianLawLean.KtnProstG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Lesart zu § 3 Abs 1 lit a K-PRG („nicht eigenberechtigt“): vollendete Lebensjahre als Eingabe; eigenberechtigt
ist, wer achtzehn Jahre vollendet hat (§ 21 Abs 2 ABGB). Sachwalterschaft wird nicht geprüft. -/
def eigenberechtigt (vollendeteJahre : Nat) : Bool := decide (18 ≤ vollendeteJahre)

/-- Grenze der Eigenberechtigung (Lesart): nicht eigenberechtigt bei 17, eigenberechtigt bei 18. -/
theorem eigenberechtigt_grenze : eigenberechtigt 17 = false ∧ eigenberechtigt 18 = true := by decide

/-- § 7 lit b K-PRG: im Umkreis von 300 m keine der genannten Einrichtungen. Eingabe ist die Entfernung zur
nächsten Einrichtung in Metern (`none`: nicht angegeben); die Einrichtung liegt im Umkreis, wenn sie höchstens 300 m entfernt ist
(Lesart des Wortes „Umkreis“). Ergebnis `ja`, wenn der Abstand ausreicht; ohne Angabe `offen`. -/
def abstandAusreichend (meterZurNaechstenEinrichtung : Option Nat) : Wertung :=
  match meterZurNaechstenEinrichtung with
  | none => .offen
  | some m => Wertung.ofBool (decide (300 < m))

theorem abstand_grenze :
    abstandAusreichend (some 300) = .nein ∧ abstandAusreichend (some 301) = .ja := by decide

/-- Ohne Angabe des Abstands ist der Abstand weder ausreichend noch unzureichend (entfaltet die Definition). -/
theorem abstand_unbekannt : abstandAusreichend none = .offen := rfl

/-- Verlässlichkeit (§ 6 Abs 3 K-PRG), soweit modelliert: lit a (Verurteilung wegen einschlägiger Straftat, nicht
getilgt) und lit c (mehr als zweimal bestraft). Ob lit b (bisheriges Verhalten) vorliegt, ist eine Wertung und
bleibt hier außen vor. `true` heißt: einer der beiden modellierten Ausschlussgründe greift; `false` heißt nicht, dass die Person
verlässlich ist (lit b und die Grundregel des Abs 3 Satz 1 sind nicht geprüft). -/
def verlaesslichkeitAusgeschlossen (einschlaegigVerurteilt : Bool) (uebertretungenBisher : Nat) : Bool :=
  einschlaegigVerurteilt || decide (2 < uebertretungenBisher)

/-- Grenze § 6 Abs 3 lit c: zwei frühere Strafen sind noch zulässig, die dritte schließt aus; lit a schließt für sich aus. -/
theorem verlaesslichkeit_grenze :
    verlaesslichkeitAusgeschlossen false 2 = false ∧ verlaesslichkeitAusgeschlossen false 3 = true ∧
    verlaesslichkeitAusgeschlossen true 0 = true := by decide

/-- Standort einer Bordellbewilligung (§ 7 K-PRG), soweit modelliert: lit a (kein Gemeindeverbot), lit b (Abstand),
lit c (kein Wohnwagen, Mobilheim oder Zelt), lit h (kein Bauland-Wohn- oder Dorfgebiet). Die übrigen lits d bis g
sind Wertungen und fehlen; ein `ja` heißt nur, dass die modellierten Kriterien erfüllt sind. -/
structure Standort where
  /-- § 7 lit a: Gemeinde hat für den Standort ein Verbot nach § 12 erlassen. -/
  gemeindeVerbot : Bool
  /-- § 7 lit b: Entfernung zur nächsten Einrichtung in Metern (`none`: nicht angegeben). -/
  meterZurEinrichtung : Option Nat
  /-- § 7 lit c: Betrieb in Wohnwagen, Wohnmobil, Mobilheim, Zelt. -/
  mobil : Bool
  /-- § 7 lit h: Bauland-Wohngebiet oder Bauland-Dorfgebiet im Flächenwidmungsplan. -/
  baulandWohnOderDorf : Bool

/-- Die modellierten Kriterien des § 7 K-PRG. Ein feststehender Ausschluss (Gemeindeverbot, mobil, Wohn- oder Dorfgebiet, Abstand
höchstens 300 m) ergibt `nein`, auch wenn der Abstand sonst offen wäre; ohne Angabe des Abstands ist der Rest `offen`. -/
def Standort.modelliertErfuellt (s : Standort) : Wertung :=
  Wertung.und (Wertung.ofBool (!s.gemeindeVerbot && !s.mobil && !s.baulandWohnOderDorf))
    (abstandAusreichend s.meterZurEinrichtung)

/-- Nicht-Leerheit: ein Standort am Stadtrand mit 500 m Abstand erfüllt die modellierten Kriterien. -/
example : (Standort.mk false (some 500) false false).modelliertErfuellt = .ja := by decide

/-- Nicht-Leerheit: ein Standort im Bauland-Wohngebiet scheidet aus, auch bei großem Abstand oder unbekanntem Abstand. -/
example : (Standort.mk false (some 800) false true).modelliertErfuellt = .nein := by decide
example : (Standort.mk false none false true).modelliertErfuellt = .nein := by decide

/-- Ohne Angabe des Abstands bleibt ein sonst unbeanstandeter Standort `offen`. -/
example : (Standort.mk false none false false).modelliertErfuellt = .offen := by decide

/-- § 8 Abs 2 lit d Z 1 K-PRG: „einen Tag vor Ausübung“. Eingaben: der Tag der Ausübung und der Tag der Bekanntgabe. Das ist eine
zurückgerechnete Frist: das rechnerische Ende ist der Tag vor der Ausübung; fällt es auf einen freien Tag, ist offen, ob es auf den
vorangehenden Werktag rückt (`Fristfunktion.rueckwaerts`; der vorangehende Werktag zählt den Samstag mit, Lesart nach § 903 ABGB, beide Lesarten sind dort `offen`). Das Gesetz nennt keine Obergrenze, früher ist immer rechtzeitig. -/
def meldungRechtzeitig (ausuebung bekanntgabe : Datum) : Wertung :=
  (Fristende.Fristfunktion.rueckwaerts.ende (Fristende.argKalender .offen) (ausuebung.toTag - 1)).rechtzeitig bekanntgabe.toTag

/-- Grenzen: Ausübung am Mittwoch, 10. 3. 2027: Bekanntgabe am 9. 3. `ja`, am 10. 3. `nein`. Ausübung am Montag, 8. 3. 2027 (der Vortag ist
Sonntag, 7. 3.; der vorangehende Werktag ist Samstag, 6. 3. nach § 903 ABGB): Bekanntgabe am Samstag, 6. 3. `ja`, am Sonntag, 7. 3. `offen`,
am Montag, 8. 3. `nein`. -/
theorem meldung_ein_tag_grenze :
    meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .nein ∧
    meldungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 6⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 7⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ = .nein := by decide +kernel

/-- § 5 Abs 4 K-PRG: Die Bordellbewilligung gilt als erteilt, wenn die Behörde nicht binnen einer Entscheidungsfrist von sechs Monaten den
Bescheid erlässt. Eingaben: der Tag des Antrags (Beginn der Frist: der Gesetzestext nennt keinen anderen), der Tag eines Bescheids (`none`: keiner),
der heutige Tag und `kdlgVoraussetzungen` (Satz 2: §§ 9 und 10 K-DLG gelten sinngemäß; deren Voraussetzungen sind nicht modelliert, Wertung). -/
def fiktionErteilt (antrag : Datum) (bescheidAm : Option Datum) (heute : Datum) (kdlgVoraussetzungen : Wertung) : Wertung :=
  Wertung.und kdlgVoraussetzungen
    (Wertung.nicht (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate antrag 6) (bescheidAm.getD heute)))

/-- Grenzen: Antrag am Montag, 8. 3. 2027; die Frist endet Mittwoch, 8. 9. Am 8. 9. noch keine Fiktion (`nein`), am 9. 9. `ja`; ein Bescheid am
8. 9. schließt sie aus. -/
theorem fiktion_grenze :
    fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 9, 8⟩ .ja = .nein ∧
    fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 9, 9⟩ .ja = .ja ∧
    fiktionErteilt ⟨2027, 3, 8⟩ (some ⟨2027, 9, 8⟩) ⟨2027, 9, 30⟩ .ja = .nein := by decide +kernel

/-- Für jeden Antrag, jeden Bescheidtag und jeden Tag: Bleiben die Voraussetzungen der §§ 9 und 10 K-DLG offen, ist die Fiktion nie `ja`;
sind sie ausgeschlossen, tritt sie nie ein. -/
theorem fiktion_kdlg_nie_ja (a : Datum) (b : Option Datum) (h : Datum) :
    fiktionErteilt a b h .offen ≠ .ja ∧ fiktionErteilt a b h .nein = .nein := by
  unfold fiktionErteilt
  generalize Wertung.nicht (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate a 6) (b.getD h)) = x
  cases x <;> simp [Wertung.und]

/-- Zwei Einzelfälle zur Fiktion ohne geklärte Voraussetzungen der §§ 9 und 10 K-DLG (Allsatz: `fiktion_kdlg_nie_ja`). -/
theorem fiktion_kdlg_offen :
    fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 9, 9⟩ .offen = .offen ∧
    fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 9, 9⟩ .nein = .nein := by decide +kernel

/-- § 9 Satz 1 K-PRG: Erlöschen nach einem Jahr ohne Aufnahme oder bei mehr als sechs Monaten Unterbrechung; wie § 8 Abs 1 Stmk ProstG
gerechnet: das Jahr mit `Datum.plusMonate` und offener Verschiebung des Fristendes, die Unterbrechung vom ersten Tag an (Lesart der Zählweise; Verschiebung des Endes offen). -/
def erloschen (rechtskraft : Datum) (aufnahme unterbrochenSeit : Option Datum) (heute : Datum) : Wertung :=
  let ende := Datum.plusMonate rechtskraft 12
  let aufnahmeVersaeumt : Wertung :=
    Wertung.nicht (Fristende.rechtzeitigMitOderOhneVerschiebung ende (aufnahme.getD heute))
  let unterbrochenZuLang : Wertung :=
    match unterbrochenSeit with
    | none => .nein
    | some u => Wertung.nicht (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate u 6) heute)
  Wertung.oder aufnahmeVersaeumt unterbrochenZuLang

/-- Grenzen wie in der Steiermark: Rechtskraft am 4. 1. 2027, Jahresende 4. 1. 2028 (Dienstag): am 4. 1. nicht erloschen, am 5. 1. ja; eine
Unterbrechung ab 4. 1. 2027 ist am 4. 7. 2027 genau sechs Monate alt (nicht erloschen), am Montag, 5. 7. `offen` (das Ende, Sonntag 4. 7., rückt eventuell auf den 5. 7.), am 6. 7. „mehr als sechs Monate“. -/
theorem erloeschen_grenze :
    erloschen ⟨2027, 1, 4⟩ none none ⟨2028, 1, 4⟩ = .nein ∧ erloschen ⟨2027, 1, 4⟩ none none ⟨2028, 1, 5⟩ = .ja ∧
    erloschen ⟨2027, 1, 4⟩ (some ⟨2027, 1, 5⟩) (some ⟨2027, 1, 4⟩) ⟨2027, 7, 4⟩ = .nein ∧
    erloschen ⟨2027, 1, 4⟩ (some ⟨2027, 1, 5⟩) (some ⟨2027, 1, 4⟩) ⟨2027, 7, 5⟩ = .offen ∧
    erloschen ⟨2027, 1, 4⟩ (some ⟨2027, 1, 5⟩) (some ⟨2027, 1, 4⟩) ⟨2027, 7, 6⟩ = .ja := by decide +kernel

/-- § 10 Abs 2 Satz 1 K-PRG: über die Sofortmaßnahme ist „binnen zwei Wochen“ ein schriftlicher Bescheid zu erlassen, „widrigenfalls die
getroffene Maßnahme als aufgehoben gilt“. Eingaben: Tag der Maßnahme und Tag des Bescheids. `ja`: rechtzeitig (die Maßnahme bleibt). -/
def bescheidInFrist (massnahme bescheid : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage massnahme 14) bescheid

/-- Grenzen: Maßnahme am Mittwoch, 3. 3. 2027: der Bescheid am 17. 3. `ja`, am 18. 3. `nein`. -/
theorem bescheid_grenze :
    bescheidInFrist ⟨2027, 3, 3⟩ ⟨2027, 3, 17⟩ = .ja ∧ bescheidInFrist ⟨2027, 3, 3⟩ ⟨2027, 3, 18⟩ = .nein := by
  decide +kernel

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

/-- Untergrenzen gibt es nur beim Bordellbetrieb ohne Bewilligung (entfaltet die Definition `Tat.mindeststrafe`; „bis zu“ in lit b). -/
theorem mindeststrafe_nur_ohne_bewilligung :
    Tat.sonstigerVerstoss.mindeststrafe false = none ∧ Tat.sonstigerVerstoss.mindeststrafe true = none := by
  decide

/-- Befund (nur die beiden modellierten Tatbestände): Der Betrieb ohne Bewilligung hat höhere Höchststrafen als der Platzhalter
`sonstigerVerstoss` (lit b), mit und ohne Wiederholung. -/
theorem ohne_bewilligung_hoeher_als_sonstige (w : Bool) :
    Tat.sonstigerVerstoss.hoechststrafe w < Tat.bordellOhneBewilligung.hoechststrafe w := by
  cases w <;> decide

/-- Die Wiederholung hebt die Höchststrafe beider Tatbestände an (Vergleich der eingetragenen Beträge, entfaltet die Definition). -/
theorem wiederholung_hoeher :
    Tat.bordellOhneBewilligung.hoechststrafe false < Tat.bordellOhneBewilligung.hoechststrafe true ∧
    Tat.sonstigerVerstoss.hoechststrafe false < Tat.sonstigerVerstoss.hoechststrafe true := by decide

end AustrianLawLean.KtnProstG
