/-!
# Burgenländisches Parteien-Förderungsgesetz 2024: Jahresbetrag, Anteil, Raten, Wahlwerbungs-Höchstsumme und Spenden

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 30. Dezember 2026, Gesetzesnummer 20001470 (Burgenländisches Parteien-Förderungsgesetz 2024, Bgld. PaFöG 2024).
Dokumentnummern: § 2 `LBG40026742`, § 3 `LBG40026743`, § 4 `LBG40026744`, § 5 `LBG40026745`, § 11 `LBG40028236` (Fassung LGBl. Nr. 53/2025,
in Kraft mit 17. Juli 2025; die Vorfassung gilt bis 16. Juli 2025 und ist nicht gelesen). § 2 bis § 5 sind seit 4. Juli 2024
unverändert in derselben Dokumentnummer.

## Geltungsbeginn

Das Gesetz gilt seit 4. Juli 2024 (§ 12 Abs 1; der Rechtsvorgänger Bgld. PaFöG 2012 tritt mit ihm außer Kraft). Die Beträge der §§ 2, 4 und 5
sind Ausgangsbeträge. Nach § 11 werden sie ab 2021 jährlich valorisiert und auf volle Euro gerundet, die geltenden Beträge stehen nicht im Gesetz.
Deshalb rechnen die Funktionen mit dem Betrag, den der Aufrufer nennt (`satzCent`, `hoechst`, `aussenHoechst`, `grund`). Die Namen ohne diese Parameter (`grenzeEingehalten`, `spendeEinhaltung`) nehmen die Ausgangsbeträge.
Die Beispiele nehmen die Ausgangsbeträge an; sie gelten nicht für ein späteres Jahr.

## Quellen

Zitate sind gegen den RIS-Text gelesen (`.ris-cache`, `tools/zitate.py`). Rechtsprechung: siehe unten.

## Rechtsprechung

Suche im RIS nach dem Titel ‚Burgenländisches Parteien-Förderungsgesetz‘ (Vwgh, Lvwg, Vfgh) ergab keine Entscheidung zu diesem Gesetz.
Eine Suche nach den einzelnen Paragraphen ist nicht gemacht. Keine Rechtssatzaussage ist in dieses Modul übernommen.

## Befunde

* **Die Förderung teilt sich nach dem Stimmenanteil, und das Gesetz rundet dort nicht (`anteilCent`).** § 2 Abs 2 sagt nur „aufzuteilen“.
  Geht der Bruch nicht glatt auf, gibt die Funktion `offen` und keine gerundete Zahl. Ein Beispiel: 100 Cent bei 1 von 3 Stimmen.
* **Außerhalb eines Wahljahres folgt die Rate aus dem Jahresbetrag (`rateCent`).** § 2 Abs 3 nennt vier gleich große Raten (1. Februar,
  1. Mai, 1. August, 1. November); geht der Betrag nicht durch vier, ist die Rate `offen`. Im Jahr einer Landtagswahl gelten vor und nach dem
  Wahltag verschiedene Prozentanteile (§ 2 Abs 4).
* **Die Wahlwerbungs-Höchstsumme (§ 4 Abs 1) ist an der Grenze eingehalten, darüber nicht (`grenzeEingehalten`).** Bei genau 300 000 Euro gesamt
  und 100 000 Euro Außenwerbung ist die Grenze eingehalten, bei einem Cent mehr nicht. Die 5 000 Euro je Wahlwerber (`personenAnrechenbarCent`)
  sind eine Ausnahme nur für die auf die Person abgestimmte Wahlwerbung.
* **Die Valorisierung rundet auf volle Euro, nur dort (`valorisiertRundetCent`).** § 11 Satz 2 nennt die Regel: bis einschließlich 50 Cent
  ab, über 50 Cent auf. Die Abweichung zum ungerundeten valorisierten Wert ist höchstens 50 Cent
  (`valorisiert_nah`).
* **Der Partei zuordenbare Mandatare und Mitglieder (§ 5 Abs 3, 1 000 Euro) sind eine eigene Art (`mandatarOderMitglied`). Der Betrag ist nicht
  valorisiert, weil § 11 bei den Spenden nur § 5 Abs 2 nennt.**
* **Spenden: der Faktor gilt je Fall, nicht gemeinsam (`spendenHoechstCent`).** § 5 Abs 2 nennt zwei Faktoren: das Fünffache für neu
  antretende Parteien (Wahljahr und Jahr davor) und das Doppelte für nicht im Landtag vertretene Parteien bei zweckgewidmeten Spenden. Treffen
  beide zusammen, schweigt der Text zur Höchstsumme: `offen` (zur Prüfung einer Spende siehe Lesarten).

## Lesarten

* **Zweckgewidmet (§ 5 Abs 2 Satz 3):** Die Funktion nimmt die Art der Spende als Eingabe (`Spendenart`); ob die Spende zweckgewidmet und
  entsprechend verwendet war, ist eine Tatsache, die der Aufrufer prüft.
* **Neu antretend und nicht im Landtag vertreten (§ 5 Abs 2 Satz 2 und 3):** Lesart: Satz 3 erhöht nur und nimmt das Fünffache aus Satz 2 nicht
  zurück. Deshalb ist eine Spende bis zum Fünffachen eingehalten, darüber `offen` (`spendeEinhaltungMit`). Gegenlesart: Für zweckgewidmete
  Spenden gilt nur das Doppelte; dann wären 200,01 Euro zu viel, im Modell sind sie eingehalten (Beispiel unten).
* **Frist des § 3 Abs 1:** „bis spätestens 15. Dezember des Vorjahres“ ist als Tagesdatum genannt; ob ein Wochenend- oder Feiertag den
  Termin verschiebt (§ 33 AVG beziehungsweise Landesrecht), regelt das Gesetz nicht. Das Modell rechnet die Frist nicht.

## Nicht modelliert

* § 1 (Zweck, Verwendung, Verbot privater Verwendung): Pflichten ohne Rechenregel.
* § 2 Abs 4 (Wahljahr: welcher Prozentanteil für welche Rate): die Zuordnung der Raten zu den Wahlergebnissen fehlt; eine Rate ist deshalb
  nicht je Wahljahr gerechnet. § 2 Abs 5 (Rücklage für Ausgaben): Befugnis ohne Rechenregel.
* § 3 Abs 2 (Nachfrist von acht Wochen nach schriftlicher Setzung): die Zustellung ist ein Tatbestand, den die Funktion nicht kennt.
* § 5 Abs 2 Satz 3, nur teilweise zweckgewidmete Spenden: `nichtImLandtag` prüft die ganze Summe als zweckgewidmet. Dass der nicht gewidmete
  Teil an die einfache Höchstsumme gebunden bleibt, ist nicht gerechnet.
* § 6 PartG (über § 5 Abs 1), Spendenverbote unabhängig von der Höhe: nicht geprüft; `spendeEinhaltung` prüft nur den Höchstbetrag.
* § 4 Abs 1 Zusammenrechnung gemeinsamer Wahlvorschläge und Einrechnung der Personenkomitees: die Summe gibt der Aufrufer ein; `grenzeEingehaltenMit` prüft sie.
* § 5 Abs 4 (ortsübliche Sachzuwendungen) sind von Abs 1 und 2 nicht umfasst: sie gehören nicht in die Spendensumme, der Aufrufer gibt nur Geldspenden ein.
* § 4 Abs 2 (Liste der Wahlwerbungsaufwendungen, Schlussteil der Belege nach Abs 2 Z 1 bis 13) und § 4 Abs 3 und 4 (Personenkomitees,
  Stichtag des Beginns): Tatsachenfragen, keine Rechenregel.
* § 5 Abs 1, § 6 und § 7 (Spendenregeln nach § 6 PartG, Rechenschaftsbericht, Prüfung, Wirtschaftsprüfer, 30. September): Pflichten
  und Fristen ohne Rechenregel über Beträge; die Fristen wären Tagesfristen mit eigenem Fristende nach § 33 AVG und sind nicht gerechnet.
* § 8 (Geldbußen): Prozentkürzung der Jahresförderung nach der Überschreitung (§ 8 Abs 2) und die Bußen nach Abs 3 bis 5b. Die Kürzung in
  Prozent hat keine Rundungsregel; die Bußen hängen an Feststellungen der Landesregierung. Beides ist nicht gerechnet.
* § 9 und § 10 (Sponsoring und Inserate nach § 7 PartG; wahlwerbende Parteien): Verweise auf andere Vorschriften.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 4, 5, 11 Bgld. PaFöG 2024 (Jahresbetrag, Anteil nach Stimmen, Raten, Höchstsumme für Wahlwerbung, Spenden, Valorisierung) | `anteilCent`, `grenzeEingehalten`, `valorisiertRundetCent`, `spendeEinhaltung`

namespace AustrianLawLean.BgldParteienfoerderung

/-- Ergebnis einer Rechnung in Cent. `offen`: der Bruch geht nicht auf, und das Gesetz regelt dafür keine Rundung.
`unmoeglich`: die Eingaben widersprechen einander (mehr Stimmen einer Partei als gültige insgesamt, oder keine gültigen Stimmen). -/
inductive Ergebnis where
  | cent (n : Nat)
  | offen
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Satz 1: Die jährliche Förderung ist die Zahl der Wahlberechtigten zum Landtag mal dem Betrag von 11 Euro.
Der Betrag wird in Cent übergeben (der Ausgangsbetrag des Gesetzes sind 1 100 Cent); die Valorisierung nach § 11 ist nicht gerechnet.
@key 20001470/p2/abs1 -/
def jahresbetragCent (satzCent wahlberechtigte : Nat) : Nat :=
  satzCent * wahlberechtigte

/-- § 2 Abs 2: Der Betrag wird nach dem prozentuellen Anteil an den gültigen Stimmen aufgeteilt. Das Gesetz rundet dabei nicht:
ein Anteil, der nicht glatt in Cent aufgeht, ist `offen`. Eine Partei mit mehr Stimmen als die Summe ist `unmoeglich`.
@key 20001470/p2/abs2 -/
def anteilCent (betrag stimmen summe : Nat) : Ergebnis :=
  if summe = 0 ∨ summe < stimmen then .unmoeglich
  else if (betrag * stimmen) % summe = 0 then .cent ((betrag * stimmen) / summe)
  else .offen

/-- § 2 Abs 3, außerhalb eines Wahljahres: Der Jahresbetrag wird in vier gleich großen Raten ausgezahlt. Geht er nicht durch vier, ist die Rate
`offen`. Im Wahljahr gelten verschiedene Prozentanteile (§ 2 Abs 4).
@key 20001470/p2/abs3/satz1
@nicht-modelliert 20001470/p2/abs3/satz2: Überweisung auf das angegebene Konto; Zahlungsweg ohne Rechenregel
@nicht-modelliert 20001470/p2/abs4: Prozentanteil der Raten vor und nach dem Wahltag; die Zuordnung der Raten zu den Wahlergebnissen fehlt
@nicht-modelliert 20001470/p2/abs5: Rücklage ist zulässig; Befugnis ohne Betrag -/
def rateCent (jahresbetrag : Nat) : Ergebnis :=
  if jahresbetrag % 4 = 0 then .cent (jahresbetrag / 4) else .offen

/-- § 4 Abs 1 Satz 1: Höchstsumme für die Wahlwerbung zwischen Stichtag und Wahltag, 300 000 Euro (in Cent). -/
def hoechstsummeCent : Nat := 30000000

/-- § 4 Abs 1 Satz 1: davon höchstens 100 000 Euro für Außenwerbung (in Cent). -/
def aussenHoechstCent : Nat := 10000000

/-- § 4 Abs 1 Satz 1 (Schranken): Die Gesamtsumme und die Außenwerbung halten die beiden Grenzen ein.
Ein Betrag genau an der Grenze ist eingehalten. `none`: die Außenwerbung ist größer als die
Gesamtsumme; sie ist ein Teil davon, die Eingabe ist unmöglich.
@key 20001470/p4/abs1/satz1
@nicht-modelliert 20001470/p4/abs1/satz3: Zusammenrechnung mehrerer Parteien; die Summe ist Eingabe
@nicht-modelliert 20001470/p4/abs1/satz4: Einrechnung der Personenkomitees; die Summe ist Eingabe
@nicht-modelliert 20001470/p4/abs2: Liste der Wahlwerbungsaufwendungen und anteilige Einrechnung; die Summe ist Eingabe
@nicht-modelliert 20001470/p4/abs3: Begriff des Personenkomitees
@nicht-modelliert 20001470/p4/abs4: Beginn der öffentlichen Wahlwerbung ab dem Stichtag; das Datum der Wahl ist keine Eingabe -/
def grenzeEingehaltenMit (hoechst aussenHoechst gesamt aussen : Nat) : Option Bool :=
  if gesamt < aussen then none else some (decide (gesamt ≤ hoechst ∧ aussen ≤ aussenHoechst))

/-- Dieselbe Prüfung mit den Ausgangsbeträgen. -/
def grenzeEingehalten (gesamt aussen : Nat) : Option Bool :=
  grenzeEingehaltenMit hoechstsummeCent aussenHoechstCent gesamt aussen

/-- § 4 Abs 1 Satz 2: Ausgaben eines Wahlwerbers für die auf seine Person abgestimmte Wahlwerbung bleiben bis zu 5 000 Euro außer Betracht.
Die Funktion gibt den Teil zurück, der angerechnet wird (in Cent).
@key 20001470/p4/abs1/satz2 -/
def personenAnrechenbarCent (ausgabe : Nat) : Nat :=
  ausgabe - min ausgabe 500000

/-- § 11 Satz 2: Die valorisierten Beträge werden auf volle Euro gerundet; bis einschließlich 50 Cent ab, über 50 Cent auf.
Eingabe und Ergebnis in Cent; Rohwerte mit Bruchteilen eines Cents sind nicht erfasst. Beispiel: 1 250 Cent ergibt 1 200 Cent, 1 251 Cent ergibt 1 300 Cent.
@key 20001470/p11/t1/satz2
@nicht-modelliert 20001470/p11/t1/satz1: Valorisierung nach dem Index; der Index ist nicht Teil des Modells -/
def valorisiertRundetCent (cent : Nat) : Nat :=
  (cent + 49) / 100 * 100

/-- Die Valorisierungsrundung weicht vom ungerundeten valorisierten Wert um höchstens 50 Cent ab, in beide Richtungen (§ 11 Satz 2). -/
theorem valorisiert_nah (c : Nat) :
    valorisiertRundetCent c ≤ c + 50 ∧ c ≤ valorisiertRundetCent c + 50 := by
  unfold valorisiertRundetCent
  omega

/-- Nach der Rundung steht ein voller Euro-Betrag da (§ 11 Satz 2). -/
theorem valorisiert_ganze_euro (c : Nat) : valorisiertRundetCent c % 100 = 0 := by
  unfold valorisiertRundetCent
  omega

/-- Art der Spende nach § 5 Abs 2 (Satz 1 bis 3) und Abs 3. `beides` ist die Verbindung von neu antretend und nicht im Landtag vertreten:
der Text nennt zwei Faktoren und keine Regel für ihr Zusammentreffen. -/
inductive Spendenart where
  | gewoehnlich
  | neuAntretend
  | nichtImLandtag
  | beides
  | mandatarOderMitglied
  deriving DecidableEq, Repr

/-- § 5 Abs 2: Höchstbetrag je Spender und Kalenderjahr: `grund` (100 Euro in Cent) mal Faktor. Das Fünffache für neu antretende Parteien,
das Doppelte für nicht im Landtag vertretene Parteien bei zweckgewidmeten Spenden (`nichtImLandtag`). `beides` ist offen.
Annahme: `neuAntretend` gibt der Aufrufer an, wenn das Kalenderjahr der Spende das Wahljahr oder das Jahr davor ist.
`mandatarOderMitglied` (§ 5 Abs 3: der Partei zuordenbarer Mandatar oder zuordenbares Mitglied) ist fest 1 000 Euro.
@key 20001470/p5/abs2
@key 20001470/p5/abs3
@nicht-modelliert 20001470/p5/abs1: Verweis auf § 6 PartG (Spendenverbote); nur der Höchstbetrag ist geprüft
@nicht-modelliert 20001470/p5/abs4: ortsübliche Sachzuwendungen zählen nicht; die Summe ist Eingabe -/
def spendenHoechstCent (grund : Nat) : Spendenart → Ergebnis
  | .gewoehnlich => .cent grund
  | .neuAntretend => .cent (5 * grund)
  | .nichtImLandtag => .cent (2 * grund)
  | .beides => .offen
  | .mandatarOderMitglied => .cent 100000

/-- Ergebnis der Prüfung einer Spende gegen den Höchstbetrag. -/
inductive Einhaltung where
  | eingehalten
  | ueberschritten (um : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 2 und 3: Die Spendensumme eines Spenders im Kalenderjahr gegen den Höchstbetrag der Spendenart. Bei `beides` gilt die Lesart,
dass Satz 3 nur erhöht: bis zum Fünffachen eingehalten, darüber `offen`. -/
def spendeEinhaltungMit (grund : Nat) (art : Spendenart) (summe : Nat) : Einhaltung :=
  if summe ≤ grund then .eingehalten else
  match spendenHoechstCent grund art with
  | .cent h => if summe ≤ h then .eingehalten else .ueberschritten (summe - h)
  | _ => if art = .beides ∧ summe ≤ 5 * grund then .eingehalten else .offen

/-- Dieselbe Prüfung mit dem Ausgangsbetrag von 100 Euro. Bis 100 Euro hält jede Spende den Höchstbetrag ein;
die Verbote nach § 6 PartG (§ 5 Abs 1) sind nicht geprüft. -/
def spendeEinhaltung (art : Spendenart) (summe : Nat) : Einhaltung :=
  spendeEinhaltungMit 10000 art summe

example : jahresbetragCent 1100 100000 = 110000000 := by decide
example : anteilCent 110000000 2000 10000 = .cent 22000000 := by decide
example : anteilCent 100 1 3 = .offen := by decide
example : anteilCent 100 4 3 = .unmoeglich := by decide
example : rateCent 110000000 = .cent 27500000 := by decide
example : rateCent 1 = .offen := by decide
example : grenzeEingehalten 30000000 10000000 = some true := by decide
example : grenzeEingehalten 30000001 0 = some false := by decide
example : grenzeEingehalten 30000000 10000001 = some false := by decide
example : grenzeEingehalten 0 10000000 = none := by decide
example : grenzeEingehalten 10000000 10000000 = some true := by decide
example : personenAnrechenbarCent 500000 = 0 := by decide
example : personenAnrechenbarCent 500001 = 1 := by decide
example : valorisiertRundetCent 1250 = 1200 := by decide
example : valorisiertRundetCent 1251 = 1300 := by decide
example : spendeEinhaltung .gewoehnlich 10000 = .eingehalten := by decide
example : spendeEinhaltung .gewoehnlich 10001 = .ueberschritten 1 := by decide
example : spendeEinhaltung .neuAntretend 50000 = .eingehalten := by decide
example : spendeEinhaltung .nichtImLandtag 20001 = .ueberschritten 1 := by decide
example : spendeEinhaltung .beides 100 = .eingehalten := by decide
example : spendeEinhaltung .beides 20001 = .eingehalten := by decide
example : spendeEinhaltung .beides 50000 = .eingehalten := by decide
example : spendeEinhaltung .beides 50001 = .offen := by decide
example : spendeEinhaltung .mandatarOderMitglied 100001 = .ueberschritten 1 := by decide
example : spendeEinhaltungMit 20000 .gewoehnlich 20000 = .eingehalten := by decide

end AustrianLawLean.BgldParteienfoerderung
