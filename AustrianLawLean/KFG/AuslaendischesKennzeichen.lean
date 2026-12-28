import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KFG.Fristenhemmung

/-!
# Mit ausländischem Kennzeichen in Österreich fahren (§§ 62, 79, 82, 83, 85, 86 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 62 (`NOR40256451`), § 79 (`NOR40279592`), § 82 (`NOR40277038`), § 83 (`NOR40213184`), § 85 (`NOR40109530`), § 86 (`NOR40147626`).

* **Sie wohnen in Österreich:** Ein Auto mit ausländischem Kennzeichen dürfen Sie nur einen Monat lang fahren. Der Monat läuft ab dem Tag, an dem das Auto zum ersten Mal nach Österreich kam. Eine Fahrt ins Ausland ändert daran nichts.
* **Verlängerung:** ein weiterer Monat, wenn Sie glaubhaft machen, dass die Zulassung nicht früher möglich war.
* **Sie wohnen im Ausland:** Sie dürfen ein Jahr lang fahren. Reist das Auto aus und wieder ein, beginnt das Jahr neu.
* **Gegenbeweis:** Wer in Österreich wohnt, kann nachweisen, dass das Auto seinen Standort in Wahrheit im Ausland hat. Das gelingt, wenn es ganz überwiegend nicht in Österreich verwendet wird.
* **Wer gemeint ist:** Es zählt, wer das Auto nach Österreich einbringt oder wer es auf eigene Rechnung gebraucht und darüber bestimmt (Halter). Wer nur am Steuer sitzt, zählt nicht.
* **Firmenwagen:** Wer in Österreich wohnt und über das Auto eines ausländischen Unternehmens auch privat verfügen kann, ist nach der Rechtsprechung Verwender. Dann gilt der Monat, außer der Gegenbeweis gelingt (VwGH Ra 2024/15/0001).
* **Ukrainische Kennzeichen von Vertriebenen:** Die Ausnahme von der Jahresfrist ist am 30. Juli 2026 weggefallen. Für Autos, die vorher schon da waren, gelten Übergangsfristen bis 30. Mai 2027 oder 30. Juli 2027 (§ 132 Abs 38).
* **Zeichen am Heck:** EU-Kennzeichen mit Länderbuchstaben genügen. Andere brauchen zusätzlich das Unterscheidungszeichen, etwa „CH“.
* **Seit wann:** § 82 gilt in dieser Fassung seit 24. April 2026, § 79 seit 30. Juli 2026, § 62 seit 23. Dezember 2023, § 83 seit 7. März 2019, § 86 seit 7. November 2013 und § 85 seit 19. August 2009. Für frühere Zeiten ist das Modell nicht geprüft, außer es steht etwas dabei.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Norm `KFG 1967 §79`, `§82 Abs1`, `§82 Abs3`, `§82 Abs4`, `§82 Abs5`, `§82 Abs8`, `§83`, `§85`, `§86` und `§62` beim VwGH, `§82` beim VfGH und BVwG, `§62` beim OGH, nur Rechtssätze): beim VwGH 30 (20 gelesen), 1, 0, 3, 0, 74, 0, 1, 23 (20 gelesen) und 0 Treffer, VfGH 2, BVwG 0, OGH 19.

* **VwGH Ra 2024/02/0164, 18. 9. 2024** (`ECLI:AT:VWGH:2024:RA2024020164.L02`): Rechtswidrig ist die Verwendung, wenn seit der erstmaligen Einbringung mehr als ein Monat vergangen ist, »unabhängig davon, ob in der Zwischenzeit eine vorübergehende Verbringung aus dem Bundesgebiet erfolgt ist«.
* **VwGH 2011/16/0221, 21. 11. 2013** (`ECLI:AT:VWGH:2013:2011160221.X02`): Bei der Jahresfrist des § 79 beginnt die Frist bei neuerlicher Einbringung »zweifelsfrei neuerlich zu laufen«. Die Monatsfrist ist auf das Fahrzeug bezogen, nicht auf eine Person (`X01`). Dieselbe Entscheidung ließ zur alten Fassung auch den Monat nach einer Ausreise neu beginnen; das ist seit 24. April 2014 überholt.
* **VwGH 2009/16/0107, 27. 1. 2010** (`ECLI:AT:VWGH:2010:2009160107.X02`): Es kommt darauf an, »von wem das Fahrzeug im Inland verwendet wird«. Ohne Hauptwohnsitz im Inland gilt die Jahresfrist, mit Hauptwohnsitz die Monatsfrist.
* **VwGH Ra 2025/15/0033, 2. 9. 2026** (`ECLI:AT:VWGH:2026:RA2025150033.L01`): Die Beweislast für den Gegenbeweis trifft den Verwender.
* **VwGH Ra 2019/16/0152, 23. 9. 2021** (`ECLI:AT:VWGH:2021:RA2019160152.L00`, Rn 14, mit Verweis auf VwGH 2008/15/0276): Der Gegenbeweis ist »(jedenfalls) als erbracht anzusehen, wenn das Fahrzeug weitaus überwiegend nicht in Österreich verwendet wird«.
* **VwGH Ra 2024/15/0001, 10. 12. 2025** (`ECLI:AT:VWGH:2025:RA2024150001.L00`, Revision zurückgewiesen): Verwender ist der Halter, also die Person, »die das Fahrzeug auf eigene Rechnung in Gebrauch und die Verfügungsgewalt darüber hat« (Rn 20). Ein Gesellschafter und Geschäftsführer mit Wohnsitz in Österreich war Verwender des Autos seiner deutschen GmbH, weil er es auch privat nutzen konnte und nutzte (Rn 22 bis 24).
* **VwGH Ro 2021/16/0010, 17. 6. 2024** (`ECLI:AT:VWGH:2024:RO2021160010.J03`): Eine bloße Betriebsstätte in Österreich löst die Vermutung nicht aus. Nötig ist ein Hauptwohnsitz oder Sitz.
* **VfGH G 72/2014, 2. 12. 2014** (`ECLI:AT:VFGH:2014:G72.2014`): Die Regel, dass eine Ausreise den Monat nicht unterbricht, durfte nicht rückwirkend gelten. Sie gilt seit 24. April 2014.
* **VwGH 97/02/0048, 30. 5. 1997** (`ECLI:AT:VWGH:1997:1997020048.X01`): Ein in das Kennzeichen integriertes Zeichen reicht nicht. Für EU-Kennzeichen ist das durch § 82 Abs 4 Satz 4 überholt.

## Materialien

Ausschussbericht 581 der Beilagen XXVIII. GP, S. 11 und 12, zu §§ 79 und 132 Abs 38: »Deshalb wird die einmonatige Frist auf sechs Monate verlängert.« Beschlossen und kundgemacht sind zehn Monate. Es gilt der Gesetzestext.

## Zweifel

* **Dienstfahrten und Mietwagen:** Ob bloße Dienstfahrten für ein ausländisches Unternehmen genügen, hat der VwGH in Ra 2024/15/0001 nicht entschieden. Zu Mietwagen aus dem Ausland sagt er dort nichts. Das Modell sagt `offen` (`halterUnklar`).
* **Unionsrecht:** Eine Zulassungssteuer bei dauerhafter Verwendung in Österreich hält der VwGH dem Grunde nach für zulässig (Ra 2024/15/0001 `L01`). Was bei nur kurzer Verwendung gilt, ist hier nicht geprüft.
* **Einbringung genau am 30. Juli 2026:** Das Gesetz sagt „bis zum Inkrafttreten“, der Ausschussbericht »vor dem Inkrafttreten«. Ob für diesen Tag die zehn Monate gelten, ist `offen`.
* **Papiere (§ 82 Abs 3):** Nach dem Wortlaut entfallen die Angaben nur, wenn der Schein auf Deutsch ist, aus einem Vertragsstaat kommt und mit einem zwischenstaatlichen Zulassungsschein vorgewiesen wird. Ob schon eines davon genügt, ist `offen`.
* **Ukrainische Kennzeichen, 30. Mai oder 30. Juli 2027:** Ob Geflüchtete in Österreich schon ihren Hauptwohnsitz haben, ist eine Frage des Einzelfalls. Wer sicher gehen will, lässt das Auto bis 30. Mai 2027 zu.
* **Weiterer Monat für ukrainische Kennzeichen:** Ob nach den zehn Monaten noch ein Monat dazukommen kann, sagt § 132 Abs 38 nicht. Das Modell sagt `offen`.
* **Zwei Monate:** Das Modell zählt den weiteren Monat ab der Einbringung als zweiten Monat. Bei Fristen vom Monatsletzten kann das um Tage abweichen.
* **Frühjahr 2020:** Fristen, die damals liefen, können gehemmt gewesen sein (§ 132a, `KFG.Fristenhemmung`). Das Ergebnis ist dann `offen` statt `nein`.
* **Zuzug:** Wer nach Österreich zieht und das Auto schon länger im Land hatte, kann den Monat schon verbraucht haben. Das Gesetz nimmt den Zuzug nicht aus; das Modell rechnet nach dem Wortlaut.

## Nicht modelliert

* @nicht-modelliert 10011384/p62/abs3/satz2: Stichproben bei Fahrzeugen aus dem EWR.
* @nicht-modelliert 10011384/p62/abs4: Fahrzeuge ausländischer Staaten und Körperschaften.
* @nicht-modelliert 10011384/p62/abs5: Unfallmeldungen an den Versicherungsverband.
* @nicht-modelliert 10011384/p82/abs1a: Übereinkommen über Probekennzeichen.
* @nicht-modelliert 10011384/p82/abs2/satz2: Bestätigung und Belehrung an der Grenze.
* @nicht-modelliert 10011384/p82/abs3/satz3: Ersatz für einen verlorenen ausländischen Zulassungsschein.
* @nicht-modelliert 10011384/p82/abs4/satz2: Kennzeichen in anderer Schrift.
* @nicht-modelliert 10011384/p82/abs5: Maße, Gewichte und Ladung.
* @nicht-modelliert 10011384/p82/abs7: Einreise gefährlicher oder zu großer Fahrzeuge.
* @nicht-modelliert 10011384/p82/abs9/satz2: Inhalt der Verständigung.
* @nicht-modelliert 10011384/p83/t1/satz2: Zollrecht bleibt unberührt.
* @nicht-modelliert 10011384/p85/abs2: Haftung bei ausländischen Mopeds.
* @nicht-modelliert 10011384/p86/abs2/satz1: Zuständige Behörde.
* @nicht-modelliert 10011384/p86/abs3: Aufgehoben.
* @nicht-modelliert 10011384/p86/abs4: Aufgehoben.
* Normverbrauchsabgabe und Kraftfahrzeugsteuer bei widerrechtlicher Verwendung (eigene Gesetze).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 62, 79, 82, 83, 85, 86, 132 Abs 38 KFG: ein Monat oder ein Jahr mit ausländischem Kennzeichen, ukrainische Kennzeichen, Unterscheidungszeichen, Grüne Karte, Anhänger | `monat_ausreise_hilft_nicht`, `auslandsauto_ein_monat`, `gast_ein_jahr`, `ukraine_uebergang`

namespace AustrianLawLean.KFG.AuslaendischesKennzeichen

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ### Ein Monat oder ein Jahr (§§ 79, 82 Abs 8, 132 Abs 38) -/

/-- Wer das Auto nach Österreich eingebracht hat oder hier verwendet. Verwender ist, wer es auf eigene Rechnung gebraucht und darüber bestimmt (Halter, § 5 Abs 1 EKHG), nicht schon, wer am Steuer sitzt. -/
inductive Verwender where
  /-- Mensch mit Hauptwohnsitz oder Unternehmen mit Sitz in Österreich. -/
  | wohntHier
  /-- Unternehmen mit Sitz im Ausland, aber einer Betriebsstätte in Österreich. -/
  | nurBetriebsstaette
  /-- Wohnt hier, fährt aber nur dienstlich mit dem Auto eines ausländischen Unternehmens oder mit einem Mietwagen aus dem Ausland. -/
  | halterUnklar
  /-- Hauptwohnsitz oder Sitz im Ausland. -/
  | wohntImAusland
  deriving DecidableEq, Repr

/-- § 82 Abs 8 Satz 1: Hat das Auto seinen dauernden Standort in Österreich? `gegenbeweis`: Ist nachgewiesen, dass der Standort im Ausland liegt?
    * @key 10011384/p82/abs8/satz1 -/
def standortHier (v : Verwender) (gegenbeweis : Wertung) : Wertung :=
  match v with
  | .wohntHier => gegenbeweis.nicht
  | .nurBetriebsstaette | .halterUnklar => if gegenbeweis = .ja then .nein else .offen
  | .wohntImAusland => .nein

/-- Tag, an dem die Ausnahme für ukrainische Kennzeichen wegfiel (BGBl. I Nr. 79/2026, § 135 Abs 51 Z 1). -/
def ukraineStichtag : Datum := ⟨2026, 7, 30⟩

/-- Das Auto. -/
structure Auto where
  /-- Ukrainisches Kennzeichen, verwendet von jemandem mit vorübergehendem Aufenthaltsrecht als Vertriebener. -/
  ukraineSchutz : Bool
  /-- Tag, an dem das Auto zum ersten Mal nach Österreich kam. -/
  ersteEinbringung : Datum
  /-- Tag der letzten Einreise. -/
  letzteEinbringung : Datum
  deriving DecidableEq, Repr

/-- § 79, § 132 Abs 38 Satz 1: Letzter erlaubter Tag, wenn der Standort im Ausland liegt.
    * @key 10011384/p79/t1
    * @key 10011384/p132/abs38/satz1 -/
def jahresende (a : Auto) : Datum :=
  if a.ukraineSchutz && Datum.lt a.letzteEinbringung ukraineStichtag then ukraineStichtag.plusJahre 1 else a.letzteEinbringung.plusJahre 1

/-- § 132 Abs 38 Satz 2: Gilt für das Auto die Übergangsfrist von zehn Monaten? Für eine Einbringung genau am 30. Juli 2026 ist das `offen`.
    * @key 10011384/p132/abs38/satz2 -/
def zehnMonate (a : Auto) : Wertung :=
  if !a.ukraineSchutz then .nein else if Datum.lt a.ersteEinbringung ukraineStichtag then .ja
  else if a.ersteEinbringung = ukraineStichtag then .offen else .nein

/-- § 82 Abs 8 Satz 2 und 3, § 132 Abs 38 Satz 2: Letzter sicher erlaubter Tag, wenn der Standort in Österreich liegt.
    * @key 10011384/p82/abs8/satz2
    * @key 10011384/p82/abs8/satz3 -/
def monatsende (a : Auto) : Datum := if zehnMonate a = .ja then ukraineStichtag.plusMonate 10 else a.ersteEinbringung.plusMonate 1

/-- § 82 Abs 8 Satz 2 bis 5: Fahren am Tag `heute` bei Standort in Österreich. `glaubhaft`: Die Zulassung war im ersten Monat nicht möglich.
    * @key 10011384/p82/abs8/satz5 -/
def beiStandortHier (a : Auto) (glaubhaft : Bool) (heute : Datum) : Wertung :=
  let ende := a.ersteEinbringung.plusMonate (if glaubhaft then 2 else 1)
  if Datum.le heute (monatsende a) then .ja
  else match zehnMonate a with
    | .ja => if glaubhaft && Datum.le heute (ukraineStichtag.plusMonate 11) then .offen else .nein
    | .offen => if Datum.le heute ende then .ja else if Datum.le heute (ukraineStichtag.plusMonate (if glaubhaft then 11 else 10)) then .offen else .nein
    | .nein => Fristenhemmung.mitHemmung a.ersteEinbringung ende heute (Wertung.ofBool (Datum.le heute ende))

/-- Rechnet das Modell für dieses Auto und diesen Tag? Nicht vor der letzten Einreise, nicht bei vertauschten Tagen, nicht vor dem 24. April 2014 (damals galt für die Ausreise eine andere Regel) und bei ukrainischen Kennzeichen nicht vor dem 30. Juli 2026 (die damalige Ausnahme von der Jahresfrist kam erst mit BGBl. I Nr. 116/2024). -/
def rechenbar (a : Auto) (heute : Datum) : Bool :=
  Datum.le a.ersteEinbringung a.letzteEinbringung && Datum.le a.letzteEinbringung heute && Datum.le ⟨2014, 4, 24⟩ heute && !(a.ukraineSchutz && Datum.lt heute ukraineStichtag)

/-- § 82 Abs 8 Satz 4 und 6: Sind Zulassungsschein und Kennzeichentafeln am Tag `heute` abzuliefern, wenn der Standort in Österreich liegt und das Auto hier nicht zugelassen ist? `none`: siehe `rechenbar`.
    * @key 10011384/p82/abs8/satz4
    * @key 10011384/p82/abs8/satz6 -/
def abliefern (a : Auto) (glaubhaft : Bool) (heute : Datum) : Option Wertung :=
  if rechenbar a heute then some (beiStandortHier a glaubhaft heute).nicht else none

/-- §§ 79 und 82 Abs 8: Ist die Frist für das Fahren mit dem ausländischen Kennzeichen am Tag `heute` noch offen? Versicherung, Papiere und Pickerl prüft die Funktion nicht. `none`: siehe `rechenbar`. -/
def darfFahren (v : Verwender) (gegenbeweis : Wertung) (a : Auto) (glaubhaft : Bool) (heute : Datum) : Option Wertung :=
  if !rechenbar a heute then none else
  let hier := beiStandortHier a glaubhaft heute
  let dort := Fristenhemmung.mitHemmung a.letzteEinbringung (jahresende a) heute (Wertung.ofBool (Datum.le heute (jahresende a)))
  some <| match standortHier v gegenbeweis with
    | .ja => hier
    | .nein => dort
    | .offen => if hier = dort then hier else .offen

/-- § 82 Abs 8 Satz 7: Gibt es Geld für abgelieferte Tafeln?
    * @key 10011384/p82/abs8/satz7 -/
def entschaedigungFuerAblieferung : Bool := false

/-- § 82 Abs 9: Muss die Polizei das Auto der Finanz melden, wenn sie es am Tag `heute` hier fahrend antrifft und der Standort in Österreich liegt? Dort geht es dann um Normverbrauchsabgabe und Steuer. Gemeldet wird eine Übertretung des Abs 8. `none` vor dem 1. Juli 2020: Damals war eine andere Stelle zuständig (BGBl. I Nr. 104/2019).
    * @key 10011384/p82/abs9/satz1 -/
def meldungAnFinanz (a : Auto) (glaubhaft : Bool) (heute : Datum) : Option Wertung :=
  if Datum.lt heute ⟨2020, 7, 1⟩ then none else abliefern a glaubhaft heute

/-! ### Zulassung, Papiere und Zeichen (§ 82 Abs 1 bis 4a) -/

/-- Wie das Fahrzeug im Ausland zugelassen ist. -/
inductive Zulassung where
  /-- Zugelassen in einem Staat des Pariser, Genfer oder Wiener Übereinkommens. -/
  | vertragsstaat
  /-- Gültiges Zoll-, Überstellungs- oder Probekennzeichen eines solchen Staates. -/
  | befristetesKennzeichen
  /-- Anhänger, der im Heimatstaat das Kennzeichen des Zugfahrzeugs führt. -/
  | anhaengerMitZugfahrzeug
  | andererStaat
  deriving DecidableEq, Repr

/-- § 82 Abs 1 und 2: Ist das Fahrzeug für Österreich ausreichend zugelassen? `fuehrtEigenes`: Es führt das ihm zugewiesene Kennzeichen. Aus anderen Staaten geht es nur am Tag der Einreise und in den drei Tagen danach.
    * @key 10011384/p82/abs1/satz1
    * @key 10011384/p82/abs1/satz2
    * @key 10011384/p82/abs1/satz3
    * @key 10011384/p82/abs2/satz1 -/
def anerkannt (z : Zulassung) (fuehrtEigenes vorlaeufigZugelassen : Bool) (einreise heute : Datum) : Bool :=
  fuehrtEigenes && match z with
    | .andererStaat => vorlaeufigZugelassen || (Datum.le einreise heute && Datum.le heute (einreise.plusTage 3))
    | _ => true

/-- § 82 Abs 3 Satz 1 und 2: Reicht das Papier, das der Lenker mitführt? `original`: Zulassungsschein oder eine von der Ausstellungsbehörde beglaubigte Fotokopie. `zwischenstaatlich`: Der zwischenstaatliche Zulassungsschein liegt auch vor. `datenLeichtErkennbar`: Name, Anschrift, Marke, Type, Fahrgestellnummer, Kennzeichen und Tag der Zulassung sind leicht zu entnehmen.
    * @key 10011384/p82/abs3/satz1
    * @key 10011384/p82/abs3/satz2 -/
def papierReicht (original deutsch vertragsstaat zwischenstaatlich datenLeichtErkennbar : Bool) : Wertung :=
  if !original then .nein else if datenLeichtErkennbar || (deutsch && vertragsstaat && zwischenstaatlich) then .ja
  else if deutsch || vertragsstaat || zwischenstaatlich then .offen else .nein

/-- § 82 Abs 4 Satz 1 und 4: Braucht das Fahrzeug hinten ein eigenes Unterscheidungszeichen?
    * @key 10011384/p82/abs4/satz1
    * @key 10011384/p82/abs4/satz4 -/
def zeichenNoetig (euKennzeichenMitLaenderbuchstaben ersterVonZweiAnhaengern : Bool) : Bool := !euKennzeichenMitLaenderbuchstaben && !ersterVonZweiAnhaengern

/-- § 82 Abs 4 Satz 3: Darf das Zeichen eines anderen Staates am Auto sein?
    * @key 10011384/p82/abs4/satz3 -/
def fremdesZeichenErlaubt : Bool := false

/-- § 82 Abs 4a: Zählt ein ausländisches Elektroauto wie eines mit grüner Schrift? `erkennbar`: durch eine klar erkennbare amtliche Kennzeichnung. `nachweis`: Aus ihr oder aus Unterlagen ergibt sich der reine Elektro- oder Wasserstoffantrieb.
    * @key 10011384/p82/abs4a -/
def wieGrueneTafel (erkennbar nachweis : Bool) : Bool := erkennbar && nachweis

/-- § 82 Abs 6, § 85 Abs 1: Hält ein ausländisches Moped, das im Heimatstaat nicht zugelassen werden muss, die Grenze von 50 cm³ ein? Unterscheidungszeichen und Versicherung braucht es auch, die Funktion prüft sie nicht.
    * @key 10011384/p82/abs6
    * @key 10011384/p85/abs1 -/
def mopedOhneZulassung (hubraumCm3 : Nat) : Bool := decide (hubraumCm3 ≤ 50)

/-- § 83 Satz 1: Ist ein ausländischer Anhänger an einem österreichischen Auto richtig gekennzeichnet? Nur mit der roten Tafel, die das ausländische Kennzeichen verdeckt.
    * @key 10011384/p83/t1/satz1 -/
def auslaendischerAnhaenger (roteTafel verdecktAuslaendisches : Bool) : Bool := roteTafel && verdecktAuslaendisches

/-! ### Versicherung und Aberkennung (§§ 62, 86) -/

/-- Woraus die Versicherungsdeckung folgt. -/
inductive Deckung where
  /-- Unterstellte Deckung nach dem Abkommen der Versicherungsbüros, vor allem für den EWR. -/
  | unterstellt
  | grueneKarte
  | grenzversicherung
  | keine
  deriving DecidableEq, Repr

/-- § 62 Abs 1: Reicht diese Deckung für die Fahrt auf der öffentlichen Straße? Das gilt auch für Mopeds ohne Kennzeichen. Befreite Fahrzeuge ausländischer Staaten (Abs 4) sind nicht erfasst.
    * @key 10011384/p62/abs1/satz1
    * @key 10011384/p62/abs1/satz2 -/
def gedeckt (d : Deckung) : Bool := d != .keine

/-- § 62 Abs 2 und 3: Ist die Einreise an der Grenze zu verhindern? Bei Fahrzeugen aus dem EWR nicht.
    * @key 10011384/p62/abs2/satz1
    * @key 10011384/p62/abs2/satz2
    * @key 10011384/p62/abs3/satz1 -/
def einreiseVerhindern (ausEwr : Bool) (d : Deckung) (karteVorgewiesen : Bool) : Bool :=
  !ausEwr && match d with
    | .unterstellt | .grenzversicherung => false
    | .grueneKarte => !karteVorgewiesen
    | .keine => true

/-- § 86 Abs 1: Kann die Behörde das Recht aberkennen, mit dem ausländischen Zulassungsschein zu fahren? `offen`: Sie kann. `unsicher`: Das Fahrzeug ist nicht verkehrs- und betriebssicher. `zuLautOderSchmutzig`: Es macht vermeidbaren Lärm, Rauch, üblen Geruch oder Abgas. `faehrtErstNachBehebung`: Glaubhaft ist, dass es erst nach der Behebung wieder fährt (alles § 44 Abs 1 lit a). Bei einem unsicheren Fahrzeug berücksichtigt das Modell diese Zusage nicht.
    * @key 10011384/p86/abs1/satz1
    * @key 10011384/p86/abs1/lita
    * @key 10011384/p86/abs1/litb -/
def aberkennen (unsicher zuLautOderSchmutzig faehrtErstNachBehebung : Bool) (d : Deckung) : Wertung :=
  if unsicher || (zuLautOderSchmutzig && !faehrtErstNachBehebung) || !gedeckt d then .offen else .nein

/-- § 86 Abs 2 Satz 2: Bekommt der Besitzer Zulassungsschein und Tafeln nach der Aberkennung zurück? Ja, nach Ablauf der festgesetzten Frist oder bei der Ausreise.
    * @key 10011384/p86/abs2/satz2 -/
def zurueckNachAberkennung (fristVorbei reistAus : Bool) : Bool := fristVorbei || reistAus

/-! ### Sätze -/

/-- Ein Auto aus Deutschland, das am 10. März 2027 zum ersten Mal nach Österreich kommt. -/
def auto : Auto := ⟨false, ⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩⟩

/-- **Ein Monat:** Wer hier wohnt, darf bis 10. April 2027 fahren. War die Zulassung nachweislich nicht früher möglich, bis 10. Mai. -/
theorem auslandsauto_ein_monat :
    darfFahren .wohntHier .nein auto false ⟨2027, 4, 10⟩ = some .ja ∧ darfFahren .wohntHier .nein auto false ⟨2027, 4, 11⟩ = some .nein ∧ darfFahren .wohntHier .nein auto true ⟨2027, 5, 10⟩ = some .ja ∧
    darfFahren .wohntHier .nein auto true ⟨2027, 5, 11⟩ = some .nein ∧ darfFahren .wohntHier .nein auto false ⟨2027, 3, 9⟩ = none ∧
    darfFahren .wohntHier .nein auto false ⟨2027, 3, 10⟩ = some .ja := by decide +kernel

/-- **Ausreisen hilft nicht:** Liegt der Standort hier, hängt die Antwort nicht davon ab, wann das Auto zuletzt eingereist ist. -/
theorem monat_ausreise_hilft_nicht (e l1 l2 h : Datum) (g : Bool) (h1 : rechenbar ⟨false, e, l1⟩ h = true) (h2 : rechenbar ⟨false, e, l2⟩ h = true) :
    darfFahren .wohntHier .nein ⟨false, e, l1⟩ g h = darfFahren .wohntHier .nein ⟨false, e, l2⟩ g h := by
  simp [darfFahren, h1, h2, standortHier, Wertung.nicht, beiStandortHier, monatsende, zehnMonate]

/-- **Grenztage:** Vor dem 24. April 2014 galt für die Ausreise eine andere Regel, das Modell antwortet dafür nicht. Vertauschte Tage geben keine Antwort. -/
theorem auslandsauto_grenztage :
    darfFahren .wohntHier .nein ⟨false, ⟨2014, 4, 10⟩, ⟨2014, 4, 10⟩⟩ false ⟨2014, 4, 23⟩ = none ∧ darfFahren .wohntHier .nein ⟨false, ⟨2014, 4, 10⟩, ⟨2014, 4, 10⟩⟩ false ⟨2014, 4, 24⟩ = some .ja ∧
    jahresende ⟨true, ⟨2024, 1, 1⟩, ⟨2026, 7, 30⟩⟩ = ⟨2027, 7, 30⟩ ∧ jahresende ⟨true, ⟨2024, 1, 1⟩, ⟨2026, 7, 29⟩⟩ = ⟨2027, 7, 30⟩ ∧ anerkannt .andererStaat true false ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = true ∧
    darfFahren .wohntHier .nein ⟨false, ⟨2027, 3, 11⟩, ⟨2027, 3, 10⟩⟩ false ⟨2027, 3, 20⟩ = none ∧ darfFahren .wohntHier .nein ⟨false, ⟨2027, 3, 10⟩, ⟨2027, 3, 21⟩⟩ false ⟨2027, 3, 20⟩ = none ∧
    abliefern ⟨false, ⟨2014, 3, 10⟩, ⟨2014, 3, 10⟩⟩ false ⟨2014, 4, 23⟩ = none ∧ abliefern ⟨false, ⟨2014, 3, 10⟩, ⟨2014, 3, 10⟩⟩ false ⟨2014, 4, 24⟩ = some .ja ∧
    meldungAnFinanz ⟨false, ⟨2020, 1, 10⟩, ⟨2020, 1, 10⟩⟩ false ⟨2020, 6, 30⟩ = none ∧ meldungAnFinanz ⟨false, ⟨2020, 1, 10⟩, ⟨2020, 1, 10⟩⟩ false ⟨2020, 7, 1⟩ = some .ja := by decide +kernel

/-- **Gäste:** Wer im Ausland wohnt, darf ein Jahr lang fahren. Nach einer neuen Einreise am 1. Februar 2028 läuft ein neues Jahr. -/
theorem gast_ein_jahr :
    darfFahren .wohntImAusland .nein auto false ⟨2028, 3, 10⟩ = some .ja ∧ darfFahren .wohntImAusland .nein auto false ⟨2028, 3, 11⟩ = some .nein ∧
    darfFahren .wohntImAusland .nein { auto with letzteEinbringung := ⟨2028, 2, 1⟩ } false ⟨2029, 2, 1⟩ = some .ja := by decide +kernel

/-- **Gegenbeweis:** Gelingt er, gilt das Jahr. Ist er unsicher, ist nach dem ersten Monat auch das Fahren unsicher. Das gilt ebenso für eine Firma, die hier nur eine Betriebsstätte hat. -/
theorem auslandsauto_gegenbeweis :
    darfFahren .wohntHier .ja auto false ⟨2027, 6, 1⟩ = some .ja ∧ darfFahren .wohntHier .offen auto false ⟨2027, 6, 1⟩ = some .offen ∧ darfFahren .wohntHier .offen auto false ⟨2027, 4, 1⟩ = some .ja ∧
    darfFahren .wohntHier .offen auto false ⟨2028, 6, 1⟩ = some .nein ∧ darfFahren .nurBetriebsstaette .nein auto false ⟨2027, 6, 1⟩ = some .offen ∧ darfFahren .nurBetriebsstaette .ja auto false ⟨2027, 6, 1⟩ = some .ja := by decide +kernel

/-- **Firmenwagen und Mietwagen aus dem Ausland:** Nur für Dienstfahrten oder gemietet ist nach dem ersten Monat offen, ob noch gefahren werden darf. Nach einem Jahr ohne neue Einreise nicht mehr. Mit dem Gegenbeweis gilt das Jahr. -/
theorem auslandsauto_halter_unklar :
    darfFahren .halterUnklar .nein auto false ⟨2027, 4, 10⟩ = some .ja ∧ darfFahren .halterUnklar .nein auto false ⟨2027, 4, 11⟩ = some .offen ∧ darfFahren .halterUnklar .nein auto false ⟨2028, 3, 11⟩ = some .nein ∧
    darfFahren .halterUnklar .ja auto false ⟨2028, 3, 10⟩ = some .ja := by decide +kernel

/-- **Frühjahr 2020:** Lief der Monat Ende März 2020 ab, ist offen, ob er gehemmt war. Lief er im Februar ab, nicht. Für das Jahr gilt dasselbe. -/
theorem auslandsauto_2020_offen :
    beiStandortHier ⟨false, ⟨2020, 2, 25⟩, ⟨2020, 2, 25⟩⟩ false ⟨2020, 4, 15⟩ = .offen ∧ beiStandortHier ⟨false, ⟨2020, 1, 25⟩, ⟨2020, 1, 25⟩⟩ false ⟨2020, 4, 15⟩ = .nein ∧ beiStandortHier ⟨false, ⟨2020, 1, 25⟩, ⟨2020, 1, 25⟩⟩ true ⟨2020, 4, 15⟩ = .offen ∧
    darfFahren .wohntImAusland .nein ⟨false, ⟨2019, 4, 1⟩, ⟨2019, 4, 1⟩⟩ false ⟨2020, 4, 15⟩ = some .offen ∧ darfFahren .wohntImAusland .nein ⟨false, ⟨2019, 3, 1⟩, ⟨2019, 3, 1⟩⟩ false ⟨2020, 4, 15⟩ = some .nein := by decide +kernel

/-- Ein Auto mit ukrainischem Kennzeichen, das seit 2022 in Österreich ist. -/
def ukrainischesAuto : Auto := ⟨true, ⟨2022, 4, 1⟩, ⟨2022, 4, 1⟩⟩

/-- **Ukrainische Kennzeichen, schon vor 30. Juli 2026 hier:** Mit Hauptwohnsitz in Österreich ist der 30. Mai 2027 der letzte Tag, sonst der 30. Juli 2027. Ob nach dem 30. Mai noch ein Monat möglich ist, ist offen. -/
theorem ukraine_uebergang :
    darfFahren .wohntHier .nein ukrainischesAuto false ⟨2027, 5, 30⟩ = some .ja ∧ darfFahren .wohntHier .nein ukrainischesAuto false ⟨2027, 5, 31⟩ = some .nein ∧ darfFahren .wohntHier .nein ukrainischesAuto true ⟨2027, 6, 30⟩ = some .offen ∧
    darfFahren .wohntHier .nein ukrainischesAuto true ⟨2027, 7, 1⟩ = some .nein ∧ darfFahren .wohntImAusland .nein ukrainischesAuto false ⟨2027, 7, 30⟩ = some .ja ∧ darfFahren .wohntImAusland .nein ukrainischesAuto false ⟨2027, 7, 31⟩ = some .nein ∧
    darfFahren .wohntImAusland .nein ukrainischesAuto false ⟨2026, 7, 29⟩ = none ∧ darfFahren .wohntImAusland .nein ukrainischesAuto false ⟨2026, 7, 30⟩ = some .ja := by decide +kernel

/-- **Ukrainische Kennzeichen, später gekommen:** Hier gelten die gewöhnlichen Fristen. -/
theorem ukraine_neu_eingebracht :
    monatsende ⟨true, ⟨2026, 7, 31⟩, ⟨2026, 7, 31⟩⟩ = ⟨2026, 8, 31⟩ ∧ jahresende ⟨true, ⟨2026, 7, 31⟩, ⟨2026, 7, 31⟩⟩ = ⟨2027, 7, 31⟩ ∧ zehnMonate ⟨true, ⟨2026, 7, 31⟩, ⟨2026, 7, 31⟩⟩ = .nein ∧ monatsende ⟨true, ⟨2026, 7, 29⟩, ⟨2026, 7, 29⟩⟩ = ⟨2027, 5, 30⟩ ∧
    jahresende ⟨true, ⟨2022, 4, 1⟩, ⟨2027, 1, 5⟩⟩ = ⟨2028, 1, 5⟩ := by decide +kernel

/-- Ein Auto mit ukrainischem Kennzeichen, das genau am 30. Juli 2026 nach Österreich kam. -/
def stichtagsauto : Auto := ⟨true, ⟨2026, 7, 30⟩, ⟨2026, 7, 30⟩⟩

/-- **Genau am 30. Juli 2026 gekommen:** Sicher ist nur der gewöhnliche Monat bis 30. August, mit Verlängerung bis 30. September. Ob die zehn Monate gelten, ist offen. -/
theorem ukraine_am_stichtag :
    zehnMonate stichtagsauto = .offen ∧ monatsende stichtagsauto = ⟨2026, 8, 30⟩ ∧ beiStandortHier stichtagsauto false ⟨2026, 8, 30⟩ = .ja ∧ beiStandortHier stichtagsauto false ⟨2026, 8, 31⟩ = .offen ∧
    beiStandortHier stichtagsauto true ⟨2026, 9, 30⟩ = .ja ∧ beiStandortHier stichtagsauto true ⟨2026, 10, 1⟩ = .offen ∧ beiStandortHier stichtagsauto false ⟨2027, 5, 30⟩ = .offen ∧ beiStandortHier stichtagsauto false ⟨2027, 5, 31⟩ = .nein ∧
    beiStandortHier stichtagsauto true ⟨2027, 6, 30⟩ = .offen ∧ beiStandortHier stichtagsauto true ⟨2027, 7, 1⟩ = .nein ∧ jahresende stichtagsauto = ⟨2027, 7, 30⟩ := by decide +kernel

/-- **Folgen:** Nach dem Monat sind Tafeln und Schein ohne Entschädigung abzuliefern, und die Finanz erfährt davon. -/
theorem auslandsauto_folgen :
    abliefern auto false ⟨2027, 4, 10⟩ = some .nein ∧ abliefern auto false ⟨2027, 4, 11⟩ = some .ja ∧ abliefern auto true ⟨2027, 4, 11⟩ = some .nein ∧ abliefern auto true ⟨2027, 5, 11⟩ = some .ja ∧ entschaedigungFuerAblieferung = false ∧ meldungAnFinanz auto false ⟨2027, 4, 11⟩ = some .ja ∧ meldungAnFinanz auto false ⟨2027, 4, 10⟩ = some .nein := by decide +kernel

/-- **Zulassung im Ausland:** Ein gültiges ausländisches Probe- oder Zollkennzeichen reicht. Aus einem Staat ohne Abkommen sind nur drei Tage nach dem Tag der Einreise erlaubt. -/
theorem auslaendische_zulassung (e h : Datum) :
    anerkannt .vertragsstaat true false e h = true ∧ anerkannt .befristetesKennzeichen true false e h = true ∧ anerkannt .anhaengerMitZugfahrzeug true false e h = true ∧ anerkannt .vertragsstaat false false e h = false ∧
    anerkannt .andererStaat true false ⟨2027, 3, 10⟩ ⟨2027, 3, 13⟩ = true ∧ anerkannt .andererStaat true false ⟨2027, 3, 10⟩ ⟨2027, 3, 14⟩ = false ∧ anerkannt .andererStaat true true ⟨2027, 3, 10⟩ ⟨2027, 3, 14⟩ = true ∧
    anerkannt .andererStaat true false ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = false := by
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩; decide +kernel

/-- **Papiere:** Eine einfache Kopie des Zulassungsscheins reicht nicht. Sind die Angaben leicht zu entnehmen, reicht das Original in jeder Sprache. Sonst ist es nur sicher, wenn alle drei anderen Bedingungen erfüllt sind. -/
theorem auslaendische_papiere :
    (∀ d v z, papierReicht true d v z true = .ja) ∧ (∀ d v z l, papierReicht false d v z l = .nein) ∧ papierReicht true true true true false = .ja ∧ papierReicht true true true false false = .offen ∧
    papierReicht true true false true false = .offen ∧ papierReicht true false true true false = .offen ∧ papierReicht true true false false false = .offen ∧ papierReicht true false true false false = .offen ∧
    papierReicht true false false true false = .offen ∧ papierReicht true false false false false = .nein := by decide

/-- **Zeichen am Heck:** Ein deutsches EU-Kennzeichen braucht keines, ein Schweizer Kennzeichen schon. -/
theorem unterscheidungszeichen_ausland :
    zeichenNoetig true false = false ∧ zeichenNoetig false false = true ∧ zeichenNoetig false true = false ∧ fremdesZeichenErlaubt = false ∧ wieGrueneTafel true true = true ∧ wieGrueneTafel true false = false ∧ wieGrueneTafel false true = false := by decide

/-- **Moped und Anhänger:** Ein Moped ohne Zulassung darf höchstens 50 cm³ haben. Ein fremder Anhänger braucht die rote Tafel über seinem Kennzeichen. -/
theorem auslaendisches_moped_und_anhaenger :
    mopedOhneZulassung 50 = true ∧ mopedOhneZulassung 51 = false ∧ auslaendischerAnhaenger true true = true ∧ auslaendischerAnhaenger true false = false ∧ auslaendischerAnhaenger false false = false := by decide

/-- **Versicherung:** Ohne Deckung darf das Fahrzeug nicht auf die Straße. An der Grenze wird es angehalten, außer es kommt aus dem EWR. -/
theorem auslandsauto_versicherung :
    gedeckt .keine = false ∧ gedeckt .unterstellt = true ∧ gedeckt .grueneKarte = true ∧ gedeckt .grenzversicherung = true ∧ einreiseVerhindern false .keine false = true ∧ einreiseVerhindern false .grueneKarte false = true ∧
    einreiseVerhindern false .grueneKarte true = false ∧ einreiseVerhindern false .unterstellt false = false ∧ einreiseVerhindern false .grenzversicherung false = false ∧ einreiseVerhindern true .keine false = false := by decide

/-- **Aberkennung:** möglich bei einem unsicheren, zu lauten oder zu schmutzigen Fahrzeug oder fehlender Deckung. Bei Lärm und Abgas entfällt sie, wenn das Fahrzeug glaubhaft erst nach der Behebung wieder fährt. Bei der Ausreise gibt es die Papiere zurück. -/
theorem auslandsauto_aberkennung :
    aberkennen true false false .unterstellt = .offen ∧ aberkennen true false true .unterstellt = .offen ∧ aberkennen false true false .unterstellt = .offen ∧ aberkennen false true true .unterstellt = .nein ∧
    aberkennen false false false .keine = .offen ∧ aberkennen false false false .unterstellt = .nein ∧ zurueckNachAberkennung false true = true ∧ zurueckNachAberkennung true false = true ∧ zurueckNachAberkennung false false = false := by decide

end AustrianLawLean.KFG.AuslaendischesKennzeichen
