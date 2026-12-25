import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.KtnAGO.Gemeinderat
import AustrianLawLean.AVG.Angehoerige

/-!
# Kärntner Allgemeine Gemeindeordnung: Einberufung auf Verlangen, Dringlichkeit, Befangenheit und Niederschrift

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Allgemeine Gemeindeordnung - K-AGO, Gesetzesnummer 10000276, Fassung vom 25. Dezember 2026, CC BY 4.0.
Fassung: § 35 (`LKT40017179`), § 40 (`LKT40017181`), § 42 (`LKT12005000`), § 45 (`LKT40017183`).

Zitate (wörtlich, Auszüge):

* **§ 35 Abs 1:** „Der Bürgermeister ist verpflichtet, eine Sitzung innerhalb einer Woche einzuberufen, wenn ein Mitglied des
  Gemeindevorstandes oder wenigstens ein Viertel der Mitglieder des Gemeinderates dies unter Vorschlag der Tagesordnung
  verlangen. Die Sitzung ist innerhalb von drei Wochen anzuberaumen.“
* **§ 40 Abs 6:** „Abs. 1 bis 5 gelten nicht für Wahlen, für Beschlüsse des Gemeinderates gemäß § 66 Abs. 1 letzter Satz sowie
  für die Abberufung von Mitgliedern des Gemeindevorstandes und der Ausschüsse.“
* **§ 42 Abs 2:** „Zur Annahme der Dringlichkeit ist die Zustimmung von mindestens zwei Dritteln der in beschlußfähiger Anzahl
  Anwesenden erforderlich.“
* **§ 42 Abs 4:** „Betrifft ein als Dringlichkeitsantrag bezeichneter Antrag die Auflösung des Gemeinderates, die Erlassung
  einer Verordnung, die Geschäftsordnung oder einen Beschluß, der eine finanzielle Belastung der Gemeinde mit sich bringen
  würde, so ist er ohne Abstimmung über die Frage der Dringlichkeit vom Vorsitzenden dem Gemeindevorstand oder einem Ausschuß
  zur Vorberatung zuzuweisen.“
* **§ 45 Abs 4:** „Spätestens ist die Niederschrift binnen zwei Monaten, gegebenenfalls spätestens eine Woche vor der nächsten
  Gemeinderatssitzung, zu übermitteln.“
* **§ 45 Abs 5:** „Jedes Mitglied des Gemeinderates hat das Recht, Richtigstellungen der Niederschrift spätestens in der ihrer
  Fertigstellung folgenden Sitzung des Gemeinderates zu verlangen.“

## Geltungsbeginn

Modelliert ist je Paragraph die heute geltende Fassung: §§ 35, 40 und 45 ab 1. Jänner 2023 (frühere Fassungen `LKT40012592`,
`LKT40007448`, `LKT40010157`: unter anderem Befangenheit ohne die vertretene schutzberechtigte Person und ohne Abs 6, andere
Frist für die Niederschrift), § 42 ab 6. Oktober 1998. Jede Funktion nimmt den Stichtag und antwortet für einen früheren Tag mit
`none`.

## Rechtsprechung

Abfrage „AGO Krnt 1998 §40“ (VwGH, 25. Dezember 2026): 0 Rechtssätze. Zu den übrigen Paragraphen nicht gesondert gesucht.

## Befunde

* Ein Dringlichkeitsantrag mit finanzieller Belastung wird ohne Abstimmung dem Vorstand oder einem Ausschuss zugewiesen, auch
  wenn alle Anwesenden die Dringlichkeit wollten (`finanzantrag_nie_dringlich`).

## Lesarten

* „innerhalb einer Woche“ und „innerhalb von drei Wochen“: ab dem Verlangen.
* Die Niederschrift: „binnen zwei Monaten, gegebenenfalls spätestens eine Woche vor der nächsten Gemeinderatssitzung“ kann die
  frühere der beiden Grenzen meinen oder die Wochenfrist nur als Wunsch. Vor beiden ist die Übermittlung rechtzeitig, nach den
  zwei Monaten verspätet, dazwischen (nach der Wochengrenze, innerhalb der zwei Monate) `offen`.
* Angehörige nach § 40 Abs 2 und 3: wie `AVG.Angehoerige.istAngehoeriger` (Abs 3 lässt Ehe, Lebensgemeinschaft und eingetragene
  Partnerschaft fortwirken).
* Zwei Drittel der Anwesenden: `3 * Zustimmungen ≥ 2 * Anwesende`.

## Nicht modelliert

* § 35 Abs 2 bis 5c im Übrigen (Zustellung, Vorsitz, Vorberatung, Berichterstattung); der Vorlauf steht in `KtnAGO/Gemeinderat.lean`.
* § 35 Abs 1 letzter Satz (vorgeschlagene Tagesordnungspunkte jedenfalls aufnehmen).
* § 40 Abs 4 (Entscheidung im Zweifelsfall) und Abs 5 (Verlassen des Sitzungssaals, Auskunft); § 41 (Anträge).
* § 42 Abs 1 (Bezeichnung).
* Die Sollfrist von zwei Wochen in § 45 Abs 4 („nach Möglichkeit“).
* § 45 Abs 1 bis 3 und 6 (Führung, Inhalt, Einsicht).
-/

-- Modultabelle: §§ 35 Abs 1 und 5, 40, 42, 45 Abs 4 und 5 K-AGO | `finanzantrag_nie_dringlich`

namespace AustrianLawLean.KtnAGO.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.AVG.Angehoerige (Beziehung istAngehoeriger)

/-- Beginn der modellierten Fassung der §§ 35, 40 und 45. -/
def beginn35 : Datum := ⟨2023, 1, 1⟩
/-- Beginn der modellierten Fassung des § 42. -/
def beginn42 : Datum := ⟨1998, 10, 6⟩

/-! ## § 35: Verlangen und Änderung der Tagesordnung -/

/-- § 35 Abs 1: Ein Mitglied des Gemeindevorstandes oder ein Viertel der Mitglieder des Gemeinderates verlangt unter Vorschlag der
Tagesordnung. -/
def verlangenGueltig (vorstandsmitglied mitTagesordnung : Bool) (verlangende mitglieder : Nat) (stichtag : Datum) :
    Option Wertung :=
  seit beginn35 stichtag <|
    Wertung.und (Wertung.ofBool mitTagesordnung)
      (Wertung.oder (Wertung.ofBool vorstandsmitglied)
        (pruefeZahl verlangende mitglieder (mindestensEinTeil 4 verlangende mitglieder)))

/-- § 35 Abs 1: Einberufung innerhalb einer Woche. -/
def einberufungRechtzeitig (verlangen einberufen : Datum) : Option Wertung :=
  seit beginn35 verlangen (binnenTagen verlangen einberufen 7)

/-- § 35 Abs 1: Die Sitzung wird innerhalb von drei Wochen anberaumt. -/
def sitzungRechtzeitig (verlangen sitzung : Datum) : Option Wertung :=
  seit beginn35 verlangen (binnenTagen verlangen sitzung 21)

/-- § 35 Abs 5 (nur Aufnahme und Umstellung, nicht das Absetzen): Aufnahme oder Umstellung der Tagesordnung braucht zwei Drittel der Stimmen der beschlussfähig Anwesenden
(Sonderfälle der §§ 36, 37 und 67 nicht modelliert). -/
def tagesordnungAendern (beschlussfaehig : Bool) (dafuer anwesend : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginn35 stichtag <|
    Wertung.und (Wertung.ofBool beschlussfaehig) (pruefeZahl dafuer anwesend (decide (2 * anwesend ≤ 3 * dafuer)))

/-! ## § 42: Dringlichkeitsanträge -/

/-- Der Gegenstand eines Dringlichkeitsantrags. -/
inductive Gegenstand where
  | aufloesung | verordnung | geschaeftsordnung | finanzielleBelastung | sonstiger
  deriving DecidableEq, Repr

/-- Was mit dem Dringlichkeitsantrag geschieht. -/
inductive Folge where
  | sofortBehandelt | zurVorberatung | offen
  deriving DecidableEq, Repr

/-- § 42 Abs 2 bis 4: Die vier Gegenstände gehen ohne Abstimmung zur Vorberatung; sonst entscheidet die Zweidrittelmehrheit der
beschlussfähig Anwesenden, bei Ablehnung geht der Antrag ebenfalls zur Vorberatung. -/
def dringlichkeit (g : Gegenstand) (beschlussfaehig : Bool) (dafuer anwesend : Nat) (stichtag : Datum) : Option Folge :=
  seit beginn42 stichtag <|
    match g with
    | .sonstiger =>
        if !beschlussfaehig ∨ anwesend = 0 ∨ anwesend < dafuer then .offen
        else if 2 * anwesend ≤ 3 * dafuer then .sofortBehandelt else .zurVorberatung
    | _ => .zurVorberatung

/-! ## § 40: Befangenheit -/

/-- Anlass: Abs 6 nimmt Wahlen, die Beschlüsse nach § 66 Abs 1 letzter Satz und die Abberufung aus. -/
inductive Anlass where
  | sachentscheidung | wahl | beschlussNach66 | abberufung
  deriving DecidableEq, Repr

/-- Die Umstände eines Mitglieds. -/
structure Lage where
  anlass : Anlass
  /-- Z 1: selbst oder eine vertretene schutzberechtigte Person beteiligt. -/
  selbstOderVertretene : Bool
  /-- Z 1 mit Abs 2 und 3: ein Angehöriger beteiligt. -/
  angehoerigerBeteiligt : Wertung
  /-- Z 2: Bevollmächtigte einer Partei. -/
  bevollmaechtigt : Bool
  /-- Z 3: wichtige Gründe (im Zweifel entscheidet der Gemeinderat, Abs 4). -/
  wichtigeGruende : Wertung
  /-- Z 4: Mitwirkung am angefochtenen Bescheid oder an der Berufungsvorentscheidung, im Berufungsverfahren. -/
  mitgewirktAmBescheid : Bool

/-- § 40 Abs 1 und 6. -/
def befangen (l : Lage) (stichtag : Datum) : Option Wertung :=
  seit beginn35 stichtag <|
    match l.anlass with
    | .sachentscheidung =>
        Wertung.oder (Wertung.ofBool (l.selbstOderVertretene || l.bevollmaechtigt || l.mitgewirktAmBescheid))
          (Wertung.oder l.angehoerigerBeteiligt l.wichtigeGruende)
    | _ => .nein

/-- § 40 Abs 2 Z 1 bis 6 und Abs 3: die Angehörigen. -/
def angehoerig (b : Beziehung) (besteht : Bool) : Wertung := istAngehoeriger b besteht

/-! ## § 45: Niederschrift -/

/-- § 45 Abs 4: Übermittlung spätestens binnen zwei Monaten, gegebenenfalls spätestens eine Woche vor der nächsten Sitzung
(Lesart im Kopf). `naechsteSitzung = none`: noch keine nächste Sitzung festgesetzt. -/
def niederschriftRechtzeitig (sitzung uebermittelt : Datum) (naechsteSitzung : Option Datum) : Option Wertung :=
  seit beginn35 sitzung <|
    let zweiMonate := binnenMonaten sitzung uebermittelt 2
    match naechsteSitzung with
    | none => zweiMonate
    | some n =>
        match vorDemTagRueckwaerts n uebermittelt 7 with
        | .ja => zweiMonate
        | _ => if zweiMonate = .nein then .nein else .offen

/-- § 45 Abs 5: Die Richtigstellung ist spätestens in der Sitzung zu verlangen, die der Fertigstellung folgt. -/
def richtigstellungRechtzeitig (verlangen folgeSitzung : Datum) : Option Bool :=
  seit beginn35 verlangen (Datum.le verlangen folgeSitzung)

/-! ## Sätze und Beispiele -/

/-- Ein finanziell belastender Antrag wird nie sofort behandelt, auch nicht bei Einstimmigkeit. -/
theorem finanzantrag_nie_dringlich (beschlussfaehig : Bool) (dafuer anwesend : Nat) (stichtag : Datum)
    (h : Datum.le beginn42 stichtag = true) :
    dringlichkeit .finanzielleBelastung beschlussfaehig dafuer anwesend stichtag = some .zurVorberatung := by
  simp [dringlichkeit, seit, h]

/-- Anwendung: alle 23 Anwesenden am 16. März 2027. -/
example : dringlichkeit .finanzielleBelastung true 23 23 ⟨2027, 3, 16⟩ = some .zurVorberatung :=
  finanzantrag_nie_dringlich true 23 23 _ (by decide)

/-- Zwei Drittel: 16 von 23 ja, 15 nein; ohne Beschlussfähigkeit offen. -/
example : dringlichkeit .sonstiger true 16 23 ⟨2027, 3, 16⟩ = some .sofortBehandelt ∧
    dringlichkeit .sonstiger true 15 23 ⟨2027, 3, 16⟩ = some .zurVorberatung ∧
    dringlichkeit .sonstiger false 23 23 ⟨2027, 3, 16⟩ = some .offen ∧
    tagesordnungAendern true 16 23 ⟨2027, 3, 16⟩ = some .ja ∧
    tagesordnungAendern true 15 23 ⟨2027, 3, 16⟩ = some .nein := by decide

/-- Ein Vorstandsmitglied genügt, sonst ein Viertel von 23 (sechs). -/
example : verlangenGueltig true true 1 23 ⟨2027, 3, 1⟩ = some .ja ∧
    verlangenGueltig false true 6 23 ⟨2027, 3, 1⟩ = some .ja ∧
    verlangenGueltig false true 5 23 ⟨2027, 3, 1⟩ = some .nein ∧
    verlangenGueltig true false 23 23 ⟨2027, 3, 1⟩ = some .nein ∧
    einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .ja ∧
    sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = some .nein := by decide +kernel

/-- Die Wahl kennt keine Befangenheit; in der Sache befangen ist das Mitglied, dessen frühere Lebensgefährtin beteiligt ist. -/
def beispielEx : Lage := ⟨.sachentscheidung, false, angehoerig .lebensgemeinschaft false, false, .nein, false⟩

example : befangen beispielEx ⟨2027, 3, 16⟩ = some .ja ∧ befangen { beispielEx with anlass := .wahl } ⟨2027, 3, 16⟩ = some .nein ∧
    befangen { beispielEx with anlass := .abberufung } ⟨2027, 3, 16⟩ = some .nein ∧
    befangen { beispielEx with angehoerigerBeteiligt := .nein, mitgewirktAmBescheid := true } ⟨2027, 3, 16⟩ = some .ja ∧
    befangen beispielEx ⟨2022, 12, 31⟩ = none := by decide

/-- Niederschrift: Sitzung 16. März 2027, nächste Sitzung 20. April: bis 13. April rechtzeitig, danach offen; die zwei Monate enden
rechnerisch am Pfingstsonntag, 16. Mai, verschoben am 18. Mai. -/
example : niederschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 4, 13⟩ (some ⟨2027, 4, 20⟩) = some .ja ∧
    niederschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 4, 14⟩ (some ⟨2027, 4, 20⟩) = some .offen ∧
    niederschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 5, 19⟩ (some ⟨2027, 4, 20⟩) = some .nein ∧
    niederschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 5, 14⟩ none = some .ja ∧
    richtigstellungRechtzeitig ⟨2027, 4, 20⟩ ⟨2027, 4, 20⟩ = some true ∧
    richtigstellungRechtzeitig ⟨2027, 4, 21⟩ ⟨2027, 4, 20⟩ = some false := by decide +kernel

end AustrianLawLean.KtnAGO.Sitzung
