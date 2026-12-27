import AustrianLawLean.ABGB.GesbRAufloesung
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Fischereigesetz: Verpachtung der Reviere

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026, § 13 (`LWI40013522`), § 17 (`LWI40008647`), § 18 (`LWI40009785`),
§ 19 (`LWI40008649`), § 20 (`LWI40008650`), § 21 (`LWI40009788`); Gesetzesnummer `20000446`, ‚Gesetz betreffend das Fischereiwesen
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
* **„wenigstens drei Monate vor Ablauf“, „längstens sechs Monate vor Ablauf“:** gerechnet wird vom Ablauf, also vom Tag nach dem
  Pachtende: diesen Tag minus die Monate (`GesbR.minusMonate`, Klemmregel), davon der Vortag. Bei Pachtende am 30. Juni ist der letzte
  Tag für drei Monate der 31. März. Fällt er auf einen freien Tag, ist zwischen ihm und dem vorangehenden Tag offen
  (`Fristfunktion.rueckwaertsBehoerde`).
* **§§ 17 bis 21:** Sie stehen bei den Pachtrevieren, die der Magistrat verpachtet (§§ 14, 15), und sind nur dafür gelesen; ob
  etwa § 20 Abs 3 auch für verpachtete Eigenreviere gilt, sagt der Text nicht.
* **Randfall:** Bei Pachtende 30. Mai oder 30. Dezember liegen wegen der Klemmregel Tage (etwa der 28. Februar), die plus drei
  Monate noch vor dem Ablauf liegen; das Modell zählt sie nach der genannten Rechnung als verspätet.
* **Letztes Pachtjahr:** die zwölf Monate bis zum Pachtende; früher gestellt wirkt das Begehren nicht.
* **„eines bereits zehn Jahre dauernden Pachtvertrages“ (§ 17 Abs 1):** Gemeint sein kann die vereinbarte Vertragsdauer oder die beim
  Einlangen verstrichene Zeit. Beide sind Eingaben; gehen sie auseinander, ist das Ergebnis offen.
* **§ 13 Abs 1, „Ausnahmen hievon“:** Sicher erfasst sie die Mindestdauer. Ob sie auch die Teilung oder Sonderung erlaubt, ist offen.
* **§ 13 Abs 3 bei Veränderungen:** Satz 1 setzt voraus, dass keine eingetreten sind; Satz 2 ordnet eine Neufestsetzung des Zinses an.
  Ob der Vertrag dann mit neuem Zins weiterläuft, ist offen. Die Zusage des gleichen Pachtzinses wird darum nur verlangt, wenn keine
  Veränderung eingetreten ist; bei Veränderung oder offener Veränderung entscheidet sie nichts.
* **COVID-19:** Die Fristenunterbrechung des Jahres 2020 ist nicht gerechnet. Berührt eine Frist die Zeit vom 22. März bis
  30. April 2020, antworten die Fristfunktionen mit `none` (bei rückwärts gerechneten Fristen: wenn ihr letzter Tag darin liegt).

## Rechtsprechung

Abfragen am 25. Dezember 2026 (VwGH und Justiz, Suchworte ‚Eigenrevier‘, ‚Pachtrevier‘, ‚Fischereirevier‘): kein Rechtssatz zu
diesen Bestimmungen gefunden.

## Befunde

* **Zehn Jahre sind das Mindestmaß, nicht das Maß (`mindestdauer_laenger`):** Anders als in Vorarlberg darf ein Wiener Eigenrevier
  auch länger verpachtet werden.
* **Nur im letzten Jahr (`begehren_zu_frueh`):** Ein Verlängerungsbegehren vor dem letzten Pachtjahr ist nicht rechtzeitig, auch wenn
  es lange vor dem Ende einlangt.

## Nicht modelliert

* @nicht-modelliert 20000446/p13/abs1/satz4-5: Vertragsänderungen bedürfen der Genehmigung, die an Bedingungen geknüpft werden kann; ohne
  Voraussetzungen.
* @nicht-modelliert 20000446/p13/abs2: entfallen (LGBl Nr 32/2019).
* @nicht-modelliert 20000446/p13/abs4: sinngemäße Anwendung der §§ 2 und 12 Abs 2 auf Pächter.
* @nicht-modelliert 20000446/p13/abs7: Verbot der Unterverpachtung; in `Aufsicht` als Straftatbestand.
* @nicht-modelliert 20000446/p13/abs8: Widerruf der Genehmigung; Wertung ohne Schwellen.
* @nicht-modelliert 20000446/p17/abs2: Neufestsetzung des Zinses bei Zuwachs oder Abfall; Höhe nach Ermessen.
* @nicht-modelliert 20000446/p18/t1/satz2: Form der Sicherstellung (Bargeld, mündelsichere Wertpapiere, Sparbücher, Bürgschaftserklärung);
  ob eine Erklärung „geeignet“ ist, ist eine Wertung ohne Schwelle.
* @nicht-modelliert 20000446/p18/t1/satz3: Zinsen fließen dem Pächter zu; keine Voraussetzung.
* @nicht-modelliert 20000446/p18/t1/satz6: Verfall der Sicherstellung bei eigenmächtiger Lösung des Pachtverhältnisses (Befugnis).
* @nicht-modelliert 20000446/p20/abs1: Auflösungsgründe durch den Magistrat (Befugnis, an Mahnung und Wertungen geknüpft).
* @nicht-modelliert 20000446/p20/abs2: Haftung bei Auflösung nur bei Verschulden.
* @nicht-modelliert 20000446/p21/abs1: Verteilung des Pachtzinses nach Ausdehnung oder Billigkeit.
* @nicht-modelliert 20000446/p21/abs2: Übereinkommen der Berechtigten.
* @nicht-modelliert 20000446/p21/abs3: Aufforderung des Magistrats mit vierwöchiger Vorlagefrist und behördliche Bemessung.
* § 14 (Bildung der Pachtreviere), § 22 (entfallen). §§ 10 bis 12 und 16 stehen in `WrFischG.Revierbildung`, §§ 15 und 23 bis 25 in
  `WrFischG.Bewirtschafter`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 17 bis 21 Wiener Fischereigesetz: Pachtdauer, Genehmigungs- und Verlängerungsfristen, Sicherstellung, Tod des Pächters | `mindestdauer_laenger`, `begehren_zu_frueh`, `bevorzugt_ab_vierzig`

namespace AustrianLawLean.WrFischG.Pacht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.ABGB.GesbRAufloesung (minusMonate)

def giltAb13 : Datum := ⟨2019, 6, 29⟩
def giltAb17 : Datum := ⟨2014, 1, 1⟩
def giltAb18 : Datum := ⟨2014, 4, 16⟩

/-- Liegt der Zeitraum von `von` bis `bis` ganz oder teilweise im Frühjahr 2020 (22. März bis 30. April)? -/
def covidBeruehrt (von bis : Datum) : Bool := GrundverkehrFrist.beruehrt2020 von bis

/-! ## Eigenreviere (§ 13) -/

/-- § 13 Abs 1 Satz 1 und 2: Darf ein Eigenrevier zu diesen Bedingungen verpachtet werden? `ungeteilt` (ohne Sonderung der
Fischereizweige), Dauer in Monaten, `besondererFall` für die Ausnahme (ob sie auch die Teilung erfasst, ist offen). Die Genehmigung ist zusätzlich nötig.

@key p13/abs1/satz1-2 -/
def pachtbedingungenErfuellt (abschluss : Datum) (ungeteilt : Bool) (dauerMonate : Nat) (besondererFall : Wertung) : Option Wertung :=
  if Datum.lt abschluss giltAb13 then none else
    some (und (oder (ofBool ungeteilt) (und offen besondererFall)) (oder (ofBool (decide (120 ≤ dauerMonate))) besondererFall))

/-- Zwölf Jahre genügen, neun nur im besonderen Fall. -/
theorem mindestdauer_laenger :
    pachtbedingungenErfuellt ⟨2026, 1, 1⟩ true 144 nein = some ja ∧ pachtbedingungenErfuellt ⟨2026, 1, 1⟩ true 120 nein = some ja ∧
    pachtbedingungenErfuellt ⟨2026, 1, 1⟩ true 119 nein = some nein ∧ pachtbedingungenErfuellt ⟨2026, 1, 1⟩ true 108 offen = some offen ∧
    pachtbedingungenErfuellt ⟨2026, 1, 1⟩ false 144 ja = some offen ∧ pachtbedingungenErfuellt ⟨2026, 1, 1⟩ false 144 nein = some nein ∧
    pachtbedingungenErfuellt ⟨2019, 6, 28⟩ true 144 nein = none := by decide

/-- § 13 Abs 1 Satz 3: letzter Tag für das Ansuchen um Genehmigung (vier Wochen nach Vertragsabschluss).

@key p13/abs1/satz3 -/
def ansuchenEnde (k : Fristkalender) (abschluss : Datum) : Option Ende :=
  if Datum.lt abschluss giltAb13 || covidBeruehrt abschluss (Datum.plusTage abschluss 28) then none
  else some (Regel.avg33.ende k (Datum.toTag (Datum.plusTage abschluss 28)))

/-- Abschluss am 7. April 2026: 5. Mai 2026. Abschluss am 27. November 2026: das rechnerische Ende ist der 25. Dezember 2026,
die Frist endet am 28. Dezember 2026. -/
example : ansuchenEnde (argKalender) ⟨2026, 4, 7⟩ = some (.am (Datum.toTag ⟨2026, 5, 5⟩)) ∧
    ansuchenEnde (argKalender) ⟨2026, 11, 27⟩ = some (.am (Datum.toTag ⟨2026, 12, 28⟩)) ∧
    ansuchenEnde (argKalender) ⟨2019, 1, 1⟩ = none := by decide +kernel

/-- § 13 Abs 3: Kann der Vertrag auf weitere zehn Jahre ohne neue Genehmigung in Geltung bleiben (eine Möglichkeit, kein Zwang)?
`bisher` in Monaten. Ohne Veränderung braucht es die Zusage des gleichen Zinses (`gleicherZins`); bei Veränderungen, die einen anderen Zins
angemessen machen, offen (Satz 2: Neufestsetzung des Zinses), ohne dass es auf die Zusage ankommt. Fehlt eine andere Voraussetzung, `nein`.

@key p13/abs3 -/
def verlaengerungOhneGenehmigung (tag : Datum) (bisher : Nat) (pflichtenErfuellt ohneUebertretung gleicherZins : Bool)
    (veraenderungen : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb13 then none else
    some (und (ofBool (decide (120 ≤ bisher) && pflichtenErfuellt && ohneUebertretung))
      (oder (und (nicht veraenderungen) (ofBool gleicherZins)) (und veraenderungen offen)))

example : verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 true true true nein = some ja ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 119 true true true nein = some nein ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 true false true offen = some nein ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 true true true offen = some offen ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 true true true ja = some offen ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 true true false ja = some offen ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 true true false nein = some nein ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 true true false offen = some offen ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 119 true true false offen = some nein ∧
    verlaengerungOhneGenehmigung ⟨2026, 1, 1⟩ 120 false true true ja = some nein := by decide

/-- Die Fassung des § 13 beginnt am 29. Juni 2019. -/
example : verlaengerungOhneGenehmigung ⟨2019, 6, 28⟩ 120 true true true nein = none ∧
    verlaengerungOhneGenehmigung ⟨2019, 6, 29⟩ 120 true true true nein = some ja ∧
    pachtbedingungenErfuellt ⟨2019, 6, 29⟩ true 120 nein = some ja := by decide

/-- § 13 Abs 5: Ist ein Fischzuchtverein bevorzugt? Angebot und Jahresertragswert in Cent; 40 vH sind erfüllt, wenn
`100 · angebot ≥ 40 · ertragswert`.

@key p13/abs5 -/
def bevorzugt (tag : Datum) (fischzuchtverein : Bool) (angebot ertragswert : Nat) : Option Bool :=
  if Datum.lt tag giltAb13 then none else some (fischzuchtverein && decide (40 * ertragswert ≤ 100 * angebot))

theorem bevorzugt_ab_vierzig :
    bevorzugt ⟨2026, 1, 1⟩ true 40000 100000 = some true ∧ bevorzugt ⟨2026, 1, 1⟩ true 39999 100000 = some false ∧
    bevorzugt ⟨2026, 1, 1⟩ false 90000 100000 = some false := by decide

/-- § 13 Abs 6: Ist die Person von der Pacht ausgeschlossen? `keineGewaehr`: keine Gewähr für die Einhaltung der Pflichten;
`karteZuVerweigern`: bei einer natürlichen Person wäre die Fischerkarte zu verweigern.

@key p13/abs6 -/
def ausgeschlossen (tag : Datum) (natuerlich : Bool) (keineGewaehr karteZuVerweigern : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb13 then none else some (oder keineGewaehr (und (ofBool natuerlich) karteZuVerweigern))

example : ausgeschlossen ⟨2026, 1, 1⟩ true nein ja = some ja ∧ ausgeschlossen ⟨2026, 1, 1⟩ false nein ja = some nein ∧
    ausgeschlossen ⟨2026, 1, 1⟩ false ja nein = some ja ∧ ausgeschlossen ⟨2026, 1, 1⟩ true offen nein = some offen := by decide

/-! ## Verlängerung eines Pachtreviers (§ 17) und Ausscheiden (§ 19) -/

/-- Der letzte Tag, an dem etwas noch `n` Monate vor Ablauf der am `pachtende` endenden Pachtzeit geschieht (rechnerisch). -/
def letzterTagVorAblauf (pachtende : Datum) (n : Nat) : Nat := Datum.toTag (minusMonate (Datum.plusTage pachtende 1) n) - 1

/-- § 17 Abs 1: Dauert der Vertrag „bereits zehn Jahre“? Vereinbarte Dauer und beim Einlangen verstrichene Zeit in Monaten
(zwei Lesarten). -/
def zehnJahre (vertragsMonate verstrichenMonate : Nat) : Wertung :=
  if 120 ≤ vertragsMonate ∧ 120 ≤ verstrichenMonate then ja
  else if vertragsMonate < 120 ∧ verstrichenMonate < 120 then nein else offen

/-- § 17 Abs 1: Ist das Verlängerungsbegehren rechtzeitig? `pachtende` ist der letzte Tag der Pachtzeit, `eingang` der Tag des
Einlangens. `nein`, wenn der Vertrag sicher noch nicht zehn Jahre dauert oder das Begehren vor dem letzten Pachtjahr oder nach der
Frist einlangt.

@key p17/abs1 -/
def begehrenRechtzeitig (k : Fristkalender) (vertragsMonate verstrichenMonate : Nat) (eingang pachtende : Datum) : Option Wertung :=
  if Datum.lt eingang giltAb17 || Datum.lt pachtende giltAb17 then none else
    if covidBeruehrt (Datum.ofTag (letzterTagVorAblauf pachtende 3)) (Datum.ofTag (letzterTagVorAblauf pachtende 3)) then none else
    some (und (zehnJahre vertragsMonate verstrichenMonate)
      (und (ofBool (Datum.le (minusMonate (Datum.plusTage pachtende 1) 12) eingang))
        ((Fristfunktion.rueckwaertsBehoerde.ende k (letzterTagVorAblauf pachtende 3)).rechtzeitig (Datum.toTag eingang))))

/-- Pachtende am 31. Dezember 2027: Am 1. Dezember 2026 ist das letzte Pachtjahr noch nicht da. -/
theorem begehren_zu_frueh : begehrenRechtzeitig kalender2026 144 130 ⟨2026, 12, 1⟩ ⟨2027, 12, 31⟩ = some nein := by decide +kernel

/-- Spätestens am 30. September 2027; der 1. Oktober ist zu spät. Ein Vertrag über genau zehn Jahre, von denen erst 117 Monate
verstrichen sind, ist offen. -/
example : begehrenRechtzeitig kalender2026 144 141 ⟨2027, 9, 30⟩ ⟨2027, 12, 31⟩ = some ja ∧
    begehrenRechtzeitig kalender2026 144 141 ⟨2027, 10, 1⟩ ⟨2027, 12, 31⟩ = some nein ∧
    begehrenRechtzeitig kalender2026 144 132 ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = some ja ∧
    begehrenRechtzeitig kalender2026 120 117 ⟨2027, 9, 30⟩ ⟨2027, 12, 31⟩ = some offen ∧
    begehrenRechtzeitig kalender2026 119 116 ⟨2027, 9, 30⟩ ⟨2027, 12, 31⟩ = some nein := by decide +kernel

/-- Pachtende am 30. Juni 2027: letzter Tag ist der 31. März 2027. -/
example : begehrenRechtzeitig kalender2026 144 141 ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = some ja ∧
    begehrenRechtzeitig kalender2026 144 141 ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = some nein := by decide +kernel

/-- § 19 letzter Satz: Ist der Antrag auf Ausscheidung für die nächste Pachtperiode rechtzeitig?

@key p19 -/
def ausscheidungsantragRechtzeitig (k : Fristkalender) (antrag pachtende : Datum) : Option Wertung :=
  if Datum.lt antrag giltAb17 || Datum.lt pachtende giltAb17 then none else
    if covidBeruehrt (Datum.ofTag (letzterTagVorAblauf pachtende 6)) (Datum.ofTag (letzterTagVorAblauf pachtende 6)) then none else
    some ((Fristfunktion.rueckwaertsBehoerde.ende k (letzterTagVorAblauf pachtende 6)).rechtzeitig (Datum.toTag antrag))

/-- Pachtende am 31. Dezember 2027: letzter Tag ist der 30. Juni 2027. Bei Pachtende am 27. Dezember 2026 wäre es der 27. Juni 2026,
ein Samstag: offen. -/
example : ausscheidungsantragRechtzeitig kalender2026 ⟨2027, 6, 30⟩ ⟨2027, 12, 31⟩ = some ja ∧
    ausscheidungsantragRechtzeitig kalender2026 ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩ = some nein ∧
    ausscheidungsantragRechtzeitig kalender2026 ⟨2026, 6, 27⟩ ⟨2026, 12, 27⟩ = some offen := by decide +kernel

/-- Monatsenden: Bei Pachtende am 30. Juni 2027 ist der letzte Tag der 31. Dezember 2026, bei Pachtende am 28. Februar 2027 der
31. August 2026. -/
example : ausscheidungsantragRechtzeitig kalender2026 ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = some ja ∧
    ausscheidungsantragRechtzeitig kalender2026 ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ = some nein ∧
    ausscheidungsantragRechtzeitig kalender2026 ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = some ja ∧
    ausscheidungsantragRechtzeitig kalender2026 ⟨2026, 9, 1⟩ ⟨2027, 2, 28⟩ = some nein := by decide +kernel

/-! ## Sicherstellung (§ 18) -/

/-- § 18 Satz 1: letzter Tag für den Erlag (in Höhe eines Jahrespachtzinses, zwei Wochen nach Rechtskraft), mit der gewählten
Verschieberegel.

@key p18/t1/satz1 -/
def erlagEnde (k : Fristkalender) (r : Regel) (rechtskraft : Datum) : Option Ende :=
  if Datum.lt rechtskraft giltAb18 || covidBeruehrt rechtskraft (Datum.plusTage rechtskraft 14) then none
  else some (r.ende k (Datum.toTag (Datum.plusTage rechtskraft 14)))

/-- § 18 Satz 4: Sinkt der Betrag unter den einjährigen Pachtzins, ist er binnen zwei Wochen „auf die ursprüngliche Höhe“ zu
ergänzen; der zu erlegende Betrag in Cent.

@key p18/t1/satz4 -/
def ergaenzung (tag : Datum) (vorhanden jahreszins urspruenglich : Nat) : Option Nat :=
  if Datum.lt tag giltAb18 then none else some (if vorhanden < jahreszins then urspruenglich - vorhanden else 0)

/-- § 18 Satz 5: Rückstellung vier Wochen nach Ablauf der Pachtzeit (nur der Zeitablauf; soweit nicht in Anspruch genommen).

@key p18/t1/satz5 -/
def rueckstellungAm (pachtende : Datum) : Option Datum :=
  if Datum.lt pachtende giltAb18 then none else some (Datum.plusTage pachtende 28)

example : ergaenzung ⟨2026, 1, 1⟩ 80000 120000 120000 = some 40000 ∧ ergaenzung ⟨2026, 1, 1⟩ 80000 100000 120000 = some 40000 ∧
    ergaenzung ⟨2026, 1, 1⟩ 130000 120000 120000 = some 0 ∧ rueckstellungAm ⟨2026, 12, 31⟩ = some ⟨2027, 1, 28⟩ ∧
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

/-- § 20 Abs 3 am Tag `heute`. Erklärungen und Einantwortung nach `heute` zählen noch nicht. Die Pacht erlischt erst mit Ablauf der
jeweiligen Frist von drei Monaten. `none`: vor 2014, vor dem Tod, bei einer Einantwortung vor dem Tod, wenn eine Frist das Frühjahr 2020 berührt, wenn die Erben schon
vor der Einantwortung erklärt haben (§ 20 Abs 3 verlangt die Erklärung „nach rechtskräftiger Einantwortung“; ob eine frühere wirkt,
sagt der Text nicht) oder wenn es auf die offene Wertung ankommt.

@key p20/abs3 -/
def nachfolge (k : Fristkalender) (f : Todesfall) (heute : Datum) : Option Nachfolge :=
  if Datum.lt f.tod giltAb17 || Datum.lt heute f.tod || f.einantwortung.any (fun e => Datum.lt e f.tod) || covidBeruehrt f.tod (Datum.plusMonate f.tod 3)
      || f.einantwortung.any (fun e => covidBeruehrt e (Datum.plusMonate e 3)) then none
  else if f.erbenErklaert.any (fun d => f.einantwortung.any (fun e => Datum.lt d e && Datum.le e heute)) then none else
    let fristLaeuft (beginn : Datum) : Option Nachfolge :=
      if Datum.toTag heute ≤ (Regel.avg33.ende k (Datum.toTag (Datum.plusMonate beginn 3))).spaet then some .vorlaeufig
      else some .erloschen
    let erklaert (beginn : Datum) (tag : Option Datum) : Bool :=
      tag.any fun d => Datum.le f.tod d && Datum.le d heute && binnenDreiMonaten k beginn d == ja
    if !erklaert f.tod f.vorlaeufigErklaert then fristLaeuft f.tod
    else match f.einantwortung.filter (fun e => Datum.le e heute) with
      | none => some .vorlaeufig
      | some e =>
        if erklaert e f.erbenErklaert then
          match f.erbenAusgeschlossen with
          | ja => fristLaeuft e
          | nein => some .eingetreten
          | offen => none
        else fristLaeuft e

def musterTod : Todesfall := ⟨⟨2026, 2, 10⟩, some ⟨2026, 3, 1⟩, some ⟨2026, 6, 15⟩, some ⟨2026, 9, 15⟩, nein⟩

/-- Erklärt die Nachlassvertretung rechtzeitig und erklären die Erben bis 15. September 2026, treten sie ein; einen Tag später nicht.
Ausgeschlossene Erben beenden die Pacht erst mit Ablauf der Frist. Ohne Erklärung läuft sie bis 11. Mai 2026 (der 10. ist ein
Sonntag) vorläufig weiter; vor der Erklärung der Erben ist sie vorläufig. -/
example : nachfolge kalender2026 musterTod ⟨2026, 10, 1⟩ = some .eingetreten ∧
    nachfolge kalender2026 musterTod ⟨2026, 4, 1⟩ = some .vorlaeufig ∧
    nachfolge kalender2026 { musterTod with erbenErklaert := some ⟨2026, 9, 16⟩ } ⟨2026, 10, 1⟩ = some .erloschen ∧
    nachfolge kalender2026 { musterTod with erbenAusgeschlossen := ja } ⟨2026, 9, 15⟩ = some .vorlaeufig ∧
    nachfolge kalender2026 { musterTod with erbenAusgeschlossen := ja } ⟨2026, 9, 16⟩ = some .erloschen ∧
    nachfolge kalender2026 { musterTod with erbenAusgeschlossen := offen } ⟨2026, 10, 1⟩ = none ∧
    nachfolge kalender2026 { musterTod with vorlaeufigErklaert := none } ⟨2026, 5, 11⟩ = some .vorlaeufig ∧
    nachfolge kalender2026 { musterTod with vorlaeufigErklaert := none } ⟨2026, 5, 12⟩ = some .erloschen ∧
    nachfolge kalender2026 { musterTod with einantwortung := none } ⟨2027, 1, 1⟩ = some .vorlaeufig ∧
    nachfolge kalender2026 musterTod ⟨2026, 2, 9⟩ = none ∧
    nachfolge kalender2026 { musterTod with einantwortung := some ⟨2026, 2, 9⟩, erbenErklaert := none } ⟨2026, 3, 1⟩ = none := by
  decide +kernel

/-- Eine Einantwortung am Todestag ist eine mögliche Angabe. -/
example : nachfolge kalender2026 { musterTod with einantwortung := some ⟨2026, 2, 10⟩, erbenErklaert := none } ⟨2026, 3, 1⟩ =
    some .vorlaeufig := by decide +kernel

/-- § 20 Abs 4: Mit dem Untergang der juristischen Person erlischt die Pacht.

@key p20/abs4 -/
def erlischtMitUntergang (tag : Datum) (juristischePerson untergegangen : Bool) : Option Bool :=
  if Datum.lt tag giltAb17 then none else some (juristischePerson && untergegangen)

example : erlischtMitUntergang ⟨2026, 1, 1⟩ true true = some true ∧ erlischtMitUntergang ⟨2026, 1, 1⟩ false true = some false := by
  decide

/-! ## Pachtzinsanteil (§ 21 Abs 4) -/

/-- § 21 Abs 4: Ist das Verlangen nach dem Pachtzinsanteil rechtzeitig (sechs Monate ab dem Fälligkeitstermin)? Ein Verlangen vor der Fälligkeit ist offen;
`none`, wenn die Frist das Frühjahr 2020 berührt.

@key p21/abs4 -/
def anteilVerlangenRechtzeitig (k : Fristkalender) (r : Regel) (faellig verlangt : Datum) : Option Wertung :=
  if Datum.lt faellig giltAb18 || Datum.lt verlangt giltAb18 || covidBeruehrt faellig (Datum.plusMonate faellig 6) then none else
    if Datum.lt verlangt faellig then some offen else
    some ((r.ende k (Datum.toTag (Datum.plusMonate faellig 6))).rechtzeitig (Datum.toTag verlangt))

/-- Fällig am 1. März 2026: Der 1. September 2026 ist der letzte Tag. -/
example : anteilVerlangenRechtzeitig kalender2026 .avg33 ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ = some ja ∧
    anteilVerlangenRechtzeitig kalender2026 .avg33 ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ = some nein ∧
    anteilVerlangenRechtzeitig kalender2026 .avg33 ⟨2026, 3, 1⟩ ⟨2025, 3, 1⟩ = some offen ∧
    anteilVerlangenRechtzeitig kalender2026 .avg33 ⟨2019, 10, 1⟩ ⟨2020, 4, 15⟩ = none ∧
    nachfolge kalender2026 ⟨⟨2020, 1, 15⟩, none, none, none, nein⟩ ⟨2020, 6, 1⟩ = none ∧
    nachfolge kalender2026 { musterTod with erbenErklaert := some ⟨2026, 6, 1⟩ } ⟨2026, 10, 1⟩ = none := by decide +kernel

end AustrianLawLean.WrFischG.Pacht
