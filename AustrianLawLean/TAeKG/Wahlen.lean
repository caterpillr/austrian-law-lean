import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Delegiertenversammlung, Vorstand, Wahlrecht und Misstrauen der Tierärztekammer (§§ 15, 16, 20, 21, 23, 25, 26 TÄKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tierärztekammergesetz (TÄKG, Gesetzesnummer `20007942`), geltende Fassung am 31. Dezember 2026: § 15
(`NOR40233143`), § 16 (`NOR40141833`), § 20 (`NOR40141837`), § 21 (`NOR40141838`), § 23 (`NOR40141840`), § 25
(`NOR40233146`), § 26 (`NOR40141843`); § 15 in Kraft seit 1. Juni 2021, § 25 seit 27. August 2021. Gelesen: diese
Bestimmungen in der Gesamtfassung; die Tierärztekammer-Wahlordnung (20008103) ist nicht gelesen.

Zitate (wörtlich, Auszug):
* § 15 Abs 3: „bei Anwesenheit der Hälfte der stimmberechtigten Mitglieder beschlussfähig“
* § 15 Abs 7: „Dieser Faktor ist jeweils auf vier Dezimalstellen zu runden.“
* § 20 Abs 2: „ist der Montag der 12. Woche vor dem Wahltermin“
* § 23 Abs 3: „wenn sie zumindest fünf Sechstel der gültigen abgegebenen Stimmen (§ 15 Abs. 7 und 8) auf sich vereinigt“
* § 26 Abs 2: „er muss von mindestens sechs weiteren Mitgliedern unterstützt werden“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Regeln gelten in der geltenden Fassung für § 15 seit 1. Juni 2021, für § 25 seit 27. August 2021, sonst seit
15. August 2012. Die Funktionen rechnen mit Zahlen und Daten, die im Geltungszeitraum liegen; `amtsende` gibt für einen Wahltag
vor dem 27. August 2021 `none`.

## Rechtsprechung

Abfragen wie in `AustrianLawLean.TAeKG.Mitgliedschaft` (1. Jänner 2027): keine Entscheidung zu diesen Bestimmungen gefunden.
Die Treffer zum Vorgängergesetz werden nicht übertragen.

## Befunde

* **Beschluss braucht zwei Mehrheiten:** Gewichtete Stimmen und Köpfe; eine Mehrheit nur eines Maßstabs genügt nicht
  (`beschluss_braucht_beide`).
* **Stichtag der Wahl:** Die beiden Lesarten der „12. Woche vor dem Wahltermin“ decken sich zum Beispiel bei einem Wahltermin am
  Montag (`stichtag_montag`); weichen sie ab, gibt das Modell `none`.

## Annahmen (Lesarten)

(1) Der Faktor ist in Zehntausendstel angegeben; gerundet wird kaufmännisch, ein genauer halber Zehntausendstel ergibt `none`.
(2) Die „12. Woche vor dem Wahltermin“: Lesart A Montag der Woche, die zwölf Kalenderwochen vor der Wahlwoche liegt; Lesart B
Montag im Siebentageblock, der 78 bis 84 Tage vor dem Termin liegt. Beide decken sich nur bei einem Montag als Wahltermin.
(3) Beschlüsse: „einfache Stimmenmehrheit“ heißt mehr Ja als Nein der abgegebenen Stimmen. Ob „die Mehrzahl der
Delegiertenstimmen nach Köpfen“ alle Delegierten oder die abgegebenen Stimmen meint, ist offen (`offen`, wo beides abweicht). (4) Die Sitzung über den Misstrauensantrag „frühestens sechs und spätestens acht Wochen“ liegt 42 bis 56
Tage nach dem Einlangen; am Rand eines freien Tags wird nichts verschoben.

## Nicht modelliert

* § 15 Abs 2, 4 bis 6 (Sitzungen, Vertretung, Aufgaben), Abs 9 Umlaufbeschluss ist modelliert; § 16 Abs 2, 5 und 6; § 17
  (Präsident); § 18 und § 19; § 22 (Vorzugsstimmen); § 23 Abs 1, 4 und 5 (Wahl, Ruhen); § 24 (Wahlordnung); § 25 Abs 3 bis 5;
  § 26 Abs 1, 3 und 4 (Mandatsverlust beim Verfassungsgerichtshof, Neuwahl); § 27 (Ergänzungswahlen, Regierungskommissär).
* Die d'Hondt-Zuteilung nach § 23 Abs 3 Satz 2.
-/

-- Modultabelle: §§ 15, 16, 20, 21, 23, 25 und 26 TÄKG (Beschlüsse, Stimmgewichte, Wahlrecht, Vorstandswahl, Misstrauen) | `beschluss_braucht_beide`, `stichtag_montag`, `team_genau`

namespace AustrianLawLean.TAeKG.Wahlen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 15 Abs 1: Delegierte insgesamt (27), davon Landesdelegierte (9) und Abteilungsdelegierte (18).
@key 20007942/p15/abs1 -/
def zahlDelegierte : Nat := 9 + 18

/-- § 15 Abs 3: beschlussfähig bei Anwesenheit der Hälfte der stimmberechtigten Mitglieder.
@key 20007942/p15/abs3
@nicht-modelliert 20007942/p15/abs2: Einberufung und außerordentliche Sitzungen.
@nicht-modelliert 20007942/p15/abs4: Teilnahmepflicht und Vertretung.
@nicht-modelliert 20007942/p15/abs5: Aufgabenkatalog der Delegiertenversammlung.
@nicht-modelliert 20007942/p15/abs6: Fragerecht. -/
def beschlussfaehig (anwesend stimmberechtigt : Nat) : Bool := decide (stimmberechtigt ≤ 2 * anwesend)

/-- Runden auf die nächste ganze Zahl; bei genau der Hälfte `none` (Annahme 1). -/
def rundenKfm (zaehler nenner : Nat) : Option Nat :=
  if nenner = 0 then none
  else if 2 * (zaehler % nenner) = nenner then none
  else some (if 2 * (zaehler % nenner) < nenner then zaehler / nenner else zaehler / nenner + 1)

/-- § 15 Abs 7: Faktor der Landesdelegierten in Zehntausendstel: Mitglieder in der Wählerevidenz des Landes durch die Zahl der in
    der Tierärzteliste eingetragenen Mitglieder. `none` bei leerer Liste oder genau halbem Zehntausendstel.
@key 20007942/p15/abs7 -/
def faktorLand (evidenzLand liste : Nat) : Option Nat := rundenKfm (10000 * evidenzLand) liste

/-- § 15 Abs 7: Faktor der Abteilungsdelegierten: Evidenz der Abteilung durch die Liste, geteilt durch die Zahl der
    Abteilungsdelegierten dieser Abteilung, auf vier Dezimalstellen gerundet. -/
def faktorAbteilung (evidenzAbteilung liste delegierte : Nat) : Option Nat :=
  rundenKfm (10000 * evidenzAbteilung) (liste * delegierte)

/-- Stimmen eines Antrags: gewichtete Ja- und Nein-Stimmen (Zehntausendstel) und Köpfe. -/
structure Stimmen where
  gewichtJa : Nat
  gewichtNein : Nat
  koepfeJa : Nat
  koepfeNein : Nat

/-- § 15 Abs 8: einfache Mehrheit der gewichteten Stimmen und „die Mehrzahl der Delegiertenstimmen nach Köpfen“. Ob das die
    Mehrheit aller `delegierte` oder der abgegebenen Stimmen ist, lässt der Text offen: `ja` bei beidem, `nein` bei keinem,
    sonst `offen`.
@key 20007942/p15/abs8 -/
def angenommen (s : Stimmen) (delegierte : Nat) : Wertung :=
  if s.gewichtJa ≤ s.gewichtNein ∨ s.koepfeJa ≤ s.koepfeNein then .nein
  else if delegierte < 2 * s.koepfeJa then .ja else .offen

/-- § 15 Abs 8 letzter Satz: Die Kammerumlage einer Abteilung braucht zusätzlich die Mehrheit der Delegiertenstimmen dieser
    Abteilung (`abteilung` Delegierte); dieselben zwei Lesarten. -/
def umlageAngenommen (s : Stimmen) (delegierte abteilungJa abteilungNein abteilung : Nat) : Wertung :=
  Wertung.und (angenommen s delegierte)
    (if abteilungJa ≤ abteilungNein then .nein else if abteilung < 2 * abteilungJa then .ja else .offen)

/-- § 15 Abs 9: Umlaufbeschluss nur, wenn sämtliche Delegierte sich mit der Bestimmung und dem schriftlichen Weg einverstanden
    erklären.
@key 20007942/p15/abs9 -/
def umlaufZulaessig (einverstanden delegierte : Nat) : Bool := decide (einverstanden = delegierte)

/-- Eine Mehrheit der Köpfe allein oder der Gewichte allein genügt nicht. -/
theorem beschluss_braucht_beide (s : Stimmen) (d : Nat) (h : angenommen s d = .ja) :
    s.gewichtNein < s.gewichtJa ∧ s.koepfeNein < s.koepfeJa := by
  unfold angenommen at h
  split at h
  · cases h
  · omega

/-- § 16 Abs 3: Der Vorstand ist bei Anwesenheit von mindestens drei Mitgliedern beschlussfähig. Vom Absatz ist nur das
    modelliert (nicht die Mehrheit, das Stimmrecht und die Stimmengleichheit).
@key 20007942/p16/abs3
@key 20007942/p16/abs1
@nicht-modelliert 20007942/p16/abs2: Zuständigkeit und Verantwortung des Vorstands.
@nicht-modelliert 20007942/p16/abs5: Bestellung von Ausschüssen.
@nicht-modelliert 20007942/p16/abs6: Teilnahme an der Delegiertenversammlung. -/
def vorstandBeschlussfaehig (anwesend : Nat) : Bool := decide (3 ≤ anwesend)

/-- § 16 Abs 4: Beschlüsse im Umlaufweg bedürfen der Einstimmigkeit. Ob die Stimme des Vorsitzenden, der in Sitzungen nicht
    mitstimmt (Abs 3), dazu zählt, ist offen: fehlt nur eine Stimme, `none`.
@key 20007942/p16/abs4 -/
def vorstandUmlauf (ja mitglieder : Nat) : Option Bool :=
  if ja = mitglieder then some true else if ja + 1 = mitglieder then none else some false

/-- § 20 Abs 2 mit Annahme 2: der Stichtag für die Ausübung des Wahlrechts; `none`, wenn die beiden Lesarten abweichen.
@key 20007942/p20/abs2
@nicht-modelliert 20007942/p20/abs3: Bundesland der Eintragung in die Wählerevidenz.
@nicht-modelliert 20007942/p20/abs4: Abteilung der Eintragung. -/
def stichtag (wahltermin : Datum) : Option Datum :=
  if wahltermin.jahr < 2013 then none else
  let a := Datum.ofTag (Datum.toTag wahltermin - wahltermin.wochentag - 84)
  let b0 := Datum.ofTag (Datum.toTag wahltermin - 84)
  let b := if b0.wochentag = 0 then b0 else Datum.ofTag (Datum.toTag b0 + (7 - b0.wochentag))
  if a = b then some a else none

/-- § 20 Abs 1: aktiv wahlberechtigt sind alle ordentlichen Kammermitglieder, für das Land und die Abteilung, in deren
    Wählerevidenz sie eingetragen sind.
@key 20007942/p20/abs1 -/
def aktiv (ordentlich inEvidenz : Bool) : Bool := ordentlich && inEvidenz

/-- § 21 Abs 1: wählbar als Delegierte oder Delegierter: ordentliches Mitglied in der Wählerevidenz, ausgenommen Personen mit
    befristet entzogener Berufsausübung.
@key 20007942/p21/abs1
@nicht-modelliert 20007942/p21/abs2: Ein Mandat je Person. -/
def passiv (ordentlich inEvidenz befristetEntzogen : Bool) : Bool := ordentlich && inEvidenz && !befristetEntzogen

/-- § 23 Abs 2: ein Wahlvorschlag zur Wahl des Vorstands braucht genau fünf Kandidaten, mindestens drei Ersatzmitglieder, alle
    wählbar, und mindestens fünf unterstützende Delegierte.
@key 20007942/p23/abs2 -/
def listeZulaessig (kandidaten ersatz unterstuetzer : Nat) (alleWaehlbar : Bool) : Bool :=
  decide (kandidaten = 5) && decide (3 ≤ ersatz) && decide (5 ≤ unterstuetzer) && alleWaehlbar

/-- § 23 Abs 3 Satz 1: Eine Liste gilt als Team gewählt bei mindestens fünf Sechsteln der gültigen Stimmen (gewichtet,
    § 15 Abs 7 und 8). Abs 8 verlangt daneben die Mehrheit nach Köpfen: Ist die gewichtete Grenze erreicht, aber nicht die
    Mehrheit der `delegierte` nach Köpfen, ist offen, ob das Team gewählt ist (`none`). `none` auch bei unmöglichen Zahlen.
@key 20007942/p23/abs3
@nicht-modelliert 20007942/p23/abs1: Wahl durch die Delegiertenversammlung.
@nicht-modelliert 20007942/p23/abs4: Funktionsperiode von vier Jahren (Nachbarregel `amtsende`).
@nicht-modelliert 20007942/p23/abs5: Ruhen einer anderen Funktion. -/
def teamGewaehlt (stimmen gueltig koepfeJa delegierte : Nat) : Option Bool :=
  if gueltig = 0 || gueltig < stimmen || delegierte < koepfeJa then none
  else if !decide (5 * gueltig ≤ 6 * stimmen) then some false
  else if delegierte < 2 * koepfeJa then some true else none

/-- Fünf Sechstel sind eine Grenze: genau fünf Sechstel genügen (mit Kopfmehrheit), eine Stimme weniger nicht. -/
theorem team_genau (k : Nat) (hk : 0 < k) :
    teamGewaehlt (5 * k) (6 * k) 27 27 = some true ∧ teamGewaehlt (5 * k - 1) (6 * k) 27 27 = some false := by
  have h6 : ¬ (6 * k = 0) := by omega
  have h1 : ¬ (6 * k < 5 * k) := by omega
  have h2 : ¬ (6 * k < 5 * k - 1) := by omega
  have h3 : 5 * (6 * k) ≤ 6 * (5 * k) := by omega
  have h4 : ¬ (5 * (6 * k) ≤ 6 * (5 * k - 1)) := by omega
  constructor <;> simp [teamGewaehlt, h6, h1, h2, h3, h4]

/-- Das Fassungsdatum des § 25 (27. August 2021). -/
def fassung25 : Datum := ⟨2021, 8, 27⟩

/-- § 25 Abs 1: Die Funktionsperiode eines bei der allgemeinen Wahl gewählten Organs dauert vier Jahre ab dem Wahltag, jedenfalls
    aber bis zur Angelobung der neuen Organe. `none`, solange die Angelobung fehlt, bei einem Wahltag vor dem 27. August 2021 und
    für Organe, die nicht regulär gewählt wurden (`regulaerGewaehlt := false`: nach Abberufung oder Ergänzungswahl endet die
    Funktion mit der ursprünglichen Periode, § 26 Abs 3, § 27 Abs 1). Vorzeitiges Ausscheiden: `scheidetAus`.
@key 20007942/p25/abs1 -/
def amtsende (regulaerGewaehlt : Bool) (wahltag : Datum) (angelobung : Option Datum) : Option Datum :=
  if !regulaerGewaehlt || !Datum.le fassung25 wahltag then none else
  angelobung.map (fun a => if Datum.le (wahltag.plusJahre 4) a then a else wahltag.plusJahre 4)

/-- § 25 Abs 2 und 6: Ein Mitglied scheidet aus, wenn es das passive Wahlrecht verliert; ein Vorstandsmitglied auch, wenn es
    voraussichtlich länger als ein Jahr verhindert ist (`dauerhaftVerhindert` als Wertung der Prognose).
    `nein` heißt nur: nicht nach Abs 2 oder 6; Verzicht, Tod, Abberufung und Mandatsverlust (Abs 3, 4, § 26) sind nicht erfasst.
@key 20007942/p25/abs2
@key 20007942/p25/abs6
@nicht-modelliert 20007942/p25/abs3: Verzicht durch schriftliche Erklärung.
@nicht-modelliert 20007942/p25/abs4: Ausspruch des Erlöschens und Nachrücken.
@nicht-modelliert 20007942/p25/abs5: Ersatzmitglieder. -/
def scheidetAus (passivVerloren istVorstand : Bool) (dauerhaftVerhindert : Wertung) : Wertung :=
  if passivVerloren then .ja
  else if istVorstand then dauerhaftVerhindert
  else .nein

/-- § 26 Abs 2: Der Misstrauensantrag braucht neben dem Antragsteller mindestens sechs weitere Mitglieder, Schriftform und
    Begründung.
@key 20007942/p26/abs2
@nicht-modelliert 20007942/p26/abs1: Antrag an den Verfassungsgerichtshof bei grober Pflichtverletzung.
@nicht-modelliert 20007942/p26/abs3: Neuwahl und Restlaufzeit.
@nicht-modelliert 20007942/p26/abs4: Nachrücken. -/
def antragZulaessig (weitereUnterstuetzer : Nat) (schriftlich begruendet : Bool) : Bool :=
  decide (6 ≤ weitereUnterstuetzer) && schriftlich && begruendet

/-- § 26 Abs 2: Die Sitzung über den Antrag findet frühestens sechs und spätestens acht Wochen nach dem Einlangen statt. -/
def sitzungstagZulaessig (einlangen sitzung : Datum) : Bool :=
  Datum.le (einlangen.plusTage 42) sitzung && Datum.le sitzung (einlangen.plusTage 56)

/-- § 26 Abs 2: Höchstfrist der Einladung: „unverzüglich, spätestens jedoch einen Monat nach Einlangen“. `ja` heißt nur: innerhalb
    der Höchstfrist; ob unverzüglich eingeladen wurde, ist nicht geprüft. Zwischen einem Ende
    am freien Tag und dem nächsten Werktag `offen` (Abs 2 nennt nur den Höchstzeitraum, die Unverzüglichkeit ist Wertung und nicht
    gerechnet). -/
def einladungInHoechstfrist (einlangen einladung : Datum) : Wertung :=
  match rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate 1) einladung with
  | .nein =>
    if Datum.le einlangen ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (einlangen.plusMonate 1) && Datum.le einladung ⟨2020, 6, 8⟩
    then .offen else .nein
  | w => w

/-- § 26 Abs 2: angenommen bei mindestens zwei Dritteln der abgegebenen gewichteten Stimmen und der Mehrheit der Mitglieder der
    Delegiertenversammlung nach Köpfen. `abgegeben` und `ja` sind gewichtete Stimmen; `none` bei keiner abgegebenen Stimme. -/
def misstrauenAngenommen (ja abgegeben koepfeJa mitglieder : Nat) : Option Bool :=
  if abgegeben = 0 || abgegeben < ja then none
  else some (decide (2 * abgegeben ≤ 3 * ja) && decide (mitglieder < 2 * koepfeJa))

/-! ## Beispiele -/

example : zahlDelegierte = 27 := by decide
example : beschlussfaehig 14 27 = true := by decide
example : beschlussfaehig 13 27 = false := by decide
example : beschlussfaehig 13 26 = true := by decide
/-- Beispiel: 400 von 3000 ergibt 0,1333. -/
example : faktorLand 400 3000 = some 1333 := by decide
/-- Beispiel: 2 von 3 ergibt 0,6667. -/
example : faktorLand 2 3 = some 6667 := by decide
example : faktorLand 1 20000 = none := by decide
example : faktorLand 5 0 = none := by decide
/-- Beispiel: 1200 von 3000, geteilt durch 8 Delegierte der Abteilung, ergibt 0,0500. -/
example : faktorAbteilung 1200 3000 8 = some 500 := by decide
example : faktorAbteilung 1200 3000 0 = none := by decide
/-- Beispiel zu `beschluss_braucht_beide`. -/
example : angenommen ⟨6000, 4000, 15, 12⟩ 27 = .ja := by decide
example : angenommen ⟨6000, 4000, 10, 3⟩ 27 = .offen := by decide
example : angenommen ⟨6000, 4000, 12, 15⟩ 27 = .nein := by decide
example : angenommen ⟨4000, 6000, 20, 7⟩ 27 = .nein := by decide
example : angenommen ⟨5000, 5000, 20, 7⟩ 27 = .nein := by decide
example : angenommen ⟨6000, 4000, 13, 13⟩ 27 = .nein := by decide
example : umlageAngenommen ⟨6000, 4000, 15, 12⟩ 27 5 4 9 = .ja := by decide
example : umlageAngenommen ⟨6000, 4000, 15, 12⟩ 27 4 3 9 = .offen := by decide
example : umlageAngenommen ⟨6000, 4000, 15, 12⟩ 27 4 4 9 = .nein := by decide
/-- Beispiel zu `beschluss_braucht_beide`. -/
example : (6000 : Nat) > 4000 ∧ (15 : Nat) > 12 :=
  beschluss_braucht_beide ⟨6000, 4000, 15, 12⟩ 27 (by decide)
example : umlaufZulaessig 27 27 = true := by decide
example : umlaufZulaessig 26 27 = false := by decide
example : vorstandBeschlussfaehig 3 = true := by decide
example : vorstandBeschlussfaehig 2 = false := by decide
example : vorstandUmlauf 5 5 = some true := by decide
example : vorstandUmlauf 4 5 = none := by decide
example : vorstandUmlauf 3 5 = some false := by decide
/-- Beispiel: Wahltermin Montag, 12. April 2027: Stichtag Montag, 18. Jänner 2027. -/
theorem stichtag_montag : stichtag ⟨2027, 4, 12⟩ = some ⟨2027, 1, 18⟩ := by decide +kernel
/-- Beispiel: Wahltermin Sonntag, 11. April 2027: die Lesarten weichen ab. -/
example : stichtag ⟨2027, 4, 11⟩ = none := by decide +kernel
example : aktiv true true = true := by decide
example : aktiv true false = false := by decide
example : aktiv false true = false := by decide
example : stichtag ⟨2012, 4, 9⟩ = none := by decide +kernel
example : passiv true true false = true := by decide
example : passiv true true true = false := by decide
example : passiv true false false = false := by decide
example : passiv false true false = false := by decide
example : listeZulaessig 5 3 5 true = true := by decide
example : listeZulaessig 4 3 5 true = false := by decide
example : listeZulaessig 6 3 5 true = false := by decide
example : listeZulaessig 5 2 5 true = false := by decide
example : listeZulaessig 5 3 4 true = false := by decide
example : listeZulaessig 5 3 5 false = false := by decide
/-- Beispiel zu `team_genau`: 25 von 30 Stimmen. -/
example : teamGewaehlt (5 * 5) (6 * 5) 27 27 = some true ∧ teamGewaehlt (5 * 5 - 1) (6 * 5) 27 27 = some false :=
  team_genau 5 (by decide)
example : teamGewaehlt 0 0 0 27 = none := by decide
example : teamGewaehlt 7 6 20 27 = none := by decide
example : teamGewaehlt 9 10 13 27 = none := by decide
example : teamGewaehlt 9 10 28 27 = none := by decide
example : amtsende true ⟨2022, 5, 10⟩ (some ⟨2026, 3, 1⟩) = some ⟨2026, 5, 10⟩ := by decide +kernel
example : amtsende true ⟨2022, 5, 10⟩ (some ⟨2026, 6, 1⟩) = some ⟨2026, 6, 1⟩ := by decide +kernel
example : amtsende true ⟨2022, 5, 10⟩ none = none := by decide +kernel
example : amtsende true ⟨2021, 8, 26⟩ (some ⟨2026, 6, 1⟩) = none := by decide +kernel
example : amtsende false ⟨2022, 5, 10⟩ (some ⟨2026, 3, 1⟩) = none := by decide +kernel
example : scheidetAus true false .nein = .ja := by decide
example : scheidetAus false true .ja = .ja := by decide
example : scheidetAus false true .offen = .offen := by decide
example : scheidetAus false false .ja = .nein := by decide
example : antragZulaessig 6 true true = true := by decide
example : antragZulaessig 5 true true = false := by decide
example : antragZulaessig 6 false true = false := by decide
example : antragZulaessig 6 true false = false := by decide
example : sitzungstagZulaessig ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = true := by decide +kernel
example : sitzungstagZulaessig ⟨2027, 3, 1⟩ ⟨2027, 4, 11⟩ = false := by decide +kernel
example : sitzungstagZulaessig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = true := by decide +kernel
example : sitzungstagZulaessig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = false := by decide +kernel
example : einladungInHoechstfrist ⟨2020, 3, 2⟩ ⟨2020, 4, 10⟩ = .offen := by decide +kernel
example : einladungInHoechstfrist ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja := by decide +kernel
example : einladungInHoechstfrist ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein := by decide +kernel
example : misstrauenAngenommen 2 3 14 27 = some true := by decide
example : misstrauenAngenommen 2 3 13 27 = some false := by decide
example : misstrauenAngenommen 6666 10000 20 27 = some false := by decide
example : misstrauenAngenommen 1 0 14 27 = none := by decide
example : misstrauenAngenommen 4 3 14 27 = none := by decide

end AustrianLawLean.TAeKG.Wahlen
