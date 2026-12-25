import AustrianLawLean.ABGB.GesbRAufloesung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Fischereigesetz: Verpachtung der Reviere

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026, § 13 (`LWI40013522`), § 17 (`LWI40008647`), § 18 (`LWI40009785`),
§ 19 (`LWI40008649`), § 20 (`LWI40008650`), § 21 (`LWI40009788`); Gesetzesnummer 20000446, ‚Gesetz betreffend das Fischereiwesen
im Gebiete der Stadt Wien (Wiener Fischereigesetz)‘, LGBl Nr 1/1948.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 13 Abs 1:** „Eigenreviere dürfen nur ungeteilt und ohne Sonderung der verschiedenen Fischereizweige mit Genehmigung des
  Magistrats auf eine Mindestdauer von zehn Jahren verpachtet werden. Ausnahmen hievon sind nur in besonderen Fällen zulässig. Um die
  Genehmigung ist binnen vier Wochen nach Vertragsabschluß unter Anschluß eines Gleichstückes des Vertrages anzusuchen.“
* **§ 13 Abs 5:** Fischzuchtvereine sind zu bevorzugen, „sofern ihr Anbot für den jährlichen Pachtzins mindestens 40 vH des
  Jahresertragswertes beträgt.“
* **§ 17 Abs 1:** „Das Begehren nach Verlängerung eines bereits zehn Jahre dauernden Pachtvertrages kann vom Pächter erst im letzten
  Pachtjahre gestellt werden und muß wenigstens drei Monate vor Ablauf der Pachtzeit beim Magistrat einlangen.“
* **§ 18:** „Binnen zwei Wochen nach Rechtskraft des Genehmigungsbescheides der Verpachtung durch den Magistrat hat der Pächter als
  Sicherstellung“ den „Betrag des einjährigen Pachtzinses beim Magistrat zu erlegen.“ „Vier Wochen nach Ablauf der Pachtzeit wird dem
  Pächter der Sicherstellungsbetrag zurückgestellt“, soweit er nicht in Anspruch genommen wird.
* **§ 19:** „Ein diesbezüglicher Antrag ist längstens sechs Monate vor Ablauf der Pachtperiode beim Magistrat einzubringen.“
* **§ 20 Abs 3:** „Die Verpachtung erlischt drei Monate nach dem Tode des Pächters, wenn nicht die zur Vertretung des Nachlasses
  berufenen Personen bis dahin beim Magistrat erklären, das Pachtverhältnis bis zur Beendigung des Abhandlungsverfahrens vorläufig
  fortsetzen zu wollen.“ Die Erben treten ein, „wenn sie innerhalb von drei Monaten nach rechtskräftiger Einantwortung des Nachlasses
  beim Magistrat erklären, die Pachtung fortsetzen zu wollen.“
* **§ 21 Abs 4:** „Wird dieses Verlangen nicht fristgerecht gestellt, verfällt der Anspruch auf den Pachtzinsanteil der vergangenen
  Pachtperiode zugunsten der Stadt Wien.“

## Geltungsbeginn

Die gelesenen Fassungen gelten seit 29. Juni 2019 (§ 13; davor enthielt Abs 2 die Pflicht der Gebietskörperschaften zur Verpachtung,
`LWI40009780`, am 1. Juni 2019 gelesen), 16. April 2014 (§§ 18, 21) und 1. Jänner 2014 (§§ 17, 19, 20). Für frühere Tage
antworten die Funktionen mit `none`.

## Lesarten

* **§ 13 Abs 1, besondere Fälle:** Ob ein Fall „besonders“ ist, ist eine Wertung; die Ausnahme betrifft die Mindestdauer.
* **Fristen nach einem Ereignis:** Wochen und Monate nach § 32 AVG; fällt das Ende auf einen freien Tag, endet die Frist am nächsten
  Werktag (§ 33 Abs 2 AVG, `Regel.avg33`). Bei § 18 und § 21 Abs 4 (Zahlung und Verlangen) ist die Regel ein Parameter, weil es um
  Leistungen aus dem Pachtverhältnis geht.
* **„wenigstens drei Monate vor Ablauf“, „längstens sechs Monate vor Ablauf“:** letzter Tag ist das Pachtende minus die Monate
  (`GesbR.minusMonate`, Klemmregel); fällt er auf einen freien Tag, ist zwischen ihm und dem vorangehenden Tag offen
  (`Fristfunktion.rueckwaertsBehoerde`).
* **Letztes Pachtjahr:** die zwölf Monate bis zum Pachtende; früher gestellt wirkt das Begehren nicht.

## Rechtsprechung

Abfragen am 25. Dezember 2026 (VwGH und Justiz, Suchworte ‚Eigenrevier‘, ‚Pachtrevier‘, ‚Fischereirevier‘): kein Rechtssatz zu
diesen Bestimmungen gefunden.

## Befunde

* **Zehn Jahre sind das Mindestmaß, nicht das Maß (`mindestdauer_laenger`):** Anders als in Vorarlberg darf ein Wiener Eigenrevier
  auch länger verpachtet werden.
* **Nur im letzten Jahr (`begehren_zu_frueh`):** Ein Verlängerungsbegehren vor dem letzten Pachtjahr ist nicht rechtzeitig, auch wenn
  es lange vor dem Ende einlangt.

## Nicht modelliert

* @nicht-modelliert 20000446/p13/abs2: entfallen (LGBl Nr 32/2019).
* @nicht-modelliert 20000446/p13/abs4: sinngemäße Anwendung der §§ 2 und 12 Abs 2 auf Pächter.
* @nicht-modelliert 20000446/p13/abs7: Verbot der Unterverpachtung; in `Aufsicht` als Straftatbestand.
* @nicht-modelliert 20000446/p13/abs8: Widerruf der Genehmigung; Wertung ohne Schwellen.
* @nicht-modelliert 20000446/p17/abs2: Neufestsetzung des Zinses bei Zuwachs oder Abfall; Höhe nach Ermessen.
* @nicht-modelliert 20000446/p20/abs1: Auflösungsgründe durch den Magistrat (Befugnis, an Mahnung und Wertungen geknüpft).
* @nicht-modelliert 20000446/p20/abs2: Haftung bei Auflösung nur bei Verschulden.
* @nicht-modelliert 20000446/p21/abs1: Verteilung des Pachtzinses nach Ausdehnung oder Billigkeit.
* @nicht-modelliert 20000446/p21/abs2: Übereinkommen der Berechtigten.
* @nicht-modelliert 20000446/p21/abs3: Aufforderung des Magistrats mit vierwöchiger Vorlagefrist und behördliche Bemessung.
* §§ 10 bis 12, 14 bis 16 (Revierbildung, Verpachtung der Pachtreviere, Zwangsmaßnahmen), § 22 (entfallen), §§ 23 bis 25.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 17 bis 21 Wiener Fischereigesetz: Pachtdauer, Genehmigungs- und Verlängerungsfristen, Sicherstellung, Tod des Pächters | `mindestdauer_laenger`, `begehren_zu_frueh`, `bevorzugt_ab_vierzig`

namespace AustrianLawLean.WrFischG.Pacht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.ABGB.GesbRAufloesung (minusMonate)

def stand13 : Datum := ⟨2019, 6, 29⟩
def stand17 : Datum := ⟨2014, 1, 1⟩
def stand18 : Datum := ⟨2014, 4, 16⟩

/-! ## Eigenreviere (§ 13) -/

/-- § 13 Abs 1 Satz 1 und 2: Darf ein Eigenrevier zu diesen Bedingungen verpachtet werden? `ungeteilt` (ohne Sonderung der
Fischereizweige), Dauer in Monaten, `besondererFall` für die Ausnahme von der Mindestdauer. Die Genehmigung ist zusätzlich nötig.

@key p13/abs1/satz1-2 -/
def mindestdauerErfuellt (abschluss : Datum) (ungeteilt : Bool) (dauerMonate : Nat) (besondererFall : Wertung) : Option Wertung :=
  if Datum.lt abschluss stand13 then none else some (und (ofBool ungeteilt) (oder (ofBool (decide (120 ≤ dauerMonate))) besondererFall))

/-- Zwölf Jahre genügen, neun nur im besonderen Fall. -/
theorem mindestdauer_laenger :
    mindestdauerErfuellt ⟨2026, 1, 1⟩ true 144 nein = some ja ∧ mindestdauerErfuellt ⟨2026, 1, 1⟩ true 120 nein = some ja ∧
    mindestdauerErfuellt ⟨2026, 1, 1⟩ true 119 nein = some nein ∧ mindestdauerErfuellt ⟨2026, 1, 1⟩ true 108 offen = some offen ∧
    mindestdauerErfuellt ⟨2026, 1, 1⟩ false 144 ja = some nein ∧ mindestdauerErfuellt ⟨2019, 6, 28⟩ true 144 nein = none := by decide

/-- § 13 Abs 1 Satz 3: letzter Tag für das Ansuchen um Genehmigung (vier Wochen nach Vertragsabschluss).

@key p13/abs1/satz3 -/
def ansuchenEnde (k : Fristkalender) (abschluss : Datum) : Option Ende :=
  if Datum.lt abschluss stand13 then none else some (Regel.avg33.ende k (Datum.toTag (Datum.plusTage abschluss 28)))

/-- Abschluss am 7. April 2026: 5. Mai 2026. Abschluss am 27. November 2026: das rechnerische Ende ist der 25. Dezember 2026,
die Frist endet am 28. Dezember 2026. -/
example : ansuchenEnde (argKalender) ⟨2026, 4, 7⟩ = some (.am (Datum.toTag ⟨2026, 5, 5⟩)) ∧
    ansuchenEnde (argKalender) ⟨2026, 11, 27⟩ = some (.am (Datum.toTag ⟨2026, 12, 28⟩)) ∧
    ansuchenEnde (argKalender) ⟨2019, 1, 1⟩ = none := by decide +kernel

/-- § 13 Abs 1 Satz 4 und 5: Bedürfen Vertragsänderungen und -ergänzungen der Genehmigung? Ja; die Genehmigung kann an
Bedingungen geknüpft werden.

@key p13/abs1/satz4-5 -/
def aenderungGenehmigungspflichtig (tag : Datum) : Option Bool := if Datum.lt tag stand13 then none else some true

/-- § 13 Abs 3: Kann der Vertrag auf weitere zehn Jahre ohne neue Genehmigung in Geltung bleiben? `bisher` in Monaten.

@key p13/abs3 -/
def verlaengerungOhneGenehmigung (tag : Datum) (bisher : Nat) (pflichtenErfuellt ohneUebertretung gleicherZins : Bool)
    (veraenderungen : Wertung) : Option Wertung :=
  if Datum.lt tag stand13 then none else
    some (und (ofBool (decide (120 ≤ bisher) && pflichtenErfuellt && ohneUebertretung && gleicherZins)) (nicht veraenderungen))

example : verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 true true true nein = some ja ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 119 true true true nein = some nein ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 true false true offen = some nein ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 true true true offen = some offen := by decide

/-- § 13 Abs 5: Ist ein Fischzuchtverein bevorzugt? Angebot und Jahresertragswert in Cent; 40 vH sind erfüllt, wenn
`100 · angebot ≥ 40 · ertragswert`.

@key p13/abs5 -/
def bevorzugt (tag : Datum) (fischzuchtverein : Bool) (angebot ertragswert : Nat) : Option Bool :=
  if Datum.lt tag stand13 then none else some (fischzuchtverein && decide (40 * ertragswert ≤ 100 * angebot))

theorem bevorzugt_ab_vierzig :
    bevorzugt ⟨2026, 1, 1⟩ true 40000 100000 = some true ∧ bevorzugt ⟨2026, 1, 1⟩ true 39999 100000 = some false ∧
    bevorzugt ⟨2026, 1, 1⟩ false 90000 100000 = some false := by decide

/-- § 13 Abs 6: Ist die Person von der Pacht ausgeschlossen? `keineGewaehr`: keine Gewähr für die Einhaltung der Pflichten;
`karteZuVerweigern`: bei einer natürlichen Person wäre die Fischerkarte zu verweigern.

@key p13/abs6 -/
def ausgeschlossen (tag : Datum) (natuerlich : Bool) (keineGewaehr karteZuVerweigern : Wertung) : Option Wertung :=
  if Datum.lt tag stand13 then none else some (oder keineGewaehr (und (ofBool natuerlich) karteZuVerweigern))

example : ausgeschlossen ⟨2026, 1, 1⟩ true nein ja = some ja ∧ ausgeschlossen ⟨2026, 1, 1⟩ false nein ja = some nein ∧
    ausgeschlossen ⟨2026, 1, 1⟩ false ja nein = some ja ∧ ausgeschlossen ⟨2026, 1, 1⟩ true offen nein = some offen := by decide

/-! ## Verlängerung eines Pachtreviers (§ 17) und Ausscheiden (§ 19) -/

/-- § 17 Abs 1: Ist das Verlängerungsbegehren rechtzeitig? `bisher` ist die bisherige Vertragsdauer in Monaten, `pachtende` der
letzte Tag der Pachtzeit, `eingang` der Tag des Einlangens. `nein`, wenn der Vertrag noch nicht zehn Jahre dauert, das Begehren vor
dem letzten Pachtjahr oder nach der Frist einlangt.

@key p17/abs1 -/
def begehrenRechtzeitig (k : Fristkalender) (bisher : Nat) (eingang pachtende : Datum) : Option Wertung :=
  if Datum.lt eingang stand17 then none else
    some (und (ofBool (decide (120 ≤ bisher) && Datum.lt (minusMonate pachtende 12) eingang))
      ((Fristfunktion.rueckwaertsBehoerde.ende k (Datum.toTag (minusMonate pachtende 3))).rechtzeitig (Datum.toTag eingang)))

/-- Pachtende am 31. Dezember 2027: Am 1. Dezember 2026 ist das letzte Pachtjahr noch nicht da. -/
theorem begehren_zu_frueh : begehrenRechtzeitig kalender2026 120 ⟨2026, 12, 1⟩ ⟨2027, 12, 31⟩ = some nein := by decide +kernel

/-- Spätestens am 30. September 2027, ein Donnerstag; ein Jahr zuvor (30. September 2026) und am 1. Oktober 2027 nicht. -/
example : begehrenRechtzeitig kalender2026 120 ⟨2027, 9, 30⟩ ⟨2027, 12, 31⟩ = some ja ∧
    begehrenRechtzeitig kalender2026 120 ⟨2027, 10, 1⟩ ⟨2027, 12, 31⟩ = some nein ∧
    begehrenRechtzeitig kalender2026 120 ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = some ja ∧
    begehrenRechtzeitig kalender2026 119 ⟨2027, 9, 30⟩ ⟨2027, 12, 31⟩ = some nein := by decide +kernel

/-- § 19 letzter Satz: Ist der Antrag auf Ausscheidung für die nächste Pachtperiode rechtzeitig?

@key p19 -/
def ausscheidungsantragRechtzeitig (k : Fristkalender) (antrag pachtende : Datum) : Option Wertung :=
  if Datum.lt antrag stand17 then none else
    some ((Fristfunktion.rueckwaertsBehoerde.ende k (Datum.toTag (minusMonate pachtende 6))).rechtzeitig (Datum.toTag antrag))

/-- Pachtende am 31. Dezember 2027: letzter Tag ist der 30. Juni 2027. Bei Pachtende am 30. Juni 2027 ist der letzte Tag der
30. Dezember 2026 (Mittwoch). Bei Pachtende am 27. Dezember 2026 wäre es der 27. Juni 2026, ein Samstag: offen. -/
example : ausscheidungsantragRechtzeitig kalender2026 ⟨2027, 6, 30⟩ ⟨2027, 12, 31⟩ = some ja ∧
    ausscheidungsantragRechtzeitig kalender2026 ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩ = some nein ∧
    ausscheidungsantragRechtzeitig kalender2026 ⟨2026, 6, 27⟩ ⟨2026, 12, 27⟩ = some offen := by decide +kernel

/-! ## Sicherstellung (§ 18) -/

/-- § 18 Satz 1: Höhe der Sicherstellung in Cent: ein Jahrespachtzins.

@key p18/satz1 -/
def sicherstellung (tag : Datum) (jahreszins : Nat) : Option Nat := if Datum.lt tag stand18 then none else some jahreszins

/-- § 18 Satz 1: letzter Tag für den Erlag (zwei Wochen nach Rechtskraft), mit der gewählten Verschieberegel. -/
def erlagEnde (k : Fristkalender) (r : Regel) (rechtskraft : Datum) : Option Ende :=
  if Datum.lt rechtskraft stand18 then none else some (r.ende k (Datum.toTag (Datum.plusTage rechtskraft 14)))

/-- § 18 Satz 4: Sinkt der Betrag unter den einjährigen Pachtzins, ist er binnen zwei Wochen zu ergänzen; der Fehlbetrag.

@key p18/satz4 -/
def ergaenzung (tag : Datum) (vorhanden jahreszins : Nat) : Option Nat :=
  if Datum.lt tag stand18 then none else some (jahreszins - vorhanden)

/-- § 18 Satz 5: Rückstellung vier Wochen nach Ablauf der Pachtzeit (nur der Zeitablauf; soweit nicht in Anspruch genommen).

@key p18/satz5 -/
def rueckstellungAm (pachtende : Datum) : Option Datum :=
  if Datum.lt pachtende stand18 then none else some (Datum.plusTage pachtende 28)

example : sicherstellung ⟨2026, 1, 1⟩ 120000 = some 120000 ∧ ergaenzung ⟨2026, 1, 1⟩ 80000 120000 = some 40000 ∧
    ergaenzung ⟨2026, 1, 1⟩ 130000 120000 = some 0 ∧ rueckstellungAm ⟨2026, 12, 31⟩ = some ⟨2027, 1, 28⟩ ∧
    erlagEnde (argKalender) .avg33 ⟨2026, 3, 1⟩ = some (.am (Datum.toTag ⟨2026, 3, 16⟩)) ∧
    erlagEnde (argKalender) .keine ⟨2026, 3, 1⟩ = some (.am (Datum.toTag ⟨2026, 3, 15⟩)) := by decide +kernel

/-! ## Tod des Pächters (§ 20 Abs 3 und 4) -/

/-- Wie es mit der Pacht nach dem Tod des Pächters steht. -/
inductive Nachfolge where
  /-- Die Verpachtung ist erloschen. -/
  | erloschen
  /-- Vorläufig fortgesetzt, die Erbenerklärung ist noch möglich. -/
  | vorlaeufig
  /-- Die Erben sind in den Pachtvertrag eingetreten. -/
  | eingetreten
  deriving DecidableEq, Repr

/-- Der Sachverhalt nach dem Tod. -/
structure Todesfall where
  tod : Datum
  /-- Tag der Erklärung der Nachlassvertretung, vorläufig fortzusetzen. -/
  vorlaeufigErklaert : Option Datum
  /-- Tag der rechtskräftigen Einantwortung. -/
  einantwortung : Option Datum
  /-- Tag der Erklärung der Erben, die Pachtung fortzusetzen. -/
  erbenErklaert : Option Datum
  /-- Sind die Erben nach § 13 Abs 6 von der Pachtung ausgeschlossen? -/
  erbenAusgeschlossen : Wertung

/-- Rechtzeitigkeit einer Erklärung `erklaert` innerhalb von drei Monaten nach `beginn`. -/
def binnenDreiMonaten (k : Fristkalender) (beginn erklaert : Datum) : Wertung :=
  (Regel.avg33.ende k (Datum.toTag (Datum.plusMonate beginn 3))).rechtzeitig (Datum.toTag erklaert)

/-- § 20 Abs 3 am Tag `heute`: `none` vor 2014 oder bei offener Wertung.

@key p20/abs3 -/
def nachfolge (k : Fristkalender) (f : Todesfall) (heute : Datum) : Option Nachfolge :=
  if Datum.lt f.tod stand17 then none else
    let ende3 := (Regel.avg33.ende k (Datum.toTag (Datum.plusMonate f.tod 3))).spaet
    let vorlaeufig : Bool := match f.vorlaeufigErklaert with
      | some d => binnenDreiMonaten k f.tod d == ja
      | none => false
    if !vorlaeufig then
      if Datum.toTag heute ≤ ende3 then some .vorlaeufig else some .erloschen
    else match f.einantwortung with
      | none => some .vorlaeufig
      | some e =>
        match f.erbenErklaert with
        | some d =>
          if binnenDreiMonaten k e d == ja then
            match f.erbenAusgeschlossen with
            | ja => some .erloschen
            | nein => some .eingetreten
            | offen => none
          else some .erloschen
        | none =>
          if Datum.toTag heute ≤ (Regel.avg33.ende k (Datum.toTag (Datum.plusMonate e 3))).spaet then some .vorlaeufig
          else some .erloschen

def musterTod : Todesfall := ⟨⟨2026, 2, 10⟩, some ⟨2026, 3, 1⟩, some ⟨2026, 6, 15⟩, some ⟨2026, 9, 15⟩, nein⟩

/-- Erklärt die Nachlassvertretung rechtzeitig und erklären die Erben bis 15. September 2026, treten sie ein; einen Tag später nicht;
sind sie ausgeschlossen, erlischt die Pacht. Ohne Erklärung läuft sie bis 11. Mai 2026 (der 10. ist ein Sonntag) vorläufig weiter. -/
example : nachfolge kalender2026 musterTod ⟨2026, 10, 1⟩ = some .eingetreten ∧
    nachfolge kalender2026 { musterTod with erbenErklaert := some ⟨2026, 9, 16⟩ } ⟨2026, 10, 1⟩ = some .erloschen ∧
    nachfolge kalender2026 { musterTod with erbenAusgeschlossen := ja } ⟨2026, 10, 1⟩ = some .erloschen ∧
    nachfolge kalender2026 { musterTod with erbenAusgeschlossen := offen } ⟨2026, 10, 1⟩ = none ∧
    nachfolge kalender2026 { musterTod with vorlaeufigErklaert := none } ⟨2026, 5, 11⟩ = some .vorlaeufig ∧
    nachfolge kalender2026 { musterTod with vorlaeufigErklaert := none } ⟨2026, 5, 12⟩ = some .erloschen ∧
    nachfolge kalender2026 { musterTod with einantwortung := none } ⟨2027, 1, 1⟩ = some .vorlaeufig := by decide +kernel

/-- § 20 Abs 4: Mit dem Untergang der juristischen Person erlischt die Pacht.

@key p20/abs4 -/
def erlischtMitUntergang (tag : Datum) (juristischePerson untergegangen : Bool) : Option Bool :=
  if Datum.lt tag stand17 then none else some (juristischePerson && untergegangen)

example : erlischtMitUntergang ⟨2026, 1, 1⟩ true true = some true ∧ erlischtMitUntergang ⟨2026, 1, 1⟩ false true = some false := by
  decide

/-! ## Pachtzinsanteil (§ 21 Abs 4) -/

/-- § 21 Abs 4: Ist das Verlangen nach dem Pachtzinsanteil rechtzeitig (sechs Monate ab dem Fälligkeitstermin)?

@key p21/abs4 -/
def anteilVerlangenRechtzeitig (k : Fristkalender) (r : Regel) (faellig verlangt : Datum) : Option Wertung :=
  if Datum.lt faellig stand18 then none else
    some ((r.ende k (Datum.toTag (Datum.plusMonate faellig 6))).rechtzeitig (Datum.toTag verlangt))

/-- Fällig am 1. März 2026: Der 1. September 2026 ist der letzte Tag. -/
example : anteilVerlangenRechtzeitig kalender2026 .avg33 ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ = some ja ∧
    anteilVerlangenRechtzeitig kalender2026 .avg33 ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ = some nein := by decide +kernel

end AustrianLawLean.WrFischG.Pacht
