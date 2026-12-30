import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Gleichbehandlungs- und Antidiskriminierungsgesetz (Tir. GlBG): Mindestentschädigung, Bewerbungsersatz, Fristen, Beweislast

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 28. Dezember 2026 (Gesetzesnummer 20001057). Das Gesetz tritt nach § 88 Abs 1 mit dem 1. 6. 2026
in Kraft; seit 12. 11. 2026 gilt eine Änderung. Quellen (RIS, Landesnormen, CC BY 4.0): § 12 (LTI40056124, seit 12. 11. 2026;
vorher LTI40054462), § 20 (LTI40054470), § 23 (LTI40056127; vorher LTI40054473), § 24 (LTI40056128; vorher LTI40054474),
§ 67 (LTI40054517), § 69 (LTI40054519), § 70 (LTI40054520), § 88 (LTI40056157).

## Geltungsbeginn

Für die hier modellierten Paragraphen § 12, § 20, § 23, § 67 und § 69 hat die Änderung vom 12. 11. 2026 den Wortlaut nicht
verändert; nur Fußnoten und Verweise sind neu nummeriert (Vergleich der Fassungen vom 1. 6. 2026 und 12. 11. 2026).
Neu seit 12. 11. 2026 ist § 24 Abs 2 (Beweiserleichterung bei Verletzung der Pflichten nach §§ 5 Abs 2, 7 und 11a bis 11d); die
Beweisfolge `beweisfolgePflichtAm` gibt es nur für Vorgänge ab diesem Tag. Für Vorgänge vor dem 1. 6. 2026 gilt das Modell
nicht. Nach § 88 Abs 2 treten das Landes-Gleichbehandlungsgesetz 2005, das Gemeinde-Gleichbehandlungsgesetz 2005 und das
Tiroler Antidiskriminierungsgesetz 2005 (ausgenommen §§ 6a und 6b bis 31. 8. 2026) außer Kraft; die Übergangsregel des § 88 Abs 3
ist nicht modelliert.

## Befunde

* **Mindestbetrag 1 000 Euro bei Belästigung, zwei Stellen.** Nach § 20 Abs 1 (Dienst) und § 67 Abs 2 (außerhalb des Dienstes)
  besteht die Entschädigung für die persönliche Beeinträchtigung, soweit der Nachteil nicht in einer Vermögenseinbuße besteht,
  „mindestens jedoch“ in Höhe von 1.000 Euro. Für die Entschädigung der persönlichen Beeinträchtigung bei den übrigen
  Ansprüchen nennt das Gesetz keinen Mindestbetrag (`keiner`); die Bewerbung hat einen eigenen Betrag (§ 12 Abs 2).
* **Bewerbung: Untergrenze und Obergrenze, beide mit dem Betrag der Gehaltsstufe 2.** Nach § 12 Abs 2 beträgt der Ersatzanspruch
  mindestens drei Monatsbezüge, wenn die Bewerberin bei diskriminierungsfreier Auswahl die Stelle erhalten hätte (lit a); bis zu
  drei Monatsbezüge, wenn sie im Aufnahmeverfahren diskriminiert wurde, aber die Stelle wegen besserer Eignung der anderen auch
  ohne Diskriminierung nicht erhalten hätte (lit b). Der letzte Satz des Absatzes sagt, dass in beiden Fällen der für die
  Gehaltsstufe 2 der Dienstklasse V gebührende Betrag maßgeblich ist; der Monatsbezug der Stelle spielt keine Rolle. Der Betrag
  ist eine Eingabe. Ob der Betrag den Vermögensschaden oder die Entschädigung abdeckt, sagt der Wortlaut nicht: Lesart.
* **Beweislast in mehreren Wegen.** Die Glaubhaftmachung genügt zunächst (§ 24 Abs 1, § 70 Abs 1). Bei Diskriminierung im
  Dienst muss das Land Tirol beweisen, dass es wahrscheinlicher ist, dass keine Diskriminierung vorliegt (§ 24 Abs 1 Satz 2); bei
  Diskriminierung außerhalb des Dienstes der beklagte Rechtsträger (§ 70 Abs 1 Satz 2). Bei Belästigung müssen die glaubhaft
  gemachten Tatsachen widerlegt werden (§ 24 Abs 3, § 70 Abs 2). Für Ansprüche nach § 13 Abs 1 (Entgelt) gilt seit 12. 11. 2026
  § 24 Abs 2: Die Person muss die Verletzung der Pflichten des Landes glaubhaft machen. Dann muss das Land beweisen, dass keine
  Diskriminierung vorliegt (Satz 1), es sei denn, es weist nach, dass es den Pflichten offensichtlich unbeabsichtigt und nur in
  geringfügigem Ausmaß nicht nachgekommen ist; dann ist der Anspruch im Sinn des Abs 1 glaubhaft zu machen (Satz 2): die Person
  muss ihn also erst glaubhaft machen. Der Nachweis
  dieser Ausnahme ist daher eine Eingabe (`ausnahmeNachgewiesen`).
* **Fristen mit verschiedenem Beginn.** Die Fristen nach § 23 laufen ab Kenntnis (Ablauf des Tages), ab Zugang oder ab der
  Beendigung der Belästigung, je nach Absatz (`beginnFuer`). Ein Antrag auf ein Schlichtungsverfahren oder auf Prüfung bei der
  Gleichbehandlungskommission hemmt die Fristen des § 23 Abs 1 bis 9 (Abs 11); für § 69 nennt das Gesetz keine Hemmung. Die Verjährungsfristen von drei Jahren (§ 23 Abs 2, § 69 Abs 1 und 2) gelten nur für
  die dort genannten Ansprüche. Ansprüche aus der Hoheitsverwaltung (§ 69 Abs 1) haben im Gesetz keine Frist: `none` bedeutet
  ‚das Gesetz nennt keine Frist‘, nicht ‚keine Frist läuft‘.

## Anwendungsbereich

Das 1. Hauptstück gilt für den Landesdienst (§ 1); im Gemeindedienst und bei Gemeindeverbänden gilt es nach §§ 55 und 56
(LTI40054505, LTI40056147) sinngemäß, mit Abweichungen, die hier nicht geprüft sind.

## Nicht modelliert

* Die Diskriminierungsverbote selbst, die Rechtfertigungsgründe, das Benachteiligungsverbot und die Rechtsfolgen der Beendigung: modelliert sind nur Entschädigung, Bewerbungsersatz, Fristdauern und Beweislast.
* Die Rechnung der Hemmung nach § 23 Abs 11 (Antrag auf Schlichtungsverfahren oder auf Prüfung bei der
  Gleichbehandlungskommission; nur Abs 1 bis 9). Die Dauern hier gelten ohne Hemmung.
* Der Zusatzbeweis bei Belästigung: Der Rechtsträger muss beweisen, dass eine Abhilfe nicht schuldhaft unterlassen wurde
  (§ 24 Abs 3 Satz 3, § 70 Abs 2 Satz 3).
* Die Anträge der Beamtinnen und Beamten (§ 23 Abs 6 bis 9) stehen in `TirGlBG.Verfahren`; die Zuständigkeit (§ 23 Abs 10) ist
  nicht erfasst.
* Das Fristende (Wochenende, Feiertag, § 33 AVG oder § 903 ABGB). Hier wird nur die Dauer genannt.
* Die Höhe der Entschädigung über den Mindestbetrag hinaus (§ 21 und § 68, Bemessungsgrundsatz, kein Betrag).
* Die Ansprüche bei Entgelt, freiwilligen Sozialleistungen, Aus- und Weiterbildung und sonstigen Arbeitsbedingungen (§§ 13 bis 15,
  § 18) mit ihren Beträgen: nur die Frist ist erfasst. Der Aufstiegsersatz (§§ 16, 17) steht in `TirGlBG.Verfahren`. Die Diskriminierungsgründe der Abschnitte 1 und 2 sind auf das Geschlecht
  bezogen (§ 24 Abs 1); für die anderen Gründe gilt das Gesetz nach dem Wortlaut nur sinngemäß (§ 35), das ist hier nicht geprüft.
* Die Organisation der Kommissionen und der Gleichbehandlungsbeauftragten (§§ 39 bis 59); Anträge und Schlichtung (§§ 42, 46)
  stehen in `TirGlBG.Verfahren`.
* Die Abgrenzung zur Hoheitsverwaltung im Einzelfall (§ 69 Abs 1): ein Eingabeparameter, hier nicht modelliert.
* Die Übergangsregel des § 88 Abs 3 (Funktionsträger) und die Vorgängergesetze von 2005.

## Keine Judikatur

Abfrage am 29. 12. 2026 in den Rechtssätzen (Stichwort ‚Gleichbehandlungsgesetz Tirol‘, Justiz und
Landesverwaltungsgericht): keine Treffer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 Abs 2, § 20 Abs 1, § 23, § 24, § 67 bis § 70 Tir. GlBG | `mindestEntschaedigung`, `ersatzBewerbung`, `beweisfolgePflicht`

namespace AustrianLawLean.TirGlBG

open Grundlagen.Wertung

/-- Ansprüche, für die das Gesetz eine Frist, eine Verjährungsfrist oder eine Antragsfrist setzt. -/
inductive Anspruch where
  /-- § 12, § 23 Abs 1: Bewerbung (Gericht). -/
  | bewerbung
  /-- § 16, § 23 Abs 3: beruflicher Aufstieg vertraglich Bediensteter. -/
  | aufstiegVertrag
  /-- §§ 13, 14, 15 und 18, § 23 Abs 2: Entgelt, Sozialleistungen, Aus- und Weiterbildung, Arbeitsbedingungen (Verjährung, drei Jahre). -/
  | arbeitsbedingungenVertrag
  /-- § 19 erster Satz, § 23 Abs 4 Satz 1: Anfechtung einer Kündigung oder Entlassung (14 Tage). -/
  | anfechtungKuendigung
  /-- § 19 zweiter Satz, § 23 Abs 4 Satz 2: übrige Ansprüche wegen Kündigung oder Entlassung (sechs Monate). -/
  | kuendigungSonstige
  /-- § 20, § 23 Abs 5: Belästigung im Dienst (drei Jahre ab Beendigung der Belästigung). -/
  | belaestigungDienst
  /-- § 67 Abs 1, § 69 Abs 1: Diskriminierung außerhalb des Dienstes (Verjährung, drei Jahre), nicht bei der Hoheitsverwaltung. -/
  | diskriminierungAllgemein
  /-- § 67 Abs 2, § 69 Abs 2: Belästigung außerhalb des Dienstes (drei Jahre ab Beendigung der Belästigung). -/
  | belaestigungAllgemein
  /-- § 69 Abs 1 (Ausnahme): Diskriminierung bei der Besorgung von Aufgaben der Hoheitsverwaltung (keine Frist im Gesetz). -/
  | hoheitsverwaltung
  deriving DecidableEq, Repr

/-- Dauer einer Frist: in Tagen, Monaten oder Jahren. -/
inductive Frist where
  | tage (n : Nat)
  | monate (n : Nat)
  | jahre (n : Nat)
  deriving DecidableEq, Repr

/-- Dauer der Frist oder Verjährungsfrist nach § 23 und § 69. `none`: das Gesetz nennt für diesen Anspruch keine Frist
(kein ‚nein‘, siehe Befunde). Den Beginn gibt `beginnFuer`. Die Hemmung nach § 23 Abs 11 (Schlichtungsstelle oder
Gleichbehandlungskommission; nur § 23) ist nicht berücksichtigt. -/
def fristFuer : Anspruch → Option Frist
  | .bewerbung => some (.monate 6)
  | .aufstiegVertrag => some (.monate 6)
  | .arbeitsbedingungenVertrag => some (.jahre 3)
  | .anfechtungKuendigung => some (.tage 14)
  | .kuendigungSonstige => some (.monate 6)
  | .belaestigungDienst => some (.jahre 3)
  | .diskriminierungAllgemein => some (.jahre 3)
  | .belaestigungAllgemein => some (.jahre 3)
  | .hoheitsverwaltung => none

/-- Womit eine Frist beginnt (gleiche Werte in den vier Ländermodulen). -/
inductive Fristbeginn where
  /-- Mit Ablauf des Tages der Kenntnis. -/
  | ablaufDesTagesDerKenntnis
  /-- Ab Kenntnis (der Text nennt keinen Ablauf des Tages). -/
  | kenntnis
  /-- Ab Zugang der Kündigung, Entlassung oder Auflösung. -/
  | zugang
  /-- Ab Zugang; beim befristeten Dienstverhältnis, das durch Zeitablauf endet, ab dieser Beendigung. -/
  | zugangOderZeitablauf
  /-- Ab der Beendigung der Belästigung. -/
  | beendigungDerBelaestigung
  /-- Das Gesetz nennt keinen Beginn (Verjährung nach § 1486 ABGB oder Antragsfrist ohne Beginn). -/
  | imGesetzNichtGenannt
  deriving DecidableEq, Repr

/-- Beginn der Frist nach § 23 und § 69. `none`: das Gesetz nennt keine Frist. -/
def beginnFuer : Anspruch → Option Fristbeginn
  | .bewerbung => some .ablaufDesTagesDerKenntnis
  | .aufstiegVertrag => some .ablaufDesTagesDerKenntnis
  | .arbeitsbedingungenVertrag => some .imGesetzNichtGenannt
  | .anfechtungKuendigung => some .zugang
  | .kuendigungSonstige => some .zugang
  | .belaestigungDienst => some .beendigungDerBelaestigung
  | .diskriminierungAllgemein => some .imGesetzNichtGenannt
  | .belaestigungAllgemein => some .beendigungDerBelaestigung
  | .hoheitsverwaltung => none

/-- Die Anfechtung läuft ab Zugang der Kündigung, die Belästigung ab ihrem Ende. -/
example : beginnFuer .anfechtungKuendigung = some .zugang ∧ beginnFuer .belaestigungDienst = some .beendigungDerBelaestigung :=
  ⟨rfl, rfl⟩

/-- Ausgewiesen (Entfaltung der Tabelle): Bewerbung sechs Monate, Anfechtung einer Kündigung 14 Tage. -/
example : fristFuer .bewerbung = some (.monate 6) ∧ fristFuer .anfechtungKuendigung = some (.tage 14) := ⟨rfl, rfl⟩

/-- Nicht-Leerheit: die Anfechtung (Tage) und die Verjährung (Jahre) sind verschieden. -/
example : fristFuer .anfechtungKuendigung ≠ fristFuer .belaestigungDienst := by decide

/-- Grenzfall: die Hoheitsverwaltung hat im Gesetz keine Frist (`none`), die Diskriminierung außerhalb drei Jahre. -/
example : fristFuer .hoheitsverwaltung = none ∧ fristFuer .diskriminierungAllgemein = some (.jahre 3) := ⟨rfl, rfl⟩

/-- § 20 Abs 1 und § 67 Abs 2: Mindestbetrag der Entschädigung für die persönliche Beeinträchtigung in Cent
(100 000 Cent = 1 000 Euro). -/
def belaestigungMindestCent : Nat := 100000

/-- Ergebnis des Mindestbetrags. `keiner`: das Gesetz setzt für diesen Anspruch keinen Mindestbetrag.
`nichtFaellig`: der Nachteil besteht nur in einer Vermögenseinbuße. `offen`: unklar. -/
inductive Mindestbetrag where
  | cent (n : Nat)
  | keiner
  | nichtFaellig
  | offen
  deriving DecidableEq, Repr

/-- Belästigung im Dienst (§ 20 Abs 1) und außerhalb (§ 67 Abs 2): `persoenlicheBeeintraechtigung` (Eingabe) ist `ja`, wenn der
Nachteil nicht nur in einer Vermögenseinbuße besteht. Für die übrigen Ansprüche gibt es keinen Mindestbetrag. -/
def mindestEntschaedigung : Anspruch → Wertung → Mindestbetrag
  | .belaestigungDienst, .ja => .cent belaestigungMindestCent
  | .belaestigungDienst, .nein => .nichtFaellig
  | .belaestigungDienst, .offen => .offen
  | .belaestigungAllgemein, .ja => .cent belaestigungMindestCent
  | .belaestigungAllgemein, .nein => .nichtFaellig
  | .belaestigungAllgemein, .offen => .offen
  | _, _ => .keiner

/-- Beispiele: der Mindestbetrag gilt bei Belästigung mit persönlicher Beeinträchtigung, sonst nicht. -/
example : mindestEntschaedigung .belaestigungDienst .ja = .cent 100000 := rfl
example : mindestEntschaedigung .belaestigungAllgemein .nein = .nichtFaellig := rfl
example : mindestEntschaedigung .bewerbung .ja = .keiner := rfl

/-- Ergebnis des Bewerbungsersatzes nach § 12 Abs 2. `mindestens n`: lit a, drei Monatsbezüge (der Betrag der Gehaltsstufe 2).
`hoechstens n`: lit b, bis zu drei dieser Beträge. `nachAllgemeinem`: weder lit a noch lit b. -/
inductive Ersatz where
  | mindestens (n : Nat)
  | hoechstens (n : Nat)
  | nachAllgemeinem
  deriving DecidableEq, Repr

/-- Der Fall des § 12 Abs 2 (Tatfrage, Eingabe). -/
inductive Bewerbungsfall where
  /-- lit a: bei diskriminierungsfreier Auswahl hätte die Bewerberin die Stelle erhalten. -/
  | haetteStelleErhalten
  /-- lit b: im Aufnahmeverfahren diskriminiert, die Stelle wegen besserer Eignung der anderen auch ohne Diskriminierung nicht erhalten. -/
  | bessereEignungAnderer
  /-- Weder lit a noch lit b. -/
  | keinerDerBeiden
  deriving DecidableEq, Repr

/-- § 12 Abs 2 in Cent. `gehaltsstufe2Cent` (Eingabe): der Betrag der Gehaltsstufe 2 der Dienstklasse V eines Beamten der
allgemeinen Verwaltung. Nach dem letzten Satz des § 12 Abs 2 ist dieser Betrag in beiden Fällen maßgeblich; der Monatsbezug der
Stelle hat hier keine Bedeutung. lit a: drei dieser Beträge als Untergrenze; lit b: höchstens drei. -/
def ersatzBewerbung : Bewerbungsfall → Nat → Ersatz
  | .haetteStelleErhalten, gehaltsstufe2Cent => .mindestens (3 * gehaltsstufe2Cent)
  | .bessereEignungAnderer, gehaltsstufe2Cent => .hoechstens (3 * gehaltsstufe2Cent)
  | .keinerDerBeiden, _ => .nachAllgemeinem

/-- Beispiele: lit a ist eine Untergrenze, lit b eine Obergrenze, ohne Fall gibt es keinen Betrag. Der Betrag ist die
Gehaltsstufe 2 (120 000 Cent), nicht der Monatsbezug der Stelle. -/
example : ersatzBewerbung .haetteStelleErhalten 120000 = .mindestens 360000 := rfl
example : ersatzBewerbung .bessereEignungAnderer 120000 = .hoechstens 360000 := rfl
example : ersatzBewerbung .keinerDerBeiden 120000 = .nachAllgemeinem := rfl

/-- Die Beweisart hängt vom Anspruch ab. `dienst` und `allgemein`: § 24 Abs 1 und § 70 Abs 1 (Gegenbeweis, dass es
wahrscheinlicher ist, dass keine Diskriminierung vorliegt). `belaestigung`: § 24 Abs 3 und § 70 Abs 2 (Gegenbeweis, dass die
glaubhaft gemachten Tatsachen nicht zutreffen). Die Pflichtverletzung nach § 24 Abs 2 hat eine eigene Funktion. -/
inductive Beweisart where
  | dienst
  | allgemein
  | belaestigung
  deriving DecidableEq, Repr

/-- Ergebnis der Beweislast. `glaubhaftUndGegenbeweis`: die Gegenseite muss beweisen, dass es wahrscheinlicher ist, dass
keine Diskriminierung vorliegt. `tatsachenWiderlegen`: die Gegenseite muss beweisen, dass die glaubhaft gemachten Tatsachen
nicht zutreffen. `rechtstraegerMussBeweisen`: das Land muss beweisen, dass keine Diskriminierung vorliegt (§ 24 Abs 2 Satz 1).
`mussGlaubhaftMachen`: es gilt Abs 1, die Person muss den Anspruch erst glaubhaft machen (§ 24 Abs 2 Satz 2).
`keineVerlagerung`: ohne Glaubhaftmachung keine Verlagerung (Lesart). `offen`: der Wortlaut entscheidet es nicht. -/
inductive Beweisfolge where
  | glaubhaftUndGegenbeweis
  | tatsachenWiderlegen
  | rechtstraegerMussBeweisen
  | mussGlaubhaftMachen
  | keineVerlagerung
  | offen
  deriving DecidableEq, Repr

/-- Die Beweisfolge hängt von der Beweisart und davon ab, ob der Anspruch glaubhaft gemacht ist (`ja`), nicht (`nein`) oder
ob das offen ist. -/
def beweisfolge : Beweisart → Wertung → Beweisfolge
  | .dienst, .ja => .glaubhaftUndGegenbeweis
  | .dienst, .nein => .keineVerlagerung
  | .dienst, .offen => .offen
  | .allgemein, .ja => .glaubhaftUndGegenbeweis
  | .allgemein, .nein => .keineVerlagerung
  | .allgemein, .offen => .offen
  | .belaestigung, .ja => .tatsachenWiderlegen
  | .belaestigung, .nein => .keineVerlagerung
  | .belaestigung, .offen => .offen

/-- § 24 Abs 2 (Ansprüche nach § 13 Abs 1): `glaubhaft` (Eingabe): die Person kann die Pflichtverletzung des Landes
glaubhaft machen. `ausnahmeNachgewiesen` (Eingabe): das Land hat nachgewiesen, dass es den Pflichten offensichtlich
unbeabsichtigt und nur in geringfügigem Ausmaß nicht nachgekommen ist. Ohne die Voraussetzung oder mit der Ausnahme gilt
Abs 1: die Person muss den Anspruch glaubhaft machen (`mussGlaubhaftMachen`). -/
def beweisfolgePflicht (glaubhaft ausnahmeNachgewiesen : Wertung) : Beweisfolge :=
  match glaubhaft, ausnahmeNachgewiesen with
  | .nein, _ => .mussGlaubhaftMachen
  | .ja, .ja => .mussGlaubhaftMachen
  | .ja, .nein => .rechtstraegerMussBeweisen
  | .ja, .offen => .offen
  | .offen, .ja => .mussGlaubhaftMachen
  | .offen, _ => .offen

/-- Die Regel des § 24 Abs 2 gilt nur für Vorgänge ab dem 12. 11. 2026 (Kopf, Geltungsbeginn). -/
def pflichtverletzungBeginn : Grundlagen.Datum := ⟨2026, 11, 12⟩

/-- Erster Tag der geprüften Fassung: 1. 6. 2026 (Kopf, Geltungsbeginn). -/
def geltungsbeginn : Grundlagen.Datum := ⟨2026, 6, 1⟩

/-- Ergebnis am `stichtag`: `none`, wenn der Vorgang vor dem Geltungsbeginn liegt (diese Fassung sagt dazu nichts). -/
def amStichtag {α : Type} (stichtag : Grundlagen.Datum) (x : α) : Option α :=
  if Grundlagen.Datum.le geltungsbeginn stichtag then some x else none

/-- Frist am `stichtag` (siehe `fristFuer`). -/
def fristAm (stichtag : Grundlagen.Datum) (a : Anspruch) : Option (Option Frist) :=
  amStichtag stichtag (fristFuer a)

/-- Mindestbetrag am `stichtag` (siehe `mindestEntschaedigung`). -/
def mindestAm (stichtag : Grundlagen.Datum) (a : Anspruch) (w : Wertung) : Option Mindestbetrag :=
  amStichtag stichtag (mindestEntschaedigung a w)

/-- Beweisfolge am `stichtag` (§ 24 Abs 2 erst ab 12. 11. 2026). Lesart: maßgeblich ist der Tag des Vorgangs, nicht der des
Verfahrens; eine Übergangsregel dazu hat das Gesetz nicht. -/
def beweisfolgePflichtAm (stichtag : Grundlagen.Datum) (glaubhaft ausnahmeNachgewiesen : Wertung) : Option Beweisfolge :=
  if Grundlagen.Datum.le pflichtverletzungBeginn stichtag then some (beweisfolgePflicht glaubhaft ausnahmeNachgewiesen)
  else none

/-- Grenzfall: § 24 Abs 2 gilt ab dem 12. 11. 2026, am Vortag noch nicht; der Vortag des Geltungsbeginns ist nicht geprüft. -/
example : beweisfolgePflichtAm ⟨2026, 11, 11⟩ .ja .nein = none := by decide
example : beweisfolgePflichtAm ⟨2026, 11, 12⟩ .ja .nein = some .rechtstraegerMussBeweisen := by decide
example : beweisfolgePflichtAm ⟨2026, 11, 12⟩ .ja .ja = some .mussGlaubhaftMachen := by decide
example : amStichtag ⟨2026, 5, 31⟩ (beweisfolge .dienst .ja) = none := by decide
example : fristAm ⟨2026, 6, 1⟩ .bewerbung = some (some (.monate 6)) := by decide

/-- Ausgewiesen (folgt aus der Definition): den Gegenbeweis der Diskriminierung gibt es nur nach gelungener Glaubhaftmachung. -/
theorem gegenbeweis_nur_bei_glaubhaft_tirol (w : Wertung)
    (h : beweisfolge .dienst w = .glaubhaftUndGegenbeweis) : w = .ja := by
  cases w with
  | ja => rfl
  | nein => simp [beweisfolge] at h
  | offen => simp [beweisfolge] at h

/-- Nicht-Leerheit: die Beweisarten führen zu verschiedenen Folgen, wenn die Glaubhaftmachung gelingt. -/
example : beweisfolge .dienst .ja ≠ beweisfolge .belaestigung .ja := by decide
example : beweisfolge .dienst .offen = .offen := rfl

/-- Der Fristbeginn je Anspruch, wie er im Gesetz steht. -/
theorem beginn_tabelle_tirol :
    beginnFuer .bewerbung = some .ablaufDesTagesDerKenntnis ∧
    beginnFuer .aufstiegVertrag = some .ablaufDesTagesDerKenntnis ∧
    beginnFuer .arbeitsbedingungenVertrag = some .imGesetzNichtGenannt ∧
    beginnFuer .anfechtungKuendigung = some .zugang ∧
    beginnFuer .kuendigungSonstige = some .zugang ∧
    beginnFuer .belaestigungDienst = some .beendigungDerBelaestigung ∧
    beginnFuer .diskriminierungAllgemein = some .imGesetzNichtGenannt ∧
    beginnFuer .belaestigungAllgemein = some .beendigungDerBelaestigung ∧
    beginnFuer .hoheitsverwaltung = none := by decide

end AustrianLawLean.TirGlBG
