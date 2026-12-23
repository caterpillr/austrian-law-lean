import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.LandesProstitution.Gemeinsam

/-!
# Kärntner Prostitutionsgesetz – K-PRG (Querschnitt: Bordellbewilligung, Abstand, Fristen, Strafrahmen)

Fassung: RIS, Kärntner Prostitutionsgesetz (K-PRG), LGBl. Nr. 58/1990 zuletzt geändert durch LGBl. Nr. 85/2013,
abgefragt am 20. Dezember 2026. Gesetzesnummer 10000126. Dokumentnummern: § 3 LKT40008307, § 4 LKT40008308,
§ 5 LKT40009546, § 6 LKT40009547, § 7 LKT40008311, § 8 LKT40008312, § 9 LKT40008313, § 10 LKT40009548,
§ 16 LKT40009550, § 17 mit Übergangsrecht LKT12001598.

§ 3 Abs 1 lit a K-PRG: „Die Prostitution darf von Personen nicht angebahnt oder ausgeübt werden, die a) nicht
eigenberechtigt sind […]“ Der Absatz ist vollständig gelesen: lit b (kein Ausweis nach der Verordnung BGBl. Nr. 314/1974) ist der einzige
andere Grund; pflegschaftsbehördliche Bedenken nennt § 3 Abs 1 nicht.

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

Art. II Abs 2 der Novelle LGBl. Nr. 105/2012 (Übergangsrecht, im RIS unter § 17 K-PRG): „Im Zeitpunkt des Inkrafttretens dieses Gesetzes rechtskräftige Bordellbewilligungen aufgrund der bisher geltenden Rechtsvorschriften bleiben von der Änderung des § 7 lit. b (Art. I Z 12) und § 7 lit. h (Art. I Z 13) unberührt.“ Für ein Bordell, das nach dem Inkrafttreten eine Bewilligung nach § 11 braucht, gilt weiter: „findet § 7 lit. h in der Fassung des Art. I Z 13 keine Anwendung, es sei denn, die Änderung des Betriebes bezweckt eine Anhebung der Höchstzahl der Personen, die im Bordell die Prostitution ausüben dürfen.“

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
  betrieben werden (§ 4 Abs 1). Eine der genannten Einrichtungen im Umkreis von 300 Metern schließt den Standort aus (§ 7 lit b). Ob eine Einrichtung genau
  300 Meter entfernt noch im Umkreis liegt, sagt der Text nicht: Das Modell führt diese Lesart als Eingabe. Bei 299 m ist der Abstand zu knapp,
  bei 301 m reicht er, genau bei 300 m gilt die Lesart, sonst `offen` (`ktn_abstand_grenze`). Ist der Abstand nicht angegeben, ist das Ergebnis `offen`,
  nie „ausreichend“.
* **Die Genehmigung gilt nach sechs Monaten als erteilt (§ 5 Abs 4 Satz 1)**; die Frist ist länger als die drei Monate der Steiermark und
  gilt für die Bordellbewilligung selbst. Satz 2 erklärt §§ 9 und 10 K-DLG für sinngemäß anwendbar; der Text dieser Vorschriften ist im
  Modell nicht gelesen, ihre Voraussetzungen kommen als Wertung (Eingabe zu den Voraussetzungen des K-DLG, Voreinstellung offen) in die Rechnung. Eine Fiktion ohne
  diese Wertung gibt es nicht: ohne sie ist das Ergebnis höchstens `offen` (`ktn_fiktion_grenze`, `fiktion_kdlg_nie_ja`).
* **Altbewilligungen (Art II Abs 2 der Novelle 105/2012):** Für rechtskräftige Bordellbewilligungen von vor dem Inkrafttreten gelten die Änderungen von § 7 lit b
  und h nicht. Das Modell führt das als Tatsache im Standort (Feld ‚Altbewilligung‘): Dann rechnet es lit b nicht (die frühere Fassung ist nicht
  modelliert, das Ergebnis dort `offen`) und lit h nur, wenn die Änderung des Betriebs die Höchstzahl der Ausübenden anhebt (`ktn_altbewilligung_grenze`).
* **Strafen (§ 16 Abs 1 lit a):** Der Betrieb ohne Bewilligung kostet bis 5.400 Euro, bei Wiederholung bis 7.200 Euro,
  mit Untergrenzen. Im Modell steht für lit b nur der Platzhalter ‚sonstiger Verstoß‘ mit den Beträgen „bis zu 1800 Euro“
  und „bis zu 3600 Euro“ ohne Untergrenze; verglichen sind nur diese beiden Tatbestände (`ohne_bewilligung_hoeher_als_sonstige`). Ob lit a die höchsten Strafen des ganzen Gesetzes enthält, sagt das Modell nicht
  (andere Absätze sind nicht geprüft).
* **Der Bordellinhaber muss die Namen der Ausübenden spätestens einen Tag vorher bekanntgeben (§ 8 Abs 2 lit d Z 1)**: eine zurückgerechnete
  Frist gegenüber dem Bürgermeister und der Behörde; wo das rechnerische Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder
  24. Dezember fällt, ist offen, ob § 33 Abs 2 AVG sie auf den vorangehenden nicht freien Tag rückt (`Grundlagen.Fristende`, Annahme 11,
  `meldung_ein_tag_grenze`). Die Frist ist anders gebaut als die Wiener Wochenfrist.

## Nicht modelliert

* „Eigenberechtigt“ ist im K-PRG nicht definiert. Das Modell liest es als Volljährigkeit nach § 21 Abs 2 ABGB (achtzehn vollendete Lebensjahre,
  gerechnet aus Geburtstag und Stichtag) ohne Beschränkung der Handlungsfähigkeit, etwa durch eine Erwachsenenvertretung, aber nur, wenn
  die Lesart als Eingabe ‚ja‘ lautet; sonst bleibt das Ergebnis `offen` (`eigenberechtigt`, `eigenberechtigt_grenze`).
* § 3 Abs 1 lit b (Gesundheitsausweis) und § 8 Abs 1 (Untersuchungsvermerk, AIDS-Test) als Tatsachen; die
  Ausweispflicht selbst ist hier nicht geprüft.
* § 1 (Geltungsbereich: die der Öffentlichkeit gegenüber in Erscheinung tretende Prostitution) und § 2 (Begriffe, Bordell: mehr als
  eine Person); das Modell setzt voraus, dass das Gesetz anwendbar ist.
* § 6 Abs 1 und 1a (Staatsbürgerschaft, Sitz), § 6 Abs 3 lit b (bisheriges Verhalten als Wertung), § 6 Abs 4 und 5 (Geschäftsführer und verantwortliche
  Personen), § 4 Abs 3 und 4 (Antragsinhalt, Belege), § 5 Abs 1 bis 3 (Erteilung, Befristung und Auflagen, Verständigung), § 7 lit d bis g
  (Nachbarschaft, dörflicher Charakter, Gebäudenutzung, Hygiene; Wertungen), § 11 (Änderungen), § 12 (Gemeinderatsverordnung), § 13 und § 14 (Überwachung, Bundespolizei), § 15 (Behörde), § 10 Abs 1 (Schließung)
  außer der Zuordnung im Dateikopf.
* § 17 (Inkrafttreten 1990, Übergang für damals bestehende Bordelle) und die Übergangsbestimmungen der Novellen, soweit nicht oben als Altbewilligung geführt:
  Art II Abs 2 Satz 2 Buchstabe a (für Änderungen einer Altbewilligung gilt § 7 lit b in der früheren Fassung; deren Text ist nicht modelliert) und Abs 3 (die damals
  anhängigen Verfahren sind von § 5 Abs 4 ausgenommen).
* § 9 Satz 2 (vorherige Anzeige der Unterbrechung und der beabsichtigten Wiederaufnahme).
* § 16 Abs 1 lit b Z 1 bis 5 im Einzelnen sowie § 16 Abs 2 (Versuch) und Abs 3 (Auskunftsverweigerung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5 Abs 4, 6 Abs 3, 7 lit a bis c und h, 8 Abs 2 lit d, 9, 10 Abs 2, 16 K-PRG, Art II Abs 2 Novelle 105/2012, § 21 Abs 2 ABGB (Lesart) | `eigenberechtigt_grenze`, `ktn_abstand_grenze`, `ktn_altbewilligung_grenze`, `verlaesslichkeit_grenze`, `meldung_ein_tag_grenze`, `fiktion_kdlg_nie_ja`, `ktn_erloeschen_grenze`, `bescheid_grenze`

namespace AustrianLawLean.KtnProstG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam

/-- Lesart zu § 3 Abs 1 lit a K-PRG („nicht eigenberechtigt“). Das Gesetz definiert das Wort nicht. Die Lesart ‚Volljährigkeit nach § 21 Abs 2 ABGB, ohne
Beschränkung der Handlungsfähigkeit‘ ist eine Eingabe: Nur wenn sie `ja` lautet, rechnet das Modell, und zwar aus Geburtstag und Stichtag über
`Grundlagen.Lebensalter` (am 18. Geburtstag volljährig) und der Eingabe, ob die Handlungsfähigkeit beschränkt ist (etwa durch eine Erwachsenenvertretung; Wertung). Bei
jeder anderen Lesart bleibt das Ergebnis `offen`. `none`: Stichtag vor der Geburt oder kein Kalendertag. -/
def eigenberechtigt (geburt stichtag : Datum) (lesartVolljaehrigkeit handlungsfaehigkeitBeschraenkt : Wertung) :
    Option Wertung :=
  (unter18 geburt stichtag).map fun u =>
    if lesartVolljaehrigkeit = .ja then
      Wertung.und (Wertung.ofBool (!u)) (Wertung.nicht handlungsfaehigkeitBeschraenkt)
    else .offen

/-- Grenze der Eigenberechtigung (Lesart ‚Volljährigkeit‘, Geburtstag 1. 3. 2009): am Vortag des 18. Geburtstags `nein`, am Geburtstag `ja`, mit
beschränkter Handlungsfähigkeit auch danach `nein`, bei offener Beschränkung `offen`; bei offener Lesart ist das Ergebnis `offen`. -/
theorem eigenberechtigt_grenze :
    eigenberechtigt ⟨2009, 3, 1⟩ ⟨2027, 2, 28⟩ .ja .nein = some .nein ∧
    eigenberechtigt ⟨2009, 3, 1⟩ ⟨2027, 3, 1⟩ .ja .nein = some .ja ∧
    eigenberechtigt ⟨2009, 3, 1⟩ ⟨2027, 3, 1⟩ .ja .ja = some .nein ∧
    eigenberechtigt ⟨2009, 3, 1⟩ ⟨2027, 3, 1⟩ .ja .offen = some .offen ∧
    eigenberechtigt ⟨2009, 3, 1⟩ ⟨2027, 3, 1⟩ .offen .nein = some .offen ∧
    eigenberechtigt ⟨2009, 3, 1⟩ ⟨2009, 2, 28⟩ .ja .nein = none := by decide +kernel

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
  /-- Lesart zu § 7 lit b: liegt eine Einrichtung, die genau 300 m entfernt ist, noch „im Umkreis von 300 m“? (`ja`: ja; Voreinstellung offen). -/
  grenzeImUmkreis : Wertung := .offen
  /-- § 7 lit c: Betrieb in Wohnwagen, Wohnmobil, Mobilheim, Zelt. -/
  mobil : Bool
  /-- § 7 lit h: Bauland-Wohngebiet oder Bauland-Dorfgebiet im Flächenwidmungsplan. -/
  baulandWohnOderDorf : Bool
  /-- Art II Abs 2 der Novelle LGBl. Nr. 105/2012: rechtskräftige Bordellbewilligung von vor dem Inkrafttreten (Tatsache). -/
  altbewilligung : Bool
  /-- Art II Abs 2 lit b der Novelle: die Änderung des Betriebs bezweckt eine Anhebung der Höchstzahl der Personen, die im Bordell die Prostitution
  ausüben dürfen (nur für Altbewilligungen von Bedeutung; Tatsache). -/
  hoechstzahlAnhebung : Bool

/-- Die modellierten Kriterien des § 7 K-PRG. Ein feststehender Ausschluss (Gemeindeverbot, mobil, Wohn- oder Dorfgebiet, Abstand
höchstens 300 m nach der Lesart) ergibt `nein`, auch wenn anderes offen wäre; ohne Angabe des Abstands ist der Rest `offen`.
**Altbewilligung (Art II Abs 2 der Novelle 105/2012):** lit h gilt nur, wenn die Änderung die Höchstzahl anhebt; lit b gilt in der früheren Fassung,
die das Modell nicht kennt (`offen`). -/
def Standort.modelliertErfuellt (s : Standort) : Wertung :=
  let abstand : Wertung :=
    if s.altbewilligung then .offen
    else abstandAusreichend 300 s.grenzeImUmkreis s.meterZurEinrichtung
  let bauland : Bool :=
    if s.altbewilligung && !s.hoechstzahlAnhebung then true else !s.baulandWohnOderDorf
  Wertung.und (Wertung.ofBool (!s.gemeindeVerbot && !s.mobil && bauland)) abstand

/-- Nicht-Leerheit: ein Standort am Stadtrand mit 500 m Abstand erfüllt die modellierten Kriterien (bei jeder Lesart zum Umkreis). -/
example : (Standort.mk false (some 500) .offen false false false false).modelliertErfuellt = .ja := by decide

/-- Nicht-Leerheit: ein Standort im Bauland-Wohngebiet scheidet aus, auch bei großem Abstand oder unbekanntem Abstand. -/
example : (Standort.mk false (some 800) .offen false true false false).modelliertErfuellt = .nein := by decide
example : (Standort.mk false none .offen false true false false).modelliertErfuellt = .nein := by decide

/-- Ohne Angabe des Abstands bleibt ein sonst unbeanstandeter Standort `offen`. -/
example : (Standort.mk false none .offen false false false false).modelliertErfuellt = .offen := by decide

/-- Grenzen zu § 7 lit b: 299 m `nein`, 301 m `ja`, genau 300 m folgt der Lesart (`ja`: noch im Umkreis, also `nein`; `nein`: nicht mehr im Umkreis, also
`ja`; `offen`: `offen`). -/
theorem ktn_abstand_grenze :
    (Standort.mk false (some 299) .offen false false false false).modelliertErfuellt = .nein ∧
    (Standort.mk false (some 301) .offen false false false false).modelliertErfuellt = .ja ∧
    (Standort.mk false (some 300) .offen false false false false).modelliertErfuellt = .offen ∧
    (Standort.mk false (some 300) .ja false false false false).modelliertErfuellt = .nein ∧
    (Standort.mk false (some 300) .nein false false false false).modelliertErfuellt = .ja := by decide

/-- Altbewilligungen (Art II Abs 2 der Novelle 105/2012): Bauland-Wohngebiet schließt eine Altbewilligung nicht aus (lit h gilt nicht), außer
die Änderung hebt die Höchstzahl an; der Abstand ist nach der früheren Fassung zu beurteilen (`offen`), ein Gemeindeverbot schließt aber
auch dann aus. -/
theorem ktn_altbewilligung_grenze :
    (Standort.mk false (some 100) .offen false true true false).modelliertErfuellt = .offen ∧
    (Standort.mk false (some 100) .offen false true true true).modelliertErfuellt = .nein ∧
    (Standort.mk true (some 100) .offen false true true false).modelliertErfuellt = .nein ∧
    (Standort.mk false (some 100) .offen false true false false).modelliertErfuellt = .nein := by decide

/-- § 8 Abs 2 lit d Z 1 K-PRG: „einen Tag vor Ausübung“. Eingaben: der Tag der Ausübung und der Tag der Bekanntgabe. Das ist eine
zurückgerechnete Frist gegenüber dem Bürgermeister und der Behörde: das rechnerische Ende ist der Tag vor der Ausübung; fällt es auf
einen nach § 33 Abs 2 AVG freien Tag, ist offen, ob es auf den vorangehenden nicht freien Tag rückt
(`Fristfunktion.rueckwaertsBehoerde`; der Samstag zählt hier als freier Tag). Das Gesetz nennt keine Obergrenze, früher ist immer rechtzeitig.
Lesart: „einen Tag vor“ heißt spätestens am Vortag. Verglichen wird der Tag des Einlangens; § 33 Abs 3 AVG (Postlauf) und § 13 AVG
(Einbringen außerhalb der Amtsstunden) sind nicht modelliert. -/
def meldungRechtzeitig (ausuebung bekanntgabe : Datum) : Wertung :=
  (Fristende.Fristfunktion.rueckwaertsBehoerde.ende (Fristende.argKalender .offen) (ausuebung.toTag - 1)).rechtzeitig bekanntgabe.toTag

/-- Grenzen: Ausübung am Mittwoch, 10. 3. 2027: Bekanntgabe am 9. 3. `ja`, am 10. 3. `nein`. Ausübung am Montag, 8. 3. 2027 (der Vortag ist
Sonntag, 7. 3.; der vorangehende nicht freie Tag ist Freitag, 5. 3.): Bekanntgabe am 5. 3. `ja`, am Samstag, 6. 3., und am Sonntag,
7. 3., `offen`, am 8. 3. `nein`. -/
theorem meldung_ein_tag_grenze :
    meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .nein ∧
    meldungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 5⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 6⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 7⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ = .nein := by decide +kernel

/-- § 5 Abs 4 K-PRG: Die Bordellbewilligung gilt als erteilt, wenn die Behörde nicht binnen einer Entscheidungsfrist von sechs Monaten den
Bescheid erlässt. Eingaben: der Tag des Antrags (Beginn der Frist: der Gesetzestext nennt keinen anderen), der Tag eines Bescheids (`none`: keiner),
der heutige Tag und die Voraussetzungen der §§ 9 und 10 K-DLG (Satz 2: gelten sinngemäß; nicht modelliert, Wertung). `none`: eine Zeitfolge, die es nicht geben kann
(ein Bescheid vor dem Antrag oder nach dem heutigen Tag, der Antrag nach dem heutigen Tag). -/
def fiktionErteilt (antrag : Datum) (bescheidAm : Option Datum) (heute : Datum) (kdlgVoraussetzungen : Wertung) : Option Wertung :=
  if zeitfolgeMitErledigung antrag heute bescheidAm then
    some (Wertung.und kdlgVoraussetzungen
      (Wertung.nicht (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate antrag 6) (bescheidAm.getD heute))))
  else none

/-- Grenzen: Antrag am Montag, 8. 3. 2027; die Frist endet Mittwoch, 8. 9. Am 8. 9. noch keine Fiktion (`nein`), am 9. 9. `ja`; ein Bescheid am
8. 9. schließt sie aus; ein Bescheid vor dem Antrag ist keine mögliche Eingabe (`none`). -/
theorem ktn_fiktion_grenze :
    fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 9, 8⟩ .ja = some .nein ∧
    fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 9, 9⟩ .ja = some .ja ∧
    fiktionErteilt ⟨2027, 3, 8⟩ (some ⟨2027, 9, 8⟩) ⟨2027, 9, 30⟩ .ja = some .nein ∧
    fiktionErteilt ⟨2027, 3, 8⟩ (some ⟨2027, 2, 1⟩) ⟨2027, 9, 30⟩ .ja = none := by decide +kernel

/-- Für jeden Antrag, jeden Bescheidtag und jeden Tag: Bleiben die Voraussetzungen der §§ 9 und 10 K-DLG offen, ist die Fiktion nie `ja`;
sind sie ausgeschlossen, tritt sie nie ein (soweit die Eingabe möglich ist). -/
theorem fiktion_kdlg_nie_ja (a : Datum) (b : Option Datum) (h : Datum) (r : Wertung) :
    (fiktionErteilt a b h .offen = some r → r ≠ .ja) ∧ (fiktionErteilt a b h .nein = some r → r = .nein) := by
  unfold fiktionErteilt
  generalize Wertung.nicht (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate a 6) (b.getD h)) = x
  split
  · cases x <;> simp [Wertung.und] <;> (constructor <;> (intro hr; subst hr; simp))
  · simp

/-- Zwei Einzelfälle zur Fiktion ohne geklärte Voraussetzungen der §§ 9 und 10 K-DLG (Allsatz: `fiktion_kdlg_nie_ja`). -/
theorem fiktion_kdlg_offen :
    fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 9, 9⟩ .offen = some .offen ∧
    fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 9, 9⟩ .nein = some .nein := by decide +kernel

/-- § 9 Satz 1 K-PRG: Erlöschen nach einem Jahr ohne Aufnahme oder bei mehr als sechs Monaten Unterbrechung; gerechnet über
`LandesProstitution.Gemeinsam.erloschen` wie § 8 Abs 1 Satz 1 Stmk ProstG (das Jahr mit `Datum.plusMonate` und offener Verschiebung des Fristendes,
die Unterbrechung vom ersten Tag an, Lesart der Zählweise).

Grenzen wie in der Steiermark: Rechtskraft am 4. 1. 2027, Jahresende 4. 1. 2028 (Dienstag): am 4. 1. nicht erloschen, am 5. 1. ja; Rechtskraft am 1. 12. 2026, Aufnahme am
15. 12. 2026, eine Unterbrechung ab 4. 1. 2027 ist am 4. 7. 2027 genau sechs Monate alt (nicht erloschen), am Montag, 5. 7. `offen` (das Ende, Sonntag 4. 7., rückt
eventuell auf den 5. 7.), am 6. 7. „mehr als sechs Monate“. -/
theorem ktn_erloeschen_grenze :
    erloschen ⟨2027, 1, 4⟩ none none ⟨2028, 1, 4⟩ = some .nein ∧ erloschen ⟨2027, 1, 4⟩ none none ⟨2028, 1, 5⟩ = some .ja ∧
    erloschen ⟨2026, 12, 1⟩ (some ⟨2026, 12, 15⟩) (some ⟨2027, 1, 4⟩) ⟨2027, 7, 4⟩ = some .nein ∧
    erloschen ⟨2026, 12, 1⟩ (some ⟨2026, 12, 15⟩) (some ⟨2027, 1, 4⟩) ⟨2027, 7, 5⟩ = some .offen ∧
    erloschen ⟨2026, 12, 1⟩ (some ⟨2026, 12, 15⟩) (some ⟨2027, 1, 4⟩) ⟨2027, 7, 6⟩ = some .ja := by decide +kernel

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

/-- Höchststrafe in Euro; die Eingabe zur Wiederholung ist die Tatsache einer früheren Bestrafung. -/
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

/-- Nicht-Leerheit: Betrieb ohne Bewilligung im Wiederholungsfall zwischen 3.600 und 7.200 Euro; für lit b nennt der Wortlaut keine Untergrenze. -/
example : Tat.bordellOhneBewilligung.mindeststrafe true = some 3600 ∧
    Tat.bordellOhneBewilligung.hoechststrafe true = 7200 ∧ Tat.sonstigerVerstoss.mindeststrafe false = none := by decide

/-- Befund (nur die beiden modellierten Tatbestände): Der Betrieb ohne Bewilligung hat höhere Höchststrafen als der Platzhalter
‚sonstiger Verstoß‘ (lit b), mit und ohne Wiederholung (Vergleich der eingetragenen Beträge, ausgewiesen). -/
theorem ohne_bewilligung_hoeher_als_sonstige (w : Bool) :
    Tat.sonstigerVerstoss.hoechststrafe w < Tat.bordellOhneBewilligung.hoechststrafe w := by
  cases w <;> decide

/-- Die Beträge des § 16 Abs 1 K-PRG in Euro, wie sie in den Definitionen stehen (ausgewiesen, Tabelle, nicht in der Modultabelle): Bordell ohne Bewilligung 1.800 bis 5.400,
im Wiederholungsfall 3.600 bis 7.200; sonstige Verstöße bis 1.800, im Wiederholungsfall bis 3.600. -/
theorem ktn_strafe_tabelle :
    Tat.bordellOhneBewilligung.mindeststrafe false = some 1800 ∧ Tat.bordellOhneBewilligung.hoechststrafe false = 5400 ∧
    Tat.bordellOhneBewilligung.mindeststrafe true = some 3600 ∧ Tat.bordellOhneBewilligung.hoechststrafe true = 7200 ∧
    Tat.sonstigerVerstoss.hoechststrafe false = 1800 ∧ Tat.sonstigerVerstoss.hoechststrafe true = 3600 := by decide

end AustrianLawLean.KtnProstG
