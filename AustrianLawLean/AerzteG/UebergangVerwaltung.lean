import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AerzteG.Disziplinarverhandlung
import AustrianLawLean.AerzteG.Zusammenarbeit

/-!
# Ärztegesetz 1998: Alte Gruppenpraxen, Ausfertigungen der Kammern, Disziplinarkommissionen (§§ 230, 253)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 230 (`NOR40120389`), § 253 (`NOR40258986`).

Zitate:
* **§ 230 Abs 3** (Auszug): „bleiben von §§ 52b Abs. 1 bis 3 sowie 52c in der Fassung des Bundesgesetzes BGBl. I Nr. 61/2010 auch
  bei einem Wechsel der Rechtsform, der dem zuständigen Landeshauptmann anzuzeigen ist, unberührt.“
* **§ 230 Abs 7 Satz 1** (Auszug): „bedürfen weder einer Unterschrift noch einer Beglaubigung und gelten, wenn sie weder eine
  Unterschrift noch eine Beglaubigung aufweisen als durch das Organ genehmigt, von dem die Ausfertigung stammt.“
* **§ 253 Abs 1 Satz 2:** „Bereits vor dem 1. Jänner 2024 anhängige Disziplinarverfahren sind durch die nach diesem Zeitpunkt
  zusammengesetzten Disziplinarkommissionen fortzuführen.“

## Rechtsprechung

RIS am 2. Jänner 2027 (Rechtssätze, Normsuche „ÄrzteG §N“ und „ÄrzteG 1998 §N“). § 253: Justiz, VwGH und VfGH kein Treffer.
§ 230: Justiz und VfGH kein Treffer, VwGH drei Treffer, alle gelesen und zu Abs 7:

* **VwGH 2008/11/0054** (2011-02-23, `ECLI:AT:VWGH:2011:2008110054.X01`): § 230 Abs 7 betrifft nur die externe Erledigung
  („Ausfertigungen“); für die interne Erledigung gilt weiter § 18 Abs 3 AVG. Rechtswirksam ist ein Bescheid nur mit Genehmigung.
* **VwGH 2012/11/0082** (2015-04-27, `ECLI:AT:VWGH:2015:2012110082.X01`): Ohne Genehmigung in den Akten, auch nicht elektronisch,
  ist eine Vorschreibung zum Wohlfahrtsfonds mit bloß gedrucktem „e.h.“ kein Bescheid.
* **VwGH 2012/11/0082** (2015-04-27, `ECLI:AT:VWGH:2015:2012110082.X02`): Die Vorschreibung ist Bescheid des
  Verwaltungsausschusses; die Genehmigung kann die Satzung nicht Dritten übertragen.

Die Entscheidungen ergingen zu Fassungen vor den heutigen §§ 113 und 230; § 230 Abs 7 ist seither nicht geändert.

## Spannungen

### Erstbestellung erst bis zum Ende der Funktionsperiode 2027

**Art:** Wortlaut. **Wortlaut:** § 253 Abs 1 hebt die Bestellung der Vorsitzenden für 2022 bis 2027 mit dem 1. Jänner 2024 auf;
Abs 2 lässt die erstmalige neue Bestellung „bis zum Ende der Funktionsperiode 2027“ zu, sodass der Vorsitz bis dahin unbesetzt
bleiben dürfte. **Modell:** Wann die Funktionsperiode 2027 endet, sagt die Stelle nicht; die Bestellung wird nicht gerechnet.

## Annahmen

* § 230 Abs 7: Dass das Organ die Erledigung intern genehmigt hat (§ 18 Abs 3 AVG), ist Eingabe; ohne sie ist sie nach der
  Rechtsprechung kein Bescheid.
* § 230 Abs 4: Der Tag des Inkrafttretens des BGBl. I Nr. 61/2010 ist Eingabe. Das Fristende an einem freien Tag wird nach beiden
  Lesarten gerechnet.

## Nicht modelliert

* `@nicht-modelliert 10011138/p230/abs4/satz2: Verweis auf die Melde- und Auskunftspflichten der Versicherer (`Haftpflicht`); keine Folge für Arzt oder Patienten`
* `@nicht-modelliert 10011138/p230/abs5: Funktionsdauer eines Beirats bei seinem ersten Zusammentreten, erledigt`
* `@nicht-modelliert 10011138/p230/abs8: Evaluierung der Haftpflicht bis 2012 und Datenlieferung, erledigt`
* `@nicht-modelliert 10011138/p253/abs2: Pflicht zur Erstbestellung bis zu einem Ende der Funktionsperiode, dessen Tag die Stelle nicht nennt; siehe Spannungen`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 230, 253 ÄrzteG (alte Gruppenpraxen, Haftpflichtnachweis, Ausfertigung ohne Unterschrift, Disziplinarkommissionen), VwGH 2008/11/0054, 2012/11/0082 | `aerzteg_ausfertigung_ohne_unterschrift`, `aerzteg_alte_gruppenpraxis_bleibt`, `aerzteg_kommissionen_2024`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.UebergangVerwaltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Gruppenpraxen (§ 230 Abs 1 bis 3) -/

/-- @key 10011138/p230/abs1, 10011138/p230/abs2
    § 230 Abs 1 und 2: Ist ein Antrag auf Zulassung einer Gruppenpraxis nach diesen Absätzen zurückzuweisen? Ja ohne nach
    Inkrafttreten des BGBl. I Nr. 61/2010 geschlossenen Gesamtvertrag mit der Gebietskrankenkasse, außer es liegt deren
    wechselseitige schriftliche Zusage über einen Sonder-Einzelvertrag vor (Abs 2). Beide Absätze nennen nur Verfahren nach
    § 52c in der Fassung BGBl. I Nr. 61/2010; ob sie für Anträge nach der heutigen Fassung gelten, ist offen. -/
def zulassungsantragZurueckzuweisen (nachFassung61aus2010 gesamtvertragNachInkrafttreten zusageSonderEinzelvertrag : Bool) :
    Wertung :=
  if !nachFassung61aus2010 then .offen
  else .ofBool (!gesamtvertragNachInkrafttreten && !zusageSonderEinzelvertrag)

/-- @key 10011138/p230/abs3
    § 230 Abs 3: Entfällt für eine beim Inkrafttreten des BGBl. I Nr. 61/2010 eingetragene Gruppenpraxis die Zulassung nach §§ 52b,
    52c? Rechnet `Zusammenarbeit.zulassungsweg`. `.offen` heißt: Die Stelle betrifft die Praxis nicht. -/
def zulassungNachAltbestandEntfaellt (eingetragenBeiInkrafttreten : Bool) : Wertung :=
  if eingetragenBeiInkrafttreten then
    .ofBool (Zusammenarbeit.zulassungsweg eingetragenBeiInkrafttreten false false false false == .altbestand)
  else .offen

/-- @key 10011138/p230/abs3
    § 230 Abs 3: Ist der Wechsel der Rechtsform dem Landeshauptmann anzuzeigen? Für eine Praxis im Bestandsschutz ja. -/
def rechtsformwechselAnzeigen (eingetragenBeiInkrafttreten rechtsformwechsel : Bool) : Wertung :=
  if !eingetragenBeiInkrafttreten then .offen else .ofBool rechtsformwechsel

/-! ## Haftpflicht, Wirtschaftskammer, Ausfertigungen (§ 230 Abs 4, 6, 7) -/

/-- @key 10011138/p230/abs4/satz1
    § 230 Abs 4: Wurde der Nachweis der Berufshaftpflicht binnen einem Jahr ab dem Inkrafttreten des BGBl. I Nr. 61/2010 erbracht?
    Für Ärzte und Gruppenpraxen, die dann schon eingetragen waren. -/
def haftpflichtNachweisRechtzeitig (eingetragenBeiInkrafttreten : Bool) (inkrafttreten nachweis : Datum) : Wertung :=
  if !eingetragenBeiInkrafttreten || Datum.lt nachweis inkrafttreten then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate inkrafttreten 12) nachweis

/-- @key 10011138/p230/abs6
    § 230 Abs 6: § 2 des Wirtschaftskammergesetzes 1998 (Mitgliedschaft) ist für den Geltungsbereich des Ärztegesetzes nicht
    anzuwenden. Außerhalb sagt die Stelle nichts. -/
def wkgPar2Anwendbar (imGeltungsbereichAerzteG : Bool) : Wertung :=
  if imGeltungsbereichAerzteG then .nein else .offen

/-- @key 10011138/p230/abs7/satz1, 10011138/p230/abs7/satz2
    § 230 Abs 7: Ist die Ausfertigung eines Organs der Österreichischen Ärztekammer oder einer Ärztekammer ohne Unterschrift und
    Beglaubigung eine wirksame Erledigung? Satz 2 (auch für früher hergestellte) braucht keinen Tag. Ohne interne Genehmigung
    ist sie kein Bescheid (VwGH 2008/11/0054, 2012/11/0082). Für andere Stellen und andere Ausfertigungen sagt die Stelle nichts. -/
def ausfertigungOhneUnterschriftWirksam (organDerKammer automationsunterstuetzt internGenehmigt : Bool) : Wertung :=
  if organDerKammer && automationsunterstuetzt then .ofBool internGenehmigt else .offen

/-! ## Disziplinarkommissionen (§ 253 Abs 1) -/

/-- @key 10011138/p253/abs1/satz1
    § 253 Abs 1: Ist die Bestellung der Vorsitzenden und Stellvertreter für die Funktionsperiode 2022 bis 2027 aufgehoben? -/
def bestellung2022Aufgehoben (tag : Datum) : Bool := Datum.le ⟨2024, 1, 1⟩ tag

/-- @key 10011138/p253/abs1/satz2
    § 253 Abs 1: Führt die nach dem 1. Jänner 2024 zusammengesetzte Kommission das Verfahren fort? Für Verfahren, die vorher
    anhängig waren. Für spätere sagt die Stelle nichts. -/
def neueKommissionFuehrtFort (anhaengigSeit : Datum) : Wertung :=
  if Datum.lt anhaengigSeit ⟨2024, 1, 1⟩ then .ja else .offen

/-- @key 10011138/p253/abs1/satz3
    § 253 Abs 1: „§ 160 Abs. 2 bleibt hiervon unberührt.“ Auch die neu zusammengesetzte Kommission darf nur verwerten, was in der
    Verhandlung vorgekommen ist. -/
def verwertbarNachFortfuehrung (f : Disziplinarverhandlung.Fundort) : Bool := Disziplinarverhandlung.verwertbar f

/-! ## Sätze -/

/-- Keine Unterschrift nötig, aber die interne Genehmigung schon. -/
theorem aerzteg_ausfertigung_ohne_unterschrift :
    ausfertigungOhneUnterschriftWirksam true true true = .ja ∧
    ausfertigungOhneUnterschriftWirksam true true false = .nein ∧
    ausfertigungOhneUnterschriftWirksam false true true = .offen ∧
    ausfertigungOhneUnterschriftWirksam false true false = .offen ∧
    ausfertigungOhneUnterschriftWirksam true false true = .offen := by
  decide

/-- Alte Gruppenpraxen brauchen die Zulassung nicht, müssen aber einen Rechtsformwechsel anzeigen. -/
theorem aerzteg_alte_gruppenpraxis_bleibt :
    zulassungNachAltbestandEntfaellt true = .ja ∧ zulassungNachAltbestandEntfaellt false = .offen ∧
    rechtsformwechselAnzeigen true true = .ja ∧ rechtsformwechselAnzeigen true false = .nein ∧
    rechtsformwechselAnzeigen false true = .offen ∧
    zulassungsantragZurueckzuweisen true false false = .ja ∧ zulassungsantragZurueckzuweisen true true false = .nein ∧
    zulassungsantragZurueckzuweisen true false true = .nein ∧ zulassungsantragZurueckzuweisen false false false = .offen := by
  decide

/-- Vor 2024 anhängige Verfahren führt die neue Kommission fort. -/
theorem aerzteg_kommissionen_2024 :
    bestellung2022Aufgehoben ⟨2023, 12, 31⟩ = false ∧ bestellung2022Aufgehoben ⟨2024, 1, 1⟩ = true ∧
    neueKommissionFuehrtFort ⟨2023, 12, 31⟩ = .ja ∧ neueKommissionFuehrtFort ⟨2024, 1, 1⟩ = .offen ∧
    verwertbarNachFortfuehrung .verhandlung = true ∧ verwertbarNachFortfuehrung .nurImAkt = false := by
  decide

example :
    haftpflichtNachweisRechtzeitig true ⟨2010, 8, 19⟩ ⟨2011, 8, 19⟩ = .ja ∧
    haftpflichtNachweisRechtzeitig true ⟨2010, 8, 19⟩ ⟨2011, 8, 22⟩ = .nein ∧
    haftpflichtNachweisRechtzeitig true ⟨2010, 8, 20⟩ ⟨2011, 8, 22⟩ = .offen ∧
    haftpflichtNachweisRechtzeitig true ⟨2010, 8, 19⟩ ⟨2010, 8, 19⟩ = .ja ∧
    haftpflichtNachweisRechtzeitig true ⟨2010, 8, 19⟩ ⟨2010, 8, 18⟩ = .offen ∧
    haftpflichtNachweisRechtzeitig false ⟨2010, 8, 19⟩ ⟨2010, 9, 1⟩ = .offen ∧
    wkgPar2Anwendbar true = .nein ∧ wkgPar2Anwendbar false = .offen := by
  decide

end AustrianLawLean.AerzteG.UebergangVerwaltung
