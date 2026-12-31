import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Gleichbehandlungs- und Antidiskriminierungsgesetz (Bgld. GADG): Mindestentschädigung, Bewerbungsersatz, Fristen, Beweislast

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (LGBl. Nr. 68/2026, Gesetzesnummer 20001598, in Kraft mit dem
1. 10. 2026 nach § 68 Abs 1; RIS-Kopf).
Quellen (RIS, Landesnormen, CC BY 4.0): § 22 (LBG40029672), § 26 (LBG40029676), § 29 (LBG40029679),
§ 30 (LBG40029680), § 32 (LBG40029682), § 33 (LBG40029683), § 38 (LBG40029688), § 39 (LBG40029689),
§ 40 (LBG40029690), § 67 (LBG40029717), § 68 (LBG40029718).

## Geltungsbeginn

Das Modell gilt für Vorgänge ab dem Inkrafttreten am 1. 10. 2026 (§ 68 Abs 1; Funktion `fristAm` und `mindestAm`). Nach § 68
Abs 3 tritt das Bgld. Antidiskriminierungsgesetz (LGBl. Nr. 84/2005 in der Fassung LGBl. Nr. 40/2026) mit dem Inkrafttreten
außer Kraft. Die Übergangsbestimmung § 67 übernimmt die laufenden Verfahren; sie ist nicht modelliert, ebenso wenig die Fristen
und Beträge des bisherigen Gesetzes. Für frühere Fälle ist das Ergebnis nicht geprüft.

## Befunde

* **Mindestbetrag 1 500 Euro bei Belästigung, zwei Stellen.** Nach § 30 Abs 3 (vertraglich Bedienstete und Beamtinnen oder Beamte
  nach § 32 Abs 9) und nach § 39 Abs 2 (Antidiskriminierung) hat die belästigte Person „mindestens 1 500 Euro“ als Entschädigung,
  „soweit der Nachteil nicht in einer Vermögenseinbuße besteht“. Für die Entschädigung der persönlichen Beeinträchtigung bei den
  übrigen Ansprüchen nennt das Gesetz keinen Mindestbetrag. Die Bewerbung hat einen eigenen Betrag (§ 22 Abs 2).
* **Bewerbung: Untergrenze in der ersten Ziffer, Obergrenze in der zweiten, beide mit dem Betrag der Gehaltsstufe 2.** Nach § 22 Abs 2 beträgt der Ersatzanspruch
  mindestens drei Monatsbezüge, wenn die Bewerberin bei diskriminierungsfreier Auswahl die Stelle erhalten hätte (Ziffer 1).
  Ist sie wegen besserer Eignung der anderen Person auch ohne Diskriminierung nicht zum Zug gekommen, beträgt er „bis zu drei
  Monatsbezüge“ (Ziffer 2): eine Obergrenze, keine feste Summe. Der Schlussteil nach der Aufzählung („des für die Gehaltsstufe 2
  der Dienstklasse V der Landesbeamten der allgemeinen Verwaltung gebührenden Betrages“) gilt für beide Ziffern; der Monatsbezug
  der Stelle spielt keine Rolle (ebenso ist § 26 Abs 2 gebaut).
* **Beweislast in drei Wegen.** Die Glaubhaftmachung genügt zunächst (§ 33 Abs 1, § 40 Abs 1). Bei Belästigung muss die
  beklagte Partei die glaubhaft gemachten Tatsachen widerlegen, nicht nur die Diskriminierung ausschließen (§ 40 Abs 2). Ist die
  Glaubhaftmachung wegen einer Pflichtverletzung des Rechtsträgers bei Ansprüchen nach § 23 Abs 1 nicht möglich, ist der Anspruch
  nur zu behaupten, und der Rechtsträger muss beweisen, dass keine Diskriminierung vorliegt (§ 33 Abs 2 Satz 1). Der Rechtsträger
  kann es vermeiden, indem er nachweist, dass er den Verpflichtungen offensichtlich unbeabsichtigt und nur in geringfügigem Ausmaß
  nicht nachgekommen ist; dann ist der Anspruch im Sinn des Abs 1 glaubhaft zu machen (§ 33 Abs 2 Satz 2). Dieser Nachweis ist eine
  Eingabe (`ausnahmeNachgewiesen`).
* **Fristen mit verschiedenem Beginn.** Die Fristen nach § 32 laufen ab Kenntnis (Ablauf des Tages), ab Zugang oder ab der
  Beendigung der Belästigung, je nach Absatz (`beginnFuer`). Ein Antrag auf ein Schlichtungsverfahren nach § 56 oder auf Prüfung
  bei der oder dem Gleichbehandlungsbeauftragten oder der Kommission hemmt die Fristen des § 32 Abs 1 bis 9 (§ 32 Abs 11); für
  § 39 nennt das Gesetz keine Hemmung. Die Verjährungsfristen von drei Jahren (§ 32 Abs 3, Abs 6, Abs 9, § 39 Abs 4 Satz 2) gelten nach dem
  Wortlaut nur für diese Ansprüche. Ansprüche aus der Hoheitsverwaltung (§ 39 Abs 4 Satz 1) haben im Gesetz keine Frist: `none`
  bedeutet ‚das Gesetz nennt keine Frist‘, nicht ‚keine Frist läuft‘.

## Nicht modelliert

* Die Diskriminierungsverbote selbst, die Rechtfertigungsgründe, das Benachteiligungsverbot und die Rechtsfolgen der Beendigung: modelliert sind nur Entschädigung, Bewerbungsersatz, Fristdauern und Beweislast.
* Die Rechnung der Hemmung nach § 32 Abs 11 (Antrag auf Schlichtungsverfahren nach § 56, Prüfung bei der oder dem
  Gleichbehandlungsbeauftragten oder der Kommission; nur für § 32 Abs 1 bis 9). Die Dauern hier gelten ohne Hemmung.
* Das Fristende (Wochenende, Feiertag, § 33 AVG oder § 903 ABGB). Hier wird nur die Dauer genannt.
* Den Vorrang des Amtshaftungsrechts (§ 39 Abs 1): ob dieses Gesetz einen Anspruch überhaupt begründet.
* Die Höhe der Entschädigung über den Mindestbetrag hinaus (§ 39 Abs 3, Bemessungsgrundsätze, kein Betrag).
* Die Ansprüche bei Diskriminierung in Entgelt (§ 23 Abs 1) mit ihren Beträgen: nur die Frist ist erfasst; der
  Aufstiegsersatz (§§ 26, 27) steht in `BgldGlBG.Verfahren`.
* Der Zusatzbeweis bei Belästigung: der Rechtsträger muss beweisen, dass eine Abhilfe nicht schuldhaft unterlassen wurde
  (§ 33 Abs 3 Satz 3, § 40 Abs 2 Satz 3).
* Die Übergangsbestimmung § 67 Abs 11: War eine Ausschreibung beim Inkrafttreten schon erfolgt, gelten für diese Aufnahme statt
  der §§ 7 bis 9 (Einreihung, Ausschreibung, Auswahl) die §§ 7 und 8 Bgld. ADG und §§ 4 bis 6 Bgld. L-GBG (Fassung LGBl. Nr. 40/2026).
  Diese sind nicht modelliert.
* Die Entgeltinformation (§ 13), die Entgeltbewertung (§ 16) und die Statistik (§ 17) und die
  Organisation der Organe, soweit sie nicht in `BgldGlBG.Organe` steht (die Frauenförderung der §§ 18 bis 21 steht in
  `BgldGlBG.Foerderung`); das Schlichtungsverfahren (§ 56) als Verfahren; die Websites (§ 59) stehen in
  `Grundlagen.LandesWebzugang`; Auskunft und Bericht (§§ 14, 15) und Anträge an die Kommission (§ 50) stehen in `BgldGlBG.Verfahren`.
* Die Abgrenzung zur Hoheitsverwaltung im Einzelfall (§ 39 Abs 4 Satz 1): ein Eingabeparameter, hier nicht modelliert.
* Die Zuständigkeit der Dienstbehörden (§ 32 Abs 10, DVG); die Fristen der Anträge (§ 32 Abs 6 bis 9) stehen in
  `BgldGlBG.Verfahren`.

## Keine Judikatur

Abfrage am 29. 12. 2026 in den Rechtssätzen (Stichwort ‚Gleichbehandlungsgesetz Burgenland‘, Justiz und
Landesverwaltungsgericht): keine Treffer. Das Gesetz gilt erst seit 1. 10. 2026.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 Abs 2, § 30 Abs 3, § 32 Abs 1 bis 9, § 33 und § 40 Bgld. GADG, § 39 Abs 2 und 4 | `fristFuer`, `mindestEntschaedigung`, `ersatzBewerbung`, `beweisfolgeEntgelt`

namespace AustrianLawLean.BgldGlBG

open Grundlagen.Wertung

/-- Ansprüche, für die das Gesetz eine Frist, eine Verjährungsfrist oder eine Antragsfrist setzt. -/
inductive Anspruch where
  /-- § 22 Abs 1, § 32 Abs 1: Bewerbung um ein Dienst- oder Ausbildungsverhältnis (Gericht). -/
  | bewerbung
  /-- § 26, § 32 Abs 2: beruflicher Aufstieg vertraglich Bediensteter (Gericht). -/
  | aufstiegVertrag
  /-- §§ 23, 24, 25 und 28, § 32 Abs 3: Arbeitsbedingungen vertraglich Bediensteter (Verjährung, drei Jahre). -/
  | arbeitsbedingungenVertrag
  /-- § 29 Abs 1, § 32 Abs 4 Satz 1: Anfechtung einer Kündigung, Entlassung oder Auflösung (14 Tage). -/
  | anfechtungKuendigung
  /-- § 29 Abs 2, § 32 Abs 4 Satz 1: Feststellungsklage bei befristetem Dienstverhältnis (14 Tage). -/
  | feststellungsklage
  /-- § 29 Abs 3, § 32 Abs 4 Satz 2: übrige Ansprüche wegen Kündigung oder Beendigung (sechs Monate). -/
  | kuendigungSonstige
  /-- § 30, § 32 Abs 5: Belästigung vertraglich Bediensteter (drei Jahre ab Beendigung der Belästigung). -/
  | belaestigungDienst
  /-- § 32 Abs 6: Arbeitsbedingungen von Beamtinnen und Beamten nach §§ 23, 24, 25 und 28 (drei Jahre, Antrag bei der Dienstbehörde). -/
  | arbeitsbedingungenBeamte
  /-- § 32 Abs 7: beruflicher Aufstieg von Beamtinnen und Beamten nach § 27 (sechs Monate, Antrag bei der Dienstbehörde). -/
  | aufstiegBeamte
  /-- § 32 Abs 8: Anfechtung der Kündigung einer provisorischen Beamtin oder eines provisorischen Beamten (14 Tage, Dienstbehörde). -/
  | kuendigungProvisorisch
  /-- § 32 Abs 9, § 30: Belästigung von Beamtinnen und Beamten (drei Jahre; Mindestbetrag wie § 30 Abs 3). -/
  | belaestigungBeamte
  /-- § 39 Abs 2 und 4 Satz 2: Belästigung nach § 38 (drei Jahre ab Beendigung der Belästigung). -/
  | belaestigungAntidiskriminierung
  /-- § 39 Abs 4 Satz 1: Diskriminierung außerhalb der Hoheitsverwaltung (drei Jahre, Verjährung nach § 1486 ABGB). -/
  | diskriminierungAllgemein
  /-- § 39 Abs 4 Satz 1: Ansprüche aus Diskriminierung bei der Hoheitsverwaltung (das Gesetz nennt dafür keine Frist). -/
  | hoheitsverwaltung
  deriving DecidableEq, Repr

/-- Dauer einer Frist: in Tagen, Monaten oder Jahren. -/
inductive Frist where
  | tage (n : Nat)
  | monate (n : Nat)
  | jahre (n : Nat)
  deriving DecidableEq, Repr

/-- Dauer der Frist oder Verjährungsfrist nach § 32 Abs 1 bis 9 und § 39 Abs 4. `none`: das Gesetz nennt für diesen
Anspruch keine Frist (kein „nein“: siehe Befunde). Den Beginn gibt `beginnFuer`. Die Hemmung nach § 32 Abs 11 (Schlichtungs- oder
Kommissionsverfahren, Gleichbehandlungsbeauftragte; nur § 32) ist nicht berücksichtigt. -/
def fristFuer : Anspruch → Option Frist
  | .bewerbung => some (.monate 6)
  | .aufstiegVertrag => some (.monate 6)
  | .arbeitsbedingungenVertrag => some (.jahre 3)
  | .anfechtungKuendigung => some (.tage 14)
  | .feststellungsklage => some (.tage 14)
  | .kuendigungSonstige => some (.monate 6)
  | .belaestigungDienst => some (.jahre 3)
  | .arbeitsbedingungenBeamte => some (.jahre 3)
  | .aufstiegBeamte => some (.monate 6)
  | .kuendigungProvisorisch => some (.tage 14)
  | .belaestigungBeamte => some (.jahre 3)
  | .belaestigungAntidiskriminierung => some (.jahre 3)
  | .diskriminierungAllgemein => some (.jahre 3)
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

/-- Beginn der Frist nach § 32 Abs 1 bis 9 und § 39 Abs 4. `none`: das Gesetz nennt keine Frist. -/
def beginnFuer : Anspruch → Option Fristbeginn
  | .bewerbung => some .ablaufDesTagesDerKenntnis
  | .aufstiegVertrag => some .ablaufDesTagesDerKenntnis
  | .arbeitsbedingungenVertrag => some .imGesetzNichtGenannt
  | .anfechtungKuendigung => some .zugang
  | .feststellungsklage => some .zugang
  | .kuendigungSonstige => some .zugang
  | .belaestigungDienst => some .beendigungDerBelaestigung
  | .arbeitsbedingungenBeamte => some .imGesetzNichtGenannt
  | .aufstiegBeamte => some .ablaufDesTagesDerKenntnis
  | .kuendigungProvisorisch => some .ablaufDesTagesDerKenntnis
  | .belaestigungBeamte => some .beendigungDerBelaestigung
  | .belaestigungAntidiskriminierung => some .beendigungDerBelaestigung
  | .diskriminierungAllgemein => some .imGesetzNichtGenannt
  | .hoheitsverwaltung => none

/-- Die Kündigung läuft ab Zugang, die provisorische Kündigung ab Ablauf des Tages der Kenntnis. -/
example : beginnFuer .anfechtungKuendigung = some .zugang ∧
    beginnFuer .kuendigungProvisorisch = some .ablaufDesTagesDerKenntnis := ⟨rfl, rfl⟩

/-- Ausgewiesen (Entfaltung der Tabelle): Bewerbung sechs Monate, Anfechtung einer Kündigung 14 Tage. -/
example : fristFuer .bewerbung = some (.monate 6) ∧ fristFuer .anfechtungKuendigung = some (.tage 14) := ⟨rfl, rfl⟩

/-- Nicht-Leerheit: die Anfechtungsfrist (Tage) und die Verjährung (Jahre) sind verschieden. -/
example : fristFuer .anfechtungKuendigung ≠ fristFuer .belaestigungDienst := by decide

/-- Grenzfall: die Hoheitsverwaltung hat im Gesetz keine Frist (`none`), die Belästigung drei Jahre. -/
example : fristFuer .hoheitsverwaltung = none ∧ fristFuer .belaestigungAntidiskriminierung = some (.jahre 3) := ⟨rfl, rfl⟩

/-- § 30 Abs 3 und § 39 Abs 2 Satz 2: Mindestbetrag der Entschädigung für die persönliche Beeinträchtigung in Cent
(150 000 Cent = 1 500 Euro). -/
def belaestigungMindestCent : Nat := 150000

/-- Ergebnis des Mindestbetrags. `keiner`: das Gesetz setzt für diesen Anspruch keinen Mindestbetrag.
`nichtFaellig`: der Nachteil besteht nur in einer Vermögenseinbuße (dann keine Entschädigung für die persönliche
Beeinträchtigung). `offen`: unklar. -/
inductive Mindestbetrag where
  | cent (n : Nat)
  | keiner
  | nichtFaellig
  | offen
  deriving DecidableEq, Repr

/-- Belästigung nach § 30 Abs 3 (auch Beamtinnen und Beamte nach § 32 Abs 9) und § 39 Abs 2: `persoenlicheBeeintraechtigung`
(Eingabe) ist `ja`, wenn der Nachteil nicht nur in einer Vermögenseinbuße besteht. Für die übrigen Ansprüche gibt es keinen
Mindestbetrag. -/
def mindestEntschaedigung : Anspruch → Wertung → Mindestbetrag
  | .belaestigungDienst, .ja => .cent belaestigungMindestCent
  | .belaestigungDienst, .nein => .nichtFaellig
  | .belaestigungDienst, .offen => .offen
  | .belaestigungBeamte, .ja => .cent belaestigungMindestCent
  | .belaestigungBeamte, .nein => .nichtFaellig
  | .belaestigungBeamte, .offen => .offen
  | .belaestigungAntidiskriminierung, .ja => .cent belaestigungMindestCent
  | .belaestigungAntidiskriminierung, .nein => .nichtFaellig
  | .belaestigungAntidiskriminierung, .offen => .offen
  | _, _ => .keiner

/-- Beispiele: der Mindestbetrag gilt bei Belästigung mit persönlicher Beeinträchtigung, sonst nicht. -/
example : mindestEntschaedigung .belaestigungAntidiskriminierung .ja = .cent 150000 := rfl
example : mindestEntschaedigung .belaestigungDienst .nein = .nichtFaellig := rfl
example : mindestEntschaedigung .belaestigungBeamte .ja = .cent 150000 := rfl
example : mindestEntschaedigung .bewerbung .ja = .keiner := rfl

/-- Ergebnis des Bewerbungsersatzes nach § 22 Abs 2. `mindestens n`: Ziffer 1, drei Beträge der Gehaltsstufe 2 der Dienstklasse V.
`hoechstens n`: Ziffer 2, bis zu drei dieser Beträge. `nachAllgemeinem`: weder Ziffer 1 noch
Ziffer 2 trifft zu; dann setzt § 22 Abs 2 keinen Betrag, es gelten die allgemeinen Ansprüche nach § 22 Abs 1
(Vermögensschaden und Entschädigung für die persönliche Beeinträchtigung). -/
inductive Ersatz where
  | mindestens (n : Nat)
  | hoechstens (n : Nat)
  | nachAllgemeinem
  deriving DecidableEq, Repr

/-- Der Fall des § 22 Abs 2 (Tatfrage, Eingabe). -/
inductive Bewerbungsfall where
  /-- Ziffer 1: bei diskriminierungsfreier Auswahl aufgrund der besseren Eignung hätte die Bewerberin die Planstelle erhalten. -/
  | haetteStelleErhalten
  /-- Ziffer 2: im Aufnahmeverfahren diskriminiert, die Planstelle wegen der besseren Eignung der anderen Person auch ohne Diskriminierung nicht erhalten. -/
  | bessereEignungAnderer
  /-- Weder Ziffer 1 noch Ziffer 2. -/
  | keinerDerBeiden
  deriving DecidableEq, Repr

/-- § 22 Abs 2 in Cent. `gehaltsstufe2Cent` (Eingabe): der Betrag der Gehaltsstufe 2 der Dienstklasse V der Landesbeamten der
allgemeinen Verwaltung. Der Schlussteil des § 22 Abs 2 gilt für beide Ziffern; der Monatsbezug der Stelle hat keine Bedeutung.
Ziffer 1 gibt mindestens drei dieser Beträge, Ziffer 2 höchstens drei. -/
def ersatzBewerbung : Bewerbungsfall → Nat → Ersatz
  | .haetteStelleErhalten, gehaltsstufe2Cent => .mindestens (3 * gehaltsstufe2Cent)
  | .bessereEignungAnderer, gehaltsstufe2Cent => .hoechstens (3 * gehaltsstufe2Cent)
  | .keinerDerBeiden, _ => .nachAllgemeinem

/-- Beispiele: Ziffer 1 ist eine Untergrenze, Ziffer 2 eine Obergrenze, ohne Ziffer gibt es keinen Betrag. Der Betrag ist die
Gehaltsstufe 2 (120 000 Cent): auch bei einer Stelle mit 3 000 Euro Monatsbezug ist die Untergrenze 3 600 Euro. -/
example : ersatzBewerbung .haetteStelleErhalten 120000 = .mindestens 360000 := rfl
example : ersatzBewerbung .bessereEignungAnderer 120000 = .hoechstens 360000 := rfl
example : ersatzBewerbung .keinerDerBeiden 120000 = .nachAllgemeinem := rfl

/-- Die Beweisart hängt vom Anspruch ab (§ 33 Abs 1 und 3, § 40 Abs 1 und 2). `diskriminierung`: § 33 Abs 1 und § 40 Abs 1
(Gegenbeweis, dass es wahrscheinlicher ist, dass keine Diskriminierung vorliegt). `belaestigung`: § 40 Abs 2 und § 33 Abs 3
(Gegenbeweis, dass die glaubhaft gemachten Tatsachen nicht zutreffen). -/
inductive Beweisart where
  | diskriminierung
  | belaestigung
  deriving DecidableEq, Repr

/-- Ergebnis der Beweislast. `glaubhaftUndGegenbeweis`: die Gegenseite muss beweisen, dass es wahrscheinlicher ist,
dass keine Diskriminierung vorliegt. `tatsachenWiderlegen`: die Gegenseite muss beweisen, dass die glaubhaft gemachten
Tatsachen nicht zutreffen. `nurBehauptetRechtstraegerBeweist`: der Anspruch ist nur zu behaupten, der Rechtsträger muss
beweisen (§ 33 Abs 2 Satz 1). `mussGlaubhaftMachen`: es gilt Abs 1, die Person muss den Anspruch erst glaubhaft machen (§ 33 Abs 2 Satz 2).
`keineVerlagerung`: ohne Glaubhaftmachung keine Verlagerung (Lesart). `offen`: der Wortlaut
entscheidet es nicht. -/
inductive Beweisfolge where
  | glaubhaftUndGegenbeweis
  | tatsachenWiderlegen
  | nurBehauptetRechtstraegerBeweist
  | mussGlaubhaftMachen
  | keineVerlagerung
  | offen
  deriving DecidableEq, Repr

/-- Die Beweisfolge hängt von der Beweisart und davon ab, ob der Anspruch glaubhaft gemacht ist (`ja`), nicht (`nein`)
oder ob das offen ist. -/
def beweisfolge : Beweisart → Wertung → Beweisfolge
  | .diskriminierung, .ja => .glaubhaftUndGegenbeweis
  | .diskriminierung, .nein => .keineVerlagerung
  | .diskriminierung, .offen => .offen
  | .belaestigung, .ja => .tatsachenWiderlegen
  | .belaestigung, .nein => .keineVerlagerung
  | .belaestigung, .offen => .offen

/-- § 33 Abs 2 (Ansprüche nach § 23 Abs 1, Entgelt). `pflichtverletzungHindert` (Eingabe): die Glaubhaftmachung ist nicht
möglich, weil der Rechtsträger Pflichten nach §§ 8, 9 Abs 1 erster Satz und Abs 2 oder §§ 13 bis 16 nicht erfüllt hat.
`ausnahmeNachgewiesen` (Eingabe): der Rechtsträger hat nachgewiesen, dass er sie offensichtlich unbeabsichtigt und nur in
geringfügigem Ausmaß nicht erfüllt hat. Ohne die Voraussetzung oder mit der Ausnahme gilt Abs 1: die Person muss glaubhaft
machen (`mussGlaubhaftMachen`). -/
def beweisfolgeEntgelt (pflichtverletzungHindert ausnahmeNachgewiesen : Wertung) : Beweisfolge :=
  match pflichtverletzungHindert, ausnahmeNachgewiesen with
  | .nein, _ => .mussGlaubhaftMachen
  | .ja, .ja => .mussGlaubhaftMachen
  | .ja, .nein => .nurBehauptetRechtstraegerBeweist
  | .ja, .offen => .offen
  | .offen, .ja => .mussGlaubhaftMachen
  | .offen, _ => .offen

/-- Ausgewiesen (folgt aus der Definition): den Gegenbeweis der Diskriminierung gibt es nur nach gelungener Glaubhaftmachung. -/
theorem gegenbeweis_nur_bei_glaubhaft_bgld (w : Wertung)
    (h : beweisfolge .diskriminierung w = .glaubhaftUndGegenbeweis) : w = .ja := by
  cases w with
  | ja => rfl
  | nein => simp [beweisfolge] at h
  | offen => simp [beweisfolge] at h

/-- Nicht-Leerheit: die Beweisarten führen zu verschiedenen Folgen, wenn die Glaubhaftmachung gelingt. -/
example : beweisfolge .diskriminierung .ja ≠ beweisfolge .belaestigung .ja := by decide
example : beweisfolgeEntgelt .ja .nein = .nurBehauptetRechtstraegerBeweist := rfl
example : beweisfolgeEntgelt .ja .ja = .mussGlaubhaftMachen := rfl
example : beweisfolge .diskriminierung .offen = .offen := rfl

/-- Erster Tag der geprüften Fassung: Inkrafttreten am 1. 10. 2026 nach § 68 Abs 1 (Kopf, Geltungsbeginn). -/
def geltungsbeginn : Grundlagen.Datum := ⟨2026, 10, 1⟩

/-- Ergebnis am `stichtag`: `none`, wenn der Vorgang vor dem Geltungsbeginn liegt (diese Fassung sagt dazu nichts). -/
def amStichtag {α : Type} (stichtag : Grundlagen.Datum) (x : α) : Option α :=
  if Grundlagen.Datum.le geltungsbeginn stichtag then some x else none

/-- Frist am `stichtag` (siehe `fristFuer`). -/
def fristAm (stichtag : Grundlagen.Datum) (a : Anspruch) : Option (Option Frist) :=
  amStichtag stichtag (fristFuer a)

/-- Mindestbetrag am `stichtag` (siehe `mindestEntschaedigung`). -/
def mindestAm (stichtag : Grundlagen.Datum) (a : Anspruch) (w : Wertung) : Option Mindestbetrag :=
  amStichtag stichtag (mindestEntschaedigung a w)

/-- Grenzfall: der Tag vor dem Geltungsbeginn ist nicht geprüft, der Geltungsbeginn selbst gilt. -/
example : fristAm ⟨2026, 9, 30⟩ .bewerbung = none := by decide
example : fristAm ⟨2026, 10, 1⟩ .bewerbung = some (some (.monate 6)) := by decide
example : mindestAm ⟨2026, 9, 30⟩ .belaestigungDienst .ja = none := by decide
example : mindestAm ⟨2026, 10, 1⟩ .belaestigungDienst .ja = some (.cent 150000) := by decide

/-- Der Fristbeginn je Anspruch, wie er im Gesetz steht. -/
theorem beginn_tabelle_bgld :
    beginnFuer .bewerbung = some .ablaufDesTagesDerKenntnis ∧
    beginnFuer .aufstiegVertrag = some .ablaufDesTagesDerKenntnis ∧
    beginnFuer .arbeitsbedingungenVertrag = some .imGesetzNichtGenannt ∧
    beginnFuer .anfechtungKuendigung = some .zugang ∧
    beginnFuer .feststellungsklage = some .zugang ∧
    beginnFuer .kuendigungSonstige = some .zugang ∧
    beginnFuer .belaestigungDienst = some .beendigungDerBelaestigung ∧
    beginnFuer .arbeitsbedingungenBeamte = some .imGesetzNichtGenannt ∧
    beginnFuer .aufstiegBeamte = some .ablaufDesTagesDerKenntnis ∧
    beginnFuer .kuendigungProvisorisch = some .ablaufDesTagesDerKenntnis ∧
    beginnFuer .belaestigungBeamte = some .beendigungDerBelaestigung ∧
    beginnFuer .belaestigungAntidiskriminierung = some .beendigungDerBelaestigung ∧
    beginnFuer .diskriminierungAllgemein = some .imGesetzNichtGenannt ∧
    beginnFuer .hoheitsverwaltung = none := by decide

end AustrianLawLean.BgldGlBG
