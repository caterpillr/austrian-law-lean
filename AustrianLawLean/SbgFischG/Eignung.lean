import AustrianLawLean.SbgFischG.Fischkarte
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.SbgFischG.Novelle2027

/-!
# Salzburger Fischereigesetz 2002: Eignung, Gastfischerkarte, Verlängerung, Entziehung, Abgaben, Strafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026, § 15 (`LSB40023721`), § 16 (`LSB40023722`), § 17
(`LSB40023723`), § 18 (`LSB40004137`), § 19 (`LSB40004138`), § 20 (`LSB40004139`), § 43 (`LSB40023738`), § 50
(`LSB40011199`), § 51 (`LSB40023740`), § 55 (`LSB40004174`); Gesetzesnummer 20000203, LGBl Nr 81/2002.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 15 Abs 3 Z 2 und 3:** Ohne Karte dürfen fischen „Personen, die auf Grund einer Behinderung nicht in der Lage sind, den
  Nachweis der fischereifachlichen Eignung zu erbringen, und sich in Begleitung eines entscheidungsfähigen volljährigen
  Fischereiausübungsberechtigten befinden“ und „Personen während des Unterrichtes im Rahmen ihrer schulischen oder beruflichen
  Ausbildung, sofern der anwesende Ausbildner ein entscheidungsfähiger volljähriger Fischereiausübungsberechtigter ist“.
* **§ 16 Abs 1:** Gastfischerkarten gelten „für einen Tag (24 Stunden ab Geltungsbeginn), einer Woche oder zwei Wochen“, die
  für Angelteiche „für einen Kalendertag“.
* **§ 16 Abs 5:** Gastfischerkarten dürfen nur für Personen ausgegeben werden, „die das 12. Lebensjahr vollendet haben“.
* **§ 17 Abs 1:** Nachweis bei der erstmaligen Bewerbung durch eines von vier Zeugnissen (Fischerprüfung, Facharbeiter,
  Meister in der Fischereiwirtschaft, einschlägiges Hochschulstudium); erstmals bewirbt sich auch, wer keine Karte „innerhalb
  der letzten fünf Jahre vor Inkrafttreten dieses Gesetzes“ nachweisen kann.
* **§ 55 Abs 4:** Alte Prüfungszeugnisse des Landesfischereiverbandes „gelten als Prüfungsnachweis gemäß § 17“.
* **§ 18 Abs 4:** „Die Prüfung kann ab Vollendung des 11. Lebensjahres abgelegt werden.“
* **§ 19 Abs 1:** Die Geltungsdauer „verlängert sich jeweils um ein Kalenderjahr oder dessen restliche Dauer“, wenn die
  Fischereiumlage für das Jahr eingezahlt wird.
* **§ 20 Abs 1:** Bei der Entziehung darf „eine Dauer von zwei Kalenderjahren nicht unterschritten werden“.
* **§ 43 Abs 3 Z 3 und Abs 6:** Der Betrag je Gastfischerkarte reicht „bis zur Höhe des Grundbetrages“ (Woche oder zwei
  Wochen) bzw. „bis zur Höhe von 50 % des Grundbetrages“ (ein Tag); der pauschalierte Kostenersatz beträgt „10 % des
  einzutreibenden Betrages, mindestens jedoch 8 €“.
* **§ 50 Abs 3 und 4:** Die Fischereiabgabe beträgt 10 % der Fischereiumlage; Erklärung und Zahlung „bis zum 15. Juli des
  folgenden Jahres“.
* **§ 51 Abs 1 und 2:** „mit einer Geldstrafe bis zu 5.000 € zu bestrafen“; „Ersatzfreiheitsstrafe bis zu einer Woche“; „Auch
  der Versuch ist strafbar.“

## Geltungsbeginn

Das Gesetz trat am 1. Jänner 2003 in Kraft (§ 55 Abs 1). §§ 18 bis 20 gelten in dieser Fassung seit damals, §§ 15 bis 17, 43
und 51 seit 24. März 2020, § 50 seit 1. Jänner 2010. Die Vorfassungen zum 23. März 2020: § 16 Abs 1 Z 3 nannte für
Angelteiche 24 Stunden ab Geltungsbeginn statt eines Kalendertages; § 17 Abs 1 kannte nur drei Zeugnisse (kein
Hochschulstudium). `teichkarteGueltig`, `wochenkarteGueltig`, `eignungSbg`, `hoechststrafeSbgCent` und
`ersatzfreiheitsstrafeHoechstTage` geben davor `offen` bzw. `none`, `jahreskarteGueltig` vor 2003 `none`. Die übrigen
Funktionen haben keinen Stichtag und rechnen den Text der gelesenen Fassung; für frühere Sachverhalte (§§ 15, 16 Abs 5, 43
vor dem 24. März 2020, § 50 vor 2010, §§ 18 bis 20 vor 2003) sind sie nicht zu verwenden.

## Rechtsprechung

Abfragen am 25. Dezember 2026 (Norm ‚Slbg FischereiG 2002‘ §§ 17, 20, 51 bei VwGH und LVwG; Volltext ‚Gastfischerkarte‘,
‚Fischerprüfung‘, ‚Fischerkarte UND Entziehung‘): keine Entscheidung zu den hier modellierten Regeln.

## Befunde

* **Gastkarte mit 12, Prüfung mit 11 (`gastSbg_ab_zwoelf_nicht_pruefung`):** Die Prüfung kann man ein Jahr vor dem Alter für
  die Karte ablegen.
* **Die Tageskarte rechnet in Stunden, die Teichkarte in Tagen (`tageskarte_gdw`, `teichkarte_gdw`, ausgewiesen):** Eine um 18 Uhr beginnende
  Tageskarte reicht in den nächsten Tag, eine Teichkarte nicht.
* **Wochenkarte: der letzte Tag ist offen (`wochenkarte_letzter_tag`):** Das Gesetz sagt nur „Geltung für … einer Woche“.
* **Entziehung: nie unter zwei Kalenderjahren (`entziehungsdauer_unter_zwei`):** Ab zwei entscheidet die Behörde nach dem
  Verhalten; ob das Jahr der Entziehung mitzählt, ist offen (`neueKarte_jahre`, ausgewiesen).
* **Kostenersatz (`kostenersatz_grenze`, ausgewiesen):** Unter 80 Euro Rückstand sind es immer 8 Euro, darüber 10 %.

**Lesarten:** § 17 Abs 1: Wer keine Karte aus 1998 bis 2002 nachweist, bewirbt sich ‚auch‘ erstmals. Wörtlich träfe das auch
jemanden, dem schon nach diesem Gesetz eine Karte ausgestellt wurde; nach dem Zweck (‚erstmalige Bewerbung‘) nicht. Dort
antwortet `erstmalig` `offen`. Eine abgewiesene Bewerbung ist keine Ausstellung. ‚Kalenderjahr‘ der Jahreskarte (§ 16 Abs 1 Z 1) ist das Jahr, für das die Umlage gezahlt ist. Eine Zahlung im Lauf
des Jahres wirkt für dessen restliche Dauer ab dem Zahlungstag. Für die Zahlungsfrist des § 50 Abs 4 gilt § 210 Abs 3 BAO
(Verschiebung auf den nächsten Werktag, dieselben freien Tage wie `fristendeAvg33`).

## Nicht modelliert

* § 15 Abs 2 (Erlaubnis des Bewirtschafters), Abs 5 (Elektrobefischung); § 16 Abs 2 (Zuständigkeit); § 17 Abs 2 Z 3 und 4
  (im Ausland erworbene Qualifikationen, nur als `anerkannt`), Abs 3 (Übersetzung); § 18 Abs 1, 3 und 5.
* § 19 Abs 2 (Auskunft); § 20 Abs 1 Voraussetzung der Entziehung (Wertung über das Verhalten), Zuständigkeit und Mitteilung;
  § 50 Abs 3 (Höhe, 10 % der Umlage); § 43 Abs 3 Z 1 und 2, Abs 4, 5 und 7.
* Die Tatbestände des § 51 Abs 1 im Einzelnen (nur der gemeinsame Rahmen), § 52 (Verfall), das Verwaltungsstrafrecht (VStG,
  etwa Verfolgungsverjährung und Strafmündigkeit).

## Fassung ab 1. Jänner 2027 (LGBl. Nr. 133/2026)

§ 16 (`LSB40032285`), § 19 (`LSB40032287`), § 20 (`LSB40032288`): Die Jahresfischerkarte gilt auch im Jänner des Folgejahres
(`januarNachlauf`, `jahreskarteGueltig`; Jänner 2027 mit der Zahlung für 2026: `offen`). § 51 (`LSB40032306`) fasst
Tatbestände neu, die Strafrahmen bleiben. § 17 (`LSB40032286`) nennt die Zeugnisse nach dem LFBAG 2024 und nicht mehr
die Ausbildung in einem anderen Bundesland nach einem Ausführungsgesetz (`eignungSbg`, `nurBisher`: ab 2027 `offen`).

-/

-- Modultabelle: Fischereigesetz 2002 §§ 15 bis 20, 43, 50, 51 (Eignung, Gastkarte, Verlängerung, Entziehung, Abgaben, Strafen) | `gastSbg_ab_zwoelf_nicht_pruefung`, `eignungSbg_altes_zeugnis`, `gastErwerbSbg_entzogen`

namespace AustrianLawLean.SbgFischG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## § 15 Abs 3 Z 2 und 3: ohne Karte -/

/-- § 15 Abs 3 Z 2 und Z 3 in der gelesenen Fassung (seit 24. März 2020, ohne Stichtag): Darf ohne gültige Fischerkarte gefischt werden? `begleiterBerechtigt` heißt: entscheidungsfähiger
volljähriger Fischereiausübungsberechtigter (bei Z 3 der anwesende Ausbildner). Z 1 rechnet `fischenSbg`. -/
def ohneKarteZ2Z3 (behindertOhneNachweisfaehigkeit imUnterricht begleiterBerechtigt : Bool) : Bool :=
  begleiterBerechtigt && (behindertOhneNachweisfaehigkeit || imUnterricht)

/-- § 15 Abs 3 Z 2 und 3: Ohne berechtigte Begleitung oder Ausbildner trägt keine der beiden Ziffern. -/
theorem ohneKarteZ2Z3_ohne_begleitung (b u : Bool) : ohneKarteZ2Z3 b u false = false := by simp [ohneKarteZ2Z3]

example : ohneKarteZ2Z3 true true false = false := ohneKarteZ2Z3_ohne_begleitung _ _

example : ohneKarteZ2Z3 true false true = true := by decide
example : ohneKarteZ2Z3 false true true = true := by decide
example : ohneKarteZ2Z3 false false true = false := by decide

/-! ## § 16 Abs 5, § 18 Abs 4: Alter -/

/-- § 16 Abs 5: Ist die Person alt genug für eine Gastfischerkarte? Notwendige Bedingung; das Bewirtschaftungsermessen ist
nicht geprüft, ebenso wenig die Sperre während einer Entziehung (§ 20 Abs 1, `gastErwerbSbg`). -/
def gastAlterErfuellt (geb tag : Datum) : Bool := Datum.vollendetAmAnfang geb tag 12

/-- §§ 16 Abs 5, 20 Abs 1 und 2 lit c: Darf für die Person am Tag `tag` eine Gastfischerkarte ausgegeben werden? Die
Ausgabe ist nur „im Rahmen der ordnungsgemäßen Bewirtschaftung des Fischwassers“ zulässig (`bewirtschaftungZulaesst`,
Wertung), nur ab dem 12. Lebensjahr, nicht während der Entziehung einer Jahresfischerkarte (`entziehungLaeuft`) und nicht,
wenn das Ehrengericht das Recht auf Ausstellung einer Fischerkarte aberkannt hat (`aberkannt`; die Gastfischerkarte ist eine
Fischerkarte, § 16 Abs 1). Vor dem 24. März 2020 `offen`. -/
def gastErwerbSbg (geb tag : Datum) (bewirtschaftungZulaesst entziehungLaeuft : Wertung) (aberkannt : Bool) : Wertung :=
  if sbgVorStand tag then offen
  else und (ofBool (gastAlterErfuellt geb tag && !aberkannt)) (und bewirtschaftungZulaesst (nicht entziehungLaeuft))

/-- § 20 Abs 1: Während der Entziehung kann man auch keine Gastfischerkarte erwerben. -/
theorem gastErwerbSbg_entzogen (geb tag : Datum) (w : Wertung) (a : Bool) (h : sbgVorStand tag = false) :
    gastErwerbSbg geb tag w ja a = nein := by
  simp only [gastErwerbSbg, h, Bool.false_eq_true, ↓reduceIte]
  cases gastAlterErfuellt geb tag <;> cases a <;> cases w <;> rfl

/-- § 20 Abs 2 lit c: Nach der Aberkennung durch das Ehrengericht wird keine Gastfischerkarte ausgegeben. -/
theorem gastErwerbSbg_aberkannt (geb tag : Datum) (w e : Wertung) (h : sbgVorStand tag = false) :
    gastErwerbSbg geb tag w e true = nein := by
  simp only [gastErwerbSbg, h, Bool.false_eq_true, ↓reduceIte, Bool.not_true, Bool.and_false, ofBool]
  cases w <;> cases e <;> rfl

example : gastErwerbSbg ⟨1990, 1, 1⟩ ⟨2026, 5, 15⟩ ja ja false = nein := gastErwerbSbg_entzogen _ _ _ _ (by decide)
example : gastErwerbSbg ⟨1990, 1, 1⟩ ⟨2026, 5, 15⟩ ja nein false = ja := by decide
example : gastErwerbSbg ⟨1990, 1, 1⟩ ⟨2026, 5, 15⟩ ja offen false = offen := by decide
example : gastErwerbSbg ⟨1990, 1, 1⟩ ⟨2026, 5, 15⟩ offen nein false = offen := by decide
example : gastErwerbSbg ⟨1990, 1, 1⟩ ⟨2026, 5, 15⟩ nein nein false = nein := by decide
example : gastErwerbSbg ⟨1990, 1, 1⟩ ⟨2026, 5, 15⟩ ja nein true = nein := gastErwerbSbg_aberkannt _ _ _ _ (by decide)
example : gastErwerbSbg ⟨2020, 1, 1⟩ ⟨2026, 5, 15⟩ ja nein false = nein := by decide
example : gastErwerbSbg ⟨1990, 1, 1⟩ ⟨2020, 3, 23⟩ ja nein false = offen := by decide

/-- § 18 Abs 4: Kann die Prüfung am Tag `tag` abgelegt werden? -/
def pruefungsalterErfuellt (geb tag : Datum) : Bool := Datum.vollendetAmAnfang geb tag 11

/-- § 18 Abs 4, § 16 Abs 5: Am 11. Geburtstag darf man die Prüfung ablegen, bekommt aber noch keine Gastfischerkarte. -/
theorem gastSbg_ab_zwoelf_nicht_pruefung :
    pruefungsalterErfuellt ⟨2015, 5, 15⟩ ⟨2026, 5, 15⟩ = true ∧ gastAlterErfuellt ⟨2015, 5, 15⟩ ⟨2026, 5, 15⟩ = false := by
  decide

example : gastAlterErfuellt ⟨2014, 5, 15⟩ ⟨2026, 5, 15⟩ = true := by decide
example : gastAlterErfuellt ⟨2014, 5, 15⟩ ⟨2026, 5, 14⟩ = false := by decide
example : pruefungsalterErfuellt ⟨2015, 5, 15⟩ ⟨2026, 5, 14⟩ = false := by decide

/-- § 18 Abs 2: Eine Prüfungskommission hat drei Mitglieder und entscheidet mit Stimmenmehrheit. -/
def pruefungBestanden (jaStimmen : Nat) : Option Bool := if jaStimmen ≤ 3 then some (decide (2 ≤ jaStimmen)) else none

/-- § 18 Abs 2: Bei drei Mitgliedern braucht es zwei Stimmen; mehr als drei Stimmen gibt es nicht. -/
theorem pruefungBestanden_gdw (n : Nat) : pruefungBestanden n = some true ↔ n = 2 ∨ n = 3 := by
  unfold pruefungBestanden
  split <;> simp <;> omega

example : pruefungBestanden 1 = some false := by decide
example : pruefungBestanden 4 = none := by decide

/-! ## § 16 Abs 1: Geltungsdauer der Gastfischerkarten -/

/-- § 16 Abs 1 Z 2: Tageskarte, „24 Stunden ab Geltungsbeginn“. Zeiten sind Minuten ab einem gemeinsamen Nullpunkt
(Minute 0 ist Mitternacht eines Tages). -/
def tageskarteGueltig (beginnMinute minute : Nat) : Bool := decide (beginnMinute ≤ minute ∧ minute < beginnMinute + 1440)

/-- § 16 Abs 1 Z 2: Die Tageskarte gilt 24 Stunden ab Geltungsbeginn (ausgewiesen: entfaltet die Definition). -/
theorem tageskarte_gdw (b s : Nat) : tageskarteGueltig b s = true ↔ b ≤ s ∧ s - b < 1440 := by
  simp [tageskarteGueltig]; omega

/-- § 16 Abs 1 Z 3: die Karte für Angelteiche gilt für einen Kalendertag; vor dem 24. März 2020 `offen` (damals 24 Stunden). -/
def teichkarteGueltig (kartentag tag : Datum) : Wertung :=
  if sbgVorStand kartentag then offen else ofBool (kartentag == tag)

/-- § 16 Abs 1 Z 3: Die Teichkarte gilt genau am Kartentag (ausgewiesen: entfaltet die Definition). -/
theorem teichkarte_gdw (k t : Datum) (h : sbgVorStand k = false) : teichkarteGueltig k t = ja ↔ k = t := by
  simp only [teichkarteGueltig, h, Bool.false_eq_true, ↓reduceIte]
  by_cases he : k = t
  · subst he; simp [ofBool]
  · have hf : (k == t) = false := by simpa using he
    simp [ofBool, he, hf]

/-- § 16 Abs 1 Z 2: Wochen- (`wochen = 1`) oder Zweiwochenkarte (`wochen = 2`), ab dem Tag `beginn`. Die Tage davor `ja`,
der gleichnamige Wochentag danach `offen`, sonst `nein` (Beginn vor dem 24. März 2020: `offen`); andere Zahlen kennt das Gesetz nicht. -/
def wochenkarteGueltig (wochen : Nat) (beginn tag : Datum) : Option Wertung :=
  if wochen == 1 || wochen == 2 then
    some (if sbgVorStand beginn then offen
      else if Datum.lt tag beginn then nein
      else if Datum.lt tag (Datum.plusTage beginn (7 * wochen)) then ja
      else if tag == Datum.plusTage beginn (7 * wochen) then offen
      else nein)
  else none

/-- § 16 Abs 1 Z 2: Eine Wochenkarte ab 1. Juni 2026 deckt den 7. Juni, der 8. ist offen, der 9. nicht. -/
theorem wochenkarte_letzter_tag :
    wochenkarteGueltig 1 ⟨2026, 6, 1⟩ ⟨2026, 6, 7⟩ = some ja ∧
    wochenkarteGueltig 1 ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ = some offen ∧
    wochenkarteGueltig 1 ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ = some nein := by
  decide +kernel

/-- § 16 Abs 1 Z 2: Andere Dauern als eine oder zwei Wochen sind keine Gastfischerkarte. -/
theorem wochenkarte_andere (n : Nat) (h1 : n ≠ 1) (h2 : n ≠ 2) (b t : Datum) : wochenkarteGueltig n b t = none := by
  simp [wochenkarteGueltig, h1, h2]

-- Beginn 18:30 (Minute 1110): bis 18:29 des nächsten Tages.
example : tageskarteGueltig 1110 2549 = true := (tageskarte_gdw _ _).2 (by decide)
example : tageskarteGueltig 1110 2550 = false := by decide
example : tageskarteGueltig 1110 1109 = false := by decide
example : teichkarteGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = ja := (teichkarte_gdw _ _ (by decide)).2 rfl
example : pruefungBestanden 2 = some true := (pruefungBestanden_gdw _).2 (Or.inl rfl)
example : teichkarteGueltig ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = nein := by decide
example : teichkarteGueltig ⟨2020, 3, 23⟩ ⟨2020, 3, 23⟩ = offen := by decide
example : wochenkarteGueltig 2 ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ = some ja := by decide +kernel
example : wochenkarteGueltig 1 ⟨2020, 3, 23⟩ ⟨2020, 3, 23⟩ = some offen := by decide
example : wochenkarteGueltig 3 ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ = none := wochenkarte_andere _ (by decide) (by decide) _ _

/-! ## § 17: fischereifachliche Eignung -/

/-- § 17 Abs 1: die vier Zeugnisse. -/
inductive Zeugnis where
  /-- Z 1: Fischerprüfung nach § 18. -/
  | fischerpruefung
  /-- Z 2: Facharbeiter in der Fischereiwirtschaft. -/
  | facharbeiter
  /-- Z 3: Meister in der Fischereiwirtschaft. -/
  | meister
  /-- Z 4: einschlägiges Hochschulstudium (seit 24. März 2020 im Text). -/
  | hochschulstudium
  deriving DecidableEq, Repr

/-- § 17 Abs 1 letzter Satz: Ist es eine erstmalige Bewerbung? `kartenjahre` sind die nachgewiesenen Jahre mit gültiger
Jahresfischerkarte, `schonAusgestellt` eine frühere Ausstellung nach diesem Gesetz. Mit Karte aus den fünf Jahren 1998 bis
2002 `nein`; sonst `ja`, nach früherer Ausstellung `offen` (Lesart im Kopf). Eine Karte ab 2003 ohne Ausstellung nach diesem
Gesetz ist eine widersprüchliche Eingabe: `offen`. -/
def erstmalig (schonAusgestellt : Bool) (kartenjahre : List Nat) : Wertung :=
  if kartenjahre.any (fun j => decide (1998 ≤ j ∧ j ≤ 2002)) then nein
  else if schonAusgestellt || kartenjahre.any (fun j => decide (2003 ≤ j)) then offen else ja

/-- § 17 Abs 1, 2 und § 55 Abs 4: Gilt die Eignung als nachgewiesen (oder ist kein Nachweis verlangt)? `erst` ist die
erstmalige Bewerbung, `altesZeugnis` ein Prüfungszeugnis des Landesfischereiverbandes aus der Zeit vor dem Gesetz,
`anerkannt` eine nach § 17 Abs 2 anerkannte Qualifikation. `nurBisher`: ein Nachweis, den nur die Fassung vor LGBl.
Nr. 133/2026 nennt (Zeugnis nach der LFBAO 1991, § 17 Abs 1 Z 2 und 3; Ausbildung in einem anderen Bundesland nach einem
Ausführungsgesetz, § 17 Abs 2 Z 2); ab 2027 `offen`, Übergangsrecht im LFBAG 2024 ist nicht geprüft. Bei `zeugnis` meinen
`facharbeiter` und `meister` das Zeugnis nach der für den Tag geltenden Fassung. Vor dem 24. März 2020 `offen`. -/
def eignungSbg (tag : Datum) (erst : Wertung) (zeugnis : Option Zeugnis) (altesZeugnis anerkannt nurBisher : Bool) :
    Wertung :=
  if sbgVorStand tag then offen
  else oder (nicht erst) (if zeugnis.isSome || altesZeugnis || anerkannt then ja
    else if nurBisher then (if Datum.lt tag novelle2027 then ja else offen) else nein)

/-- § 17 Abs 1: Wer erstmals bewirbt, ohne Zeugnis, alten Nachweis oder Anerkennung, hat die Eignung nicht nachgewiesen. -/
theorem eignungSbg_ohne_nachweis (tag : Datum) (h : sbgVorStand tag = false) :
    eignungSbg tag ja none false false false = nein := by
  simp [eignungSbg, h, nicht, oder]

/-- § 55 Abs 4: Ein altes Prüfungszeugnis des Landesfischereiverbandes genügt. -/
theorem eignungSbg_altes_zeugnis (tag : Datum) (h : sbgVorStand tag = false) (e : Wertung) (z : Option Zeugnis) (a b : Bool) :
    eignungSbg tag e z true a b = ja := by
  cases e <;> simp [eignungSbg, h, nicht, oder]

example : erstmalig false [] = ja := by decide
example : erstmalig false [1997] = ja := by decide
example : erstmalig false [1998] = nein := by decide
example : erstmalig false [2002] = nein := by decide
example : erstmalig false [2003] = offen := by decide
example : erstmalig true [] = offen := by decide
example : eignungSbg ⟨2026, 5, 1⟩ (erstmalig false []) (some .hochschulstudium) false false false = ja := by decide
example : eignungSbg ⟨2026, 5, 1⟩ (erstmalig true []) none false false false = offen := by decide
example : eignungSbg ⟨2026, 5, 1⟩ (erstmalig false [2000]) none false false false = ja := by decide
example : eignungSbg ⟨2020, 3, 23⟩ ja (some .fischerpruefung) false false false = offen := by decide
example : eignungSbg ⟨2026, 5, 1⟩ ja none false false false = nein := eignungSbg_ohne_nachweis _ (by decide)
example : eignungSbg ⟨2026, 5, 1⟩ ja none true false false = ja := eignungSbg_altes_zeugnis _ (by decide) _ _ _ _
example : eignungSbg ⟨2026, 12, 31⟩ ja none false false true = ja := by decide
example : eignungSbg ⟨2027, 1, 1⟩ ja none false false true = offen := by decide

/-! ## §§ 19, 20: Verlängerung, Ungültigwerden, Entziehung -/

/-- Eine Jahresfischerkarte mit ihrer Geschichte. -/
structure Jahreskarte where
  /-- Tag der Ausstellung. Die Karte kann für das folgende Jahr schon im Vorjahr ausgestellt werden (§ 16 Abs 4). -/
  ausgestellt : Datum
  /-- Erstes Kalenderjahr, für das die Karte ausgestellt wurde (§ 16 Abs 3 lit d: Umlage gezahlt). -/
  erstesJahr : Nat
  /-- Die Zahlungen der Fischereiumlage: das Jahr, für das gezahlt wurde, und der Zahltag. -/
  umlagen : List (Nat × Datum)
  /-- § 20 Abs 2 lit b: Eintragungen unkenntlich, Lichtbild fehlt oder Beschädigungen. -/
  beschaedigt : Bool
  /-- § 20 Abs 2 lit c: das Ehrengericht hat das Recht auf Ausstellung aberkannt. -/
  aberkannt : Bool
  /-- § 20 Abs 1: die Karte ist entzogen. -/
  entzogen : Bool

/-- § 19 Abs 1: Ist für das Kalenderjahr des Tages `tag` die Umlage bis zu diesem Tag gezahlt? -/
def umlageGezahlt (umlagen : List (Nat × Datum)) (tag : Datum) : Bool :=
  umlagen.any (fun z => z.1 == tag.jahr && Datum.le z.2 tag)

/-- Liegt zwischen dem ersten Jahr der Karte und dem Jahr von `tag` ein Jahr ohne rechtzeitige Zahlung (im Jahr selbst oder
davor)? -/
def jahrAusgelassen (k : Jahreskarte) (jahr : Nat) : Bool :=
  (List.range' k.erstesJahr (jahr - k.erstesJahr)).any (fun y => !k.umlagen.any (fun z => z.1 == y && decide (z.2.jahr ≤ y)))

/-- § 16 Abs 1 Z 1 in der Fassung LGBl. Nr. 133/2026 (`LSB40032285`): Die Karte gilt „für das betreffende Kalenderjahr und
den Monat Jänner des Folgejahres“. Trägt am Tag `tag` die Umlage des Vorjahres noch? Nur im Jänner ab 2027. -/
def januarNachlauf (k : Jahreskarte) (tag : Datum) : Bool :=
  !Datum.lt tag novelle2027 && tag.monat == 1 && decide (k.erstesJahr + 1 ≤ tag.jahr)
    && k.umlagen.any (fun z => z.1 + 1 == tag.jahr && Datum.le z.2 tag)

/-- §§ 16 Abs 1, 19, 20: Ist die Jahresfischerkarte am Tag `tag` gültig? Vor dem Ausstellungstag und vor dem ersten Jahr
nicht; das Jahr setzt die bis zum Tag gezahlte Umlage voraus (§§ 16 Abs 3 lit d, 19 Abs 1), ab 2027 trägt die Umlage auch
den folgenden Jänner (`januarNachlauf`). Für den Jänner 2027 mit der Zahlung für 2026 `offen`: Die Karte 2026 galt nach altem
Recht für ein Kalenderjahr, und die Novelle hat keine Übergangsbestimmung. Ob eine Karte, für die ein ganzes Jahr nichts
gezahlt wurde, durch eine spätere Zahlung wieder gilt, lassen § 19 Abs 1 und § 20 Abs 2 lit a offen. `none` vor 2003. -/
def jahreskarteGueltig (k : Jahreskarte) (tag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨2003, 1, 1⟩ then none
  else if !(Datum.le k.ausgestellt tag && decide (k.erstesJahr ≤ tag.jahr) && !k.beschaedigt
      && !k.aberkannt && !k.entzogen) then some nein
  else if umlageGezahlt k.umlagen tag then (if jahrAusgelassen k tag.jahr then some offen else some ja)
  else if januarNachlauf k tag then
    (if tag.jahr == 2027 || jahrAusgelassen k tag.jahr then some offen else some ja)
  else some nein

/-- § 19 Abs 1: Ohne gezahlte Umlage für das Jahr und ohne Nachlauf aus dem Vorjahr ist die Karte nie gültig. -/
theorem jahreskarte_ohne_umlage (k : Jahreskarte) (tag : Datum) (h0 : Datum.lt tag ⟨2003, 1, 1⟩ = false)
    (h : umlageGezahlt k.umlagen tag = false) (hn : januarNachlauf k tag = false) :
    jahreskarteGueltig k tag = some nein := by
  simp [jahreskarteGueltig, h0, h, hn]

/-- § 20 Abs 1 und 2: Beschädigung, Aberkennung und Entziehung schließen die Gültigkeit an jedem Tag aus. -/
theorem jahreskarte_ungueltig (k : Jahreskarte) (tag : Datum) (h0 : Datum.lt tag ⟨2003, 1, 1⟩ = false)
    (h : (k.beschaedigt || k.aberkannt || k.entzogen) = true) : jahreskarteGueltig k tag = some nein := by
  have : (Datum.le k.ausgestellt tag && decide (k.erstesJahr ≤ tag.jahr) && !k.beschaedigt
      && !k.aberkannt && !k.entzogen) = false := by
    revert h
    cases k.beschaedigt <;> cases k.aberkannt <;> cases k.entzogen <;> simp
  simp [jahreskarteGueltig, h0, this]

/-- Am 2. Mai 2026 ausgestellte Karte für 2026, Umlage für 2026 im Dezember 2025 gezahlt, für 2027 am 15. März 2027. -/
def musterKarte : Jahreskarte :=
  { ausgestellt := ⟨2026, 5, 2⟩, erstesJahr := 2026,
    umlagen := [(2026, ⟨2025, 12, 10⟩), (2027, ⟨2027, 3, 15⟩), (2029, ⟨2029, 1, 10⟩)], beschaedigt := false,
    aberkannt := false, entzogen := false }

example : jahreskarteGueltig musterKarte ⟨2026, 6, 1⟩ = some ja := by decide
-- Die Umlage für 2027 erst 2028 gezahlt: Der Jänner 2028 ist `offen`, nicht `ja`.
example : jahreskarteGueltig ⟨⟨2026, 5, 2⟩, 2026, [(2026, ⟨2026, 1, 5⟩), (2027, ⟨2028, 1, 10⟩)], false, false, false⟩
    ⟨2028, 1, 15⟩ = some offen := by decide
example : jahreskarteGueltig musterKarte ⟨2026, 2, 1⟩ = some nein := by decide
example : jahreskarteGueltig musterKarte ⟨2026, 5, 1⟩ = some nein := by decide
example : jahreskarteGueltig musterKarte ⟨2026, 5, 2⟩ = some ja := by decide
example : jahreskarteGueltig musterKarte ⟨2025, 12, 20⟩ = some nein := by decide
example : jahreskarteGueltig musterKarte ⟨2028, 6, 1⟩ = some nein :=
  jahreskarte_ohne_umlage _ _ (by decide) (by decide) (by decide)
example : jahreskarteGueltig { musterKarte with aberkannt := true } ⟨2026, 6, 1⟩ = some nein :=
  jahreskarte_ungueltig _ _ (by decide) (by decide)
example : jahreskarteGueltig musterKarte ⟨2026, 12, 31⟩ = some ja := by decide
example : jahreskarteGueltig musterKarte ⟨2027, 3, 14⟩ = some nein := by decide
example : jahreskarteGueltig musterKarte ⟨2027, 3, 15⟩ = some ja := by decide
-- Eine Zahlung im Jahr selbst füllt das Jahr.
example : jahreskarteGueltig { musterKarte with umlagen := [(2026, ⟨2026, 1, 10⟩), (2027, ⟨2027, 3, 15⟩)] } ⟨2027, 6, 1⟩ = some ja := by
  decide
-- 2028 wurde nichts gezahlt: die Zahlung für 2029 lässt die Geltung offen.
example : jahreskarteGueltig musterKarte ⟨2029, 6, 1⟩ = some offen := by decide
example : jahreskarteGueltig { musterKarte with entzogen := true } ⟨2027, 6, 1⟩ = some nein := by decide
example : jahreskarteGueltig { musterKarte with beschaedigt := true } ⟨2027, 6, 1⟩ = some nein := by decide
example : jahreskarteGueltig musterKarte ⟨2002, 6, 1⟩ = none := by decide
-- Jänner 2028 ohne Zahlung für 2028: die Umlage 2027 trägt noch; im Februar nicht mehr.
example : jahreskarteGueltig musterKarte ⟨2028, 1, 31⟩ = some ja := by decide
example : jahreskarteGueltig musterKarte ⟨2028, 2, 1⟩ = some nein := by decide
-- Jänner 2027 mit der Zahlung für 2026: Übergang offen.
example : jahreskarteGueltig musterKarte ⟨2027, 1, 15⟩ = some offen := by decide
-- Vor der Novelle trug die Zahlung für 2025 den Jänner 2026 nicht.
example : jahreskarteGueltig ⟨⟨2025, 1, 5⟩, 2025, [(2025, ⟨2025, 1, 5⟩)], false, false, false⟩ ⟨2026, 1, 15⟩ = some nein := by
  decide
example : jahreskarteGueltig { musterKarte with entzogen := true } ⟨2028, 1, 15⟩ = some nein := by decide

/-- § 20 Abs 1: Ist eine Entziehung für `jahre` Kalenderjahre unterschritten? `nein` unter zwei Jahren; ab zwei hängt die
Dauer davon ab, dass keine Bedenken gegen die neuerliche Ausstellung mehr bestehen: `offen`. -/
def entziehungsdauerAusreichend (jahre : Nat) : Wertung := if jahre < 2 then nein else offen

/-- § 20 Abs 1: Unter zwei Kalenderjahren ist keine Dauer ausreichend. -/
theorem entziehungsdauer_unter_zwei (j : Nat) (h : j < 2) : entziehungsdauerAusreichend j = nein := by
  simp [entziehungsdauerAusreichend, h]

/-- § 20 Abs 1: Frühestes Jahr für eine neue Karte nach einer im Jahr `jahr` verfügten Entziehung für `dauer`
Kalenderjahre: Es ist offen, ob das Jahr der Entziehung mitzählt, daher ein frühestes und ein spätestes erstes Jahr. -/
def neueKarteFruehestens (jahr dauer : Nat) : Nat × Nat := (jahr + dauer, jahr + dauer + 1)

/-- § 20 Abs 1: Bei mindestens zwei Jahren Dauer ist die neue Karte nie vor dem zweiten Folgejahr möglich (ausgewiesen:
folgt unmittelbar aus der Definition). -/
theorem neueKarte_jahre (jahr dauer : Nat) (h : 2 ≤ dauer) : jahr + 2 ≤ (neueKarteFruehestens jahr dauer).1 := by
  simp [neueKarteFruehestens]; omega

example : entziehungsdauerAusreichend 1 = nein := entziehungsdauer_unter_zwei _ (by decide)
example : wochenkarteGueltig 3 ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = none := wochenkarte_andere _ (by decide) (by decide) _ _
example : entziehungsdauerAusreichend 2 = offen := by decide
example : neueKarteFruehestens 2026 2 = (2028, 2029) := by decide
example : 2028 ≤ (neueKarteFruehestens 2026 3).1 := neueKarte_jahre 2026 3 (by decide)

/-! ## §§ 43, 50: Umlage, Kostenersatz, Fischereiabgabe -/

/-- § 43 Abs 3 Z 3: Hält sich der Betrag je Gastfischerkarte im Rahmen? Wochen- oder Zweiwochenkarte bis zum Grundbetrag,
Tageskarte bis zu 50 %. Beträge in Cent. -/
def gastbetragZulaessig (tageskarte : Bool) (betragCent grundbetragCent : Nat) : Bool :=
  if tageskarte then decide (2 * betragCent ≤ grundbetragCent) else decide (betragCent ≤ grundbetragCent)

/-- § 43 Abs 3 Z 3: Was für eine Tageskarte zulässig ist, ist es auch für eine Wochenkarte. -/
theorem gastbetrag_tag_folgt_woche (b g : Nat) (h : gastbetragZulaessig true b g = true) :
    gastbetragZulaessig false b g = true := by
  simp [gastbetragZulaessig] at h ⊢; omega

/-- § 43 Abs 6: pauschalierter Kostenersatz in Zehntelcent (10 % des einzutreibenden Betrages in Cent ist genau der Betrag
in Zehntelcent), mindestens 8 Euro. -/
def kostenersatzZehntelCent (betragCent : Nat) : Nat := max betragCent 8000

/-- § 43 Abs 6: Bis 80 Euro Rückstand sind es 8 Euro, darüber 10 % (ausgewiesen: entfaltet die Definition). -/
theorem kostenersatz_grenze (b : Nat) : (b ≤ 8000 → kostenersatzZehntelCent b = 8000) ∧
    (8000 ≤ b → kostenersatzZehntelCent b = b) := by
  unfold kostenersatzZehntelCent; omega

/-- § 50 Abs 4: Ende der Frist für Erklärung und Zahlung der Abgabe für das Kalenderjahr `jahr`: 15. Juli des Folgejahres,
an einem freien Tag am nächsten Werktag (§ 210 Abs 3 BAO, Lesart im Kopf). -/
def abgabefrist (jahr : Nat) : Datum := fristendeAvg33 ⟨jahr + 1, 7, 15⟩

example : gastbetragZulaessig true 500 1000 = true := by decide
example : gastbetragZulaessig true 501 1000 = false := by decide
example : gastbetragZulaessig false 1000 1000 = true := by decide
example : gastbetragZulaessig false 1001 1000 = false := by decide
example : gastbetragZulaessig false 500 1000 = true := gastbetrag_tag_folgt_woche 500 1000 (by decide)
example : kostenersatzZehntelCent 5000 = 8000 := (kostenersatz_grenze 5000).1 (by decide)
example : kostenersatzZehntelCent 20000 = 20000 := (kostenersatz_grenze 20000).2 (by decide)
example : abgabefrist 2026 = ⟨2027, 7, 15⟩ := by decide +kernel
-- 15. Juli 2028 ist ein Samstag.
example : abgabefrist 2027 = ⟨2028, 7, 17⟩ := by decide +kernel

/-! ## § 51: Geldstrafen -/

/-- § 51 Abs 1: Höchstbetrag der Geldstrafe in Cent für alle dort genannten Übertretungen; vor dem 24. März 2020 `none`
(frühere Tatbestände nicht verglichen). Verjährung ist nicht geprüft. -/
def hoechststrafeSbgCent (tattag : Datum) : Option Nat := if sbgVorStand tattag then none else some 500000

/-- § 51 Abs 1 und 2: Höchstdauer der Ersatzfreiheitsstrafe in Tagen; der Versuch ist strafbar. -/
def ersatzfreiheitsstrafeHoechstTage (tattag : Datum) : Option Nat := if sbgVorStand tattag then none else some 7

example : hoechststrafeSbgCent ⟨2026, 6, 1⟩ = some 500000 := by decide
example : hoechststrafeSbgCent ⟨2020, 3, 23⟩ = none := by decide
example : ersatzfreiheitsstrafeHoechstTage ⟨2026, 6, 1⟩ = some 7 := by decide

end AustrianLawLean.SbgFischG
