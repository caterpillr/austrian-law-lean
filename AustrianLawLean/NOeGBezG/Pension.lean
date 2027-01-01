import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.NOeGBezG.Amtsbezug

/-!
# NÖ Gemeinde-Bezügegesetz: Bürgermeisterpension, Abfindung und Beitrag (§§ 11 Abs 1, 12, 13 Abs 3, 14c, 16 Abs 2, 17, 19, 27)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000131, Gesamttext in Kraft am 1. Jänner 2027.
Fassung: § 11 (`LNO40002065`), § 12 (`LNO40002066`), § 13 (`LNO40002067`), § 14c (`LNO40002071`),
§ 16 (`LNO40002073`), § 17 (`LNO40002074`), § 19 (`LNO40002077`), § 27 (`LNO40002086`).

## Geltungsbereich

Wer nach dem 30. Juni 1998 noch Ansprüche nach diesem Gesetz haben kann, steht in `Option` (§§ 22 bis 25). Dieses Modul
rechnet die Bausteine: Beginn nach dem Alter, Prozentsatz, Abfindung, Waisenpension und Beitrag. Für die Altfälle und
Optierenden gilt nach § 22 Abs 3 Z 2 lit a der Abschnitt III ohne die §§ 11 (Abfindung) und 15 (Ruhen) weiter.

Wörtlich (§ 12 Abs 1 Z 1): „mit dem auf das Ausscheiden aus dem Amt folgenden Monatsersten, wenn er das 738. Lebensmonat
(61 Jahre und 6 Monate) vollendet hat;“
Wörtlich (§ 12 Abs 1, Schlussteil): „Bruchteile eines Jahres werden, wenn sie mindestens sechs Monate betragen, als ein volles
Jahr gerechnet, andernfalls bleiben sie unberücksichtigt“
Wörtlich (§ 19): „Ein Anspruch auf einmalige oder laufende Zuwendung sowie auf ein Hinterbliebenengeld besteht nur, wenn der
Bürgermeister nach dem 30. Juni 1974 aus dem Amt ausgeschieden ist.“

## Annahmen

* **Amtszeit in Monaten:** Eingabe, die anspruchsbegründende Amtszeit nach § 13 Abs 2 (einschließlich der Zeiten nach § 10
  Abs 3 und der Regierungskommissär-Zeiten, ohne die Zeiten, für die eine einmalige Zuwendung nicht zurückgezahlt wurde).
* **Lebensalter in Monaten:** Eingabe, die vollendeten Lebensmonate beim Ausscheiden.
* **Anfall (§ 27, Lesart):** Fällt die Pension mit dem Monatsersten nach dem Ausscheiden an, so ist dieser Monat der Anfall.
  Die Tabelle des § 27 beginnt mit „bis einschließlich Juni 2005“; das Modell wendet diese Zeile wörtlich auf jeden früheren
  Anfall an. Ob für sehr alte Fälle eine frühere Fassung ein anderes Alter kannte, ist nicht festgestellt.
* **§ 27 neben § 22 Abs 3 (Lesart):** § 22 Abs 3 Z 2 nennt Abschnitt VII nicht. § 27 ändert aber selbst § 12 Abs 1 für Anfälle
  ab 2005, die nur Altfälle und Optierende treffen können, und wird deshalb auf sie angewendet.
* **§ 27 Abs 2:** Er erklärt Abs 8 der 21. Übergangsbestimmungen zur GBDO-Novelle 2001 für sinngemäß anwendbar. Dessen Text
  steht nicht in diesem Gesetz und ist nicht gelesen; Ausnahmen daraus vom Mindestalter sind nicht berücksichtigt.
* **Städte mit eigenem Statut:** §§ 14c, 16 Abs 2 und 27 gelten nach §§ 1 und 28 Abs 2 auch für sie sinngemäß.
* **Bruchteile (§ 12 Abs 1 Schlussteil):** Für § 12 Abs 1 und für § 11 Abs 1 (über dessen Verweis auf § 12 Abs 1 letzter Satz)
  gilt die Rundung ‚ab sechs Monaten volles Jahr‘ wörtlich. Für die Steigerung in § 13 Abs 3 („für jedes weitere Jahr“)
  wendet `pensionsProzent` dieselbe Zählung an; das ist eine **Lesart**. Die Zählung nach vollen Jahren steht als
  `pensionsProzentVolleJahre` daneben.
* **Bemessungsgrundlage (§ 13 Abs 1):** der zuletzt bezogene Amtsbezug in Cent unter Berücksichtigung der Gehaltsänderungen,
  eine Eingabe.
* **Beitragsstufen (§ 16 Abs 2):** Der Grundsatz stammt aus § 85a der NÖ Gemeindebeamtendienstordnung 1976, die nicht im Text
  steht; er ist eine Eingabe in Zehntelprozent (`grundsatz`). Die monatliche Höchstbeitragsgrundlage nach § 45 ASVG ist eine
  Eingabe in Cent.
* **Geld in Cent** wie in `Amtsbezug`; ohne Rundungsregel gibt es keinen Betrag, wenn der Anteil nicht ohne Rest aufgeht.

## Befunde

* Die Schwelle der zehn Amtsjahre liegt bei 114 Monaten: 9 Jahre und 6 Monate zählen als zehn (`amtsjahre_zehn_genau_ab_114`).
* Für Anfälle bis Juni 2005 tritt der 720. Lebensmonat an die Stelle des 738., danach steigt die Grenze in Schritten bis zum
  736. (April bis Juni 2007) und gilt ab Juli 2007 mit 738 (Beispiele; die Grenze sinkt nie: `mindestAlter_monoton`).
* Wer bis zum 30. Juni 1974 ausgeschieden ist, hat nach § 19 keinen Anspruch (`beginnNachAlter_vor_1974`).
* Die Pension ist nie höher als 80 v.H. der Bemessungsgrundlage (`pension_hoechstens_80`).
* Beispiel: Nach 126 Monaten Amtszeit ergeben die Rundung und die Lesart 53 v.H., die Zählung nach vollen Jahren 50 v.H.
* Die Waisenpension beträgt 24 v.H. für eine Halbwaise und 36 v.H. für eine Vollwaise der Bürgermeisterpension.
* Beim Beitrag auf laufende Leistungen gilt bis zur Höchstbeitragsgrundlage der Grundsatz (`beitragLeistung_unter_hbg`),
  darüber bis zum Zweifachen der um 11,7 Punkte erhöhte Satz, dann 20 v.H. und ab dem Dreifachen 25 v.H. (Beispiele).

## Geltungsbeginn

Nicht festgestellt. Das RIS nennt den 1. Jänner 2015 als Inkrafttretensdatum; bei vor diesem Tag geänderten Vorschriften ist
das der Erfassungsstichtag, kein Beginn. Die Funktionen rechnen den Text des Gesamttextes; die Stichtage, die der Text selbst
nennt (30. Juni 1974, 30. Juni 1998, Anfallsmonate bis Juni 2007), sind Eingaben.

## Rechtsprechung

* VwGH 2010/12/0176 vom 20. Oktober 2014, ECLI:AT:VWGH:2014:2010120176.X01, erging zum GdBezügeG NÖ 1975 und betrifft die
  §§ 23 und 24, also Optionsfälle (siehe `Option`).
* VwGH 94/12/0077 vom 19. März 1997, ECLI:AT:VWGH:1997:1994120077.X01, betrifft die Hinterbliebenenpension nach § 14
  (siehe `Option.hinterbliebeneNachTod`).
* VwGH Ra 2019/12/0053 vom 2. Oktober 2019, ECLI:AT:VWGH:2019:RA2019120053.L01: Der Anspruch auf Witwenversorgungsgenuss nach
  §§ 14 und 14a entsteht am Sterbetag. Nicht modelliert (Zeitpunkte).
* Gesucht mit den Suchworten ‚GdBezügeG NÖ‘ und ‚Bürgermeisterpension‘ bei VwGH und VfGH (nur Rechtssätze, VfGH 0 Treffer);
  die Entscheidungstexte selbst wurden nicht gelesen. LVwG-Treffer betreffen Reisegebühren.

## Nicht modelliert

* § 11 Abs 1 Sonderzahlungsanteil der Abfindung; § 11 Abs 2 bis 4 (Rückerstattung, Abfindung an Hinterbliebene).
* § 12 Abs 1 Z 3 und Abs 2 und 3 (Unfähigkeit, Verweise auf § 65 GBDO in älterer Fassung); § 12 Abs 4 Satz 1
  (Auszahlungsweise).
* § 13 Abs 3 Satz 2 (Kürzung um 1/320 je Monat bei Ausscheiden wegen Unfähigkeit, höchstens 72/320).
* § 14, § 14a (Höhe der Hinterbliebenen- und Witwenpension, Verweise auf die GBDO); § 15 (Ruhen und Erlöschen).
* § 16 Abs 2 für die Sonderzahlungen.
* § 16 Abs 1, § 17 Abs 1 Satz 2 (Beitrag aus der Entschädigung der Vertretungsperson), § 17a, § 18, § 20 Abs 1 bis 4 (nach Abs 2 bleiben vor der Novelle LGBl. 1005-6 angefallene Zuwendungen unberührt: solche Altpensionen sind
  nicht erfasst), § 26, § 26a,
  § 27 Abs 2, § 28 (Städte mit eigenem Statut), § 29.

@nicht-modelliert 20000131/p11@LNO40002065/abs2: Rückerstattung der Beiträge unter fünf Amtsjahren; Folge: Beiträge zurück
@nicht-modelliert 20000131/p11@LNO40002065/abs3: Abfindung an Angehörige beim Tod vor zehn Amtsjahren; Folge: eigener Anspruch der Angehörigen
@nicht-modelliert 20000131/p11@LNO40002065/abs4: Teilung zwischen mehreren Kindern; Folge: gleiche Teile
@nicht-modelliert 20000131/p12@LNO40002066/abs1/z3: Beginn bei Unfähigkeit zum Amt; Folge: Pension ohne Altersgrenze
@nicht-modelliert 20000131/p12@LNO40002066/abs2: Unfähigkeit nach der GBDO in alter Fassung, nicht gelesen
@nicht-modelliert 20000131/p12@LNO40002066/abs3: Feststellungsverfahren nach der GBDO, nicht gelesen
@nicht-modelliert 20000131/p12@LNO40002066/abs4/satz1: Auszahlungsweise (zwölfmal, im Vorhinein)
@nicht-modelliert 20000131/p13@LNO40002067/abs1: Bemessungsgrundlage ist eine Eingabe
@nicht-modelliert 20000131/p13@LNO40002067/abs2: anspruchsbegründende Amtszeit ist eine Eingabe in Monaten
@nicht-modelliert 20000131/p13@LNO40002067/abs3/satz2: Kürzung nach der GBDO bei Ausscheiden wegen Unfähigkeit; Folge: niedrigere Pension
@nicht-modelliert 20000131/p17@LNO40002074/abs1/satz2: Beitrag der Vertretungsperson aus ihrer Entschädigung; Folge: ebenfalls 11,75 Prozent
@nicht-modelliert 20000131/p17@LNO40002074/abs2: Einbehalt im Abzugsweg
@nicht-modelliert 20000131/p27@LNO40002086/abs2: Übergangsbestimmung der GBDO-Novelle 2001, nicht gelesen; Ausnahmen vom Mindestalter fehlen
-/

-- Modultabelle: §§ 11 Abs 1, 12, 13 Abs 3, 14c, 16 Abs 2, 17 Abs 1, 19, 27 NÖ GBezG | `mindestAlter_monoton`, `beginnNachAlter`, `pensionsProzent`, `beitragLeistung_unter_hbg`

namespace AustrianLawLean.NOeGBezG.Pension

open AustrianLawLean.NOeGBezG.Amtsbezug AustrianLawLean.Grundlagen

/-- Amtsjahre nach dem Schlussteil von § 12 Abs 1: Bruchteile ab sechs Monaten zählen als volles Jahr, kleinere bleiben
    unberücksichtigt. Beispiel: 114 Monate sind 9 Jahre und 6 Monate, also 10 Jahre; 113 Monate sind 9 Jahre.
    @key 20000131/p12@LNO40002066/abs1/s1 -/
def amtsjahre (monate : Nat) : Nat :=
  monate / 12 + (if 6 ≤ monate % 12 then 1 else 0)

/-- Ab 114 Monaten hat man zehn Amtsjahre, bis 113 Monate sind es höchstens neun (§ 12 Abs 1). -/
theorem amtsjahre_zehn_genau_ab_114 (monate : Nat) : 10 ≤ amtsjahre monate ↔ 114 ≤ monate := by
  unfold amtsjahre
  split <;> omega

example : amtsjahre 113 = 9 ∧ amtsjahre 114 = 10 ∧ amtsjahre 119 = 10 ∧ amtsjahre 120 = 10 := by
  decide

/-- Mindestalter in Lebensmonaten für einen Anfall im Monat `monat` des Jahres `jahr` (§ 27 Abs 1 an der Stelle der 738 in
    § 12 Abs 1 Z 1 und 2, ohne eine Ausnahme nach § 27 Abs 2). Die Tabelle ist in Jahren und Vierteljahren, die Zeile „bis einschließlich Juni 2005“ erfasst
    jeden früheren Anfall (Lesart, siehe Kopf).
    @key 20000131/p27@LNO40002086/abs1 -/
def mindestAlter (jahr monat : Nat) : Nat :=
  if jahr < 2005 ∨ (jahr = 2005 ∧ monat ≤ 6) then 720
  else if jahr = 2005 then (if monat ≤ 9 then 722 else 724)
  else if jahr = 2006 then (if monat ≤ 3 then 726 else if monat ≤ 6 then 728 else if monat ≤ 9 then 730 else 732)
  else if jahr = 2007 ∧ monat ≤ 6 then (if monat ≤ 3 then 734 else 736)
  else 738

/-- Jede Grenze der Tabelle des § 27 Abs 1, auf beiden Seiten. -/
example : mindestAlter 2005 6 = 720 ∧ mindestAlter 2005 7 = 722 ∧ mindestAlter 2005 9 = 722 ∧ mindestAlter 2005 10 = 724 ∧
    mindestAlter 2005 12 = 724 ∧ mindestAlter 2006 1 = 726 ∧ mindestAlter 2006 3 = 726 ∧ mindestAlter 2006 4 = 728 ∧
    mindestAlter 2006 6 = 728 ∧ mindestAlter 2006 7 = 730 ∧ mindestAlter 2006 9 = 730 ∧ mindestAlter 2006 10 = 732 ∧
    mindestAlter 2006 12 = 732 ∧ mindestAlter 2007 1 = 734 ∧ mindestAlter 2007 3 = 734 ∧ mindestAlter 2007 4 = 736 ∧
    mindestAlter 2007 6 = 736 ∧ mindestAlter 2007 7 = 738 ∧ mindestAlter 2008 1 = 738 ∧ mindestAlter 1999 1 = 720 := by
  decide

/-- Ein späterer Anfallsmonat verlangt nie ein niedrigeres Alter. -/
theorem mindestAlter_monoton (j m j' m' : Nat) (hm : 1 ≤ m ∧ m ≤ 12) (hm' : 1 ≤ m' ∧ m' ≤ 12)
    (h : j * 12 + m ≤ j' * 12 + m') : mindestAlter j m ≤ mindestAlter j' m' := by
  unfold mindestAlter
  repeat' split
  all_goals omega

example : mindestAlter 2005 6 ≤ mindestAlter 2007 7 :=
  mindestAlter_monoton 2005 6 2007 7 (by decide) (by decide) (by decide)

/-- Der Monatserste nach dem Ausscheiden als Anfallsmonat: Jahr und Monat. -/
def folgemonat (d : Datum) : Nat × Nat :=
  if d.monat = 12 then (d.jahr + 1, 1) else (d.jahr, d.monat + 1)

/-- Der letzte Tag, an dem ein Ausscheiden nach § 19 noch keinen Anspruch gibt. -/
def grenze1974 : Datum := ⟨1974, 6, 30⟩

/-- Ergebnis von § 12 Abs 1 Z 1 und 2 für das Alter, bei erfüllter Amtszeit. -/
inductive Beginn where
  /-- Z 1: Das Mindestalter ist beim Ausscheiden vollendet; die Pension beginnt mit dem folgenden Monatsersten. -/
  | monatNachAusscheiden
  /-- Z 2: Früheres Ausscheiden. Die Pension beginnt erst mit dem Monatsersten nach der Vollendung des Mindestalters
      (Satzbau von Z 2 und Z 3: Lesart). Welches Mindestalter gilt, hängt nach § 27 vom späteren Anfallsmonat ab. -/
  | mitVollendung
  /-- § 19: Ausscheiden bis 30. Juni 1974, kein Anspruch. -/
  | keinAnspruch
  deriving DecidableEq, Repr

/-- Beginn nach dem Alter (§ 12 Abs 1 Z 1 und 2 mit §§ 19 und 27). Die Amtszeit prüft `Option.beginn`.
    @key 20000131/p12@LNO40002066/abs1/satz1 @key 20000131/p12@LNO40002066/abs1/z1 @key 20000131/p12@LNO40002066/abs1/z2 @key 20000131/p19@LNO40002077/t1 -/
def beginnNachAlter (ausscheiden : Datum) (lebensmonate : Nat) : Beginn :=
  if ausscheiden.le grenze1974 then .keinAnspruch
  else if mindestAlter (folgemonat ausscheiden).1 (folgemonat ausscheiden).2 ≤ lebensmonate then .monatNachAusscheiden
  else .mitVollendung

/-- Wer spätestens am 30. Juni 1974 ausgeschieden ist, hat in keinem Alter einen Anspruch (§ 19). -/
theorem beginnNachAlter_vor_1974 (d : Datum) (l : Nat) (h : d.le grenze1974 = true) :
    beginnNachAlter d l = .keinAnspruch := by
  simp [beginnNachAlter, h]

example : beginnNachAlter ⟨1974, 6, 30⟩ 900 = .keinAnspruch :=
  beginnNachAlter_vor_1974 _ _ (by decide)

/-- Beide Seiten der Altersgrenzen: Ausscheiden am 30. Juni 2005 (Anfall Juli 2005, 722 Monate) und am 31. Mai 2005 (Anfall
    Juni 2005, 720 Monate); ab 2008 gelten 738. -/
example : beginnNachAlter ⟨1974, 7, 1⟩ 900 = .monatNachAusscheiden ∧
    beginnNachAlter ⟨2005, 5, 31⟩ 720 = .monatNachAusscheiden ∧ beginnNachAlter ⟨2005, 5, 31⟩ 719 = .mitVollendung ∧
    beginnNachAlter ⟨2005, 6, 30⟩ 721 = .mitVollendung ∧ beginnNachAlter ⟨2005, 6, 30⟩ 722 = .monatNachAusscheiden ∧
    beginnNachAlter ⟨2008, 12, 31⟩ 737 = .mitVollendung ∧ beginnNachAlter ⟨2008, 12, 31⟩ 738 = .monatNachAusscheiden := by
  decide

/-- Prozentsatz der Bürgermeisterpension (§ 13 Abs 3 Satz 1): 50 v.H. nach zehn Jahren, je weiterem Jahr 3 v.H., höchstens
    80 v.H. `none` unter zehn Jahren. Die Zählung der weiteren Jahre ist eine Lesart (Kopf). Gilt nicht für Pensionen, die vor der
    Novelle LGBl. 1005-6 angefallen sind (§ 20 Abs 2: sie bleiben unberührt). Nicht für Optierende: für sie
    gilt § 24 Abs 3 (`Option.optionsTausendstelProzent`).
    @key 20000131/p13@LNO40002067/abs3/satz1 -/
def pensionsProzent (monate : Nat) : Option Nat :=
  if amtsjahre monate < 10 then none else some (min 80 (50 + 3 * (amtsjahre monate - 10)))

/-- Gegenstück zu `pensionsProzent` mit der Zählung nach vollen Jahren (ohne Rundung ab sechs Monaten). -/
def pensionsProzentVolleJahre (monate : Nat) : Option Nat :=
  if monate / 12 < 10 then none else some (min 80 (50 + 3 * (monate / 12 - 10)))

example : pensionsProzent 120 = some 50 ∧ pensionsProzent 132 = some 53 ∧ pensionsProzent 240 = some 80 ∧
    pensionsProzent 360 = some 80 ∧ pensionsProzent 113 = none ∧ pensionsProzent 114 = some 50 ∧
    pensionsProzent 126 = some 53 ∧ pensionsProzentVolleJahre 126 = some 50 := by
  decide

/-- Die Pension ist nie höher als 80 v.H. der Bemessungsgrundlage. -/
theorem pension_hoechstens_80 (monate p : Nat) (h : pensionsProzent monate = some p) : p ≤ 80 := by
  unfold pensionsProzent at h
  split at h
  · simp at h
  · have h' := Option.some.inj h
    subst h'
    omega

example : (80 : Nat) ≤ 80 := pension_hoechstens_80 360 80 (by decide)

/-- Sonderzahlung auf die Bürgermeisterpension: 50 v.H. der Pension je Kalendervierteljahr (§ 12 Abs 4 Satz 2), mit dem
    Betrag des Auszahlungsmonats.
    @key 20000131/p12@LNO40002066/abs4/satz2 -/
def pensionsSonderzahlung (pensionCent : Nat) : Geld :=
  anteil pensionCent 5000

example : pensionsSonderzahlung 200000 = .cent 100000 ∧ pensionsSonderzahlung 200001 = .rundungOffen := by
  decide

/-- Faktor der Abfindung nach § 11 Abs 1: 5 Jahre das Vierfache, 6 das Fünffache, …, 9 das Achtfache des Amtsbezuges.
    Unter fünf Jahren (Rückerstattung, § 11 Abs 2) und ab zehn Jahren (Pension) gibt es keinen Faktor. Nur für Ausscheiden vor
    dem 1. Juli 1998 zu verwenden (§ 22 Abs 3 Z 2 lit a) und nur nach dem 30. Juni 1974 (§ 19); beides prüft
    `Option.abfindung`.
    @key 20000131/p11@LNO40002065/abs1 -/
def abfindungsFaktor (monate : Nat) : Option Nat :=
  if 5 ≤ amtsjahre monate ∧ amtsjahre monate ≤ 9 then some (amtsjahre monate - 1) else none

/-- Die Grenzen 4 Jahre 5 Monate (kein Faktor) und 4 Jahre 6 Monate (zählt als 5 Jahre), ebenso 9 Jahre 5 und 6 Monate. -/
example : abfindungsFaktor 53 = none ∧ abfindungsFaktor 54 = some 4 ∧ abfindungsFaktor 60 = some 4 ∧
    abfindungsFaktor 113 = some 8 ∧ abfindungsFaktor 114 = none := by
  decide

/-- Waisenpension (§ 14c): 24 v.H. für eine Halbwaise, 36 v.H. für eine Vollwaise, jeweils von der Bürgermeisterpension, auf die
    der Bürgermeister am Sterbetag Anspruch hatte oder die für die zurückgelegte Amtszeit gebühren würde.
    @key 20000131/p14c@LNO40002071 -/
def waisenpension (pensionCent : Nat) (vollwaise : Bool) : Geld :=
  anteil pensionCent (if vollwaise then 3600 else 2400)

example : waisenpension 200000 false = .cent 48000 ∧ waisenpension 200000 true = .cent 72000 ∧
    waisenpension 200001 false = .rundungOffen := by
  decide

/-- Beitrag des Bürgermeisters (§ 17 Abs 1 Satz 1): 11,75 v.H. von Amtsbezug und Sonderzahlungen, im Abzugsweg einbehalten.
    Für Optierende nach dem 30. Juni 1998 gilt der verminderte Satz (`Option.optionsBeitragssatz`).
    @key 20000131/p17@LNO40002074/abs1/satz1 -/
def beitrag (amtsbezugUndSonderzahlungenCent : Nat) : Geld :=
  anteil amtsbezugUndSonderzahlungenCent 1175

example : beitrag 1000000 = .cent 117500 ∧ beitrag 1000001 = .rundungOffen := by
  decide

/-- Zähler des Beitrags auf eine monatliche wiederkehrende Leistung (§ 16 Abs 2; die Sonderzahlungen folgen den Teilen der
    Monatsleistung und sind nicht gerechnet), in Tausendstel-Cent: bis zur Höchstbeitragsgrundlage
    `hbg` der Grundsatz, darüber bis zum Zweifachen der Grundsatz zuzüglich 11,7 Prozentpunkte, bis zum Dreifachen 20 v.H.,
    darüber 25 v.H. `grundsatz` in Zehntelprozent.
    @key 20000131/p16@LNO40002073/abs2 -/
def beitragLeistungZaehler (grundsatz hbg leistung : Nat) : Nat :=
  min leistung hbg * grundsatz + (min leistung (2 * hbg) - hbg) * (grundsatz + 117) +
    (min leistung (3 * hbg) - 2 * hbg) * 200 + (leistung - 3 * hbg) * 250

/-- Beitrag in Cent auf eine monatliche Leistung nach Abschnitt III (§ 16 Abs 2), `rundungOffen`, wenn er nicht aufgeht. -/
def beitragLeistung (grundsatz hbg leistung : Nat) : Geld :=
  if beitragLeistungZaehler grundsatz hbg leistung % 1000 = 0 then .cent (beitragLeistungZaehler grundsatz hbg leistung / 1000)
  else .rundungOffen

/-- Bis zur Höchstbeitragsgrundlage kommt kein Zuschlag dazu: nur der Grundsatz. -/
theorem beitragLeistung_unter_hbg (grundsatz hbg leistung : Nat) (h : leistung ≤ hbg) :
    beitragLeistungZaehler grundsatz hbg leistung = leistung * grundsatz := by
  unfold beitragLeistungZaehler
  have h1 : min leistung hbg = leistung := by omega
  have h2 : min leistung (2 * hbg) - hbg = 0 := by omega
  have h3 : min leistung (3 * hbg) - 2 * hbg = 0 := by omega
  have h4 : leistung - 3 * hbg = 0 := by omega
  rw [h1, h2, h3, h4]
  omega

example : beitragLeistungZaehler 100 500000 400000 = 400000 * 100 := beitragLeistung_unter_hbg _ _ _ (by decide)

/-- Beide Seiten jeder Stufengrenze bei einer Höchstbeitragsgrundlage von 1.000 Cent und Grundsatz 10 v.H.: Der Cent über der
    Grenze zählt mit dem höheren Satz. -/
example : beitragLeistungZaehler 100 1000 1000 = 100000 ∧ beitragLeistungZaehler 100 1000 1001 = 100217 ∧
    beitragLeistungZaehler 100 1000 2000 = 317000 ∧ beitragLeistungZaehler 100 1000 2001 = 317200 ∧
    beitragLeistungZaehler 100 1000 3000 = 517000 ∧ beitragLeistungZaehler 100 1000 3001 = 517250 := by
  decide

example : beitragLeistung 100 100000 300000 = .cent 51700 ∧ beitragLeistung 100 100000 1 = .rundungOffen := by
  decide

end AustrianLawLean.NOeGBezG.Pension
