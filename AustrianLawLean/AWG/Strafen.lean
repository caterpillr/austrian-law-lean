import AustrianLawLean.VStG.Strafverfahren
import AustrianLawLean.Grundlagen.Datum

/-!
# Abfallwirtschaftsgesetz 2002: Verwaltungsstrafen und ihr Rahmen (§ 79 AWG 2002)

Fassung: RIS, Abfallwirtschaftsgesetz 2002 (AWG 2002, Gesetzesnummer 20002086) § 79 in der ab 1. Jänner 2027 geltenden
Fassung `NOR40282661` (bis 31. Dezember 2026: `NOR40253087`), abgefragt am 1. Jänner 2027, CC BY 4.0. Abs 1 bis 7 sind für die
hier gerechneten Tatbestände gleich; neu ist Abs 8 (illegale Verbringung). Die Beträge stehen im Wortlaut der Bestimmung und
sind hier in Cent angegeben.

Zitate:
* **§ 79 Abs 1 AWG (Schluss):** „begeht – sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist – eine Verwaltungsübertretung, die mit Geldstrafe von 850 € bis 41 200 € zu bestrafen ist; wer jedoch gewerbsmäßig im Bereich der Abfallwirtschaft tätig ist, ist mit einer Mindeststrafe von 4 200 € bedroht.“ (Abs 1 betrifft vor allem gefährliche Abfälle: Z 1 „gefährliche Abfälle entgegen § 15 Abs. 1, 3, 4 oder 4b oder entgegen § 16 Abs. 1 sammelt, befördert, lagert, behandelt“, Z 9 „eine Behandlungsanlage errichtet, betreibt oder ändert, ohne im Besitz der nach § 37 erforderlichen Genehmigung zu sein“.)
* **§ 79 Abs 2 AWG (Schluss):** „…, begeht – sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist – eine Verwaltungsübertretung, die mit Geldstrafe von 450 € bis 8 400 € zu bestrafen ist; wer jedoch gewerbsmäßig im Bereich der Abfallwirtschaft tätig ist, ist mit einer Mindeststrafe von 2 100 € bedroht; wer jedoch eine Verwaltungsübertretung begeht, indem entgegen § 14b Abs. 4 Getränke nicht im ausreichenden Ausmaß in Mehrweg abgegeben werden (Z 2e), ist bei Unternehmen bis 10 Verkaufsstellen mit Geldstrafe bis 4 500 €, bei Unternehmen bis 500 Verkaufsstellen mit Geldstrafe bis 50 000 € und bei Unternehmen über 500 Verkaufsstellen mit Geldstrafe bis 100 000 € zu bestrafen.“ (Abs 2 betrifft unter anderem Z 3 „nicht gefährliche Abfälle entgegen § 15 Abs. 1, 3, 4 oder 4b sammelt, befördert, lagert, behandelt“, Z 1 Verordnungen unter anderem nach § 14c, Z 2e Mehrwegangebot.)
* **§ 79 Abs 3 AWG (Schluss):** „…, begeht – sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist – eine Verwaltungsübertretung, die mit Geldstrafe bis zu 3 400 € zu bestrafen ist.“ (Abs 3: Z 2 „entgegen § 10 oder § 78 Abs. 3 ein Abfallwirtschaftskonzept nicht erstellt, vorlegt, verbessert oder fortschreibt“, Z 3 „entgegen § 11 Abs. 1 einen Abfallbeauftragten nicht bestellt“, Z 3b „entgegen § 13q Einweg- und Mehrweggetränkeverpackungen in der Verkaufsstelle nicht deutlich sicht- und lesbar auszeichnet“.)
* **§ 79 Abs 4 AWG:** „Wer Problemstoffe, die in privaten Haushalten oder in gemäß § 125 BAO nicht buchführungspflichtigen land- und forstwirtschaftlichen Betrieben angefallen sind, entgegen § 16 Abs. 5 sammelt und übergibt, begeht eine Verwaltungsübertretung, die mit Geldstrafe bis zu 360 € zu bestrafen ist.“
* **§ 79 Abs 5 AWG:** „Wer Altspeisefette und -öle, die in privaten Haushalten angefallen sind, entgegen § 16 Abs. 6 sammelt, begeht eine Verwaltungsübertretung, die mit Geldstrafe bis zu 70 € zu bestrafen ist.“
* **§ 79 Abs 5a AWG:** „Wer nicht gefährliche Abfälle, die in privaten Haushalten angefallen sind, entgegen § 15 oder § 16 bereithält oder übergibt oder im öffentlichen Raum, oder im unmittelbaren Nahebereich zum öffentlichen Raum, achtlos wegwirft oder zurücklässt (Littering), begeht eine Verwaltungsübertretung, die mit einer Geldstrafe bis zu 180 Euro zu bestrafen ist.“
* **§ 79 Abs 6 AWG:** „Wer unter den Voraussetzungen des § 58 Abs. 1 nicht oder nicht fristgerecht ein Sanierungskonzept vorlegt, begeht – sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist – eine Verwaltungsübertretung, die mit Geldstrafe bis zu 4 200 € zu bestrafen ist.“
* **§ 79 Abs 7 Satz 1 AWG:** „Soweit Hersteller und Vertreiber Verpflichtungen nach § 14 Abs. 1 durch eine Beteiligung an einem Sammel- und Verwertungssystem (§ 29) zu erfüllen haben, kann ihnen für den Fall der ungerechtfertigten Unterlassung der Beteiligung an einem solchen System eine Geldstrafe bis zum Zweifachen jenes Entgeltes auferlegt werden, das der Beteiligung an einem bestehenden Sammel- und Verwertungssystem entspricht.“
* **§ 79 Abs 8 AWG (ab 1. Jänner 2027):** „Wer Abfälle im Sinne des Art. 3 Z 26 Buchstabe a bis f der Verordnung (EU) 2024/1157“ … „illegal verbringt oder Abfälle im Rahmen einer solchen Verbringung übernimmt oder diese Verbringungen von Abfällen veranlasst, begeht – sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist – eine Verwaltungsübertretung, die mit Geldstrafe von 850 € bis 50 000 € zu bestrafen ist; wer jedoch gewerbsmäßig im Bereich der Abfallwirtschaft tätig ist, ist mit einer Mindeststrafe von 6 000 € bedroht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "AWG 2002 §79" --gericht Vwgh --text`. Eine Entscheidung zum Strafrahmen selbst (etwa zur Mindeststrafe bei gewerbsmäßiger Tätigkeit) wurde in den gelesenen Rechtssätzen nicht gefunden; das Modell folgt dem Wortlaut. Der VwGH-Weg zum Strafrahmen (Strafbemessung nach § 19 VStG, Mindeststrafe als Untergrenze) ist im Modell nicht abgebildet.

## Befunde

* **Je schwerer die Pflicht, desto höher der Rahmen (`hoechststrafe_geordnet`):** In den Absätzen 1 bis 6 fällt der Höchstbetrag von 41 200 € (Abs 1) über 8 400 € (Abs 2), 4 200 € (Abs 6), 3 400 € (Abs 3), 360 € (Abs 4) und 180 € (Littering, Abs 5a) auf 70 € (Altspeisefette im Haushalt, Abs 5). Für Problemstoffe aus Haushalten (Abs 4), Altspeisefette (Abs 5) und Littering (Abs 5a) zahlen Haushalte höchstens 360 €; andere Verstöße von Haushalten (etwa gegen eine Verordnung nach § 14 Abs 1, Abs 3 Z 4) können bis 3 400 € kosten, sind aber nicht modelliert.
* **Gewerbsmäßig Tätige haben eine höhere Mindeststrafe (`gewerbsmaessig_hoeher`)**, nur in Abs 1 und Abs 2: 4 200 € statt 850 € und 2 100 € statt 450 €. In den übrigen Absätzen gibt es keine Mindeststrafe im Wortlaut (`keine_mindeststrafe`).
* **Der Betrag für das fehlende Mehrweg-Angebot hängt an der Größe des Unternehmens (`mehrweg_abgabe_staffel`):** bis 10 Verkaufsstellen höchstens 4 500 €, bis 500 höchstens 50 000 €, darüber höchstens 100 000 €; ist das ausreichende Angebot nach § 14b Abs 2 und 3 verfehlt, gilt dagegen der allgemeine Rahmen des Abs 2.
* **Die Strafe nach Abs 7 ist an das Entgelt gebunden (`beteiligung_hoechstens_zweifach`):** höchstens das Zweifache des Entgelts einer Beteiligung an einem bestehenden System.

**Annahmen:** (1) Die Zuordnung eines Verhaltens zu einem Absatz ist die Eingabe `Gruppe`; die Tatbestände `Tatbestand` ordnen nur die im Dateikopf angeführten Ziffern zu. (2) Ob die Tat gerichtlich strafbar ist oder nach einer anderen Bestimmung strenger bedroht ist, ist Eingabe (`nachrangig`). Ist das so, tritt die Verwaltungsübertretung zurück (Subsidiarität nach dem Wortlaut). (3) „Gewerbsmäßig im Bereich der Abfallwirtschaft tätig“ ist Eingabe.
(4) Die Strafe selbst bemisst die Behörde nach § 19 VStG (Ermessen); das Modell prüft nur den Rahmen. (5) Abs 3 (bis 3 400 €), Abs 4 bis 6 haben im Wortlaut keinen Mindestbetrag; ein Mindestbetrag nach dem VStG (§ 10 VStG) wird nicht angewendet. (6) **Lesart:** Für die Mehrweg-Abgabe nach § 14b Abs 4 (Staffel nach Verkaufsstellen) nennt der letzte Halbsatz des Abs 2 nur Höchstbeträge; das Modell behält die Mindeststrafe des Abs 2 (450 €) bei, der Wortlaut ordnet das nicht ausdrücklich an (`beurteile (.mehrwegAbgabeFehlt n)` gibt `rahmenCent 45000 …`).

## Geltungsbeginn

`verbringungStrafe` rechnet Abs 8 ab dem 1. Jänner 2027 (`none` davor: den Absatz gab es nicht; ob die Tat davor nach Abs 1 oder 2
strafbar war, sagt die Funktion nicht). Die übrigen Funktionen rechnen Abs 1 bis 7, die in beiden Fassungen gleich rechnen.

## Nicht modelliert

* Die Zuordnung aller Ziffern der Absätze 1 bis 3 (über 100 Tatbestände) im Einzelnen, die Ersatzfreiheitsstrafe (§ 16 VStG), der Verfall, die Verjährung (§ 31 VStG, siehe `VStG.Verjaehrung`), Organstrafverfügung und Abkürzungsverfahren (siehe `VStG.Strafverfahren`), die Verantwortlichkeit nach § 9 VStG,
  der Zufluss der Strafen (Abs 7 letzter Satz). Der Altlastenbeitrag steht in `ALSAG.Beitrag`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 79 AWG 2002 (Strafrahmen in Cent, Mehrweg-Staffel, Subsidiarität) | `hoechststrafe_geordnet`, `gewerbsmaessig_hoeher`, `mehrweg_staffel_monoton`, `beurteilung_beispiele`, `awg_verbringung_grenztag`

namespace AustrianLawLean.AWG.Strafen

/-- Die Absatzgruppen des § 79 AWG (Strafdrohung). -/
inductive Gruppe where
  /-- Abs 1: gefährliche Abfälle und Behandlungsanlagen ohne Genehmigung (850 € bis 41 200 €, gewerbsmäßig mindestens 4 200 €). -/
  | abs1
  /-- Abs 2: unter anderem nicht gefährliche Abfälle, Verordnungen nach § 14c, Mehrwegangebot (450 € bis 8 400 €, gewerbsmäßig mindestens 2 100 €). -/
  | abs2
  /-- Abs 3: Aufzeichnungs-, Melde- und Organisationspflichten (bis 3 400 €). -/
  | abs3
  /-- Abs 4: Problemstoffe aus Haushalten und kleinen land- und forstwirtschaftlichen Betrieben (bis 360 €). -/
  | abs4
  /-- Abs 5: Altspeisefette und -öle aus Haushalten (bis 70 €). -/
  | abs5
  /-- Abs 5a: nicht gefährliche Abfälle aus Haushalten falsch übergeben oder Littering (bis 180 €). -/
  | abs5a
  /-- Abs 6: Sanierungskonzept nicht oder nicht fristgerecht vorgelegt (bis 4 200 €). -/
  | abs6
  deriving DecidableEq, Repr

/-- Einzelne Tatbestände mit ihrer Fundstelle in § 79 AWG (Auswahl; siehe Dateikopf). -/
inductive Tatbestand where
  /-- Abs 1 Z 1: gefährliche Abfälle entgegen § 15 Abs 1, 3, 4 oder 4b oder § 16 Abs 1 behandelt. -/
  | gefaehrlicheAbfaelleFalsch
  /-- Abs 1 Z 9: Behandlungsanlage ohne Genehmigung nach § 37. -/
  | behandlungsanlageOhneGenehmigung
  /-- Abs 2 Z 3: nicht gefährliche Abfälle entgegen § 15 Abs 1, 3, 4 oder 4b behandelt. -/
  | nichtGefaehrlicheAbfaelleFalsch
  /-- Abs 2 Z 1: Verordnung nach § 14c (Pfandverordnung) zuwidergehandelt, ausgenommen Aufzeichnungs-, Aufbewahrungs-, Vorlage-, Nachweis- und Meldepflichten. -/
  | pfandVerordnung
  /-- Abs 2 Z 2e: Mehrweg-Angebot in Verkaufsstellen nicht im ausreichenden Ausmaß (§ 14b Abs 2, 3 oder 4). -/
  | mehrwegAngebotFehlt
  /-- Abs 2 Z 2e: Getränke nicht im ausreichenden Ausmaß in Mehrweg abgegeben (§ 14b Abs 4; Staffel nach Verkaufsstellen). -/
  | mehrwegAbgabeFehlt (verkaufsstellen : Nat)
  /-- Abs 3 Z 2: Abfallwirtschaftskonzept nicht erstellt, vorgelegt, verbessert oder fortgeschrieben (§ 10). -/
  | awkFehlt
  /-- Abs 3 Z 3: Abfallbeauftragter nicht bestellt (§ 11 Abs 1). -/
  | beauftragterFehlt
  /-- Abs 3 Z 3b: Einweg- und Mehrweggetränkeverpackungen nicht ausgezeichnet (§ 13q). -/
  | auszeichnungFehlt
  /-- Abs 4: Problemstoffe aus dem Haushalt entgegen § 16 Abs 5. -/
  | problemstoffeHaushalt
  /-- Abs 5: Altspeisefette und -öle aus dem Haushalt entgegen § 16 Abs 6. -/
  | altspeisefetteHaushalt
  /-- Abs 5a: Littering oder falsche Übergabe nicht gefährlicher Haushaltsabfälle. -/
  | littering
  deriving DecidableEq, Repr

/-- Die Absatzgruppe eines Tatbestands. -/
def Tatbestand.gruppe : Tatbestand → Gruppe
  | .gefaehrlicheAbfaelleFalsch => .abs1
  | .behandlungsanlageOhneGenehmigung => .abs1
  | .nichtGefaehrlicheAbfaelleFalsch => .abs2
  | .pfandVerordnung => .abs2
  | .mehrwegAngebotFehlt => .abs2
  | .mehrwegAbgabeFehlt _ => .abs2
  | .awkFehlt => .abs3
  | .beauftragterFehlt => .abs3
  | .auszeichnungFehlt => .abs3
  | .problemstoffeHaushalt => .abs4
  | .altspeisefetteHaushalt => .abs5
  | .littering => .abs5a

/-- Der Strafrahmen einer Gruppe in Cent: Mindeststrafe (Option; `none` = im Wortlaut keine) und Höchststrafe. -/
structure Rahmen where
  /-- Mindeststrafe in Cent für Personen, die nicht gewerbsmäßig im Bereich der Abfallwirtschaft tätig sind (`none`: kein Mindestbetrag im Wortlaut). -/
  mindest : Option Nat
  /-- Mindeststrafe in Cent für gewerbsmäßig im Bereich der Abfallwirtschaft Tätige (nur Abs 1 und 2). -/
  mindestGewerbsmaessig : Option Nat
  /-- Höchststrafe in Cent. -/
  hoechst : Nat
  deriving DecidableEq, Repr

/-- § 79 Abs 1 bis 6 AWG: Der Rahmen je Gruppe in Cent. -/
def rahmen : Gruppe → Rahmen
  | .abs1 => ⟨some 85000, some 420000, 4120000⟩
  | .abs2 => ⟨some 45000, some 210000, 840000⟩
  | .abs3 => ⟨none, none, 340000⟩
  | .abs4 => ⟨none, none, 36000⟩
  | .abs5 => ⟨none, none, 7000⟩
  | .abs5a => ⟨none, none, 18000⟩
  | .abs6 => ⟨none, none, 420000⟩

/-- Höchststrafe in Cent für einen Tatbestand: Der Rahmen der Gruppe, beim Mehrwegangebot nach § 14b Abs 4 die Staffel nach der Zahl der Verkaufsstellen (§ 79 Abs 2 letzter Halbsatz: bis 10: 4 500 €, bis 500: 50 000 €, darüber 100 000 €). -/
def Tatbestand.hoechststrafe : Tatbestand → Nat
  | .mehrwegAbgabeFehlt n => if n ≤ 10 then 450000 else if n ≤ 500 then 5000000 else 10000000
  | t => (rahmen t.gruppe).hoechst

/-- Die Mindeststrafe in Cent (`0` heißt: im Wortlaut keine). Bei gewerbsmäßiger Tätigkeit im Bereich der Abfallwirtschaft die höhere Mindeststrafe der Absätze 1 und 2. -/
def mindeststrafe (g : Gruppe) (gewerbsmaessig : Bool) : Nat :=
  let r := rahmen g
  if gewerbsmaessig then (r.mindestGewerbsmaessig.getD (r.mindest.getD 0)) else r.mindest.getD 0

/-- Ausgang der Anwendung des § 79 auf einen Tatbestand. -/
inductive Beurteilung where
  /-- Die Verwaltungsübertretung ist mit einer Geldstrafe im Rahmen (Mindest, Höchst in Cent) zu bestrafen. -/
  | rahmenCent (mindest hoechst : Nat)
  /-- Die Verwaltungsübertretung tritt zurück: Die Tat ist gerichtlich strafbar oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht (Wortlaut „sofern die Tat nicht …“). Nur in den Absätzen, die diesen Vorbehalt haben (Abs 1, 2, 3, 6). -/
  | nachrangig
  deriving DecidableEq, Repr

/-- Ob die Gruppe den Vorbehalt „sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“ im Wortlaut hat: Abs 1, 2, 3 und 6; Abs 4, 5 und 5a haben ihn nicht. -/
def Gruppe.hatVorbehalt : Gruppe → Bool
  | .abs1 => true
  | .abs2 => true
  | .abs3 => true
  | .abs6 => true
  | _ => false

/-- § 79 AWG: Der Rahmen für den Tatbestand `t`; das dritte Argument ist die Eingabe zum Vorbehalt (gerichtliche Strafbarkeit oder strengere Strafe), das zweite die Eingabe zur gewerbsmäßigen Tätigkeit, die die Mindeststrafe bestimmt. -/
def beurteile (t : Tatbestand) (gewerbsmaessig strengereStrafeOderGericht : Bool) : Beurteilung :=
  if strengereStrafeOderGericht && t.gruppe.hatVorbehalt then .nachrangig
  else .rahmenCent (mindeststrafe t.gruppe gewerbsmaessig) t.hoechststrafe

/-- Zulässig ist eine Strafe (in Cent) im Rahmen: nicht unter der Mindeststrafe und nicht über der Höchststrafe (die Bemessung innerhalb des Rahmens ist Ermessen nach § 19 VStG). -/
def zulaessig (t : Tatbestand) (gewerbsmaessig : Bool) (strafeCent : Nat) : Bool :=
  decide (mindeststrafe t.gruppe gewerbsmaessig ≤ strafeCent) && decide (strafeCent ≤ t.hoechststrafe)

/-- Seit diesem Tag gilt § 79 Abs 8 (`NOR40282661`). -/
def verbringungAb : Grundlagen.Datum := ⟨2027, 1, 1⟩

/-- § 79 Abs 8: Rahmen für die illegale Verbringung, das Übernehmen im Rahmen einer solchen und das Veranlassen (dass die
    Verbringung illegal ist und Abfälle im Sinne des Art 3 Z 26 lit a bis f betrifft, ist vorausgesetzt). `none` vor dem
    1. Jänner 2027. -/
def verbringungStrafe (stichtag : Grundlagen.Datum) (gewerbsmaessig strengereStrafeOderGericht : Bool) : Option Beurteilung :=
  if Grundlagen.Datum.lt stichtag verbringungAb then none
  else if strengereStrafeOderGericht then some .nachrangig
  else some (.rahmenCent (if gewerbsmaessig then 600000 else 85000) 5000000)

/-- § 79 Abs 8 gilt ab dem 1. Jänner 2027: Tag davor nichts, am Tag 850 € bis 50 000 €, gewerbsmäßig ab 6 000 €, gegenüber
    gerichtlicher oder strengerer Strafe nachrangig. -/
theorem awg_verbringung_grenztag :
    verbringungStrafe ⟨2026, 12, 31⟩ false false = none ∧
    verbringungStrafe ⟨2027, 1, 1⟩ false false = some (.rahmenCent 85000 5000000) ∧
    verbringungStrafe ⟨2027, 1, 1⟩ true false = some (.rahmenCent 600000 5000000) ∧
    verbringungStrafe ⟨2027, 1, 1⟩ false true = some .nachrangig := by
  decide +kernel

/-- § 79 Abs 7: Die Strafe für die ungerechtfertigte Unterlassung der Beteiligung an einem Sammel- und Verwertungssystem beträgt höchstens das Zweifache des Entgelts. -/
def beteiligungHoechststrafe (entgeltCent : Nat) : Nat := 2 * entgeltCent

/-- Der Höchstbetrag fällt von Absatz 1 bis Absatz 5; Abs 6 liegt zwischen Abs 2 und Abs 3 (4 200 € gegenüber 8 400 € und 3 400 €). Die Werte und die strenge Rangfolge 70 € < 180 € < 360 € < 3 400 € < 4 200 € < 8 400 € < 41 200 €. -/
theorem hoechststrafe_geordnet :
    (rahmen .abs1).hoechst = 4120000 ∧ (rahmen .abs2).hoechst = 840000 ∧ (rahmen .abs6).hoechst = 420000 ∧
    (rahmen .abs3).hoechst = 340000 ∧ (rahmen .abs4).hoechst = 36000 ∧ (rahmen .abs5a).hoechst = 18000 ∧ (rahmen .abs5).hoechst = 7000 ∧
    (rahmen .abs5).hoechst < (rahmen .abs5a).hoechst ∧ (rahmen .abs5a).hoechst < (rahmen .abs4).hoechst ∧
    (rahmen .abs4).hoechst < (rahmen .abs3).hoechst ∧ (rahmen .abs3).hoechst < (rahmen .abs6).hoechst ∧
    (rahmen .abs6).hoechst < (rahmen .abs2).hoechst ∧ (rahmen .abs2).hoechst < (rahmen .abs1).hoechst := by
  decide

/-- Gewerbsmäßig Tätige haben in Abs 1 und 2 eine höhere Mindeststrafe als andere. -/
theorem gewerbsmaessig_hoeher :
    mindeststrafe .abs1 false = 85000 ∧ mindeststrafe .abs1 true = 420000 ∧
    mindeststrafe .abs2 false = 45000 ∧ mindeststrafe .abs2 true = 210000 := by
  decide

/-- In Abs 3 bis 6 gibt es im Wortlaut keine Mindeststrafe, auch nicht für gewerbsmäßig Tätige. -/
theorem keine_mindeststrafe (b : Bool) :
    mindeststrafe .abs3 b = 0 ∧ mindeststrafe .abs4 b = 0 ∧ mindeststrafe .abs5 b = 0 ∧ mindeststrafe .abs5a b = 0 ∧ mindeststrafe .abs6 b = 0 := by
  cases b <;> decide

/-- Die Mindeststrafe überschreitet nie die Höchststrafe: Der Rahmen ist nicht leer (für alle Gruppen und beide Werte von gewerbsmäßig). -/
theorem rahmen_nicht_leer (g : Gruppe) (b : Bool) : mindeststrafe g b ≤ (rahmen g).hoechst := by
  cases g <;> cases b <;> decide

/-- Die Staffel beim Mehrweg-Angebot nach § 14b Abs 4: Mit der Zahl der Verkaufsstellen wächst der Höchstbetrag (Beispielwerte an den Grenzen 10, 11, 500 und 501). -/
theorem mehrweg_abgabe_staffel :
    (Tatbestand.mehrwegAbgabeFehlt 10).hoechststrafe = 450000 ∧ (Tatbestand.mehrwegAbgabeFehlt 11).hoechststrafe = 5000000 ∧
    (Tatbestand.mehrwegAbgabeFehlt 500).hoechststrafe = 5000000 ∧ (Tatbestand.mehrwegAbgabeFehlt 501).hoechststrafe = 10000000 := by
  decide

/-- Die Staffel ist monoton: Mehr Verkaufsstellen bedeuten nie einen niedrigeren Höchstbetrag. -/
theorem mehrweg_staffel_monoton (m n : Nat) (h : m ≤ n) :
    (Tatbestand.mehrwegAbgabeFehlt m).hoechststrafe ≤ (Tatbestand.mehrwegAbgabeFehlt n).hoechststrafe := by
  simp only [Tatbestand.hoechststrafe]
  by_cases h1 : m ≤ 10 <;> by_cases h2 : m ≤ 500 <;> by_cases h3 : n ≤ 10 <;> by_cases h4 : n ≤ 500 <;>
    simp [h1, h2, h3, h4] <;> omega

/-- (Definitionssatz, ausgewiesen: entfaltet `beteiligungHoechststrafe`.) Die Strafe nach Abs 7 ist höchstens das Zweifache des Entgelts: bei 1 000 000 Cent (10 000 €) Entgelt höchstens 20 000 €. -/
theorem beteiligung_hoechstens_zweifach (e : Nat) : beteiligungHoechststrafe e = 2 * e ∧ beteiligungHoechststrafe 1000000 = 2000000 := by
  exact ⟨rfl, by decide⟩

/-- Nicht-Leerheit: Beide Ausgänge der Beurteilung. Eine Behandlungsanlage ohne Genehmigung: Rahmen 850 bis 41 200 € (gewerbsmäßig ab 4 200 €); ist die Tat gerichtlich strafbar, tritt die Verwaltungsübertretung zurück; Littering hat dagegen keinen Vorbehalt und bleibt auch dann (Höchststrafe 180 €). -/
theorem beurteilung_beispiele :
    beurteile .behandlungsanlageOhneGenehmigung false false = .rahmenCent 85000 4120000 ∧
    beurteile .behandlungsanlageOhneGenehmigung true false = .rahmenCent 420000 4120000 ∧
    beurteile .behandlungsanlageOhneGenehmigung false true = .nachrangig ∧
    beurteile .littering false true = .rahmenCent 0 18000 ∧
    beurteile .awkFehlt false false = .rahmenCent 0 340000 ∧
    beurteile .pfandVerordnung false false = .rahmenCent 45000 840000 := by
  decide

/-- Beispiele zur Zulässigkeit: Für Littering sind 180 € zulässig, 181 € nicht; für einen Gewerbetreibenden, der Abfälle ohne Genehmigung behandelt, sind 3 000 € zu wenig (Mindeststrafe 4 200 €), für andere sind 3 000 € zulässig. -/
theorem zulaessig_beispiele :
    zulaessig .littering false 18000 = true ∧ zulaessig .littering false 18100 = false ∧
    zulaessig .behandlungsanlageOhneGenehmigung true 300000 = false ∧ zulaessig .behandlungsanlageOhneGenehmigung false 300000 = true := by
  decide

/-- Anschluss an das VStG: Die Eurobeträge des Rahmens lassen sich mit `VStG.Strafverfahren.imStrafrahmen` (in Euro) prüfen; Littering mit 150 € liegt im Rahmen 0 bis 180 €, mit 200 € nicht. -/
theorem littering_im_strafrahmen_euro :
    VStG.Strafverfahren.imStrafrahmen 0 180 150 = true ∧ VStG.Strafverfahren.imStrafrahmen 0 180 200 = false := by
  decide

/-- Zuordnung der Tatbestände zu den Absätzen, der Vorbehalt je Absatz und die untere Grenze der Zulässigkeit. -/
theorem awg_zuordnung :
    Tatbestand.gruppe .gefaehrlicheAbfaelleFalsch = .abs1 ∧ Tatbestand.gruppe .nichtGefaehrlicheAbfaelleFalsch = .abs2 ∧
    Tatbestand.gruppe .mehrwegAngebotFehlt = .abs2 ∧ Tatbestand.gruppe (.mehrwegAbgabeFehlt 1) = .abs2 ∧
    Tatbestand.gruppe .beauftragterFehlt = .abs3 ∧ Tatbestand.gruppe .auszeichnungFehlt = .abs3 ∧
    Tatbestand.gruppe .problemstoffeHaushalt = .abs4 ∧ Tatbestand.gruppe .altspeisefetteHaushalt = .abs5 ∧
    Gruppe.hatVorbehalt .abs2 = true ∧ Gruppe.hatVorbehalt .abs3 = true ∧ Gruppe.hatVorbehalt .abs6 = true ∧
    zulaessig .behandlungsanlageOhneGenehmigung false 85000 = true := by
  decide

end AustrianLawLean.AWG.Strafen
