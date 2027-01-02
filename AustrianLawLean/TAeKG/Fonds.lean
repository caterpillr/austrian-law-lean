import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wohlfahrtseinrichtungen der Tierärztekammer: Versorgungsfonds, Sterbekasse, Notstandsfonds (§§ 45 bis 59 TÄKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tierärztekammergesetz (TÄKG, Gesetzesnummer `20007942`), geltende Fassung am 31. Dezember 2026: § 45
(`NOR40141862`), § 46 (`NOR40141863`), § 47 (`NOR40141864`), § 48 (`NOR40141865`), § 49 (`NOR40141866`), § 50 (`NOR40233150`), § 51
(`NOR40141868`), § 52 (`NOR40141869`), § 53 (`NOR40141870`), § 54 (`NOR40141871`), § 55 (`NOR40141872`), § 56 (`NOR40141873`),
§ 58 (`NOR40141875`), § 59 (`NOR40141876`); § 50 in Kraft seit 1. Juni 2021. Gelesen: §§ 41 bis 60 in der Gesamtfassung; im
Vergleich die frühere Fassung `NOR40141867` des § 50 (15. August 2012 bis 31. Mai 2021). Die Satzung der
Wohlfahrtseinrichtungen und die Beitragsordnung der Kammer sind nicht gelesen.

Zitate (wörtlich, Auszug):
* § 45 Abs 7: „innerhalb von sechs Monaten ab Vorliegen der anspruchsbegründenden Umstände gestellt“
* § 46 Abs 4: „Ansprüche auf Fondsleistungen verjähren innerhalb von zwei Jahren.“
* § 49 Abs 3: „Als frühestmöglicher Eintrittszeitpunkt gilt, sofern bis dahin für die Betroffene bzw. den Betroffenen keine
  Beitragspflicht bestand, der der Erreichung des 35. Lebensjahres folgende Monatserste.“
* § 50 Abs 5: „Die Grundleistung für die volle Altersunterstützung beträgt 530 Euro vierzehnmal im Jahr.“
* § 50 Abs 7: „Hat ein Mitglied weniger als 13 Beitragsmonate geleistet, so besteht kein Anspruch auf Kapitalabfindung oder
  aliquote Altersunterstützung.“
* § 52 Abs 4: „60 vH der Altersunterstützung des bzw. der Verstorbenen“
* § 55 Abs 1: „Das Sterbegeld beträgt mindestens 11.000“ (Euro)
* § 56 Abs 1: „sechs Euro für jeden im Halbjahr eingetretenen Sterbefall“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das TÄKG gilt seit 15. August 2012; für Verfahren, die damals anhängig waren, und für vorher zuerkannte Leistungen gilt nach
§ 60 altes Recht (Altfälle werden nicht gerechnet). Die Altersgrenzen des § 50 unterscheiden die Fassung vom 15. August 2012
(Berufsausübende: 68) und die seit 1. Juni 2021 geltende (`regelalter`); für frühere Tage `none`. Die Novelle (BGBl. I Nr. 171/2021)
ist erst am 26. August 2021 kundgemacht und gilt nach § 86 Abs 7 rückwirkend. Für Berufsausübende gibt das Modell vom 1. Juni bis
26. August 2021 nur eine Antwort, wo beide Fassungen gleich ausgehen (`altersanspruch`), sonst `none`.

## Rechtsprechung

Abfragen am 1. Jänner 2027 im RIS: `judikatur "TÄKG"` (Vwgh) 0 Treffer; `judikatur "TierärztekammerG"` (Vwgh) 6,
`judikatur "TierärztekammerG 2012"` (Vwgh) 1, (Lvwg) 12 Treffer. Die Treffer zu den Fondsregeln sind:
* **LVwG NÖ, LVwG-AV-565/001-2020** (Erkenntnis vom 8. März 2022, Rechtssätze im RIS teils mit 8. April 2022 datiert, ECLI:AT:LVWGNI:2022:LVwG.AV.565.001.2020;
  Revision zugelassen, ob sie erhoben wurde, ist nicht nachgeprüft): Aufrechnung von Beiträgen mit
  der Altersunterstützung (§ 45 Abs 4) im Schuldenregulierungsverfahren.
* **LVwG NÖ, LVwG-AV-1464/001-2019** (20. Juli 2021, ECLI:AT:LVWGNI:2021:LVwG.AV.1464.001.2019): auf Leistungen aus dem
  Notstandsfonds (§ 58) besteht kein Rechtsanspruch (Revision zugelassen, ob sie erhoben wurde, ist nicht nachgeprüft).
* LVwG NÖ, LVwG-AV-522/001-2018 (6. September 2018) betrifft die Anfechtbarkeit der Begründung eines Bescheides und wird nicht
  verwendet.
Der OGH-Beschluss, den das LVwG zitiert, ist nicht gelesen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 46 Abs 6 lässt mit dem Austritt aus den Fonds alle Ansprüche an die Sterbekasse erlöschen; § 56 Abs 1 Satz 3 gibt für den
  Rest des Austrittsjahres einen Anspruch auf Leistungen aus der Sterbekasse, und der Beitrag ist zu entrichten. Für einen Tod
  im Austrittsjahr nach dem Austritt ist die Antwort `offen` (`nachAustritt`).
* § 46 Abs 6 lässt ebenso die Ansprüche an den Notstandsfonds erlöschen; § 59 Abs 2 erlaubt Anträge für den Zeitraum des
  Jahresbeitrags (`notstandsantragNachAustritt`, im Austrittsjahr `offen`).
* § 48 Abs 1 Z 4 nennt die Abfindung mit „§ 50 Abs. 6“; sie steht in § 50 Abs 7.

## Befunde

* **Anteilige Altersunterstützung wird aufgerundet:** Bei weniger als den Mindestbeitragsmonaten ist der Betrag auf volle Euro
  aufzurunden; er liegt nie unter dem rechnerischen Anteil und weniger als einen Euro darüber (`anteilig_aufgerundet`).
* **Notstandsfonds ohne Anspruch:** Auch bei unverschuldeter Notlage gibt das Modell keinen Anspruch, sondern nur die
  Möglichkeit (`notstand_nie_anspruch`).
* **Nachzahlung:** Bei zwei Jahren zu je 1 000 Euro geben die Lesarten verschiedene Beträge (`nachzahlung_lesarten`); ab zwei Jahren gibt
  das Modell `none`.

## Annahmen (Lesarten)

(1) Alter: Das Lebensjahr ist ab dem Geburtstag vollendet; auf den Tag genau. (2) Die Sechsmonatsfrist des § 45 Abs 7 und
die Zweijahresfristen des § 46 Abs 3 bis 5 enden am gleichnamigen Tag; fällt er auf einen freien Tag, ist bis zum nächsten
Werktag `offen`. Wann die Fristen des § 46 Abs 4 und 5 beginnen, nennt der Text nicht; der Beginn ist eine Eingabe. (3)
„Entsprechend“ in § 50 Abs 7 ist linear (Beitragsmonate durch Mindestbeitragsmonate), auf den Gesamtbetrag gerechnet und
aufgerundet. (4) Die 5 vH Erhöhung je Nachzahlungsjahr: Lesart A jedes nachgezahlte Jahr 105 %, Lesart B das Jahr k (von
hinten) 100 + 5 k %, Lesart C die Summe zu 100 + 5 n % (Beträge in Cent, die Lesarten rechnen in Hundertstel-Cent). (5) §
52 Abs 1: eine Ehe nach dem 65. Geburtstag der verstorbenen Person ist eine Ehe nach Erreichung des 65. Lebensjahres; am
Geburtstag selbst `offen`. (6) Bei den Sterbefällen und Beiträgen sind Geldbeträge in Cent; nicht aufgehende Hälften sind
`none`. (7) Frühjahr 2020: Welche COVID-19-Regel eine Frist gehemmt oder unterbrochen hat, ist nicht geprüft; statt `nein`
steht dort `offen` (`monatsfrist`). (8) `leistungsbeginn`: „mit dem auf … folgenden Monatsersten“ führt auch bei Umständen
an einem Monatsersten auf den nächsten; beim Alter am Monatsersten (Lebensjahr schon am Vortag vollendet) kann das einen
Monat zu spät sein. `fruehesterEintritt` lässt den vergleichbaren Fall offen. (9) § 53 Abs 3: Erreicht ein Zeitraum die
Mindestdauer, zählen alle seine Tage; die Höchstdauer ist zwölfmal 30 oder 28 Tage je nach Art des neuen Zeitraums,
gemischte Verläufe regelt der Text nicht. (10) § 45 Abs 7 und § 46: Der eingegebene Tag ist der für die Rechtzeitigkeit
maßgebliche (bei Anwendung des AVG, § 42 Abs 3, etwa der Tag der Postaufgabe).

## Nicht modelliert

* § 41 bis § 44 (Fonds, Kuratorium, Mittel); § 45 Abs 1, 2, 5 und 6 (Satzung, Meldung, Höchstbeitrag, Fälligkeit; nur die
  10-%-Grenze der Verzugszinsen); § 46 Abs 1 (Rückstandsausweis); § 48 (Leistungskatalog); § 49 Abs 1 (Beitragshöhe); § 50 Abs 6
  und 8 (Zusatzleistung und Staffelung durch die Satzung); § 51 Abs 1 Höhe der Unterstützung und § 52 Abs 6 (hypothetische
  Altersunterstützung); § 53 Abs 2 (Nachweise), Abs 5 (Härtefälle); § 57 (Zugehörigkeit zum Notstandsfonds); § 59 Abs 1.
* § 60 (Übergang).
-/

-- Modultabelle: §§ 45 bis 59 TÄKG (Beiträge, Altersunterstützung, Erwerbsunfähigkeit, Hinterbliebene, Sterbegeld, Notstandsfonds, Fristen) | `anteilig_aufgerundet`, `taekg_anteilig_mono`, `notstand_nie_anspruch`, `aufrechnung_insolvenz_nein`

namespace AustrianLawLean.TAeKG.Fonds

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Beiträge, Leistungsbeginn, Fristen (§§ 45, 46) -/

/-- Ob eine Frist von `anfang` bis `ende` die Wochen vom 22. März bis 30. April 2020 berührt und am Tag `tag` noch durch eine
    COVID-19-Regel (Hemmung oder Unterbrechung) verlängert sein könnte. Welche Regel gilt, ist nicht geprüft; bis `monate` Monate
    ab dem 1. Mai 2020 und eine Woche bleibt ein `nein` unsicher. -/
def fruehjahr2020 (anfang ende tag : Datum) (monate : Nat) : Bool :=
  Datum.le anfang ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende &&
    Datum.le tag (((⟨2020, 5, 1⟩ : Datum).plusMonate monate).plusTage 7)

/-- Die Frist von `monate` Monaten ab `anfang`, mit Verschiebung am freien Tag (`offen` dazwischen) und mit `offen` statt `nein`,
    wenn sie durch eine COVID-19-Regel des Frühjahrs 2020 verlängert sein könnte. Beginnt die Frist vor dem 15. August 2012
    (Vorgängerrecht, nicht modelliert), `offen`. -/
def monatsfrist (anfang tag : Datum) (monate : Nat) : Wertung :=
  if Datum.lt anfang ⟨2012, 8, 15⟩ then .offen else
  match rechtzeitigMitOderOhneVerschiebung (anfang.plusMonate monate) tag with
  | .nein => if fruehjahr2020 anfang (anfang.plusMonate monate) tag monate then .offen else .nein
  | w => w

/-- § 45 Abs 3 Satz 2: Auf Antrag zu befreien sind Fondsmitglieder mit befristet entzogener Befugnis und stellenlos gewordene,
    als arbeitssuchend gemeldete Pflichtmitglieder. Leistungsbezieher des Versorgungsfonds sind ohne Antrag beitragsfrei (§ 49
    Abs 2, `ausschluss`).
@key 20007942/p45/abs3
@nicht-modelliert 20007942/p45/abs1: Beitragspflicht und Anspruch nach Satzung und Beitragsordnung.
@nicht-modelliert 20007942/p45/abs2: Meldung beitragsrelevanter Daten und Höchstbeitrag nach der Satzung.
@nicht-modelliert 20007942/p45/abs5: Leistungsansprüche müssen durch Beiträge erworben sein; ohne Rechenregel.
@nicht-modelliert 20007942/p45/abs6: Fälligkeit, Stundung und Ratenzahlung regelt die Satzung; nur die Grenze der Verzugszinsen (`verzugszinsenZulaessig`). -/
def beitragsbefreit (antrag befristetEntzogen arbeitssuchendesPflichtmitglied : Bool) : Bool :=
  antrag && (befristetEntzogen || arbeitssuchendesPflichtmitglied)

/-- § 45 Abs 6: Verzugszinsen bis zu 10 vH der geschuldeten Beiträge (Beträge in Cent). -/
def verzugszinsenZulaessig (zinsen beitraege : Nat) : Bool := decide (10 * zinsen ≤ beitraege)

/-- § 45 Abs 4: Auszahlung nach Aufrechnung der ausständigen Beiträge. `insolvenzforderung`: der Rückstand war Forderung in einem
    Schuldenregulierungsverfahren (auch in einem schon beendeten); `aufrechenbar`: ob sich Beitragsrückstand und Leistung bis zur
    Annahme des Zahlungsplans aufrechenbar gegenüberstanden (LVwG NÖ). `none`, wenn das offen ist.
@key 20007942/p45/abs4 -/
def auszahlung (leistung rueckstand : Nat) (insolvenzforderung : Bool) (aufrechenbar : Wertung) : Option Nat :=
  if !insolvenzforderung then some (leistung - rueckstand)
  else match aufrechenbar with
    | .ja => some (leistung - rueckstand)
    | .nein => some leistung
    | .offen => none

/-- **Rechtsprechungssatz** (LVwG NÖ, LVwG-AV-565/001-2020, ECLI:AT:LVWGNI:2022:LVwG.AV.565.001.2020; Revision zugelassen):
    Standen sich der Beitragsrückstand eines Schuldenregulierungsverfahrens und die Altersunterstützung nicht aufrechenbar
    gegenüber, wird nicht aufgerechnet, auch wenn der Rückstand besteht. -/
theorem aufrechnung_insolvenz_nein (leistung rueckstand : Nat) :
    auszahlung leistung rueckstand true .nein = some leistung := rfl

/-- § 45 Abs 7: der dem Tag `d` folgende Monatserste. -/
def monatsersterNach (d : Datum) : Datum := (⟨d.jahr, d.monat, 1⟩ : Datum).plusMonate 1

/-- § 45 Abs 7: Antrag innerhalb von sechs Monaten ab Vorliegen der Umstände: Leistung ab dem folgenden Monatsersten nach den
    Umständen, sonst nach dem Antrag. `none`, wenn offen ist, ob der Antrag rechtzeitig war, oder er vor den Umständen liegt.
    Ausnahmen des Kuratoriums sind nicht gerechnet.
@key 20007942/p45/abs7 -/
def leistungsbeginn (umstaende antrag : Datum) : Option Datum :=
  if !Datum.le umstaende antrag then none else
  match monatsfrist umstaende antrag 6 with
  | .ja => some (monatsersterNach umstaende)
  | .nein => some (monatsersterNach antrag)
  | .offen => none

/-- § 46 Abs 2 Satz 1: Ausschluss aus dem betreffenden Fonds, wenn das Mitglied trotz Mahnung schuldhaft im Rückstand bleibt,
    außer § 49 Abs 2 ist anzuwenden: Bezieher einer Leistung des Versorgungsfonds sind für diese Zeit beitragsfrei
    (`beziehtVersorgungsleistung` betrifft nur den Versorgungsfonds). Stammt der Rückstand eines Beziehers aus der Zeit vor dem
    Bezug (`rueckstandVonDavor`), sagt der Text nicht, ob die Ausnahme auch dafür gilt (`offen`).
@key 20007942/p46/abs2/satz1
@key 20007942/p49/abs2
@nicht-modelliert 20007942/p46/abs2/satz2: Näheres bestimmt die Satzung; „Abs. 5 gilt sinngemäß“: was die Rückforderungsfrist für den Ausschluss bedeutet, ist unklar.
@nicht-modelliert 20007942/p46/abs1: Vorschreibung durch Rückstandsausweis (Exekutionstitel). -/
def ausschluss (gemahnt rueckstand beziehtVersorgungsleistung rueckstandVonDavor : Bool) (schuldhaft : Wertung) : Wertung :=
  if !(gemahnt && rueckstand) then .nein
  else if !beziehtVersorgungsleistung then schuldhaft
  else if rueckstandVonDavor then (match schuldhaft with | .nein => .nein | _ => .offen)
  else .nein

/-- § 46 Abs 3: Zu Unrecht eingezahlte Beiträge sind nur innerhalb von zwei Jahren ab Bekanntwerden zurückzufordern.
@key 20007942/p46/abs3 -/
def beitragsrueckforderung (bekannt gefordert : Datum) : Wertung :=
  monatsfrist bekannt gefordert 24

/-- § 46 Abs 4: Ansprüche auf Fondsleistungen verjähren innerhalb von zwei Jahren ab `beginn`; bei triftigen Gründen kann das
    Kuratorium Ausnahmen bewilligen, im Übrigen gilt bürgerliches Recht (`gehemmtOderUnterbrochen`: Hemmung oder Unterbrechung
    nach dem ABGB, als Wertung). Nach Fristende: `nein`, wenn beides ausscheidet, sonst `offen`.
@key 20007942/p46/abs4 -/
def leistungDurchsetzbar (beginn geltend : Datum) (triftigeGruende gehemmtOderUnterbrochen : Wertung) : Wertung :=
  match monatsfrist beginn geltend 24 with
  | .ja => .ja
  | .offen => .offen
  | .nein => if triftigeGruende = .nein ∧ gehemmtOderUnterbrochen = .nein then .nein else .offen

/-- § 46 Abs 5: Zu Unrecht erbrachte Fondsleistungen können nur innerhalb von zwei Jahren ab `beginn` zurückgefordert werden.
@key 20007942/p46/abs5 -/
def leistungsrueckforderung (beginn gefordert : Datum) : Wertung :=
  monatsfrist beginn gefordert 24

/-- § 46 Abs 6 und § 56 Abs 1 Satz 3: Anspruch an die Sterbekasse bei einem Tod am Tag `tod`, Austritt am Tag `austritt`: vor dem
    Austritt `ja`, im Austrittsjahr danach `offen` (beide Sätze), später `nein`.
@key 20007942/p46/abs6 -/
def nachAustritt (austritt tod : Datum) : Wertung :=
  if Datum.le tod austritt then .ja else if tod.jahr = austritt.jahr then .offen else .nein

/-- § 46 Abs 6 und § 59 Abs 2: Antrag an den Notstandsfonds nach dem Ende der Mitgliedschaft: bis zum Austritt `ja`, im
    Austrittsjahr danach `offen` (§ 46 Abs 6 lässt alle Ansprüche erlöschen, § 59 Abs 2 erlaubt Anträge für den Zeitraum des
    Jahresbeitrags), später `nein`. -/
def notstandsantragNachAustritt (austritt antrag : Datum) : Wertung :=
  if Datum.le antrag austritt then .ja else if antrag.jahr = austritt.jahr then .offen else .nein

/-- § 48 Abs 1 Z 4: Ehemalige Kammermitglieder und ihre Hinterbliebenen bekommen Leistungen, wenn durch Beiträge ein Anspruch
    erworben wurde und keine einmalige Abfindung erfolgt ist. Der Text verweist dafür auf „§ 50 Abs. 6“; die Abfindung steht in
    § 50 Abs 7.
@key 20007942/p48/abs1
@nicht-modelliert 20007942/p48/abs2: Katalog der Versorgungsleistungen. -/
def anspruchEhemaliger (erworben abgefunden : Bool) : Bool := erworben && !abgefunden

/-! ## Versorgungsfonds: Zugehörigkeit (§ 47) -/

/-- Tatsachen zur Zugehörigkeit nach § 47. -/
structure Fondsperson where
  ordentlich : Bool
  /-- Beruf ausschließlich im Arbeitsverhältnis, nicht zu freiberuflichen Tierärzten oder Tierärztegesellschaften (Abs 2 Z 2 a). -/
  nurDienstnehmerAussen : Bool
  oeffentlichesDienstverhaeltnis : Bool
  ruhegenuss : Bool
  gleichwertigesVersorgungswerk : Bool

/-- § 47 Abs 1 und 2: Pflichtzugehörigkeit zum Versorgungsfonds, ohne die Befreiung auf Antrag nach Abs 3 (`befreiungVersorgung`).
@key 20007942/p47/abs1
@key 20007942/p47/abs2 -/
def versorgungspflicht (p : Fondsperson) : Bool :=
  p.ordentlich && !p.nurDienstnehmerAussen && !p.oeffentlichesDienstverhaeltnis && !p.ruhegenuss
    && !p.gleichwertigesVersorgungswerk

/-- § 47 Abs 3: Auf Antrag zu befreien: nur im Arbeitsverhältnis und monatlich brutto weniger als der Richtsatz des § 293 Abs 1
    lit a sublit bb ASVG (`richtsatz`, Cent; der Wert ist Eingabe; der Richtsatz zählt 14-mal im Jahr, `brutto` ist der Monatsbezug).
@key 20007942/p47/abs3
@nicht-modelliert 20007942/p47/abs4: Freiwilliger Beitritt gegen Nachzahlung; Höhe nach Satzung. -/
def befreiungVersorgung (antrag nurArbeitsverhaeltnis : Bool) (brutto richtsatz : Nat) : Bool :=
  antrag && nurArbeitsverhaeltnis && decide (brutto < richtsatz)

/-! ## Beitragsmonate und Nachzahlung (§ 49) -/

/-- § 49 Abs 3: frühestmöglicher Eintrittszeitpunkt: der Monatserste nach dem 35. Geburtstag; bei Geburtstag am Monatsersten
    `none` (das Lebensjahr ist schon am Vortag um 24 Uhr erreicht, der Erste kann der folgende sein) und wenn schon vorher eine
    Beitragspflicht bestand (dann gilt diese Regel nicht). -/
def fruehesterEintritt (geburt : Datum) (bisherKeineBeitragspflicht : Bool) : Option Datum :=
  if !bisherKeineBeitragspflicht || geburt.tag = 1 then none else some (monatsersterNach (geburt.plusJahre 35))

/-- § 49 Abs 3 letzter Satz: nach Erreichung des 55. Lebensjahres keine Nachzahlung; am Geburtstag selbst `offen`.
@key 20007942/p49/abs3
@nicht-modelliert 20007942/p49/abs1: Festsetzung der Beiträge durch die Delegiertenversammlung. -/
def nachzahlungZulaessig (geburt eintritt : Datum) : Wertung :=
  if Datum.lt eintritt (geburt.plusJahre 55) then .ja
  else if Datum.lt (geburt.plusJahre 55) eintritt then .nein else .offen

/-- Lesart A der 5 vH: jedes nachgezahlte Jahr zu 105 % (Eingaben in Cent, ältestes zuerst; das Ergebnis aller drei Lesarten in Hundertstel-Cent). -/
def nachzahlungA (jahre : List Nat) : Nat := (jahre.map (fun b => 105 * b)).sum

/-- Lesart B: das k-te Jahr vor dem Eintritt zu 100 + 5 k %. -/
def nachzahlungB (jahre : List Nat) : Nat :=
  (jahre.reverse.zipIdx.map (fun p => (100 + 5 * (p.2 + 1)) * p.1)).sum

/-- Lesart C: die ganze Summe zu 100 + 5 n %, n die Zahl der Nachzahlungsjahre. -/
def nachzahlungC (jahre : List Nat) : Nat := (100 + 5 * jahre.length) * jahre.sum

/-- § 49 Abs 3 Satz 2 (auch § 56 Abs 3): die Nachzahlung in Cent; `none`, wenn die Lesarten auseinandergehen oder nicht ganze
    Cent ergeben. -/
def nachzahlung (jahre : List Nat) : Option Nat :=
  if nachzahlungA jahre = nachzahlungB jahre ∧ (jahre = [] ∨ nachzahlungA jahre = nachzahlungC jahre)
      ∧ nachzahlungA jahre % 100 = 0 then some (nachzahlungA jahre / 100) else none

/-- Bei zwei Jahren zu je 1000 Euro gehen die Lesarten auseinander; bei einem Jahr sind sie gleich. -/
theorem nachzahlung_lesarten :
    nachzahlung [100000] = some 105000 ∧ nachzahlung [100000, 100000] = none ∧
    nachzahlungA [100000, 100000] = 21000000 ∧ nachzahlungB [100000, 100000] = 21500000 ∧
    nachzahlungC [100000, 100000] = 22000000 := by decide +kernel

/-- § 49 Abs 4: Die Mindestbeitragsmonate der Satzung müssen zwischen 360 und 420 liegen.
@key 20007942/p49/abs4 -/
def mindestmonateZulaessig (monate : Nat) : Bool := decide (360 ≤ monate ∧ monate ≤ 420)

/-! ## Altersunterstützung (§ 50) -/

/-- Beginn der Fassung vom 15. August 2012 und der Fassung vom 1. Juni 2021 des § 50. -/
def fassung2012 : Datum := ⟨2012, 8, 15⟩
def fassung2021 : Datum := ⟨2021, 6, 1⟩

/-- Ausgabetag des BGBl. I Nr. 171/2021, das § 50 rückwirkend ab 1. Juni 2021 geändert hat. -/
def kundmachung2021 : Datum := ⟨2021, 8, 26⟩

/-- Liegt `stichtag` zwischen dem rückwirkenden Beginn und der Kundmachung der Fassung 2021? -/
def rueckwirkungszeit (stichtag : Datum) : Bool := Datum.le fassung2021 stichtag && Datum.le stichtag kundmachung2021

/-- § 50 Abs 2: das Lebensjahr der Tabelle für Frauen; ab Jahrgang 1968 das allgemeine Alter. -/
def tabellenAlter (geburt : Datum) : Option Nat :=
  if Datum.le geburt ⟨1963, 12, 31⟩ then some 60
  else if geburt.jahr = 1964 then some 61
  else if geburt.jahr = 1965 then some 62
  else if geburt.jahr = 1966 then some 63
  else if geburt.jahr = 1967 then some 64
  else none

/-- § 50 Abs 1 und 2: das Lebensjahr, mit dem die Altersunterstützung zusteht, am Tag `tag`. Vor dem 1. Juni 2021 haben
    Berufsausübende den Anspruch mit 68 (alte Fassung); für Frauen der Tabelle, die den Beruf noch ausüben, `none` (die Tabelle
    ersetzt nur das Alter 65). `none` auch für Berufsausübende in der `rueckwirkungszeit` und vor dem 15. August 2012.
@key 20007942/p50/abs1
@key 20007942/p50/abs2 -/
def regelalter (stichtag : Datum) (weiblich : Bool) (geburt : Datum) (uebtAus : Bool) : Option Nat :=
  if !Datum.le fassung2012 stichtag then none else
  let tab := if weiblich then tabellenAlter geburt else none
  if !Datum.le fassung2021 stichtag && uebtAus then
    match tab with
    | some _ => none
    | none => some 68
  else if rueckwirkungszeit stichtag && uebtAus then none
  else some (tab.getD 65)

/-- § 50 Abs 1 und 2: ob am Tag `stichtag` das maßgebliche Lebensjahr vollendet ist. Nur das Alter; dass nach einer vorzeitigen
    Unterstützung nicht mehr erhöht wird (§ 50 Abs 3 Satz 3), ist damit nicht verknüpft. In der `rueckwirkungszeit` steht das
    Ergebnis für Berufsausübende fest, wenn schon das neue Alter fehlt (`some false`) oder auch 68 vollendet ist (`some true`). -/
def altersanspruch (stichtag : Datum) (weiblich : Bool) (geburt : Datum) (uebtAus : Bool) : Option Bool :=
  if rueckwirkungszeit stichtag && uebtAus then
    let neu := ((if weiblich then tabellenAlter geburt else none).getD 65)
    if !Datum.le (geburt.plusJahre neu) stichtag then some false
    else if Datum.le (geburt.plusJahre 68) stichtag then some true
    else none
  else (regelalter stichtag weiblich geburt uebtAus).map (fun a => Datum.le (geburt.plusJahre a) stichtag)

/-- § 50 Abs 3: vorzeitige Altersunterstützung am Tag `stichtag`: Pension aus einer gesetzlichen Pensionsversicherung, gewährt
    nach Vollendung des 55. (Frauen) bzw. 60. Lebensjahres (Männer) und vor dem Regelalter. Sie bleibt auch nach dem Regelalter
    bei 50 vH (Satz 3). `uebtAus` ist der Stand bei der Gewährung. Vor der Gewährung oder ohne Pension `nein`; wurde die Pension
    vor dem 55. bzw. 60. Lebensjahr gewährt, `none` (Lesart offen). Weniger als 13 Beitragsmonate: `nein` (§ 50 Abs 7), mit
    Nachzahlung `none`. Die Höhe vor der Halbierung folgt `altersleistung`.
@key 20007942/p50/abs3 -/
def vorzeitigBerechtigt (stichtag : Datum) (weiblich : Bool) (geburt : Datum) (uebtAus : Bool) (pensionGewaehrtAm : Option Datum)
    (beitragsmonate : Nat) (nachgezahlt : Bool) : Option Bool :=
  match pensionGewaehrtAm with
  | none => some false
  | some p =>
    if !Datum.le p stichtag then some false
    else if !Datum.le (geburt.plusJahre (if weiblich then 55 else 60)) p then none
    else (altersanspruch p weiblich geburt uebtAus).bind (fun regulaer =>
      if regulaer then some false
      else if 13 ≤ beitragsmonate then some true
      else if nachgezahlt then none else some false)

/-- § 50 Abs 3 Satz 2 und 3: die vorzeitige Altersunterstützung ist die Hälfte der regulären (Cent); sie wird nicht erhöht.
    `none` bei ungeradem Betrag. -/
def vorzeitigBetrag (regulaer : Nat) : Option Nat := if regulaer % 2 = 0 then some (regulaer / 2) else none

/-- § 50 Abs 5: Grundleistung für die volle Altersunterstützung: 530 Euro, vierzehnmal im Jahr (Cent).
@key 20007942/p50/abs5 -/
def grundleistungMonat : Nat := 53000
def grundleistungJahr : Nat := 14 * grundleistungMonat

/-- § 50 Abs 7: Anteil auf volle Euro aufgerundet: `voll` (Cent) mal Beitragsmonate durch Mindestbeitragsmonate. -/
def anteilig (voll monate mindest : Nat) : Nat := 100 * ((voll * monate + (100 * mindest - 1)) / (100 * mindest))

/-- Ausgang des § 50 Abs 7. -/
inductive Altersleistung where
  /-- Weniger als 13 Beitragsmonate: weder Abfindung noch anteilige Unterstützung. -/
  | kein
  /-- 13 bis 119 Monate: anteilig, oder die Satzung sieht eine Kapitalabfindung vor. -/
  | anteiligOderAbfindung (betrag : Nat)
  | anteilig (betrag : Nat)
  | voll (betrag : Nat)
  deriving DecidableEq, Repr

/-- § 50 Abs 7: die Altersunterstützung bei `monate` Beitragsmonaten und `mindest` Mindestbeitragsmonaten; `voll` ist die volle
    Altersunterstützung (Cent). `nachgezahlt`: die Beiträge für die Zeit zwischen frühestmöglichem und tatsächlichem Eintritt sind
    nachgezahlt (§ 49 Abs 3: die Mindestmonate „oder“ Nachzahlung; setzt eine zulässige Nachzahlung voraus,
    `nachzahlungZulaessig`). Bei weniger als 13 Beitragsmonaten trotz Nachzahlung `none`: § 50 Abs 7 verneint dann jeden Anspruch,
    und ob nachgezahlte Monate zählen, sagt der Text nicht. `none` auch, wenn die Mindestmonate außerhalb von § 49 Abs 4 liegen.
@key 20007942/p50/abs7
@nicht-modelliert 20007942/p50/abs6: Zusatzleistung durch die Delegiertenversammlung.
@nicht-modelliert 20007942/p50/abs8: Staffelung durch die Satzung. -/
def altersleistung (voll monate mindest : Nat) (nachgezahlt : Bool) : Option Altersleistung :=
  if !mindestmonateZulaessig mindest then none
  else if mindest ≤ monate then some (.voll voll)
  else if nachgezahlt then (if monate < 13 then none else some (.voll voll))
  else if monate < 13 then some .kein
  else if monate < 120 then some (.anteiligOderAbfindung (anteilig voll monate mindest))
  else some (.anteilig (anteilig voll monate mindest))

/-- Der aufgerundete Anteil liegt nie unter dem rechnerischen Anteil und weniger als einen Euro darüber. -/
theorem anteilig_aufgerundet (voll monate mindest : Nat) (h : 0 < mindest) :
    voll * monate ≤ anteilig voll monate mindest * mindest ∧
    anteilig voll monate mindest * mindest < voll * monate + 100 * mindest := by
  unfold anteilig
  have hb : 0 < 100 * mindest := by omega
  have h1 := Nat.div_add_mod (voll * monate + (100 * mindest - 1)) (100 * mindest)
  have h2 := Nat.mod_lt (voll * monate + (100 * mindest - 1)) hb
  have h3 : 100 * ((voll * monate + (100 * mindest - 1)) / (100 * mindest)) * mindest
      = 100 * mindest * ((voll * monate + (100 * mindest - 1)) / (100 * mindest)) := Nat.mul_right_comm _ _ _
  rw [h3]
  omega

/-- Mehr Beitragsmonate vermindern den Anteil nicht. -/
theorem taekg_anteilig_mono (voll monate monate' mindest : Nat) (h : monate ≤ monate') :
    anteilig voll monate mindest ≤ anteilig voll monate' mindest := by
  unfold anteilig
  exact Nat.mul_le_mul_left _ (Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_left _ h) _))

/-! ## Erwerbsunfähigkeit (§§ 51, 53) -/

/-- § 51 Abs 1 bis 3: Anspruch auf Unterstützung bei dauernder Erwerbsunfähigkeit: ab dem 13. Beitragsmonat, bei festgestellter
    Berufs-, Erwerbs- oder Dienstunfähigkeit; sonst muss sie zugesprochen werden, wenn das Mitglied dauernd außerstande ist, den
    tierärztlichen Beruf auszuüben, und das 60. Lebensjahr überschritten hat (am Geburtstag `offen`), und kann es in
    begründeten Fällen (`offen`).
@key 20007942/p51/abs1
@key 20007942/p51/abs2
@key 20007942/p51/abs3 -/
def dauerndeUnfaehigkeit (beitragsmonate : Nat) (festgestellt : Bool) (ausserstande : Wertung) (geburt tag : Datum) : Wertung :=
  if beitragsmonate < 13 then .nein
  else if festgestellt then .ja
  else match ausserstande with
    | .ja => if Datum.lt (geburt.plusJahre 60) tag then .ja else .offen
    | _ => .offen

/-- § 51 Abs 4: Kinderzulagen bis insgesamt 50 vH der gebührenden Unterstützung (Cent).
@key 20007942/p51/abs4 -/
def kinderzulagenZulaessig (zulagen unterstuetzung : Nat) : Bool := decide (2 * zulagen ≤ unterstuetzung)

/-- § 53 Abs 1 bis 3: die berücksichtigten Tage einer vorübergehenden Erwerbsunfähigkeit: nur bei mindestens 30 Tagen (28 bei
    bewilligtem Kur- oder Erholungsaufenthalt), höchstens zwölfmal 30 bzw. 28 Tage in 36 Monaten (`verbraucht`).
@key 20007942/p53/abs3
@key 20007942/p53/abs4
@nicht-modelliert 20007942/p53/abs2: Begriff der vorübergehenden Unfähigkeit und Nachweise bei Entbindung.
@nicht-modelliert 20007942/p53/abs5: Ausnahmen des Kuratoriums in Härtefällen. -/
def beruecksichtigteTage (tage verbraucht : Nat) (kur : Bool) : Nat :=
  let einheit := if kur then 28 else 30
  if tage < einheit then 0 else min tage (12 * einheit - verbraucht)

/-- § 53 Abs 1: Anspruchsvoraussetzungen dem Grunde nach: Mitglied beim Eintritt und ab dem 13. Beitragsmonat.
@key 20007942/p53/abs1 -/
def voruebergehendDemGrunde (mitgliedBeimEintritt : Bool) (beitragsmonate : Nat) : Bool :=
  mitgliedBeimEintritt && decide (13 ≤ beitragsmonate)

/-- § 53 Abs 4 Satz 1: Nach Ausschöpfung entsteht ein neuer Anspruch erst nach mindestens zwölf Fondsbeiträgen. Die 36-Monats-Grenze
    des Satzes 2 gilt daneben (`verbraucht` in `beruecksichtigteTage`):
    `true` heißt nur, dass Satz 1 nicht entgegensteht. -/
def neuerAnspruchMoeglich (ausgeschoepft : Bool) (beitraegeSeither : Nat) : Bool :=
  !ausgeschoepft || decide (12 ≤ beitraegeSeither)

/-- § 53 Abs 1 Satz 2: Bei Entbindung gebührt die Unterstützung für zwei Monate vor und nach der Entbindung. Für den Beginn an
    einem Monatsende, an dem Vorwärts- und Rückwärtszählen auseinandergehen können, `offen`. -/
def entbindungsfenster (entbindung tag : Datum) : Wertung :=
  if !Datum.le tag (entbindung.plusMonate 2) then .nein
  else if Datum.le entbindung (tag.plusMonate 2) then .ja
  else if (tag.plusTage 1).tag = 1 ∧ entbindung.jahr = (tag.plusMonate 2).jahr ∧ entbindung.monat = (tag.plusMonate 2).monat then
    .offen
  else .nein

/-! ## Hinterbliebene (§ 52) -/

/-- § 52 Abs 1: kein Anspruch bei Eheschließung (oder Partnerschaftseintragung) nach Erreichung des 65. Lebensjahres der
    verstorbenen Person; am Geburtstag `offen`. § 52 Abs 2: Der Anspruch erlischt bei neuer Ehe oder eingetragener
    Partnerschaft (`neuGebunden`).
@key 20007942/p52/abs1
@key 20007942/p52/abs2 -/
def witwenberechtigt (geburtVerstorbene eheschliessung : Datum) (neuGebunden : Bool) : Wertung :=
  if neuGebunden then .nein
  else if Datum.lt eheschliessung (geburtVerstorbene.plusJahre 65) then .ja
  else if Datum.lt (geburtVerstorbene.plusJahre 65) eheschliessung then .nein else .offen

/-- § 52 Abs 3: Waisenunterstützung für Minderjährige, solange sie sich nicht selbst erhalten können; nach der Volljährigkeit
    kann sie weiter gewährt werden, wenn die Voraussetzungen der Familienbeihilfe gegeben sind (`offen`).
@key 20007942/p52/abs3 -/
def waise (minderjaehrig selbsterhaltungsfaehig familienbeihilfe : Bool) : Wertung :=
  if minderjaehrig then (if selbsterhaltungsfaehig then .nein else .ja)
  else if familienbeihilfe then .offen else .nein

/-- § 52 Abs 4 und 5: Gesamtbetrag in Prozent der Altersunterstützung für Witwe oder Witwer und `halbwaisen` Halbwaisen. Bei
    gemeinsamem Haushalt höchstens 100 %, außer das Kuratorium kann bei mehr als drei unversorgten minderjährigen Kindern
    (`unversorgteMinderjaehrige`) auf Antrag „bis zum eineinhalbfachen“ erhöhen: ist erhöht (`.ja`) oder der Antrag offen, ist der
    Betrag nach dem Ermessen des Kuratoriums nicht bestimmt (`none`).
@key 20007942/p52/abs4
@key 20007942/p52/abs5
@nicht-modelliert 20007942/p52/abs6: Rechnung von der Altersunterstützung, die mit 65 gebührt hätte. -/
def witwePlusHalbwaisen (halbwaisen unversorgteMinderjaehrige : Nat) (gemeinsamerHaushalt : Bool) (erhoehung : Wertung) :
    Option Nat :=
  let summe := 60 + 15 * halbwaisen
  if !gemeinsamerHaushalt then some summe
  else if summe ≤ 100 then some summe
  else if unversorgteMinderjaehrige ≤ 3 then some 100
  else match erhoehung with
    | .nein => some 100
    | _ => none

/-- § 52 Abs 4 Z 2 und 3: Vollwaisen 30 vH, Halbwaisen 15 vH. -/
def waisenProzent (vollwaise : Bool) : Nat := if vollwaise then 30 else 15

/-! ## Sterbekasse (§§ 54 bis 56) -/

/-- § 54 Abs 1 und 2: Pflichtzugehörigkeit zur Sterbekasse.
@key 20007942/p54/abs1
@key 20007942/p54/abs2
@nicht-modelliert 20007942/p54/abs3: Freiwilliger Beitritt gegen Nachzahlung. -/
def sterbekassenpflicht (ordentlich oeffentlichesDienstverhaeltnisOderRuhegenuss gesetzlichePension : Bool) : Bool :=
  ordentlich && !oeffentlichesDienstverhaeltnisOderRuhegenuss && !gesetzlichePension

/-- § 55 Abs 1: mindestens 11.000 Euro; die Satzung kann höhere Beträge vorsehen. `none` bei einem niedrigeren Betrag der Satzung.
@key 20007942/p55/abs1 -/
def sterbegeld (satzung : Option Nat) : Option Nat :=
  match satzung with
  | none => some 1100000
  | some s => if 1100000 ≤ s then some s else none

/-- § 55 Abs 2: Empfänger in der Reihenfolge des Gesetzes. -/
inductive Empfaenger where
  | bezeichnet | ehegatteOderPartner | leiblicheKinder | wahlkinder | enkel | eltern | bestatter | sterbekasse
  deriving DecidableEq, Repr

/-- § 55 Abs 2 und 3: wer das Sterbegeld (oder Ersatz) erhält. Die Merkmale sagen, ob Personen der Gruppe vorhanden sind.
@key 20007942/p55/abs2
@key 20007942/p55/abs3 -/
def empfaenger (bezeichnet partner kinder wahlkinder enkel eltern bestattungskosten : Bool) : Empfaenger :=
  if bezeichnet then .bezeichnet else if partner then .ehegatteOderPartner else if kinder then .leiblicheKinder
  else if wahlkinder then .wahlkinder else if enkel then .enkel else if eltern then .eltern
  else if bestattungskosten then .bestatter else .sterbekasse

/-- § 55 Abs 2 Satz 3: Wer die Bestattung getragen hat, erhält die Kosten, höchstens 50 vH des Sterbegeldes (Cent). `none`, wenn
    der Deckel greift und die Hälfte keine ganzen Cent sind. -/
def bestattungsersatz (kosten sg : Nat) : Option Nat :=
  if 2 * kosten ≤ sg then some kosten else if sg % 2 = 0 then some (sg / 2) else none

/-- § 56 Abs 1: Beitrag von sechs Euro je Sterbefall eines Fondsmitglieds im Halbjahr (Cent).
@key 20007942/p56/abs1
@nicht-modelliert 20007942/p56/abs2: Zwei Beiträge beim Eintritt, nicht rückerstattet. -/
def halbjahresbeitrag (sterbefaelle : Nat) : Nat := 600 * sterbefaelle

/-- § 56 Abs 1 Satz 2: Im Kalenderjahr sind 24 Beiträge einzuzahlen und im nächsten Jahr an Hand der Sterbefälle abzurechnen:
    Saldo in Cent, positiv: noch zu zahlen. -/
def sterbekassenAbrechnung (sterbefaelle : Nat) : Int := 600 * (sterbefaelle : Int) - 600 * 24

/-- § 56 Abs 1 Satz 3: Endet die Mitgliedschaft anders als durch den Tod, ist der Beitrag auch für den Rest des Jahres zu
    entrichten (`faellig` nach dem `ende`, im selben Jahr). -/
def beitragNachEnde (ende faellig : Datum) (durchTod : Bool) : Bool :=
  !durchTod && Datum.lt ende faellig && decide (faellig.jahr = ende.jahr)

/-- § 56 Abs 3: Nachzahlungspflicht, wenn die Mitgliedschaft erst nach Vollendung des 35. Lebensjahres beginnt (am Geburtstag
    selbst `offen`); die Höhe rechnet `nachzahlung`.
@key 20007942/p56/abs3 -/
def nachzahlungSterbekasse (geburt beginn : Datum) : Wertung :=
  if Datum.lt (geburt.plusJahre 35) beginn then .ja
  else if Datum.lt beginn (geburt.plusJahre 35) then .nein else .offen

/-! ## Notstandsfonds (§§ 58, 59) -/

/-- § 58 Abs 1: Der Ausgang über eine Unterstützung aus dem Notstandsfonds. -/
inductive Notstand where
  /-- Unterstützung kann gewährt werden; kein Rechtsanspruch. -/
  | kannGewaehrtWerden
  /-- Weder Notlage noch Härtefall: keine Unterstützung. -/
  | nichtVorgesehen
  | offen
  deriving DecidableEq, Repr

/-- § 58 Abs 1: Fondsmitgliedern (ordentliche Kammermitglieder, § 57) und ihren Hinterbliebenen (`berechtigtenKreis`) kann bei unverschuldeter Notlage oder
    begründetem Härtefall geholfen werden, nach den Richtlinien der Satzung und unter Berücksichtigung der Verhältnisse; ein
    Ergebnis `Anspruch` gibt es nicht.
@key 20007942/p58/abs1 -/
def notstand (berechtigtenKreis : Bool) (unverschuldeteNotlage haertefall : Wertung) : Notstand :=
  if !berechtigtenKreis then .nichtVorgesehen else
  match Wertung.oder unverschuldeteNotlage haertefall with
  | .ja => .kannGewaehrtWerden
  | .nein => .nichtVorgesehen
  | .offen => .offen

/-- **Rechtsprechungssatz** (LVwG NÖ, LVwG-AV-1464/001-2019, ECLI:AT:LVWGNI:2021:LVwG.AV.1464.001.2019; Revision zugelassen): Auf
    Leistungen aus dem Notstandsfonds besteht kein Rechtsanspruch. Im Modell gibt es keinen Ausgang `Anspruch`; auch die
    feststehende Notlage führt nur zu `kannGewaehrtWerden`. -/
theorem notstand_nie_anspruch (u h : Wertung) (hu : u = .ja ∨ h = .ja) : notstand true u h = .kannGewaehrtWerden := by
  cases u <;> cases h <;> simp_all [notstand, Wertung.oder]

/-- § 58 Abs 2: Legt die Landesstellenpräsidentin den Antrag nicht binnen drei Monaten vor, kann er beim Kuratorium unmittelbar
    gestellt werden. `tag` ist der Tag der unmittelbaren Stellung, `vorgelegtAm` der Tag der Vorlage. Rechtzeitige Vorlage oder
    Stellung innerhalb der drei Monate: `nein`; nach der Frist, solange nicht vorgelegt ist, `ja`; nach einer verspäteten Vorlage
    `offen` (der Text sagt nicht, ob das Recht erlischt).
@key 20007942/p58/abs2 -/
def unmittelbarBeimKuratorium (einbringung : Datum) (vorgelegtAm : Option Datum) (tag : Datum) : Wertung :=
  match vorgelegtAm with
  | some v => (match monatsfrist einbringung v 3 with
      | .ja => .nein
      | w => match monatsfrist einbringung tag 3 with
        | .ja => .nein
        | .nein => if w = .nein ∧ Datum.lt tag v then .ja else .offen
        | .offen => .offen)
  | none => match monatsfrist einbringung tag 3 with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- § 59 Abs 2: Beginnt oder endet die Fondsmitgliedschaft im Jahr, ist der ganze Jahresbeitrag (Cent) zu entrichten.
@key 20007942/p59/abs2
@nicht-modelliert 20007942/p59/abs1: Festsetzung des Beitrags durch die Delegiertenversammlung. -/
def notstandsbeitrag (jahresbeitrag : Nat) (mitgliedImJahr : Bool) : Nat := if mitgliedImJahr then jahresbeitrag else 0

/-! ## Beispiele -/

example : beitragsbefreit true true false = true := by decide
example : beitragsbefreit true false true = true := by decide
example : beitragsbefreit false true true = false := by decide
example : beitragsbefreit true false false = false := by decide
example : verzugszinsenZulaessig 100 1000 = true := by decide
example : verzugszinsenZulaessig 101 1000 = false := by decide
example : auszahlung 100000 30000 false .offen = some 70000 := by decide
example : auszahlung 100000 130000 false .offen = some 0 := by decide
example : auszahlung 100000 30000 true .ja = some 70000 := by decide
example : auszahlung 100000 30000 true .offen = none := by decide
/-- Beispiel zum Rechtsprechungssatz. -/
example : auszahlung 100000 30000 true .nein = some 100000 := aufrechnung_insolvenz_nein 100000 30000

/-- Beispiel (§ 45 Abs 7): Umstände am 10. März 2027, Antrag bis 10. September 2027 (Freitag): Leistung ab 1. April 2027. -/
example : leistungsbeginn ⟨2027, 3, 10⟩ ⟨2027, 9, 10⟩ = some ⟨2027, 4, 1⟩ := by decide +kernel
example : leistungsbeginn ⟨2027, 3, 10⟩ ⟨2027, 9, 11⟩ = some ⟨2027, 10, 1⟩ := by decide +kernel
/-- Beispiel: Umstände am Monatsersten: erst der folgende Monatserste. -/
example : leistungsbeginn ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 4, 1⟩ := by decide +kernel
/-- Beispiel: Sechs Monate nach dem 13. März 2027 ist Montag, 13. September; nach dem 11. März der Samstag, 11. September, und
    am Montag danach ist es offen. -/
example : leistungsbeginn ⟨2027, 3, 11⟩ ⟨2027, 9, 13⟩ = none := by decide +kernel
example : leistungsbeginn ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = none := by decide +kernel
example : monatsersterNach ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ := by decide +kernel

example : ausschluss true true false false .ja = .ja := by decide
example : ausschluss true true false false .offen = .offen := by decide
example : ausschluss false true false false .ja = .nein := by decide
example : ausschluss true false false false .ja = .nein := by decide
example : ausschluss true true true false .ja = .nein := by decide
example : ausschluss true true true true .ja = .offen := by decide
example : ausschluss true true true true .nein = .nein := by decide
example : notstandsantragNachAustritt ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : notstandsantragNachAustritt ⟨2027, 3, 1⟩ ⟨2027, 12, 31⟩ = .offen := by decide +kernel
example : notstandsantragNachAustritt ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ = .nein := by decide +kernel
example : anspruchEhemaliger true false = true := by decide
example : anspruchEhemaliger true true = false := by decide
example : sterbekassenAbrechnung 30 = 3600 := by decide
example : sterbekassenAbrechnung 20 = -2400 := by decide
example : beitragNachEnde ⟨2027, 3, 1⟩ ⟨2027, 12, 1⟩ false = true := by decide +kernel
example : beitragNachEnde ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ false = false := by decide +kernel
example : beitragNachEnde ⟨2027, 3, 1⟩ ⟨2027, 12, 1⟩ true = false := by decide +kernel
example : beitragsrueckforderung ⟨2012, 8, 14⟩ ⟨2012, 9, 1⟩ = .offen := by decide +kernel

example : beitragsrueckforderung ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : beitragsrueckforderung ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel
/-- Beispiel (Frühjahr 2020): Bekannt am 1. März 2019, die Frist endete am 1. März 2021 (Montag); am 2. März 2021 bleibt es
    wegen der COVID-19-Regeln `offen`. -/
example : beitragsrueckforderung ⟨2019, 3, 1⟩ ⟨2021, 3, 2⟩ = .offen := by decide +kernel
example : beitragsrueckforderung ⟨2019, 3, 1⟩ ⟨2022, 6, 1⟩ = .nein := by decide +kernel

/-- Beispiel: 28. Februar 2027 ist ein Sonntag: am 1. März offen, am 2. März nein. -/
example : beitragsrueckforderung ⟨2025, 2, 28⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel
example : beitragsrueckforderung ⟨2025, 2, 28⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel
example : leistungDurchsetzbar ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ .nein .nein = .ja := by decide +kernel
example : leistungDurchsetzbar ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ .nein .nein = .nein := by decide +kernel
example : leistungDurchsetzbar ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ .ja .nein = .offen := by decide +kernel
example : leistungDurchsetzbar ⟨2025, 2, 28⟩ ⟨2027, 3, 1⟩ .nein .nein = .offen := by decide +kernel
example : leistungDurchsetzbar ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ .nein .offen = .offen := by decide +kernel
example : leistungsrueckforderung ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : leistungsrueckforderung ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel
example : nachAustritt ⟨2027, 5, 31⟩ ⟨2027, 5, 31⟩ = .ja := by decide +kernel
example : nachAustritt ⟨2027, 5, 31⟩ ⟨2027, 6, 1⟩ = .offen := by decide +kernel
example : nachAustritt ⟨2027, 5, 31⟩ ⟨2028, 1, 1⟩ = .nein := by decide +kernel

/-- Muster: freiberufliche Tierärztin, ordentliches Mitglied. -/
def musterFondsperson : Fondsperson :=
  { ordentlich := true, nurDienstnehmerAussen := false, oeffentlichesDienstverhaeltnis := false, ruhegenuss := false,
    gleichwertigesVersorgungswerk := false }
example : versorgungspflicht musterFondsperson = true := by decide
example : versorgungspflicht { musterFondsperson with ordentlich := false } = false := by decide
example : versorgungspflicht { musterFondsperson with nurDienstnehmerAussen := true } = false := by decide
example : versorgungspflicht { musterFondsperson with oeffentlichesDienstverhaeltnis := true } = false := by decide
example : versorgungspflicht { musterFondsperson with ruhegenuss := true } = false := by decide
example : versorgungspflicht { musterFondsperson with gleichwertigesVersorgungswerk := true } = false := by decide
example : befreiungVersorgung true true 99999 100000 = true := by decide
example : befreiungVersorgung true true 100000 100000 = false := by decide
example : befreiungVersorgung false true 1 100000 = false := by decide
example : befreiungVersorgung true false 1 100000 = false := by decide
example : fruehesterEintritt ⟨1990, 3, 15⟩ true = some ⟨2025, 4, 1⟩ := by decide +kernel
example : fruehesterEintritt ⟨1990, 3, 1⟩ true = none := by decide +kernel
example : fruehesterEintritt ⟨1990, 3, 15⟩ false = none := by decide +kernel
example : nachzahlungZulaessig ⟨1970, 5, 20⟩ ⟨2025, 5, 19⟩ = .ja := by decide +kernel
example : nachzahlungZulaessig ⟨1970, 5, 20⟩ ⟨2025, 5, 20⟩ = .offen := by decide +kernel
example : nachzahlungZulaessig ⟨1970, 5, 20⟩ ⟨2025, 5, 21⟩ = .nein := by decide +kernel
example : nachzahlung [] = some 0 := by decide
example : nachzahlung [1] = none := by decide
example : mindestmonateZulaessig 360 = true := by decide
example : mindestmonateZulaessig 359 = false := by decide
example : mindestmonateZulaessig 420 = true := by decide
example : mindestmonateZulaessig 421 = false := by decide

example : tabellenAlter ⟨1963, 12, 31⟩ = some 60 := by decide +kernel
example : tabellenAlter ⟨1964, 1, 1⟩ = some 61 := by decide +kernel
example : tabellenAlter ⟨1965, 6, 1⟩ = some 62 := by decide +kernel
example : tabellenAlter ⟨1966, 6, 1⟩ = some 63 := by decide +kernel
example : tabellenAlter ⟨1967, 12, 31⟩ = some 64 := by decide +kernel
example : tabellenAlter ⟨1968, 1, 1⟩ = none := by decide +kernel
/-- Beispiel: Mann, geboren am 1. Jänner 1961, ab 1. Jänner 2026 Anspruch. -/
example : altersanspruch ⟨2025, 12, 31⟩ false ⟨1961, 1, 1⟩ true = some false := by decide +kernel
example : altersanspruch ⟨2026, 1, 1⟩ false ⟨1961, 1, 1⟩ true = some true := by decide +kernel
/-- Beispiel: Frau, geboren am 31. Dezember 1963, mit 60; geboren am 1. Jänner 1964, mit 61. -/
example : altersanspruch ⟨2023, 12, 31⟩ true ⟨1963, 12, 31⟩ false = some true := by decide +kernel
example : altersanspruch ⟨2025, 1, 1⟩ true ⟨1964, 1, 1⟩ false = some true := by decide +kernel
example : altersanspruch ⟨2024, 12, 31⟩ true ⟨1964, 1, 1⟩ false = some false := by decide +kernel
example : altersanspruch ⟨2031, 12, 31⟩ true ⟨1967, 12, 31⟩ false = some true := by decide +kernel
example : altersanspruch ⟨2032, 12, 31⟩ true ⟨1968, 1, 1⟩ false = some false := by decide +kernel
example : altersanspruch ⟨2033, 1, 1⟩ true ⟨1968, 1, 1⟩ false = some true := by decide +kernel
/-- Beispiel (alte Fassung): Vor dem 1. Juni 2021 brauchte ein berufsausübender Mann 68 Jahre, seit der Kundmachung 65. -/
example : regelalter ⟨2021, 5, 31⟩ false ⟨1955, 1, 1⟩ true = some 68 := by decide +kernel
example : regelalter ⟨2021, 6, 1⟩ false ⟨1955, 1, 1⟩ true = none := by decide +kernel
example : regelalter ⟨2021, 8, 26⟩ false ⟨1955, 1, 1⟩ true = none := by decide +kernel
example : regelalter ⟨2021, 8, 27⟩ false ⟨1955, 1, 1⟩ true = some 65 := by decide +kernel
example : regelalter ⟨2021, 6, 1⟩ false ⟨1955, 1, 1⟩ false = some 65 := by decide +kernel
/-- Beispiel (Rückwirkung): am 1. Juli 2021 mit 66 offen, mit 64 kein Anspruch, mit 68 Anspruch; ab dem 27. August mit 66 Anspruch. -/
example : altersanspruch ⟨2021, 7, 1⟩ false ⟨1955, 1, 1⟩ true = none := by decide +kernel
example : altersanspruch ⟨2021, 7, 1⟩ false ⟨1957, 1, 1⟩ true = some false := by decide +kernel
example : altersanspruch ⟨2021, 7, 1⟩ false ⟨1953, 7, 1⟩ true = some true := by decide +kernel
example : altersanspruch ⟨2021, 8, 27⟩ false ⟨1955, 1, 1⟩ true = some true := by decide +kernel
example : altersanspruch ⟨2021, 7, 1⟩ true ⟨1960, 1, 1⟩ true = none := by decide +kernel
example : altersanspruch ⟨2021, 7, 1⟩ true ⟨1962, 1, 1⟩ true = some false := by decide +kernel
example : regelalter ⟨2021, 5, 31⟩ false ⟨1955, 1, 1⟩ false = some 65 := by decide +kernel
example : regelalter ⟨2020, 1, 1⟩ true ⟨1955, 1, 1⟩ true = none := by decide +kernel
example : regelalter ⟨2012, 8, 14⟩ false ⟨1945, 1, 1⟩ false = none := by decide +kernel
example : vorzeitigBerechtigt ⟨2027, 1, 1⟩ false ⟨1967, 1, 1⟩ true (some ⟨2027, 1, 1⟩) 200 false = some true := by decide +kernel
example : vorzeitigBerechtigt ⟨2026, 12, 31⟩ false ⟨1967, 1, 1⟩ true (some ⟨2027, 1, 1⟩) 200 false = some false := by decide +kernel
example : vorzeitigBerechtigt ⟨2027, 1, 1⟩ false ⟨1967, 1, 1⟩ true none 200 false = some false := by decide +kernel
/-- Beispiel (§ 50 Abs 3 Satz 3): auch nach dem 65. Geburtstag bleibt es die vorzeitige Unterstützung. -/
example : vorzeitigBerechtigt ⟨2032, 1, 1⟩ false ⟨1967, 1, 1⟩ true (some ⟨2027, 1, 1⟩) 200 false = some true := by decide +kernel
example : vorzeitigBerechtigt ⟨2033, 1, 1⟩ false ⟨1967, 1, 1⟩ true (some ⟨2032, 1, 1⟩) 200 false = some false := by decide +kernel
example : vorzeitigBerechtigt ⟨2023, 1, 1⟩ true ⟨1968, 1, 1⟩ true (some ⟨2023, 1, 1⟩) 200 false = some true := by decide +kernel
example : vorzeitigBerechtigt ⟨2027, 1, 1⟩ false ⟨1967, 1, 1⟩ true (some ⟨2026, 1, 1⟩) 200 false = none := by decide +kernel
example : vorzeitigBerechtigt ⟨2027, 1, 1⟩ false ⟨1967, 1, 1⟩ true (some ⟨2027, 1, 1⟩) 12 false = some false := by decide +kernel
example : vorzeitigBerechtigt ⟨2027, 1, 1⟩ false ⟨1967, 1, 1⟩ true (some ⟨2027, 1, 1⟩) 12 true = none := by decide +kernel
example : vorzeitigBetrag 100000 = some 50000 := by decide
example : vorzeitigBetrag 100001 = none := by decide
example : grundleistungJahr = 742000 := by decide

/-- Beispiel: 530 Euro, 200 von 360 Monaten: 294,44… Euro, aufgerundet 295 Euro. -/
example : anteilig 53000 200 360 = 29500 := by decide
example : anteilig 53000 180 360 = 26500 := by decide
example : altersleistung 53000 12 360 false = some .kein := by decide
example : altersleistung 53000 13 360 false = some (.anteiligOderAbfindung 2000) := by decide
example : altersleistung 53000 119 360 false = some (.anteiligOderAbfindung 17600) := by decide
example : altersleistung 53000 120 360 false = some (.anteilig 17700) := by decide
example : altersleistung 53000 360 360 false = some (.voll 53000) := by decide
example : altersleistung 53000 500 420 false = some (.voll 53000) := by decide
example : altersleistung 53000 100 359 false = none := by decide
example : altersleistung 53000 200 360 true = some (.voll 53000) := by decide
example : altersleistung 53000 0 360 true = none := by decide
example : 53000 * 200 ≤ anteilig 53000 200 360 * 360 ∧ anteilig 53000 200 360 * 360 < 53000 * 200 + 100 * 360 :=
  anteilig_aufgerundet 53000 200 360 (by decide)
example : anteilig 53000 100 360 ≤ anteilig 53000 200 360 := taekg_anteilig_mono 53000 100 200 360 (by decide)

example : dauerndeUnfaehigkeit 12 true .ja ⟨1960, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein := by decide +kernel
example : dauerndeUnfaehigkeit 13 true .nein ⟨1990, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja := by decide +kernel
example : dauerndeUnfaehigkeit 13 false .ja ⟨1966, 1, 1⟩ ⟨2026, 1, 2⟩ = .ja := by decide +kernel
example : dauerndeUnfaehigkeit 13 false .ja ⟨1966, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen := by decide +kernel
example : dauerndeUnfaehigkeit 13 false .nein ⟨1960, 1, 1⟩ ⟨2027, 1, 1⟩ = .offen := by decide +kernel
example : kinderzulagenZulaessig 500 1000 = true := by decide
example : kinderzulagenZulaessig 501 1000 = false := by decide
example : beruecksichtigteTage 29 0 false = 0 := by decide
example : beruecksichtigteTage 30 0 false = 30 := by decide
example : beruecksichtigteTage 28 0 true = 28 := by decide
example : beruecksichtigteTage 27 0 true = 0 := by decide
example : beruecksichtigteTage 60 330 false = 30 := by decide
example : beruecksichtigteTage 60 360 false = 0 := by decide
example : beruecksichtigteTage 60 336 true = 0 := by decide
example : voruebergehendDemGrunde true 13 = true := by decide
example : voruebergehendDemGrunde true 12 = false := by decide
example : voruebergehendDemGrunde false 20 = false := by decide
example : neuerAnspruchMoeglich true 11 = false := by decide
example : neuerAnspruchMoeglich true 12 = true := by decide
example : neuerAnspruchMoeglich false 0 = true := by decide
example : entbindungsfenster ⟨2027, 5, 10⟩ ⟨2027, 3, 10⟩ = .ja := by decide +kernel
example : entbindungsfenster ⟨2027, 5, 10⟩ ⟨2027, 3, 9⟩ = .nein := by decide +kernel
example : entbindungsfenster ⟨2027, 5, 10⟩ ⟨2027, 7, 10⟩ = .ja := by decide +kernel
example : entbindungsfenster ⟨2027, 5, 10⟩ ⟨2027, 7, 11⟩ = .nein := by decide +kernel

example : witwenberechtigt ⟨1960, 4, 1⟩ ⟨2025, 3, 31⟩ false = .ja := by decide +kernel
example : witwenberechtigt ⟨1960, 4, 1⟩ ⟨2025, 4, 1⟩ false = .offen := by decide +kernel
example : witwenberechtigt ⟨1960, 4, 1⟩ ⟨2025, 4, 2⟩ false = .nein := by decide +kernel
example : witwenberechtigt ⟨1960, 4, 1⟩ ⟨2000, 1, 1⟩ true = .nein := by decide +kernel
example : waise true false false = .ja := by decide
example : waise true true true = .nein := by decide
example : waise false false true = .offen := by decide
example : waise false false false = .nein := by decide
example : witwePlusHalbwaisen 2 2 true .nein = some 90 := by decide
example : witwePlusHalbwaisen 3 3 true .nein = some 100 := by decide
example : witwePlusHalbwaisen 3 3 false .nein = some 105 := by decide
example : witwePlusHalbwaisen 4 4 true .nein = some 100 := by decide
example : witwePlusHalbwaisen 4 4 true .ja = none := by decide
example : witwePlusHalbwaisen 4 3 true .ja = some 100 := by decide
example : witwePlusHalbwaisen 4 4 true .offen = none := by decide
example : waisenProzent true = 30 := by decide
example : waisenProzent false = 15 := by decide

example : sterbekassenpflicht true false false = true := by decide
example : sterbekassenpflicht true true false = false := by decide
example : sterbekassenpflicht true false true = false := by decide
example : sterbekassenpflicht false false false = false := by decide
example : sterbegeld none = some 1100000 := by decide
example : sterbegeld (some 1200000) = some 1200000 := by decide
example : sterbegeld (some 1099999) = none := by decide
example : empfaenger true true true true true true true = .bezeichnet := by decide
example : empfaenger false true true false false false true = .ehegatteOderPartner := by decide
example : empfaenger false false true true false false false = .leiblicheKinder := by decide
example : empfaenger false false false true true false false = .wahlkinder := by decide
example : empfaenger false false false false true true false = .enkel := by decide
example : empfaenger false false false false false true true = .eltern := by decide
example : empfaenger false false false false false false true = .bestatter := by decide
example : empfaenger false false false false false false false = .sterbekasse := by decide
example : bestattungsersatz 400000 1100000 = some 400000 := by decide
example : bestattungsersatz 700000 1100000 = some 550000 := by decide
example : bestattungsersatz 700000 1100001 = none := by decide
example : entbindungsfenster ⟨2027, 4, 29⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel
example : halbjahresbeitrag 5 = 3000 := by decide
example : nachzahlungSterbekasse ⟨1990, 5, 20⟩ ⟨2025, 5, 21⟩ = .ja := by decide +kernel
example : nachzahlungSterbekasse ⟨1990, 5, 20⟩ ⟨2025, 5, 19⟩ = .nein := by decide +kernel
example : nachzahlungSterbekasse ⟨1990, 5, 20⟩ ⟨2025, 5, 20⟩ = .offen := by decide +kernel

example : notstand true .ja .nein = .kannGewaehrtWerden := by decide
example : notstand true .nein .nein = .nichtVorgesehen := by decide
example : notstand true .offen .nein = .offen := by decide
example : notstand false .ja .ja = .nichtVorgesehen := by decide
/-- Beispiel zum Rechtsprechungssatz: feststehende unverschuldete Notlage, kein Anspruch. -/
example : notstand true .ja .offen = .kannGewaehrtWerden := notstand_nie_anspruch _ _ (Or.inl rfl)
example : unmittelbarBeimKuratorium ⟨2027, 3, 1⟩ none ⟨2027, 6, 1⟩ = .nein := by decide +kernel
example : unmittelbarBeimKuratorium ⟨2027, 3, 1⟩ none ⟨2027, 6, 2⟩ = .ja := by decide +kernel
example : unmittelbarBeimKuratorium ⟨2027, 3, 1⟩ (some ⟨2027, 5, 31⟩) ⟨2027, 6, 2⟩ = .nein := by decide +kernel
example : unmittelbarBeimKuratorium ⟨2027, 3, 1⟩ (some ⟨2027, 7, 1⟩) ⟨2027, 7, 2⟩ = .offen := by decide +kernel
example : unmittelbarBeimKuratorium ⟨2027, 3, 1⟩ (some ⟨2027, 7, 1⟩) ⟨2027, 4, 1⟩ = .nein := by decide +kernel
example : unmittelbarBeimKuratorium ⟨2027, 3, 1⟩ (some ⟨2027, 7, 1⟩) ⟨2027, 6, 15⟩ = .ja := by decide +kernel
example : notstandsbeitrag 12000 true = 12000 := by decide
example : notstandsbeitrag 12000 false = 0 := by decide

end AustrianLawLean.TAeKG.Fonds
