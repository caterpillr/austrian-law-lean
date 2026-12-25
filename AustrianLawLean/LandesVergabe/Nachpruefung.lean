import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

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
Grenze Zuschlag und Widerruf: K § 14 `LKT40012396`; S § 12 `LSB40021352`; Vbg § 12 `LVB40036012`; Bgld § 3 `LBG40020110`;
Stmk § 5 `LST40022649`.

## Für welche Aufträge

Die fünf Gesetze gelten für Aufträge im Vollziehungsbereich des Landes, also vor allem von Land, Gemeinden und deren
Einrichtungen (Art 14b Abs 2 Z 2 B-VG; K § 1, S § 1, Vbg § 1, Bgld § 1, Stmk § 1). Bei Aufträgen im Vollziehungsbereich des
Bundes ist das Bundesverwaltungsgericht zuständig (§ 327 BVergG 2018). Ob ein Auftraggeber zum Land oder zum Bund
gehört, rechnet das Modell nicht.

## Grenze Zuschlag und Widerruf

„bis zur Zuschlagserteilung oder bis zur Widerrufserklärung“ (Bgld § 3 Abs 1, Stmk § 5 Abs 1) gilt sinngleich in Kärnten (§ 14 Abs 1)
und Salzburg (§ 12 Abs 1: „bzw bis zur Widerrufserklärung“); in Vorarlberg ist das Gericht nur „Bis zum Zuschlag oder Widerruf“ zur
Nichtigerklärung zuständig (§ 12 Abs 1 lit b, danach Feststellung nach § 13). Jede Datumsfunktion nimmt deshalb den Tag, an dem der Zuschlag erteilt
oder der Widerruf erklärt wurde (`zuschlagOderWiderruf`, `none`: noch nicht), und den Antragstag: Liegt der Zuschlag davor, lautet das
Ergebnis ‚Nachprüfung nicht mehr zulässig‘ (`Ausgang.nichtMehrZulaessig`); das Feststellungsverfahren mit seinen eigenen Fristen
ist hier nicht gerechnet (siehe `LandesVergabe.Feststellung`). Am Tag des Zuschlags selbst entscheidet die Uhrzeit, die das Modell nicht kennt (`Ausgang.amZuschlagstag`).
Die Steiermark behandelt einen späten Antrag unter Bedingungen als Feststellungsantrag (§ 5 Abs 2); auch das ist nicht gerechnet.

## Geltungsbeginn

Die modellierten Vorschriften stehen in ihrer heutigen Fassung seit diesen Tagen (RIS, Inkrafttretensdatum des Dokuments): Steiermark
10. Juli 2018 (§ 37), Vorarlberg 21. August 2018 (LGBl. Nr. 41/2018), Burgenland 22. August 2018 (LGBl. Nr. 43/2018), Salzburg
28. August 2018, Kärnten 18. Dezember 2018. Davor galt anderes, etwa in Vorarlberg im Unterschwellenbereich eine Frist von sieben
Tagen und im Burgenland ein Fristbeginn mit der Absendung. Die Übergangsbestimmungen (Burgenland § 25 Abs 4, Vorarlberg § 25 Abs 11,
Steiermark § 36) lassen bereits eingeleitete Vergabeverfahren beim alten Recht; Kärnten § 33 Abs 2 und Salzburg § 30 Abs 2 stellen auf
die Anhängigkeit ab. Jede Entscheidungsfunktion der Länder-Module nimmt deshalb den Tag der Einleitung des Vergabeverfahrens
(`eingeleitet`) und gibt für ein früher eingeleitetes Verfahren kein Ergebnis (`none`, `abInkraft`). Für Kärnten und Salzburg ist das
vorsichtiger als der Wortlaut: Auch Fälle, die dort schon unter das neue Gesetz fielen, bleiben unbeantwortet.

Lesarten, die der Wortlaut offen lässt (im Kopf jeder Definition genannt):
* **Der Tag des Beginns zählt nicht mit** (Lesart für alle fünf Gesetze): Die Fristen beginnen „mit der Übermittlung“ bzw.
  „mit der Bereitstellung“. Das Modell rechnet wie § 32 Abs 1 AVG, dass der Tag des Ereignisses nicht mitgezählt wird. Die
  Vorarlberger Fassung („die Frist beginnt an dem Tag, an dem die Mitteilung übermittelt … wird“) kann auch so gelesen werden,
  dass der Tag mitzählt; dort steht das Ende deshalb als Spanne (`VbgVergNG.Nachpruefung.ende`).
* **Verschiebung des letzten Tags**: Alle fünf Gesetze verweisen für das Verfahren auf das AVG (K § 5, S § 5, Stmk § 27, Bgld § 20a, Vbg § 24a). Das Modell wendet
  § 33 Abs 2 AVG an: Ein Fristende auf Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember rückt auf den nächsten Werktag
  (`fristendeAvg33`). Art 5 EuFrÜb ist die Gegenregel; wo beide auseinandergehen, gibt `fristende` ein Ende zwischen zwei Tagen.
* **Ausschreibung (Abs 3, Stmk § 6 Abs 2)**: „bis spätestens sieben Tage vor Ablauf der Angebotsfrist“. Die Verlängerung wird als
  Obergrenze gelesen, die die Frist des Abs 1 nicht verkürzt. Ob die Angebotsfrist ab derselben Bekanntmachung zählt, ist eine Annahme.
  **Der letzte sichere Tag ist die Angebotsfrist minus 8 Tage**: Die Rechtsprechung verlangt sieben volle Tage zwischen Antrag und dem
  Tag des Fristablaufs. Der Tag minus 7 ist nur `offen`, nie `ja` (Gegenstimme, siehe Rechtsprechung).
* **Freier Tag beim zurückgerechneten Tag**: Der VwGH nimmt den nächsten Werktag (2008/04/0140), ließ die Richtung 2023 aber
  unerörtert (Ro 2023/04/0002). Das Modell nennt beide Tage: den vorangehenden Werktag (sicher, `vorangehenderTagAvg`) und den
  nächsten (`fristendeAvg33`); dazwischen `offen` (`ausschreibungsEnde`).

* **Postlauf**: Nach § 33 Abs 3 AVG wird die Zeit von der Übergabe an den Zustelldienst bis zum Einlangen in die Frist nicht
  eingerechnet. Das Ende im Modell ist der letzte Tag zum Einbringen oder zur Postaufgabe.

## COVID-19 (März und April 2020)

§ 2 Abs 1 COVID-19-VwBG (`NOR40222503`, mit § 6 Abs 1 `NOR40221452` für die Verwaltungsgerichte) rechnet die Zeit vom
22. März 2020 bis zum Ablauf des 30. April 2020 in Fristen für verfahrenseinleitende Anträge und in Entscheidungsfristen nicht ein. § 3
COVID-19 Begleitgesetz Vergabe (`NOR40228748`, ursprünglich `NOR40222489`), Bundesverfassungsgesetz für alle Vergabesachen, beendet
diese Verlängerung für die Nachprüfung mit seinem Inkrafttreten am 5. April 2020. Wie die beiden zusammen ein einzelnes Fristende
verschieben, rechnen wir hier nicht: Ob die Tage vom 22. März bis 4. April ausgenommen bleiben oder die Verlängerung ganz wegfällt und
wie das mit freien Tagen und rückwärts gerechneten Fristen zusammengeht, lässt der Wortlaut offen. Fristen, die in diese Zeit fallen,
geben `none` = nicht gerechnet: Antragsfristen der Nachprüfung, die bis 5. April 2020 begonnen haben (`covidBetroffenAntrag`), andere
Fristen bis 30. April (`covidBetroffen`).

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (VwGH, Volltextsuche nach den Geschäftszahlen; die folgenden Entscheidungen im Volltext gelesen). Sie
ergingen zu anderen Gesetzen oder Fassungen (BVergG 2006, Oö VergRSG 2006, StVergRG 2006, S.VKG 2018) mit verwandtem Wortlaut; die
Übertragung auf die fünf Gesetze ist eine Analogie.

* VwGH 2007/04/0148, 1. Juli 2010, ECLI:AT:VWGH:2010:2007040148.X00 (Oö VergRSG 2006 § 4 Abs 3, das zusätzlich den Endtag ausdrücklich
  nicht mitzählt): Sieben volle Tage müssen bis zum Tag des Ablaufs der Angebotsfrist verbleiben; bei Ablauf am 12. April war der 4. April
  der letzte Tag. Ob ein Antrag am 5. April durch den Postlauf rechtzeitig war, war noch zu prüfen. Aufbauend auf 2006/04/0112.
* VwGH 2008/04/0161, 26. September 2012, ECLI:AT:VWGH:2012:2008040161.X00 (StVergRG 2006): Frist 28. Juli, „sieben Tage vor“ ergibt den
  20. Juli, einen Sonntag; der Antrag am Montag, 21. Juli, war rechtzeitig.
* VwGH 2008/04/0140, 10. Dezember 2009, ECLI:AT:VWGH:2009:2008040140.X00 (StVergRG 2006, § 33 Abs 2 AVG): Fällt der zurückgerechnete Tag
  auf einen freien Tag, ist der nächste Werktag der letzte, nicht der vorangehende. Ob die ältere Zählung auf die neuere Wortfolge
  übertragbar ist, ließ der VwGH dahin stehen.
* VwGH Ro 2023/04/0002, 28. Februar 2023, ECLI:AT:VWGH:2023:RO2023040002.J00 (S.VKG 2018 § 13 Abs 3): Frist 3. Oktober 2022, das
  Landesverwaltungsgericht rechnete den 25. September (Sonntag), also minus 8, und den Montag danach; die Richtung der Verschiebung ließ der
  VwGH offen. Ein Antrag, der per E-Mail am letzten Tag nach Ende der Amtsstunden einlangte, war verspätet (Zurückweisung der Revision).
* **Gegenstimme (Materialien):** ErläutRV 127 BlgNR XXIII. GP, 17 (BVergG-Novelle 2007, gescannter Text am 24. Dezember 2026 gelesen) zu
  ‚spätestens drei Tage vor Ablauf‘: ‚bei einem Ablauf der Angebotsfrist beispielsweise am 16. August‘ sei der Antrag ‚spätestens am
  13. August‘ einzubringen, also minus 3 (entsprechend minus 7). Dieselbe Novelle ordnete für das Bundesrecht an, dass an einem freien
  Tag der vorausgegangene Werktag gilt; die fünf Landesgesetze enthalten diesen Satz nicht.
* LVwG Kärnten KLVwG-S1-962/14/2022 (ECLI:AT:LVWGKA:2022:KLVwG.S1.962.14.2022): Bei Ablauf der Angebotsfrist am 2. Juni 2022 ‚spätestens am 25.05.2022‘,
  also minus 8.

Die Rechtsprechung zu den einzelnen Gesetzen steht in den Länder-Modulen.

## Nicht modelliert

* Die Entscheidungsfristen haben nach den Landesgesetzen keine Rechtsfolge. Nach ihrem Ablauf kann aber beim VwGH ein Fristsetzungsantrag
  gestellt werden (§ 38 Abs 1 VwGG, `NOR40231907`: „wenn aber durch Bundes- oder Landesgesetz eine kürzere oder längere Frist bestimmt
  ist, nicht binnen dieser“); seine Voraussetzungen sind nicht modelliert.
* Die Amtsstunden des Gerichts (§ 13 Abs 5 AVG; siehe Ro 2023/04/0002): Die Daten sind ganze Tage.
-/

-- Modultabelle: § 15 K-VergRG 2018, § 13 S.VKG 2018, § 6 StVergRG 2018, § 4 Bgld. VergRSG: Nachprüfungsfristen mit Zustellweg und Ausschreibung, Fristende und Grenze Zuschlag (gemeinsamer Rahmen) | `landesvergabe_verlaengerung_nie_kuerzer`, `landesvergabe_grenze_elektronisch`, `landesvergabe_grenze_nicht_elektronisch`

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
bei Postweg oder anderer geeigneter Übermittlung. Vorarlberg hat eigene Stufen (§ 7 Abs 1, Modul `VbgVergNG.Nachpruefung`). -/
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

/-- Abs 3 (Lesart, siehe Kopf): die Frist für die Nachprüfung der Ausschreibung in Tagen ab der Bekanntmachung, als Paar (letzter
sicherer Tag, letzter vertretbarer Tag). Ist die Angebotsfrist (`angebotsfrist`, Tage ab der Bekanntmachung) länger als die Schwelle,
reicht die Frist sicher bis acht Tage vor ihrem Ablauf; der siebte Tag davor ist `offen`. Die Frist des Abs 1 wird nicht verkürzt
(`max`). Sonst gilt die Frist des Abs 1. Ohne Verschiebung an freien Tagen (dafür `ausschreibungsEnde`). -/
def ausschreibungsFristTage (elektronisch : Bool) (w : Zustellweg) (angebotsfrist : Nat) : Nat × Nat :=
  if verlaengerungsSchwelle elektronisch < angebotsfrist then
    (max (antragsfristTage w) (angebotsfrist - 8), max (antragsfristTage w) (angebotsfrist - 7))
  else
    (antragsfristTage w, antragsfristTage w)

/-- Ausnahme des Abs 3 (K § 15, S § 13, Bgld § 4, Stmk § 6 Abs 2: „mit Ausnahme der Bekanntmachung bei einer Direktvergabe mit vorheriger
Bekanntmachung“): Bei dieser Bekanntmachung gilt die Frist des Abs 1, auch wenn die Angebotsfrist die Schwelle überschreitet. `direktMitBek`
ist die Tatsache, ob es diese Bekanntmachung ist. -/
def ausschreibungsFristFuer (direktMitBek : Bool) (elektronisch : Bool) (w : Zustellweg) (angebotsfrist : Nat) : Nat × Nat :=
  if direktMitBek then (antragsfristTage w, antragsfristTage w) else ausschreibungsFristTage elektronisch w angebotsfrist

/-- Übergang (siehe Kopf): Ein Ergebnis gibt es nur für Vergabeverfahren, die am Tag des Inkrafttretens (`inkraft`) oder später
eingeleitet wurden (`eingeleitet`); sonst `none`, weil das frühere Recht nicht modelliert ist. -/
def abInkraft {α : Type} (inkraft eingeleitet : Datum) (x : α) : Option α :=
  if Datum.le inkraft eingeleitet then some x else none

/-- COVID-19 (siehe Kopf): Läuft eine Frist von `tage` Tagen ab `beginn` in die Zeit vom 22. März bis 30. April 2020? Gerechnet mit fünf Tagen
Zugabe für eine Verschiebung des Endes; lieber kein Ergebnis zu viel als ein falsches Datum. -/
def covidBetroffen (beginn : Datum) (tage : Nat) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (beginn.plusTage (tage + 5))

/-- Kein Ergebnis, wenn die Frist in die COVID-Zeit fällt (`covidBetroffen`). -/
def covidFrei {α : Type} (beginn : Datum) (tage : Nat) (x : Option α) : Option α :=
  if covidBetroffen beginn tage then none else x

/-- Wie `covidBetroffen`, für Antragsfristen der Nachprüfung: § 3 COVID-19 Begleitgesetz Vergabe beendete die Verlängerung am 5. April
2020; eine Frist, die erst danach beginnt, ist nicht betroffen. -/
def covidBetroffenAntrag (beginn : Datum) (tage : Nat) : Bool :=
  Datum.le beginn ⟨2020, 4, 5⟩ && covidBetroffen beginn tage

/-- Kein Ergebnis, wenn die Antragsfrist in die COVID-Zeit fällt (`covidBetroffenAntrag`). -/
def covidFreiAntrag {α : Type} (beginn : Datum) (tage : Nat) (x : Option α) : Option α :=
  if covidBetroffenAntrag beginn tage then none else x

/-- Das Fristende einer Frist von `tage` Tagen ab dem Tag `beginn` (Lesart: der Tag des Beginns zählt nicht mit). Das
rechnerische Datum wird nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb verschoben, mit dem Baustein `Fristende.endeAvgOderArt5`; die
Verschiebung ist offen, wo die beiden Regeln auseinandergehen. -/
def fristende (beginn : Datum) (tage : Nat) : Fristende.Ende :=
  Fristende.endeAvgOderArt5 (beginn.plusTage tage)

/-- Abs 3: die Anfechtung der Ausschreibung als Kalenderdatum. `bekanntmachung` ist die Bekanntmachung, `angebotsfristEnde` der Tag, an
dem die Angebotsfrist abläuft. Ohne Verlängerung (Schwelle nicht überschritten oder Bekanntmachung einer Direktvergabe mit vorheriger
Bekanntmachung) gilt das Ende der Frist des Abs 1. Sonst: frühestes Ende der Werktag an oder vor dem achten Tag vor dem Ablauf
(sicher), spätestes der Werktag an oder nach dem siebten Tag davor, nie vor dem Ende der Frist des Abs 1. -/
def ausschreibungsEnde (bekanntmachung angebotsfristEnde : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg) : Fristende.Ende :=
  let ohne := fristende bekanntmachung (antragsfristTage w)
  if !direktMitBek && verlaengerungsSchwelle elektronisch < angebotsfristEnde.toTag - bekanntmachung.toTag then
    let sicher := Fristende.vorangehenderTagAvg (Fristende.argKalender .offen) (angebotsfristEnde.toTag - 8)
    let spaet := (Fristende.fristendeAvg33 (Datum.ofTag (angebotsfristEnde.toTag - 7))).toTag
    Fristende.Ende.aus (max ohne.frueh sicher) (max ohne.spaet spaet)
  else ohne

/-- Was die Datumsfunktionen der Länder-Module ausgeben. -/
inductive Ausgang where
  /-- Antrag bis zu diesem Ende (bei einer Spanne: bis zum früheren Tag sicher, danach offen). -/
  | bis (ende : Fristende.Ende)
  /-- Der Zuschlag wurde vor dem Antragstag erteilt oder der Widerruf erklärt: Nachprüfung nicht mehr zulässig; das
  Feststellungsverfahren ist hier nicht gerechnet. -/
  | nichtMehrZulaessig
  /-- Zuschlag oder Widerruf am Antragstag: Es entscheidet die Uhrzeit (offen). -/
  | amZuschlagstag
  /-- Kein Kalendertag: bis zur Zuschlagserteilung (Vorarlberg § 7 Abs 1 lit c). -/
  | bisZurZuschlagserteilung
  /-- Sicher bis zum Ende; ob darüber hinaus bis zur Zuschlagserteilung, ist offen (Vorarlberg). -/
  | mindestensBis (ende : Fristende.Ende)
  /-- Sicher bis zum Ende ohne Hemmung; ob ein Vorverfahren den zurückgerechneten Tag hinausschiebt, ist offen (Kärnten). -/
  | hemmungOffen (ohne : Fristende.Ende)
  deriving DecidableEq, Repr

/-- Die Grenze Zuschlag und Widerruf (siehe Kopf): `zuschlagOderWiderruf` ist der Tag, an dem der Zuschlag erteilt oder der Widerruf
erklärt wurde (`none`: noch nicht), `antragstag` der Tag, an dem der Antrag gestellt werden soll. -/
def mitZuschlagsgrenze (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) (x : Ausgang) : Ausgang :=
  match zuschlagOderWiderruf with
  | none => x
  | some z =>
    if antragstag = z then .amZuschlagstag
    else if Datum.le antragstag z then x
    else .nichtMehrZulaessig

/-- Abs 1 und 2 als Datum: Frist von `tage` Tagen ab `beginn`, begrenzt durch Zuschlag oder Widerruf. -/
def antragsEnde (beginn : Datum) (tage : Nat) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Ausgang :=
  mitZuschlagsgrenze zuschlagOderWiderruf antragstag (.bis (fristende beginn tage))

/-- Entscheidungsfrist in Monaten (K § 20, Stmk § 11 Abs 1, Vbg § 21 Abs 2: zwei Monate, im Unterschwellenbereich einen Monat),
„spätestens … nach Einlangen des Antrages“. Die Frist ist eine Höchstfrist der Behörde: Ob ihr Ende an einem freien Tag auf den
nächsten Werktag rückt (§ 33 Abs 2 AVG), ordnet keine Fundstelle an. Deshalb ist das Ergebnis bis zum rechnerischen Tag `ja`, nach
dem verschobenen `nein`, dazwischen `offen`. Eine Rechtsfolge der verspäteten Entscheidung nennen die Bestimmungen nicht. -/
def innerhalbMonate (einlangen entscheidung : Datum) (monate : Nat) : Wertung.Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate monate) entscheidung

/-- Entscheidungsfrist in Tagen (S § 18, Bgld § 20 Abs 1, Stmk § 11 Abs 2: sechs Wochen als 42 Tage). Gleiche Lesarten wie
`innerhalbMonate`. -/
def innerhalbTage (einlangen entscheidung : Datum) (tage : Nat) : Wertung.Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage tage) entscheidung

/-- In der gewählten Lesart (ausgewiesen) verkürzt die Verlängerung für Ausschreibungen die Frist nie: Die Frist des Abs 1 bleibt die
Untergrenze, und der vertretbare Tag liegt nie vor dem sicheren. -/
theorem landesvergabe_verlaengerung_nie_kuerzer (el : Bool) (w : Zustellweg) (af : Nat) :
    antragsfristTage w ≤ (ausschreibungsFristTage el w af).1 ∧
      (ausschreibungsFristTage el w af).1 ≤ (ausschreibungsFristTage el w af).2 := by
  unfold ausschreibungsFristTage
  split
  · exact ⟨Nat.le_max_left _ _, by simp only; omega⟩
  · exact ⟨Nat.le_refl _, Nat.le_refl _⟩

/-- Ohne die Verlängerung (Angebotsfrist nicht über der Schwelle) gilt genau die Frist des Abs 1. -/
theorem landesvergabe_ohne_verlaengerung (el : Bool) (w : Zustellweg) (af : Nat) (h : af ≤ verlaengerungsSchwelle el) :
    ausschreibungsFristTage el w af = (antragsfristTage w, antragsfristTage w) := by
  unfold ausschreibungsFristTage
  have hn : ¬ (verlaengerungsSchwelle el < af) := by omega
  simp [hn]

/-- Die Grenze bei elektronischen Unterlagen: Bei einer Angebotsfrist von 17 Tagen gilt die Frist des Abs 1 (zehn Tage), bei 18 Tagen
ist der zehnte Tag sicher (18 − 8) und der elfte offen. -/
theorem landesvergabe_grenze_elektronisch :
    ausschreibungsFristTage true .elektronischOderBekanntmachung 17 = (10, 10) ∧
    ausschreibungsFristTage true .elektronischOderBekanntmachung 18 = (10, 11) := by
  decide +kernel

/-- Die Grenze bei nicht elektronischen Unterlagen: 22 Tage bleibt bei der Frist des Abs 1, 23 Tage verlängert sicher bis zum 15. Tag
(23 − 8), der 16. ist offen. -/
theorem landesvergabe_grenze_nicht_elektronisch :
    ausschreibungsFristTage false .elektronischOderBekanntmachung 22 = (10, 10) ∧
    ausschreibungsFristTage false .elektronischOderBekanntmachung 23 = (15, 16) := by
  decide +kernel

/-- Die Angebotsfrist läuft am Mittwoch, 1. April 2026, ab (Bekanntmachung 2. März): sicher bis Dienstag, 24. März; Mittwoch, 25. März,
ist offen. -/
theorem landesvergabe_ausschreibung_werktage :
    ausschreibungsEnde ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ false true .elektronischOderBekanntmachung =
      .offen (⟨2026, 3, 24⟩ : Datum).toTag (⟨2026, 3, 25⟩ : Datum).toTag := by
  decide +kernel

/-- Freie Tage beim Zurückrechnen: Ablauf Montag, 30. März 2026: Minus 8 ist Sonntag, 22. März; sicher ist der Freitag davor (20. März),
offen bis Montag, 23. März. Ablauf Sonntag, 29. März: Minus 8 ist Samstag, 21. März, sicher ist wieder der 20. März. Ablauf Freitag,
22. Mai: Minus 8 ist Christi Himmelfahrt (14. Mai), sicher ist Mittwoch, 13. Mai. -/
theorem landesvergabe_ausschreibung_freie_tage :
    ausschreibungsEnde ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true .elektronischOderBekanntmachung =
      .offen (⟨2026, 3, 20⟩ : Datum).toTag (⟨2026, 3, 23⟩ : Datum).toTag ∧
    ausschreibungsEnde ⟨2026, 3, 2⟩ ⟨2026, 3, 29⟩ false true .elektronischOderBekanntmachung =
      .offen (⟨2026, 3, 20⟩ : Datum).toTag (⟨2026, 3, 23⟩ : Datum).toTag ∧
    ausschreibungsEnde ⟨2026, 5, 1⟩ ⟨2026, 5, 22⟩ false true .elektronischOderBekanntmachung =
      .offen (⟨2026, 5, 13⟩ : Datum).toTag (⟨2026, 5, 15⟩ : Datum).toTag := by
  decide +kernel

/-- Ohne Verlängerung (17 Tage, oder Bekanntmachung einer Direktvergabe mit vorheriger Bekanntmachung) bleibt es beim Ende der Frist des
Abs 1. -/
example :
    ausschreibungsEnde ⟨2026, 3, 2⟩ ⟨2026, 3, 19⟩ false true .elektronischOderBekanntmachung = .am (⟨2026, 3, 12⟩ : Datum).toTag ∧
    ausschreibungsEnde ⟨2026, 3, 2⟩ ⟨2026, 4, 30⟩ true true .elektronischOderBekanntmachung = .am (⟨2026, 3, 12⟩ : Datum).toTag := by
  decide +kernel

/-- Die Grenze Zuschlag: davor gilt die Frist, am Tag selbst entscheidet die Uhrzeit, danach ist die Nachprüfung nicht mehr zulässig. -/
theorem landesvergabe_zuschlagsgrenze :
    antragsEnde ⟨2026, 3, 2⟩ 10 (some ⟨2026, 3, 9⟩) ⟨2026, 3, 8⟩ = .bis (.am (⟨2026, 3, 12⟩ : Datum).toTag) ∧
    antragsEnde ⟨2026, 3, 2⟩ 10 (some ⟨2026, 3, 9⟩) ⟨2026, 3, 9⟩ = .amZuschlagstag ∧
    antragsEnde ⟨2026, 3, 2⟩ 10 (some ⟨2026, 3, 9⟩) ⟨2026, 3, 10⟩ = .nichtMehrZulaessig ∧
    antragsEnde ⟨2026, 3, 2⟩ 10 none ⟨2026, 3, 10⟩ = .bis (.am (⟨2026, 3, 12⟩ : Datum).toTag) := by
  decide +kernel

/-- Beispiel für ein Fristende auf einem Sonntag: Beginn Donnerstag, 5. März 2026, zehn Tage, Ende Sonntag, 15. März 2026. Beide
Regeln (§ 33 Abs 2 AVG und Art 5 EuFrÜb) verschieben auf Montag, 16. März 2026; das Ende ist also ein Tag, nicht eine Spanne. -/
theorem landesvergabe_fristende_sonntag :
    fristende ⟨2026, 3, 5⟩ 10 = .am (⟨2026, 3, 16⟩ : Datum).toTag := by
  decide +kernel

/-- Beispiel für eine Frist, die nicht auf ein freies Datum fällt: Beginn Montag, 2. März 2026, zehn Tage, Ende Donnerstag,
12. März 2026. -/
example : fristende ⟨2026, 3, 2⟩ 10 = .am (⟨2026, 3, 12⟩ : Datum).toTag := by
  decide +kernel

/-- Beispiel für die Postfrist: Beginn Montag, 2. März 2026, 15 Tage ergeben Dienstag, 17. März 2026. -/
example : (⟨2026, 3, 2⟩ : Datum).plusTage (antragsfristTage .postOderAnders) = ⟨2026, 3, 17⟩ := by
  decide +kernel

/-- Beispiel für die Entscheidungsfrist in Monaten: Einlangen am 31. Dezember 2025, zwei Monate später ist der 28. Februar 2026
(Klemmregel), ein Samstag. Bis zum 28. Februar `ja`, am 2. März (Montag) offen, am 3. März `nein`. -/
example : innerhalbMonate ⟨2025, 12, 31⟩ ⟨2026, 2, 28⟩ 2 = .ja ∧ innerhalbMonate ⟨2025, 12, 31⟩ ⟨2026, 3, 2⟩ 2 = .offen ∧
    innerhalbMonate ⟨2025, 12, 31⟩ ⟨2026, 3, 3⟩ 2 = .nein := by
  decide +kernel

/-- Beispiel für die Entscheidungsfrist in Tagen: sechs Wochen ab dem 2. März 2026 enden am Montag, 13. April 2026. -/
example : innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ 42 = .ja ∧ innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ 42 = .nein := by
  decide +kernel

/-- Die Ausnahme des Abs 3: Bei der Bekanntmachung einer Direktvergabe mit vorheriger Bekanntmachung bleibt es bei der Frist des
Abs 1, sonst reicht sie bei 30 Tagen Angebotsfrist sicher bis zum 22. Tag. -/
example : ausschreibungsFristFuer true true .elektronischOderBekanntmachung 30 = (10, 10) ∧
    ausschreibungsFristFuer false true .elektronischOderBekanntmachung 30 = (22, 23) := by
  decide +kernel

/-- Die Ausnahme hängt auch ohne Direktvergabe am Weg der Unterlagen: 20 Tage Angebotsfrist verlängern nur bei elektronischen
Unterlagen (Schwelle 17, nicht 22). -/
example : ausschreibungsFristFuer false true .elektronischOderBekanntmachung 20 = (12, 13) ∧
    ausschreibungsFristFuer false false .elektronischOderBekanntmachung 20 = (10, 10) := by
  decide +kernel

/-- COVID-19, Zehntagesfrist mit fünf Tagen Zugabe: ab dem 6. März 2020 nicht betroffen (bis 21. März), ab dem 7. März betroffen (bis 22.
März); ab dem 30. April betroffen, ab dem 1. Mai nicht. -/
theorem landesvergabe_covid_fenster :
    covidBetroffen ⟨2020, 3, 6⟩ 10 = false ∧ covidBetroffen ⟨2020, 3, 7⟩ 10 = true ∧
    covidBetroffen ⟨2020, 4, 30⟩ 10 = true ∧ covidBetroffen ⟨2020, 5, 1⟩ 10 = false := by
  decide +kernel

/-- COVID-19, Antragsfristen der Nachprüfung: bis zum 5. April 2020 betroffen, ab dem 6. April nicht; vor dem Fenster wie sonst. -/
theorem landesvergabe_covid_antrag_fenster :
    covidBetroffenAntrag ⟨2020, 3, 6⟩ 10 = false ∧ covidBetroffenAntrag ⟨2020, 3, 7⟩ 10 = true ∧
    covidBetroffenAntrag ⟨2020, 4, 5⟩ 10 = true ∧ covidBetroffenAntrag ⟨2020, 4, 6⟩ 10 = false ∧
    covidFreiAntrag ⟨2020, 4, 5⟩ 10 (some 1) = none ∧ covidFreiAntrag ⟨2020, 4, 6⟩ 10 (some 1) = some 1 := by
  decide +kernel

end AustrianLawLean.LandesVergabe.Nachpruefung
