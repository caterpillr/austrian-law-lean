import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Dienstliche Ausbildung, Grundausbildung und Dienstprüfung (§§ 23 bis 31 BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: § 23 (`NOR40274162`), § 24 (`NOR40034411`), § 25 (`NOR40034412`), § 26 (`NOR40034413`),
§ 27 (`NOR40034414`), § 28 (`NOR40034415`), § 29 (`NOR40265545`), § 30 (`NOR40034417`), § 31 (`NOR40034418`). Eine
kundgemachte künftige Fassung gibt es nicht.

Personenkreis: Beamtinnen und Beamte des Bundes (§ 1). Vertragsbedienstete, Landes- und Gemeindebeamte und Richter
fallen nicht darunter. Die Grundausbildungsverordnungen der einzelnen Ressorts (§ 26) sind nicht Gegenstand dieses
Moduls; Wartezeiten, Praxiszeiten und Zulassungsregeln daraus sind Eingaben.

Zitate:
* **§ 27 Abs 1 BDG:** „Der Beamte ist von der Dienstbehörde einer Grundausbildung zuzuweisen, wenn“ … „der erfolgreiche
  Abschluss der betreffenden Grundausbildung für die Verwendung des Beamten als Definitivstellungserfordernis
  vorgeschrieben ist und“ … „der Beamte die in der Verordnung für die betreffende Grundausbildung allenfalls
  vorgeschriebenen Praxiszeiten absolviert hat.“
* **§ 27 Abs 2 BDG:** „Hat der Beamte einen so großen Anteil an der Grundausbildung versäumt, dass das Ausbildungsziel
  voraussichtlich nicht erreicht werden kann, ist die Zuweisung zur Grundausbildung zu widerrufen. Ist jedoch der Beamte
  ohne sein Verschulden aus einer Grundausbildung ausgeschieden, so kann er neuerlich einer Grundausbildung zugewiesen
  werden.“
* **§ 28 Abs 3 Z 8 BDG:** „die Bedingungen für eine Wiederholung bei nicht bestandener Gesamtprüfung, Teilprüfung oder
  Hausarbeit, wobei eine Gesamtprüfung sowie eine Hausarbeit jedenfalls vor Ablauf von sechs Monaten und eine
  Teilprüfung vor Ablauf von drei Monaten wiederholbar sein müssen.“
* **§ 30 Satz 4 BDG:** „Ein Rechtsanspruch auf Anrechnung besteht nicht.“
* **§ 31 Abs 2 Satz 1 BDG:** „Der Beamte ist zur Dienstprüfung zuzulassen, wenn er, abgesehen von der Grundausbildung,
  die Ernennungserfordernisse für die betreffende Verwendung sowie allfällige weitere Erfordernisse erfüllt.“
* **§ 31 Abs 3 BDG:** „Bis zum Beginn einer Gesamt- oder Teilprüfung kann der Beamte von der Prüfung zurücktreten. Als
  Rücktritt von der Gesamt- oder Teilprüfung zu werten sind das Nichterscheinen zu einem Prüfungstermin und das
  schuldlose Außerstandesein, eine Gesamt- oder Teilprüfung an einem festgesetzten Termin fortzusetzen oder zu beenden.
  Ersatztermine hat der Vorsitzende der Prüfungskommission festzulegen.“
* **§ 31 Abs 7 BDG:** „Nicht bestandene Gesamtprüfungen und nicht bestandene Teilprüfungen können zweimal wiederholt
  werden. Die zweite Wiederholung hat jedenfalls vor einem Prüfungssenat stattzufinden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §27" --gericht Vwgh --text` (9 Treffer) und `... §31 ... --text` (2 Treffer).
Zu §§ 23 bis 26 und 28 bis 30 nicht abgefragt.
* **VwGH Ra 2020/12/0028 (ECLI:AT:VWGH:2021:RA2020120028.L01):** »Gemäß § 27 Abs. 1 BDG 1979 besteht kein Anspruch auf
  Zulassung zu einer Grundausbildung, wenn eine solche nicht nach § 27 Abs. 1 Z 1 BDG 1979 Definitivstellungserfordernis
  für jene Verwendungsgruppe ist, in welcher der Beamte ernannt ist«. Daher `anspruchAufZuweisung`.
* **VwGH 2001/12/0088 (ECLI:AT:VWGH:2005:2001120088.X01):** Zur früheren Zulassungsregel (damals § 32 Abs 1): Die
  Wendung „die Ernennungserfordernisse für die betreffende Verwendung“ umfasse nicht die allgemeinen
  Ernennungserfordernisse des § 4 Abs 1. **Lehre** aus der früheren Fassung; die Eingabe für die Ernennungserfordernisse
  in `zulassungZurDienstpruefung` meint deshalb nicht § 4 Abs 1.

**Wortlautfragen**
* § 28 Abs 3 Z 8 verlangt, dass die Prüfungsordnung die Wiederholung „vor Ablauf“ von sechs beziehungsweise drei
  Monaten zulässt; der Tag, an dem die Monate ablaufen, wird noch als „vor Ablauf“ gezählt.
* § 29 Abs 3: „in der Dauer von jeweils mehr als drei Monaten“ wird auf Urlaub und Karenz bezogen. Nach anderer Lesart
  gilt die Dauer auch für Suspendierung und Außerdienststellung; eine kürzere ließe die Mitgliedschaft dann nicht ruhen.

## Befunde

* **Zwei Wiederholungen (`bdg_wiederholungen_beispiele`):** Nach der ersten und der zweiten nicht bestandenen Prüfung kann
  wiederholt werden, nach der dritten nicht mehr; die zweite Wiederholung findet vor einem Prüfungssenat statt.

**Annahmen:** Monatsfristen zählen nach dem Kalender. Die Mehrheit im Senat ist mehr als die Hälfte der Mitglieder.

**Mutation:** Der Überlebende in `anrechnungMoeglich` vertauscht die Glieder einer Und-Wertung. `widerrufPflicht` gibt die Wertung des Aufrufers weiter und hat keinen gültigen Mutanten.

## Nicht modelliert

@nicht-modelliert p23/abs1, p23/abs2, p23/abs3: Ziele der Ausbildung und Pflichten der Personalentwicklung; sie geben keinen Anspruch mit Zahl oder Frist
@nicht-modelliert p24/abs1/satz1: Einleitung der Aufzählung
@nicht-modelliert p24/abs1/z1, p24/abs1/z2, p24/abs1/z3, p24/abs2: Arten und Formen der Ausbildung; ohne eigene Rechtsfolge
@nicht-modelliert p25/abs1/satz1, p25/abs1/satz2, p25/abs2/satz1, p25/abs2/satz2: Ziele und Bereitstellung der Grundausbildung; Behördenpflicht ohne bestimmten Anspruch
@nicht-modelliert p26/abs1/satz1, p26/abs1/satz2: Verordnungsermächtigung
@nicht-modelliert p27/abs1/s1/satz1, p27/abs1/s1/satz2: Zeitpunkt der Grundausbildung nach Dienstverhältnissen mit Rücksicht auf die Person; Ermessen ohne Frist
@nicht-modelliert p28/abs1/satz1, p28/abs1/satz2, p28/abs2: Dienstprüfung als Nachweis, als Gesamt- oder Teilprüfung; steht in `zulassungZurDienstpruefung` und `dienstpruefungBestanden`
@nicht-modelliert p28/abs3/satz1, p28/abs3/satz2, p28/abs3/z1, p28/abs3/z2, p28/abs3/z3, p28/abs3/z4, p28/abs3/z5, p28/abs3/z6, p28/abs3/z7: Inhalt der Prüfungsordnung; das Modell prüft sie nicht
@nicht-modelliert p29/abs1/satz1, p29/abs1/satz2, p29/abs1/satz3: Bildung und Besetzung der Prüfungskommission; Organisation
@nicht-modelliert p29/abs2, p29/abs6: gemeinsame Kommissionen und Ergänzung; Organisation
@nicht-modelliert p29/abs8, p29/abs9: Auswahl der Prüfer durch den Vorsitz, Unabhängigkeit und Aufsicht; Organisation ohne Rechtsfolge für Kandidaten im Modell
@nicht-modelliert p31/abs1: die Termine sind „rechtzeitig“ bekannt zu geben; eine Frist nennt der Text nicht
@nicht-modelliert p31/abs4: Rücksicht auf Behinderungen ist nach Vereinbarkeit mit dem Ausbildungszweck abzuwägen
@nicht-modelliert p31/abs5/satz2, p31/abs5/satz3: Auszeichnung und Zeugnis ändern das Ergebnis der Prüfung nicht

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 31 BDG (Grundausbildung, Zuweisung, Dienstprüfung, Wiederholung, Anrechnung), VwGH Ra 2020/12/0028, 2001/12/0088 | `bdg_ausbildungszuweisung_beispiele`, `bdg_wiederholbarkeit_beispiele`, `bdg_kommission_beispiele`, `bdg_zulassung_und_ruecktritt`, `bdg_bestehen_beispiele`, `bdg_wiederholungen_beispiele`

namespace AustrianLawLean.BDG.Grundausbildung

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-! ## Ausbildung (§§ 24 bis 26 BDG) -/

/-- § 24 Abs 3: Dürfen Erfolgsnachweise über absolvierte Ausbildungen für diesen Zweck herangezogen werden? Nicht für eine
    Leistungsfeststellung; für andere Zwecke sagt Abs 3 nichts.

    @key p24/abs3 -/
def erfolgsnachweisVerwertbar (fuerLeistungsfeststellung : Bool) : Wertung :=
  if fuerLeistungsfeststellung then .nein else .offen

/-- § 25 Abs 2 Satz 3: Ist die Teilnahme an Lehrgängen oder Lehrgangsteilen der Grundausbildung Dienst? Ja; für andere
    Teilnahmen sagt der Satz nichts.

    @key p25/abs2/satz3 -/
def teilnahmeIstDienst (lehrgangDerGrundausbildung : Bool) : Wertung :=
  if lehrgangDerGrundausbildung then .ja else .offen

/-- Ein Pflichtinhalt der Grundausbildungsverordnung. -/
inductive Verordnungsinhalt where
  /-- Z 1: Grundausbildungsziele. -/
  | ziele
  /-- Z 2: Ausbildungsformen. -/
  | formen
  /-- Z 3: bei Seminaren und Lehrgängen Lehr- und Stundenpläne mit Stundenausmaßen. -/
  | lehrplaene
  /-- Z 4: Prüfungsordnung nach § 28 Abs 3. -/
  | pruefungsordnung
  deriving DecidableEq, Repr

/-- § 26 Abs 2: Welche der Mindestinhalte fehlen einer Grundausbildungsverordnung? Die Aufzählung ist nur beispielhaft
    („insbesondere“); allfällige Prüfungsvoraussetzungen (Z 5) sind nur, soweit es sie gibt.

    @key p26/abs2/satz1, p26/abs2/z1, p26/abs2/z2, p26/abs2/z3, p26/abs2/z4, p26/abs2/z5 -/
def fehlendeVerordnungsinhalte (vorhanden : List Verordnungsinhalt) : List Verordnungsinhalt :=
  [Verordnungsinhalt.ziele, .formen, .lehrplaene, .pruefungsordnung].filter (fun i => !vorhanden.contains i)

/-! ## Zuweisung (§ 27 BDG) -/

/-- § 27 Abs 1: Muss die Dienstbehörde zuweisen? Wenn die Grundausbildung als Definitivstellungserfordernis vorgeschrieben
    ist und die vorgeschriebenen Praxiszeiten (falls es welche gibt) absolviert sind.

    @key p27/abs1/satz1, p27/abs1/z1, p27/abs1/z2 -/
def zuweisungPflicht (definitivstellungserfordernis praxisVorgeschrieben praxisAbsolviert : Bool) : Bool :=
  definitivstellungserfordernis && (!praxisVorgeschrieben || praxisAbsolviert)

/-- Gibt es einen Anspruch auf Zulassung zu einer Grundausbildung? Nein, wenn sie kein Definitivstellungserfordernis der
    eigenen Verwendungsgruppe ist (VwGH Ra 2020/12/0028); sonst nach § 27 Abs 1.

    @key p27/abs1/satz1 -/
def anspruchAufZuweisung (definitivstellungserfordernisDerEigenenGruppe praxisVorgeschrieben praxisAbsolviert : Bool) :
    Bool :=
  zuweisungPflicht definitivstellungserfordernisDerEigenenGruppe praxisVorgeschrieben praxisAbsolviert

/-- § 27 Abs 2 Satz 1: Ist die Zuweisung zu widerrufen? Wenn so viel versäumt wurde, dass das Ausbildungsziel
    voraussichtlich nicht erreicht werden kann (Wertung).

    @key p27/abs2/satz1 -/
def widerrufPflicht (zielVoraussichtlichVerfehlt : Wertung) : Wertung := zielVoraussichtlichVerfehlt

/-- § 27 Abs 2 Satz 2: Kann nach einem Ausscheiden neuerlich zugewiesen werden? Ohne Verschulden ja (Ermessen); mit
    Verschulden sagt der Satz nichts.

    @key p27/abs2/satz2 -/
def neuerlicheZuweisungMoeglich (ohneVerschulden : Bool) : Wertung := if ohneVerschulden then .ja else .offen

/-- Beispiele: Pflicht, fehlende Praxis, kein Definitivstellungserfordernis, und die Fälle des Abs 2. -/
theorem bdg_ausbildungszuweisung_beispiele :
    zuweisungPflicht true false false = true ∧ zuweisungPflicht true true false = false ∧
    zuweisungPflicht true true true = true ∧ zuweisungPflicht false false true = false ∧
    anspruchAufZuweisung false false true = false ∧ anspruchAufZuweisung true false false = true ∧
    anspruchAufZuweisung true true false = false ∧ anspruchAufZuweisung true true true = true ∧
    widerrufPflicht .ja = .ja ∧ widerrufPflicht .offen = .offen ∧
    neuerlicheZuweisungMoeglich true = .ja ∧ neuerlicheZuweisungMoeglich false = .offen ∧
    erfolgsnachweisVerwertbar true = .nein ∧ erfolgsnachweisVerwertbar false = .offen ∧
    teilnahmeIstDienst true = .ja ∧ teilnahmeIstDienst false = .offen ∧
    fehlendeVerordnungsinhalte [.ziele, .formen, .lehrplaene, .pruefungsordnung] = [] ∧
    fehlendeVerordnungsinhalte [.formen] = [.ziele, .lehrplaene, .pruefungsordnung] := by
  decide

/-! ## Wiederholbarkeit nach der Prüfungsordnung (§ 28 BDG) -/

/-- Wovon die Wiederholung handelt. -/
inductive Pruefungsart where
  /-- Gesamtprüfung. -/
  | gesamtpruefung
  /-- Hausarbeit. -/
  | hausarbeit
  /-- Teilprüfung. -/
  | teilpruefung
  deriving DecidableEq, Repr

/-- § 28 Abs 3 Z 8: Lässt die Regelung die Wiederholung rechtzeitig zu? `frueheste` ist der früheste mögliche Tag nach
    der Prüfungsordnung: Gesamtprüfung und Hausarbeit vor Ablauf von sechs, Teilprüfung vor Ablauf von drei Monaten.

    @key p28/abs3/z8 -/
def wiederholbarRechtzeitig (art : Pruefungsart) (nichtBestandenAm frueheste : Datum) : Bool :=
  le frueheste (plusMonate nichtBestandenAm (match art with | .teilpruefung => 3 | _ => 6))

/-- Beispiele (nicht bestanden am 10. Jänner 2027): beide Seiten der drei und sechs Monate. -/
theorem bdg_wiederholbarkeit_beispiele :
    wiederholbarRechtzeitig .gesamtpruefung ⟨2027, 1, 10⟩ ⟨2027, 7, 10⟩ = true ∧
    wiederholbarRechtzeitig .hausarbeit ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩ = false ∧
    wiederholbarRechtzeitig .teilpruefung ⟨2027, 1, 10⟩ ⟨2027, 4, 10⟩ = true ∧
    wiederholbarRechtzeitig .teilpruefung ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩ = false := by
  decide

/-! ## Prüfungskommission (§ 29 BDG) -/

/-- Warum die Mitgliedschaft ruhen kann. -/
inductive Ruhensgrund where
  /-- Disziplinarverfahren, von der Einleitung bis zum rechtskräftigen Abschluss. -/
  | disziplinarverfahren
  /-- (Vorläufige) Suspendierung. -/
  | suspendierung
  /-- Außerdienststellung. -/
  | ausserdienststellung
  /-- Urlaub oder Karenz von so vielen Monaten. -/
  | urlaubOderKarenz (monate : Nat)
  /-- Dienstzuteilung zu einer Dienststelle eines anderen Ressorts. -/
  | dienstzuteilungAnderesRessort
  /-- Präsenz-, Ausbildungs- oder Zivildienst. -/
  | praesenzOderZivildienst
  /-- Ein in einer Verordnung festgelegter Grund. -/
  | verordnung
  deriving DecidableEq, Repr

/-- § 29 Abs 3: Ruht die Mitgliedschaft? Urlaub und Karenz nur bei mehr als drei Monaten.

    @key p29/abs3 -/
def mitgliedschaftRuht : Ruhensgrund → Bool
  | .urlaubOderKarenz m => decide (3 < m)
  | _ => true

/-- § 29 Abs 1 Satz 4: Ende der Bestellung: fünf Jahre nach der Bestellung.

    @key p29/abs1/satz4 -/
def bestellungEndetAm (bestellt : Datum) : Datum := plusJahre bestellt 5

/-- § 29 Abs 4: Endet die Mitgliedschaft? Mit dem Ablauf der Bestellung, einer rechtskräftigen Disziplinarstrafe, der
    Versetzung ins Ausland oder dem Ausscheiden aus Dienststand, Dienstverhältnis oder Personalstand des Ressorts.

    @key p29/abs4 -/
def mitgliedschaftEndet (bestellungAbgelaufen disziplinarstrafeRechtskraeftig insAusland ausgeschieden : Bool) : Bool :=
  bestellungAbgelaufen || disziplinarstrafeRechtskraeftig || insAusland || ausgeschieden

/-- § 29 Abs 5: Muss abberufen werden? Wenn die Aufgaben aus gesundheitlichen Gründen dauernd nicht mehr erfüllt werden
    können oder die Pflichten grob verletzt oder dauernd vernachlässigt wurden.

    @key p29/abs5/satz1, p29/abs5/z1, p29/abs5/z2 -/
def abberufungPflicht (gesundheitlichDauerndUnfaehig pflichtenGrobOderDauerndVerletzt : Bool) : Bool :=
  gesundheitlichDauerndUnfaehig || pflichtenGrobOderDauerndVerletzt

/-- § 29 Abs 7 und § 31 Abs 7 Satz 2: Braucht es einen Prüfungssenat? Bei Gesamtprüfungen immer, bei der zweiten
    Wiederholung auch einer Teilprüfung; sonst ist Senat oder Einzelprüfer möglich (`offen`).

    @key p29/abs7/satz1, p29/abs7/satz2, p31/abs7/satz2 -/
def senatNoetig (gesamtpruefung zweiteWiederholung : Bool) : Wertung :=
  if gesamtpruefung || zweiteWiederholung then .ja else .offen

/-- Beispiele: Ruhen mit der Drei-Monats-Grenze, Ende, Abberufung und Senat. -/
theorem bdg_kommission_beispiele :
    mitgliedschaftRuht (.urlaubOderKarenz 3) = false ∧ mitgliedschaftRuht (.urlaubOderKarenz 4) = true ∧
    mitgliedschaftRuht .disziplinarverfahren = true ∧ mitgliedschaftRuht .praesenzOderZivildienst = true ∧
    bestellungEndetAm ⟨2027, 3, 1⟩ = ⟨2032, 3, 1⟩ ∧
    mitgliedschaftEndet false false false false = false ∧ mitgliedschaftEndet true false false false = true ∧
    mitgliedschaftEndet false true false false = true ∧ mitgliedschaftEndet false false true false = true ∧
    mitgliedschaftEndet false false false true = true ∧
    abberufungPflicht false false = false ∧ abberufungPflicht true false = true ∧ abberufungPflicht false true = true ∧
    senatNoetig true false = .ja ∧ senatNoetig false true = .ja ∧ senatNoetig false false = .offen := by
  decide

/-! ## Anrechnung, Zulassung, Rücktritt, Bestehen und Wiederholung (§§ 30, 31 BDG) -/

/-- § 30: Kann eine Ausbildung, Qualifizierung, Berufserfahrung oder Arbeit (auch ganz) angerechnet werden? Wenn sie mit
    Teilen der Grundausbildung gleichwertig und die Anrechnung im Hinblick auf deren Ziele zweckmäßig ist (beides
    beurteilt die Dienstbehörde). Ein Rechtsanspruch besteht nicht.

    @key p30/t1/satz1, p30/t1/satz2, p30/t1/satz3 -/
def anrechnungMoeglich (gleichwertig zweckmaessig : Wertung) : Wertung := Wertung.und gleichwertig zweckmaessig

/-- § 30 Satz 4: Besteht ein Rechtsanspruch auf Anrechnung? Nein, auch bei Gleichwertigkeit und Zweckmäßigkeit.

    @key p30/t1/satz4 -/
def rechtsanspruchAufAnrechnung : Bool := false

/-- § 31 Abs 2: Ist zur Dienstprüfung zuzulassen? Wenn, abgesehen von der Grundausbildung, die Ernennungserfordernisse der
    Verwendung (nicht die allgemeinen des § 4 Abs 1) und allfällige weitere Erfordernisse aus der
    Grundausbildungsverordnung erfüllt sind.

    @key p31/abs2/satz1, p31/abs2/satz2, p31/abs2/z1, p31/abs2/z2, p31/abs2/z3 -/
def zulassungZurDienstpruefung (ernennungserfordernisseVerwendung weitereErfordernisse : Bool) : Bool :=
  ernennungserfordernisseVerwendung && weitereErfordernisse

/-- § 31 Abs 3: Gilt die Prüfung als Rücktritt? Rücktritt bis zum Beginn ist erlaubt; Nichterscheinen und schuldloses
    Außerstandesein, fortzusetzen oder zu beenden, werden als Rücktritt gewertet. Einen schuldhaften Abbruch nach Beginn
    regelt der Absatz nicht (`offen`).

    @key p31/abs3/satz1, p31/abs3/satz2, p31/abs3/satz3 -/
def wertungAlsRuecktritt (vorBeginnErklaert nichtErschienen schuldlosAusserStande : Bool) : Wertung :=
  if vorBeginnErklaert || nichtErschienen || schuldlosAusserStande then .ja else .offen

/-- § 31 Abs 5 Satz 1: Ist die Prüfung bestanden? Vor dem Senat, wenn die Mehrheit der Mitglieder die Kenntnisse
    feststellt; vor dem Einzelprüfer, wenn er sie feststellt (dort `mitglieder` gleich 1).

    @key p31/abs5/satz1 -/
def pruefungBestanden (mitglieder feststellende : Nat) : Bool := decide (mitglieder < 2 * feststellende)

/-- § 31 Abs 6: Ist die Dienstprüfung aus Teilprüfungen bestanden? Wenn alle bestanden sind (mindestens eine).

    @key p31/abs6 -/
def dienstpruefungBestanden (teile : List Bool) : Bool := !teile.isEmpty && teile.all id

/-- § 31 Abs 7 Satz 1: Kann wiederholt werden? Nach der ersten und zweiten nicht bestandenen Prüfung (zwei
    Wiederholungen), nicht mehr nach der dritten.

    @key p31/abs7/satz1 -/
def wiederholungMoeglich (nichtBestandenBisher : Nat) : Bool := decide (1 ≤ nichtBestandenBisher ∧ nichtBestandenBisher ≤ 2)

/-- Beispiele: Anrechnung, Zulassung, Rücktritt. -/
theorem bdg_zulassung_und_ruecktritt :
    anrechnungMoeglich .ja .ja = .ja ∧ anrechnungMoeglich .ja .nein = .nein ∧ anrechnungMoeglich .offen .ja = .offen ∧
    rechtsanspruchAufAnrechnung = false ∧
    zulassungZurDienstpruefung true true = true ∧ zulassungZurDienstpruefung true false = false ∧
    zulassungZurDienstpruefung false true = false ∧
    wertungAlsRuecktritt true false false = .ja ∧ wertungAlsRuecktritt false true false = .ja ∧
    wertungAlsRuecktritt false false true = .ja ∧ wertungAlsRuecktritt false false false = .offen := by
  decide

/-- Beispiele: Mehrheit im Senat, Einzelprüfer, alle Teilprüfungen. -/
theorem bdg_bestehen_beispiele :
    pruefungBestanden 3 2 = true ∧ pruefungBestanden 4 2 = false ∧ pruefungBestanden 4 3 = true ∧
    pruefungBestanden 1 1 = true ∧ pruefungBestanden 1 0 = false ∧
    dienstpruefungBestanden [true, true] = true ∧ dienstpruefungBestanden [true, false] = false ∧
    dienstpruefungBestanden [] = false := by
  decide

/-- Befund: Zwei Wiederholungen sind möglich, eine dritte nicht; die zweite findet vor einem Prüfungssenat statt. -/
theorem bdg_wiederholungen_beispiele :
    wiederholungMoeglich 0 = false ∧ wiederholungMoeglich 1 = true ∧ wiederholungMoeglich 2 = true ∧
    wiederholungMoeglich 3 = false ∧ senatNoetig false true = .ja := by
  decide

end AustrianLawLean.BDG.Grundausbildung
