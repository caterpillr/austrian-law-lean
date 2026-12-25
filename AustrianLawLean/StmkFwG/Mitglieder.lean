import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Feuerwehrgesetz: Mitgliedschaft in der Betriebsfeuerwehr und Wahl der Kommandanten

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Feuerwehrgesetz – StFWG (LGBl. Nr. 13/2012; Gesetzesnummer 20000048), Gesamtfassung
abgerufen am 25. Dezember 2026, letzte Änderung LGBl. Nr. 79/2026. Dokumente: § 6 `LST40036512`, § 10a `LST40022576`,
§ 25 `LST40036533`, § 26 `LST40036534`, § 27 `LST40036535`, § 28 `LST40036536`, § 30 `LST40036537`, § 31 `LST40036538`,
§ 32 `LST40036539`, § 32a `LST40036548`, § 33 `LST40036540`, § 50a `LST40036546`.

## Geltungsbeginn

Die modellierten Fassungen der §§ 24 bis 33 gelten seit 20. August 2026 (§ 50a Abs 6, LGBl. Nr. 79/2026); § 10a seit
20. April 2018 (§ 50a Abs 3, LGBl. Nr. 39/2018). Die Funktionen mit Stichtag geben für frühere Tage `none`. Das Gesetz
ordnet für laufende Funktionsperioden und bereits ausgeschriebene Wahlen nichts an; § 49 Abs 2 betrifft nur die Organe
beim Inkrafttreten 2012. Die früheren Fassungen sind nicht modelliert.

Verglichen am 25. Dezember 2026 mit der Fassung vom 19. August 2026 (§§ 25 bis 28, 30 bis 33): Die Novelle LGBl. Nr. 79/2026 hat das
Wahlrecht neu gefasst (Wahlzeiträume, Kandidatur, Anfechtung, Ersatzwahl binnen zwölf statt acht Wochen). Funktionen ohne
Stichtag bilden Regeln ab, die unverändert blieben (`wahljahr`, `absoluteMehrheit`, `stichwahl`,
`wahlberechtigtFeuerwehr`, `inhaberFristRechnerisch`), oder sind Hilfsgrößen der geltenden Fassung (`wahlzeitraum`).

**§ 26 Abs 2 und 2a StFWG (Wortlaut):** „Die Wahlen sind spätestens vier Wochen vor dem festgesetzten Wahltermin
auszuschreiben.“ „Für alle Wahlen muss von den Wahlwerbenden eine schriftliche Kandidatur bis spätestens zehn Tage vor
dem Wahltag einlangend eingebracht werden.“
**§ 26 Abs 5 StFWG (Auszug):** „… ist derjenige Kandidat gewählt, der mehr als die Hälfte der abgegebenen gültigen
Stimmen auf sich vereinigt.“
**§ 27 Abs 1 StFWG (Auszug):** „Jede gewählte Funktion erlischt jedoch vorzeitig mit dem Ausscheiden aus dem aktiven
Feuerwehrdienst, spätestens aber mit der Vollendung des 65. Lebensjahres des Gewählten.“
**§ 28 Abs 2 StFWG (Auszug):** „Die Anfechtung ist schriftlich binnen zwei Wochen ab der Bekanntgabe des
Wahlergebnisses bei der Landesregierung einzubringen.“

## Lesarten

* **Rückwärtsfristen (§ 26 Abs 2, 2a und 3a):** Das Modell zählt 28, 10 und 3 Kalendertage zurück und verschiebt nicht,
  wenn dieser Tag frei ist. Ob eine Rückwärtsfrist verschoben wird, sagt der Text nicht; liegt die Handlung zwischen dem
  rechnerischen Tag und dem vorangehenden Werktag, ist das Ergebnis `offen`. Die 72 Stunden sind als drei Kalendertage
  gerechnet (die Uhrzeit ist nicht Eingabe): am dritten Tag vor der Wahl `offen`.
* **Anfechtungsfrist:** zwei Wochen nach § 32 Abs 2 AVG, verschoben nach § 33 Abs 2 AVG (über die Anfechtung wird mit
  Bescheid entschieden, § 28 Abs 3).
* **Vollendung des 65. und 70. Lebensjahres:** Die Regeln werden tagesgenau verglichen; ab dem Geburtstag ist das Jahr
  vollendet.
* **Lehrgänge (§ 30 Abs 3 Z 4):** Das „kann abgesehen werden“ ist nur auf den Besuch der Lehrgänge bezogen, nicht auf die
  Grundausbildung. Die Altersgrenze 65 (§ 27 Abs 1) wird nicht als Voraussetzung der Wählbarkeit geprüft, sondern als
  Erlöschensgrund.
* **Ersatzwahl (§ 27 Abs 4):** Das Ende der zwölf Wochen ist der rechnerische Tag; ob er sich an einem freien Tag
  verschiebt, sagt der Text nicht, und das Modell verschiebt nicht.

## Nicht modelliert

* § 31 Abs 2 und die sinngemäße Geltung der §§ 24 bis 29 für die Wahlen in der Betriebsfeuerwehr (`waehlbarKommandant`
  ist nur für die Freiwillige Feuerwehr gerechnet).
* § 41 Abs 2: die Einberufung zur Ersatzwahl binnen vier Wochen ab Rechtskraft der Entlassung.
* § 26 Abs 1 (getrennte geheime schriftliche Wahlgänge, Wiederwahl, ein Stimmrecht, höchstens zwei gewählte
  Funktionen samt der Erklärung vor der Wahl zu einer dritten, Behandlung des vom Betriebsinhaber bestimmten
  Betriebsfeuerwehrkommandanten), Abs 2b (nur der Beleg), Abs 3 (Einbringungsstelle), Abs 6 Sätze 1 und 2 (neuer Wahlgang), §§ 29, 30 Abs 1
  (Vorsitz, Einladung), 31 Abs 3 Satz 3, 32 Abs 2 und 32a Abs 2 (Kreis der Wahlberechtigten), 33 Abs 1 und 2.
* § 32a Abs 4 (Branddirektor in Graz), § 27 Abs 2 (Mitteilungen) außer dem Zeitpunkt, die Wahlordnung nach § 29.
* § 8 Abs 8 (Altersgrenze 65 für Zugs- und Gruppenkommandanten), die Altersgrenze 70 beim Verbleib nach § 10a Abs 3
  (`verbleibMoeglich` prüft kein Alter).
* §§ 6 Abs 3 bis 7 und 8a bis 8f (Universitäten): Mitgliedsrechte, nicht gerechnet.

## Rechtsprechung

Abfragen im RIS am 25. Dezember 2026 in den Entscheidungstexten (Suchworte ‚Steiermärkisches Feuerwehrgesetz‘ oder
‚StFWG‘: VwGH 1, LVwG 16, ordentliche Gerichte 1, VfGH 0 Treffer). Nach den Normangaben bzw. dem Gegenstand der Treffer
(Parkgebühren, Informationsfreiheit, Unfallversicherung) legt keine die modellierten Regeln aus. Das Modell folgt dem
Wortlaut.

## Befunde

* **Ein Jahr Unterschied (`wahljahr_getrennt`):** Die Wahljahre der Feuerwehr- und Abschnittskommandanten (ab 2007) und
  die der Bereichs- und Landeskommandanten (ab 2008) fallen nie auf dasselbe Jahr
  (`wahljahr_paare`).
* **Stichwahl und Ja-Nein (`einzelkandidat_gleichstand`):** Bei einem einzigen Kandidaten genügt Stimmengleichheit
  nicht; bei zwei Kandidaten in der Stichwahl entscheidet bei Gleichstand das Los.
-/

-- Modultabelle: §§ 10a, 25 bis 28, 30 bis 33 StFWG (Betriebsfeuerwehr, Wahlperiode, Wahlfristen, Mehrheit, Erlöschen, Wählbarkeit) | `wahljahr_getrennt`, `einzelkandidat_gleichstand`, `anfechtung_weihnachten`

namespace AustrianLawLean.StmkFwG.Mitglieder

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 50a Abs 6: Geltungsbeginn der Fassung LGBl. Nr. 79/2026. -/
def giltAbNovelle2026 : Datum := ⟨2026, 8, 20⟩

/-- § 50a Abs 3: Geltungsbeginn des § 10a (LGBl. Nr. 39/2018). -/
def giltAbBetrieb : Datum := ⟨2018, 4, 20⟩

/-- Ob der Tag `d` von der Fassung des LGBl. Nr. 79/2026 erfasst ist. -/
def ab2026 (d : Datum) : Bool := Datum.le giltAbNovelle2026 d

/-! ## Betriebsfeuerwehr (§ 10a) -/

/-- Eine Person, die als aktives Mitglied einer Betriebsfeuerwehr aufgenommen werden soll. -/
structure Betriebsperson where
  geburt : Datum
  /-- § 10a Abs 1 Z 1 bis 5: ein Dienstverhältnis zu einem der dort genannten Betriebe besteht. -/
  dienstverhaeltnis : Bool
  wochenstunden : Nat
  /-- § 6 Abs 2: körperlich und geistig zum Feuerwehrdienst geeignet. -/
  geeignet : Wertung := .offen
  /-- § 6 Abs 2: ein Ausschließungsgrund nach § 22 Landtags-Wahlordnung 2004 liegt vor. -/
  ausschlussgrund : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 2 Satz 2 (über § 10a Abs 4): das 70. Lebensjahr ist am `stichtag` noch nicht vollendet; ab dem 70.
Geburtstag ist es vollendet. -/
def unter70 (geburt stichtag : Datum) : Wertung := Wertung.ofBool (!Datum.vollendetAmAnfang geburt stichtag 70)

/-- § 10a Abs 4: Darf die Person am `stichtag` als aktives Betriebsfeuerwehrmitglied aufgenommen werden? Mindestens 20
Wochenstunden, das Dienstverhältnis und die Voraussetzungen des § 6 Abs 2 (Alter ab 15, Eignung, kein
Ausschließungsgrund). Vor dem 20. April 2018 `none`. -/
def betriebsaufnahme (p : Betriebsperson) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbBetrieb then none else
  some (Wertung.und (Wertung.ofBool (p.dienstverhaeltnis && decide (20 ≤ p.wochenstunden) && !p.ausschlussgrund &&
    Datum.vollendetAmAnfang p.geburt stichtag 15)) (Wertung.und p.geeignet (unter70 p.geburt stichtag)))

/-- § 10a Abs 3: Ein ehemaliger Betriebsangehöriger kann im Bedarfsfall Mitglied bleiben, wenn er tauglich ist und
der Betriebsinhaber zustimmt; der Bedarf ist eine Wertung. Vor dem 20. April 2018 `none`. -/
def verbleibMoeglich (tauglich bedarf : Wertung) (zustimmungInhaber : Bool) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbBetrieb then none else
  some (Wertung.und (Wertung.ofBool zustimmungInhaber) (Wertung.und tauglich bedarf))

/-! ## Wahlperiode und Wahljahr (§ 25) -/

inductive Amt where
  /-- Feuerwehrkommandant und Stellvertreter (§ 30). -/
  | feuerwehr
  /-- Abschnittsfeuerwehrkommandant (§ 32). -/
  | abschnitt
  /-- Bereichsfeuerwehrkommandant und Stellvertreter (§ 32a). -/
  | bereich
  /-- Landesfeuerwehrkommandant und Stellvertreter (§ 33). -/
  | land
  deriving DecidableEq, Repr

/-- § 25 Abs 3: erstes Wahljahr der Berechnung. -/
def ersteWahl : Amt → Nat
  | .feuerwehr | .abschnitt => 2007
  | .bereich | .land => 2008

/-- § 25 Abs 1 und 3: ist `jahr` ein Wahljahr? Vor dem ersten Wahljahr `false`. -/
def wahljahr (a : Amt) (jahr : Nat) : Bool := decide (ersteWahl a ≤ jahr) && (jahr - ersteWahl a) % 5 == 0

/-- § 25 Abs 2: der Wahlzeitraum im Wahljahr (Beginn und Ende). -/
def wahlzeitraum (a : Amt) (jahr : Nat) : Datum × Datum :=
  match a with
  | .feuerwehr => (⟨jahr, 1, 1⟩, ⟨jahr, 3, 31⟩)
  | .abschnitt => (⟨jahr, 9, 1⟩, ⟨jahr, 11, 30⟩)
  | .bereich => (⟨jahr, 1, 1⟩, ⟨jahr, 4, 30⟩)
  | .land => (⟨jahr, 6, 15⟩, ⟨jahr, 7, 15⟩)

/-- § 25 Abs 2 und 3: liegt der Wahltag `tag` im Wahlzeitraum eines Wahljahres? Vor dem 20. August 2026 `none`. -/
def regulaererWahltermin (a : Amt) (tag : Datum) : Option Bool :=
  if ab2026 tag then
    some (wahljahr a tag.jahr && Datum.le (wahlzeitraum a tag.jahr).1 tag && Datum.le tag (wahlzeitraum a tag.jahr).2)
  else none

/-! ## Fristen vor der Wahl (§ 26 Abs 2, 2a, 3a) -/

/-- Rückwärtsfrist von `n` Kalendertagen: rechtzeitig bis zum rechnerischen Tag, verspätet nach ihm; fällt der
rechnerische Tag auf einen freien Tag, ist eine Handlung nach dem vorangehenden Werktag `offen` (Lesart). -/
def rueckwaerts (n : Nat) (wahltag tag : Datum) : Wertung :=
  if wahltag.jahr < 2000 || tag.jahr < 2000 then .offen else
  let grenze := wahltag.toTag - n
  if grenze < tag.toTag then .nein
  else if (vorangehenderTagAvg (argKalender .offen) grenze) < tag.toTag then .offen
  else .ja

/-- § 26 Abs 2: Ausschreibung spätestens vier Wochen vor dem Wahltermin. -/
def ausschreibungRechtzeitig (ausschreibung wahltag : Datum) : Option Wertung :=
  if ab2026 ausschreibung then some (rueckwaerts 28 wahltag ausschreibung) else none

/-- § 26 Abs 2a: schriftliche Kandidatur einlangend spätestens zehn Tage vor dem Wahltag; außer bei Wahlen nach § 32
(Abschnitt) von mindestens drei Wahlberechtigten unterstützt. § 26 Abs 2b: Ohne Wahlausschließungsgrund nach § 30 Abs 3
Z 3 (ungetilgte Verurteilung wegen Vorsatzdelikts zu einer Freiheitsstrafe). Wer in dieser Wahl vom passiven Wahlrecht
ausgeschlossen ist (§ 26 Abs 6, § 30 Abs 3, § 41 Abs 2), kann nicht gültig kandidieren. -/
def kandidaturGueltig (a : Amt) (schriftlich : Bool) (unterstuetzer : Nat)
    (ausschliessungsgrund ausgeschlossenInDieserWahl : Bool)
    (einlangen wahltag : Datum) : Option Wertung :=
  if ab2026 einlangen then
    some (Wertung.und (Wertung.ofBool (schriftlich && (a == .abschnitt || decide (3 ≤ unterstuetzer)) && !ausschliessungsgrund && !ausgeschlossenInDieserWahl))
      (rueckwaerts 10 wahltag einlangen))
  else none

/-- § 26 Abs 3a: Übermittlung an den Wahlleiter mindestens 72 Stunden vor dem Wahltermin (drei Kalendertage; die
Uhrzeit ist nicht Eingabe: genau am dritten Tag `offen`; davor wie bei `rueckwaerts` an freien Tagen). -/
def uebermittlungRechtzeitig (tag wahltag : Datum) : Option Wertung :=
  if ab2026 tag && decide (2000 ≤ wahltag.jahr) then
    some (if wahltag.toTag < tag.toTag + 3 then .nein else if tag.toTag + 3 = wahltag.toTag then .offen
      else rueckwaerts 3 wahltag tag)
  else none

/-! ## Wahlversammlung und Mehrheit (§ 26 Abs 4 und 5) -/

/-- § 26 Abs 4: beschlussfähig, wenn ordnungsgemäß einberufen und mindestens die Hälfte der Wahlberechtigten anwesend
ist; die weitere Versammlung nach der halben Stunde Wartezeit ist jedenfalls beschlussfähig. Vor dem 20. August 2026
und bei mehr Anwesenden als Wahlberechtigten `none`. -/
def beschlussfaehig (einberufen : Bool) (wahlberechtigte anwesende : Nat) (weitereNachWartezeit : Bool)
    (wahltag : Datum) : Option Bool :=
  if ab2026 wahltag && decide (anwesende ≤ wahlberechtigte) then
    some (einberufen && (weitereNachWartezeit || decide (wahlberechtigte ≤ 2 * anwesende)))
  else none

/-- § 26 Abs 5 Satz 1: mehr als die Hälfte der abgegebenen gültigen Stimmen. -/
def absoluteMehrheit (stimmen gueltige : Nat) : Bool := decide (gueltige < 2 * stimmen)

inductive Stichwahl where
  | ersterGewaehlt
  | zweiterGewaehlt
  | los
  deriving DecidableEq, Repr

/-- § 26 Abs 5: Ergebnis der Stichwahl zwischen zwei Kandidaten. -/
def stichwahl (a b : Nat) : Stichwahl := if b < a then .ersterGewaehlt else if a < b then .zweiterGewaehlt else .los

/-- § 26 Abs 5 Sätze 7 bis 9: ein einziger Kandidat mit Stimmzettel „Ja“ und „Nein“ ist gewählt, wenn mehr als die
Hälfte der gültigen Stimmen auf „Ja“ lauten. Vor dem 20. August 2026 `none`. -/
def einzelkandidat (ja nein : Nat) (wahltag : Datum) : Option Bool :=
  if ab2026 wahltag then some (absoluteMehrheit ja (ja + nein)) else none

/-! ## Erlöschen, Abwahl, Ersatzwahl (§ 27) -/

/-- § 27 Abs 1: das Höchstalter 65 ist am `tag` erreicht (ab dem 65. Geburtstag). Vor dem 20. August 2026 `none`. -/
def funktionErloschenDurchAlter (geburt tag : Datum) : Option Wertung :=
  if ab2026 tag then some (Wertung.ofBool (Datum.vollendetAmAnfang geburt tag 65)) else none

/-- § 27 Abs 1: die Funktion erlischt mit dem Ausscheiden aus dem aktiven Dienst, mit 65 oder mit der Zurücklegung.
Nur diese Gründe: `nein` heißt nicht, dass die Funktion besteht. Nachholfrist (§ 30 Abs 3), dritte Funktion (§ 26 Abs 1),
Enthebung (§ 27 Abs 3) und Entlassung (§ 41 Abs 2) sind nicht Eingabe. -/
def funktionErloschen (geburt tag : Datum) (ausgeschieden zurueckgelegt : Bool) : Option Wertung :=
  (funktionErloschenDurchAlter geburt tag).map (Wertung.oder (Wertung.ofBool (ausgeschieden || zurueckgelegt)))

/-- § 27 Abs 3: Wahlversammlung zur Vertrauensfeststellung, wenn zumindest ein Drittel der aktiv Wahlberechtigten dies
mit Antrag verlangt. Vor dem 20. August 2026 `none`. -/
def vertrauensversammlungZuBerufen (aktivWahlberechtigte antragsteller : Nat) (antrag : Datum) : Option Bool :=
  if ab2026 antrag then some (decide (aktivWahlberechtigte ≤ 3 * antragsteller)) else none

/-- § 27 Abs 3: Enthebung mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen bei Anwesenheit von mindestens
der Hälfte der Wahlberechtigten. Vor dem 20. August 2026 und bei unmöglichen Zahlen (mehr Stimmen dafür als abgegeben,
mehr abgegeben als Anwesende, mehr Anwesende als Wahlberechtigte) `none`. -/
def enthoben (wahlberechtigte anwesende fuerEnthebung abgegeben : Nat) (versammlung : Datum) : Option Bool :=
  if ab2026 versammlung && decide (fuerEnthebung ≤ abgegeben) && decide (abgegeben ≤ anwesende) &&
      decide (anwesende ≤ wahlberechtigte) then
    some (decide (wahlberechtigte ≤ 2 * anwesende) && decide (2 * abgegeben ≤ 3 * fuerEnthebung) &&
      decide (0 < abgegeben))
  else none

inductive Ersatzwahlfrist where
  /-- Ersatzwahl rechnerisch bis zu diesem Tag. -/
  | bis (letzterTag : Datum)
  /-- Von der Ersatzwahl darf abgesehen werden (Befugnis). -/
  | darfUnterbleiben
  deriving DecidableEq, Repr

/-- § 27 Abs 4: Ersatzwahl binnen zwölf Wochen für die restliche Laufzeit; davon darf abgesehen werden, wenn bis zum
Beginn des regulären Wahlzeitraums weniger als sechs Monate bleiben. Ab dem Ende der Funktion `ende`. Vor dem
20. August 2026 (damals acht Wochen) `none`. -/
def ersatzwahlSpaetestens (ende wahlzeitraumBeginn : Datum) : Option Ersatzwahlfrist :=
  if ab2026 ende then
    some (if Datum.lt wahlzeitraumBeginn (Datum.plusMonate ende 6) then .darfUnterbleiben
      else .bis (Datum.plusTage ende 84))
  else none

/-! ## Anfechtung (§ 28) -/

/-- § 28 Abs 1: anfechten kann ein Wahlwerber, der eine Verletzung seines passiven Wahlrechts behauptet, und ein
Wahlberechtigter, der eine Verletzung seines aktiven Wahlrechts behauptet, sofern die Rechtswidrigkeit den Wahlausgang
beeinflusst haben könnte (Wertung). Vor dem 20. August 2026 (keine Wahlanfechtung in dieser Form) `none`. -/
def anfechtungsbefugt (wahlwerberPassivBehauptet wahlberechtigterAktivBehauptet : Bool) (einflussMoeglich : Wertung)
    (wahltag : Datum) : Option Wertung :=
  if ab2026 wahltag then
    some (Wertung.oder (Wertung.ofBool wahlwerberPassivBehauptet)
      (Wertung.und (Wertung.ofBool wahlberechtigterAktivBehauptet) einflussMoeglich))
  else none

/-- § 28 Abs 2 mit §§ 32 Abs 2, 33 Abs 2 AVG: letzter Tag der zwei Wochen ab der Bekanntgabe. Vor dem 20. August 2026
`none`. -/
def anfechtungsfristEnde (bekanntgabe : Datum) : Option Datum :=
  if ab2026 bekanntgabe then some (fristendeAvg33 (Datum.plusTage bekanntgabe 14)) else none

/-! ## Wählbarkeit (§§ 30 bis 33) -/

/-- § 30 Abs 2: wahlberechtigt zur Kommandantenwahl der Feuerwehr. -/
def wahlberechtigtFeuerwehr (aktivOderAusserDienst : Bool) (dienstMonateInDieserFeuerwehr : Nat) (neugruendung : Bool) : Bool :=
  aktivOderAusserDienst && (neugruendung || decide (12 ≤ dienstMonateInDieserFeuerwehr))

/-- Die Angaben eines Wahlwerbers. Die Funktionsjahre sind vollendete Jahre in den in § 32 bzw. § 32a genannten
Funktionen. -/
structure Werber where
  aktivInDieserEinheit : Bool
  aktivDienstMonate : Nat
  /-- § 30 Abs 3 Z 3: Verurteilung zu einer Freiheitsstrafe wegen Vorsatzdelikts, nicht getilgt. -/
  ungetilgteVerurteilung : Bool
  grundausbildung : Bool
  lehrgaenge : Bool
  /-- § 30 Abs 3 Z 4: Verpflichtung, die Lehrgänge innerhalb von zwei Jahren nach der ersten Wahl nachzuholen. -/
  nachholverpflichtung : Bool
  funktionsjahre : Nat
  funktionJetztOderVorperiode : Bool
  /-- In dieser Wahl vom passiven Wahlrecht ausgeschlossen: nach Nichtannahme (§ 26 Abs 6), bei der Ersatzwahl nach
  versäumter Nachholfrist (§ 30 Abs 3) oder nach der Entlassung aus der Funktion (§ 41 Abs 2). -/
  ausgeschlossenInDieserWahl : Bool
  deriving DecidableEq, Repr

/-- § 30 Abs 3 (nur Feuerwehrkommandant und Stellvertreter): aktiver Dienst in dieser Feuerwehr, 30 Monate aktive
Dienstzeit (außer bei Neugründung), keine ungetilgte Verurteilung, Grundausbildung und Lehrgänge (oder die
Nachholverpflichtung). Ob von den Lehrgängen abgesehen wird, sagt „kann“; eine Verpflichtung gibt `offen`. -/
def waehlbarKommandant (w : Werber) (neugruendung : Bool) (wahltag : Datum) : Option Wertung :=
  if ab2026 wahltag then
    some (Wertung.und (Wertung.ofBool (w.aktivInDieserEinheit && (neugruendung || decide (30 ≤ w.aktivDienstMonate)) &&
      !w.ungetilgteVerurteilung && !w.ausgeschlossenInDieserWahl && w.grundausbildung))
      (if w.lehrgaenge then .ja else if w.nachholverpflichtung then .offen else .nein))
  else none

/-- §§ 32 Abs 3, 32a Abs 3: passives Wahlrecht zum Abschnitts- (drei Jahre) oder Bereichskommandanten (fünf Jahre
Funktionsdauer). Die Funktion eines Bereichskommandanten oder Stellvertreters zählt auch für die zweite Voraussetzung. -/
def waehlbarUeberoertlich (a : Amt) (w : Werber) (wahltag : Datum) : Option Wertung :=
  if ab2026 wahltag then
    match a with
    | .abschnitt => some (Wertung.ofBool (w.aktivInDieserEinheit && decide (3 ≤ w.funktionsjahre) &&
        w.funktionJetztOderVorperiode && !w.ungetilgteVerurteilung && !w.ausgeschlossenInDieserWahl))
    | .bereich => some (Wertung.ofBool (w.aktivInDieserEinheit && decide (5 ≤ w.funktionsjahre) &&
        w.funktionJetztOderVorperiode && !w.ungetilgteVerurteilung && !w.ausgeschlossenInDieserWahl))
    | .feuerwehr | .land => none
  else none

/-- § 33 Abs 3: passives Wahlrecht zum Landeskommandanten: der amtierende Landeskommandant oder Stellvertreter, oder
ein aktives Mitglied, das die Funktion des Bereichskommandanten oder Stellvertreters derzeit innehat und sie seit
insgesamt mindestens fünf Jahren innehat, ohne Ausschließungsgrund. Wer in dieser Wahl ausgeschlossen ist (§ 26 Abs 6,
§ 41 Abs 2), ist nicht wählbar.
Der Text knüpft den Ausschließungsgrund sprachlich an die zweite Gruppe; für die erste `offen`, wenn eine ungetilgte
Verurteilung vorliegt. -/
def waehlbarLandeskommandant (amtiertAlsLandeskommandant aktiv bereichsfunktionJetzt : Bool) (bereichsjahre : Nat)
    (verurteilt ausgeschlossenInDieserWahl : Bool) (wahltag : Datum) : Option Wertung :=
  if ab2026 wahltag then
    some (if ausgeschlossenInDieserWahl then .nein
      else if amtiertAlsLandeskommandant then (if verurteilt then .offen else .ja)
      else Wertung.ofBool (aktiv && bereichsfunktionJetzt && decide (5 ≤ bereichsjahre) && !verurteilt))
  else none

/-- § 31 Abs 3: Zustimmungserklärung oder Ernennung binnen drei Wochen nach der Wahl des Betriebskommandanten. -/
def inhaberFristRechnerisch (wahltag : Datum) : Datum := Datum.plusTage wahltag 21

/-! ## Sätze -/

/-- **Die beiden Wahlrhythmen treffen nie zusammen:** kein Jahr ist zugleich Wahljahr der Feuerwehrkommandanten und der
Bereichskommandanten. -/
theorem wahljahr_getrennt (jahr : Nat) : ¬ (wahljahr .feuerwehr jahr = true ∧ wahljahr .bereich jahr = true) := by
  unfold wahljahr ersteWahl
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

example : wahljahr .feuerwehr 2027 = true ∧ wahljahr .abschnitt 2027 = true ∧ wahljahr .bereich 2028 = true ∧
    wahljahr .land 2028 = true ∧ wahljahr .feuerwehr 2028 = false ∧ wahljahr .feuerwehr 2006 = false := by decide

/-- Abschnitts- und Feuerwehrkommandanten haben dieselben Wahljahre, ebenso Landes- und Bereichskommandanten. -/
theorem wahljahr_paare (jahr : Nat) :
    wahljahr .abschnitt jahr = wahljahr .feuerwehr jahr ∧ wahljahr .land jahr = wahljahr .bereich jahr := ⟨rfl, rfl⟩

/-- Ab dem ersten Wahljahr kehrt das Wahljahr alle fünf Jahre wieder. -/
theorem wahljahr_periode_stmk (a : Amt) (jahr : Nat) (h : ersteWahl a ≤ jahr) : wahljahr a (jahr + 5) = wahljahr a jahr := by
  unfold wahljahr
  have h5 : jahr + 5 - ersteWahl a = jahr - ersteWahl a + 5 := by omega
  rw [h5]
  have h' : ersteWahl a ≤ jahr + 5 := by omega
  simp [h, h', Nat.add_mod_right]

example : wahljahr .feuerwehr (2027 + 5) = wahljahr .feuerwehr 2027 := by decide

/-- **Grenzen der Wahlzeiträume:** die Ränder gehören dazu, der Tag danach nicht. -/
theorem wahltermin_grenzen_stmk :
    regulaererWahltermin .feuerwehr ⟨2027, 1, 1⟩ = some true ∧ regulaererWahltermin .feuerwehr ⟨2027, 3, 31⟩ = some true ∧
    regulaererWahltermin .feuerwehr ⟨2027, 4, 1⟩ = some false ∧ regulaererWahltermin .feuerwehr ⟨2028, 3, 1⟩ = some false ∧
    regulaererWahltermin .land ⟨2028, 6, 15⟩ = some true ∧ regulaererWahltermin .land ⟨2028, 7, 16⟩ = some false ∧
    regulaererWahltermin .abschnitt ⟨2027, 9, 1⟩ = some true ∧ regulaererWahltermin .bereich ⟨2028, 4, 30⟩ = some true ∧
    regulaererWahltermin .feuerwehr ⟨2022, 3, 1⟩ = none := by decide +kernel

/-- Vier Wochen vor der Wahl am Montag, 1. März 2027: der 1. Februar 2027 ist rechtzeitig, der 2. nicht. -/
theorem ausschreibung_grenzen_stmk :
    ausschreibungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    ausschreibungRechtzeitig ⟨2027, 2, 2⟩ ⟨2027, 3, 1⟩ = some .nein := by decide +kernel

/-- Zehn Tage vor einem Wahltag am Mittwoch, 10. März 2027, ist Sonntag, der 28. Februar: eine Kandidatur an diesem Tag
oder am Samstag davor ist `offen` (der vorangehende Werktag ist Freitag, der 26. Februar); Montag, 1. März, ist zu spät. -/
theorem kandidatur_freier_tag :
    kandidaturGueltig .feuerwehr true 3 false false ⟨2027, 2, 26⟩ ⟨2027, 3, 10⟩ = some .ja ∧
    kandidaturGueltig .feuerwehr true 3 false false ⟨2027, 2, 27⟩ ⟨2027, 3, 10⟩ = some .offen ∧
    kandidaturGueltig .feuerwehr true 3 false false ⟨2027, 2, 28⟩ ⟨2027, 3, 10⟩ = some .offen ∧
    kandidaturGueltig .feuerwehr true 3 false false ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = some .nein := by decide +kernel

/-- Ohne drei Unterstützer ist die Kandidatur nur beim Abschnittskommandanten gültig. -/
theorem kandidatur_unterstuetzer :
    kandidaturGueltig .feuerwehr true 2 false false ⟨2027, 2, 1⟩ ⟨2027, 3, 10⟩ = some .nein ∧
    kandidaturGueltig .abschnitt true 0 false false ⟨2027, 9, 1⟩ ⟨2027, 10, 10⟩ = some .ja ∧
    kandidaturGueltig .abschnitt false 3 false false ⟨2027, 9, 1⟩ ⟨2027, 10, 10⟩ = some .nein ∧
    kandidaturGueltig .feuerwehr true 3 true false ⟨2027, 2, 1⟩ ⟨2027, 3, 10⟩ = some .nein ∧
    kandidaturGueltig .feuerwehr true 3 false true ⟨2027, 2, 1⟩ ⟨2027, 3, 10⟩ = some .nein := by decide +kernel

/-- Wahltag Mittwoch, 10. März 2027, der rechnerische Tag ist Sonntag, der 7.: an ihm und am Samstag davor `offen`,
am Freitag, dem 5., rechtzeitig, am 8. verspätet. -/
theorem uebermittlung_grenzen :
    uebermittlungRechtzeitig ⟨2027, 3, 5⟩ ⟨2027, 3, 10⟩ = some .ja ∧
    uebermittlungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 10⟩ = some .offen ∧
    uebermittlungRechtzeitig ⟨2027, 3, 7⟩ ⟨2027, 3, 10⟩ = some .offen ∧
    uebermittlungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 10⟩ = some .nein := by decide +kernel

/-- Bei Anwesenheit genau der Hälfte beschlussfähig, darunter nur die weitere Versammlung. -/
theorem beschluss_grenze :
    beschlussfaehig true 40 20 false ⟨2027, 1, 1⟩ = some true ∧
    beschlussfaehig true 40 19 false ⟨2027, 1, 1⟩ = some false ∧
    beschlussfaehig true 40 5 true ⟨2027, 1, 1⟩ = some true ∧
    beschlussfaehig false 40 40 false ⟨2027, 1, 1⟩ = some false ∧
    beschlussfaehig false 40 0 true ⟨2027, 1, 1⟩ = some false ∧
    beschlussfaehig true 40 20 false ⟨2026, 8, 19⟩ = none ∧
    beschlussfaehig true 40 40 false ⟨2027, 1, 1⟩ = some true ∧
    beschlussfaehig true 40 41 false ⟨2027, 1, 1⟩ = none := by decide

/-- Bei einem einzigen Kandidaten genügt Gleichstand nicht; in der Stichwahl entscheidet bei Gleichstand das Los. -/
theorem einzelkandidat_gleichstand (n : Nat) (d : Datum) (h : ab2026 d = true) :
    einzelkandidat n n d = some false ∧ stichwahl n n = .los := by
  unfold einzelkandidat absoluteMehrheit stichwahl
  constructor
  · rw [h]; simp; omega
  · simp

/-- Eine Ja-Stimme mehr als Nein genügt. -/
theorem einzelkandidat_mehrheit (n : Nat) (d : Datum) (h : ab2026 d = true) :
    einzelkandidat (n + 1) n d = some true := by
  unfold einzelkandidat absoluteMehrheit
  rw [h]; simp; omega

example : einzelkandidat 11 10 ⟨2027, 1, 1⟩ = some true ∧ einzelkandidat 10 10 ⟨2027, 1, 1⟩ = some false ∧
    einzelkandidat 11 10 ⟨2026, 8, 19⟩ = none ∧ stichwahl 11 10 = .ersterGewaehlt ∧
    stichwahl 10 11 = .zweiterGewaehlt ∧ absoluteMehrheit 10 20 = false ∧ absoluteMehrheit 11 20 = true := by decide

/-- Höchstalter: am Tag vor dem 65. Geburtstag noch nicht erloschen, ab dem Geburtstag erloschen. -/
theorem alter65_grenzen :
    funktionErloschenDurchAlter ⟨1962, 5, 10⟩ ⟨2027, 5, 8⟩ = some .nein ∧
    funktionErloschenDurchAlter ⟨1962, 5, 10⟩ ⟨2027, 5, 9⟩ = some .nein ∧
    funktionErloschenDurchAlter ⟨1962, 5, 10⟩ ⟨2027, 5, 10⟩ = some .ja := by decide +kernel

/-- Zurücklegung oder Ausscheiden beenden die Funktion unabhängig vom Alter. -/
theorem ausscheiden_beendet (g t : Datum) (z : Bool) (h : ab2026 t = true) : funktionErloschen g t true z = some .ja := by
  unfold funktionErloschen funktionErloschenDurchAlter
  simp only [h, ite_true, Option.map_some]
  congr 1

example : funktionErloschen ⟨1990, 1, 1⟩ ⟨2027, 1, 1⟩ false true = some .ja ∧
    funktionErloschen ⟨1990, 1, 1⟩ ⟨2027, 1, 1⟩ false false = some .nein := by decide +kernel

/-- Vertrauensfrage: ein Drittel genügt für die Einberufung; die Enthebung braucht zwei Drittel der abgegebenen Stimmen
und die Hälfte der Wahlberechtigten. -/
theorem abwahl_grenzen :
    vertrauensversammlungZuBerufen 30 10 ⟨2027, 1, 1⟩ = some true ∧
    vertrauensversammlungZuBerufen 30 9 ⟨2027, 1, 1⟩ = some false ∧
    enthoben 30 15 10 15 ⟨2027, 1, 1⟩ = some true ∧ enthoben 30 15 9 15 ⟨2027, 1, 1⟩ = some false ∧
    enthoben 30 14 14 14 ⟨2027, 1, 1⟩ = some false ∧ enthoben 30 30 0 0 ⟨2027, 1, 1⟩ = some false ∧
    enthoben 30 15 10 15 ⟨2026, 8, 19⟩ = none ∧
    enthoben 30 15 16 15 ⟨2027, 1, 1⟩ = none ∧ enthoben 30 15 10 16 ⟨2027, 1, 1⟩ = none ∧
    enthoben 30 31 20 30 ⟨2027, 1, 1⟩ = none ∧
    enthoben 30 15 1 1 ⟨2027, 1, 1⟩ = some true ∧
    vertrauensversammlungZuBerufen 30 10 ⟨2026, 8, 19⟩ = none := by decide

/-- Endet die Funktion am 1. Juli 2029 und beginnt der reguläre Zeitraum erst 2032, ist binnen zwölf Wochen zu wählen;
kurz vor dem Zeitraum darf abgesehen werden. -/
theorem ersatzwahl_grenzen_stmk :
    ersatzwahlSpaetestens ⟨2029, 7, 1⟩ ⟨2032, 1, 1⟩ = some (.bis ⟨2029, 9, 23⟩) ∧
    ersatzwahlSpaetestens ⟨2031, 7, 1⟩ ⟨2032, 1, 1⟩ = some (.bis ⟨2031, 9, 23⟩) ∧
    ersatzwahlSpaetestens ⟨2031, 7, 2⟩ ⟨2032, 1, 1⟩ = some .darfUnterbleiben ∧
    ersatzwahlSpaetestens ⟨2026, 8, 19⟩ ⟨2032, 1, 1⟩ = none := by decide +kernel

/-- Anfechtungsbefugnis: der Wahlberechtigte nur, wenn die Rechtswidrigkeit den Ausgang beeinflusst haben könnte. -/
theorem anfechtung_befugnis :
    anfechtungsbefugt true false .nein ⟨2027, 1, 1⟩ = some .ja ∧
    anfechtungsbefugt false true .nein ⟨2027, 1, 1⟩ = some .nein ∧
    anfechtungsbefugt false true .ja ⟨2027, 1, 1⟩ = some .ja ∧
    anfechtungsbefugt false false .ja ⟨2027, 1, 1⟩ = some .nein ∧
    anfechtungsbefugt true false .nein ⟨2026, 8, 19⟩ = none := by decide

/-- **Weihnachten:** Bekanntgabe am 11. Dezember 2026; zwei Wochen führen auf den 25. Dezember, die Frist endet am
Montag, dem 28. Dezember. -/
theorem anfechtung_weihnachten : anfechtungsfristEnde ⟨2026, 12, 11⟩ = some ⟨2026, 12, 28⟩ := by decide +kernel

example : anfechtungsfristEnde ⟨2027, 3, 1⟩ = some ⟨2027, 3, 15⟩ ∧ anfechtungsfristEnde ⟨2026, 8, 19⟩ = none := by
  decide +kernel

/-- Die Voraussetzungen der Betriebsfeuerwehr: 20 Wochenstunden genügen, 19 nicht; ohne Eignungsentscheidung `offen`. -/
theorem betrieb_grenzen :
    betriebsaufnahme ⟨⟨2000, 1, 1⟩, true, 20, .ja, false⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    betriebsaufnahme ⟨⟨2000, 1, 1⟩, true, 19, .ja, false⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    betriebsaufnahme ⟨⟨2000, 1, 1⟩, true, 20, .offen, false⟩ ⟨2027, 1, 1⟩ = some .offen ∧
    betriebsaufnahme ⟨⟨2000, 1, 1⟩, true, 20, .ja, true⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    betriebsaufnahme ⟨⟨2012, 1, 2⟩, true, 40, .ja, false⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    betriebsaufnahme ⟨⟨1957, 1, 1⟩, true, 40, .ja, false⟩ ⟨2027, 1, 2⟩ = some .nein ∧
    betriebsaufnahme ⟨⟨2000, 1, 1⟩, true, 40, .ja, false⟩ ⟨2018, 4, 19⟩ = none := by decide +kernel

example : verbleibMoeglich .ja .ja true ⟨2027, 1, 1⟩ = some .ja ∧
    verbleibMoeglich .ja .ja false ⟨2027, 1, 1⟩ = some .nein ∧
    verbleibMoeglich .ja .offen true ⟨2027, 1, 1⟩ = some .offen ∧
    verbleibMoeglich .ja .ja true ⟨2018, 4, 19⟩ = none := by decide

/-- Wählbarkeit zum Feuerwehrkommandanten: 30 Monate genügen, 29 nicht; die Nachholverpflichtung lässt `offen`, eine
Verurteilung schließt aus. -/
theorem kommandant_grenzen_stmk :
    waehlbarKommandant ⟨true, 30, false, true, true, false, 0, false, false⟩ false ⟨2027, 3, 1⟩ = some .ja ∧
    waehlbarKommandant ⟨true, 29, false, true, true, false, 0, false, false⟩ false ⟨2027, 3, 1⟩ = some .nein ∧
    waehlbarKommandant ⟨true, 29, false, true, true, false, 0, false, false⟩ true ⟨2027, 3, 1⟩ = some .ja ∧
    waehlbarKommandant ⟨true, 30, false, true, false, true, 0, false, false⟩ false ⟨2027, 3, 1⟩ = some .offen ∧
    waehlbarKommandant ⟨true, 30, false, true, false, false, 0, false, false⟩ false ⟨2027, 3, 1⟩ = some .nein ∧
    waehlbarKommandant ⟨true, 30, true, true, true, false, 0, false, false⟩ false ⟨2027, 3, 1⟩ = some .nein ∧
    waehlbarKommandant ⟨true, 30, false, true, true, false, 0, false, true⟩ false ⟨2027, 3, 1⟩ = some .nein := by decide +kernel

theorem ueberoertlich_grenzen :
    waehlbarUeberoertlich .abschnitt ⟨true, 0, false, true, true, false, 3, true, false⟩ ⟨2027, 10, 1⟩ = some .ja ∧
    waehlbarUeberoertlich .abschnitt ⟨true, 0, false, true, true, false, 2, true, false⟩ ⟨2027, 10, 1⟩ = some .nein ∧
    waehlbarUeberoertlich .bereich ⟨true, 0, false, true, true, false, 4, true, false⟩ ⟨2028, 2, 1⟩ = some .nein ∧
    waehlbarUeberoertlich .bereich ⟨true, 0, false, true, true, false, 5, true, false⟩ ⟨2028, 2, 1⟩ = some .ja ∧
    waehlbarUeberoertlich .bereich ⟨true, 0, false, true, true, false, 5, false, false⟩ ⟨2028, 2, 1⟩ = some .nein ∧
    waehlbarUeberoertlich .bereich ⟨true, 0, false, true, true, false, 5, true, true⟩ ⟨2028, 2, 1⟩ = some .nein ∧
    waehlbarLandeskommandant false true true 5 false false ⟨2028, 7, 1⟩ = some .ja ∧
    waehlbarLandeskommandant false true false 5 false false ⟨2028, 7, 1⟩ = some .nein ∧
    waehlbarLandeskommandant false true true 4 false false ⟨2028, 7, 1⟩ = some .nein ∧
    waehlbarLandeskommandant true true false 0 false false ⟨2028, 7, 1⟩ = some .ja ∧
    waehlbarLandeskommandant true true false 0 true false ⟨2028, 7, 1⟩ = some .offen ∧
    waehlbarLandeskommandant true true false 0 false true ⟨2028, 7, 1⟩ = some .nein := by decide +kernel

example : wahlberechtigtFeuerwehr true 12 false = true ∧ wahlberechtigtFeuerwehr true 11 false = false ∧
    wahlberechtigtFeuerwehr true 0 true = true ∧ wahlberechtigtFeuerwehr false 40 false = false := by decide

example : inhaberFristRechnerisch ⟨2027, 3, 1⟩ = ⟨2027, 3, 22⟩ := by decide +kernel

end AustrianLawLean.StmkFwG.Mitglieder
