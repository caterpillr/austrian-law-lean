import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Landes-Vergaberechtsschutz: gemeinsamer Rahmen der Nachprüfungsfristen und Entscheidungsfristen

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Rahmen für fünf Landesgesetze über den Rechtsschutz bei der Vergabe öffentlicher Aufträge (Nachprüfung vor dem
Landesverwaltungsgericht): Kärnten (K-VergRG 2018), Salzburg (S.VKG 2018), Vorarlberg (Vergabenachprüfungsgesetz), Burgenland
(Bgld. VergRSG) und Steiermark (StVergRG 2018). Die Länder-Module (`KtnVergRSG`, `SbgVergKG`, `VbgVergNG`, `BgldVergRSG`,
`StmkVergRSG`) setzen hier ihre Zahlen ein und nennen die Abweichungen.

Fassung: RIS, Landesrecht, Gesamtfassungen vom 23. Dezember 2026 (abgefragt am 23. Dezember 2026), CC BY 4.0.
Gesetzesnummern: Kärnten 20000328, Salzburg 20001173, Vorarlberg 20000369, Burgenland 20000601, Steiermark 20001432.
Die Fristen-Vorschriften (Dokumentnummern `L…`): K § 15 `LKT40012397`; S § 13 `LSB40021353`; Vbg § 7 `LVB40036008`;
Bgld § 4 `LBG40020111`; Stmk § 6 `LST40022650`. Entscheidungsfristen: K § 20 `LKT40012402`; S § 18 `LSB40021358`;
Vbg § 21 `LVB40036015`; Bgld § 20 `LBG40020126`; Stmk § 11 `LST40022655`.

## Geltungsbeginn

Die Fassungen gelten seit dem Tag nach der Kundmachung (Kärnten § 33 Abs 1; Salzburg § 30 Abs 1; Burgenland § 26 Abs 1; Steiermark
§ 37: 10. Juli 2018; Vorarlberg § 25 Abs 1 nennt für das Gesetz von 2003 den 1. Jänner 2003, die Fassung von 2018 ist nicht
datiert abgefragt). Die Übergangsbestimmungen stellen auf den Zeitpunkt der Einleitung des Vergabeverfahrens oder auf die
Anhängigkeit beim Landesverwaltungsgericht ab (Kärnten § 33 Abs 2, Salzburg § 30 Abs 2, Steiermark § 36, Burgenland § 25 Abs 1).
Das Modell gibt deshalb für einen Stichtag vor dem Inkrafttreten kein Ergebnis (`none`, `antragsfristAb`). Das Datum der
Kundmachung steht im Wortlaut nicht; es ist eine Eingabe der Länder-Module.

Lesarten, die der Wortlaut offen lässt (im Kopf jeder Definition genannt):
* **Der Tag des Beginns zählt nicht mit** (Lesart für alle fünf Gesetze): Die Fristen beginnen „mit der Übermittlung“ bzw.
  „mit der Bereitstellung“. Das Modell rechnet wie § 32 Abs 2 AVG, dass der Tag des Ereignisses nicht mitgezählt wird. Die
  Vorarlberger Fassung („die Frist beginnt an dem Tag, an dem die Mitteilung übermittelt … wird“) kann auch so gelesen werden,
  dass der Tag mitzählt; dort steht das Ende deshalb als Spanne (`VbgVergNG.Nachpruefung.veroeffentlichungEnde`).
* **Verschiebung des letzten Tags**: Alle fünf Gesetze verweisen für das Verfahren auf das AVG (K § 5, S § 5, Stmk § 27, Bgld § 20a, Vbg § 24a). Das Modell wendet
  § 33 Abs 2 AVG an: Ein Fristende auf Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember rückt auf den nächsten Werktag
  (`fristendeAvg33`). Art 5 EuFrÜb ist die Gegenregel; wo beide auseinandergehen, gibt `fristende` ein Ende zwischen zwei Tagen.
* **Ausschreibung (Abs 3)**: Die Verlängerung bis sieben Tage vor Ablauf der Angebotsfrist wird als Obergrenze gelesen, die
  die Frist des Abs 1 nicht verkürzt (`ausschreibungsFristTage`). Ob die Angebotsfrist ab derselben Bekanntmachung zählt, ist
  eine Annahme: `angebotsfrist` ist in Tagen ab der Bekanntmachung.

Keine Rechtsprechung zu diesen Fristen ist in den Modulen ausgewertet; siehe die Länder-Module (`## Rechtsprechung`).
-/

-- Modultabelle: § 15 K-VergRG 2018, § 13 S.VKG 2018, § 6 StVergRG 2018, § 4 Bgld. VergRSG und § 7 Vbg. VergNG: Nachprüfungsfristen mit Zustellweg und Ausschreibung, Fristende (gemeinsamer Rahmen) | `antragsfrist_kuerzer_elektronisch`, `verlaengerung_grenze_elektronisch`, `verlaengerung_grenze_nicht_elektronisch`, `fristende_sonntag`, `geltungsbeginn_grenze`

namespace AustrianLawLean.LandesVergabe.Nachpruefung

open AustrianLawLean.Grundlagen

/-- Der Weg, auf dem die gesondert anfechtbare Entscheidung dem Unternehmer bekannt wird. -/
inductive Zustellweg where
  /-- Übermittlung oder Bereitstellung auf elektronischem Weg, oder Bekanntmachung der Entscheidung. -/
  | elektronischOderBekanntmachung
  /-- Übermittlung über den Postweg oder einen anderen geeigneten Weg. -/
  | postOderAnders
  deriving DecidableEq, Repr

/-- Abs 1 (K § 15, S § 13, Bgld § 4, Stmk § 6 Abs 1): zehn Tage bei elektronischer Übermittlung oder Bekanntmachung, 15 Tage
bei Postweg oder anderer geeigneter Übermittlung. Vorarlberg hat dieselben Zahlen, aber mit den Stufen des § 7 Abs 1 lit a. -/
def antragsfristTage : Zustellweg → Nat
  | .elektronischOderBekanntmachung => 10
  | .postOderAnders => 15

/-- Abs 2 (K § 15 Abs 2, S § 13 Abs 2): bei einer Direktvergabe zehn Tage ab der Kenntnis oder dem Kennenmüssen (Beginn, nicht Zustellweg). -/
def direktvergabeFristTage : Nat := 10

/-- Abs 3 (K § 15, S § 13, Bgld § 4 Abs 3, Stmk § 6 Abs 2): die Schwelle, über die eine Ausschreibung verlängert angefochten
werden kann: die Angebotsfrist beträgt mehr als 17 Tage, wenn die Unterlagen elektronisch bereitgestellt werden, mehr als
22 Tage, wenn nicht. `elektronisch` ist die Tatsache, ob die Unterlagen elektronisch zur Verfügung gestellt werden. -/
def verlaengerungsSchwelle (elektronisch : Bool) : Nat :=
  if elektronisch then 17 else 22

/-- Abs 3 (Lesart, siehe Kopf): die Frist für die Nachprüfung der Ausschreibung. Ist die Angebotsfrist (`angebotsfrist`, Tage ab der
Bekanntmachung) länger als die Schwelle, reicht die Frist bis sieben Tage vor ihrem Ablauf; die Frist des Abs 1 wird nicht verkürzt
(`max`). Sonst gilt die Frist des Abs 1. -/
def ausschreibungsFristTage (elektronisch : Bool) (w : Zustellweg) (angebotsfrist : Nat) : Nat :=
  if verlaengerungsSchwelle elektronisch < angebotsfrist then
    max (antragsfristTage w) (angebotsfrist - 7)
  else
    antragsfristTage w

/-- Ausnahme des Abs 3 (K § 15, S § 13, Bgld § 4, Stmk § 6 Abs 2: „mit Ausnahme der Bekanntmachung bei einer Direktvergabe mit vorheriger
Bekanntmachung“): Bei dieser Bekanntmachung gilt die Frist des Abs 1, auch wenn die Angebotsfrist die Schwelle überschreitet. `direktMitBek`
ist die Tatsache, ob es diese Bekanntmachung ist. -/
def ausschreibungsFristFuer (direktMitBek : Bool) (elektronisch : Bool) (w : Zustellweg) (angebotsfrist : Nat) : Nat :=
  if direktMitBek then antragsfristTage w else ausschreibungsFristTage elektronisch w angebotsfrist

/-- Abs 3 (Lesart, rückwärts gezählt): das Ende der Nachprüfung der Ausschreibung, wenn die Verlängerung greift, sieben Tage vor dem Ablauf
der Angebotsfrist (`angebotsEnde`). Das Gesetz nennt keine Verschiebung auf einen Werktag. Das Modell nimmt die Regel des § 33 Abs 2 AVG für
Rückwärtsfristen (`Fristfunktion.rueckwaertsBehoerde`: Samstag, Sonntag, Feiertag und 24. Dezember sind keine Werktage, das Verfahren
verweist auf das AVG, § 5) und lässt das Ende zwischen dem vorangehenden Tag und dem rechnerischen Tag offen, wo er frei ist. -/
def ausschreibungsEnde (angebotsEnde : Datum) : Fristende.Ende :=
  Fristende.Fristfunktion.rueckwaertsBehoerde.ende (Fristende.argKalender .offen) (angebotsEnde.toTag - 7)

/-- Wie `ausschreibungsEnde`, aber nur für Angebotsfristen ab dem Jahr 2000: `Datum.toTag` zählt die Tage erst ab 2000, für frühere Daten
gibt das Modell kein Ergebnis (`none`). -/
def ausschreibungsEndeAb (angebotsEnde : Datum) : Option Fristende.Ende :=
  if 2000 ≤ angebotsEnde.jahr then some (ausschreibungsEnde angebotsEnde) else none

/-- Grenze des Jahres 2000: Für ein Angebotsende am 31. Dezember 1999 gibt das Modell kein Ergebnis, für den 1. Jänner 2000 schon. -/
example : ausschreibungsEndeAb ⟨1999, 12, 31⟩ = none ∧ ausschreibungsEndeAb ⟨2000, 1, 1⟩ ≠ none := by
  decide +kernel

/-- Geltungsbeginn (siehe Kopf): Ein Verfahren, das vor dem Inkrafttreten (`inkraft`) eingeleitet wurde (`stichtag`), hat kein Ergebnis
nach diesem Gesetz (`none`); ab dem Tag des Inkrafttretens gilt die Frist des Abs 1 (`some`). -/
def antragsfristAb (inkraft stichtag : Datum) (w : Zustellweg) : Option Nat :=
  if Datum.le inkraft stichtag then some (antragsfristTage w) else none

/-- Das Fristende einer Frist von `tage` Tagen ab dem Tag `beginn` (Lesart: der Tag des Beginns zählt nicht mit). Das
rechnerische Datum wird nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb verschoben, mit dem Baustein `Fristende.endeAvgOderArt5`; die
Verschiebung ist offen, wo die beiden Regeln auseinandergehen. -/
def fristende (beginn : Datum) (tage : Nat) : Fristende.Ende :=
  Fristende.endeAvgOderArt5 (beginn.plusTage tage)

/-- Entscheidungsfrist in Monaten (K § 20, S § 18, Stmk § 11 Abs 1, Vbg § 21 Abs 2 im Oberschwellenbereich): „spätestens … nach
Einlangen des Antrages“. Das Modell prüft nur, ob der Tag der Entscheidung innerhalb der Frist liegt. Eine Rechtsfolge für die
verspätete Entscheidung nennt das Gesetz nicht; die Frist ist eine Ordnungsfrist, kein Ausschlussgrund. -/
def innerhalbMonate (einlangen entscheidung : Datum) (monate : Nat) : Bool :=
  Datum.le entscheidung (Fristende.fristendeAvg33 (einlangen.plusMonate monate))

/-- Entscheidungsfrist in Tagen (Bgld § 20 Abs 1: „spätestens sechs Wochen“, sechs Wochen als 42 Tage). Gleiche Lesart wie
`innerhalbMonate`. -/
def innerhalbTage (einlangen entscheidung : Datum) (tage : Nat) : Bool :=
  Datum.le entscheidung (Fristende.fristendeAvg33 (einlangen.plusTage tage))

/-- Eine Zustellung auf elektronischem Weg läuft kürzer als eine Zustellung auf dem Postweg. -/
theorem antragsfrist_kuerzer_elektronisch :
    antragsfristTage .elektronischOderBekanntmachung < antragsfristTage .postOderAnders := by
  decide +kernel

/-- Die Verlängerung für Ausschreibungen verkürzt die Frist nie: Die Frist des Abs 1 bleibt die Untergrenze. -/
theorem verlaengerung_nie_kuerzer (el : Bool) (w : Zustellweg) (af : Nat) :
    antragsfristTage w ≤ ausschreibungsFristTage el w af := by
  unfold ausschreibungsFristTage
  split
  · exact Nat.le_max_left _ _
  · exact Nat.le_refl _

/-- Ohne die Verlängerung (Angebotsfrist nicht über der Schwelle) gilt genau die Frist des Abs 1. -/
theorem ohne_verlaengerung (el : Bool) (w : Zustellweg) (af : Nat) (h : af ≤ verlaengerungsSchwelle el) :
    ausschreibungsFristTage el w af = antragsfristTage w := by
  unfold ausschreibungsFristTage
  have hn : ¬ (verlaengerungsSchwelle el < af) := by omega
  simp [hn]

/-- Die Grenze bei elektronischen Unterlagen: Bei einer Angebotsfrist von 17 Tagen gilt die Frist des Abs 1 (zehn Tage), bei 18
Tagen reicht die Frist bis zum elften Tag (18 − 7). -/
theorem verlaengerung_grenze_elektronisch :
    ausschreibungsFristTage true .elektronischOderBekanntmachung 17 = 10 ∧
    ausschreibungsFristTage true .elektronischOderBekanntmachung 18 = 11 := by
  decide +kernel

/-- Die Grenze bei nicht elektronischen Unterlagen: 22 Tage bleibt bei der Frist des Abs 1, 23 Tage verlängert bis zum 16. Tag
(23 − 7). -/
theorem verlaengerung_grenze_nicht_elektronisch :
    ausschreibungsFristTage false .elektronischOderBekanntmachung 22 = 10 ∧
    ausschreibungsFristTage false .elektronischOderBekanntmachung 23 = 16 := by
  decide +kernel

/-- Grenze des Geltungsbeginns: am Tag des Inkrafttretens gilt das Gesetz, am Tag davor nicht. -/
theorem geltungsbeginn_grenze :
    antragsfristAb ⟨2018, 7, 10⟩ ⟨2018, 7, 9⟩ .elektronischOderBekanntmachung = none ∧
    antragsfristAb ⟨2018, 7, 10⟩ ⟨2018, 7, 10⟩ .elektronischOderBekanntmachung = some 10 := by
  decide +kernel

/-- Beispiel für ein Ende der Ausschreibung: Angebotsfrist endet am Sonntag, 22. März 2026; sieben Tage davor ist Sonntag, 15. März 2026.
Das Ende liegt zwischen dem vorangehenden Werktag (Freitag, 13. März 2026) und dem 15. März. -/
example : ausschreibungsEnde ⟨2026, 3, 22⟩ = .offen (⟨2026, 3, 13⟩ : Datum).toTag (⟨2026, 3, 15⟩ : Datum).toTag := by
  decide +kernel

/-- Beispiel für ein Fristende auf einem Sonntag: Beginn Donnerstag, 5. März 2026, zehn Tage, Ende Sonntag, 15. März 2026. Beide
Regeln (§ 33 Abs 2 AVG und Art 5 EuFrÜb) verschieben auf Montag, 16. März 2026; das Ende ist also ein Tag, nicht eine Spanne. -/
theorem fristende_sonntag :
    fristende ⟨2026, 3, 5⟩ 10 = .am (⟨2026, 3, 16⟩ : Datum).toTag := by
  decide +kernel

/-- Beispiel für eine Frist, die nicht auf ein freies Datum fällt: Beginn Montag, 2. März 2026, zehn Tage, Ende Donnerstag,
12. März 2026. -/
example : fristende ⟨2026, 3, 2⟩ 10 = .am (⟨2026, 3, 12⟩ : Datum).toTag := by
  decide +kernel

/-- Beispiel für die Postfrist: Beginn Montag, 2. März 2026, 15 Tage ergeben Dienstag, 17. März 2026. -/
example : (⟨2026, 3, 2⟩ : Datum).plusTage (antragsfristTage .postOderAnders) = ⟨2026, 3, 17⟩ := by
  decide +kernel

/-- Beispiel für die Entscheidungsfrist in Monaten: Einlangen am 31. Jänner 2026, zwei Monate später ist der 31. März 2026 (die
Klemmregel des Monats: der Tag bleibt 31). Eine Entscheidung am 31. März 2026 ist innerhalb, am 1. April nicht. -/
example : innerhalbMonate ⟨2026, 1, 31⟩ ⟨2026, 3, 31⟩ 2 = true ∧ innerhalbMonate ⟨2026, 1, 31⟩ ⟨2026, 4, 1⟩ 2 = false := by
  decide +kernel

/-- Beispiel für die Entscheidungsfrist in Tagen: sechs Wochen (42 Tage) ab dem 2. März 2026 endet am 13. April 2026. -/
example : innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ 42 = true ∧ innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ 42 = false := by
  decide +kernel

end AustrianLawLean.LandesVergabe.Nachpruefung
